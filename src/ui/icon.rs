use serde::{Deserialize, Serialize};

#[derive(Debug, Clone, Copy, Serialize, Deserialize, Eq, PartialEq)]
#[serde(rename_all = "snake_case")]
pub enum ResourceKind {
    Drawable,
    Mipmap,
    Raw,
}

#[derive(Debug, Clone, Serialize, Deserialize, Eq, PartialEq)]
pub struct ResourceRef {
    #[serde(skip_serializing_if = "Option::is_none")]
    pub package: Option<String>,
    pub kind: ResourceKind,
    pub name: String,
}

#[derive(Debug, Clone, Serialize, Deserialize, Eq, PartialEq)]
pub struct SvgIcon {
    pub name: String,
    pub data: String,
}

#[derive(Debug, Clone, Serialize, Deserialize, Eq, PartialEq)]
#[serde(tag = "kind", rename_all = "snake_case")]
pub enum IconTint {
    Attr { value: String },
    Color { value: String },
}

impl IconTint {
    pub fn attr(value: impl Into<String>) -> Self {
        Self::Attr {
            value: value.into(),
        }
    }

    pub fn color(value: impl Into<String>) -> Self {
        Self::Color {
            value: value.into(),
        }
    }
}

#[derive(Debug, Clone, Serialize, Deserialize, Eq, PartialEq)]
#[serde(tag = "kind", rename_all = "snake_case")]
pub enum IconSpec {
    None,
    Svg {
        svg: SvgIcon,
        #[serde(skip_serializing_if = "Option::is_none")]
        tint: Option<IconTint>,
    },
    ResourceName {
        resource: ResourceRef,
        #[serde(skip_serializing_if = "Option::is_none")]
        tint: Option<IconTint>,
    },
    ResourceId {
        id: i32,
        #[serde(skip_serializing_if = "Option::is_none")]
        tint: Option<IconTint>,
    },
}

impl IconSpec {
    pub fn none() -> Self {
        Self::None
    }

    pub fn is_none(&self) -> bool {
        matches!(self, Self::None)
    }

    pub fn svg(name: impl Into<String>, data: impl Into<String>) -> Self {
        Self::Svg {
            svg: SvgIcon {
                name: name.into(),
                data: data.into(),
            },
            tint: None,
        }
    }

    pub fn resource_name(kind: ResourceKind, name: impl Into<String>) -> Self {
        Self::ResourceName {
            resource: ResourceRef {
                package: None,
                kind,
                name: name.into(),
            },
            tint: None,
        }
    }

    pub fn resource_id(id: i32) -> Self {
        Self::ResourceId { id, tint: None }
    }

    pub fn with_tint(mut self, tint: IconTint) -> Self {
        match &mut self {
            Self::None => {}
            Self::Svg {
                svg: _,
                tint: current,
            }
            | Self::ResourceName {
                resource: _,
                tint: current,
            }
            | Self::ResourceId {
                id: _,
                tint: current,
            } => *current = Some(tint),
        }

        self
    }
}

#[cfg(test)]
mod tests {
    use serde_json::Value;

    use super::{IconSpec, IconTint, ResourceKind};

    #[test]
    fn resource_name_icon_serializes_resource_and_tint() {
        let icon = IconSpec::resource_name(ResourceKind::Raw, "icon_2pt_settings_stroke")
            .with_tint(IconTint::attr("a1l"));

        let json = serde_json::to_value(&icon).expect("serialize icon spec");

        assert_eq!(json["kind"], Value::String("resource_name".to_string()));
        assert_eq!(json["resource"]["kind"], Value::String("raw".to_string()));
        assert_eq!(
            json["resource"]["name"],
            Value::String("icon_2pt_settings_stroke".to_string())
        );
        assert_eq!(json["tint"]["kind"], Value::String("attr".to_string()));
        assert_eq!(json["tint"]["value"], Value::String("a1l".to_string()));
    }

    #[test]
    fn svg_icon_preserves_name_and_data() {
        let icon = IconSpec::svg("bolt", r#"<svg viewBox="0 0 24 24"/>"#);

        let json = serde_json::to_value(&icon).expect("serialize svg icon");

        assert_eq!(json["kind"], Value::String("svg".to_string()));
        assert_eq!(json["svg"]["name"], Value::String("bolt".to_string()));
        assert_eq!(
            json["svg"]["data"],
            Value::String(r#"<svg viewBox="0 0 24 24"/>"#.to_string())
        );
    }

    #[test]
    fn resource_id_icon_serializes_id_directly() {
        let icon = IconSpec::resource_id(123);

        let json = serde_json::to_value(&icon).expect("serialize resource id icon");

        assert_eq!(json["kind"], Value::String("resource_id".to_string()));
        assert_eq!(json["id"], Value::Number(123.into()));
    }
}
