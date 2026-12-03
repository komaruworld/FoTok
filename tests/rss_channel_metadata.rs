use std::fs;
use std::path::Path;

const CHANNEL_ONLY_RSS: &str = r#"<?xml version="1.0" encoding="utf-8"?>
<rss version="2.0"><channel><title>FoTok news</title><link>https://example.invalid/feed</link><description>FoTok news</description></channel></rss>"#;

fn read_template(file_name: &str) -> String {
    let path = Path::new(env!("CARGO_MANIFEST_DIR"))
        .join("android/smali/dev/fotok/bridge")
        .join(file_name);
    fs::read_to_string(&path)
        .unwrap_or_else(|error| panic!("failed to read {}: {error}", path.display()))
}

fn method_body<'a>(template: &'a str, signature: &str) -> &'a str {
    let start = template
        .find(signature)
        .unwrap_or_else(|| panic!("missing method {signature}"));
    let relative_end = template[start..]
        .find(".end method")
        .unwrap_or_else(|| panic!("missing end marker for {signature}"));
    &template[start..start + relative_end]
}

fn element_text<'a>(xml: &'a str, element: &str) -> &'a str {
    let start_tag = format!("<{element}>");
    let end_tag = format!("</{element}>");
    let start = xml
        .find(&start_tag)
        .map(|offset| offset + start_tag.len())
        .unwrap_or_else(|| panic!("missing {start_tag}"));
    let end = xml[start..]
        .find(&end_tag)
        .map(|offset| start + offset)
        .unwrap_or_else(|| panic!("missing {end_tag}"));
    &xml[start..end]
}

#[test]
fn channel_only_rss_reaches_metadata_storage_without_an_item() {
    assert_eq!(element_text(CHANNEL_ONLY_RSS, "title"), "FoTok news");
    assert_eq!(
        element_text(CHANNEL_ONLY_RSS, "link"),
        "https://example.invalid/feed"
    );
    assert_eq!(element_text(CHANNEL_ONLY_RSS, "description"), "FoTok news");

    let fetcher = read_template("rss/FoTokRssFetcher.smali");
    let parser = method_body(
        &fetcher,
        ".method private static parseXml(Landroid/content/Context;Ljava/io/InputStream;Ljava/lang/String;)Ljava/util/List;",
    );
    let outside_item = parser
        .find(":outside_item")
        .expect("channel metadata branch");
    let finish_item = parser.find(":finish_item").expect("item completion branch");
    let done = parser.find(":done").expect("parser completion branch");
    let metadata_store = parser
        .find("FoTokRssPrefs;->storeChannelMetadata")
        .expect("channel metadata storage");

    assert!(parser.contains("const-string v11, \"channel\""));
    assert!(parser.contains("const-string v11, \"feed\""));
    assert!(parser[outside_item..finish_item].contains("const-string v11, \"title\""));
    assert!(parser[outside_item..finish_item].contains("const-string v11, \"link\""));
    assert!(parser[outside_item..finish_item].contains("const-string v11, \"description\""));
    assert!(parser[outside_item..finish_item].contains("XmlPullParser;->getDepth()I"));
    assert!(done < metadata_store);
    assert!(
        parser[done..metadata_store].contains("move-object/from16 v10, p0"),
        "metadata storage must receive the Android context even when the item list is empty"
    );
}

#[test]
fn rss_person_prefers_an_explicit_name_over_channel_title() {
    let person = read_template("rss/FoTokRssPerson.smali");
    let display_name = method_body(
        &person,
        ".method public static displayName(Landroid/content/Context;)Ljava/lang/String;",
    );

    let explicit_name = display_name
        .find("\"fotok.rss.person.display_name\"")
        .expect("explicit display name preference");
    let channel_title = display_name
        .find("FoTokRssPrefs;->channelTitle")
        .expect("RSS channel title fallback");
    let default_name = display_name
        .rfind("const-string v0, \"FoTok news\"")
        .expect("default RSS person name");

    assert!(display_name.contains("const-string v1, \"\""));
    assert!(explicit_name < channel_title);
    assert!(channel_title < default_name);
}

#[test]
fn rss_preview_prefers_channel_description() {
    let inbox_view = read_template("rss/FoTokRssInboxView.smali");
    let preview = method_body(
        &inbox_view,
        ".method private static previewText(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;",
    );

    let channel_description = preview
        .find("FoTokRssPrefs;->channelDescription")
        .expect("RSS channel description");
    let latest_item = preview
        .find("FoTokRssInboxView;->latestTitle")
        .expect("latest item fallback");
    let default_preview = preview
        .find("const-string v0, \"FoTok news\"")
        .expect("default RSS preview");

    assert!(channel_description < latest_item);
    assert!(latest_item < default_preview);
    assert!(inbox_view.contains(
        "FoTokRssInboxView;->previewText(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;"
    ));
}

#[test]
fn rss_fetches_only_configured_urls() {
    let prefs = read_template("rss/FoTokRssPrefs.smali");
    let urls = method_body(&prefs, ".method public static getFeedUrls(");
    assert!(urls.contains("const-string v1, \"\""));
    assert!(urls.contains("fotok.rss.urls"));
    assert!(urls.contains("->splitUrls("));

    let fetcher = read_template("rss/FoTokRssFetcher.smali");
    let all = method_body(&fetcher, ".method public static fetchAll(");
    assert!(all.contains("->getFeedUrls("));
    assert!(all.contains("invoke-static {p0, v2}, Ldev/fotok/bridge/FoTokRssFetcher;->fetchOne("));
    let one = method_body(&fetcher, ".method private static fetchOne(");
    assert!(one.contains("invoke-direct {v4, p1}, Ljava/net/URL;-><init>"));
    assert!(
        one.contains("invoke-static {p0, v1, p1}, Ldev/fotok/bridge/FoTokRssFetcher;->parseXml")
    );

    for source in [&prefs, &fetcher] {
        assert!(
            !source.split('"').skip(1).step_by(2).any(|literal| {
                literal
                    .split_once("://")
                    .is_some_and(|(_, host)| !host.is_empty())
            }),
            "feed hosts must come from preferences"
        );
    }
}

#[test]
fn rss_dates_use_feed_timestamps_before_falling_back_to_now() {
    let fetcher = read_template("rss/FoTokRssFetcher.smali");
    let parse_date = method_body(
        &fetcher,
        ".method private static parseDate(Ljava/lang/String;)J",
    );
    let parse_pattern = method_body(
        &fetcher,
        ".method private static parseDateWithPattern(Ljava/lang/String;Ljava/lang/String;)J",
    );

    let epoch = parse_date
        .find("Ljava/lang/Long;->parseLong(Ljava/lang/String;)J")
        .expect("numeric epoch parser");
    let rss_pattern = parse_date
        .find("EEE, d MMM yyyy HH:mm:ss Z")
        .expect("RSS date pattern");
    let rss_named_zone = parse_date
        .find("EEE, d MMM yyyy HH:mm:ss z")
        .expect("RSS named-zone date pattern");
    let iso_pattern = parse_date
        .find("yyyy-MM-dd'T'HH:mm:ss.SSSXXX")
        .expect("Atom date pattern");
    let iso_without_millis = parse_date
        .find("yyyy-MM-dd'T'HH:mm:ssXXX")
        .expect("Atom date pattern without milliseconds");
    let current_time = parse_date
        .find("Ljava/lang/System;->currentTimeMillis()J")
        .expect("current-time fallback");

    assert!(epoch < rss_pattern);
    assert!(rss_pattern < rss_named_zone);
    assert!(rss_named_zone < iso_pattern);
    assert!(iso_pattern < iso_without_millis);
    assert!(iso_without_millis < current_time);
    assert!(parse_date.contains("Ljava/lang/NumberFormatException;"));
    assert_eq!(
        parse_date
            .matches("FoTokRssFetcher;->parseDateWithPattern")
            .count(),
        4
    );
    assert!(parse_pattern.contains("Ljava/util/Locale;->US:Ljava/util/Locale;"));
    assert!(parse_pattern.contains("Ljava/text/SimpleDateFormat;->setLenient(Z)V"));
    assert!(parse_pattern.contains("Ljava/util/Date;->getTime()J"));
}

#[test]
fn rss_items_and_conversations_follow_publication_chronology() {
    let fetcher = read_template("rss/FoTokRssFetcher.smali");
    let feed_insert = method_body(
        &fetcher,
        ".method private static addByPublishedAt(Ljava/util/List;Ldev/fotok/bridge/FoTokRssFeed;)V",
    );
    let fetch_all = method_body(
        &fetcher,
        ".method public static fetchAll(Landroid/content/Context;)Ljava/util/List;",
    );
    let conversation_bridge = read_template("rss/FoTokRssConversationBridge.smali");
    let conversation_insert = method_body(
        &conversation_bridge,
        ".method private static addConversation(Ljava/util/List;LX/0Bfh;)V",
    );
    let inject_conversation = method_body(
        &conversation_bridge,
        ".method public static injectFallbackConversation(Ljava/lang/Object;Ljava/util/List;)V",
    );
    let inbox_bridge = read_template("rss/FoTokRssInboxBridge.smali");
    let session_insert = method_body(
        &inbox_bridge,
        ".method private static addSessionBySortOrder(Ljava/util/ArrayList;LX/0BcL;)V",
    );
    let inject_session = method_body(
        &inbox_bridge,
        ".method public static injectSessionRow(Ljava/lang/Object;Ljava/util/List;)Ljava/util/List;",
    );

    assert!(feed_insert.contains("FoTokRssFeed;->publishedAt:J"));
    assert!(feed_insert.contains("cmp-long"));
    assert!(feed_insert.contains("if-ltz v4, :insert"));
    assert!(feed_insert.contains("Ljava/util/List;->add(ILjava/lang/Object;)V"));
    assert!(feed_insert.contains("Ljava/util/List;->add(Ljava/lang/Object;)Z"));
    assert!(fetch_all.contains("FoTokRssFetcher;->addByPublishedAt"));

    assert!(conversation_insert.contains("LX/0Bfh;->getSortOrder()J"));
    assert!(conversation_insert.contains("cmp-long"));
    assert!(conversation_insert.contains("if-gtz v4, :insert"));
    assert!(conversation_insert.contains("Ljava/util/List;->add(ILjava/lang/Object;)V"));
    assert!(conversation_insert.contains("Ljava/util/List;->add(Ljava/lang/Object;)Z"));
    assert!(
        !conversation_insert
            .contains("invoke-interface {p0, v0, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V")
    );
    assert!(inject_conversation.contains("FoTokRssConversationBridge;->addConversation"));

    assert!(session_insert.contains("LX/0BcL;->getSortOrder()J"));
    assert!(session_insert.contains("LX/0BcI;->getSortOrder()J"));
    assert!(session_insert.contains("cmp-long"));
    assert!(session_insert.contains("if-gtz v4, :insert"));
    assert!(session_insert.contains("Ljava/util/ArrayList;->add(ILjava/lang/Object;)V"));
    assert!(session_insert.contains("Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z"));
    assert!(inject_session.contains("FoTokRssInboxBridge;->addSessionBySortOrder"));
    assert!(!inject_session.contains("Ljava/util/ArrayList;->add(ILjava/lang/Object;)V"));
}
