use crate::smali_patcher::transforms::TransformResult;
use regex::{Captures, Regex};

use super::comments::declares_smali_class;

pub(in crate::smali_patcher) fn patch_support_list_at_state_convergence(
    content: &str,
) -> TransformResult<'_> {
    let method_pattern = Regex::new(
        r#"(?ms)^\.method[^\n]*\bdefaultState\(\)L[^;\n]+;[ \t]*\n.*?^\.end method[ \t]*$"#,
    )?;
    let convergence_pattern = Regex::new(
        r#"(?m)(?P<label>^[ \t]*:(?P<label_name>goto_[A-Za-z0-9_]+)[ \t]*\n)(?P<new>(?P<indent>[ \t]*)new-instance[ \t]+(?P<state>[vp]\d+),[ \t]+(?P<state_type>L[^;\s]+;)[ \t]*\n)(?P<gap>(?:(?:[ \t]*|[ \t]*\.line[^\n]*)\n)*)(?P<constructor>[ \t]*invoke-direct(?:/range)?[ \t]+\{(?P<constructor_state>[vp]\d+),[ \t]*(?P<list>[vp]\d+)\},[ \t]*(?P<constructor_type>L[^;\s]+;)-><init>\(Ljava/util/List;\)V)"#,
    )?;

    for method_match in method_pattern.find_iter(content) {
        let method = method_match.as_str();
        for captures in convergence_pattern.captures_iter(method) {
            let state_register = captures.name("state").expect("state capture").as_str();
            let constructor_state = captures
                .name("constructor_state")
                .expect("constructor state capture")
                .as_str();
            let state_type = captures
                .name("state_type")
                .expect("state type capture")
                .as_str();
            let constructor_type = captures
                .name("constructor_type")
                .expect("constructor type capture")
                .as_str();
            if state_register != constructor_state || state_type != constructor_type {
                continue;
            }

            let label_name = captures
                .name("label_name")
                .expect("label name capture")
                .as_str();
            let goto_pattern = Regex::new(&format!(
                r#"(?m)^[ \t]*goto(?:/16)?[ \t]+:{}[ \t]*$"#,
                regex::escape(label_name)
            ))?;
            if !goto_pattern.is_match(method) {
                continue;
            }

            let full_match = captures.get(0).expect("convergence capture");
            let label = captures.name("label").expect("label capture").as_str();
            let indent = captures.name("indent").expect("indent capture").as_str();
            let list_register = captures.name("list").expect("list capture").as_str();
            let original_new = captures.name("new").expect("new capture").as_str();
            let gap = captures.name("gap").expect("gap capture").as_str();
            let constructor = captures
                .name("constructor")
                .expect("constructor capture")
                .as_str();
            let injection = format!(
                concat!(
                    "{label}",
                    "{indent}new-instance {state}, Ljava/util/ArrayList;\n\n",
                    "{indent}invoke-direct {{{state}, {list}}}, ",
                    "Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V\n\n",
                    "{indent}invoke-static {{{state}}}, ",
                    "Ldev/fotok/bridge/FoTokSupportGroupHook;->",
                    "appendOpenDebugRvmp(Ljava/util/List;)V\n\n",
                    "{indent}move-object {list}, {state}\n\n",
                    "{original_new}{gap}{constructor}"
                ),
                label = label,
                indent = indent,
                state = state_register,
                list = list_register,
                original_new = original_new,
                gap = gap,
                constructor = constructor
            );
            let mut patched_method = String::with_capacity(method.len() + injection.len());
            patched_method.push_str(&method[..full_match.start()]);
            patched_method.push_str(&injection);
            patched_method.push_str(&method[full_match.end()..]);

            let mut patched = String::with_capacity(content.len() + injection.len());
            patched.push_str(&content[..method_match.start()]);
            patched.push_str(&patched_method);
            patched.push_str(&content[method_match.end()..]);
            return Ok((patched.into(), 1));
        }
    }

    Ok((content.into(), 0))
}

pub(in crate::smali_patcher) fn patch_open_debug_state_title(content: &str) -> TransformResult<'_> {
    if !content.contains("OpenDebugCellState(eventSink=")
        || !content.contains(r#"", titleValue=""#)
        || !content.contains(r#"", action=""#)
        || !content.contains("Lkotlin/jvm/functions/Function2<")
        || !content.contains("Landroid/content/Context;")
    {
        return Ok((content.into(), 0));
    }

    let class_pattern = Regex::new(r#"(?m)^\.class[^\n]*[ \t](?P<class>L[^;\s]+;)[ \t]*$"#)?;
    let title_field_pattern = Regex::new(
        r#"(?s)const-string\s+[vp]\d+,\s*", titleValue=".*?iget-object\s+[vp]\d+,\s*p0,\s*(?P<owner>L[^;\s]+;)->(?P<field>[^\s:]+):Ljava/lang/String;"#,
    )?;
    let Some(class_captures) = class_pattern.captures(content) else {
        return Ok((content.into(), 0));
    };
    let Some(field_captures) = title_field_pattern.captures(content) else {
        return Ok((content.into(), 0));
    };
    let class_type = class_captures
        .name("class")
        .expect("state class capture")
        .as_str();
    let field_owner = field_captures
        .name("owner")
        .expect("title field owner capture")
        .as_str();
    if class_type != field_owner {
        return Ok((content.into(), 0));
    }

    let field_name = field_captures
        .name("field")
        .expect("title field capture")
        .as_str();
    let getter_pattern = Regex::new(&format!(
        concat!(
            r#"(?m)(?P<header>^\.method[^\n]*\(\)Ljava/lang/String;[ \t]*\n"#,
            r#"[ \t]+\.registers[ \t]+\d+[ \t]*\n)"#,
            r#"(?P<before>(?:(?:[ \t]*|[ \t]*\.line[^\n]*)\n)*)"#,
            r#"(?P<indent>[ \t]*)iget-object[ \t]+(?P<value>[vp]\d+),"#,
            r#"[ \t]*p0,[ \t]*{}->{}:Ljava/lang/String;[ \t]*\n"#,
            r#"(?P<between>(?:(?:[ \t]*|[ \t]*\.line[^\n]*)\n)*)"#,
            r#"(?P<return_indent>[ \t]*)return-object[ \t]+"#,
            r#"(?P<returned>[vp]\d+)[ \t]*\n"#,
            r#"(?P<end>[ \t]*\.end method)"#
        ),
        regex::escape(class_type),
        regex::escape(field_name)
    ))?;
    let Some(captures) = getter_pattern.captures(content) else {
        return Ok((content.into(), 0));
    };
    let value_register = captures
        .name("value")
        .expect("title value capture")
        .as_str();
    let returned_register = captures
        .name("returned")
        .expect("returned title capture")
        .as_str();
    if value_register != returned_register {
        return Ok((content.into(), 0));
    }

    let full_match = captures.get(0).expect("title getter capture");
    let replacement = format!(
        concat!(
            "{header}{before}{indent}const-string {value}, \"FoTok\"\n",
            "{between}{return_indent}return-object {returned}\n{end}"
        ),
        header = captures
            .name("header")
            .expect("getter header capture")
            .as_str(),
        before = captures
            .name("before")
            .expect("getter prefix capture")
            .as_str(),
        indent = captures
            .name("indent")
            .expect("getter indent capture")
            .as_str(),
        value = value_register,
        between = captures
            .name("between")
            .expect("getter return gap capture")
            .as_str(),
        return_indent = captures
            .name("return_indent")
            .expect("return indent capture")
            .as_str(),
        returned = returned_register,
        end = captures.name("end").expect("getter end capture").as_str()
    );
    let mut patched = String::with_capacity(content.len() + replacement.len());
    patched.push_str(&content[..full_match.start()]);
    patched.push_str(&replacement);
    patched.push_str(&content[full_match.end()..]);
    Ok((patched.into(), 1))
}

pub(in crate::smali_patcher) fn patch_open_debug_compose_title(
    content: &str,
) -> TransformResult<'_> {
    if !content.contains("OpenDebugCellVM")
        || !content.contains("Landroid/content/Context;->getString(I)Ljava/lang/String;")
    {
        return Ok((content.into(), 0));
    }

    let method_pattern = Regex::new(
        r#"(?ms)^(?P<method>\.method public static final [^\n(]+\((?P<state_type>L[^;\s]+;)[^)]*\)V[ \t]*\n.*?^\.end method[ \t]*$)"#,
    )?;
    let title_id_pattern = Regex::new(
        r#"(?m)^[ \t]*iget-object[ \t]+(?P<id>[vp]\d+),[ \t]*(?P<state>[vp]\d+),[ \t]*(?P<owner>L[^;\s]+;)->[^\s:]+:Ljava/lang/Integer;[ \t]*$"#,
    )?;
    let get_string_pattern = Regex::new(
        r#"(?m)(?P<get_string>^[ \t]*invoke-virtual[ \t]+\{[vp]\d+,[ \t]*(?P<id>[vp]\d+)\},[ \t]*Landroid/content/Context;->getString\(I\)Ljava/lang/String;[ \t]*\n(?P<gap>(?:(?:[ \t]*|[ \t]*\.line[^\n]*)\n)*)(?P<move>(?P<indent>[ \t]*)move-result-object[ \t]+(?P<title>[vp]\d+)[ \t]*$))"#,
    )?;

    for method_captures in method_pattern.captures_iter(content) {
        let method_match = method_captures
            .name("method")
            .expect("compose title method capture");
        let method = method_match.as_str();
        if method.contains("FoTok") {
            continue;
        }
        let Some(title_id_captures) = title_id_pattern.captures(method) else {
            continue;
        };
        let state_type = method_captures
            .name("state_type")
            .expect("compose state type capture")
            .as_str();
        let field_owner = title_id_captures
            .name("owner")
            .expect("title id owner capture")
            .as_str();
        if state_type != field_owner {
            continue;
        }

        let state_register = title_id_captures
            .name("state")
            .expect("compose state register capture")
            .as_str();
        if state_register != "p0" {
            let state_alias_pattern = Regex::new(&format!(
                r#"(?m)^[ \t]*move-object(?:/from16)?[ \t]+{},[ \t]*p0[ \t]*$"#,
                regex::escape(state_register)
            ))?;
            if !state_alias_pattern.is_match(method) {
                continue;
            }
        }

        let title_id_register = title_id_captures
            .name("id")
            .expect("title id register capture")
            .as_str();
        let int_value_pattern = Regex::new(&format!(
            r#"(?m)^[ \t]*invoke-virtual[ \t]+\{{{}\}},[ \t]*Ljava/lang/Integer;->intValue\(\)I[ \t]*$"#,
            regex::escape(title_id_register)
        ))?;
        if !int_value_pattern.is_match(method) {
            continue;
        }

        let Some(get_string_captures) = get_string_pattern.captures(method) else {
            continue;
        };
        let string_id_register = get_string_captures
            .name("id")
            .expect("getString id capture")
            .as_str();
        if title_id_register != string_id_register {
            continue;
        }

        let get_string_match = get_string_captures
            .name("get_string")
            .expect("getString sequence capture");
        let title_register = get_string_captures
            .name("title")
            .expect("compose title register capture")
            .as_str();
        let indent = get_string_captures
            .name("indent")
            .expect("compose title indent capture")
            .as_str();
        let injection = format!(
            "{get_string}\n\n{indent}const-string {title}, \"FoTok\"",
            get_string = get_string_match.as_str(),
            indent = indent,
            title = title_register
        );
        let mut patched_method = String::with_capacity(method.len() + injection.len());
        patched_method.push_str(&method[..get_string_match.start()]);
        patched_method.push_str(&injection);
        patched_method.push_str(&method[get_string_match.end()..]);

        let mut patched = String::with_capacity(content.len() + injection.len());
        patched.push_str(&content[..method_match.start()]);
        patched.push_str(&patched_method);
        patched.push_str(&content[method_match.end()..]);
        return Ok((patched.into(), 1));
    }

    Ok((content.into(), 0))
}

pub(in crate::smali_patcher) fn patch_open_debug_process_event_click(
    content: &str,
) -> TransformResult<'_> {
    let process_event = "processEvent(Lcom/ss/android/ugc/aweme/setting/ui/rvmpcompose/group/support/cells/OpenDebugCellEvent;)V";
    let is_current_handler = content.contains(process_event) && content.contains("OpenDebugCellVM");
    let is_legacy_handler = content.contains(".class public final synthetic LX/0lHO;")
        && content.contains("OpenDebugCellVM");
    if !(is_current_handler || is_legacy_handler)
        || content.contains("FoTokSettingsLauncher;->open(Landroid/content/Context;)V")
    {
        return Ok((content.into(), 0));
    }

    let method_pattern = Regex::new(
        r#"(?ms)^\.method[^\n]*\binvoke\(Ljava/lang/Object;\)Ljava/lang/Object;[ \t]*\n.*?^\.end method[ \t]*$"#,
    )?;
    let interface_pattern =
        Regex::new(r#"(?m)^[ \t]*check-cast[ \t]+p1,[ \t]*(?P<event>L[^;\s]+;)[ \t]*$"#)?;
    let click_pattern = Regex::new(
        r#"(?ms)^[ \t]*instance-of[ \t]+[vp]\d+,[ \t]*p1,[ \t]*(?P<instance_event>L[^;\s]+;)[ \t]*$.*?^(?P<cast>(?P<indent>[ \t]*)check-cast[ \t]+p1,[ \t]*(?P<cast_event>L[^;\s]+;)[ \t]*)$"#,
    )?;

    for method_match in method_pattern.find_iter(content) {
        let method = method_match.as_str();
        let Some(interface_captures) = interface_pattern.captures(method) else {
            continue;
        };
        let Some(click_captures) = click_pattern.captures(method) else {
            continue;
        };
        let interface_event = interface_captures
            .name("event")
            .expect("event interface capture")
            .as_str();
        let instance_event = click_captures
            .name("instance_event")
            .expect("instance event capture")
            .as_str();
        let cast_event = click_captures
            .name("cast_event")
            .expect("cast event capture")
            .as_str();
        if interface_event == instance_event || instance_event != cast_event {
            continue;
        }

        let cast_match = click_captures.name("cast").expect("event cast capture");
        let indent = click_captures
            .name("indent")
            .expect("event cast indent capture")
            .as_str();
        let injection = format!(
            concat!(
                "{cast}\n\n",
                "{indent}iget-object p1, p1, {event}->LIZ:Landroid/content/Context;\n\n",
                "{indent}invoke-static {{p1}}, ",
                "Ldev/fotok/bridge/FoTokSettingsLauncher;->",
                "open(Landroid/content/Context;)V"
            ),
            cast = cast_match.as_str(),
            indent = indent,
            event = cast_event
        );
        let mut patched_method = String::with_capacity(method.len() + injection.len());
        patched_method.push_str(&method[..cast_match.start()]);
        patched_method.push_str(&injection);
        patched_method.push_str(&method[cast_match.end()..]);

        let mut patched = String::with_capacity(content.len() + injection.len());
        patched.push_str(&content[..method_match.start()]);
        patched.push_str(&patched_method);
        patched.push_str(&content[method_match.end()..]);
        return Ok((patched.into(), 1));
    }

    Ok((content.into(), 0))
}

pub(in crate::smali_patcher) fn patch_open_debug_action_click(
    content: &str,
) -> TransformResult<'_> {
    if !content.contains(
        "check-cast p0, Lcom/ss/android/ugc/aweme/setting/ui/rvmpcompose/group/support/cells/OpenDebugCellVM;",
    ) {
        return Ok((content.into(), 0));
    }

    let method_pattern = Regex::new(
        r#"(?ms)^\.method public static final invoke\$\d+\(Lkotlin/jvm/internal/[^;]+;Ljava/lang/Object;Ljava/lang/Object;\)Ljava/lang/Object;[ \t]*\n.*?^\.end method[ \t]*$"#,
    )?;
    let open_debug_cast = "check-cast p0, Lcom/ss/android/ugc/aweme/setting/ui/rvmpcompose/group/support/cells/OpenDebugCellVM;";
    let unit_pattern = Regex::new(
        r#"(?m)^(?P<unit>(?P<indent>[ \t]*)sget-object[ \t]+p0,[ \t]*Lkotlin/Unit;->LIZ:Lkotlin/Unit;[ \t]*)$"#,
    )?;

    for method_match in method_pattern.find_iter(content) {
        let method = method_match.as_str();
        if !method.contains(open_debug_cast)
            || !method
                .contains("invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;")
            || method.contains("FoTokSettingsLauncher;->open(Landroid/content/Context;)V")
        {
            continue;
        }
        let Some(unit_captures) = unit_pattern.captures(method) else {
            continue;
        };
        let unit_match = unit_captures.name("unit").expect("unit capture");
        let indent = unit_captures
            .name("indent")
            .expect("unit indent capture")
            .as_str();
        let injection = format!(
            concat!(
                "{indent}check-cast p1, Landroid/content/Context;\n\n",
                "{indent}invoke-static {{p1}}, ",
                "Ldev/fotok/bridge/FoTokSettingsLauncher;->",
                "open(Landroid/content/Context;)V\n\n",
                "{unit}"
            ),
            indent = indent,
            unit = unit_match.as_str()
        );
        let mut patched_method = String::with_capacity(method.len() + injection.len());
        patched_method.push_str(&method[..unit_match.start()]);
        patched_method.push_str(&injection);
        patched_method.push_str(&method[unit_match.end()..]);

        let mut patched = String::with_capacity(content.len() + injection.len());
        patched.push_str(&content[..method_match.start()]);
        patched.push_str(&patched_method);
        patched.push_str(&content[method_match.end()..]);
        return Ok((patched.into(), 1));
    }

    Ok((content.into(), 0))
}

pub(in crate::smali_patcher) fn patch_open_debug_state_icon(content: &str) -> TransformResult<'_> {
    const ICON_RESOURCE_METHOD: &str = "FoTokSettingsIcon;->resourceId()I";
    if !content.contains("OpenDebugCellState(eventSink=") || content.contains(ICON_RESOURCE_METHOD)
    {
        return Ok((content.into(), 0));
    }

    let class_pattern = Regex::new(r#"(?m)^\.class[^\n]*[ \t](?P<class>L[^;\s]+;)[ \t]*$"#)?;
    let constructor_pattern = Regex::new(
        r#"(?ms)^\.method[^\n]*\bconstructor <init>\([^)]*\)V[ \t]*\n.*?^\.end method[ \t]*$"#,
    )?;
    let icon_source_pattern = Regex::new(
        r#"(?m)^(?P<indent>[ \t]*)sget-object[ \t]+(?P<icon>[vp]\d+),[ \t]+L[^;\s]+;->[^\s:]+:(?P<type>L[^;\s]+;)[ \t]*$"#,
    )?;
    let Some(class_captures) = class_pattern.captures(content) else {
        return Ok((content.into(), 0));
    };
    let class_type = class_captures
        .name("class")
        .expect("OpenDebug state class capture")
        .as_str();

    for constructor_match in constructor_pattern.find_iter(content) {
        let constructor = constructor_match.as_str();
        let Some(source_captures) = icon_source_pattern.captures(constructor) else {
            continue;
        };
        let source_match = source_captures
            .get(0)
            .expect("OpenDebug icon source capture");
        let icon_register = source_captures
            .name("icon")
            .expect("OpenDebug icon register capture")
            .as_str();
        if icon_register == "v0" {
            continue;
        }
        let icon_type = source_captures
            .name("type")
            .expect("OpenDebug icon type capture")
            .as_str();
        let icon_store_pattern = Regex::new(&format!(
            r#"(?m)^[ \t]*iput-object[ \t]+{},[ \t]*p0,[ \t]*{}->[^\s:]+:{}[ \t]*$"#,
            regex::escape(icon_register),
            regex::escape(class_type),
            regex::escape(icon_type)
        ))?;
        if icon_store_pattern.find_iter(constructor).count() != 2 {
            continue;
        }

        let indent = source_captures
            .name("indent")
            .expect("OpenDebug icon indent capture")
            .as_str();
        let replacement = format!(
            concat!(
                "{indent}invoke-static {{}}, ",
                "Ldev/fotok/bridge/FoTokSettingsIcon;->resourceId()I\n\n",
                "{indent}move-result v0\n\n",
                "{indent}new-instance {icon}, {icon_type}\n\n",
                "{indent}invoke-direct {{{icon}, v0}}, {icon_type}-><init>(I)V"
            ),
            indent = indent,
            icon = icon_register,
            icon_type = icon_type
        );
        let mut patched_constructor = String::with_capacity(constructor.len() + replacement.len());
        patched_constructor.push_str(&constructor[..source_match.start()]);
        patched_constructor.push_str(&replacement);
        patched_constructor.push_str(&constructor[source_match.end()..]);

        let mut patched = String::with_capacity(content.len() + replacement.len());
        patched.push_str(&content[..constructor_match.start()]);
        patched.push_str(&patched_constructor);
        patched.push_str(&content[constructor_match.end()..]);
        return Ok((patched.into(), 1));
    }

    Ok((content.into(), 0))
}

pub(in crate::smali_patcher) fn patch_tux_icon_drawable_resolver(
    content: &str,
) -> TransformResult<'_> {
    const TUX_ICON_CLASS: &str = "Lcom/bytedance/tux/drawable/TuxIconDrawable;";
    const RESOLVER_METHOD: &str = "FoTokSettingsIcon;->resolve(";
    if !declares_smali_class(content, TUX_ICON_CLASS) {
        return Ok((content.into(), 0));
    }

    let constructor_pattern = Regex::new(
        r#"(?ms)^\.method public constructor <init>\(Landroid/content/Context;I\)V[ \t]*\n.*?^\.end method[ \t]*$"#,
    )?;
    let drawable_store_pattern = Regex::new(&format!(
        r#"(?m)^(?P<store>(?P<indent>[ \t]*)iput-object[ \t]+(?P<drawable>[vp]\d+),[ \t]*p0,[ \t]*(?P<field>{}->[^\s:]+:Landroid/graphics/drawable/Drawable;)[ \t]*)$"#,
        regex::escape(TUX_ICON_CLASS)
    ))?;
    let Some(constructor_match) = constructor_pattern.find(content) else {
        return Ok((content.into(), 0));
    };
    let constructor = constructor_match.as_str();
    let Some(store_captures) = drawable_store_pattern.captures(constructor) else {
        return Ok((content.into(), 0));
    };
    let field = &store_captures["field"];
    if content.contains(RESOLVER_METHOD) {
        return patch_tux_icon_state(content, field);
    }
    let store_match = store_captures
        .name("store")
        .expect("Tux drawable store capture");
    let indent = store_captures
        .name("indent")
        .expect("Tux drawable indent capture")
        .as_str();
    let drawable_register = store_captures
        .name("drawable")
        .expect("Tux drawable register capture")
        .as_str();
    let injection = format!(
        concat!(
            "{indent}invoke-static {{p1, p2, {drawable}}}, ",
            "Ldev/fotok/bridge/FoTokSettingsIcon;->",
            "resolve(Landroid/content/Context;ILandroid/graphics/drawable/Drawable;)",
            "Landroid/graphics/drawable/Drawable;\n\n",
            "{indent}move-result-object {drawable}\n\n",
            "{store}"
        ),
        indent = indent,
        drawable = drawable_register,
        store = store_match.as_str()
    );
    let mut patched_constructor = String::with_capacity(constructor.len() + injection.len());
    patched_constructor.push_str(&constructor[..store_match.start()]);
    patched_constructor.push_str(&injection);
    patched_constructor.push_str(&constructor[store_match.end()..]);

    let mut patched = String::with_capacity(content.len() + injection.len());
    patched.push_str(&content[..constructor_match.start()]);
    patched.push_str(&patched_constructor);
    patched.push_str(&content[constructor_match.end()..]);
    let (patched, _) = patch_tux_icon_state(&patched, field)?;
    Ok((patched.into_owned().into(), 1))
}

fn patch_tux_icon_state<'a>(content: &'a str, field: &str) -> TransformResult<'a> {
    if content.contains(":fotok_stock_stateful") {
        return Ok((content.into(), 0));
    }
    // Both supported Tux versions reserve v0 and only consult their tint list here.
    // Leave their original return logic in place for ordinary drawables and tint changes.
    let stateful =
        Regex::new(r"(?m)(^\.method public final isStateful\(\)Z\n    \.registers 2\n)")?;
    let change =
        Regex::new(r"(?m)(^\.method public final onStateChange\(\[I\)Z\n    \.registers 3\n)")?;
    if !stateful.is_match(content) || !change.is_match(content) {
        return Ok((content.into(), 0));
    }
    let wrapper = "Ldev/fotok/bridge/FoTokSettingsIconDrawable;";
    let load = format!("    iget-object v0, p0, {field}");
    let is_stateful = format!(
        "$1\n{load}\n    instance-of v0, v0, {wrapper}\n    if-eqz v0, :fotok_stock_stateful\n{load}\n    invoke-virtual {{v0}}, Landroid/graphics/drawable/Drawable;->isStateful()Z\n    move-result v0\n    if-eqz v0, :fotok_stock_stateful\n    return v0\n    :fotok_stock_stateful\n"
    );
    let on_change = format!(
        "$1\n{load}\n    instance-of v0, v0, {wrapper}\n    if-eqz v0, :fotok_stock_state\n{load}\n    invoke-virtual {{v0, p1}}, Landroid/graphics/drawable/Drawable;->setState([I)Z\n    move-result v0\n    if-eqz v0, :fotok_stock_state\n    invoke-virtual {{p0}}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V\n    :fotok_stock_state\n"
    );
    let patched = stateful.replace(content, is_stateful.as_str());
    Ok((
        change
            .replace(&patched, on_change.as_str())
            .into_owned()
            .into(),
        1,
    ))
}

pub(in crate::smali_patcher) fn patch_fotok_compose_support_menu(
    content: &str,
) -> TransformResult<'_> {
    let support_markers = [
        "SupportGroupVM",
        "OpenDebug",
        "OpenDebugCellState(eventSink=",
        "Lcom/bytedance/tux/drawable/TuxIconDrawable;",
        "LX/0lFx;",
        "LX/0lHM;",
        "LX/0lHM;",
        "LX/0lHM;",
        "LX/0lHO;",
        "LX/0lHO;",
        "AwS408S0200000_3;",
    ];
    if !support_markers
        .iter()
        .any(|marker| content.contains(marker))
    {
        return Ok((content.into(), 0));
    }

    let mut patched = content.to_string();
    let mut replacements = 0;

    let (state_icon_patched, state_icon_replacements) = patch_open_debug_state_icon(&patched)?;
    if state_icon_replacements > 0 {
        patched = state_icon_patched.into_owned();
        replacements += state_icon_replacements;
    }

    let (tux_icon_patched, tux_icon_replacements) = patch_tux_icon_drawable_resolver(&patched)?;
    if tux_icon_replacements > 0 {
        patched = tux_icon_patched.into_owned();
        replacements += tux_icon_replacements;
    }

    if patched.contains(
        ".class public final Lcom/ss/android/ugc/aweme/setting/ui/rvmpcompose/group/support/SupportGroupVM;",
    ) && !patched.contains("FoTokSupportGroupHook;->appendOpenDebugRvmp")
    {
        let (converged, convergence_replacements) =
            patch_support_list_at_state_convergence(&patched)?;
        if convergence_replacements > 0 {
            patched = converged.into_owned();
            replacements += convergence_replacements;
        }
    }

    if patched.contains(
        ".class public final Lcom/ss/android/ugc/aweme/setting/ui/rvmpcompose/group/support/SupportGroupVM;",
    ) && !patched.contains("FoTokSupportGroupHook;->appendOpenDebugRvmp")
    {
        let support_list_pattern = Regex::new(
            r#"(?m)(?P<about>\s+sget-object [vp]\d+, LX/1MWA;->ABOUT:LX/1MWA;\s+\n\s+invoke-virtual \{(?P<list_reg>[vp]\d+), [vp]\d+\}, LX/05tj;->add\(Ljava/lang/Object;\)Z)"#,
        )?;
        let listed = support_list_pattern.replace(&patched, |captures: &Captures<'_>| {
            let about = captures.name("about").expect("about add capture").as_str();
            let list_reg = captures.name("list_reg").expect("support list capture").as_str();
            format!(
                "{about}\n\n    invoke-static {{{list_reg}}}, Ldev/fotok/bridge/FoTokSupportGroupHook;->appendOpenDebugRvmp(Ljava/util/List;)V"
            )
        });
        if listed != patched {
            patched = listed.into_owned();
            replacements += 1;
        }

        let support_list_4582_pattern = Regex::new(
            r#"(?m)(?P<about>\s+sget-object (?P<item>[vp]\d+), LX/1MWA;->ABOUT:LX/1MWA;\s+\n\s+invoke-virtual \{(?P<list>[vp]\d+), (?P<added>[vp]\d+)\}, LX/05tj;->add\(Ljava/lang/Object;\)Z)"#,
        )?;
        let listed_4582 =
            support_list_4582_pattern.replace(&patched, |captures: &Captures<'_>| {
                let about = captures.name("about").expect("about add capture").as_str();
                let item_reg = captures.name("item").expect("about item capture").as_str();
                let added_reg = captures.name("added").expect("about added capture").as_str();
                if item_reg != added_reg {
                    return about.to_string();
                }
                let list_reg = captures.name("list").expect("support list capture").as_str();
                format!(
                    "{about}\n\n    sget-object v0, LX/1MWA;->OPEN_DEBUG:LX/1MWA;\n\n    invoke-virtual {{{list_reg}, v0}}, LX/05tj;->add(Ljava/lang/Object;)Z"
                )
            });
        if listed_4582 != patched {
            patched = listed_4582.into_owned();
            replacements += 1;
        }

        if !patched.contains("FoTokSupportGroupHook;->appendOpenDebugRvmp") {
            let support_list_4593_pattern = Regex::new(
                r#"(?m)(?P<filtered>\s+invoke-static \{v0\}, LX/1GNb;->LIZIZ\(Ljava/util/List;\)Ljava/util/List;\s+\n\s+move-result-object (?P<list>[vp]\d+))(?P<goto>\s+\n\s+goto/16 :goto_8)"#,
            )?;
            let listed_4593 =
                support_list_4593_pattern.replace(&patched, |captures: &Captures<'_>| {
                    let filtered = captures
                        .name("filtered")
                        .expect("filtered list capture")
                        .as_str();
                    let list_reg = captures.name("list").expect("support list capture").as_str();
                    let goto = captures.name("goto").expect("support list goto").as_str();
                    format!(
                        concat!(
                            "{filtered}\n\n",
                            "    new-instance v5, Ljava/util/ArrayList;\n\n",
                            "    invoke-direct {{v5, {list_reg}}}, ",
                            "Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V\n\n",
                            "    invoke-static {{v5}}, ",
                            "Ldev/fotok/bridge/FoTokSupportGroupHook;->",
                            "appendOpenDebugRvmp(Ljava/util/List;)V\n\n",
                            "    move-object {list_reg}, v5",
                            "{goto}"
                        ),
                        filtered = filtered,
                        list_reg = list_reg,
                        goto = goto
                    )
                });
            if listed_4593 != patched {
                patched = listed_4593.into_owned();
                replacements += 1;
            }
        }
    }

    let (titled_state, title_state_replacements) = patch_open_debug_state_title(&patched)?;
    if title_state_replacements > 0 {
        patched = titled_state.into_owned();
        replacements += title_state_replacements;
    }

    let (titled_compose, title_compose_replacements) = patch_open_debug_compose_title(&patched)?;
    if title_compose_replacements > 0 {
        patched = titled_compose.into_owned();
        replacements += title_compose_replacements;
    }

    if patched.contains(".class public final LX/0lFx;") {
        let about_pattern = Regex::new(
            r#"(?s)(?P<about>\s+invoke-static/range \{v9 \.\. v14\}, LX/0l6l;->LIZIZ\(ZZLcom/ss/android/ugc/aweme/setting/ui/rvmpcompose/group/support/cells/AboutCellVM;LX/009W;II\)V\s+\n\s+invoke-virtual \{v6, v3\}, LX/01XG;->LJJJJJL\(Z\)V)(?P<goto>\s+\n\s+goto :goto_49)"#,
        )?;
        let injected = about_pattern.replace(&patched, "${about}\n\n    const v1, 0x6bfd82ee\n\n    invoke-virtual {v6, v1}, LX/01XG;->LJJIIJZLJL(I)V\n\n    const/4 v11, 0x0\n\n    shr-int/lit8 v1, v2, 0x3\n\n    and-int/lit8 v13, v1, 0xe\n\n    and-int/lit8 v1, v1, 0x70\n\n    or-int/2addr v13, v1\n\n    const/4 v14, 0x4\n\n    move-object v12, v6\n\n    invoke-static/range {v9 .. v14}, LX/0lHM;->LIZIZ(ZZLcom/ss/android/ugc/aweme/setting/ui/rvmpcompose/group/support/cells/OpenDebugCellVM;LX/009W;II)V\n\n    invoke-virtual {v6, v3}, LX/01XG;->LJJJJJL(Z)V${goto}");
        if injected != patched {
            patched = injected.into_owned();
            replacements += 1;
        }
    }

    if patched.contains(".class public final LX/0lHM;")
        && !patched.contains("const-string v11, \"FoTok\"")
    {
        let title_4593_pattern = Regex::new(
            r#"(?m)(?P<get_string>\s+invoke-virtual \{v1, v0\}, Landroid/content/Context;->getString\(I\)Ljava/lang/String;\s+\n\s+move-result-object v11)"#,
        )?;
        let titled_4593 = title_4593_pattern
            .replace(&patched, "${get_string}\n\n    const-string v11, \"FoTok\"");
        if titled_4593 != patched {
            patched = titled_4593.into_owned();
            replacements += 1;
        }
    }

    if patched.contains(".class public final LX/0lHM;")
        && !patched.contains("FoTokSupportGroupHook;->rewriteTitle")
    {
        let title_pattern = Regex::new(
            r#"(?m)(?P<get_string>\s+invoke-virtual \{v1, v0\}, Landroid/content/Context;->getString\(I\)Ljava/lang/String;\s+\n\s+move-result-object v11)"#,
        )?;
        let titled = title_pattern.replace(&patched, "${get_string}\n\n    invoke-static {v5, v11}, Ldev/fotok/bridge/FoTokSupportGroupHook;->rewriteTitle(LX/0lHN;Ljava/lang/String;)Ljava/lang/String;\n\n    move-result-object v11");
        if titled != patched {
            patched = titled.into_owned();
            replacements += 1;
        }
    }

    if patched.contains(".class public final LX/0lHM;")
        && patched.contains(".method public static final LIZ(LX/0lHN;ZZLX/009W;I)V")
    {
        if !patched.contains("FoTokSupportGroupHook;->rewriteTitle4582") {
            let title_4582_pattern = Regex::new(
                r#"(?m)(?P<get_string>\s+invoke-virtual \{v1, v0\}, Landroid/content/Context;->getString\(I\)Ljava/lang/String;\s+\n\s+move-result-object v11)"#,
            )?;
            let titled_4582 = title_4582_pattern.replace(&patched, "${get_string}\n\n    invoke-static {v5, v11}, Ldev/fotok/bridge/FoTokSupportGroupHook;->rewriteTitle4582(LX/0lHN;Ljava/lang/String;)Ljava/lang/String;\n\n    move-result-object v11");
            if titled_4582 != patched {
                patched = titled_4582.into_owned();
                replacements += 1;
            }
        }

        if !patched.contains("FoTokSupportGroupHook;->highlightStyle4582") {
            let highlight_4582_pattern = Regex::new(
                r#"(?m)(?P<style>\s+:cond_77\s+invoke-static \{v0, v6\}, LX/0l6D;->LJFF\(LX/05yG;LX/009W;\)LX/0krt;)"#,
            )?;
            let highlighted_4582 = highlight_4582_pattern.replace(&patched, "\n    :cond_77\n    invoke-static {v0, v11}, Ldev/fotok/bridge/FoTokSupportGroupHook;->highlightStyle4582(LX/05yG;Ljava/lang/String;)LX/05yG;\n\n    move-result-object v0\n\n    invoke-static {v0, v6}, LX/0l6D;->LJFF(LX/05yG;LX/009W;)LX/0krt;");
            if highlighted_4582 != patched {
                patched = highlighted_4582.into_owned();
                replacements += 1;
            }
        }
    }

    if patched.contains(
        ".class public final Lcom/ss/android/ugc/aweme/setting/ui/rvmpcompose/group/support/cells/OpenDebugCellVM;",
    ) && !patched.contains("FoTokSupportGroupHook;->patchOpenDebugState")
    {
        let state_pattern = Regex::new(
            r#"(?m)(?P<state>\s+invoke-direct \{v4, v2, v3, v1\}, LX/0lHN;-><init>\(Ljava/lang/Integer;LX/0lHO;Lkotlin/jvm/internal/AwS\d+S\d+_\d+_I1;\)V)(?P<return>\s+\n\s+return-object v4)"#,
        )?;
        let stated = state_pattern.replace(&patched, "${state}\n\n    invoke-static {v4}, Ldev/fotok/bridge/FoTokSupportGroupHook;->patchOpenDebugState(LX/0lHN;)V${return}");
        if stated != patched {
            patched = stated.into_owned();
            replacements += 1;
        }

        let state_4582_pattern = Regex::new(
            r#"(?s)(?P<state>\s+invoke-direct \{v4, v2, v3, v1\}, LX/0lHN;-><init>\(Ljava/lang/Integer;LX/0lHO;Lkotlin/jvm/internal/AwS\d+S\d+_\d+_I1;\)V)(?P<gap>(?:\s+\.line \d+)*\s+)(?P<return>return-object v4)"#,
        )?;
        let stated_4582 = state_4582_pattern.replace(&patched, "${state}\n\n    const-string v0, \"fotok_settings\"\n\n    invoke-virtual {v4, v0}, LX/0lHN;->setKey(Ljava/lang/String;)V\n\n    const-string v0, \"FoTok\"\n\n    iput-object v0, v4, LX/0lHN;->LLJJJJJIL:Ljava/lang/String;\n\n    iput-object v0, v4, LX/0lHN;->LLJJJIL:Ljava/lang/String;\n\n    const/4 v0, 0x0\n\n    iput-object v0, v4, LX/0lHN;->LLJJIJIIJIL:Ljava/lang/Integer;${gap}${return}");
        if stated_4582 != patched {
            patched = stated_4582.into_owned();
            replacements += 1;
        }
    }

    let (clicked_event, click_event_replacements) = patch_open_debug_process_event_click(&patched)?;
    if click_event_replacements > 0 {
        patched = clicked_event.into_owned();
        replacements += click_event_replacements;
    }

    let (clicked_action, click_action_replacements) = patch_open_debug_action_click(&patched)?;
    if click_action_replacements > 0 {
        patched = clicked_action.into_owned();
        replacements += click_action_replacements;
    }

    if patched.contains(".class public final synthetic LX/0lHO;")
        && patched.contains("processEvent(Lcom/ss/android/ugc/aweme/setting/ui/rvmpcompose/group/support/cells/OpenDebugCellEvent;)V")
        && !patched.contains("FoTokSupportGroupHook;->openRvmpDebugEvent")
    {
        let click_pattern = Regex::new(
            r#"(?m)(?P<cast>\s+check-cast p1, LX/0lHP;)(?P<next>\s+\n\s+sget-object v0, Lkotlin/Unit;->LIZ:Lkotlin/Unit;)"#,
        )?;
        let clicked = click_pattern.replace(&patched, "${cast}\n\n    invoke-static {p1}, Ldev/fotok/bridge/FoTokSupportGroupHook;->openRvmpDebugEvent(LX/0lHP;)V${next}");
        if clicked != patched {
            patched = clicked.into_owned();
            replacements += 1;
        }
    }

    if patched.contains(".class public final synthetic LX/0lHO;")
        && patched.contains(
            "processEvent(Lcom/ss/android/ugc/aweme/setting/ui/rvmpcompose/group/support/cells/OpenDebugCellEvent;)V",
        )
        && !patched.contains("FoTokSettingsLauncher;->open(Landroid/content/Context;)V")
    {
        let click_4582_pattern = Regex::new(
            r#"(?s)(?P<prefix>\.method public final invoke\(Ljava/lang/Object;\)Ljava/lang/Object;\s+\.registers\s+3\s+check-cast p1, LX/0lHS;\s+)(?P<body>.*?)(?P<throw>\s+:cond_10\s+new-instance v0, LX/0AQB;.*?\.end method)"#,
        )?;
        let clicked_4582 = click_4582_pattern.replace(&patched, "${prefix}    instance-of v0, p1, LX/0lHP;\n\n    if-eqz v0, :cond_10\n\n    check-cast p1, LX/0lHP;\n\n    iget-object v0, p1, LX/0lHP;->LIZ:Landroid/content/Context;\n\n    invoke-static {v0}, Ldev/fotok/bridge/FoTokSettingsLauncher;->open(Landroid/content/Context;)V\n\n    sget-object v0, Lkotlin/Unit;->LIZ:Lkotlin/Unit;\n\n    return-object v0${throw}");
        if clicked_4582 != patched {
            patched = clicked_4582.into_owned();
            replacements += 1;
        }
    }

    if patched.contains(".class public Lkotlin/jvm/internal/AwS408S0200000_3;")
        && !patched.contains("FoTokSupportGroupHook;->openIfFoTok")
    {
        let click_pattern = Regex::new(
            r#"(?m)(?P<state>\s+check-cast v0, LX/0lHN;)(?P<action>\s+\n\s+iget-object v2, v0, LX/0lHN;->LL:Lkotlin/jvm/functions/Function1;)"#,
        )?;
        let clicked = click_pattern.replace(&patched, "${state}\n\n    iget-object v1, p0, Lkotlin/jvm/internal/AwS408S0200000_3;->l1:Ljava/lang/Object;\n\n    check-cast v1, Landroid/content/Context;\n\n    invoke-static {v0, v1}, Ldev/fotok/bridge/FoTokSupportGroupHook;->openIfFoTok(LX/0lHN;Landroid/content/Context;)Z\n\n    move-result v1\n\n    if-eqz v1, :cond_fotok_open_debug_continue\n\n    sget-object v0, Lkotlin/Unit;->LIZ:Lkotlin/Unit;\n\n    return-object v0\n\n    :cond_fotok_open_debug_continue${action}");
        if clicked != patched {
            patched = clicked.into_owned();
            replacements += 1;
        }
    }

    Ok((patched.into(), replacements))
}

pub(in crate::smali_patcher) fn patch_fotok_version_footer(content: &str) -> TransformResult<'_> {
    const STOCK: &str = "Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V";
    const BRIDGE: &str = "Ldev/fotok/bridge/FoTokVersionText;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V";
    if !content.contains(STOCK)
        || content.contains(".class public final Ldev/fotok/bridge/FoTokVersionText;")
    {
        return Ok((content.into(), 0));
    }
    let pattern = Regex::new(&format!(
        r"(?m)^([ \t]*)invoke-virtual(\s+\{{[vp]\d+,\s*[vp]\d+\}},\s*){}([ \t]*(?:#[^\n]*)?)$",
        regex::escape(STOCK)
    ))?;
    let count = pattern.find_iter(content).count();
    Ok((
        pattern.replace_all(content, format!("${{1}}invoke-static${{2}}{BRIDGE}${{3}}")),
        count,
    ))
}

pub(in crate::smali_patcher) fn patch_fotok_compose_version_footer(
    content: &str,
) -> TransformResult<'_> {
    if crate::class_profile::tiktok_version() == "48.4.2"
        && content.contains(".class public final LX/0l6D;")
    {
        let call =
            "Ldev/fotok/bridge/FoTokVersionText;->append(Ljava/lang/String;)Ljava/lang/String;";
        if content.contains(call) {
            return Ok((content.into(), 0));
        }
        let anchor = "    check-cast v4, Ljava/lang/String;\n\n    invoke-virtual {v0, v1}, LX/01XG;->LJJJJL(Z)V\n\n    const v5, -0x6815fd56";
        anyhow::ensure!(
            content.contains("PackageInfo;->versionCode:I") && content.matches(anchor).count() == 1,
            "unexpected version footer"
        );
        let patched = anchor.replacen("    invoke-virtual", &format!("    invoke-static {{v4}}, {call}\n\n    move-result-object v4\n\n    invoke-virtual"), 1);
        return Ok((content.replacen(anchor, &patched, 1).into(), 1));
    }
    if content.contains(".class public final LX/0l6D;") && content.contains("const v7, 0x7f11787d")
    {
        let anchor = "    check-cast v4, Ljava/lang/String;\n\n    invoke-virtual {v0, v1}, LX/01XG;->LJJJJJ(Z)V\n\n    const v5, -0x6815fd56";
        let call =
            "Ldev/fotok/bridge/FoTokVersionText;->append(Ljava/lang/String;)Ljava/lang/String;";
        if content.contains(call) {
            return Ok((content.into(), 0));
        }
        if content.matches(anchor).count() != 1 {
            anyhow::bail!("48.0.4 version footer anchor changed");
        }
        let replacement = format!(
            "    check-cast v4, Ljava/lang/String;\n\n    invoke-static {{v4}}, {call}\n\n    move-result-object v4\n\n    invoke-virtual {{v0, v1}}, LX/01XG;->LJJJJJ(Z)V\n\n    const v5, -0x6815fd56"
        );
        return Ok((content.replacen(anchor, &replacement, 1).into(), 1));
    }
    const CLASS_MARKER: &str = ".class public final LX/0l6D;";
    const METHOD_MARKER: &str = ".method public static final LIZIZ(LX/0l6E;LX/009W;I)V";
    const VERSION_RESOURCE_MARKER: &str = "const v7, 0x7f117241";
    const VERSION_NAME_MARKER: &str = "LX/02pM;->LJFF()Ljava/lang/String;";
    const VERSION_CODE_MARKER: &str = "LX/02pM;->LJ()J";
    const BRIDGE_CALL: &str = concat!(
        "invoke-static {v4}, Ldev/fotok/bridge/FoTokVersionText;->",
        "append(Ljava/lang/String;)Ljava/lang/String;"
    );
    const FOOTER_ANCHOR: &str = concat!(
        "    check-cast v4, Ljava/lang/String;\n\n",
        "    invoke-virtual {v0, v1}, LX/01XG;->LJJJJJL(Z)V\n\n",
        "    const v5, -0x6815fd56"
    );

    if !content.contains(CLASS_MARKER)
        || !content.contains(METHOD_MARKER)
        || !content.contains(VERSION_RESOURCE_MARKER)
        || !content.contains(VERSION_NAME_MARKER)
        || !content.contains(VERSION_CODE_MARKER)
        || content.contains(BRIDGE_CALL)
        || content.matches(FOOTER_ANCHOR).count() != 1
    {
        return Ok((content.into(), 0));
    }

    let replacement = concat!(
        "    check-cast v4, Ljava/lang/String;\n\n",
        "    invoke-static {v4}, Ldev/fotok/bridge/FoTokVersionText;->",
        "append(Ljava/lang/String;)Ljava/lang/String;\n\n",
        "    move-result-object v4\n\n",
        "    invoke-virtual {v0, v1}, LX/01XG;->LJJJJJL(Z)V\n\n",
        "    const v5, -0x6815fd56"
    );
    Ok((content.replacen(FOOTER_ANCHOR, replacement, 1).into(), 1))
}
