"""Verify typed OleAut32 and Variant callback dependencies."""
from pathlib import Path

from call_bindings import import_thunks
from trial import require, v
from variant_strings import HERE as STRING_SCOPE, SOURCE, UTILS, api_producer, slot

PATH_INPUTS = (Path(__file__).resolve(), STRING_SCOPE / 'forecast.json')


def path_bindings(compiled, native, mapped, idr, rows):
    images = compiled, native
    source = SOURCE.read_text(encoding='latin1')
    utils = UTILS.read_text(encoding='latin1')
    for row in rows:
        require(idr[row['original_symbol']] == {row['va']}, 'Ambiguous native Variant owner')

    api = 'VariantChangeTypeEx'
    require(f"{api} := FindProc('{api}', @Backup{api});" in utils,
            'VariantChangeTypeEx resolver assignment changed')
    c_init, = mapped[1, 'varutils.initializevarutils']
    n_init, = idr['_unit32.sub_004188d4']
    producers = [api_producer(pe, at, 0x23, api) for pe, at in zip(images, (c_init, n_init))]
    require(mapped[1, 'varutils.backupvariantchangetypeex'] == {producers[0]['fallback']}
            and mapped[2, 'varutils.variantchangetypeex'] == {producers[0]['api_slot']},
            'Unexpected typed Delphi VariantChangeTypeEx producer')
    aliases = 0x418708, 0x8FC9A8
    require(all(slot(pe, at) == producer['api_slot']
                for pe, at, producer in zip(images, aliases, producers)),
            'VariantChangeTypeEx use does not resolve to its initialized slot')
    yield *aliases, dict(kind='Exact OleAut32 export and typed initialized procedure variable',
                         api=api, records=producers)

    require('procedure VariantInit(var V: TVarData); stdcall;' in utils,
            'VariantInit calling convention changed')
    addresses = 0x40AB48, 0x41841C
    require(mapped[1, 'varutils.variantinit'] == {addresses[0]} and
            all(import_thunks(pe)(at) == (b'oleaut32.dll', b'VariantInit')
                for pe, at in zip(images, addresses)), 'Different OleAut32 VariantInit thunk')
    yield *addresses, dict(kind='Identical OleAut32.VariantInit import with TVarData stdcall ABI')

    require('ChangeAnyProc: TAnyProc;' in source and
            'ChangeAnyProc := @VarCastError;' in source, 'Different Variant callback declaration or initialization')
    c_owner, = mapped[1, 'variantsrecovered.variantsrecovered']
    n_owner, = idr['variants.initialization']
    records = []
    for pe, owner, name, lookup in (
        (compiled, c_owner, 'variantsrecovered.varcasterror', lambda n: mapped[1,n]),
        (native, n_owner, 'variants.varcasterror', lambda n: idr[n]),
    ):
        require(v.image_bytes(pe, owner+0x38, 1) == b'\xba' and
                v.image_bytes(pe, owner+0x3D, 2) == b'\x89\x15',
                'Different relocated callback initialization instructions')
        target, storage = slot(pe, owner+0x39), slot(pe, owner+0x3F)
        require(target in lookup(name) and
                v.image_bytes(pe, target, 8) == bytes.fromhex('558bec6a0033c055'),
                'ChangeAnyProc default is not the parameterless Variant cast error')
        sec = pe.get_section_by_rva(storage - pe.OPTIONAL_HEADER.ImageBase)
        require(sec and sec.Characteristics & 0x80000000, 'Callback is not stored in writable data')
        records.append(dict(initializer=owner, target=target, storage=storage))
    require(mapped[2, 'variantsrecovered.changeanyproc'] == {records[0]['storage']},
            'ChangeAnyProc storage differs from the Pascal MAP')
    yield *(r['storage'] for r in records), dict(kind='Typed TAnyProc and matching initialized callback',
                                                records=records)

    require('procedure VarCastError(const ASourceType, ADestType: TVarType);' in source,
            'Typed Variant cast error overload changed')
    ca, va = 0x411D40, 0x4192B4
    require(ca in mapped[1, 'variantsrecovered.varcasterror'] and va in idr['variants.varcasterror']
            and all(v.image_bytes(pe, at, 25) == bytes.fromhex(
                '558bec83c4e4535633c9894dec894de8894de48bf28bd833c0')
                for pe, at in zip(images, (ca, va))), 'Different TVarType cast error overload')
    yield ca, va, dict(kind='Typed TVarType cast error overload and matching argument registers')

    require('function FindCustomVariantType(const AVarType: TVarType; out CustomVariantType: TCustomVariantType): Boolean;' in source,
            'Typed custom Variant lookup overload changed')
    ca, va = 0x417098, 0x4207C4
    require(mapped[1, 'variantsrecovered.findcustomvarianttype'] == {ca}
            and va in idr['variants.findcustomvarianttype']
            and all(v.image_bytes(pe, at, 13) == bytes.fromhex('558bec515356578bf28bd8833d')
                    for pe, at in zip(images, (ca, va))), 'Different numeric custom Variant lookup overload')
    yield ca, va, dict(kind='TVarType overload with the numeric type and output reference register ABI')
