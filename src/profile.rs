use serde::{Deserialize, Serialize};

#[derive(Debug, Clone, Serialize, Deserialize, Eq, PartialEq)]
pub struct RegionProfile {
    pub country_iso: String,
    pub sim_country_iso: String,
    pub network_country_iso: String,
    pub sim_operator: String,
    pub network_operator: String,
    pub sim_operator_name: String,
    pub network_operator_name: String,
    pub locale: String,
    pub language_tag: String,
    pub time_zone: String,
}

impl RegionProfile {
    pub fn ua() -> Self {
        Self {
            country_iso: "UA".to_string(),
            sim_country_iso: "ua".to_string(),
            network_country_iso: "ua".to_string(),
            sim_operator: "25503".to_string(),
            network_operator: "25503".to_string(),
            sim_operator_name: "Kyivstar".to_string(),
            network_operator_name: "Kyivstar".to_string(),
            locale: "uk_UA".to_string(),
            language_tag: "uk-UA".to_string(),
            time_zone: "Europe/Kyiv".to_string(),
        }
    }

    pub fn value_for_key(&self, key: &str) -> Option<&str> {
        match key {
            "country_iso" => Some(&self.country_iso),
            "sim_country_iso" => Some(&self.sim_country_iso),
            "network_country_iso" => Some(&self.network_country_iso),
            "sim_operator" => Some(&self.sim_operator),
            "network_operator" => Some(&self.network_operator),
            "sim_operator_name" => Some(&self.sim_operator_name),
            "network_operator_name" => Some(&self.network_operator_name),
            "locale" => Some(&self.locale),
            "language_tag" => Some(&self.language_tag),
            "time_zone" => Some(&self.time_zone),
            _ => None,
        }
    }
}

#[cfg(test)]
mod tests {
    use super::RegionProfile;

    #[test]
    fn ua_profile_uses_realistic_mobile_country_code() {
        let profile = RegionProfile::ua();

        assert_eq!(profile.country_iso, "UA");
        assert_eq!(profile.sim_operator, "25503");
        assert_eq!(profile.network_country_iso, "ua");
    }
}
