use super::{Definitions, Finding, Key};
use super::{Tables, checked_item, read_u16, read_u32};
use anyhow::{Context, Result};
use std::collections::{BTreeMap, BTreeSet, HashMap};

pub(super) const PROTOCOL: &str =
    "Lcom/ss/android/ugc/aweme/im/messagelist/api/fake/message/protocol/FakeMsgProtocol;";

#[derive(Default)]
pub(super) struct Contracts {
    pub returns: BTreeSet<String>,
    pub classes: HashMap<String, Contract>,
    getters: BTreeMap<String, Vec<String>>,
}

pub(super) struct Contract {
    pub signature: Key,
    pub bases: Vec<String>,
}

impl Contracts {
    pub fn record_getter(
        &mut self,
        bytes: &[u8],
        offset: usize,
        signature: &str,
        tables: &Tables,
    ) -> Result<()> {
        let Some(result) = signature.strip_prefix("()") else {
            return Ok(());
        };
        if !result.starts_with('L') || offset == 0 {
            return Ok(());
        }
        let count = read_u32(bytes, offset + 12)? as usize;
        // A direct object field getter: iget-object vA, p0 followed by return-object vA.
        if count != 3 {
            return Ok(());
        }
        let code = bytes
            .get(offset + 16..offset + 22)
            .context("truncated RSS getter")?;
        if code[0] != 0x54 || code[4] != 0x11 || code[1] & 15 != code[5] {
            return Ok(());
        }
        let registers = read_u16(bytes, offset)?;
        if registers.checked_sub(1) != Some(u16::from(code[1] >> 4)) {
            return Ok(());
        }
        let &(owner, typ, _) = checked_item(&tables.fields, read_u16(code, 2)? as usize)?;
        if checked_item(&tables.types, owner)? == BUILTIN {
            self.getters
                .entry(result.to_owned())
                .or_default()
                .push(checked_item(&tables.types, typ)?.clone());
        }
        Ok(())
    }

    fn implements(&self, class: &str, interface: &str) -> bool {
        let mut pending = vec![class];
        let mut seen = BTreeSet::new();
        while let Some(current) = pending.pop() {
            if current == interface {
                return true;
            }
            if seen.insert(current)
                && let Some(shape) = self.classes.get(current)
            {
                pending.extend(shape.bases.iter().map(String::as_str));
            }
        }
        false
    }
}
pub(super) const BUILTIN: &str = "Lcom/ss/android/ugc/aweme/im/b2c/golive/GoLiveFakeMsgProtocol;";

pub(super) fn resolve(
    old: &Contracts,
    new: &Contracts,
    old_defs: &Definitions,
    new_defs: &Definitions,
    findings: &mut BTreeMap<String, Finding>,
) {
    if old_defs.get(PROTOCOL) != Some(&Some(0x200)) || new_defs.get(PROTOCOL) != Some(&Some(0x200))
    {
        return;
    }
    let groups = |contracts: &Contracts| {
        let mut map = BTreeMap::<Key, Vec<String>>::new();
        for name in &contracts.returns {
            if let Some(contract) = contracts.classes.get(name) {
                map.entry(contract.signature)
                    .or_default()
                    .push(name.clone());
            }
        }
        map
    };
    let new_interfaces = groups(new);
    for (signature, interfaces) in groups(old) {
        let ([source], Some([target])) = (
            interfaces.as_slice(),
            new_interfaces.get(&signature).map(Vec::as_slice),
        ) else {
            continue;
        };
        if old_defs.get(source) != Some(&Some(0x200)) || new_defs.get(target) != Some(&Some(0x200))
        {
            continue;
        }
        if let Some(f) = findings.get_mut(source) {
            f.target = Some(target.clone());
            f.status = "rss_protocol_contract";
            f.witnesses = 0;
        }
        if let (Some([a]), Some([b])) = (
            old.getters.get(source).map(Vec::as_slice),
            new.getters.get(target).map(Vec::as_slice),
        ) && old.implements(a, source)
            && new.implements(b, target)
            && old_defs.get(a) == Some(&Some(0))
            && new_defs.get(b) == Some(&Some(0))
            && let Some(f) = findings.get_mut(a)
        {
            f.target = Some(b.clone());
            f.status = "rss_getter_contract";
            f.witnesses = 0;
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn ambiguous_return_interfaces_cannot_confirm_a_mapping() {
        let contracts = |names: &[&str]| Contracts {
            returns: names.iter().map(|s| s.to_string()).collect(),
            classes: names
                .iter()
                .map(|s| {
                    (
                        s.to_string(),
                        Contract {
                            signature: [1; 20],
                            bases: Vec::new(),
                        },
                    )
                })
                .collect(),
            ..Default::default()
        };
        let old = contracts(&["A"]);
        let new = contracts(&["B", "C"]);
        let defs = Definitions::from([
            (PROTOCOL.to_owned(), Some(0x200)),
            ("A".into(), Some(0x200)),
            ("B".into(), Some(0x200)),
            ("C".into(), Some(0x200)),
        ]);
        let mut results = BTreeMap::from([(
            "A".into(),
            Finding {
                target: None,
                status: "unresolved",
                witnesses: 0,
                source_role_class: None,
                contract_error: None,
            },
        )]);
        resolve(&old, &new, &defs, &defs, &mut results);
        assert!(results["A"].target.is_none());
    }
}
