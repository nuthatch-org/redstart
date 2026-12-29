use std::{fs, path::Path, process::Command};

#[test]
fn base_initialize_compiles_and_runs() {
    let dir = Path::new(env!("CARGO_MANIFEST_DIR")).join("tests/base");
    let tree = redstart_loader::load(&dir).unwrap();
    redstart_checker::check(&tree).unwrap();
    let mut source = redstart_codegen::rust::generate(&tree).unwrap();
    source.push_str(include_str!("base/recording_host.rs"));
    let tmp = tempfile::tempdir().unwrap();
    let file = tmp.path().join("mapping.rs");
    let bin = tmp.path().join("mapping");
    fs::write(&file, source).unwrap();
    let status = Command::new("rustc")
        .args(["--edition=2021", "-Dwarnings"])
        .arg(file)
        .arg("-o")
        .arg(&bin)
        .status()
        .unwrap();
    assert!(status.success());
    assert!(Command::new(bin).status().unwrap().success());
}

#[test]
fn rejects_unsupported_handlers_instead_of_skipping_them() {
    let dir = Path::new(env!("CARGO_MANIFEST_DIR")).join("../../examples/erc20");
    let tree = redstart_loader::load(&dir).unwrap();
    assert!(redstart_codegen::rust::generate(&tree).is_err());
}
