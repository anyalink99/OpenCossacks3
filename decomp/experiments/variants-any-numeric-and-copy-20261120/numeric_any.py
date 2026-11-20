"""Bind retained numeric routines through their typed Delphi dispatch paths."""
from pathlib import Path

from call_bindings import import_thunks
from trial import require, v
from variant_paths import PATH_INPUTS
from variant_strings import SOURCE, UTILS, api_producer, reg, slot

NUMERIC_INPUTS = (*PATH_INPUTS, Path(__file__).resolve())
SHORT_CONVERTER = bytes.fromhex('5383c4ec8bd8668b030fb7d083fa14')
FRAME_CONVERTER = bytes.fromhex('558bec83c4005356578945fc33d255')
NUMERIC_CASES = (
    ('Int64', 'Int64', 0x4139A0, 0x41B2D0, 0xF0, 0x149, 0x1E7),
    ('Double', 'Double', 0x4144B0, 0x41BDE0, None, 0xFE, 0x19A),
    ('Date', 'TDateTime', 0x414C20, 0x41C550, None, 0xDE, 0x188),
    ('Currency', 'Currency', 0x415188, 0x41CAB8, None, 0xFA, 0x1C2),
    ('Integer', 'Integer', 0x412EDC, 0x41A80C, 0xF8, 0x15B, 0x1F0),
)


def targets(mapped, idr, name):
    return mapped[1, 'variantsrecovered.'+name], idr['variants.'+name]


def paired_named_call(images, roots, offset, expected):
    for pe, at, owners in zip(images, roots, expected):
        require(len(owners) == 1 and reg.direct_call(pe, at+offset) in owners,
                'Retained Variant dispatch calls a different named path')


def numeric_bindings(compiled, native, mapped, idr):
    images = compiled, native
    source = SOURCE.read_text(encoding='latin1')
    for suffix, result, ca, va, frame, string_call, os_call in NUMERIC_CASES:
        name = '_VarTo'+suffix
        require(f'function {name}(const V: TVarData): {result};' in source and
                mapped[1, 'variantsrecovered.'+name.casefold()] == {ca},
                'Different typed Delphi conversion entry')
        if frame is None:
            prefix = SHORT_CONVERTER
            dispatch = 0x15
        else:
            prefix = FRAME_CONVERTER[:5]+bytes([frame])+FRAME_CONVERTER[6:]
            dispatch = 0x2C
        for pe, at in zip(images, (ca, va)):
            require(v.image_bytes(pe,at,len(prefix)) == prefix and
                    v.image_bytes(pe,at+dispatch,3) == b'\xff\x24\x95' and
                    slot(pe,at+dispatch+3) == at+dispatch+7,
                    'Different TVarType dispatch entry or inline jump table')
        stem = 'varto'+('int' if suffix == 'Integer' else suffix.casefold())
        paired_named_call(images,(ca,va),string_call,targets(mapped,idr,stem+'asstring'))
        paired_named_call(images,(ca,va),os_call,targets(mapped,idr,stem+'viaos'))
        yield ca,va,dict(kind='Typed retained Variant dispatcher with independent string and OS paths',
                         symbol=name, result=result, branch_offsets=[string_call,os_call])

    require('procedure _VarCast(var Dest: TVarData; const Source: TVarData; AVarType: Integer);' in source
            and mapped[1,'variantsrecovered._varcast'] == {0x412B18}, 'Variant cast entry declaration changed')
    roots=0x412B18,0x41A448
    prefix=bytes.fromhex('53568bda8bf0668b030fb7d03bca750c8bd38bc6')
    require(all(v.image_bytes(pe,at,len(prefix))==prefix for pe,at in zip(images,roots)),
            'Different Variant cast argument and tag comparison')
    paired_named_call(images, roots, 0x166,targets(mapped,idr,'varcastasolestr'))
    paired_named_call(images, roots, 0x221,targets(mapped,idr,'varcastrare'))
    yield *roots,dict(kind='Retained TVarData cast with paired OleStr and custom dispatch',
                      branch_offsets=[0x166,0x221])

    api='VarBstrFromBool'
    utils=UTILS.read_text(encoding='latin1')
    require(f"{api} := FindProc('{api}', @Backup{api});" in utils, 'VarBstrFromBool resolver assignment changed')
    c_init,=mapped[1,'varutils.initializevarutils']
    n_init,=idr['_unit32.sub_004188d4']
    records=[api_producer(pe,at,0x1F1,api) for pe,at in zip(images,(c_init,n_init))]
    aliases=0x418700,0x8FC900
    require(mapped[1,'varutils.backupvarbstrfrombool']=={records[0]['fallback']} and
            mapped[2,'varutils.varbstrfrombool']=={records[0]['api_slot']} and
            all(slot(pe,at)==row['api_slot'] for pe,at,row in zip(images,aliases,records)),
            'Different mapped VarBstrFromBool alias or fallback')
    yield *aliases,dict(kind='Exact OleAut32 Boolean-to-BSTR export and typed initialized slots',
                        api=api,records=records)

    require('TBooleanToStringRule = (bsrAsIs, bsrLower, bsrUpper);' in source and
            'BooleanToStringRule: TBooleanToStringRule = bsrAsIs;' in source,
            'Boolean text rule has a different enum or initial value')
    rule=0x41852C,0x8F2FD0
    require(mapped[2,'variantsrecovered.booleantostringrule']=={rule[0]}, 'Wrong Boolean rule MAP storage')
    for pe,at in zip(images,rule):
        section=pe.get_section_by_rva(at-pe.OPTIONAL_HEADER.ImageBase)
        require(section and section.Characteristics & 0x80000000 and v.image_bytes(pe,at,1)==b'\0',
                'Boolean text rule is not initialized to bsrAsIs in writable storage')
    yield *rule,dict(kind='Typed writable bsrAsIs enum byte selected by the matched Boolean conversion')

    require('function VariantCopy(var Dest: TVarData; const Source: TVarData): HRESULT; stdcall;' in ' '.join(utils.split()),
            'VariantCopy calling convention changed')
    copy=0x40AB58,0x41842C
    require(mapped[1,'varutils.variantcopy']=={copy[0]} and
            all(import_thunks(pe)(at)==(b'oleaut32.dll',b'VariantCopy') for pe,at in zip(images,copy)),
            'Different OleAut32 VariantCopy thunk')
    yield *copy,dict(kind='Identical OleAut32.VariantCopy import and TVarData stdcall ABI')

    check=0x412174,0x41973C
    require('procedure VarResultCheck(AResult: HRESULT);' in source and
            all(at in candidates for at,candidates in zip(check,targets(mapped,idr,'varresultcheck'))) and
            all(v.image_bytes(pe,at,10)==bytes.fromhex('85c07405e8a3fdffffc3') for pe,at in zip(images,check)),
            'Different single-argument HRESULT mapper')
    paired_named_call(images,check,4,targets(mapped,idr,'translateresult'))
    yield *check,dict(kind='Exact single HRESULT overload with paired TranslateResult')

    copy_proc=0x412798,0x419E78
    require(all(candidates=={at} for at,candidates in zip(copy_proc,targets(mapped,idr,'varcopycopyproc'))) and
            all(v.image_bytes(pe,at,6)==bytes.fromhex('e8af000000c3') for pe,at in zip(images,copy_proc)),
            'Different VarCopyCopyProc bridge')
    copy_targets=mapped[1,'variantsrecovered._varcopy'],idr['variants.@varcopy']
    paired_named_call(images,copy_proc,0,copy_targets)
    yield *copy_proc,dict(kind='Exact VarCopyCopyProc bridge into paired Delphi VarCopy')

    require('RefAnyProc: TAnyProc;' in source and 'RefAnyProc := @VarInvalidOp;' in source and
            'ClearAnyProc := @VarInvalidOp;' in source, 'RefAnyProc source declaration or default changed')
    init=mapped[1,'variantsrecovered.variantsrecovered'],idr['variants.initialization']
    invalid=targets(mapped,idr,'varinvalidop')
    ref=[]
    for pe,owners,defaults in zip(images,init,invalid):
        owner,=owners
        require(v.image_bytes(pe,owner+0x2E,1)==b'\xb8' and
                v.image_bytes(pe,owner+0x33,1)==b'\xa3' and
                v.image_bytes(pe,owner+0x43,1)==b'\xa3' and
                defaults=={slot(pe,owner+0x2F)}, 'Different RefAnyProc default producer')
        ref.append(slot(pe,owner+0x44))
    require(mapped[2,'variantsrecovered.refanyproc']=={ref[0]}, 'Different RefAnyProc MAP storage')
    yield *ref,dict(kind='Initialized TAnyProc reference callback and paired VarInvalidOp')
