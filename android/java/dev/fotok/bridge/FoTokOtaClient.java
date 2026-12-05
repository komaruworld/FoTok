package dev.fotok.bridge;

import android.content.Context;
import android.content.SharedPreferences;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.os.Build;
import android.util.Base64;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InterruptedIOException;
import java.io.OutputStream;
import java.net.URI;
import java.nio.charset.StandardCharsets;
import java.security.DigestOutputStream;
import java.security.KeyFactory;
import java.security.MessageDigest;
import java.security.Signature;
import java.security.spec.X509EncodedKeySpec;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.UUID;
import java.util.concurrent.Semaphore;
import java.util.regex.Pattern;
import javax.net.ssl.HttpsURLConnection;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/** Downloads a signed FoTok release and prepares a verified APK for PackageInstaller. */
public final class FoTokOtaClient {
  public static final long AUTO_DOWNLOAD_LIMIT = 2_000_000L;
  private static final String PAGES_URL = "https://komaruworld.github.io/FoTok/ota/v1/";
  private static final Pattern ASSET_PATH =
      Pattern.compile("/(?i:komaruworld/FoTok)/releases/download/[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+");
  private static final String PUBLIC_KEY = "__FOTOK_OTA_PUBLIC_KEY__";
  private static final String BUILD_ORDER = "__FOTOK_OTA_BUILD_ORDER__";
  private static final int BUFFER_SIZE = 64 * 1024;
  private static final int MAX_MANIFEST_BYTES = 512 * 1024;
  private static final long MAX_APK_BYTES = 1_500_000_000L;
  private static final int MAX_PATCHES = 256;
  private static final int MAX_STEPS = 8;
  private static final Semaphore DOWNLOAD_LOCK = new Semaphore(1);
  private static final Cancellation NEVER_CANCEL = () -> false;

  private FoTokOtaClient() {}

  public interface Cancellation {
    boolean isCancelled();
  }

  public static final class Update {
    public final String version;
    public final String notes;
    public final String channel;
    public final String id;
    public final String sha256;
    public final long downloadBytes;
    public final boolean usesFullDownload;
    public final long versionCode;
    public final long order;
    public final long fullDownloadBytes;

    private final Asset apk;
    private final String baseHash;
    private final Plan plan;

    private Update(String version, String notes, String channel, long versionCode, long order,
        Asset apk, String baseHash, Plan plan) {
      this.version = version;
      this.notes = notes;
      this.channel = channel;
      this.versionCode = versionCode;
      this.order = order;
      this.apk = apk;
      this.id = apk.hash;
      this.sha256 = apk.hash;
      this.baseHash = baseHash;
      this.plan = plan;
      usesFullDownload = plan == null || plan.bytes >= apk.size;
      fullDownloadBytes = apk.size;
      downloadBytes = usesFullDownload ? apk.size : plan.bytes;
    }

    public boolean canDownloadAutomatically() {
      return !usesFullDownload && downloadBytes <= AUTO_DOWNLOAD_LIMIT;
    }
  }

  private static class Asset {
    final URI uri;
    final String hash;
    final long size;

    Asset(URI uri, String hash, long size) {
      this.uri = uri;
      this.hash = hash;
      this.size = size;
    }
  }

  private static final class Patch extends Asset {
    final String from;
    final String to;
    final long targetSize;

    Patch(Asset asset, String from, String to, long targetSize) {
      super(asset.uri, asset.hash, asset.size);
      this.from = from;
      this.to = to;
      this.targetSize = targetSize;
    }
  }

  private static final class Plan {
    final long bytes;
    final List<Patch> patches;

    Plan(long bytes, List<Patch> patches) {
      this.bytes = bytes;
      this.patches = patches;
    }
  }

  public static boolean isConfigured() {
    return !PUBLIC_KEY.startsWith("__") && !PUBLIC_KEY.isEmpty();
  }

  public static Update check(Context context, String channel) throws Exception {
    return check(context, channel, NEVER_CANCEL);
  }

  public static Update check(Context context, String channel, Cancellation cancellation)
      throws Exception {
    if (!isConfigured()) {
      throw new IOException("OTA public key is missing");
    }
    if (!"stable".equals(channel) && !"beta".equals(channel)) {
      throw new IOException("Unknown OTA channel");
    }
    ByteArrayOutputStream response = new ByteArrayOutputStream();
    receive(URI.create(PAGES_URL + channel + ".json"), false, response, MAX_MANIFEST_BYTES,
        cancellation);
    JSONObject envelope = new JSONObject(response.toString("UTF-8"));
    byte[] payload = Base64.decode(envelope.getString("payload"), Base64.NO_WRAP);
    byte[] signature = Base64.decode(envelope.getString("signature"), Base64.NO_WRAP);
    verifySignature(payload, signature, Base64.decode(PUBLIC_KEY, Base64.NO_WRAP));
    JSONObject manifest = new JSONObject(new String(payload, StandardCharsets.UTF_8));
    if (positiveLong(manifest, "schema", 1) != 1 || !channel.equals(manifest.getString("channel"))) {
      throw new IOException("Unexpected OTA manifest");
    }
    long sequence = positiveLong(manifest, "sequence", Long.MAX_VALUE);
    JSONObject latest = manifest.getJSONObject("latest");
    long versionCode = positiveLong(latest, "version_code", Long.MAX_VALUE);
    long order = positiveLong(latest, "order", Long.MAX_VALUE);
    Asset apk = parseAsset(latest);
    List<Patch> patches = parsePatches(manifest.getJSONArray("patches"), apk);
    String version = latest.getString("version");
    String notes = latest.getString("notes");
    rememberManifest(context, channel, sequence,
        hex(MessageDigest.getInstance("SHA-256").digest(payload)));

    if (versionCode < versionCode(installedPackage(context)) || order <= installedOrder()) {
      return null;
    }
    String baseHash = sha256(installedApk(context), cancellation);
    if (apk.hash.equals(baseHash)) {
      return null;
    }
    return new Update(
        version, notes, channel, versionCode, order, apk, baseHash,
        smallestPlan(baseHash, apk.hash, patches));
  }

  static void verifySignature(byte[] payload, byte[] signature, byte[] publicKey)
      throws Exception {
    Signature verifier = Signature.getInstance("SHA256withRSA");
    verifier.initVerify(
        KeyFactory.getInstance("RSA").generatePublic(new X509EncodedKeySpec(publicKey)));
    verifier.update(payload);
    if (!verifier.verify(signature)) {
      throw new IOException("Invalid OTA manifest signature");
    }
  }

  private static synchronized void rememberManifest(
      Context context, String channel, long sequence, String hash) throws IOException {
    SharedPreferences preferences = context.getSharedPreferences("fotok_ota_manifest", 0);
    long previous = preferences.getLong(channel + "_sequence", 0);
    if (sequence < previous
        || (sequence == previous && !hash.equals(preferences.getString(channel + "_hash", "")))) {
      throw new IOException("Outdated or conflicting OTA manifest");
    }
    if (sequence > previous && !preferences.edit()
        .putLong(channel + "_sequence", sequence).putString(channel + "_hash", hash).commit()) {
      throw new IOException("Could not save OTA manifest state");
    }
  }

  private static Asset parseAsset(JSONObject json) throws Exception {
    URI uri = URI.create(json.getString("url"));
    if (!isAssetUri(uri)) {
      throw new IOException("Unexpected OTA asset URL");
    }
    return new Asset(uri, parseHash(json, "sha256"), positiveLong(json, "size", MAX_APK_BYTES));
  }

  private static List<Patch> parsePatches(JSONArray entries, Asset apk) throws Exception {
    if (entries.length() > MAX_PATCHES) {
      throw new IOException("OTA manifest has too many patches");
    }
    List<Patch> patches = new ArrayList<>();
    for (int i = 0; i < entries.length(); i++) {
      JSONObject entry = entries.getJSONObject(i);
      String from = parseHash(entry, "from_sha256");
      String to = parseHash(entry, "to_sha256");
      long targetSize = positiveLong(entry, "target_size", MAX_APK_BYTES);
      if (from.equals(to) || (to.equals(apk.hash) && targetSize != apk.size)) {
        throw new IOException("Inconsistent OTA patch target");
      }
      patches.add(new Patch(parseAsset(entry), from, to, targetSize));
    }
    return patches;
  }

  private static String parseHash(JSONObject json, String key) throws Exception {
    String hash = json.getString(key);
    if (!hash.matches("[0-9a-f]{64}")) {
      throw new IOException("Invalid OTA SHA-256");
    }
    return hash;
  }

  private static long positiveLong(JSONObject json, String key, long max) throws JSONException {
    Object number = json.get(key);
    if (!(number instanceof Long || number instanceof Integer)) {
      throw new JSONException("Expected an integer for " + key);
    }
    long value = ((Number) number).longValue();
    if (value <= 0 || value > max) {
      throw new JSONException("Invalid value for " + key);
    }
    return value;
  }

  private static Plan smallestPlan(String start, String destination, List<Patch> patches) {
    Map<String, Plan> frontier = new HashMap<>();
    frontier.put(start, new Plan(0, new ArrayList<>()));
    Plan best = null;
    for (int step = 0; step < MAX_STEPS && !frontier.isEmpty(); step++) {
      Map<String, Plan> next = new HashMap<>();
      for (Patch patch : patches) {
        Plan preceding = frontier.get(patch.from);
        if (preceding == null) {
          continue;
        }
        long cost = preceding.bytes + patch.size;
        Plan current = next.get(patch.to);
        if ((best != null && cost >= best.bytes) || (current != null && cost >= current.bytes)) {
          continue;
        }
        List<Patch> path = new ArrayList<>(preceding.patches);
        path.add(patch);
        Plan candidate = new Plan(cost, path);
        if (destination.equals(patch.to)) {
          best = candidate;
        } else {
          next.put(patch.to, candidate);
        }
      }
      frontier = next;
    }
    return best;
  }

  public static File download(
      Context context, Update update, boolean allowFull, Cancellation cancellation)
      throws Exception {
    return downloadInternal(context, update, update.usesFullDownload, allowFull, cancellation);
  }

  /** Loads a full APK only after explicit user consent, including retries after patch failure. */
  public static File downloadFull(Context context, Update update, Cancellation cancellation)
      throws Exception {
    return downloadInternal(context, update, true, true, cancellation);
  }

  private static File downloadInternal(Context context, Update update, boolean full,
      boolean allowFull, Cancellation cancellation) throws Exception {
    if (full && !allowFull) {
      throw new IOException("Full OTA download requires confirmation");
    }
    if (!DOWNLOAD_LOCK.tryAcquire()) {
      throw new IOException("Another OTA download is active");
    }
    File transaction = null;
    try {
      ensureActive(cancellation);
      File directory = cacheDirectory(context);
      if (!directory.isDirectory() && !directory.mkdirs()) {
        throw new IOException("Could not create OTA cache");
      }
      File[] abandoned = directory.listFiles(file -> file.getName().startsWith("work-"));
      if (abandoned != null) {
        for (File entry : abandoned) {
          discardTransaction(entry);
        }
      }
      File base = installedApk(context);
      if (!update.baseHash.equals(sha256(base, cancellation))) {
        throw new IOException("Installed APK changed after OTA check");
      }
      transaction = new File(directory, "work-" + UUID.randomUUID());
      if (!transaction.mkdir()) {
        throw new IOException("Could not create OTA transaction");
      }
      File output = full
          ? downloadAsset(update.apk, new File(transaction, "full.apk"), cancellation)
          : applyPatches(base, update.plan, transaction, cancellation);
      ensureActive(cancellation);
      if (output.length() != update.apk.size || !update.sha256.equals(sha256(output, cancellation))) {
        throw new IOException("Unexpected reconstructed OTA APK");
      }
      verifyPackage(context, output, update.versionCode);
      ensureActive(cancellation);
      File ready = new File(directory, "ready-" + UUID.randomUUID() + ".apk");
      if (!output.renameTo(ready)) {
        throw new IOException("Could not move verified OTA APK");
      }
      return ready;
    } finally {
      if (transaction != null) {
        discardTransaction(transaction);
      }
      DOWNLOAD_LOCK.release();
    }
  }

  private static void discardTransaction(File directory) {
    File[] files = directory.listFiles();
    if (files != null) {
      for (File file : files) {
        file.delete();
      }
    }
    directory.delete();
  }

  private static File applyPatches(File installed, Plan plan, File transaction,
      Cancellation cancellation) throws Exception {
    File base = installed;
    for (int index = 0; index < plan.patches.size(); index++) {
      Patch patch = plan.patches.get(index);
      File instructions = downloadAsset(patch, new File(transaction, "patch.bin"), cancellation);
      File output = new File(transaction, "part-" + index + ".apk");
      ensureActive(cancellation);
      try {
        System.loadLibrary("fotok");
        if (!applyPatch(
            base.getAbsolutePath(), instructions.getAbsolutePath(), output.getAbsolutePath())) {
          throw new IOException("Could not apply OTA patch");
        }
      } catch (LinkageError unavailable) {
        throw new IOException("OTA patch engine is unavailable", unavailable);
      }
      if (output.length() != patch.targetSize || !patch.to.equals(sha256(output, cancellation))) {
        throw new IOException("Unexpected OTA intermediate APK");
      }
      if (!instructions.delete() || (!base.equals(installed) && !base.delete())) {
        throw new IOException("Could not release OTA temporary files");
      }
      base = output;
    }
    return base;
  }

  private static File downloadAsset(Asset asset, File output, Cancellation cancellation)
      throws Exception {
    MessageDigest digest = MessageDigest.getInstance("SHA-256");
    long size;
    try (OutputStream file = new FileOutputStream(output);
        OutputStream verified = new DigestOutputStream(file, digest)) {
      size = receive(asset.uri, true, verified, asset.size, cancellation);
    }
    if (size != asset.size || !asset.hash.equals(hex(digest.digest()))) {
      throw new IOException("OTA asset size or hash did not match");
    }
    return output;
  }

  public static void verifyReadyApk(Context context, File apk, String sha256) throws Exception {
    verifyReadyApk(context, apk, sha256, Long.MAX_VALUE);
  }

  public static void verifyReadyApk(Context context, File apk, String sha256, long order)
      throws Exception {
    File canonical = apk.getCanonicalFile();
    if (order <= installedOrder()
        || !cacheDirectory(context).getCanonicalFile().equals(canonical.getParentFile())
        || !canonical.getName().startsWith("ready-") || !canonical.getName().endsWith(".apk")
        || !canonical.isFile() || canonical.length() > MAX_APK_BYTES
        || !sha256.equals(sha256(canonical, NEVER_CANCEL))) {
      throw new IOException("Saved OTA APK did not match its verified download");
    }
    verifyPackage(context, canonical, 0);
  }

  @SuppressWarnings("deprecation")
  private static int signingFlags() {
    return Build.VERSION.SDK_INT >= 28
        ? PackageManager.GET_SIGNING_CERTIFICATES : PackageManager.GET_SIGNATURES;
  }

  @SuppressWarnings("deprecation")
  private static Set<android.content.pm.Signature> currentSigners(PackageInfo info) {
    android.content.pm.Signature[] signatures = Build.VERSION.SDK_INT >= 28
        ? (info.signingInfo == null ? null : info.signingInfo.getApkContentsSigners())
        : info.signatures;
    Set<android.content.pm.Signature> signers = new HashSet<>();
    if (signatures != null) {
      for (android.content.pm.Signature signature : signatures) {
        signers.add(signature);
      }
    }
    return signers;
  }

  @SuppressWarnings("deprecation")
  private static void verifyPackage(Context context, File apk, long expectedVersion) throws Exception {
    PackageInfo installed = installedPackage(context);
    PackageInfo candidate = context.getPackageManager()
        .getPackageArchiveInfo(apk.getAbsolutePath(), signingFlags());
    if (candidate == null || !installed.packageName.equals(candidate.packageName)
        || versionCode(candidate) < versionCode(installed)
        || (expectedVersion != 0 && versionCode(candidate) != expectedVersion)) {
      throw new IOException("OTA package or version did not match");
    }
    Set<android.content.pm.Signature> current = currentSigners(installed);
    if (current.isEmpty() || !current.equals(currentSigners(candidate))) {
      throw new IOException("OTA APK signer differs from the installed app");
    }
  }

  @SuppressWarnings("deprecation")
  private static PackageInfo installedPackage(Context context) throws PackageManager.NameNotFoundException {
    return context.getPackageManager().getPackageInfo(context.getPackageName(), signingFlags());
  }

  @SuppressWarnings("deprecation")
  private static long versionCode(PackageInfo info) {
    return Build.VERSION.SDK_INT >= 28 ? info.getLongVersionCode() : info.versionCode;
  }

  private static long installedOrder() {
    try {
      return Long.parseLong(BUILD_ORDER);
    } catch (NumberFormatException unconfigured) {
      return 0;
    }
  }

  private static File installedApk(Context context) throws IOException {
    if (context.getApplicationInfo().splitSourceDirs != null
        && context.getApplicationInfo().splitSourceDirs.length != 0) {
      throw new IOException("OTA requires the standalone FoTok APK");
    }
    return new File(context.getApplicationInfo().sourceDir);
  }

  private static File cacheDirectory(Context context) {
    return new File(context.getCacheDir(), "fotok-ota");
  }

  private static String sha256(File file, Cancellation cancellation) throws Exception {
    MessageDigest digest = MessageDigest.getInstance("SHA-256");
    try (InputStream input = new FileInputStream(file)) {
      byte[] buffer = new byte[BUFFER_SIZE];
      int count;
      while ((count = input.read(buffer)) != -1) {
        ensureActive(cancellation);
        digest.update(buffer, 0, count);
      }
    }
    return hex(digest.digest());
  }

  private static String hex(byte[] bytes) {
    StringBuilder result = new StringBuilder(bytes.length * 2);
    for (byte value : bytes) {
      result.append(Character.forDigit((value & 0xf0) >> 4, 16));
      result.append(Character.forDigit(value & 0x0f, 16));
    }
    return result.toString();
  }

  private static void ensureActive(Cancellation cancellation) throws InterruptedIOException {
    if (Thread.currentThread().isInterrupted() || cancellation.isCancelled()) {
      throw new InterruptedIOException("OTA request was cancelled");
    }
  }

  private static boolean isHttps(URI uri) {
    return "https".equals(uri.getScheme()) && uri.getPort() == -1 && uri.getUserInfo() == null
        && uri.getFragment() == null;
  }

  private static boolean isAssetUri(URI uri) {
    String path = uri.getRawPath();
    return isHttps(uri) && "github.com".equals(uri.getHost()) && uri.getRawQuery() == null
        && path != null && ASSET_PATH.matcher(path).matches()
        && !path.contains("/../") && !path.contains("/./")
        && !path.endsWith("/..") && !path.endsWith("/.");
  }

  private static boolean isAssetRedirect(URI uri) {
    return isAssetUri(uri) || (isHttps(uri) && ("release-assets.githubusercontent.com".equals(uri.getHost())
        || "objects.githubusercontent.com".equals(uri.getHost())));
  }

  private static long receive(URI uri, boolean allowAssetRedirect, OutputStream output,
      long max, Cancellation cancellation) throws Exception {
    for (int redirect = 0; redirect < 5; redirect++) {
      ensureActive(cancellation);
      HttpsURLConnection connection = (HttpsURLConnection) uri.toURL().openConnection();
      try {
        connection.setInstanceFollowRedirects(false);
        connection.setConnectTimeout(15_000);
        connection.setReadTimeout(15_000);
        connection.setUseCaches(false);
        connection.setRequestProperty("Accept-Encoding", "identity");
        int response = connection.getResponseCode();
        if (response == 301 || response == 302 || response == 303 || response == 307 || response == 308) {
          String location = connection.getHeaderField("Location");
          if (!allowAssetRedirect || location == null || !isAssetRedirect(uri.resolve(location))) {
            throw new IOException("Unexpected OTA redirect");
          }
          uri = uri.resolve(location);
          continue;
        }
        if (response != 200) {
          throw new IOException("OTA server returned HTTP " + response);
        }
        String length = connection.getHeaderField("Content-Length");
        if (length != null && Long.parseLong(length) > max) {
          throw new IOException("OTA response is too large");
        }
        try (InputStream input = connection.getInputStream()) {
          byte[] buffer = new byte[BUFFER_SIZE];
          long total = 0;
          int count;
          while ((count = input.read(buffer, 0, (int) Math.min(buffer.length, max - total + 1))) != -1) {
            ensureActive(cancellation);
            total += count;
            if (total > max) {
              throw new IOException("OTA response is too large");
            }
            output.write(buffer, 0, count);
          }
          return total;
        }
      } finally {
        connection.disconnect();
      }
    }
    throw new IOException("Too many OTA redirects");
  }

  private static native boolean applyPatch(String basePath, String patchPath, String outputPath);
}
