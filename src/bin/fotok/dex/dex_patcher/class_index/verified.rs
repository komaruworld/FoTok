//! Corroborate local reference-site findings with a whole-application mapping.
use std::io::{BufRead, BufReader};

use anyhow::ensure;

use super::*;

#[derive(Default)]
pub(super) struct Constructors(HashMap<String, Option<String>>);

impl Constructors {
    pub(super) fn record(&mut self, owner: &str, descriptor: &str) {
        if descriptor.matches(';').count() >= 5 {
            self.0
                .entry(descriptor.to_owned())
                .and_modify(|previous| *previous = None)
                .or_insert_with(|| Some(owner.to_owned()));
        }
    }
}

#[derive(Default)]
pub(super) struct Evidence {
    pairs: HashMap<String, String>,
    owners: HashMap<String, String>,
}

impl Evidence {
    pub(super) fn read(dir: &Path) -> Result<Self> {
        let path = dir.join("verified.txt");
        let file = fs::File::open(&path).with_context(|| format!("read {}", path.display()))?;
        Self::parse(BufReader::new(file))
    }

    fn parse(reader: impl BufRead) -> Result<Self> {
        let mut lines = reader.lines();
        ensure!(
            lines.next().transpose()?.as_deref() == Some("old\tnew\tscore\tstatus\treasons"),
            "invalid verified.txt header"
        );
        let mut report = Self::default();
        for (index, line) in lines.enumerate() {
            let line = line?;
            let columns: Vec<_> = line.splitn(5, '\t').collect();
            let [old, new, score, "Matched", reasons] = columns.as_slice() else {
                bail!("invalid verified.txt row {}", index + 2);
            };
            ensure!(
                (0.0..=1.0).contains(&score.parse::<f32>()?),
                "invalid score at row {}",
                index + 2
            );
            ensure!(
                reasons.split("; ").any(|s| s.starts_with("verified:")),
                "unverified row {}",
                index + 2
            );
            let old = descriptor(old)?;
            let new = descriptor(new)?;
            ensure!(
                report.pairs.insert(old.into(), new.into()).is_none(),
                "duplicate verified source {old}"
            );
            ensure!(
                report.owners.insert(new.into(), old.into()).is_none(),
                "duplicate verified target {new}"
            );
        }
        Ok(report)
    }

    pub(super) fn target_owners(&self, names: &BTreeSet<String>) -> HashSet<String> {
        names
            .iter()
            .filter_map(|s| self.pairs.get(s).cloned())
            .collect()
    }

    pub(super) fn combine(
        &self,
        old: &MemberIndex,
        new: &MemberIndex,
        old_defs: &Definitions,
        new_defs: &Definitions,
        findings: &mut BTreeMap<String, Finding>,
    ) {
        for (name, finding) in findings.iter_mut() {
            if finding.contract_error.is_some()
                || !matches!(
                    finding.status,
                    "matched" | "insufficient_evidence" | "unresolved"
                )
            {
                continue;
            }
            let Some(target) = self.pairs.get(name) else {
                continue;
            };
            if !same_kind(name, target, old_defs, new_defs) {
                continue;
            }
            if let Some(local) = &finding.target {
                if local == target {
                    continue;
                }
                // A competing target must already have an independent owner,
                // and the proposed class must preserve the source contract.
                if self.owners.get(local).is_none_or(|other| other == name)
                    || !preserves_contract(old, new, name, target)
                {
                    finding.target = None;
                    finding.status = "conflicting_evidence";
                    continue;
                }
            }
            finding.target = Some(target.clone());
            finding.status = "unoc_verified";
            finding.witnesses = 0;
        }
        let (Some(sources), Some(targets)) = (&old.constructors, &new.constructors) else {
            return;
        };
        let mut proposals = BTreeMap::<_, BTreeSet<_>>::new();
        for (signature, owner) in &sources.0 {
            let Some(owner) = owner else { continue };
            if !findings.get(owner).is_some_and(pending) {
                continue;
            }
            let Some(translated) = self.translate(signature, old_defs) else {
                continue;
            };
            let Some(Some(target)) = targets.0.get(&translated) else {
                continue;
            };
            if !self.owners.contains_key(target) && same_kind(owner, target, old_defs, new_defs) {
                proposals.entry(owner).or_default().insert(target);
            }
        }
        for (owner, targets) in proposals {
            if targets.len() == 1 {
                let f = findings.get_mut(owner).unwrap();
                f.target = targets.into_iter().next().cloned();
                f.status = "unique_constructor";
            }
        }
    }

    fn translate(&self, signature: &str, definitions: &Definitions) -> Option<String> {
        let mut rest = signature;
        let mut translated = String::new();
        let mut mapped = HashSet::new();
        while let Some(start) = rest.find('L') {
            let end = start + rest[start..].find(';')? + 1;
            let name = &rest[start..end];
            translated.push_str(&rest[..start]);
            if let Some(kind) = definitions.get(name) {
                kind.as_ref()?;
                translated.push_str(self.pairs.get(name)?);
                mapped.insert(name);
            } else {
                translated.push_str(name);
            }
            rest = &rest[end..];
        }
        translated.push_str(rest);
        (mapped.len() >= 2).then_some(translated)
    }

    pub(super) fn link_returns(
        &self,
        old: &MemberIndex,
        new: &MemberIndex,
        old_defs: &Definitions,
        new_defs: &Definitions,
        findings: &mut BTreeMap<String, Finding>,
    ) {
        let mut proposals = BTreeMap::<String, BTreeSet<String>>::new();
        for (owner, members) in &old.entries {
            let Some(target) = findings.get(owner).and_then(|f| f.target.as_ref()) else {
                continue;
            };
            let Some(other) = new.entries.get(target) else {
                continue;
            };
            let left = getters(members);
            let right = getters(other);
            // Resolve the remaining return type only if every other getter
            // was independently paired and its return type still exists.
            if left.len() < 2 || left.len() != right.len() {
                continue;
            }
            let mut remaining = right;
            let mut unresolved = Vec::new();
            for ty in left {
                if let Some(mapped) = self.pairs.get(ty) {
                    if !remaining.remove(mapped.as_str()) {
                        break;
                    }
                } else {
                    unresolved.push(ty);
                }
            }
            let [source] = unresolved.as_slice() else {
                continue;
            };
            if remaining.len() != 1 || !findings.get(*source).is_some_and(pending) {
                continue;
            }
            let dest = *remaining.first().unwrap();
            if !self.owners.contains_key(dest) && same_kind(source, dest, old_defs, new_defs) {
                proposals
                    .entry((*source).into())
                    .or_default()
                    .insert(dest.into());
            }
        }
        for (source, candidates) in proposals {
            if candidates.len() == 1 {
                let finding = findings.get_mut(&source).unwrap();
                finding.target = candidates.into_iter().next();
                finding.status = "unique_linked_return";
            }
        }
    }
}

fn descriptor(label: &str) -> Result<&str> {
    let (name, _) = label
        .split_once(" (")
        .context("missing verified class origin")?;
    ensure!(
        name.starts_with('L') && name.ends_with(';'),
        "invalid verified class descriptor"
    );
    Ok(name)
}

fn pending(finding: &Finding) -> bool {
    finding.target.is_none()
        && finding.contract_error.is_none()
        && matches!(finding.status, "unresolved" | "insufficient_evidence")
}

fn same_kind(source: &str, target: &str, old: &Definitions, new: &Definitions) -> bool {
    old.get(source).is_some_and(Option::is_some) && old.get(source) == new.get(target)
}

fn getters(members: &BTreeMap<String, Vec<String>>) -> BTreeSet<&str> {
    members
        .values()
        .flatten()
        .filter_map(|s| s.strip_prefix("()"))
        .filter(|s| s.starts_with("LX/"))
        .collect()
}

fn preserves_contract(old: &MemberIndex, new: &MemberIndex, source: &str, target: &str) -> bool {
    let (Some(a), Some(b)) = (old.entries.get(source), new.entries.get(target)) else {
        return false;
    };
    let common = a.keys().filter(|key| b.contains_key(*key)).count();
    common >= 3 && 5 * common >= 4 * a.len().max(b.len())
}

#[cfg(test)]
mod tests {
    use super::*;

    fn report(rows: &[(&str, &str)]) -> Result<Evidence> {
        let mut text = String::from("old\tnew\tscore\tstatus\treasons\n");
        for (old, new) in rows {
            text.push_str(&format!(
                "{old} (old)\t{new} (new)\t0.94\tMatched\tverified: test\n"
            ));
        }
        Evidence::parse(text.as_bytes())
    }

    #[test]
    fn repeated_report_endpoints_are_rejected() {
        assert!(report(&[("LA;", "LB;"), ("LA;", "LC;")]).is_err());
        assert!(report(&[("LA;", "LC;"), ("LB;", "LC;")]).is_err());
    }

    #[test]
    fn constructor_needs_unique_signature_and_two_mapped_types() {
        let defs = Definitions::from([("LA;".into(), Some(0)), ("LB;".into(), Some(0))]);
        let verified = report(&[("LA;", "LC;"), ("LB;", "LD;")]).unwrap();
        let signature = "([LA;LB;LA;LA;Ljava/lang/String;)V";
        assert_eq!(
            verified.translate(signature, &defs).as_deref(),
            Some("([LC;LD;LC;LC;Ljava/lang/String;)V")
        );
        assert!(verified.translate("(LA;LA;LA;LA;LA;)V", &defs).is_none());
        let mut constructors = Constructors::default();
        constructors.record("LFirst;", signature);
        constructors.record("LSecond;", signature);
        assert!(constructors.0[signature].is_none());
    }

    fn finding(target: Option<&str>) -> Finding {
        Finding {
            target: target.map(str::to_owned),
            status: if target.is_some() {
                "matched"
            } else {
                "unresolved"
            },
            witnesses: 0,
            contract_error: None,
            source_role_class: None,
        }
    }

    #[test]
    fn conflicting_local_match_requires_a_preserved_contract() {
        let verified = report(&[("LA;", "LC;"), ("LB;", "LD;")]).unwrap();
        let old = Definitions::from([("LA;".into(), Some(0x200))]);
        let new = Definitions::from([("LC;".into(), Some(0x200))]);
        let mut rows = BTreeMap::from([("LA;".into(), finding(Some("LD;")))]);
        verified.combine(
            &MemberIndex::default(),
            &MemberIndex::default(),
            &old,
            &new,
            &mut rows,
        );
        assert_eq!(rows["LA;"].status, "conflicting_evidence");
        assert!(rows["LA;"].target.is_none());
    }

    #[test]
    fn only_a_single_unresolved_getter_can_be_recovered() {
        let verified = report(&[("LX/A;", "LX/B;")]).unwrap();
        let members = |owner: &str, values: &[&str]| {
            let mut index = MemberIndex::default();
            let signatures = values.iter().map(|value| format!("(){value}")).collect();
            index.entries.insert(
                owner.into(),
                BTreeMap::from([("getter".into(), signatures)]),
            );
            index
        };
        let old = Definitions::from([("LX/C;".into(), Some(0))]);
        let new = Definitions::from([("LX/D;".into(), Some(0))]);
        for (known, expected) in [("LX/B;", Some("LX/D;")), ("LX/Other;", None)] {
            let mut rows = BTreeMap::from([
                ("LOld;".into(), finding(Some("LNew;"))),
                ("LX/C;".into(), finding(None)),
            ]);
            verified.link_returns(
                &members("LOld;", &["LX/A;", "LX/C;"]),
                &members("LNew;", &[known, "LX/D;"]),
                &old,
                &new,
                &mut rows,
            );
            assert_eq!(rows["LX/C;"].target.as_deref(), expected);
        }
    }
}
