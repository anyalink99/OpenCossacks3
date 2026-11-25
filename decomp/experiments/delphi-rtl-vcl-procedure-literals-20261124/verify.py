"""Prove closed Delphi literal storage from fresh MAP/replay and an opaque challenge."""
import argparse
from collections import defaultdict
from importlib.util import module_from_spec, spec_from_file_location
from pathlib import Path
import shutil
import subprocess
import sys
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
EXP = HERE.parent
ROOT = HERE.parents[2]
D = ROOT/'decomp'
REC = D/'recovered'
VCL = EXP/'delphi-vcl-initial-window-storage-20261124'
LOCALE = EXP/'delphi-sysutils-locale-initializer-20261124'
EXCEPTION = EXP/'delphi-sysutils-exception-message-20261124'
MIXED = EXP/'fixed-map-bindings-127/mixed_data_image.py'
TOTAL = 210
sys.path[:0] = [str(ROOT/'tools'),str(D/'toolchain/c3'),str(MIXED.parent)]
from address_link import image_bytes, sha
from fixed_image import inside
from mixed_data_image import opaque_reads, validate_string_ownership
from operand_storage_fields import KEY as STRINGS, payload, validate as validate_operand_fields
from project_manifest import encode
from recovery_opaque_audit import dependencies
from recovery_scan_inputs import Intervals, read
from typed_opaque_fields import KEY as SETS, char_set_bytes, validate as validate_typed_fields


def module(name,path):
    spec=spec_from_file_location(name,path)
    result=module_from_spec(spec)
    spec.loader.exec_module(result)
    return result


def fresh_rtl(work,project,ledger,native,pins,path):
    t=module('_literal_procedure_'+path.name,path/'verify.py')
    seed,=[l for l in project['pascal_layers'] if l.get('module')==t.SEED]
    cfg,source=t.source_recipe(seed)
    pe,mp=t.compile_workspace(work,cfg)
    proof=t.read(path/'proof.json')
    fresh,_=t.prove(pe,mp,native,ledger,t.read(t.HISTORICAL),cfg)
    assert proof['functions']==[fresh]
    pins.update(path/x for x in ('verify.py','proof.json','inputs-sha256.json'))
    pins.update(REC/r['path'] for r in cfg['sources'])
    return t,source,pe,fresh


def planned_objects(work,project,ledger,native,pins,cases):
    sys.path.insert(0,str(VCL))
    vcl=module('_vcl_string_literal_sources',VCL/'verify.py')
    sys.path.remove(str(VCL))
    tables,vcl_pins=vcl.predict(work/'vcl',project,read(VCL/'cases.json')['targets'],native,ledger)
    assert tables==read(VCL/'proof.json')['tables']
    pins.update(vcl_pins | {VCL/x for x in ('verify.py','physical.py','proof.json','cases.json')})
    tables={t['symbol']:t for t in tables}

    predicted={}
    locale,source,pe,body=fresh_rtl(work/'locale',project,ledger,native,pins,LOCALE)
    assert b'LeadBytes := [];' in source
    local,=[r for r in body['operand_witnesses'] if r.get('kind')=='procedure_local_empty_Char_set']
    assert local['copied_dwords']==8
    predicted['SysUtils.InitSysLocale.emptyCharSet']=(
        local['native'],'ByteCharSet',[],REC/locale.SOURCE)
    assert image_bytes(pe,local['rebuilt'],32)==char_set_bytes([])

    exc,source,pe,body=fresh_rtl(work/'exception',project,ledger,native,pins,EXCEPTION)
    assert b"Msg.EndValue := '.';" in source
    local,=[r for r in body['operand_witnesses'] if r.get('literal')=='period']
    assert image_bytes(pe,local['compiled_target'],2)==b'.\0'
    predicted['SysUtils.ExceptionErrorMessage.period']=(
        local['native_target'],'PAnsiChar','.',REC/exc.SOURCE)

    for label in ('Classes.UtilWindowClass','Forms.WindowClass'):
        table=tables[label]
        info,=[w for w in table['witnesses'] if 'c_string' in w]
        predicted[label+'.lpszClassName']=(table['values'][9],'PAnsiChar',info['c_string'],REC/table['source'])
    table=tables['Dialogs.ButtonNames']
    info,=[w for w in table['witnesses'] if 'ansi_literals' in w]
    for ptr,text in zip(table['values'],info['ansi_literals'],strict=True):
        predicted['Dialogs.ButtonNames.'+text]=(ptr-8,'AnsiString',text,REC/table['source'])

    assert len(predicted)==len(cases)==15
    result=[]
    for c in cases:
        va,typ,value,path=predicted[c['symbol']]
        assert va==c['va']
        field=dict(type=typ, ranges=value) if typ=='ByteCharSet' else dict(type=typ,text=value)
        data=char_set_bytes(field['ranges']) if typ=='ByteCharSet' else payload(field)
        assert len(data)==c['size'] and image_bytes(native,va,len(data))==data
        off=native.get_offset_from_rva(va-project['image_base'])
        chunk,=[r for r in project['chunks'] if r['file_offset']<=off
                 and off+len(data)<=r['file_offset']+r['size']]
        field.update(offset=off-chunk['file_offset'],size=len(data))
        assert any(a<=field['offset'] and field['offset']+len(data)<=b
                   for a,b in opaque_reads(REC/chunk['source'],chunk))
        result.append(dict(c,file_offset=off,field=field,chunk=chunk['source'],
                           source=path.relative_to(ROOT).as_posix(),sha256=sha(data)))
        pins.update((path,REC/chunk['source']))
    return result


def install_plan(project,objects):
    grouping=defaultdict(lambda:defaultdict(list))
    for item in objects:
        kind=SETS if item['field']['type']=='ByteCharSet' else STRINGS
        grouping[item['chunk']][kind].append(item['field'])
    prior=[]
    final=[]
    tags={SETS:'source_typed_proof',STRINGS:'source_operand_proof'}
    for row in project['chunks']:
        before=dict(row)
        for key in grouping.get(row['source'],{}):
            tag=tags[key]
            if before.get(tag)==HERE.name:
                del before[tag],before[key]
            else:
                assert key not in before and tag not in before
        after=dict(before)
        for key,fields in grouping.get(row['source'],{}).items():
            after[key]=sorted(fields,key=lambda f:f['offset'])
            after[tags[key]]=HERE.name
        prior.append(before)
        final.append(after)
    before=dict(project,chunks=prior)
    after=dict(project,chunks=final)
    validate_operand_fields(after,lambda m: validate_typed_fields(m,validate_string_ownership))
    return before,after,dict(grouping)


def challenge(work,prior,after,tables,grouping,native):
    work.mkdir()
    native=bytes(native)
    poison=bytearray(native)
    for item in tables:
        a=item['file_offset']
        b=a+item['size']
        poison[a:b]=bytes(x^255 for x in native[a:b])
    assert sum(x!=y for x,y in zip(poison,native,strict=True))==TOTAL
    (work/'opaque.bin').write_bytes(poison)
    for source in grouping:
        target=inside(work,source)
        target.parent.mkdir(parents=True,exist_ok=True)
        shutil.copyfile(REC/source,target)
    args=[sys.executable,'-B',str(D/'decomp.py'),'mixed','build','--project',str(work),
          '--nasm',str(REC/'tools/nasm.exe'),'--workers','2']

    def build(image,manifest):
        rows=[]
        for r in manifest['chunks']:
            if r['source'] in grouping:
                a=r['file_offset'];b=a+r['size']
                rows.append(dict(r,baseline_sha256=sha(image[a:b])))
        fixture=dict(manifest,pascal=None,pascal_layers=[],chunks=rows,original_sha256=sha(image),
                     opaque_sha256=sha(poison))
        (work/'project.json').write_bytes(encode(fixture))
        completed=subprocess.run(args,capture_output=True,text=True,encoding='utf8',errors='replace')
        if completed.returncode:
            raise ValueError((completed.stderr+completed.stdout)[-3000:])
        output=work/'build/cossacks.exe'
        assert output.read_bytes()==image
        return sha(output.read_bytes())

    return dict(inverted_bytes=TOTAL,control_sha256=build(poison,prior),restored_sha256=build(native,after))


def verify(install,preview):
    assert not sys.flags.optimize and not (install and preview)
    location=REC/'project.json'
    project=read(location)
    cases=read(HERE/'cases.json')['targets']
    assert sum(r['size'] for r in cases)==TOTAL
    lr=module('_literal_locale_baseline',LOCALE/'verify.py')
    native=lr.load_image()
    original=bytes(native.__data__)
    assert sha(original)==project['original_sha256']
    ledger={r['va']:r for r in read(ROOT/'recovery/accepted.json')['functions']}
    present=Intervals([tuple(span) for r in ledger.values() for span in r['ranges']])
    assert all(not present.overlaps(r['va'],r['va']+r['size']) for r in cases)
    pins={Path(__file__),HERE/'physical.py',HERE/'cases.json',MIXED,D/'decomp.py',
          D/'toolchain/c3/operand_storage_fields.py',D/'toolchain/c3/typed_opaque_fields.py',
          ROOT/'tools/recovery_opaque_audit.py',ROOT/'tools/recovery_carriers.py',REC/'tools/nasm.exe'}
    with TemporaryDirectory(prefix='rtl-vcl-literals-',dir=ROOT/'.local') as tmp:
        stage=Path(tmp)
        objects=planned_objects(stage/'compiler',project,ledger,native,pins,cases)
        prior,after,groups=install_plan(project,objects)
        assert project==(prior if install or preview else after)
        low,_=dependencies(prior,original,2,False)
        high,_=dependencies(after,original,2,False)
        assert sum(low)-sum(high)==TOTAL
        for row in objects:
            a=row['file_offset'];b=a+row['size']
            assert low[a:b]==bytes([1])*row['size'] and not any(high[a:b])
        checked=challenge(stage/'fixture',prior,after,objects,groups,original)
    report=dict(module=HERE.name,functions=[],physical_bytes=TOTAL,image_sha256=sha(original),
                inputs={p.relative_to(ROOT).as_posix():sha(p.read_bytes()) for p in sorted(pins)},
                objects=objects,groups=groups,substitution=checked,
                pins=dict(index_sha256=sha((D/'reference/native_ranges.json').read_bytes())))
    out=HERE/'proof.json'
    if install:
        assert not out.exists()
        location.write_bytes(encode(after))
        out.write_bytes(encode(report))
    elif not preview:
        assert out.read_bytes()==encode(report)
    print(f'{TOTAL} unique Delphi literal bytes generated from typed sources and independently replayed.',flush=True)


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install',action='store_true')
    parser.add_argument('--prove-only',action='store_true')
    args=parser.parse_args()
    verify(args.install,args.prove_only)
