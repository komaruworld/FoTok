use std::ffi::{CString, c_char, c_int, c_void};
use std::path::Path;
use std::ptr;

use crate::{palette_styles, profile::RegionProfile};
use jni::JNIEnv;
use jni::objects::{JClass, JString};
use jni::sys::{jint, jintArray, jstring};

fn c_string_or_null(value: &str) -> *mut c_char {
    match CString::new(value) {
        Ok(value) => value.into_raw(),
        Err(_) => ptr::null_mut(),
    }
}

fn static_profile() -> RegionProfile {
    RegionProfile::ua()
}

unsafe extern "C" {
    fn __android_log_print(prio: c_int, tag: *const c_char, fmt: *const c_char, ...) -> c_int;
}

fn android_log(message: &str) {
    let Ok(tag) = CString::new("FOTOK") else {
        return;
    };
    let Ok(fmt) = CString::new("%s") else {
        return;
    };
    let Ok(message) = CString::new(message) else {
        return;
    };

    unsafe {
        let _ = __android_log_print(4, tag.as_ptr(), fmt.as_ptr(), message.as_ptr());
    }
}

#[unsafe(no_mangle)]
pub extern "system" fn JNI_OnLoad(_vm: *mut c_void, _reserved: *mut c_void) -> i32 {
    android_log("FOTOK loaded");
    match serde_json::to_string(&static_profile()) {
        Ok(json) => android_log(&format!("FOTOK profile JSON: {json}")),
        Err(err) => android_log(&format!("FOTOK profile JSON error: {err}")),
    }

    0x0001_0006
}

#[unsafe(no_mangle)]
pub extern "C" fn fotok_profile_json() -> *mut c_char {
    let profile = static_profile();
    match serde_json::to_string(&profile) {
        Ok(json) => c_string_or_null(&json),
        Err(_) => ptr::null_mut(),
    }
}

#[unsafe(no_mangle)]
/// Releases a string returned by a FoTok C API function.
///
/// # Safety
///
/// `value` must be null or a pointer returned by this library through
/// `CString::into_raw`. It must not have been released previously.
pub unsafe extern "C" fn fotok_free_string(value: *mut c_char) {
    if value.is_null() {
        return;
    }

    unsafe {
        let _ = CString::from_raw(value);
    }
}

#[unsafe(no_mangle)]
/// Returns the configured region-profile value for a C string key.
///
/// # Safety
///
/// `key` must be null or point to a valid, NUL-terminated byte sequence for
/// the duration of this call.
pub unsafe extern "C" fn fotok_value(key: *const c_char) -> *mut c_char {
    if key.is_null() {
        return ptr::null_mut();
    }

    let key = unsafe { std::ffi::CStr::from_ptr(key) };
    let Ok(key) = key.to_str() else {
        return ptr::null_mut();
    };

    let profile = static_profile();
    match profile.value_for_key(key) {
        Some(value) => c_string_or_null(value),
        None => ptr::null_mut(),
    }
}

// JNI wrappers for an owned Android app with:
// package dev.fotok.bridge;
// class FoTokNative { native String profileJson(); native String value(String key); }
#[unsafe(no_mangle)]
pub extern "system" fn Java_dev_fotok_bridge_FoTokNative_profileJson(
    mut env: JNIEnv,
    _class: JClass,
) -> jstring {
    let json = serde_json::to_string(&static_profile()).unwrap_or_default();
    jni_new_string(&mut env, &json)
}

#[unsafe(no_mangle)]
pub extern "system" fn Java_dev_fotok_bridge_FoTokNative_value(
    mut env: JNIEnv,
    _class: JClass,
    key: JString,
) -> jstring {
    let Ok(key) = env.get_string(&key) else {
        return ptr::null_mut();
    };
    let key = key.to_string_lossy();
    let profile = static_profile();
    let Some(value) = profile.value_for_key(&key) else {
        return ptr::null_mut();
    };

    jni_new_string(&mut env, value)
}

fn jni_new_string(env: &mut JNIEnv, value: &str) -> jstring {
    match env.new_string(value) {
        Ok(value) => value.into_raw(),
        Err(_) => ptr::null_mut(),
    }
}

#[unsafe(no_mangle)]
pub extern "system" fn Java_dev_fotok_bridge_FoTokOtaClient_applyPatch(
    mut env: JNIEnv,
    _class: JClass,
    base: JString,
    patch: JString,
    output: JString,
) -> jni::sys::jboolean {
    let paths = [base, patch, output].map(|value| env.get_string(&value).ok().map(String::from));
    let [Some(base), Some(patch), Some(output)] = paths else {
        return jni::sys::JNI_FALSE;
    };
    match crate::ota_patch::apply(Path::new(&base), Path::new(&patch), Path::new(&output)) {
        Ok(()) => jni::sys::JNI_TRUE,
        Err(_) => jni::sys::JNI_FALSE,
    }
}

#[unsafe(no_mangle)]
pub extern "system" fn Java_dev_fotok_bridge_FoTokPaletteStyles_nativeColors(
    mut env: JNIEnv,
    _class: JClass,
    seed: jint,
    style: JString,
) -> jintArray {
    let Ok(style) = env.get_string(&style) else {
        return ptr::null_mut();
    };
    let Some(colors) = palette_styles::colors(seed as u32, &style.to_string_lossy()) else {
        return ptr::null_mut();
    };
    let Ok(array) = env.new_int_array(colors.len() as jint) else {
        return ptr::null_mut();
    };
    if env.set_int_array_region(&array, 0, &colors).is_err() {
        return ptr::null_mut();
    }
    array.into_raw()
}
