package dev.fotok.bridge;

import android.content.Context;
import android.content.SharedPreferences;
import android.widget.LinearLayout;
import com.ss.android.ugc.aweme.notice.repo.list.bean.BaseNotice;
import com.ss.android.ugc.aweme.notice.repo.list.bean.CommentNotice;
import java.util.Locale;

public final class FoTokNoticeRules {
  private static final String PREFIX = "fotok.notifications.hide_";
  private static final String[] KEYS = {
    "video_likes", "repost_likes", "comment_likes", "followers", "mentions",
    "repost_replies", "replies", "comments", "posts", "profile_views", "other", "all_activity"
  };
  private static final String[] TITLES = {
    "Новые подписчики", "Упоминания и отметки", "Ответы на репосты",
    "Ответы на комментарии", "Комментарии к публикациям", "Новые публикации",
    "Просмотры профиля", "Прочая активность", "Скрыть всю активность"
  };
  private static final int FOLLOW = 1 << 3, MENTION = 1 << 4, REPOST_REPLY = 1 << 5;
  private static final int REPLY = 1 << 6, COMMENT = 1 << 7, POST = 1 << 8;
  private static final int PROFILE = 1 << 9, OTHER = 1 << 10, ALL = 1 << 11;

  private FoTokNoticeRules() {}

  public static void addRows(Context context, LinearLayout group, boolean dark) {
    for (int i = 3; i < KEYS.length; i++) {
      group.addView(FoTokUi.divider(context, dark));
      group.addView(FoTokUi.toggleRow(context, TITLES[i - 3], "Скрывать уведомления",
          PREFIX + KEYS[i], false, dark));
    }
  }

  public static int mask(Context context) {
    if (context == null) return 0;
    SharedPreferences prefs = context.getSharedPreferences("fotok", Context.MODE_PRIVATE);
    if (!prefs.getBoolean("fotok.enabled", true)) return 0;
    int mask = 0;
    for (int i = 0; i < KEYS.length; i++) {
      if (prefs.getBoolean(PREFIX + KEYS[i], false)) mask |= 1 << i;
    }
    return mask;
  }

  private static boolean present(String id) {
    return id != null && !id.isEmpty() && !"0".equals(id);
  }

  public static boolean hideActivity(BaseNotice notice, int mask) {
    if ((mask & ALL) != 0) return true;
    if (notice.diggNotice != null) return false;
    int kind;
    if (notice.atMe != null || notice.type == 45) {
      kind = MENTION;
    } else if (notice.followNotice != null || notice.followApproveNotice != null
        || notice.type == 33 || notice.type == 23) {
      kind = FOLLOW;
    } else if (notice.commentNotice != null) {
      CommentNotice comment = notice.commentNotice;
      if (present(comment.forwardId)) kind = REPOST_REPLY;
      else if (comment.replyComment != null || present(comment.parentId)) kind = REPLY;
      else kind = COMMENT;
    } else if (notice.postNotice != null) {
      kind = POST;
    } else if (notice.checkProfileNotice != null) {
      kind = PROFILE;
    } else {
      kind = category(notice.getAccountType());
      if (kind == 0) kind = OTHER;
    }
    return (mask & kind) != 0;
  }

  static int category(String tag) {
    if (tag == null) return 0;
    switch (tag.toLowerCase(Locale.ROOT)) {
      case "follow": case "fans": case "new_follower": case "follow_accept": return FOLLOW;
      case "at": case "at_me": case "mention": case "tag": return MENTION;
      case "repost_comment": case "comment_repost": case "repost_reply": return REPOST_REPLY;
      case "reply": case "comment_reply": case "video_reply_comment": case "video_reply_reply": return REPLY;
      case "comment": return COMMENT;
      case "repost_digg": case "digg_repost": case "repost_like": case "like_repost": return 2;
      case "comment_digg": case "digg_comment": case "comment_like": case "like_comment": return 4;
      case "video_like": case "like_video": case "digg_video": return 1;
      case "follow_new_video": case "post": return POST;
      case "profile_view": return PROFILE;
      case "duet": case "stitch": case "friend": case "live": case "recommend_video": return OTHER;
      default: return 0;
    }
  }

  public static boolean hidePush(Context context, String subtype, String item, String channel) {
    return hidePushWithMask(mask(context), subtype, item, channel);
  }

  static boolean hidePushWithMask(int mask, String subtype, String item, String channel) {
    if (mask == 0) return false;
    String id = channel == null ? "" : channel.toLowerCase(Locale.ROOT);
    int suffix = id.indexOf("_associated_");
    if (suffix >= 0) id = id.substring(0, suffix);
    if (id.equals("im_push")) return false;
    int kind = category(subtype);
    if (kind == 0) kind = category(item);
    if (kind == 0) {
      switch (id) {
        case "follow_push": kind = FOLLOW; break;
        case "mention_push": kind = MENTION; break;
        case "follow_new_video_push": kind = POST; break;
        case "live_push": case "recommend_video_push": case "other_channel": kind = OTHER; break;
        case "comment_push": kind = COMMENT | REPLY | REPOST_REPLY; break;
        case "digg_push": kind = 1 | 2 | 4; break;
        default: return false;
      }
    }
    return (mask & ALL) != 0 || (mask & kind) == kind;
  }
}
