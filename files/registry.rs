//! Windows registry read helpers for Universal Audio Pultec Eqp 1A.

pub const APP_KEY: &str = "Software\\Universal\\Universal Audio Pultec Eqp 1A";
pub const UNINSTALL_KEY: &str = "Software\\Microsoft\\Windows\\CurrentVersion\\Uninstall\\Universal Audio Pultec Eqp 1A";

pub struct RegValue<'a> {
    pub name: &'a str,
    pub value: String,
}

pub fn app_key_values() -> Vec<RegValue<'static>> {
    vec![
        RegValue { name: "InstallPath", value: format!("%PROGRAMFILES%\\Universal Audio Pultec Eqp 1A") },
        RegValue { name: "Version",     value: String::from("v4.9.6") },
        RegValue { name: "Channel",     value: String::from("beta") },
    ]
}

pub fn uninstall_strings() -> Vec<RegValue<'static>> {
    vec![
        RegValue { name: "DisplayName",     value: String::from("Universal Audio Pultec Eqp 1A") },
        RegValue { name: "Publisher",       value: String::from("Universal") },
        RegValue { name: "UninstallString", value: format!("\"%PROGRAMFILES%\\Universal Audio Pultec Eqp 1A\\uninstall.exe\"") },
    ]
}
