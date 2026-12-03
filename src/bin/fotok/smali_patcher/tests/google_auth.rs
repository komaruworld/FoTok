use super::*;

#[test]
fn patch_fotok_google_login_forces_matching_methods_false() {
    for class_name in ["GoogleAuth", "GoogleOneTapAuth"] {
        let smali = google_auth_smali(class_name);

        let (patched, replacements) =
            patch_fotok_google_login(&smali).expect("patch Google login checks");

        assert_eq!(replacements, 2);
        assert_eq!(patched.matches("# FOTOK_GOOGLE_LOGIN_FIX").count(), 2);
        assert!(patched.contains(
            ".method public final isAvailable()Z\n    .locals 1\n\n    # FOTOK_GOOGLE_LOGIN_FIX\n\n    const/4 v0, 0x0\n\n    return v0\n.end method"
        ));
        assert!(patched.contains(
            ".method public static final useOneTap()Z\n    .locals 1\n\n    # FOTOK_GOOGLE_LOGIN_FIX"
        ));
        assert!(patched.contains(".method public inheritedCheck()Z"));
        assert!(patched.contains(".method public final withArgument(Z)Z"));

        let (idempotent, idempotent_replacements) =
            patch_fotok_google_login(&patched).expect("repatch Google login checks");
        assert_eq!(idempotent_replacements, 0);
        assert_eq!(idempotent, patched);
    }
}

#[test]
fn patch_fotok_google_login_fails_closed_on_partial_fix() {
    let partial = google_auth_smali("GoogleAuth").replace(
        "    return v0",
        "    # FOTOK_GOOGLE_LOGIN_FIX\n\n    return v0",
    );

    assert!(patch_fotok_google_login(&partial).is_err());
}

#[test]
fn patch_fotok_google_login_ignores_unrelated_classes() {
    let smali = google_auth_smali("OtherAuth");

    let (patched, replacements) =
        patch_fotok_google_login(&smali).expect("ignore unrelated auth class");

    assert_eq!(replacements, 0);
    assert_eq!(patched, smali);
}

fn google_auth_smali(class_name: &str) -> String {
    format!(
        r#".class public Lcom/bytedance/lobby/google/{class_name};
.super Ljava/lang/Object;

.method public final isAvailable()Z
    .registers 4

    const/4 v0, 0x1

    :try_start
    return v0
    :try_end
    .catchall {{:try_start .. :try_end}} :catch

    :catch
    const/4 v0, 0x0

    return v0
.end method

.method public static final useOneTap()Z
    .registers 1

    const/4 v0, 0x1

    return v0
.end method

.method public inheritedCheck()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final withArgument(Z)Z
    .registers 3

    return p1
.end method
"#
    )
}
