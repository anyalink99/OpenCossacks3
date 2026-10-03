//! Proof for explicitly reconstructed D7 class interface storage and adapters.
//! This is not proof of other VMT/RTTI tables or of the adapter targets' bodies.
use crate::{
    native::image::{Class, Image},
    pascal::{model::Decl, types::Compiler},
    util::{array, integer, string},
};
use anyhow::{Context, Result, ensure};
use serde_json::{Value, json};
use std::collections::BTreeMap;

#[derive(Debug)]
struct Entry {
    guid: Vec<u8>,
    vtable: u32,
    offset: u32,
}

fn entries(image: &Image, class: &Class) -> Result<Vec<Entry>> {
    let cell = class
        .vmt
        .checked_sub(72)
        .context("interface header underflow")?;
    let table = image.u32(cell).context("missing class interface header")?;
    if table == 0 {
        ensure!(!image.relocated(cell), "nil interface table has relocation");
        return Ok(vec![]);
    }
    ensure!(
        image.relocated(cell),
        "interface table pointer needs relocation"
    );
    let count = image.u32(table).context("truncated interface count")?;
    ensure!(
        count <= 4096 && !image.has_relocation(table, 4),
        "invalid interface count"
    );
    image.read_exact(table, 4 + count as usize * 28)?;
    let mut result = Vec::new();
    for index in 0..count {
        let entry = table
            .checked_add(4 + index * 28)
            .context("interface table overflow")?;
        ensure!(
            !image.has_relocation(entry, 16)
                && image.relocated(entry + 16)
                && !image.has_relocation(entry + 20, 8),
            "interface entry relocation shape differs"
        );
        let vtable = image
            .u32(entry + 16)
            .context("truncated interface vtable")?;
        let offset = image
            .u32(entry + 20)
            .context("truncated interface offset")?;
        ensure!(
            image.u32(entry + 24) == Some(0),
            "property/getter-delegated interfaces are not supported"
        );
        ensure!(
            offset >= 4
                && offset % 4 == 0
                && offset.checked_add(4).is_some_and(|end| end <= class.size),
            "interface pointer lies outside instance storage"
        );
        result.push(Entry {
            guid: image.read_exact(entry, 16)?.to_vec(),
            vtable,
            offset,
        });
    }
    Ok(result)
}

#[derive(Debug, PartialEq)]
enum Adapter {
    Direct(u32),
    Virtual(u32),
}

fn adapter(image: &Image, address: u32, offset: u32) -> Result<Adapter> {
    ensure!(
        image
            .section(address)
            .is_some_and(|s| s.flags & 0x20000000 != 0),
        "interface adapter must be executable code"
    );
    ensure!(
        offset <= 128,
        "large interface adjustments need a separately implemented decoder"
    );
    let adjustment = (-(offset as i32)) as u8;
    let bytes = image.read(address, 13);
    // stdcall adjusts stack Self then jumps to the concrete implementation.
    if bytes.len() >= 10 && bytes[..5] == [0x83, 0x44, 0x24, 0x04, adjustment] && bytes[5] == 0xE9 {
        ensure!(
            !image.has_relocation(address, 10),
            "relative interface adapter has unexpected relocation"
        );
        let displacement = i32::from_le_bytes(bytes[6..10].try_into()?);
        let target = i64::from(address) + 10 + i64::from(displacement);
        return Ok(Adapter::Direct(u32::try_from(target)?));
    }
    // Register-convention virtual adapter preserves the caller's return address
    // and dispatches through the class slot after adjusting EAX Self.
    if bytes.len() == 13
        && bytes[..8] == [0x83, 0xC0, adjustment, 0x50, 0x8B, 0x00, 0x8B, 0x40]
        && bytes[9..] == [0x87, 0x04, 0x24, 0xC3]
    {
        ensure!(
            bytes[8] < 128 && !image.has_relocation(address, 13),
            "unsupported interface virtual displacement"
        );
        return Ok(Adapter::Virtual(u32::from(bytes[8])));
    }
    anyhow::bail!("unsupported interface adapter at {address:#x}")
}

fn member(compiler: &Compiler, class: &Decl, name: &str) -> Result<Decl> {
    let mut current = class.clone();
    loop {
        for method in array(&current.data, "methods") {
            if string(&method["data"], "method_name").eq_ignore_ascii_case(name) {
                return Ok(serde_json::from_value(method.clone())?);
            }
        }
        let parent = string(&current.data, "parent");
        ensure!(
            !parent.is_empty(),
            "{}: missing interface implementation {name}",
            class.name
        );
        current = (*compiler.lookup(parent)?).clone();
    }
}

fn unique<'a>(classes: &'a BTreeMap<u32, Class>, name: &str) -> Result<Option<&'a Class>> {
    let matches = classes
        .values()
        .filter(|c| c.name.eq_ignore_ascii_case(name))
        .collect::<Vec<_>>();
    ensure!(matches.len() <= 1, "ambiguous interface implementer {name}");
    Ok(matches.first().copied())
}

pub fn verify(
    compiler: &mut Compiler,
    native: &Image,
    rebuilt: &Image,
    linked: &BTreeMap<u32, u32>,
) -> Result<Vec<Value>> {
    let originals = native.classes();
    let replacements = rebuilt.classes();
    let declarations = compiler
        .types
        .values()
        .filter(|d| !array(&d.data, "interfaces").is_empty())
        .cloned()
        .collect::<Vec<_>>();
    let mut reports = Vec::new();
    for d in declarations {
        let Some(replacement) = unique(&replacements, &d.name)? else {
            continue;
        };
        let original =
            unique(&originals, &d.name)?.context("missing native interface implementer")?;
        let layout = compiler.layout(&d)?;
        ensure!(
            layout["size"].as_u64() == Some(u64::from(original.size))
                && original.size == replacement.size,
            "{}: interface implementer instance size differs",
            d.name
        );
        let original_entries = entries(native, original)?;
        let replacement_entries = entries(rebuilt, replacement)?;
        let interfaces = array(&d.data, "interfaces");
        ensure!(
            original_entries.len() == interfaces.len()
                && replacement_entries.len() == interfaces.len(),
            "{}: interface table count differs",
            d.name
        );
        let class_slots = compiler.virtual_slots(&d)?;
        for ((name, a), b) in interfaces
            .iter()
            .zip(original_entries)
            .zip(replacement_entries)
        {
            let id = compiler.lookup(name.as_str().context("invalid interface")?)?;
            let guid = if let Some(value) = id.data["guid_value"].as_str() {
                uuid::Uuid::parse_str(value)?.to_bytes_le().to_vec()
            } else {
                vec![0; 16]
            };
            let storage = array(&layout, "fields")
                .iter()
                .find(|f| f["interface_storage"] == *name)
                .context("missing reviewed interface storage")?;
            ensure!(
                a.guid == guid
                    && b.guid == guid
                    && a.offset == b.offset
                    && integer(storage, "offset")? == i64::from(a.offset),
                "{}: interface GUID/hidden offset differs",
                d.name
            );
            let mut methods = Vec::new();
            for (&slot, method) in &compiler.virtual_slots(&id)? {
                let native_cell = a
                    .vtable
                    .checked_add(u32::try_from(slot)?)
                    .context("interface slot overflow")?;
                let rebuilt_cell = b
                    .vtable
                    .checked_add(u32::try_from(slot)?)
                    .context("interface slot overflow")?;
                ensure!(
                    native.relocated(native_cell) && rebuilt.relocated(rebuilt_cell),
                    "interface method pointers need relocation"
                );
                let native_thunk = native
                    .u32(native_cell)
                    .context("missing native interface method")?;
                let rebuilt_thunk = rebuilt
                    .u32(rebuilt_cell)
                    .context("missing rebuilt interface method")?;
                let x = adapter(native, native_thunk, a.offset)?;
                let y = adapter(rebuilt, rebuilt_thunk, b.offset)?;
                let implementation = member(compiler, &d, string(&method.data, "method_name"))?;
                match (x, y) {
                    (Adapter::Direct(x), Adapter::Direct(y)) => {
                        ensure!(
                            implementation.meta["addr"].as_u64() == Some(u64::from(x))
                                && linked.get(&y) == Some(&x),
                            "{}: interface direct target differs",
                            method.name
                        );
                    }
                    (Adapter::Virtual(x), Adapter::Virtual(y)) => {
                        ensure!(
                            x == y
                                && class_slots
                                    .get(&i64::from(x))
                                    .is_some_and(|m| m.name == implementation.name),
                            "{}: interface virtual target differs",
                            method.name
                        );
                    }
                    _ => anyhow::bail!("{}: interface adapter dispatch kind differs", method.name),
                }
                methods.push(json!({"method":string(&method.data,"method_name"),"slot":slot,"native_thunk":native_thunk,"rebuilt_thunk":rebuilt_thunk}));
            }
            reports.push(json!({"class":d.name,"interface":name,"offset":a.offset,"guid":crate::matching::symbols::hex(&guid),
                "native_vtable":a.vtable,"rebuilt_vtable":b.vtable,"methods":methods,"exact":true,
                "scope":"Implemented interface table, storage, adapter instructions and target identities; not callee bodies or other class tables"}));
        }
    }
    Ok(reports)
}

#[cfg(test)]
mod tests {
    use super::*;
    #[test]
    fn complete_interface_proof_rejects_changed_guid_or_target_identity() -> Result<()> {
        let tree = crate::pascal::parser::Parser::new(
            r#"unit X; interface type
IInterface = interface end;
IFoo = interface(IInterface) procedure Echo; stdcall; end;
TObject = class end; // @size 4
TImpl = class(TObject, IFoo) // @size 8 @interfaceoffsets "IFoo=$4"
procedure Echo; stdcall; // @addr $10F0 @ida "void __stdcall $name(TImpl *Self);"
end;
implementation end."#,
            "X.pas",
            true,
            None,
        )?
        .document(false)?;
        let declarations = tree
            .children
            .into_iter()
            .filter_map(|n| n.declaration)
            .collect();
        let mut compiler = Compiler::new(declarations)?;
        let fixture = |base: u32, bad_guid: bool| {
            let mut data = vec![0; 512];
            for (at, value) in [
                (0x34, base + 0x80),
                (0x38, base + 0x90),
                (0x54, base + 0xB0),
                (0x58, 8),
                (0x90, 1),
                (0xA4, base + 0xC0),
                (0xA8, 4),
                (0xC0, base + 0xD0),
            ] {
                data[at..at + 4].copy_from_slice(&value.to_le_bytes());
            }
            data[0xB0..0xB6].copy_from_slice(b"\x05TImpl");
            data[0xD0..0xDA].copy_from_slice(&[0x83, 0x44, 0x24, 0x04, 0xFC, 0xE9, 0x16, 0, 0, 0]);
            data[0x94] = u8::from(bad_guid);
            Image::fixture(
                base,
                data,
                vec![
                    base + 0x34,
                    base + 0x38,
                    base + 0x54,
                    base + 0xA4,
                    base + 0xC0,
                ],
            )
        };
        let native = fixture(0x1000, false);
        let rebuilt = fixture(0x2000, false);
        let linked = [(0x20F0, 0x10F0)].into();
        let report = verify(&mut compiler, &native, &rebuilt, &linked)?;
        assert_eq!(report.len(), 1);
        assert_eq!(report[0]["exact"], true);
        assert_eq!(report[0]["methods"].as_array().unwrap().len(), 1);
        assert!(verify(&mut compiler, &native, &fixture(0x2000, true), &linked).is_err());
        assert!(verify(&mut compiler, &fixture(0x1000, true), &rebuilt, &linked).is_err());
        assert!(verify(&mut compiler, &native, &rebuilt, &[(0x20F0, 0x10F4)].into()).is_err());
        assert!(verify(&mut compiler, &native, &rebuilt, &BTreeMap::new()).is_err());
        Ok(())
    }
    #[test]
    fn interface_adapter_requires_exact_adjustment_and_dispatch() -> Result<()> {
        let direct = Image::fixture(
            0x1000,
            vec![
                0x83, 0x44, 0x24, 0x04, 0xFC, 0xE9, 0x16, 0, 0, 0, 0x90, 0x90, 0x90,
            ],
            vec![],
        );
        assert_eq!(adapter(&direct, 0x1000, 4)?, Adapter::Direct(0x1020));
        assert!(adapter(&direct, 0x1000, 8).is_err());
        let virtual_call = Image::fixture(
            0x1000,
            vec![
                0x83, 0xC0, 0xFC, 0x50, 0x8B, 0, 0x8B, 0x40, 0x20, 0x87, 4, 0x24, 0xC3,
            ],
            vec![],
        );
        assert_eq!(adapter(&virtual_call, 0x1000, 4)?, Adapter::Virtual(0x20));
        assert!(adapter(&virtual_call, 0x1000, 8).is_err());
        let relocated =
            Image::fixture(0x1000, virtual_call.read(0x1000, 13).to_vec(), vec![0x1008]);
        assert!(adapter(&relocated, 0x1000, 4).is_err());
        Ok(())
    }
    #[test]
    fn interface_entries_require_pointer_relocations_and_no_delegation() -> Result<()> {
        let class = Class {
            vmt: 0x1080,
            name: "TImpl".into(),
            size: 8,
            parent: None,
        };
        let fixture = |offset: u32, getter: u32, relocations: Vec<u32>| {
            let mut data = vec![0; 256];
            for (at, value) in [
                (0x38, 0x1090u32),
                (0x90, 1),
                (0xA4, 0x10C0),
                (0xA8, offset),
                (0xAC, getter),
            ] {
                data[at..at + 4].copy_from_slice(&value.to_le_bytes());
            }
            Image::fixture(0x1000, data, relocations)
        };
        let image = fixture(4, 0, vec![0x1038, 0x10A4]);
        let parsed = entries(&image, &class)?;
        assert_eq!(parsed.len(), 1);
        assert_eq!(parsed[0].offset, 4);
        assert_eq!(parsed[0].guid, vec![0; 16]);
        for image in [
            fixture(4, 1, vec![0x1038, 0x10A4]),
            fixture(8, 0, vec![0x1038, 0x10A4]),
            fixture(4, 0, vec![0x10A4]),
            fixture(4, 0, vec![0x1038]),
            fixture(4, 0, vec![0x1038, 0x1094, 0x10A4]),
        ] {
            assert!(entries(&image, &class).is_err());
        }
        Ok(())
    }
}
