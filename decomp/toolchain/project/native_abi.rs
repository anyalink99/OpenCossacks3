//! Validate annotated virtual addresses against the pinned undelphi VMT facts.
//! This checks declared slots, not completeness of a class or its binary layout.
use crate::{pascal::model::Decl, project::Project, util::array};
use anyhow::{Context, Result, ensure};
use serde_json::Value;
use std::{fs, path::Path};

pub fn validate(root: &Path, project: &Project) -> Result<usize> {
    let path = root.join("reference/delphi_metadata.json");
    if !path.exists() { return Ok(0); }
    let metadata: Value = serde_json::from_slice(&fs::read(path)?)?;
    ensure!(metadata["input_sha256"] == project.settings["target"]["sha256"],
        "Virtual slot metadata belongs to a different reference binary");
    let mut checked = 0;
    for declaration in project.compiler.types.values().filter(|d| d.kind == "class") {
        checked += validate_class(declaration,&metadata)?;
    }
    Ok(checked)
}

fn validate_class(declaration: &Decl, metadata: &Value) -> Result<usize> {
    let methods = array(&declaration.data,"methods").iter()
        .filter_map(|method| {
            Some((method["name"].as_str()?,method["meta"]["slot"].as_u64()?,method["meta"]["addr"].as_u64()?))
        }).collect::<Vec<_>>();
    if methods.is_empty() { return Ok(0); }
    let candidates = array(metadata,"classes").iter().filter(|class| {
        class["name"].as_str().is_some_and(|name| name.eq_ignore_ascii_case(&declaration.name))
    }).collect::<Vec<_>>();
    ensure!(candidates.len() == 1,"{}: annotated virtual slots require one unambiguous native class",declaration.name);
    let class = candidates[0];
    for (name,offset,address) in &methods {
        let slot = array(class,"virtual_methods").iter().find(|row| row["offset"].as_u64() == Some(*offset))
            .with_context(||format!("{name}: native class has no virtual slot {offset:#x}"))?;
        ensure!(slot["address"].as_u64() == Some(*address),
            "{name}: annotated slot {offset:#x} points to {:#x}, not {address:#x}",
            slot["address"].as_u64().context("Malformed native virtual address")?);
    }
    Ok(methods.len())
}

#[cfg(test)]
mod tests {
    use super::*;
    use serde_json::json;
    #[test]
    fn wrong_virtual_slot_cannot_hide_behind_an_exact_body() -> Result<()> {
        let declaration: Decl = serde_json::from_value(json!({
            "name":"TItem","kind":"class","source":"source/Example.pas:1", "meta":{},
            "start":0,"end":1,"closing":null,"type_span":null,
            "data":{"methods":[{"name":"TItem_Loaded","meta":{"slot":24,"addr":4096}}]}
        }))?;
        let mut metadata = json!({"classes":[{"name":"TItem","virtual_methods":[
            {"offset":24,"address":4096},{"offset":28,"address":8192}]}]});
        assert_eq!(validate_class(&declaration,&metadata)?,1);
        metadata["classes"][0]["virtual_methods"][0]["address"] = json!(8192);
        assert!(validate_class(&declaration,&metadata).is_err());
        metadata["classes"] = json!([]);
        assert!(validate_class(&declaration,&metadata).is_err());
        Ok(())
    }
}
