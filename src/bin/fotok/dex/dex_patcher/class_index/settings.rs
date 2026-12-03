use std::collections::{BTreeMap, BTreeSet, HashMap};

pub(super) const FACTORY: &str =
    "Lcom/ss/android/ugc/aweme/setting/ui/rvmpcompose/group/support/cells/OpenDebugCellVM;";
pub(super) const MARKER: &str = "OpenDebugCellState(eventSink=";

#[derive(Debug, Clone, Copy, PartialEq, Eq, PartialOrd, Ord)]
pub(super) enum Role {
    State,
    FactoryResult,
    SettingsCell,
    Icon,
}

#[derive(Default)]
pub(super) struct Settings {
    pub factories: Vec<(String, BTreeSet<String>)>,
    pub states: Vec<(String, Vec<String>, Option<String>)>,
}

impl Settings {
    pub fn roles(&self, defs: &HashMap<String, Option<u32>>) -> BTreeMap<Role, String> {
        let mut roles = BTreeMap::new();
        let [(result, allocated)] = self.factories.as_slice() else {
            return roles;
        };
        let candidates: Vec<_> = self
            .states
            .iter()
            .filter(|(name, interfaces, _)| allocated.contains(name) && interfaces.contains(result))
            .collect();
        let [state] = candidates.as_slice() else {
            return roles;
        };
        let (name, interfaces, icon) = state;
        if defs.get(name) != Some(&Some(0)) || !is_interface(defs, result) {
            return roles;
        }
        roles.insert(Role::State, name.clone());
        roles.insert(Role::FactoryResult, result.clone());
        if let [other] = interfaces
            .iter()
            .filter(|value| *value != result)
            .collect::<Vec<_>>()
            .as_slice()
            && is_interface(defs, other)
        {
            roles.insert(Role::SettingsCell, (*other).clone());
        }
        if let Some(icon) = icon
            && defs.get(icon).is_some_and(Option::is_some)
        {
            roles.insert(Role::Icon, icon.clone());
        }
        roles
    }
}

fn is_interface(defs: &HashMap<String, Option<u32>>, name: &str) -> bool {
    defs.get(name)
        .copied()
        .flatten()
        .is_some_and(|kind| kind & 0x200 != 0)
}

/// FoTok's settings-state template declares the factory result first and the cell contract second.
pub(super) fn template_roles(source: &str) -> Vec<(Role, String)> {
    let mut roles = Vec::new();
    let lines = || source.lines().map(str::trim);
    let class = lines()
        .find(|line| line.starts_with(".class "))
        .and_then(|line| line.split_whitespace().last());
    if class == Some("Ldev/fotok/bridge/FoTokSettingsCellState;") {
        let interfaces: Vec<_> = lines()
            .filter_map(|line| line.strip_prefix(".implements "))
            .filter_map(|tail| tail.split_whitespace().next())
            .collect();
        if let [result, cell] = interfaces.as_slice() {
            roles.push((Role::FactoryResult, (*result).to_owned()));
            roles.push((Role::SettingsCell, (*cell).to_owned()));
        }
        let icon = |method: &str| {
            lines()
                .filter(|line| line.starts_with(".method "))
                .find_map(|line| line.split_whitespace().last()?.strip_prefix(method))
        };
        if let (Some(a), Some(b)) = (icon("LIZLLL()"), icon("LJ()"))
            && a == b
            && a.starts_with('L')
        {
            roles.push((Role::Icon, a.to_owned()));
        }
    } else if class == Some("Ldev/fotok/bridge/FoTokSupportGroupHook;") {
        for line in lines().filter(|line| line.starts_with(".method ")) {
            let Some(signature) = line.split_whitespace().last() else {
                continue;
            };
            for (method, role) in [
                ("patchOpenDebugState(", Role::State),
                ("rewriteTitle4582(", Role::State),
                ("highlightStyle4582(", Role::Icon),
            ] {
                if let Some((name, _)) = signature
                    .strip_prefix(method)
                    .and_then(|tail| tail.split_once(';'))
                    && name.starts_with('L')
                {
                    roles.push((role, format!("{name};")));
                }
            }
        }
    }
    roles
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn ambiguous_default_state_is_not_assigned() {
        let mut data = Settings {
            factories: vec![("I".into(), BTreeSet::from(["A".into(), "B".into()]))],
            states: vec![("A".into(), vec!["I".into(), "J".into()], None)],
        };
        let defs = HashMap::from([
            ("A".into(), Some(0)),
            ("B".into(), Some(0)),
            ("I".into(), Some(0x200)),
            ("J".into(), Some(0x200)),
        ]);
        assert_eq!(
            data.roles(&defs).get(&Role::State).map(String::as_str),
            Some("A")
        );
        data.states.push(("B".into(), vec!["I".into()], None));
        assert!(data.roles(&defs).is_empty());
    }
}
