use std::fs;
use std::process::{Command, Output};

fn success(output: Output) -> String {
    assert!(output.status.success(), "{output:?}");
    String::from_utf8(output.stdout).unwrap()
}

#[test]
fn snapshot_uses_project_paths_and_only_commits_its_output() {
    let temp = tempfile::tempdir().unwrap();
    let repo = temp.path().join("test project");
    let scripts = repo.join("scripts");
    let inputs = repo.join("inputs/splits");
    fs::create_dir_all(&scripts).unwrap();
    fs::create_dir_all(&inputs).unwrap();
    let script = scripts.join("jadx-snapshot.sh");
    fs::copy("scripts/jadx-snapshot.sh", &script).unwrap();
    fs::copy(".gitignore", repo.join(".gitignore")).unwrap();
    fs::write(inputs.join("base.apk"), "fixture").unwrap();

    let git = |args: &[&str]| {
        success(
            Command::new("git")
                .current_dir(&repo)
                .args(args)
                .output()
                .unwrap(),
        )
    };
    git(&["init", "--quiet"]);
    git(&["config", "user.name", "Snapshot Test"]);
    git(&["config", "user.email", "test@example.invalid"]);
    git(&["config", "commit.gpgSign", "false"]);
    git(&["config", "core.hooksPath", "/dev/null"]);
    git(&["add", ".gitignore"]);
    git(&["commit", "-qm", "Initial files"]);
    fs::write(repo.join("pending"), "staged change").unwrap();
    git(&["add", "pending"]);
    fs::write(repo.join("pending"), "working change").unwrap();

    let snapshot = |args: &[&str]| {
        Command::new("bash")
            .arg(&script)
            .args(args)
            .current_dir(temp.path())
            .env("JADX_BIN", "true")
            .env_remove("INPUT")
            .env_remove("OUT")
            .env_remove("WORKDIR")
            .output()
            .unwrap()
    };
    success(snapshot(&["--commit"]));
    assert_eq!(
        git(&["diff-tree", "--no-commit-id", "--name-only", "-r", "HEAD"]),
        "build/jadx/JADX_SNAPSHOT.md\nbuild/jadx/apk-inputs.tsv\n",
    );
    assert_eq!(git(&["show", ":pending"]), "staged change");
    assert_eq!(
        fs::read_to_string(repo.join("pending")).unwrap(),
        "working change"
    );

    let obsolete = repo.join("build/jadx/obsolete");
    fs::write(&obsolete, "stale output").unwrap();
    success(snapshot(&["--force"]));
    assert!(!obsolete.exists());
    for path in [
        "test project/build/..",
        "test project/inputs",
        "test project/.git",
    ] {
        let output = snapshot(&["--force", "--out", path]);
        assert!(!output.status.success(), "{output:?}");
        assert!(String::from_utf8_lossy(&output.stderr).contains("refusing"));
    }
    assert!(inputs.join("base.apk").is_file());
    assert_eq!(git(&["diff", "--cached", "--name-only"]), "pending\n");
}
