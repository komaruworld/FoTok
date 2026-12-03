use std::fs;
use std::path::Path;

pub fn assert_templates_absent(directory: &Path, names: &[&str]) {
    for entry in fs::read_dir(directory).expect("list Android feature sources") {
        let entry = entry.expect("read Android feature entry");
        let path = entry.path();
        if entry.file_type().expect("read entry type").is_dir() {
            assert_templates_absent(&path, names);
        } else {
            let name = entry.file_name();
            assert!(
                !names.iter().any(|&item| name == item),
                "{}",
                path.display()
            );
        }
    }
}
