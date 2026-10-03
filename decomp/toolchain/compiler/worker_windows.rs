//! Native Windows compiler service. Builds retain the same fingerprint cache as Unix.
use super::state;
use anyhow::{Context, Result, bail, ensure};
use serde_json::{Value, json};
use std::{fs, path::{Path, PathBuf}, process::{Command, Stdio}, time::{Duration, Instant}};
use std::os::windows::process::CommandExt;

#[derive(Clone)]
pub struct Toolchain {
    pub root: PathBuf,
    pub cache: PathBuf,
    pub compiler: PathBuf,
    pub library: PathBuf,
    pub flags: Vec<String>,
    pub worker: String,
    pub no_config: bool,
}
pub fn worker_name(name: Option<&str>) -> Result<String> {
    let name = name.unwrap_or("default");
    ensure!(!name.is_empty() && name.len() <= 24
        && name.as_bytes()[0].is_ascii_alphanumeric()
        && name.bytes().all(|c| c.is_ascii_lowercase() || c.is_ascii_digit() || c == b'_' || c == b'-'),
        "Worker name must be 1–24 lowercase letters, digits, underscores or hyphens");
    Ok(name.into())
}
pub fn winpath(path: &Path) -> String {
    path.to_string_lossy().trim_start_matches(r"\\?\").replace('/', "\\")
}
impl Toolchain {
    pub fn load(root: &Path, name: Option<&str>) -> Result<Self> {
        let root = root.canonicalize()?;
        let config: toml::Value = toml::from_str(&fs::read_to_string(root.join("project.toml"))?)?;
        let worker = worker_name(name)?;
        let mut cache = root.join(config["project"]["cache"].as_str().context("cache path missing")?);
        if worker != "default" { cache = cache.join("workers").join(&worker); }
        let compiler = root.join(config["compiler"]["executable"].as_str().context("compiler path missing")?);
        let library = root.join(config["compiler"]["library"].as_str().context("library path missing")?);
        let flags = config["compiler"].get("flags").and_then(toml::Value::as_array)
            .map(|a| a.iter().filter_map(toml::Value::as_str).map(String::from).collect())
            .unwrap_or_default();
        let no_config = config["compiler"].get("no_config").and_then(toml::Value::as_bool).unwrap_or(true);
        Ok(Self { root, cache, compiler, library, flags, worker, no_config })
    }
    pub fn configuration(&self) -> Value {
        json!({"platform":"windows", "compiler":self.compiler, "library":self.library, "flags":self.flags,"no_config":self.no_config})
    }
    pub fn start(&self) -> Result<Value> {
        ensure!(self.compiler.is_file(), "Compiler missing: run python decomp.py setup");
        ensure!(self.library.is_dir(), "Compiler libraries missing");
        fs::create_dir_all(&self.cache)?;
        Ok(json!({"worker":self.worker,"implementation":"windows-direct","pid":std::process::id()}))
    }
    pub fn status(&self) -> Option<Value> { self.start().ok() }
    pub fn request(&self, action: &str, payload: Value, timeout: Duration) -> Result<Value> {
        match action {
            "status" => self.start(),
            "stop" => Ok(json!({"stopped":true,"implementation":"windows-direct"})),
            "compile" => {
                self.start()?;
                let source = PathBuf::from(payload["source"].as_str().context("source missing")?).canonicalize()?;
                let directory = PathBuf::from(payload["directory"].as_str().context("directory missing")?).canonicalize()?;
                let cache = self.cache.canonicalize()?;
                ensure!(directory.starts_with(&cache) && source.parent() == Some(directory.as_path())
                    && source.extension().is_some_and(|x| x.eq_ignore_ascii_case("dpr")),
                    "Compiler requests must name a .dpr inside the project cache");
                state::compile(&mut Host { timeout }, self, &source, &directory)
            }
            _ => bail!("Supported actions: status, compile, stop"),
        }
    }
}
pub(super) struct Host { timeout: Duration }
impl Host {
    pub(super) fn compile(&mut self, tc: &Toolchain, source: &Path, directory: &Path, rebuild: bool) -> Result<i32> {
        let log = fs::File::create(directory.join("compiler.log"))?;
        let mut command = Command::new(winpath(&tc.compiler));
        if tc.no_config { command.arg("--no-config"); }
        command.args([if rebuild { "-B" } else { "-M" }, "-Q", "-GD"])
            .args(&tc.flags)
            .arg(format!("-U{};{}", winpath(directory), winpath(&tc.library)))
            .arg(format!("-N{}", winpath(directory)))
            .arg(winpath(source)).current_dir(winpath(directory))
            .creation_flags(0x08000000) // CREATE_NO_WINDOW
            .stdin(Stdio::null()).stdout(log.try_clone()?).stderr(log);
        let mut child = command.spawn().context("Could not launch native DCC32")?;
        let started = Instant::now();
        loop {
            if let Some(status) = child.try_wait()? { return Ok(status.code().unwrap_or(-1)); }
            if started.elapsed() >= self.timeout {
                child.kill()?; child.wait()?;
                bail!("DCC32 timed out after {} seconds", self.timeout.as_secs());
            }
            std::thread::sleep(Duration::from_millis(20));
        }
    }
}
pub fn serve(_: Toolchain) -> Result<()> { bail!("Windows uses direct compiler requests, no daemon") }

#[cfg(test)]
mod tests {
    use super::*;
    #[test]
    fn extended_paths_are_accepted_by_legacy_compiler() {
        assert_eq!(winpath(Path::new(r"\\?\C:\projects\test.dpr")), r"C:\projects\test.dpr");
    }
    #[test]
    fn worker_names_cannot_escape_cache() {
        for bad in ["", "../a", "a/b", "A", "-x"] { assert!(worker_name(Some(bad)).is_err()); }
        assert!(worker_name(Some("unit-1")).is_ok());
    }
}
