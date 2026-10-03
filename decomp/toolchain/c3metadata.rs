//! Cossacks metadata extraction. undelphi facts retain their native addresses.
use anyhow::{Context, Result, ensure};
use serde_json::{Value, json};
use sha2::{Digest, Sha256};
use std::{fs, path::Path};
use undelphi::{DelphiBinary, dfm::DfmObject, properties::Access};

fn access(a: Access) -> Value {
    json!({"kind":format!("{:?}",a.kind),"value":a.value})
}
fn form(obj: &DfmObject<'_>) -> Value {
    json!({"class":obj.class_name(),"name":obj.object_name(),"unit":obj.unit_name(),
        "properties":obj.properties.iter().map(|p|json!({"name":p.name(),"value_debug":format!("{:?}",p.value)})).collect::<Vec<_>>(),
        "children":obj.children.iter().map(form).collect::<Vec<_>>()})
}
pub fn extract(root: &Path, output: &Path, probe: Option<&Path>) -> Result<()> {
    let config: toml::Value = toml::from_str(&fs::read_to_string(root.join("project.toml"))?)?;
    let binary = if let Some(probe) = probe {
        let path = root.join(probe).canonicalize()?;
        ensure!(path.starts_with(root.join(".local").canonicalize()?), "Alternate metadata inputs must be compiler probes inside .local");
        let local = root.join(".local").canonicalize()?;
        ensure!(output.parent().context("Probe output directory missing")?.canonicalize()?.starts_with(&local)
            && output.canonicalize().ok().is_none_or(|p| p.starts_with(&local)), "Probe metadata must stay inside .local");
        path
    } else { root.join(config["project"]["binary"].as_str().context("binary missing")?) };
    let data = fs::read(&binary)?;
    let digest = format!("{:x}",Sha256::digest(&data));
    if probe.is_none() { ensure!(config["target"]["sha256"].as_str()==Some(&digest),"Reference binary hash changed"); }
    let bin = DelphiBinary::parse(&data).context("undelphi rejected the binary")?;
    let compiler = bin.compiler().map(|c|json!({"family":format!("{:?}",c.compiler),
        "version":c.version,"product":c.product_name(),"source":format!("{:?}",c.source),"raw":c.raw}));
    let package = bin.package_info().map(|p|json!({"flags":p.flags,
        "requires":p.requires.iter().map(|r|json!({"name":r.name,"hash":r.hash})).collect::<Vec<_>>(),
        "contains":p.contains.iter().map(|u|json!({"name":u.name,"flags":u.flags,"hash":u.hash})).collect::<Vec<_>>()}));
    let classes: Vec<_> = bin.classes().iter().map(|c| {
        let virtuals = bin.virtual_methods(c);
        json!({"name":c.name(),"unit":bin.unit_name(c),"vmt":c.vmt.self_ptr,
            "vmt_header":c.vmt_va(),"header_slots":c.header_slots(),"size":c.instance_size(),
            "parent":bin.parent_class(c).map(|p|p.vmt.self_ptr),"parent_name":bin.parent_class(c).map(|p|p.name()),
            "rtti":c.vmt.type_info,"init_table":c.vmt.init_table,
            "methods":bin.methods(c).iter().map(|m|json!({"name":m.name(),"address":m.code_va})).collect::<Vec<_>>(),
            "virtual_methods":virtuals.iter().map(|m|json!({"slot":m.slot,"offset":m.slot*4,"address":m.code_va})).collect::<Vec<_>>(),
            "fields":bin.fields(c).iter().map(|f|json!({"name":f.name(),"offset":f.offset,
                "type":bin.field_type(c,f).map(|t|t.name().to_string()),"type_ref_debug":format!("{:?}",f.type_ref)})).collect::<Vec<_>>(),
            "properties":bin.properties(c).iter().map(|p|json!({"name":p.name(),"address":p.va,
                "type":bin.property_type(c,p).map(|t|t.name().to_string()),"type_ref":p.prop_type_ref,
                "get":access(p.get),"set":access(p.set),"stored":access(p.stored),
                "index":p.index,"default":p.default})).collect::<Vec<_>>(),
            "dynamic_methods":bin.dynamic_slots(c).iter().map(|d|json!({"index":d.index,"address":d.handler_va})).collect::<Vec<_>>(),
            "managed_fields":bin.init_table(c).map(|i|i.managed_fields.iter().map(|f|json!({"offset":f.offset,
                "type_ref":f.type_ref,"type":f.field_type.map(|t|t.name().to_string())})).collect::<Vec<_>>())})
    }).collect();
    let entrypoints:Vec<_>=bin.code_entrypoints().iter().map(|e|json!({"address":e.va,"kind":e.kind.as_str(),
        "name":e.name_hint,"unit":e.class.and_then(|c|bin.unit_name(c))})).collect();
    let forms:Vec<_>=bin.forms().iter().map(|(n,o)|json!({"resource":n,"components":o.component_count(),"tree":form(o)})).collect();
    let result=json!({"input_sha256":digest,"image_base":bin.image_base(),"compiler":compiler,
        "edition":format!("{:?}",bin.edition()),"package":package,"classes":classes,"forms":forms,"entrypoints":entrypoints,
        "tool":{"name":"undelphi","revision":"e06e0aa3e32d2ef8f650b3bf55b8a74e333da41a"}});
    if let Some(parent)=output.parent(){fs::create_dir_all(parent)?;}
    fs::write(output,serde_json::to_vec_pretty(&result)?)?;
    println!("Metadata: {} classes, {} forms, {} entrypoint facts; {}",classes.len(),forms.len(),entrypoints.len(),output.display());
    Ok(())
}
