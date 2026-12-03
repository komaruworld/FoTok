use anyhow::Result;

use crate::args::Format;
use crate::packages::apk_inspector::InspectionReport;

pub fn print_inspection(report: &InspectionReport, format: Format) -> Result<()> {
    match format {
        Format::Json => println!("{}", serde_json::to_string(report)?),
        Format::PrettyJson => println!("{}", serde_json::to_string_pretty(report)?),
        Format::Text => print_text_report(report),
    }
    Ok(())
}

fn print_text_report(report: &InspectionReport) {
    println!("target: {}", report.target.display());
    println!("files_scanned: {}", report.files_scanned);

    println!();
    println!("native_libraries:");
    if report.native_libraries.is_empty() {
        println!("  none found");
    } else {
        for lib in &report.native_libraries {
            println!("  {lib}");
        }
    }

    println!();
    println!("permissions:");
    if report.permissions.is_empty() {
        println!("  none found in text manifests");
    } else {
        for permission in &report.permissions {
            println!("  {permission}");
        }
    }

    println!();
    println!("region_signal_hits:");
    if report.hits.is_empty() {
        println!("  none found");
    } else {
        for hit in &report.hits {
            println!("  {}: {} ({})", hit.file, hit.pattern, hit.count);
        }
    }
}

pub fn print_jni_snippets() {
    println!(
        r#"Kotlin bridge for an owned Android app:

package dev.fotok.bridge

object FoTokNative {{
    init {{
        System.loadLibrary("fotok")
    }}

    external fun profileJson(): String
}}

Example usage:

val profile = FoTokNative.profileJson()
"#
    );
}
