//! Resource IDs may move in an intermediate link, but text/languages/module may
//! not. Only declared native descriptors authorize this identity normalization.
use super::symbols::{Symbols, hex};
use crate::native::{image::Image, resources::StringResources};
use anyhow::{Context, Result, ensure};
use sha2::{Digest, Sha256};
use std::collections::{BTreeMap, BTreeSet};

fn descriptor<'a>(image: &Image, address: u32, module: u32, strings: &'a StringResources) -> Option<&'a BTreeMap<u32,String>> {
    image.read_exact(address, 8).ok()?;
    if !image.constant_storage(address, true) || !image.relocated(address)
        || image.has_relocation(address + 1,7) || image.u32(address)? != module {
        return None;
    }
    let identifier = image.u32(address + 4)?;
    if identifier > u16::MAX as u32 { return None; }
    strings.get(&identifier)
}

fn identity(strings: &BTreeMap<u32,String>) -> Result<String> {
    Ok(format!("resource-string:System.HInstance:{}", hex(&Sha256::digest(serde_json::to_vec(strings)?))))
}

impl Symbols<'_> {
    pub fn bind_resource_strings(&mut self) -> Result<()> {
        if self.evidence.resource_strings.is_empty() { return Ok(()); }
        let module = self.evidence.resource_module.context("resourcestring matching needs a declared System.HInstance identity")?;
        let native_strings = self.images[0].string_resources()?;
        let rebuilt_strings = self.images[1].string_resources()?;
        let mut allowed = BTreeSet::new();
        for (&address, expected) in &self.evidence.resource_strings {
            let value = descriptor(self.images[0],address,module,&native_strings)
                .with_context(||format!("invalid declared resourcestring descriptor at {address:#x}"))?;
            ensure!(value.get(&0) == Some(expected), "resourcestring initializer differs from native neutral-language resource at {address:#x}");
            let token = identity(value)?;
            allowed.insert(token.clone());
            self.states[0].resource_strings.insert(address,token);
        }
        let modules = self.linked.iter().filter(|(_,native)| **native == module).map(|(rebuilt,_)| *rebuilt).collect::<Vec<_>>();
        ensure!(modules.len() == 1, "resourcestring matching needs one linked System.HInstance");
        for address in self.images[1].references_to(modules[0]) {
            if let Some(value) = descriptor(self.images[1],address,modules[0],&rebuilt_strings) {
                let token = identity(value)?;
                if allowed.contains(&token) {
                    self.states[1].resource_strings.insert(address,token);
                }
            }
        }
        Ok(())
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    #[test]
    fn resource_identity_requires_record_relocation_module_and_all_languages() -> Result<()> {
        let strings: StringResources = [(65500,[(0,"Invalid signature".into()),(1033,"Invalid signature".into())].into())].into();
        let fixture = |module:u32,relocations:Vec<u32>| {
            let mut bytes = module.to_le_bytes().to_vec();
            bytes.extend(65500u32.to_le_bytes());
            Image::fixture(0x1000,bytes,relocations)
        };
        let image = fixture(0x2000,vec![0x1000]);
        let value = descriptor(&image,0x1000,0x2000,&strings).unwrap();
        assert!(descriptor(&image,0x1000,0x2004,&strings).is_none());
        assert!(descriptor(&fixture(0x2000,vec![]),0x1000,0x2000,&strings).is_none());
        assert!(descriptor(&fixture(0x2000,vec![0x1000,0x1004]),0x1000,0x2000,&strings).is_none());
        assert!(descriptor(&image,0x1000,0x2000,&BTreeMap::new()).is_none());
        let mut changed = value.clone();
        changed.insert(1033,"Changed".into());
        assert_ne!(identity(value)?,identity(&changed)?);
        changed.remove(&1033);
        assert_ne!(identity(value)?,identity(&changed)?);
        assert_eq!(identity(value)?,identity(strings.get(&65500).unwrap())?);
        Ok(())
    }
}
