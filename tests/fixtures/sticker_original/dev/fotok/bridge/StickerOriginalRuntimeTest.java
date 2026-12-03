package dev.fotok.bridge;

import java.util.Arrays;
import java.util.Collections;
import java.util.List;
import org.json.JSONObject;

/** Exercises source identity and metadata snapshots on the Android runtime. */
public final class StickerOriginalRuntimeTest {
  private static final String URL = "https://p16.tiktokcdn-eu.com/resource/photo.webp?sig=one";

  public static final class Image {
    public int width = 720;
    public int height = 720;
    public List<String> urlList = Collections.singletonList(URL);
  }

  public static final class Base {
    public long id = 1001;
    public int stickerType = 15;
    public Image image = new Image();
    public Image thumbnail = new Image();
  }

  public static final class Photo {
    public long commentId = 2002;
    public long videoId = 3003;
  }

  public static final class Item {
    public Base stickerBase = new Base();
    public Photo photoCommentStickerItem = new Photo();
  }

  public static final class Legacy {
    public String id = "1001";
    public int stickerType = 15;
  }

  public static final class StickerSet {
    public List<?> stickers;
  }

  public static void main(String[] args) throws Exception {
    Item item = new Item();
    FoTokStickerOriginal.remember(Collections.singletonList(item));
    String[] snap = FoTokStickerOriginal.snapshot(Collections.singletonList(URL));
    check(snap != null && snap[0].equals("1001") && snap[2].equals("2002"), "cached source");
    item.photoCommentStickerItem.commentId = 9999;
    check(snap[2].equals("2002"), "snapshot must be independent of host mutations");
    FoTokStickerOriginal.rememberLegacy(new Legacy(), Collections.singletonList(URL));
    check(
        FoTokStickerOriginal.snapshot(Collections.singletonList(URL))[2].equals("2002"),
        "keep detailed provenance");
    check(
        FoTokStickerOriginal.snapshot(Collections.singletonList(URL.replace("sig=one", "sig=two")))
            != null,
        "signature refresh");
    check(
        FoTokStickerOriginal.snapshot(
                Collections.singletonList(URL.replace("photo.webp", "other.webp")))
            == null,
        "unrelated asset");
    check(
        FoTokStickerOriginal.urlKey("https://tiktokcdn.com.attacker.test/photo").isEmpty(),
        "lookalike host");
    check(
        FoTokStickerOriginal.urlKey("http://p16.tiktokcdn-eu.com/photo").isEmpty(), "HTTP origin");

    String response =
        "{\"status_code\":0,\"comments\":[{\"cid\":\"2002\",\"aweme_id\":\"3003\",\"image_list\":[{\"origin_url\":{\"url_list\":[\"https://p16.tiktokcdn-eu.com/origin.jpg\"]},\"crop_url\":{\"url_list\":[\"https://p16.tiktokcdn-eu.com/crop.jpg\"]}}]}]}";
    List<String> origins =
        FoTokStickerOriginal.originalUrls(new JSONObject(response), "2002", "3003");
    check(
        origins.equals(Collections.singletonList("https://p16.tiktokcdn-eu.com/origin.jpg")),
        "origin only");
    check(
        FoTokStickerOriginal.originalUrls(new JSONObject(response), "9999", "3003").isEmpty(),
        "wrong comment");
    check(
        FoTokStickerOriginal.originalUrls(new JSONObject(response), "2002", "9999").isEmpty(),
        "wrong post");
    check(
        FoTokStickerOriginal.originalUrls(
                new JSONObject(response.replace("origin_url", "missing")), "2002", "3003")
            .isEmpty(),
        "no origin fallback");
    JSONObject multiple = new JSONObject(response);
    multiple
        .getJSONArray("comments")
        .getJSONObject(0)
        .getJSONArray("image_list")
        .put(new JSONObject());
    check(
        FoTokStickerOriginal.originalUrls(multiple, "2002", "3003").isEmpty(),
        "ambiguous photo index");
    check(
        FoTokStickerOriginal.originalUrls(
                new JSONObject(response.replace("\"status_code\":0", "\"status_code\":5")),
                "2002",
                "3003")
            .isEmpty(),
        "server failure");

    JSONObject details =
        new JSONObject(
            "{\"status_code\":0,\"stickers\":[{\"base\":{\"id\":1001,\"sticker_type\":15},\"photo_comment_sticker\":{\"comment_id\":2002,\"video_id\":3003}}]}");
    check(
        Arrays.equals(
            FoTokStickerOriginal.reference(details, "1001"), new String[] {"2002", "3003"}),
        "detail identity");
    check(FoTokStickerOriginal.reference(details, "9999") == null, "wrong sticker");
    check(
        FoTokStickerOriginal.resolve(new String[] {"1001", "4", "", "", "0", "0", "0"}).isEmpty(),
        "animated sticker skips network");
    Item conflict = new Item();
    conflict.stickerBase.id = 1002;
    FoTokStickerOriginal.remember(Collections.singletonList(conflict));
    check(
        FoTokStickerOriginal.snapshot(Collections.singletonList(URL)) == null,
        "ambiguous shared asset");
    StickerSet set = new StickerSet();
    Item member = new Item();
    String setUrl = URL.replace("photo.webp", "set.webp");
    member.stickerBase.image.urlList = Collections.singletonList(setUrl);
    member.stickerBase.thumbnail = null;
    set.stickers = Arrays.asList(new Object(), member);
    FoTokStickerOriginal.remember(Collections.singletonList(set));
    String[] setSnap = FoTokStickerOriginal.snapshot(Collections.singletonList(setUrl));
    check(setSnap != null && setSnap[2].equals("2002"), "nested sticker sets and unknown items");
    set.stickers = Collections.singletonList(set);
    FoTokStickerOriginal.remember(Collections.singletonList(set));
    check(FoTokStickerOriginal.snapshot(null) == null, "missing URL list");
    System.out.println("Sticker original runtime checks passed");
  }

  private static void check(boolean value, String message) {
    if (!value) throw new AssertionError(message);
  }
}
