package dev.fotok.bridge;

import java.io.IOException;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.net.URI;
import java.nio.charset.StandardCharsets;
import java.security.KeyPair;
import java.security.KeyPairGenerator;
import java.security.Signature;
import java.util.ArrayList;
import java.util.List;

public final class OtaClientTest {
  public static void main(String[] args) throws Exception {
    testSignedPayload();
    testRoutes();
    testAssetUrls();
    System.out.println("OTA client tests passed");
  }

  private static void testSignedPayload() throws Exception {
    KeyPairGenerator generator = KeyPairGenerator.getInstance("RSA");
    generator.initialize(2048);
    KeyPair keys = generator.generateKeyPair();
    Signature signer = Signature.getInstance("SHA256withRSA");
    byte[] payload = "{\"sequence\":10}".getBytes(StandardCharsets.UTF_8);
    signer.initSign(keys.getPrivate());
    signer.update(payload);
    byte[] signature = signer.sign();
    FoTokOtaClient.verifySignature(payload, signature, keys.getPublic().getEncoded());
    payload[payload.length - 2]++;
    try {
      FoTokOtaClient.verifySignature(payload, signature, keys.getPublic().getEncoded());
      throw new AssertionError("Tampered payload passed signature verification");
    } catch (IOException expected) {
      // Tampering must produce a validation error even when the JSON remains valid.
    }
  }

  private static void testRoutes() throws Exception {
    Class<?> client = FoTokOtaClient.class;
    Class<?> asset = Class.forName(client.getName() + "$Asset");
    Class<?> patch = Class.forName(client.getName() + "$Patch");
    Class<?> plan = Class.forName(client.getName() + "$Plan");
    Constructor<?> assetCtor = asset.getDeclaredConstructor(URI.class, String.class, long.class);
    Constructor<?> patchCtor = patch.getDeclaredConstructor(asset, String.class, String.class, long.class);
    Constructor<FoTokOtaClient.Update> updateCtor = FoTokOtaClient.Update.class.getDeclaredConstructor(
        String.class, String.class, String.class, long.class, long.class, asset, String.class, plan);
    Method smallest = client.getDeclaredMethod("smallestPlan", String.class, String.class, List.class);
    Field patches = plan.getDeclaredField("patches");
    assetCtor.setAccessible(true);
    patchCtor.setAccessible(true);
    updateCtor.setAccessible(true);
    smallest.setAccessible(true);
    patches.setAccessible(true);

    URI uri = URI.create("https://github.com/komaruworld/fotok/releases/download/v1/update.patch");
    List<Object> graph = new ArrayList<>();
    for (Object[] edge : new Object[][] {
        {"old", "new", 2_500_000L},
        {"old", "mid", 600_000L},
        {"mid", "new", 1_400_000L},
        {"mid", "old", 2L},
        {"unrelated", "new", 1L},
    }) {
      graph.add(patchCtor.newInstance(assetCtor.newInstance(uri, "patch", edge[2]),
          edge[0], edge[1], 500_000_000L));
    }
    Object apk = assetCtor.newInstance(uri, "new", 500_000_000L);
    Object chain = smallest.invoke(null, "old", "new", graph);
    FoTokOtaClient.Update update = updateCtor.newInstance("v1", "", "stable", 1L, 1L, apk, "old", chain);
    if (update.downloadBytes != 2_000_000L || ((List<?>) patches.get(chain)).size() != 2
        || !update.canDownloadAutomatically() || update.usesFullDownload) {
      throw new AssertionError("Choose the cheaper chain and permit exactly 2 MB in the background");
    }
    Object direct = smallest.invoke(null, "old", "new", graph.subList(0, 1));
    update = updateCtor.newInstance("v1", "", "stable", 1L, 1L, apk, "old", direct);
    if (update.downloadBytes != 2_500_000L || update.canDownloadAutomatically()
        || update.usesFullDownload) {
      throw new AssertionError("Patches above 2 MB must not run automatically");
    }
    Object missing = smallest.invoke(null, "missing", "new", graph);
    update = updateCtor.newInstance("v1", "", "stable", 1L, 1L, apk, "missing", missing);
    if (missing != null || !update.usesFullDownload || update.canDownloadAutomatically()) {
      throw new AssertionError("A full download requires opt-in");
    }
    try {
      FoTokOtaClient.download(null, update, false, () -> false);
      throw new AssertionError("Full APK fetch started without consent");
    } catch (IOException expected) {
      if (!"Full OTA download requires confirmation".equals(expected.getMessage())) {
        throw expected;
      }
    }
  }

  private static void testAssetUrls() throws Exception {
    Method assetUri = FoTokOtaClient.class.getDeclaredMethod("isAssetUri", URI.class);
    assetUri.setAccessible(true);
    String releasePath = "/komaruworld/fotok/releases/download/";
    for (String repo : new String[] {"komaruworld/FoTok", "komaruworld/fotok"}) {
      URI published = URI.create("https://github.com/" + repo + "/releases/download/v1/a.apk");
      if (!(boolean) assetUri.invoke(null, published)) {
        throw new AssertionError("Rejected repository release asset " + published);
      }
    }
    for (String invalid : new String[] {
        "https://github.com" + releasePath + "tag/../other",
        "https://github.com" + releasePath + "tag/%2Fa.apk",
        "https://github.com" + releasePath + "tag/a.apk?token=foo",
        "https://github.com/komaruworld/other/releases/download/tag/a.apk",
        "https://github.com/komaruworld/FoTok/RELEASES/download/tag/a.apk",
        "https://github.com@other.example" + releasePath + "tag/a.apk",
        "http://github.com" + releasePath + "tag/a.apk",
    }) {
      if ((boolean) assetUri.invoke(null, URI.create(invalid))) {
        throw new AssertionError("Accepted invalid asset URL " + invalid);
      }
    }
  }
}
