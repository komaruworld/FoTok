use std::fs;
use std::path::{Path, PathBuf};

fn template_path(file_name: &str) -> PathBuf {
    Path::new(env!("CARGO_MANIFEST_DIR"))
        .join("android/smali/dev/fotok/bridge")
        .join(file_name)
}

fn read_template(file_name: &str) -> String {
    fs::read_to_string(template_path(file_name))
        .unwrap_or_else(|error| panic!("failed to read {file_name}: {error}"))
}

fn start_method(template: &str) -> &str {
    let start = template
        .find(".method public static start(Landroid/content/Context;)V")
        .expect("scheduler start method");
    let relative_end = template[start..]
        .find(".end method")
        .expect("scheduler start method end");
    &template[start..start + relative_end]
}

#[test]
fn streak_scheduler_marks_started_only_after_successful_post() {
    let template = read_template("streaks/FoTokStreakScheduler.smali");
    let start = start_method(&template);

    assert!(template.contains(".field private static started:Z"));

    let started_guard = start
        .find("sget-boolean v0, Ldev/fotok/bridge/FoTokStreakScheduler;->started:Z")
        .expect("streak started guard");
    let post = start
        .find("Handler;->postDelayed(Ljava/lang/Runnable;J)Z")
        .expect("initial delayed post");
    let result = start[post..]
        .find("move-result v4")
        .map(|offset| post + offset)
        .expect("delayed post result");
    let success_check = start[result..]
        .find("if-eqz v4, :done_try")
        .map(|offset| result + offset)
        .expect("successful post check");
    let mark_started = start[success_check..]
        .find("sput-boolean v4, Ldev/fotok/bridge/FoTokStreakScheduler;->started:Z")
        .map(|offset| success_check + offset)
        .expect("started assignment");

    assert!(started_guard < post);
    assert!(post < result);
    assert!(result < success_check);
    assert!(success_check < mark_started);
    assert_eq!(start.matches("sput-boolean").count(), 1);
}

#[test]
fn auto_streak_sends_only_during_secondary_active_window() {
    let template = read_template("streaks/FoTokStreakAuto.smali");

    let streak_data = template
        .find("FoTokTikTokApi;->loadStreak(")
        .expect("streak data lookup");
    let streak_status = template[streak_data..]
        .find("FoTokTikTokApi;->getStreakStatus(")
        .map(|offset| streak_data + offset)
        .expect("streak status lookup");
    let renewal_state = template[streak_status..]
        .find("LX/0IXR;->SECONDARY_ACTIVE")
        .map(|offset| streak_status + offset)
        .expect("secondary active renewal state");
    let renewal_guard = template[renewal_state..]
        .find("if-eq v3, v4, :cond_renewal_window")
        .map(|offset| renewal_state + offset)
        .expect("renewal window guard");
    let send_timestamp = template[renewal_guard..]
        .find("fotok.autostreak.sent_time.")
        .map(|offset| renewal_guard + offset)
        .expect("auto-send timestamp");

    assert!(streak_data < streak_status);
    assert!(streak_status < renewal_state);
    assert!(renewal_state < renewal_guard);
    assert!(renewal_guard < send_timestamp);
    assert!(!template.contains("IStreakService;->LJJJ(Ljava/lang/String;Z)Z"));
    assert!(!template.contains("LX/0IXR;->ACTIVE:LX/0IXR;"));
}

#[test]
fn auto_streak_uses_validated_custom_sticker_id() {
    let auto_send = read_template("streaks/FoTokStreakAuto.smali");
    let sticker_preference = read_template("streaks/FoTokStreakStickerId.smali");
    let sender = read_template("streaks/FoTokStreakAutoSendRunnable.smali");

    assert!(sticker_preference.contains("fotok.autostreak.sticker_id"));
    assert!(sticker_preference.contains("44538806787"));
    assert!(sticker_preference.contains("Ljava/lang/Long;->parseLong(Ljava/lang/String;)J"));
    assert!(sticker_preference.contains("cmp-long"));
    assert!(sticker_preference.contains("SharedPreferences$Editor;->putString"));
    assert!(sticker_preference.contains("SharedPreferences$Editor;->remove"));

    let resolve = auto_send
        .find("FoTokStreakStickerId;->resolve(Landroid/content/SharedPreferences;)J")
        .expect("validated sticker ID lookup");
    let runnable = auto_send[resolve..]
        .find("FoTokStreakAutoSendRunnable;-><init>(Ljava/lang/String;J)V")
        .map(|offset| resolve + offset)
        .expect("custom sticker ID runnable argument");
    assert!(resolve < runnable);

    assert!(sender.contains(".field private final stickerId:J"));
    assert!(sender.contains(".method public constructor <init>(Ljava/lang/String;J)V"));
    let sticker_id = sender
        .find("FoTokStreakAutoSendRunnable;->stickerId:J")
        .expect("stored custom sticker ID");
    let image_id = sender[sticker_id..]
        .find("GifContent;->setImageId(J)V")
        .map(|offset| sticker_id + offset)
        .expect("custom image ID assignment");
    assert!(sticker_id < image_id);
    assert!(!sender.contains("const-wide v2, 0xa5eb84203L"));
}

#[test]
fn rss_scheduler_checks_enabled_before_idempotence_guard() {
    let template = read_template("rss/FoTokRssScheduler.smali");
    let start = start_method(&template);

    assert!(template.contains(".field private static started:Z"));

    let enabled_check = start
        .find("FoTokRssPrefs;->isEnabled(Landroid/content/Context;)Z")
        .expect("RSS enabled check");
    let started_guard = start
        .find("sget-boolean v0, Ldev/fotok/bridge/FoTokRssScheduler;->started:Z")
        .expect("RSS started guard");
    let post = start
        .find("Handler;->postDelayed(Ljava/lang/Runnable;J)Z")
        .expect("initial delayed post");
    let success_check = start[post..]
        .find("if-eqz v4, :done_try")
        .map(|offset| post + offset)
        .expect("successful post check");
    let mark_started = start[success_check..]
        .find("sput-boolean v4, Ldev/fotok/bridge/FoTokRssScheduler;->started:Z")
        .map(|offset| success_check + offset)
        .expect("started assignment");

    assert!(enabled_check < started_guard);
    assert!(started_guard < post);
    assert!(post < success_check);
    assert!(success_check < mark_started);
    assert_eq!(start.matches("sput-boolean").count(), 1);
}

#[test]
fn rss_poll_loop_survives_disable_and_reenable() {
    let poll = read_template("rss/FoTokRssPollRunnable.smali");

    let check = poll
        .find("FoTokRssScheduler;->checkNow(Landroid/content/Context;Z)V")
        .expect("scheduled RSS check");
    let reschedule = poll
        .find("Handler;->postDelayed(Ljava/lang/Runnable;J)Z")
        .expect("RSS poll reschedule");

    assert!(check < reschedule);
    assert!(!poll.contains("FoTokRssPrefs;->isEnabled"));
}

#[test]
fn successful_rss_enable_starts_scheduler_and_checks_immediately() {
    let template = read_template("settings/FoTokToggleClick.smali");
    let toggle_start = template
        .find(".method public onClick(Landroid/view/View;)V")
        .expect("toggle click method");
    let toggle_end = template[toggle_start..]
        .find(".end method")
        .map(|offset| toggle_start + offset)
        .expect("toggle click method end");
    let toggle = &template[toggle_start..toggle_end];

    let off_branch = toggle
        .find("if-eqz v0, :maybe_clear_rss")
        .expect("disabled RSS branch");
    let commit_guard = toggle[off_branch..]
        .find("if-eqz v1, :set_switch")
        .map(|offset| off_branch + offset)
        .expect("preference commit guard");
    let rss_key = toggle[commit_guard..]
        .find("const-string v3, \"fotok.rss.enabled\"")
        .map(|offset| commit_guard + offset)
        .expect("RSS key check");
    let scheduler_start = toggle[rss_key..]
        .find("FoTokRssScheduler;->start(Landroid/content/Context;)V")
        .map(|offset| rss_key + offset)
        .expect("RSS scheduler start");
    let immediate_check = toggle[scheduler_start..]
        .find("FoTokRssScheduler;->checkNow(Landroid/content/Context;Z)V")
        .map(|offset| scheduler_start + offset)
        .expect("immediate RSS check");
    let off_target = toggle[immediate_check..]
        .find(":maybe_clear_rss")
        .map(|offset| immediate_check + offset)
        .expect("disabled RSS target");

    assert!(off_branch < commit_guard);
    assert!(commit_guard < rss_key);
    assert!(rss_key < scheduler_start);
    assert!(scheduler_start < immediate_check);
    assert!(immediate_check < off_target);
    assert_eq!(toggle.matches("FoTokRssScheduler;->start").count(), 1);
    assert_eq!(toggle.matches("FoTokRssScheduler;->checkNow").count(), 1);
}
