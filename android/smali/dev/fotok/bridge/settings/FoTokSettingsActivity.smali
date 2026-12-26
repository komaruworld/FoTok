.class public final Ldev/fotok/bridge/FoTokSettingsActivity;
.super Landroid/app/Activity;
.source "FoTokSettingsActivity.java"

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 6

    # Apply DeviceDefault NoActionBar theme; the system title bar overlaps our ScrollView.
    const v0, 0x01030129

    invoke-virtual {p0, v0}, Ldev/fotok/bridge/FoTokSettingsActivity;->setTheme(I)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ldev/fotok/bridge/FoTokSettingsActivity;->requestWindowFeature(I)Z

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ldev/fotok/bridge/FoTokSettingsActivity;->setRequestedOrientation(I)V

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const-string v0, "FoTok"

    invoke-virtual {p0, v0}, Ldev/fotok/bridge/FoTokSettingsActivity;->setTitle(Ljava/lang/CharSequence;)V

    invoke-static {p0}, Ldev/fotok/bridge/FoTokUi;->isDarkMode(Landroid/content/Context;)Z

    move-result v0

    invoke-virtual {p0}, Ldev/fotok/bridge/FoTokSettingsActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-static {v0}, Ldev/fotok/bridge/FoTokUi;->getBgColor(Z)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/Window;->setStatusBarColor(I)V

    invoke-virtual {v1, v2}, Landroid/view/Window;->setNavigationBarColor(I)V

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getSystemUiVisibility()I

    move-result v1

    # Reset both appearance flags before applying the current theme.
    and-int/lit16 v1, v1, -0x2011

    # Dark backgrounds need light icons; light backgrounds need dark icons.
    if-nez v0, :apply_system_bar_appearance

    or-int/lit16 v1, v1, 0x2010

    :apply_system_bar_appearance
    invoke-virtual {v3, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    :set_view
    invoke-virtual {p0}, Ldev/fotok/bridge/FoTokSettingsActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :show_main

    const-string v1, "fotok.screen"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "general"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :show_general

    const-string v1, "feed"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :show_feed

    const-string v1, "messages"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :show_messages

    const-string v1, "downloads"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :show_downloads

    const-string v1, "appearance"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :show_appearance

    const-string v1, "smart"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :show_smart

    const-string v1, "fonts"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :show_fonts

    const-string v1, "colors"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :show_colors

    const-string v1, "comments"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :show_comments

    const-string v1, "privacy"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :show_privacy

    const-string v1, "icons"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :show_icons

    const-string v1, "ab_flags"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :show_ab_flags

    :show_main
    invoke-static {p0}, Ldev/fotok/bridge/FoTokSectionUi;->mainPage(Landroid/app/Activity;)Landroid/view/View;

    move-result-object v0

    goto :set_content

    :show_general
    invoke-static {p0}, Ldev/fotok/bridge/FoTokSectionUi;->generalPage(Landroid/app/Activity;)Landroid/view/View;

    move-result-object v0

    goto :set_content

    :show_feed
    invoke-static {p0}, Ldev/fotok/bridge/FoTokSectionUi;->feedPage(Landroid/app/Activity;)Landroid/view/View;

    move-result-object v0

    goto :set_content

    :show_messages
    invoke-static {p0}, Ldev/fotok/bridge/FoTokSectionUi;->messagesPage(Landroid/app/Activity;)Landroid/view/View;

    move-result-object v0

    goto :set_content

    :show_downloads
    invoke-static {p0}, Ldev/fotok/bridge/FoTokSectionUi;->downloadsPage(Landroid/app/Activity;)Landroid/view/View;

    move-result-object v0

    goto :set_content

    :show_appearance
    invoke-static {p0}, Ldev/fotok/bridge/FoTokSectionUi;->appearancePage(Landroid/app/Activity;)Landroid/view/View;

    move-result-object v0

    goto :set_content

    :show_smart
    invoke-static {p0}, Ldev/fotok/bridge/FoTokSmartUi;->smartPage(Landroid/app/Activity;)Landroid/view/View;

    move-result-object v0

    goto :set_content

    :show_fonts
    invoke-static {p0}, Ldev/fotok/bridge/FoTokFontUi;->fontsPage(Landroid/app/Activity;)Landroid/view/View;

    move-result-object v0

    goto :set_content

    :show_colors
    invoke-static {p0}, Ldev/fotok/bridge/FoTokColorUi;->colorPage(Landroid/app/Activity;)Landroid/view/View;

    move-result-object v0

    goto :set_content

    :show_comments
    invoke-static {p0}, Ldev/fotok/bridge/FoTokCommentFilterUi;->commentFilterPage(Landroid/app/Activity;)Landroid/view/View;

    move-result-object v0

    goto :set_content

    :show_privacy
    invoke-static {p0}, Ldev/fotok/bridge/FoTokPrivacyUi;->privacyPage(Landroid/app/Activity;)Landroid/view/View;

    move-result-object v0

    goto :set_content

    :show_icons
    invoke-static {p0}, Ldev/fotok/bridge/FoTokIconPackUi;->iconPage(Landroid/app/Activity;)Landroid/view/View;

    move-result-object v0

    goto :set_content

    :show_ab_flags
    invoke-static {p0}, Ldev/fotok/bridge/FoTokBetaFlagsUi;->betaFlagsPage(Landroid/app/Activity;)Landroid/view/View;

    move-result-object v0

    :set_content
    invoke-virtual {p0, v0}, Ldev/fotok/bridge/FoTokSettingsActivity;->setContentView(Landroid/view/View;)V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 6

    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    invoke-static {p0, p1, p2, p3}, Ldev/fotok/bridge/FoTokFolderPicker;->onResult(Landroid/app/Activity;IILandroid/content/Intent;)V

    const/16 v0, 0x10de

    if-ne p1, v0, :done

    invoke-static {p0, p2, p3}, Ldev/fotok/bridge/FoTokFont;->saveFromResult(Landroid/app/Activity;ILandroid/content/Intent;)Z

    move-result v0

    if-eqz v0, :done

    invoke-static {p0}, Ldev/fotok/bridge/FoTokFontUi;->fontsPage(Landroid/app/Activity;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldev/fotok/bridge/FoTokSettingsActivity;->setContentView(Landroid/view/View;)V

    goto :done

    :done
    return-void
.end method
