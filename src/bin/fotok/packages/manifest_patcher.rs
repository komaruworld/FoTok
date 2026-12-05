use anyhow::{Context, Result, bail};

const RES_STRING_POOL_TYPE: u16 = 0x0001;
const RES_XML_TYPE: u16 = 0x0003;
const RES_XML_RESOURCE_MAP_TYPE: u16 = 0x0180;
const RES_XML_START_ELEMENT_TYPE: u16 = 0x0102;
const RES_XML_END_ELEMENT_TYPE: u16 = 0x0103;
const SORTED_FLAG: u32 = 0x0000_0001;
const UTF8_FLAG: u32 = 0x0000_0100;
const NO_INDEX: u32 = 0xffff_ffff;
const TYPE_REFERENCE: u8 = 0x01;
const TYPE_STRING: u8 = 0x03;
const TYPE_INT_DEC: u8 = 0x10;
const TYPE_INT_BOOLEAN: u8 = 0x12;
const PORTRAIT_ORIENTATION_VALUE: u32 = 1;
const TRUE_VALUE: u32 = 0xffff_ffff;

const ANDROID_ATTR_ICON_ID: u32 = 0x0101_0002;
const ANDROID_ATTR_NAME_ID: u32 = 0x0101_0003;
const ANDROID_ATTR_ENABLED_ID: u32 = 0x0101_000e;
const ANDROID_ATTR_AUTHORITIES_ID: u32 = 0x0101_0018;
const ANDROID_ATTR_EXPORTED_ID: u32 = 0x0101_0010;
const ANDROID_ATTR_PERMISSION_ID: u32 = 0x0101_0006;
const ANDROID_ATTR_SCREEN_ORIENTATION_ID: u32 = 0x0101_001e;
const ANDROID_ATTR_TARGET_ACTIVITY_ID: u32 = 0x0101_0202;
const ANDROID_ATTR_ROUND_ICON_ID: u32 = 0x0101_052c;
const ANDROID_ATTR_SHELL_ID: u32 = 0x0101_0594;
const FOTOK_LAUNCHER_ICON_ID: u32 = 0x7f0e_0004;
const GITLAB_LAUNCHER_ICON_ID: u32 = 0x7f0e_0003;

const ANDROID_NS: &str = "http://schemas.android.com/apk/res/android";
const ACTION_TAG: &str = "action";
const ACTIVITY_TAG: &str = "activity";
const CAMERA_ACTIVITY: &str = "dev.fotok.bridge.FoTokCameraActivity";
const ACTIVITY_ALIAS_TAG: &str = "activity-alias";
const APPLICATION_TAG: &str = "application";
const AUTHORITIES_ATTR: &str = "authorities";
const CATEGORY_TAG: &str = "category";
const ENABLED_ATTR: &str = "enabled";
const EXPORTED_ATTR: &str = "exported";
const FOTOK_LAUNCHER_ALIAS: &str = "dev.fotok.bridge.FoTokLauncher";
const GITLAB_LAUNCHER_ALIAS: &str = "dev.fotok.bridge.FoTokGitLabLauncher";
const ICON_ATTR: &str = "icon";
const INTENT_FILTER_TAG: &str = "intent-filter";
const LAUNCHER_CATEGORY: &str = "android.intent.category.LAUNCHER";
const MAIN_ACTION: &str = "android.intent.action.MAIN";
const MAIN_ACTIVITY: &str = "com.ss.android.ugc.aweme.main.MainActivity";
const NAME_ATTR: &str = "name";
const PERMISSION_TAG: &str = "permission";
const PROFILEABLE_TAG: &str = "profileable";
const PROVIDER_TAG: &str = "provider";
const ROUND_ICON_ATTR: &str = "roundIcon";
const SCREEN_ORIENTATION_ATTR: &str = "screenOrientation";
const SHELL_ATTR: &str = "shell";
const TARGET_ACTIVITY_ATTR: &str = "targetActivity";
const USES_PERMISSION_TAG: &str = "uses-permission";
const SCREEN_CAPTURE_PERMISSION: &str = "android.permission.DETECT_SCREEN_CAPTURE";
pub fn patch_manifest_components(
    input: &[u8],
    activity_name: &str,
    provider_name: &str,
    provider_authority: &str,
) -> Result<Vec<u8>> {
    validate_xml(input)?;

    let mut output = remove_named_elements(
        input,
        &[USES_PERMISSION_TAG, PERMISSION_TAG],
        SCREEN_CAPTURE_PERMISSION,
    )?;
    let mut string_pool = StringPool::parse(&output)?;
    let has_activity = contains_named_element(&output, &string_pool, ACTIVITY_TAG, activity_name)?;
    let has_camera = contains_named_element(&output, &string_pool, ACTIVITY_TAG, CAMERA_ACTIVITY)?;
    let has_provider = contains_named_element(&output, &string_pool, PROVIDER_TAG, provider_name)?;
    let has_profileable = contains_start_element(&output, &string_pool, PROFILEABLE_TAG)?;
    let has_fotok_launcher_alias = contains_named_element(
        &output,
        &string_pool,
        ACTIVITY_ALIAS_TAG,
        FOTOK_LAUNCHER_ALIAS,
    )?;
    let has_gitlab_launcher_alias = contains_named_element(
        &output,
        &string_pool,
        ACTIVITY_ALIAS_TAG,
        GITLAB_LAUNCHER_ALIAS,
    )?;
    if has_activity
        && has_camera
        && has_provider
        && has_profileable
        && has_fotok_launcher_alias
        && has_gitlab_launcher_alias
    {
        return patch_update_components(output);
    }

    let (updated, _) = ensure_string(output, ACTIVITY_TAG)?;
    output = updated;
    let (updated, _) = ensure_string(output, PROVIDER_TAG)?;
    output = updated;
    let (updated, activity_name_index) = ensure_string(output, activity_name)?;
    output = updated;
    let (updated, camera_name_index) = ensure_string(output, CAMERA_ACTIVITY)?;
    output = updated;
    let (updated, provider_name_index) = ensure_string(output, provider_name)?;
    output = updated;
    let (updated, provider_authority_index) = ensure_string(output, provider_authority)?;
    output = updated;
    let (updated, _) = ensure_string(output, AUTHORITIES_ATTR)?;
    output = updated;
    let (updated, _) = ensure_string(output, EXPORTED_ATTR)?;
    output = updated;
    let (updated, _) = ensure_string(output, SCREEN_ORIENTATION_ATTR)?;
    output = updated;
    let (updated, _) = ensure_string(output, PROFILEABLE_TAG)?;
    output = updated;
    let (updated, _) = ensure_string(output, SHELL_ATTR)?;
    output = updated;
    let (updated, _) = ensure_string(output, ACTIVITY_ALIAS_TAG)?;
    output = updated;
    let (updated, _) = ensure_string(output, INTENT_FILTER_TAG)?;
    output = updated;
    let (updated, _) = ensure_string(output, ACTION_TAG)?;
    output = updated;
    let (updated, _) = ensure_string(output, CATEGORY_TAG)?;
    output = updated;
    let (updated, fotok_launcher_alias_index) = ensure_string(output, FOTOK_LAUNCHER_ALIAS)?;
    output = updated;
    let (updated, gitlab_launcher_alias_index) = ensure_string(output, GITLAB_LAUNCHER_ALIAS)?;
    output = updated;
    let (updated, main_activity_index) = ensure_string(output, MAIN_ACTIVITY)?;
    output = updated;
    let (updated, main_action_index) = ensure_string(output, MAIN_ACTION)?;
    output = updated;
    let (updated, launcher_category_index) = ensure_string(output, LAUNCHER_CATEGORY)?;
    output = updated;
    let (updated, _) = ensure_string(output, ENABLED_ATTR)?;
    output = updated;
    let (updated, _) = ensure_string(output, ICON_ATTR)?;
    output = updated;
    let (updated, _) = ensure_string(output, ROUND_ICON_ATTR)?;
    output = updated;
    let (updated, _) = ensure_string(output, TARGET_ACTIVITY_ATTR)?;
    output = updated;

    string_pool = StringPool::parse(&output)?;
    let activity_tag_index = string_pool
        .index_of(ACTIVITY_TAG)
        .context("activity tag string missing")?;
    let application_tag_index = string_pool
        .index_of(APPLICATION_TAG)
        .context("application tag string missing")?;
    let android_ns_index = string_pool
        .index_of(ANDROID_NS)
        .context("android namespace string missing")?;
    let name_attr_index = string_pool
        .index_of(NAME_ATTR)
        .context("android:name attribute string missing")?;
    let profileable_tag_index = string_pool
        .index_of(PROFILEABLE_TAG)
        .context("profileable tag string missing")?;
    let provider_tag_index = string_pool
        .index_of(PROVIDER_TAG)
        .context("provider tag string missing")?;
    let authorities_attr_index = string_pool
        .index_of(AUTHORITIES_ATTR)
        .context("android:authorities attribute string missing")?;
    let exported_attr_index = string_pool
        .index_of(EXPORTED_ATTR)
        .context("android:exported attribute string missing")?;
    let screen_orientation_attr_index = string_pool
        .index_of(SCREEN_ORIENTATION_ATTR)
        .context("android:screenOrientation attribute string missing")?;
    let shell_attr_index = string_pool
        .index_of(SHELL_ATTR)
        .context("android:shell attribute string missing")?;
    let activity_alias_tag_index = string_pool
        .index_of(ACTIVITY_ALIAS_TAG)
        .context("activity-alias tag string missing")?;
    let intent_filter_tag_index = string_pool
        .index_of(INTENT_FILTER_TAG)
        .context("intent-filter tag string missing")?;
    let action_tag_index = string_pool
        .index_of(ACTION_TAG)
        .context("action tag string missing")?;
    let category_tag_index = string_pool
        .index_of(CATEGORY_TAG)
        .context("category tag string missing")?;
    let enabled_attr_index = string_pool
        .index_of(ENABLED_ATTR)
        .context("android:enabled attribute string missing")?;
    let icon_attr_index = string_pool
        .index_of(ICON_ATTR)
        .context("android:icon attribute string missing")?;
    let round_icon_attr_index = string_pool
        .index_of(ROUND_ICON_ATTR)
        .context("android:roundIcon attribute string missing")?;
    let target_activity_attr_index = string_pool
        .index_of(TARGET_ACTIVITY_ATTR)
        .context("android:targetActivity attribute string missing")?;

    output = ensure_resource_map_entry(output, icon_attr_index, ANDROID_ATTR_ICON_ID)?;
    output = ensure_resource_map_entry(output, name_attr_index, ANDROID_ATTR_NAME_ID)?;
    output = ensure_resource_map_entry(output, enabled_attr_index, ANDROID_ATTR_ENABLED_ID)?;
    output =
        ensure_resource_map_entry(output, authorities_attr_index, ANDROID_ATTR_AUTHORITIES_ID)?;
    output = ensure_resource_map_entry(output, exported_attr_index, ANDROID_ATTR_EXPORTED_ID)?;
    output = ensure_resource_map_entry(
        output,
        screen_orientation_attr_index,
        ANDROID_ATTR_SCREEN_ORIENTATION_ID,
    )?;
    output = ensure_resource_map_entry(output, shell_attr_index, ANDROID_ATTR_SHELL_ID)?;
    output = ensure_resource_map_entry(
        output,
        target_activity_attr_index,
        ANDROID_ATTR_TARGET_ACTIVITY_ID,
    )?;
    output = ensure_resource_map_entry(output, round_icon_attr_index, ANDROID_ATTR_ROUND_ICON_ID)?;

    let insertion = find_application_end(&output, application_tag_index)?;
    let mut chunks = Vec::new();
    for (present, name_index) in [
        (has_activity, activity_name_index),
        (has_camera, camera_name_index),
    ] {
        if present {
            continue;
        }
        chunks.extend_from_slice(&build_activity_start_chunk(
            insertion.line_number,
            android_ns_index,
            activity_tag_index,
            name_attr_index,
            name_index,
            screen_orientation_attr_index,
        ));
        chunks.extend_from_slice(&build_activity_end_chunk(
            insertion.line_number,
            activity_tag_index,
        ));
    }
    if !has_provider {
        let indexes = ProviderStartChunkIndexes {
            android_namespace: android_ns_index,
            provider_tag: provider_tag_index,
            name_attribute: name_attr_index,
            provider_name: provider_name_index,
            authorities_attribute: authorities_attr_index,
            provider_authority: provider_authority_index,
            exported_attribute: exported_attr_index,
        };
        chunks.extend_from_slice(&build_provider_start_chunk(insertion.line_number, &indexes));
        chunks.extend_from_slice(&build_named_end_chunk(
            insertion.line_number,
            provider_tag_index,
        ));
    }
    if !has_profileable {
        chunks.extend_from_slice(&build_profileable_start_chunk(
            insertion.line_number,
            android_ns_index,
            profileable_tag_index,
            shell_attr_index,
        ));
        chunks.extend_from_slice(&build_profileable_end_chunk(
            insertion.line_number,
            profileable_tag_index,
        ));
    }
    if !has_fotok_launcher_alias {
        let indexes = LauncherAliasChunkIndexes {
            android_namespace: android_ns_index,
            activity_alias_tag: activity_alias_tag_index,
            intent_filter_tag: intent_filter_tag_index,
            action_tag: action_tag_index,
            category_tag: category_tag_index,
            name_attribute: name_attr_index,
            enabled_attribute: enabled_attr_index,
            exported_attribute: exported_attr_index,
            icon_attribute: icon_attr_index,
            round_icon_attribute: round_icon_attr_index,
            target_activity_attribute: target_activity_attr_index,
            launcher_alias: fotok_launcher_alias_index,
            icon_resource_id: FOTOK_LAUNCHER_ICON_ID,
            main_activity: main_activity_index,
            main_action: main_action_index,
            launcher_category: launcher_category_index,
        };
        chunks.extend_from_slice(&build_launcher_alias_chunks(
            insertion.line_number,
            &indexes,
        ));
    }
    if !has_gitlab_launcher_alias {
        let indexes = LauncherAliasChunkIndexes {
            android_namespace: android_ns_index,
            activity_alias_tag: activity_alias_tag_index,
            intent_filter_tag: intent_filter_tag_index,
            action_tag: action_tag_index,
            category_tag: category_tag_index,
            name_attribute: name_attr_index,
            enabled_attribute: enabled_attr_index,
            exported_attribute: exported_attr_index,
            icon_attribute: icon_attr_index,
            round_icon_attribute: round_icon_attr_index,
            target_activity_attribute: target_activity_attr_index,
            launcher_alias: gitlab_launcher_alias_index,
            icon_resource_id: GITLAB_LAUNCHER_ICON_ID,
            main_activity: main_activity_index,
            main_action: main_action_index,
            launcher_category: launcher_category_index,
        };
        chunks.extend_from_slice(&build_launcher_alias_chunks(
            insertion.line_number,
            &indexes,
        ));
    }

    let inserted_len = chunks.len();
    let mut patched = Vec::with_capacity(output.len() + inserted_len);
    patched.extend_from_slice(&output[..insertion.offset]);
    patched.extend_from_slice(&chunks);
    patched.extend_from_slice(&output[insertion.offset..]);

    let root_size = read_u32(&patched, 4)? as usize;
    write_u32(
        &mut patched,
        4,
        checked_u32(root_size + inserted_len, "manifest size")?,
    );
    patch_update_components(patched)
}

fn patch_update_components(mut output: Vec<u8>) -> Result<Vec<u8>> {
    let permissions = [
        "android.permission.INTERNET",
        "android.permission.ACCESS_NETWORK_STATE",
        "android.permission.POST_NOTIFICATIONS",
        "android.permission.RECEIVE_BOOT_COMPLETED",
        "android.permission.REQUEST_INSTALL_PACKAGES",
        "android.permission.UPDATE_PACKAGES_WITHOUT_USER_ACTION",
    ];
    let components = [
        (ACTIVITY_TAG, "dev.fotok.bridge.FoTokUpdatesActivity", false),
        ("receiver", "dev.fotok.bridge.FoTokUpdatesReceiver", false),
        ("service", "dev.fotok.bridge.FoTokUpdatesJob", true),
    ];
    let pool = StringPool::parse(&output)?;
    let mut missing_permissions = Vec::new();
    for permission in permissions {
        if !contains_named_element(&output, &pool, USES_PERMISSION_TAG, permission)? {
            missing_permissions.push(permission);
        }
    }
    let mut missing_components = Vec::new();
    for (tag, name, job) in components {
        if !contains_named_element(&output, &pool, tag, name)? {
            missing_components.push((tag, name, job));
        }
    }
    if missing_permissions.is_empty() && missing_components.is_empty() {
        return Ok(output);
    }
    let namespace = pool
        .index_of(ANDROID_NS)
        .context("android namespace missing")?;
    let name_attr = pool.index_of(NAME_ATTR).context("android:name missing")?;
    let exported_attr = pool
        .index_of(EXPORTED_ATTR)
        .context("android:exported missing")?;
    let application = pool
        .index_of(APPLICATION_TAG)
        .context("application tag missing")?;
    let mut permission_chunks = Vec::new();
    if !missing_permissions.is_empty() {
        let tag;
        (output, tag) = ensure_string(output, USES_PERMISSION_TAG)?;
        for permission in missing_permissions {
            let value;
            (output, value) = ensure_string(output, permission)?;
            permission_chunks.extend(build_named_start_chunk(0, namespace, tag, name_attr, value));
            permission_chunks.extend(build_named_end_chunk(0, tag));
        }
    }
    let mut component_chunks = Vec::new();
    for (tag, name, job) in missing_components {
        let (tag_index, name_index);
        (output, tag_index) = ensure_string(output, tag)?;
        (output, name_index) = ensure_string(output, name)?;
        let permission = if job {
            let (attribute, value);
            (output, attribute) = ensure_string(output, PERMISSION_TAG)?;
            (output, value) = ensure_string(output, "android.permission.BIND_JOB_SERVICE")?;
            output = ensure_resource_map_entry(output, attribute, ANDROID_ATTR_PERMISSION_ID)?;
            Some((attribute, value))
        } else {
            None
        };
        let count = if job { 3 } else { 2 };
        push_start_element_header(
            &mut component_chunks,
            0,
            tag_index,
            count,
            36 + 20 * u32::from(count),
        );
        push_string_attribute(&mut component_chunks, namespace, name_attr, name_index);
        if let Some((attribute, value)) = permission {
            push_string_attribute(&mut component_chunks, namespace, attribute, value);
        }
        push_bool_attribute(&mut component_chunks, namespace, exported_attr, job);
        component_chunks.extend(build_named_end_chunk(0, tag_index));
    }

    let app_end = find_application_end(&output, application)?.offset;
    let mut app_start = xml_body_offset(&output)?;
    while app_start < app_end {
        if read_u16(&output, app_start)? == RES_XML_START_ELEMENT_TYPE
            && read_u32(&output, app_start + 20)? == application
        {
            break;
        }
        let size = read_u32(&output, app_start + 4)? as usize;
        if size < 8 || size > app_end - app_start {
            bail!("invalid chunk before application at offset {app_start}");
        }
        app_start += size;
    }
    if app_start == app_end {
        bail!("manifest application start missing");
    }
    let root_size = read_u32(&output, 4)? as usize;
    let root_size = checked_u32(
        root_size + permission_chunks.len() + component_chunks.len(),
        "manifest size",
    )?;
    output.splice(app_end..app_end, component_chunks);
    output.splice(app_start..app_start, permission_chunks);
    write_u32(&mut output, 4, root_size);
    Ok(output)
}

fn validate_xml(data: &[u8]) -> Result<()> {
    if data.len() < 8 {
        bail!("manifest is too small");
    }
    let chunk_type = read_u16(data, 0)?;
    if chunk_type != RES_XML_TYPE {
        bail!("input is not a binary Android XML manifest");
    }
    let declared_size = read_u32(data, 4)? as usize;
    if declared_size > data.len() {
        bail!("manifest declares size larger than input");
    }
    Ok(())
}

fn remove_named_elements(input: &[u8], tag_names: &[&str], element_name: &str) -> Result<Vec<u8>> {
    let string_pool = StringPool::parse(input)?;
    let mut offset = xml_body_offset(input)?;
    let end = read_u32(input, 4)? as usize;
    let mut ranges = Vec::new();

    while offset + 8 <= end {
        let chunk_type = read_u16(input, offset)?;
        let chunk_size = read_u32(input, offset + 4)? as usize;
        if chunk_size == 0 || offset + chunk_size > input.len() {
            bail!("invalid manifest chunk at offset {offset}");
        }

        if chunk_type == RES_XML_START_ELEMENT_TYPE {
            let tag_name = start_element_name(input, offset, &string_pool)?;
            if tag_name.is_some_and(|name| tag_names.contains(&name))
                && element_has_name(input, offset, &string_pool, element_name)?
            {
                let range_end = element_end_offset(input, offset, end)?;
                ranges.push(offset..range_end);
                offset = range_end;
                continue;
            }
        }

        offset += chunk_size;
    }

    if ranges.is_empty() {
        return Ok(input.to_vec());
    }

    let removed_len = ranges.iter().map(|range| range.len()).sum::<usize>();
    let mut output = Vec::with_capacity(input.len() - removed_len);
    let mut cursor = 0;
    for range in ranges {
        output.extend_from_slice(&input[cursor..range.start]);
        cursor = range.end;
    }
    output.extend_from_slice(&input[cursor..]);
    write_u32(
        &mut output,
        4,
        checked_u32(end - removed_len, "manifest size")?,
    );
    Ok(output)
}

fn element_end_offset(data: &[u8], start: usize, document_end: usize) -> Result<usize> {
    let mut depth = 0usize;
    let mut offset = start;

    while offset + 8 <= document_end {
        let chunk_type = read_u16(data, offset)?;
        let chunk_size = read_u32(data, offset + 4)? as usize;
        if chunk_size == 0 || offset + chunk_size > data.len() {
            bail!("invalid manifest chunk at offset {offset}");
        }

        match chunk_type {
            RES_XML_START_ELEMENT_TYPE => depth += 1,
            RES_XML_END_ELEMENT_TYPE => {
                depth = depth
                    .checked_sub(1)
                    .context("manifest element depth underflow")?;
                if depth == 0 {
                    return Ok(offset + chunk_size);
                }
            }
            _ => {}
        }
        offset += chunk_size;
    }

    bail!("manifest element at offset {start} has no matching end tag")
}

fn ensure_string(input: Vec<u8>, value: &str) -> Result<(Vec<u8>, u32)> {
    let string_pool = StringPool::parse(&input)?;
    if let Some(index) = string_pool.index_of(value) {
        return Ok((input, index));
    }

    let output = string_pool.append_string(&input, value)?;
    let string_pool = StringPool::parse(&output)?;
    let index = string_pool
        .index_of(value)
        .with_context(|| format!("failed to append manifest string {value}"))?;
    Ok((output, index))
}

fn contains_named_element(
    data: &[u8],
    string_pool: &StringPool,
    tag_name: &str,
    element_name: &str,
) -> Result<bool> {
    let mut offset = xml_body_offset(data)?;
    let end = read_u32(data, 4)? as usize;

    while offset + 8 <= end {
        let chunk_type = read_u16(data, offset)?;
        let chunk_size = read_u32(data, offset + 4)? as usize;
        if chunk_size == 0 || offset + chunk_size > data.len() {
            bail!("invalid manifest chunk at offset {offset}");
        }

        if chunk_type == RES_XML_START_ELEMENT_TYPE
            && start_element_name(data, offset, string_pool)? == Some(tag_name)
            && element_has_name(data, offset, string_pool, element_name)?
        {
            return Ok(true);
        }

        offset += chunk_size;
    }

    Ok(false)
}

fn contains_start_element(data: &[u8], string_pool: &StringPool, tag_name: &str) -> Result<bool> {
    let mut offset = xml_body_offset(data)?;
    let end = read_u32(data, 4)? as usize;

    while offset + 8 <= end {
        let chunk_type = read_u16(data, offset)?;
        let chunk_size = read_u32(data, offset + 4)? as usize;
        if chunk_size == 0 || offset + chunk_size > data.len() {
            bail!("invalid manifest chunk at offset {offset}");
        }

        if chunk_type == RES_XML_START_ELEMENT_TYPE
            && start_element_name(data, offset, string_pool)? == Some(tag_name)
        {
            return Ok(true);
        }

        offset += chunk_size;
    }

    Ok(false)
}

fn start_element_name<'a>(
    data: &[u8],
    offset: usize,
    string_pool: &'a StringPool,
) -> Result<Option<&'a str>> {
    let name_index = read_u32(data, offset + 20)?;
    Ok(string_pool.string_at(name_index))
}

fn element_has_name(
    data: &[u8],
    offset: usize,
    string_pool: &StringPool,
    element_name: &str,
) -> Result<bool> {
    let attribute_start = read_u16(data, offset + 24)? as usize;
    let attribute_size = read_u16(data, offset + 26)? as usize;
    let attribute_count = read_u16(data, offset + 28)? as usize;
    let attributes_offset = offset + 16 + attribute_start;

    for index in 0..attribute_count {
        let attribute_offset = attributes_offset + index * attribute_size;
        let namespace_index = read_u32(data, attribute_offset)?;
        let name_index = read_u32(data, attribute_offset + 4)?;
        if string_pool.string_at(namespace_index) != Some(ANDROID_NS)
            || string_pool.string_at(name_index) != Some(NAME_ATTR)
        {
            continue;
        }

        let raw_value_index = read_u32(data, attribute_offset + 8)?;
        if string_pool.string_at(raw_value_index) == Some(element_name) {
            return Ok(true);
        }

        let value_type = *data
            .get(attribute_offset + 15)
            .context("attribute typed value is truncated")?;
        let value_data = read_u32(data, attribute_offset + 16)?;
        if value_type == TYPE_STRING && string_pool.string_at(value_data) == Some(element_name) {
            return Ok(true);
        }
    }

    Ok(false)
}

struct InsertionPoint {
    offset: usize,
    line_number: u32,
}

fn find_application_end(data: &[u8], application_tag_index: u32) -> Result<InsertionPoint> {
    let mut offset = xml_body_offset(data)?;
    let end = read_u32(data, 4)? as usize;
    let mut insertion = None;

    while offset + 8 <= end {
        let chunk_type = read_u16(data, offset)?;
        let chunk_size = read_u32(data, offset + 4)? as usize;
        if chunk_size == 0 || offset + chunk_size > data.len() {
            bail!("invalid manifest chunk at offset {offset}");
        }

        if chunk_type == RES_XML_END_ELEMENT_TYPE {
            let name_index = read_u32(data, offset + 20)?;
            if name_index == application_tag_index {
                insertion = Some(InsertionPoint {
                    offset,
                    line_number: read_u32(data, offset + 8)?,
                });
            }
        }

        offset += chunk_size;
    }

    insertion.context("application end tag not found")
}

fn xml_body_offset(data: &[u8]) -> Result<usize> {
    let root_header_size = read_u16(data, 2)? as usize;
    let mut offset = root_header_size;
    let end = read_u32(data, 4)? as usize;

    while offset + 8 <= end {
        let chunk_type = read_u16(data, offset)?;
        let chunk_size = read_u32(data, offset + 4)? as usize;
        if chunk_size == 0 || offset + chunk_size > data.len() {
            bail!("invalid manifest chunk at offset {offset}");
        }

        offset += chunk_size;
        if chunk_type == RES_STRING_POOL_TYPE {
            while offset + 8 <= end {
                let next_type = read_u16(data, offset)?;
                if next_type != RES_XML_RESOURCE_MAP_TYPE {
                    return Ok(offset);
                }
                let next_size = read_u32(data, offset + 4)? as usize;
                if next_size == 0 || offset + next_size > data.len() {
                    bail!("invalid resource map chunk at offset {offset}");
                }
                offset += next_size;
            }
        }
    }

    bail!("manifest string pool not found")
}

fn ensure_resource_map_entry(
    input: Vec<u8>,
    string_index: u32,
    resource_id: u32,
) -> Result<Vec<u8>> {
    let target_count = string_index
        .checked_add(1)
        .context("resource map string index overflow")? as usize;

    if let Some(offset) = find_resource_map_offset(&input)? {
        let chunk_size = read_u32(&input, offset + 4)? as usize;
        let current_count = (chunk_size - 8) / 4;
        if current_count >= target_count {
            let mut output = input;
            write_u32(
                &mut output,
                offset + 8 + string_index as usize * 4,
                resource_id,
            );
            return Ok(output);
        }

        let extra_count = target_count - current_count;
        let extra_len = extra_count * 4;
        let chunk_end = offset + chunk_size;
        let mut output = Vec::with_capacity(input.len() + extra_len);
        output.extend_from_slice(&input[..chunk_end]);
        output.resize(output.len() + extra_len, 0);
        output.extend_from_slice(&input[chunk_end..]);

        write_u32(
            &mut output,
            offset + 4,
            checked_u32(chunk_size + extra_len, "resource map size")?,
        );
        write_u32(
            &mut output,
            offset + 8 + string_index as usize * 4,
            resource_id,
        );

        let root_size = read_u32(&output, 4)? as usize;
        write_u32(
            &mut output,
            4,
            checked_u32(root_size + extra_len, "manifest size")?,
        );
        return Ok(output);
    }

    let string_pool = StringPool::parse(&input)?;
    let insertion_offset = string_pool.offset + string_pool.chunk_size as usize;
    let chunk_size = 8 + target_count * 4;
    let mut resource_map = Vec::with_capacity(chunk_size);
    push_u16(&mut resource_map, RES_XML_RESOURCE_MAP_TYPE);
    push_u16(&mut resource_map, 8);
    push_u32(
        &mut resource_map,
        checked_u32(chunk_size, "resource map size")?,
    );
    resource_map.resize(chunk_size, 0);
    write_u32(
        &mut resource_map,
        8 + string_index as usize * 4,
        resource_id,
    );

    let mut output = Vec::with_capacity(input.len() + chunk_size);
    output.extend_from_slice(&input[..insertion_offset]);
    output.extend_from_slice(&resource_map);
    output.extend_from_slice(&input[insertion_offset..]);

    let root_size = read_u32(&output, 4)? as usize;
    write_u32(
        &mut output,
        4,
        checked_u32(root_size + chunk_size, "manifest size")?,
    );
    Ok(output)
}

fn find_resource_map_offset(data: &[u8]) -> Result<Option<usize>> {
    let mut offset = read_u16(data, 2)? as usize;
    let end = read_u32(data, 4)? as usize;

    while offset + 8 <= end {
        let chunk_type = read_u16(data, offset)?;
        let chunk_size = read_u32(data, offset + 4)? as usize;
        if chunk_size == 0 || offset + chunk_size > data.len() {
            bail!("invalid manifest chunk at offset {offset}");
        }
        if chunk_type == RES_XML_RESOURCE_MAP_TYPE {
            return Ok(Some(offset));
        }
        if chunk_type != RES_STRING_POOL_TYPE {
            return Ok(None);
        }
        offset += chunk_size;
    }

    Ok(None)
}

fn build_activity_start_chunk(
    line_number: u32,
    android_ns_index: u32,
    activity_tag_index: u32,
    name_attr_index: u32,
    activity_name_index: u32,
    screen_orientation_attr_index: u32,
) -> Vec<u8> {
    let mut chunk = Vec::with_capacity(76);
    push_u16(&mut chunk, RES_XML_START_ELEMENT_TYPE);
    push_u16(&mut chunk, 16);
    push_u32(&mut chunk, 76);
    push_u32(&mut chunk, line_number);
    push_u32(&mut chunk, NO_INDEX);
    push_u32(&mut chunk, NO_INDEX);
    push_u32(&mut chunk, activity_tag_index);
    push_u16(&mut chunk, 20);
    push_u16(&mut chunk, 20);
    push_u16(&mut chunk, 2);
    push_u16(&mut chunk, 0);
    push_u16(&mut chunk, 0);
    push_u16(&mut chunk, 0);
    push_string_attribute(
        &mut chunk,
        android_ns_index,
        name_attr_index,
        activity_name_index,
    );
    push_int_attribute(
        &mut chunk,
        android_ns_index,
        screen_orientation_attr_index,
        PORTRAIT_ORIENTATION_VALUE,
    );
    chunk
}

fn push_string_attribute(
    chunk: &mut Vec<u8>,
    namespace_index: u32,
    name_index: u32,
    value_index: u32,
) {
    push_u32(chunk, namespace_index);
    push_u32(chunk, name_index);
    push_u32(chunk, value_index);
    push_u16(chunk, 8);
    chunk.push(0);
    chunk.push(TYPE_STRING);
    push_u32(chunk, value_index);
}

fn push_reference_attribute(
    chunk: &mut Vec<u8>,
    namespace_index: u32,
    name_index: u32,
    resource_id: u32,
) {
    push_u32(chunk, namespace_index);
    push_u32(chunk, name_index);
    push_u32(chunk, NO_INDEX);
    push_u16(chunk, 8);
    chunk.push(0);
    chunk.push(TYPE_REFERENCE);
    push_u32(chunk, resource_id);
}

fn push_int_attribute(chunk: &mut Vec<u8>, namespace_index: u32, name_index: u32, value: u32) {
    push_u32(chunk, namespace_index);
    push_u32(chunk, name_index);
    push_u32(chunk, NO_INDEX);
    push_u16(chunk, 8);
    chunk.push(0);
    chunk.push(TYPE_INT_DEC);
    push_u32(chunk, value);
}

fn push_bool_attribute(chunk: &mut Vec<u8>, namespace_index: u32, name_index: u32, value: bool) {
    push_u32(chunk, namespace_index);
    push_u32(chunk, name_index);
    push_u32(chunk, NO_INDEX);
    push_u16(chunk, 8);
    chunk.push(0);
    chunk.push(TYPE_INT_BOOLEAN);
    push_u32(chunk, if value { TRUE_VALUE } else { 0 });
}

fn build_activity_end_chunk(line_number: u32, activity_tag_index: u32) -> Vec<u8> {
    build_named_end_chunk(line_number, activity_tag_index)
}

struct LauncherAliasChunkIndexes {
    android_namespace: u32,
    activity_alias_tag: u32,
    intent_filter_tag: u32,
    action_tag: u32,
    category_tag: u32,
    name_attribute: u32,
    enabled_attribute: u32,
    exported_attribute: u32,
    icon_attribute: u32,
    round_icon_attribute: u32,
    target_activity_attribute: u32,
    launcher_alias: u32,
    icon_resource_id: u32,
    main_activity: u32,
    main_action: u32,
    launcher_category: u32,
}

fn build_launcher_alias_chunks(line_number: u32, indexes: &LauncherAliasChunkIndexes) -> Vec<u8> {
    let mut chunks = build_launcher_alias_start_chunk(line_number, indexes);
    chunks.extend_from_slice(&build_empty_start_chunk(
        line_number,
        indexes.intent_filter_tag,
    ));
    chunks.extend_from_slice(&build_named_start_chunk(
        line_number,
        indexes.android_namespace,
        indexes.action_tag,
        indexes.name_attribute,
        indexes.main_action,
    ));
    chunks.extend_from_slice(&build_named_end_chunk(line_number, indexes.action_tag));
    chunks.extend_from_slice(&build_named_start_chunk(
        line_number,
        indexes.android_namespace,
        indexes.category_tag,
        indexes.name_attribute,
        indexes.launcher_category,
    ));
    chunks.extend_from_slice(&build_named_end_chunk(line_number, indexes.category_tag));
    chunks.extend_from_slice(&build_named_end_chunk(
        line_number,
        indexes.intent_filter_tag,
    ));
    chunks.extend_from_slice(&build_named_end_chunk(
        line_number,
        indexes.activity_alias_tag,
    ));
    chunks
}

fn build_launcher_alias_start_chunk(
    line_number: u32,
    indexes: &LauncherAliasChunkIndexes,
) -> Vec<u8> {
    let mut chunk = Vec::with_capacity(156);
    push_start_element_header(&mut chunk, line_number, indexes.activity_alias_tag, 6, 156);
    push_reference_attribute(
        &mut chunk,
        indexes.android_namespace,
        indexes.icon_attribute,
        indexes.icon_resource_id,
    );
    push_string_attribute(
        &mut chunk,
        indexes.android_namespace,
        indexes.name_attribute,
        indexes.launcher_alias,
    );
    push_bool_attribute(
        &mut chunk,
        indexes.android_namespace,
        indexes.enabled_attribute,
        false,
    );
    push_bool_attribute(
        &mut chunk,
        indexes.android_namespace,
        indexes.exported_attribute,
        true,
    );
    push_string_attribute(
        &mut chunk,
        indexes.android_namespace,
        indexes.target_activity_attribute,
        indexes.main_activity,
    );
    push_reference_attribute(
        &mut chunk,
        indexes.android_namespace,
        indexes.round_icon_attribute,
        indexes.icon_resource_id,
    );
    chunk
}

fn build_empty_start_chunk(line_number: u32, tag_index: u32) -> Vec<u8> {
    let mut chunk = Vec::with_capacity(36);
    push_start_element_header(&mut chunk, line_number, tag_index, 0, 36);
    chunk
}

fn build_named_start_chunk(
    line_number: u32,
    android_ns_index: u32,
    tag_index: u32,
    name_attr_index: u32,
    value_index: u32,
) -> Vec<u8> {
    let mut chunk = Vec::with_capacity(56);
    push_start_element_header(&mut chunk, line_number, tag_index, 1, 56);
    push_string_attribute(&mut chunk, android_ns_index, name_attr_index, value_index);
    chunk
}

fn push_start_element_header(
    chunk: &mut Vec<u8>,
    line_number: u32,
    tag_index: u32,
    attribute_count: u16,
    chunk_size: u32,
) {
    push_u16(chunk, RES_XML_START_ELEMENT_TYPE);
    push_u16(chunk, 16);
    push_u32(chunk, chunk_size);
    push_u32(chunk, line_number);
    push_u32(chunk, NO_INDEX);
    push_u32(chunk, NO_INDEX);
    push_u32(chunk, tag_index);
    push_u16(chunk, 20);
    push_u16(chunk, 20);
    push_u16(chunk, attribute_count);
    push_u16(chunk, 0);
    push_u16(chunk, 0);
    push_u16(chunk, 0);
}

struct ProviderStartChunkIndexes {
    android_namespace: u32,
    provider_tag: u32,
    name_attribute: u32,
    provider_name: u32,
    authorities_attribute: u32,
    provider_authority: u32,
    exported_attribute: u32,
}

fn build_provider_start_chunk(line_number: u32, indexes: &ProviderStartChunkIndexes) -> Vec<u8> {
    let mut chunk = Vec::with_capacity(96);
    push_u16(&mut chunk, RES_XML_START_ELEMENT_TYPE);
    push_u16(&mut chunk, 16);
    push_u32(&mut chunk, 96);
    push_u32(&mut chunk, line_number);
    push_u32(&mut chunk, NO_INDEX);
    push_u32(&mut chunk, NO_INDEX);
    push_u32(&mut chunk, indexes.provider_tag);
    push_u16(&mut chunk, 20);
    push_u16(&mut chunk, 20);
    push_u16(&mut chunk, 3);
    push_u16(&mut chunk, 0);
    push_u16(&mut chunk, 0);
    push_u16(&mut chunk, 0);
    push_string_attribute(
        &mut chunk,
        indexes.android_namespace,
        indexes.name_attribute,
        indexes.provider_name,
    );
    push_string_attribute(
        &mut chunk,
        indexes.android_namespace,
        indexes.authorities_attribute,
        indexes.provider_authority,
    );
    push_bool_attribute(
        &mut chunk,
        indexes.android_namespace,
        indexes.exported_attribute,
        false,
    );
    chunk
}

fn build_named_end_chunk(line_number: u32, element_tag_index: u32) -> Vec<u8> {
    let mut chunk = Vec::with_capacity(24);
    push_u16(&mut chunk, RES_XML_END_ELEMENT_TYPE);
    push_u16(&mut chunk, 16);
    push_u32(&mut chunk, 24);
    push_u32(&mut chunk, line_number);
    push_u32(&mut chunk, NO_INDEX);
    push_u32(&mut chunk, NO_INDEX);
    push_u32(&mut chunk, element_tag_index);
    chunk
}

fn build_profileable_start_chunk(
    line_number: u32,
    android_ns_index: u32,
    profileable_tag_index: u32,
    shell_attr_index: u32,
) -> Vec<u8> {
    let mut chunk = Vec::with_capacity(56);
    push_u16(&mut chunk, RES_XML_START_ELEMENT_TYPE);
    push_u16(&mut chunk, 16);
    push_u32(&mut chunk, 56);
    push_u32(&mut chunk, line_number);
    push_u32(&mut chunk, NO_INDEX);
    push_u32(&mut chunk, NO_INDEX);
    push_u32(&mut chunk, profileable_tag_index);
    push_u16(&mut chunk, 20);
    push_u16(&mut chunk, 20);
    push_u16(&mut chunk, 1);
    push_u16(&mut chunk, 0);
    push_u16(&mut chunk, 0);
    push_u16(&mut chunk, 0);
    push_bool_attribute(&mut chunk, android_ns_index, shell_attr_index, true);
    chunk
}

fn build_profileable_end_chunk(line_number: u32, profileable_tag_index: u32) -> Vec<u8> {
    let mut chunk = Vec::with_capacity(24);
    push_u16(&mut chunk, RES_XML_END_ELEMENT_TYPE);
    push_u16(&mut chunk, 16);
    push_u32(&mut chunk, 24);
    push_u32(&mut chunk, line_number);
    push_u32(&mut chunk, NO_INDEX);
    push_u32(&mut chunk, NO_INDEX);
    push_u32(&mut chunk, profileable_tag_index);
    chunk
}

struct StringPool {
    offset: usize,
    header_size: u16,
    chunk_size: u32,
    string_count: u32,
    style_count: u32,
    flags: u32,
    strings_start: u32,
    styles_start: u32,
    strings: Vec<String>,
}

impl StringPool {
    fn parse(data: &[u8]) -> Result<Self> {
        let offset = find_string_pool_offset(data)?;
        let header_size = read_u16(data, offset + 2)?;
        let chunk_size = read_u32(data, offset + 4)?;
        let string_count = read_u32(data, offset + 8)?;
        let style_count = read_u32(data, offset + 12)?;
        let flags = read_u32(data, offset + 16)?;
        let strings_start = read_u32(data, offset + 20)?;
        let styles_start = read_u32(data, offset + 24)?;
        let string_data_start = offset + strings_start as usize;
        let offsets_start = offset + header_size as usize;
        let is_utf8 = flags & UTF8_FLAG != 0;
        let mut strings = Vec::with_capacity(string_count as usize);

        for index in 0..string_count as usize {
            let string_offset = read_u32(data, offsets_start + index * 4)? as usize;
            let absolute_offset = string_data_start + string_offset;
            let value = if is_utf8 {
                decode_utf8_string(data, absolute_offset)?
            } else {
                decode_utf16_string(data, absolute_offset)?
            };
            strings.push(value);
        }

        Ok(Self {
            offset,
            header_size,
            chunk_size,
            string_count,
            style_count,
            flags,
            strings_start,
            styles_start,
            strings,
        })
    }

    fn index_of(&self, value: &str) -> Option<u32> {
        self.strings
            .iter()
            .position(|candidate| candidate == value)
            .and_then(|index| u32::try_from(index).ok())
    }

    fn string_at(&self, index: u32) -> Option<&str> {
        if index == NO_INDEX {
            return None;
        }
        self.strings.get(index as usize).map(String::as_str)
    }

    fn append_string(&self, data: &[u8], value: &str) -> Result<Vec<u8>> {
        let old_chunk_size = self.chunk_size as usize;
        let old_chunk_end = self.offset + old_chunk_size;
        let old_string_offsets_start = self.offset + self.header_size as usize;
        let old_style_offsets_start = old_string_offsets_start + self.string_count as usize * 4;
        let old_string_data_start = self.offset + self.strings_start as usize;
        let old_string_data_end = if self.style_count > 0 && self.styles_start != 0 {
            self.offset + self.styles_start as usize
        } else {
            old_chunk_end
        };

        let old_string_offsets = &data[old_string_offsets_start..old_style_offsets_start];
        let old_style_offsets_end = old_style_offsets_start + self.style_count as usize * 4;
        let old_style_offsets = &data[old_style_offsets_start..old_style_offsets_end];
        let old_string_data = &data[old_string_data_start..old_string_data_end];
        let old_style_data = if self.style_count > 0 && self.styles_start != 0 {
            &data[self.offset + self.styles_start as usize..old_chunk_end]
        } else {
            &[]
        };

        let mut string_data = old_string_data.to_vec();
        let new_string_offset = checked_u32(string_data.len(), "new string offset")?;
        if self.flags & UTF8_FLAG != 0 {
            encode_utf8_string(value, &mut string_data);
        } else {
            encode_utf16_string(value, &mut string_data);
        }
        pad_to_u32(&mut string_data);

        let new_string_count = self.string_count + 1;
        let new_strings_start = self.header_size as usize
            + new_string_count as usize * 4
            + self.style_count as usize * 4;
        let new_styles_start = if self.style_count > 0 {
            new_strings_start + string_data.len()
        } else {
            0
        };
        let new_chunk_size = new_strings_start + string_data.len() + old_style_data.len();

        let mut chunk = Vec::with_capacity(new_chunk_size);
        push_u16(&mut chunk, RES_STRING_POOL_TYPE);
        push_u16(&mut chunk, self.header_size);
        push_u32(&mut chunk, checked_u32(new_chunk_size, "string pool size")?);
        push_u32(&mut chunk, new_string_count);
        push_u32(&mut chunk, self.style_count);
        push_u32(&mut chunk, self.flags & !SORTED_FLAG);
        push_u32(&mut chunk, checked_u32(new_strings_start, "strings start")?);
        push_u32(&mut chunk, checked_u32(new_styles_start, "styles start")?);
        chunk.extend_from_slice(old_string_offsets);
        push_u32(&mut chunk, new_string_offset);
        chunk.extend_from_slice(old_style_offsets);
        chunk.extend_from_slice(&string_data);
        chunk.extend_from_slice(old_style_data);

        let mut output = Vec::with_capacity(data.len() + chunk.len() - old_chunk_size);
        output.extend_from_slice(&data[..self.offset]);
        output.extend_from_slice(&chunk);
        output.extend_from_slice(&data[old_chunk_end..]);

        let root_size = read_u32(data, 4)? as usize;
        let delta = chunk.len() as isize - old_chunk_size as isize;
        let new_root_size = checked_adjusted_size(root_size, delta, "manifest size")?;
        write_u32(&mut output, 4, new_root_size);
        Ok(output)
    }
}

fn find_string_pool_offset(data: &[u8]) -> Result<usize> {
    let mut offset = read_u16(data, 2)? as usize;
    let end = read_u32(data, 4)? as usize;

    while offset + 8 <= end {
        let chunk_type = read_u16(data, offset)?;
        let chunk_size = read_u32(data, offset + 4)? as usize;
        if chunk_size == 0 || offset + chunk_size > data.len() {
            bail!("invalid manifest chunk at offset {offset}");
        }
        if chunk_type == RES_STRING_POOL_TYPE {
            return Ok(offset);
        }
        offset += chunk_size;
    }

    bail!("manifest string pool not found")
}

fn decode_utf8_string(data: &[u8], offset: usize) -> Result<String> {
    let (_, first_len_size) = decode_length8(data, offset)?;
    let (byte_len, second_len_size) = decode_length8(data, offset + first_len_size)?;
    let start = offset + first_len_size + second_len_size;
    let end = start + byte_len;
    let bytes = data.get(start..end).context("UTF-8 string is truncated")?;
    Ok(String::from_utf8_lossy(bytes).into_owned())
}

fn decode_length8(data: &[u8], offset: usize) -> Result<(usize, usize)> {
    let first = *data.get(offset).context("UTF-8 length is truncated")?;
    if first & 0x80 == 0 {
        return Ok((first as usize, 1));
    }
    let second = *data
        .get(offset + 1)
        .context("UTF-8 extended length is truncated")?;
    let value = (((first & 0x7f) as usize) << 8) | second as usize;
    Ok((value, 2))
}

fn decode_utf16_string(data: &[u8], offset: usize) -> Result<String> {
    let (unit_len, len_size) = decode_length16(data, offset)?;
    let start = offset + len_size;
    let end = start + unit_len * 2;
    let bytes = data.get(start..end).context("UTF-16 string is truncated")?;
    let mut units = Vec::with_capacity(unit_len);
    for chunk in bytes.chunks_exact(2) {
        units.push(u16::from_le_bytes([chunk[0], chunk[1]]));
    }
    Ok(String::from_utf16_lossy(&units))
}

fn decode_length16(data: &[u8], offset: usize) -> Result<(usize, usize)> {
    let first = read_u16(data, offset)?;
    if first & 0x8000 == 0 {
        return Ok((first as usize, 2));
    }
    let second = read_u16(data, offset + 2)?;
    let value = (((first & 0x7fff) as usize) << 16) | second as usize;
    Ok((value, 4))
}

fn encode_utf8_string(value: &str, output: &mut Vec<u8>) {
    let utf16_len = value.encode_utf16().count();
    let byte_len = value.len();
    push_length8(output, utf16_len);
    push_length8(output, byte_len);
    output.extend_from_slice(value.as_bytes());
    output.push(0);
}

fn encode_utf16_string(value: &str, output: &mut Vec<u8>) {
    let units: Vec<u16> = value.encode_utf16().collect();
    push_length16(output, units.len());
    for unit in units {
        push_u16(output, unit);
    }
    push_u16(output, 0);
}

fn push_length8(output: &mut Vec<u8>, value: usize) {
    if value > 0x7f {
        output.push(((value >> 8) as u8) | 0x80);
        output.push(value as u8);
    } else {
        output.push(value as u8);
    }
}

fn push_length16(output: &mut Vec<u8>, value: usize) {
    if value > 0x7fff {
        push_u16(output, ((value >> 16) as u16) | 0x8000);
        push_u16(output, value as u16);
    } else {
        push_u16(output, value as u16);
    }
}

fn pad_to_u32(output: &mut Vec<u8>) {
    while !output.len().is_multiple_of(4) {
        output.push(0);
    }
}

fn read_u16(data: &[u8], offset: usize) -> Result<u16> {
    let bytes = data
        .get(offset..offset + 2)
        .with_context(|| format!("read u16 at offset {offset}"))?;
    Ok(u16::from_le_bytes([bytes[0], bytes[1]]))
}

fn read_u32(data: &[u8], offset: usize) -> Result<u32> {
    let bytes = data
        .get(offset..offset + 4)
        .with_context(|| format!("read u32 at offset {offset}"))?;
    Ok(u32::from_le_bytes([bytes[0], bytes[1], bytes[2], bytes[3]]))
}

fn write_u32(data: &mut [u8], offset: usize, value: u32) {
    data[offset..offset + 4].copy_from_slice(&value.to_le_bytes());
}

fn push_u16(output: &mut Vec<u8>, value: u16) {
    output.extend_from_slice(&value.to_le_bytes());
}

fn push_u32(output: &mut Vec<u8>, value: u32) {
    output.extend_from_slice(&value.to_le_bytes());
}

fn checked_u32(value: usize, label: &str) -> Result<u32> {
    u32::try_from(value).with_context(|| format!("{label} does not fit in u32"))
}

fn checked_adjusted_size(value: usize, delta: isize, label: &str) -> Result<u32> {
    let adjusted = if delta >= 0 {
        value
            .checked_add(delta as usize)
            .with_context(|| format!("{label} overflow"))?
    } else {
        value
            .checked_sub(delta.unsigned_abs())
            .with_context(|| format!("{label} underflow"))?
    };
    checked_u32(adjusted, label)
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn update_manifest_adds_permissions_and_components_once() {
        let patch = |input: &[u8]| {
            patch_manifest_components(
                input,
                "dev.fotok.bridge.FoTokSettingsActivity",
                "dev.fotok.bridge.FoTokInitProvider",
                "dev.fotok.bridge.fotok-init",
            )
            .expect("patch manifest")
        };
        let manifest = patch(&build_test_manifest());
        let pool = StringPool::parse(&manifest).expect("parse patched strings");
        for (tag, name) in [
            (USES_PERMISSION_TAG, "android.permission.INTERNET"),
            (
                USES_PERMISSION_TAG,
                "android.permission.ACCESS_NETWORK_STATE",
            ),
            (USES_PERMISSION_TAG, "android.permission.POST_NOTIFICATIONS"),
            (
                USES_PERMISSION_TAG,
                "android.permission.RECEIVE_BOOT_COMPLETED",
            ),
            (
                USES_PERMISSION_TAG,
                "android.permission.REQUEST_INSTALL_PACKAGES",
            ),
            (
                USES_PERMISSION_TAG,
                "android.permission.UPDATE_PACKAGES_WITHOUT_USER_ACTION",
            ),
            (ACTIVITY_TAG, "dev.fotok.bridge.FoTokUpdatesActivity"),
            ("receiver", "dev.fotok.bridge.FoTokUpdatesReceiver"),
            ("service", "dev.fotok.bridge.FoTokUpdatesJob"),
        ] {
            assert!(contains_named_element(&manifest, &pool, tag, name).expect("find declaration"));
        }
        assert_eq!(patch(&manifest), manifest);
    }

    #[test]
    fn screen_capture_permission_elements_are_removed_idempotently() {
        let input = build_test_manifest();
        let input_pool = StringPool::parse(&input).expect("parse input string pool");
        assert!(
            contains_named_element(
                &input,
                &input_pool,
                USES_PERMISSION_TAG,
                SCREEN_CAPTURE_PERMISSION,
            )
            .expect("find screen-capture use permission")
        );
        assert!(
            contains_named_element(
                &input,
                &input_pool,
                PERMISSION_TAG,
                SCREEN_CAPTURE_PERMISSION,
            )
            .expect("find screen-capture permission declaration")
        );

        let patched = remove_named_elements(
            &input,
            &[USES_PERMISSION_TAG, PERMISSION_TAG],
            SCREEN_CAPTURE_PERMISSION,
        )
        .expect("remove screen-capture permission elements");
        let patched_pool = StringPool::parse(&patched).expect("parse patched string pool");

        assert!(
            !contains_named_element(
                &patched,
                &patched_pool,
                USES_PERMISSION_TAG,
                SCREEN_CAPTURE_PERMISSION,
            )
            .expect("check removed use permission")
        );
        assert!(
            !contains_named_element(
                &patched,
                &patched_pool,
                PERMISSION_TAG,
                SCREEN_CAPTURE_PERMISSION,
            )
            .expect("check removed permission declaration")
        );
        assert!(
            contains_named_element(
                &patched,
                &patched_pool,
                USES_PERMISSION_TAG,
                "android.permission.CAMERA",
            )
            .expect("preserve unrelated permission")
        );
        assert_eq!(
            read_u32(&patched, 4).expect("read manifest size") as usize,
            patched.len()
        );

        let repatched = remove_named_elements(
            &patched,
            &[USES_PERMISSION_TAG, PERMISSION_TAG],
            SCREEN_CAPTURE_PERMISSION,
        )
        .expect("repatch screen-capture permission elements");
        assert_eq!(repatched, patched);
    }

    fn build_test_manifest() -> Vec<u8> {
        const MANIFEST_INDEX: u32 = 0;
        const USES_PERMISSION_INDEX: u32 = 1;
        const PERMISSION_INDEX: u32 = 2;
        const APPLICATION_INDEX: u32 = 3;
        const ANDROID_NAMESPACE_INDEX: u32 = 4;
        const NAME_INDEX: u32 = 5;
        const SCREEN_CAPTURE_PERMISSION_INDEX: u32 = 6;
        const CAMERA_PERMISSION_INDEX: u32 = 7;

        let string_pool = build_test_string_pool(&[
            "manifest",
            USES_PERMISSION_TAG,
            PERMISSION_TAG,
            APPLICATION_TAG,
            ANDROID_NS,
            NAME_ATTR,
            SCREEN_CAPTURE_PERMISSION,
            "android.permission.CAMERA",
        ]);
        let mut body = build_empty_start_chunk(1, MANIFEST_INDEX);
        body.extend_from_slice(&build_named_start_chunk(
            2,
            ANDROID_NAMESPACE_INDEX,
            USES_PERMISSION_INDEX,
            NAME_INDEX,
            SCREEN_CAPTURE_PERMISSION_INDEX,
        ));
        body.extend_from_slice(&build_named_end_chunk(2, USES_PERMISSION_INDEX));
        body.extend_from_slice(&build_named_start_chunk(
            3,
            ANDROID_NAMESPACE_INDEX,
            USES_PERMISSION_INDEX,
            NAME_INDEX,
            CAMERA_PERMISSION_INDEX,
        ));
        body.extend_from_slice(&build_named_end_chunk(3, USES_PERMISSION_INDEX));
        body.extend_from_slice(&build_named_start_chunk(
            4,
            ANDROID_NAMESPACE_INDEX,
            PERMISSION_INDEX,
            NAME_INDEX,
            SCREEN_CAPTURE_PERMISSION_INDEX,
        ));
        body.extend_from_slice(&build_named_end_chunk(4, PERMISSION_INDEX));
        body.extend_from_slice(&build_empty_start_chunk(5, APPLICATION_INDEX));
        body.extend_from_slice(&build_named_end_chunk(5, APPLICATION_INDEX));
        body.extend_from_slice(&build_named_end_chunk(6, MANIFEST_INDEX));

        let total_size = 8 + string_pool.len() + body.len();
        let mut manifest = Vec::with_capacity(total_size);
        push_u16(&mut manifest, RES_XML_TYPE);
        push_u16(&mut manifest, 8);
        push_u32(&mut manifest, total_size as u32);
        manifest.extend_from_slice(&string_pool);
        manifest.extend_from_slice(&body);
        manifest
    }

    fn build_test_string_pool(values: &[&str]) -> Vec<u8> {
        let mut string_data = Vec::new();
        let mut offsets = Vec::with_capacity(values.len());
        for value in values {
            offsets.push(string_data.len() as u32);
            encode_utf8_string(value, &mut string_data);
        }
        pad_to_u32(&mut string_data);

        let strings_start = 28 + offsets.len() * 4;
        let chunk_size = strings_start + string_data.len();
        let mut pool = Vec::with_capacity(chunk_size);
        push_u16(&mut pool, RES_STRING_POOL_TYPE);
        push_u16(&mut pool, 28);
        push_u32(&mut pool, chunk_size as u32);
        push_u32(&mut pool, offsets.len() as u32);
        push_u32(&mut pool, 0);
        push_u32(&mut pool, UTF8_FLAG);
        push_u32(&mut pool, strings_start as u32);
        push_u32(&mut pool, 0);
        for offset in offsets {
            push_u32(&mut pool, offset);
        }
        pool.extend_from_slice(&string_data);
        pool
    }

    #[test]
    fn activity_start_chunk_declares_portrait_orientation() {
        let chunk = build_activity_start_chunk(10, 1, 2, 3, 4, 5);

        assert_eq!(
            read_u16(&chunk, 0).expect("read chunk type"),
            RES_XML_START_ELEMENT_TYPE
        );
        assert_eq!(read_u32(&chunk, 4).expect("read chunk size"), 76);
        assert_eq!(read_u32(&chunk, 8).expect("read line number"), 10);
        assert_eq!(read_u32(&chunk, 20).expect("read tag index"), 2);
        assert_eq!(read_u16(&chunk, 28).expect("read attr count"), 2);

        assert_eq!(read_u32(&chunk, 36).expect("read name attr ns"), 1);
        assert_eq!(read_u32(&chunk, 40).expect("read name attr name"), 3);
        assert_eq!(read_u32(&chunk, 44).expect("read name attr raw"), 4);
        assert_eq!(chunk[51], TYPE_STRING);
        assert_eq!(read_u32(&chunk, 52).expect("read name attr value"), 4);

        assert_eq!(read_u32(&chunk, 56).expect("read orientation attr ns"), 1);
        assert_eq!(read_u32(&chunk, 60).expect("read orientation attr name"), 5);
        assert_eq!(
            read_u32(&chunk, 64).expect("read orientation attr raw"),
            NO_INDEX
        );
        assert_eq!(chunk[71], TYPE_INT_DEC);
        assert_eq!(
            read_u32(&chunk, 72).expect("read orientation attr value"),
            PORTRAIT_ORIENTATION_VALUE
        );
    }

    #[test]
    fn provider_start_chunk_declares_non_exported_authority() {
        let indexes = ProviderStartChunkIndexes {
            android_namespace: 1,
            provider_tag: 2,
            name_attribute: 3,
            provider_name: 4,
            authorities_attribute: 5,
            provider_authority: 6,
            exported_attribute: 7,
        };
        let chunk = build_provider_start_chunk(10, &indexes);

        assert_eq!(
            read_u16(&chunk, 0).expect("read chunk type"),
            RES_XML_START_ELEMENT_TYPE
        );
        assert_eq!(read_u32(&chunk, 4).expect("read chunk size"), 96);
        assert_eq!(read_u32(&chunk, 20).expect("read tag index"), 2);
        assert_eq!(read_u16(&chunk, 28).expect("read attr count"), 3);

        assert_eq!(read_u32(&chunk, 36).expect("read name attr ns"), 1);
        assert_eq!(read_u32(&chunk, 40).expect("read name attr name"), 3);
        assert_eq!(read_u32(&chunk, 52).expect("read name attr value"), 4);

        assert_eq!(read_u32(&chunk, 56).expect("read authorities attr ns"), 1);
        assert_eq!(read_u32(&chunk, 60).expect("read authorities attr name"), 5);
        assert_eq!(
            read_u32(&chunk, 72).expect("read authorities attr value"),
            6
        );

        assert_eq!(read_u32(&chunk, 76).expect("read exported attr ns"), 1);
        assert_eq!(read_u32(&chunk, 80).expect("read exported attr name"), 7);
        assert_eq!(chunk[91], TYPE_INT_BOOLEAN);
        assert_eq!(read_u32(&chunk, 92).expect("read exported value"), 0);
    }

    #[test]
    fn launcher_alias_chunks_use_selected_icon_resource() {
        let indexes = LauncherAliasChunkIndexes {
            android_namespace: 1,
            activity_alias_tag: 2,
            intent_filter_tag: 3,
            action_tag: 4,
            category_tag: 5,
            name_attribute: 6,
            enabled_attribute: 7,
            exported_attribute: 8,
            icon_attribute: 9,
            round_icon_attribute: 10,
            target_activity_attribute: 11,
            launcher_alias: 12,
            icon_resource_id: GITLAB_LAUNCHER_ICON_ID,
            main_activity: 13,
            main_action: 14,
            launcher_category: 15,
        };

        let chunks = build_launcher_alias_chunks(42, &indexes);

        assert_eq!(chunks.len(), 400);
        assert_eq!(read_u32(&chunks, 4).expect("read alias size"), 156);
        assert_eq!(read_u32(&chunks, 20).expect("read alias tag"), 2);
        assert_eq!(read_u16(&chunks, 28).expect("read alias attrs"), 6);
        assert_eq!(chunks[51], TYPE_REFERENCE);
        assert_eq!(
            read_u32(&chunks, 52).expect("read launcher icon"),
            GITLAB_LAUNCHER_ICON_ID
        );
        assert_eq!(read_u32(&chunks, 72).expect("read alias name"), 12);
        assert_eq!(read_u32(&chunks, 92).expect("read enabled"), 0);
        assert_eq!(read_u32(&chunks, 112).expect("read exported"), TRUE_VALUE);
        assert_eq!(read_u32(&chunks, 132).expect("read target"), 13);
        assert_eq!(chunks[151], TYPE_REFERENCE);
        assert_eq!(
            read_u32(&chunks, 152).expect("read round icon"),
            GITLAB_LAUNCHER_ICON_ID
        );
        assert_eq!(
            read_u32(&chunks, 156 + 20).expect("read intent-filter tag"),
            3
        );
        assert_eq!(read_u32(&chunks, 192 + 52).expect("read MAIN action"), 14);
        assert_eq!(
            read_u32(&chunks, 272 + 52).expect("read LAUNCHER category"),
            15
        );
    }
}
