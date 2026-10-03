//! PE resource leaves and Delphi's generated PACKAGEINFO records.
use super::image::Image;
use anyhow::{Context, Result, ensure};
use goblin::pe::PE;
use serde::Serialize;
use std::collections::BTreeMap;

pub type StringResources = BTreeMap<u32, BTreeMap<u32, String>>;

pub fn string_block(data: &[u8]) -> Result<Vec<String>> {
    let mut offset = 0;
    let mut result = Vec::new();
    for _ in 0..16 {
        let length = usize::from(word(data, offset)?);
        offset += 2;
        let text = bytes(data, offset, length * 2)?.as_chunks::<2>().0.iter()
            .map(|w| u16::from_le_bytes(*w)).collect::<Vec<_>>();
        result.push(String::from_utf16(&text)?);
        offset += length * 2;
    }
    // Delphi leaves can contain zero-filled allocation padding after the 16
    // Windows string entries. It is not a seventeenth string or text payload.
    ensure!((data.len()-offset)%2 == 0 && data[offset..].iter().all(|b| *b == 0), "unexpected RT_STRING block suffix");
    Ok(result)
}

pub fn strings(resources: &[Resource<'_>]) -> Result<StringResources> {
    let mut result = StringResources::new();
    for resource in resources.iter().filter(|r| r.kind == Key::Id(6)) {
        let Key::Id(block) = resource.name else { anyhow::bail!("named RT_STRING block") };
        ensure!((1..=4096).contains(&block), "RT_STRING block outside 16-bit ID range");
        for (index, text) in string_block(resource.data)?.into_iter().enumerate() {
            let languages = result.entry((block - 1)*16 + index as u32).or_default();
            ensure!(languages.insert(resource.language,text).is_none(), "duplicate RT_STRING ID/language");
        }
    }
    Ok(result)
}

#[derive(Clone, Debug, PartialEq, Eq, PartialOrd, Ord, Serialize)]
#[serde(untagged)]
pub enum Key {
    Id(u32),
    Name(String),
}

pub struct Resource<'a> {
    pub kind: Key,
    pub name: Key,
    pub language: u32,
    pub data: &'a [u8],
}

fn bytes(data: &[u8], offset: usize, size: usize) -> Result<&[u8]> {
    data.get(
        offset
            ..offset
                .checked_add(size)
                .context("Resource offset overflow")?,
    )
    .context("Truncated resource record")
}
fn word(data: &[u8], offset: usize) -> Result<u16> {
    Ok(u16::from_le_bytes(bytes(data, offset, 2)?.try_into()?))
}
fn dword(data: &[u8], offset: usize) -> Result<u32> {
    Ok(u32::from_le_bytes(bytes(data, offset, 4)?.try_into()?))
}
fn key(data: &[u8], value: u32) -> Result<Key> {
    if value & 0x80000000 == 0 {
        return Ok(Key::Id(value));
    }
    let offset = (value & 0x7fffffff) as usize;
    let count = usize::from(word(data, offset)?);
    let chars = bytes(data, offset + 2, count * 2)?
        .as_chunks::<2>()
        .0
        .iter()
        .map(|b| u16::from_le_bytes(*b))
        .collect::<Vec<_>>();
    Ok(Key::Name(String::from_utf16(&chars)?))
}
fn directory(data: &[u8], offset: usize) -> Result<Vec<(Key, u32)>> {
    let count = usize::from(word(data, offset + 12)?) + usize::from(word(data, offset + 14)?);
    bytes(data, offset + 16, count * 8)?;
    (0..count)
        .map(|i| {
            let row = offset + 16 + i * 8;
            Ok((key(data, dword(data, row)?)?, dword(data, row + 4)?))
        })
        .collect()
}
fn subdirectory(value: u32) -> Result<usize> {
    ensure!(value & 0x80000000 != 0, "Expected a resource directory");
    Ok((value & 0x7fffffff) as usize)
}

pub fn read<'a>(file: &[u8], image: &'a Image) -> Result<Vec<Resource<'a>>> {
    let pe = PE::parse(file)?;
    let Some(table) = pe
        .header
        .optional_header
        .context("PE optional header missing")?
        .data_directories
        .get_resource_table()
        .copied()
        .filter(|d| d.size != 0)
    else {
        return Ok(Vec::new());
    };
    let address = image
        .base
        .checked_add(table.virtual_address)
        .context("Resource RVA overflow")?;
    let data = image.read_exact(address, table.size as usize)?;
    let mut out = Vec::new();
    for (kind, child) in directory(data, 0)? {
        for (name, child) in directory(data, subdirectory(child)?)? {
            for (language, leaf) in directory(data, subdirectory(child)?)? {
                let Key::Id(language) = language else {
                    anyhow::bail!("Named resource language")
                };
                ensure!(
                    leaf & 0x80000000 == 0,
                    "Resource leaf points to a directory"
                );
                let leaf = leaf as usize;
                let rva = dword(data, leaf)?;
                let size = dword(data, leaf + 4)?;
                let address = image
                    .base
                    .checked_add(rva)
                    .context("Resource data RVA overflow")?;
                out.push(Resource {
                    kind: kind.clone(),
                    name: name.clone(),
                    language,
                    data: image.read_exact(address, size as usize)?,
                });
            }
        }
    }
    Ok(out)
}

#[derive(Debug, Serialize)]
pub struct Unit {
    pub name: String,
    pub flags: u8,
}
#[derive(Debug, Serialize)]
pub struct PackageInfo {
    pub flags: u32,
    pub requires: Vec<String>,
    pub units: Vec<Unit>,
}
impl PackageInfo {
    pub fn parse(data: &[u8]) -> Result<Self> {
        // SysUtils.TPackageInfoHeader, TPkgName and TUnitName. The byte before
        // each name is its compiler hash; a unit also carries a flags byte.
        fn name(data: &[u8], offset: &mut usize) -> Result<String> {
            bytes(data, *offset, 1)?;
            *offset += 1;
            let end = data[*offset..]
                .iter()
                .position(|b| *b == 0)
                .context("Unterminated PACKAGEINFO name")?
                + *offset;
            let name = std::str::from_utf8(&data[*offset..end])?.to_owned();
            *offset = end + 1;
            Ok(name)
        }
        let flags = dword(data, 0)?;
        let count = dword(data, 4)? as usize;
        ensure!(
            count <= data.len() / 2,
            "Invalid PACKAGEINFO requires count"
        );
        let mut offset = 8;
        let mut requires = Vec::new();
        for _ in 0..count {
            requires.push(name(data, &mut offset)?);
        }
        let count = dword(data, offset)? as usize;
        offset += 4;
        ensure!(
            count <= (data.len() - offset) / 3,
            "Invalid PACKAGEINFO unit count"
        );
        let mut units = Vec::new();
        for _ in 0..count {
            let flags = bytes(data, offset, 1)?[0];
            offset += 1;
            units.push(Unit {
                name: name(data, &mut offset)?,
                flags,
            });
        }
        ensure!(
            data[offset..].len() < 4 && data[offset..].iter().all(|b| *b == 0),
            "Unexpected PACKAGEINFO trailing data"
        );
        Ok(Self {
            flags,
            requires,
            units,
        })
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    #[test]
    fn string_tables_preserve_utf16_languages_and_reject_bad_payloads() -> Result<()> {
        let mut data = Vec::new();
        for i in 0..16 {
            let text = if i == 3 { "Строка 🌲" } else { "" };
            let words = text.encode_utf16().collect::<Vec<_>>();
            data.extend((words.len() as u16).to_le_bytes());
            for word in words { data.extend(word.to_le_bytes()); }
        }
        data.extend([0;14]);
        let resource = |language| Resource { kind:Key::Id(6), name:Key::Id(2),language,data:&data };
        let tables = strings(&[resource(0),resource(1049)])?;
        assert_eq!(tables[&19][&0],"Строка 🌲");
        assert_eq!(tables[&19][&1049],"Строка 🌲");
        assert!(strings(&[resource(0),resource(0)]).is_err());
        assert!(string_block(&data[..10]).is_err());
        let mut nonzero_suffix = data.clone();
        *nonzero_suffix.last_mut().unwrap() = 1;
        assert!(string_block(&nonzero_suffix).is_err());
        assert!(string_block(&data[..data.len()-1]).is_err());
        Ok(())
    }
    #[test]
    fn package_records_keep_order_flags_and_require_hashes() {
        let data = b"\0\0\x10\xcc\x01\0\0\0\x20rtl\0\x02\0\0\0\x01\x20Root\0\x10\x21Implicit\0\0";
        let info = PackageInfo::parse(data).unwrap();
        assert_eq!(info.requires, ["rtl"]);
        assert_eq!(info.units[0].name, "Root");
        assert_eq!(info.units[1].flags, 0x10);
        assert!(PackageInfo::parse(&data[..data.len() - 3]).is_err());
        assert!(directory(&[0; 15], 0).is_err());
        assert!(key(&[0xff, 0xff], 0x80000000).is_err());
    }
}
