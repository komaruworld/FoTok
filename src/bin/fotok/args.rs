use std::path::PathBuf;

use clap::{Parser, Subcommand, ValueEnum};

#[derive(Debug, Parser)]
#[command(author, version, about)]
pub struct Cli {
    #[command(subcommand)]
    pub command: Command,
}

#[derive(Debug, Subcommand)]
pub enum Command {
    /// Create a binary update from a pair of final, signed APKs.
    OtaCreate {
        #[arg(long)]
        base: PathBuf,
        #[arg(long)]
        target: PathBuf,
        #[arg(long)]
        out: PathBuf,
    },
    /// Reconstruct and verify the target APK without changing the source APK.
    OtaApply {
        #[arg(long)]
        base: PathBuf,
        #[arg(long)]
        patch: PathBuf,
        #[arg(long)]
        out: PathBuf,
    },
    /// Decode DEX classes to Smali for patching (without debug events).
    DisassembleDex {
        dex: PathBuf,
        #[arg(short, long)]
        out: PathBuf,
    },
    /// Assemble Smali sources into a DEX file.
    AssembleSmali {
        dir: PathBuf,
        #[arg(short, long)]
        out: PathBuf,
        /// Write numbered additional DEX files here if the identifier limit is exceeded.
        #[arg(long)]
        overflow_dir: Option<PathBuf>,
    },
    /// Locate FoTok dependencies by matching DEX reference sites between two APKs or XAPKs.
    MatchClasses {
        #[arg(long)]
        old: PathBuf,
        #[arg(long)]
        new: PathBuf,
        /// FoTok smali templates corresponding to the old APK.
        #[arg(long, default_value = "android/smali")]
        smali: PathBuf,
        /// Include descriptors from the FoTok class profile for the source APK version.
        #[arg(long)]
        profile: Option<PathBuf>,
        /// Directory containing verified.txt from unoc-rs for these two APKs.
        #[arg(long)]
        unoc_report: Option<PathBuf>,
        /// Apply known role removals for the target version.
        #[arg(long, requires = "profile")]
        to_version: Option<String>,
        /// Exit unsuccessfully after printing the report if any dependency is unresolved.
        #[arg(long)]
        require_complete: bool,
    },
    /// Run the APK/XAPK build pipeline.
    Build {
        /// Arguments forwarded to scripts/build.sh.
        #[arg(trailing_var_arg = true, allow_hyphen_values = true)]
        args: Vec<String>,
    },
    /// Print a region profile that can be used by owned test apps.
    Profile {
        #[arg(long, value_enum, default_value_t = Format::PrettyJson)]
        format: Format,
    },
    /// Inspect APK/XAPK/JADX output for region-related signals.
    Inspect {
        path: PathBuf,

        #[arg(long, value_enum, default_value_t = Format::Text)]
        format: Format,
    },
    /// Copy an APK and place a .so under lib/<abi>/.
    EmbedSo {
        /// Input APK path.
        #[arg(long)]
        apk: PathBuf,

        /// Shared object to place into the APK.
        #[arg(long)]
        so: PathBuf,

        /// Android ABI directory, for example arm64-v8a.
        #[arg(long, value_enum)]
        abi: Abi,

        /// Output APK path.
        #[arg(long)]
        out: PathBuf,

        /// Library filename inside APK. Defaults to the source .so filename.
        #[arg(long)]
        lib_name: Option<String>,
    },
    /// Patch an unpacked APK directory (smali files) to intercept region signals.
    Patch {
        /// Path to the unpacked APK directory (e.g., from apktool d).
        #[arg(long)]
        dir: PathBuf,

        /// Do not write FoTok bridge classes into the patched smali tree.
        #[arg(long)]
        external_bridge_dex: bool,

        /// Write per-smali-root patch counts as TSV.
        #[arg(long)]
        summary_file: Option<PathBuf>,

        /// Patch a TikTok dynamic feature DEX with its dedicated hooks only.
        #[arg(long)]
        dynamic_feature: bool,

        /// Obfuscate internal FoTok function names without renaming TikTok methods.
        #[arg(long)]
        obfuscate_fotok_functions: bool,

        /// Stable seed for FoTok function names.
        #[arg(long, requires = "obfuscate_fotok_functions")]
        fotok_obfuscation_seed: Option<String>,
    },
    /// Write FoTok bridge smali files to a standalone smali root.
    WriteBridgeSmali {
        /// Output smali root directory.
        #[arg(long)]
        dir: PathBuf,

        /// Obfuscate internal FoTok function names.
        #[arg(long)]
        obfuscate_fotok_functions: bool,

        /// Stable seed for FoTok function names.
        #[arg(long, requires = "obfuscate_fotok_functions")]
        fotok_obfuscation_seed: Option<String>,
    },
    /// Add the FoTok settings Activity to a binary AndroidManifest.xml.
    PatchManifest {
        /// Input binary AndroidManifest.xml path.
        #[arg(long)]
        manifest: PathBuf,

        /// Output binary AndroidManifest.xml path.
        #[arg(long)]
        out: PathBuf,

        /// Activity class name to declare.
        #[arg(long, default_value = "dev.fotok.bridge.FoTokSettingsActivity")]
        activity_name: String,

        /// Provider class name to declare for startup initialization.
        #[arg(long, default_value = "dev.fotok.bridge.FoTokInitProvider")]
        provider_name: String,

        /// Provider authority to declare for startup initialization.
        #[arg(long, default_value = "dev.fotok.bridge.fotok-init")]
        provider_authority: String,
    },
    /// Patch AndroidManifest.xml inside an APK without unpacking the APK.
    PatchManifestApk {
        /// Input APK path.
        #[arg(long)]
        apk: PathBuf,

        /// Output APK path.
        #[arg(long)]
        out: PathBuf,

        /// Activity class name to declare.
        #[arg(long, default_value = "dev.fotok.bridge.FoTokSettingsActivity")]
        activity_name: String,

        /// Provider class name to declare for startup initialization.
        #[arg(long, default_value = "dev.fotok.bridge.FoTokInitProvider")]
        provider_name: String,

        /// Provider authority to declare for startup initialization.
        #[arg(long, default_value = "dev.fotok.bridge.fotok-init")]
        provider_authority: String,
    },
    /// Add FoTok legacy and adaptive launcher icon resources to an APK.
    PatchLauncherIconApk {
        /// Input APK path.
        #[arg(long)]
        apk: PathBuf,

        /// Output APK path.
        #[arg(long)]
        out: PathBuf,
    },
    /// Replace APK entries from files without unpacking the APK.
    ReplaceApkEntries {
        /// Input APK path.
        #[arg(long)]
        apk: PathBuf,

        /// Output APK path.
        #[arg(long)]
        out: PathBuf,

        /// Deflated APK entry replacement in ENTRY=FILE form.
        #[arg(long = "entry")]
        entries: Vec<String>,

        /// Stored APK entry replacement in ENTRY=FILE form.
        #[arg(long = "stored-entry")]
        stored_entries: Vec<String>,
    },
    /// Pack a directory into a zip/XAPK without shelling out to zip.
    PackZipDir {
        /// Input directory path.
        #[arg(long)]
        dir: PathBuf,

        /// Output zip/XAPK path.
        #[arg(long)]
        out: PathBuf,
    },
    /// Scan APK dex entries and write a local JSON patch plan.
    PlanApkDex {
        /// Input APK path.
        #[arg(long)]
        apk: PathBuf,

        /// Output JSON plan path.
        #[arg(long)]
        out: PathBuf,
    },
    /// Print dex entries from a JSON patch plan.
    ListPlannedDex {
        /// Input JSON plan path.
        #[arg(long)]
        plan: PathBuf,

        /// Print every classes*.dex entry, not only planned entries.
        #[arg(long)]
        all: bool,
    },
    /// Patch region invoke instructions directly in a DEX when references already exist.
    PatchDexInvokes {
        /// Input classes*.dex path.
        #[arg(long)]
        dex: PathBuf,

        /// Output classes*.dex path.
        #[arg(long)]
        out: PathBuf,

        /// Write JSON patch report.
        #[arg(long)]
        report: Option<PathBuf>,

        /// Only scan and copy the input DEX to output.
        #[arg(long)]
        dry_run: bool,

        /// Fail unless every discovered region invoke can be patched directly.
        #[arg(long)]
        require_complete: bool,

        /// Add missing FoTokMock method references before patching.
        #[arg(long)]
        seed_references: bool,
    },
    /// Align, sign, and verify an APK.
    SignApk {
        /// Input unsigned APK path.
        #[arg(long)]
        apk: PathBuf,

        /// Output signed APK path.
        #[arg(long)]
        out: PathBuf,

        /// Directory for temporary aligned/signed APKs.
        #[arg(long)]
        tmp_dir: PathBuf,

        /// zipalign executable.
        #[arg(long, default_value = "zipalign")]
        zipalign_bin: PathBuf,

        /// apksigner executable.
        #[arg(long, default_value = "apksigner")]
        apksigner_bin: PathBuf,

        /// Signing keystore path.
        #[arg(long)]
        keystore: PathBuf,

        /// Signing key alias.
        #[arg(long)]
        key_alias: String,

        /// Keystore password.
        #[arg(long)]
        storepass: String,

        /// Key password.
        #[arg(long)]
        keypass: String,

        /// Minimum SDK version used for signing.
        #[arg(long, default_value_t = 21)]
        min_sdk: u32,

        /// Minimum SDK version used for apksigner verify.
        #[arg(long, default_value_t = 24)]
        verify_min_sdk: u32,

        /// Enable legacy V1/JAR signing.
        #[arg(long)]
        v1_signing_enabled: bool,

        /// Keep existing V1/JAR signature metadata while signing with V2/V3.
        #[arg(long)]
        keep_original_v1_signature: bool,
    },
    /// Verify FoTok features in a built APK or XAPK.
    VerifyBuild {
        /// Built APK or XAPK path.
        #[arg(long)]
        package: PathBuf,

        /// Original APK, XAPK or unpacked XAPK directory for the complete patch check.
        #[arg(long)]
        source: Option<PathBuf>,

        /// Android application ID and base APK filename stem.
        #[arg(long, default_value = "com.zhiliaoapp.musically")]
        package_name: String,

        /// Android ABI directory that must contain libfotok.so.
        #[arg(long, default_value = "arm64-v8a")]
        abi: String,
    },
    /// Print Kotlin glue code for loading the library in an owned app.
    JniSnippets,
}

#[derive(Debug, Copy, Clone, ValueEnum)]
pub enum Abi {
    Arm64V8a,
    ArmeabiV7a,
    X86_64,
}

impl Abi {
    pub fn as_apk_dir(self) -> &'static str {
        match self {
            Self::Arm64V8a => "arm64-v8a",
            Self::ArmeabiV7a => "armeabi-v7a",
            Self::X86_64 => "x86_64",
        }
    }
}

#[derive(Debug, Copy, Clone, ValueEnum)]
pub enum Format {
    Text,
    Json,
    PrettyJson,
}

pub fn parse() -> Cli {
    Cli::parse()
}
