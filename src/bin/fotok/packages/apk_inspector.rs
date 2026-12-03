use std::fs::{self, File};
use std::io::Read;
use std::path::{Path, PathBuf};

use anyhow::{Context, Result};
use serde::Serialize;
use zip::ZipArchive;

const REGION_PATTERNS: &[&str] = &[
    "carrier_region",
    "network_sim_region",
    "system_region",
    "mcc_mnc",
    "mccmnc",
    "TelephonyManager",
    "getSimCountryIso",
    "getNetworkCountryIso",
    "getSimOperator",
    "getNetworkOperator",
    "Locale.getDefault",
    "getCountry",
    "TIMEZONE_CHANGED",
];

#[derive(Debug, Serialize)]
pub struct InspectionReport {
    pub target: PathBuf,
    pub files_scanned: usize,
    pub native_libraries: Vec<String>,
    pub permissions: Vec<String>,
    pub hits: Vec<PatternHit>,
}

#[derive(Debug, Serialize)]
pub struct PatternHit {
    pub file: String,
    pub pattern: String,
    pub count: usize,
}

pub struct ApkInspector {
    path: PathBuf,
}

impl ApkInspector {
    pub fn new(path: PathBuf) -> Self {
        Self { path }
    }

    pub fn inspect(&self) -> Result<InspectionReport> {
        if self.path.is_dir() {
            self.inspect_dir()
        } else {
            self.inspect_archive()
        }
    }

    fn inspect_dir(&self) -> Result<InspectionReport> {
        let mut report = InspectionReport::new(self.path.clone());
        let mut stack = vec![self.path.clone()];

        while let Some(path) = stack.pop() {
            for entry in fs::read_dir(&path).with_context(|| format!("read {}", path.display()))? {
                let entry = entry?;
                let path = entry.path();
                if path.is_dir() {
                    stack.push(path);
                    continue;
                }
                self.scan_file(&path, &mut report)?;
            }
        }

        report.dedup();
        Ok(report)
    }

    fn inspect_archive(&self) -> Result<InspectionReport> {
        let file = File::open(&self.path)
            .with_context(|| format!("open archive {}", self.path.display()))?;
        let mut archive = ZipArchive::new(file).context("read zip/apk/xapk archive")?;
        let mut report = InspectionReport::new(self.path.clone());

        for index in 0..archive.len() {
            let mut file = archive.by_index(index)?;
            if file.is_dir() {
                continue;
            }

            let name = file.name().to_string();
            report.files_scanned += 1;
            collect_archive_metadata(&name, &mut report);

            let mut data = Vec::new();
            if file
                .by_ref()
                .take(4 * 1024 * 1024)
                .read_to_end(&mut data)
                .is_ok()
            {
                scan_bytes(&name, &data, &mut report);
            }
        }

        report.dedup();
        Ok(report)
    }

    fn scan_file(&self, path: &Path, report: &mut InspectionReport) -> Result<()> {
        report.files_scanned += 1;
        let display = path
            .strip_prefix(&self.path)
            .unwrap_or(path)
            .display()
            .to_string();
        collect_archive_metadata(&display, report);

        let mut file = File::open(path).with_context(|| format!("open {}", path.display()))?;
        let mut data = Vec::new();
        file.by_ref().take(4 * 1024 * 1024).read_to_end(&mut data)?;
        scan_bytes(&display, &data, report);

        Ok(())
    }
}

impl InspectionReport {
    fn new(target: PathBuf) -> Self {
        Self {
            target,
            files_scanned: 0,
            native_libraries: Vec::new(),
            permissions: Vec::new(),
            hits: Vec::new(),
        }
    }

    fn dedup(&mut self) {
        self.native_libraries.sort();
        self.native_libraries.dedup();
        self.permissions.sort();
        self.permissions.dedup();
        self.hits.sort_by(|left, right| {
            left.file
                .cmp(&right.file)
                .then_with(|| left.pattern.cmp(&right.pattern))
        });
    }
}

fn collect_archive_metadata(name: &str, report: &mut InspectionReport) {
    if name.starts_with("lib/") && name.ends_with(".so") {
        report.native_libraries.push(name.to_string());
    }
}

fn scan_bytes(name: &str, data: &[u8], report: &mut InspectionReport) {
    let text = String::from_utf8_lossy(data);
    for pattern in REGION_PATTERNS {
        let count = text.matches(pattern).count();
        if count > 0 {
            report.hits.push(PatternHit {
                file: name.to_string(),
                pattern: pattern.to_string(),
                count,
            });
        }
    }

    if name.ends_with("AndroidManifest.xml") {
        collect_permissions(&text, report);
    }
}

fn collect_permissions(text: &str, report: &mut InspectionReport) {
    for line in text.lines() {
        if !line.contains("uses-permission") {
            continue;
        }
        if let Some(permission) = extract_permission(line) {
            report.permissions.push(permission);
        }
    }
}

fn extract_permission(line: &str) -> Option<String> {
    let marker = "android:name=\"";
    let start = line.find(marker)? + marker.len();
    let end = line[start..].find('"')? + start;
    Some(line[start..end].to_string())
}
