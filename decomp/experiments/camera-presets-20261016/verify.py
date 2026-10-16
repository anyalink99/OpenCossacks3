"""Replay frozen body proofs and recompile the full source with pinned Delphi 7."""
import json
from pathlib import Path
import subprocess
import sys
import time

OUT=Path(__file__).resolve().parent
ROOT=OUT.parents[1]
sys.path.insert(0,str(ROOT/'toolchain/c3'))
import ghidra_rpc_pilot as p
from graph_link import bounded_body,code_symbols,relocate_body
from address_link import prove_body
from recovery_seh import runtime_bindings
from build import managed_record_layout
from runtime_verify import verify_edited_image


def main():
    native,_,_,pins=p.inputs()
    frozen=OUT/'pass19'
    report=p.read(frozen/'report.json')
    archive=p.read(OUT/'archive.json')
    for name,digest in archive['artifacts'].items():
        assert p.sha((OUT/name).read_bytes())==digest,name
    for key in ('binary_sha256','index_sha256','manifest_sha256'):
        assert pins[key]==report['pins'][key]
    assert p.sha((OUT/'CameraPresets.pas').read_bytes())==report['source_sha256']
    pe=p.load_pe((frozen/'build/Pilot.dll').read_bytes())
    map_text=(frozen/'build/Pilot.map').read_text()
    symbols={s['name']:s for s in code_symbols(map_text,pe,'CameraPresets',allow_methods=True).values()}
    runtime=runtime_bindings(map_text,pe,native)
    bindings={int(k):v for k,v in report['bindings'].items()}
    layout=report['managed_record_proof']
    assert managed_record_layout(pe,layout['compiled_slot'])==managed_record_layout(native,layout['native_slot'])==layout['layout']
    inventory={r['va']:r for r in p.read(frozen/'inventory.json')['functions']}
    checked=[]
    for row in report['functions']:
        symbol=symbols[row['name']]
        code,_=bounded_body(pe,symbol['va'],symbol['upper_bound'],profile='recovery',finally_handlers=tuple(runtime))
        original=p.image_bytes(native,row['va'],row['declared_bytes'])
        assert p.sha(original)==inventory[row['va']]['native_sha256']
        assert p.sha(code)==row['compiled_sha256']
        patches=prove_body(code,symbol['va'],pe,original,row['va'],native,bindings,finally_handlers=tuple(runtime.values()))
        assert patches==row['patches']
        checked.append({'name':row['name'],'bytes':len(original)})
    scratch=ROOT/'.local'/('camera-proof-replay-'+str(time.time_ns()))
    subprocess.run([sys.executable,str(OUT/'build.py'),'--round','fresh','--workspace',str(scratch)],check=True)
    fresh=p.read(scratch/'fresh/report.json')
    # Same source/compiler must reproduce every body, binding, runtime and RTTI proof.
    for key in ('functions','bindings','runtime_body_proofs','managed_record_proof','source_sha256'):
        assert fresh[key]==report[key],key
    demo=OUT/'instant-demo';edit=p.read(demo/'report.json')
    before=(OUT/'CameraPresets.pas').read_text()
    assert before.count(edit['change']['before'])==1
    assert (demo/'CameraPresets.pas').read_text()==before.replace(edit['change']['before'],edit['change']['after'])
    assert p.sha((demo/'CameraPresets.pas').read_bytes())==edit['source_sha256']
    assert p.sha((demo/'build/Pilot.dll').read_bytes())==edit['compiler_image_sha256']
    compiled=p.load_pe((demo/'build/Pilot.dll').read_bytes())
    names={s['name']:s for s in code_symbols((demo/'build/Pilot.map').read_text(),compiled,'CameraPresets').values()}
    setter=names['SetCameraInfoSmoothingChange']
    body,fields=bounded_body(compiled,setter['va'],setter['upper_bound'])
    targets={names[n]['va']:v for n,v in [('GetDMScriptRoot',0x705944),('GetCameraInfoManager',0x710270)]}
    assert targets=={int(k):v for k,v in edit['bindings'].items()}
    relocated,patches=relocate_body({'va':setter['va'],'code':body,'fields':fields},edit['section']['va'],targets)
    data=(demo/'cossacks.exe').read_bytes()
    assert relocated==p.image_bytes(p.load_pe(data),edit['section']['va'],edit['section']['code_size'])
    assert patches==edit['patches']
    verify_edited_image(data,edit,(ROOT/'game/cossacks.exe').read_bytes())
    result={'status':'passed','accepted':len(checked),'native_bytes':sum(r['bytes'] for r in checked),
            'current_pins':pins,'frozen_pins':report['pins'],'fresh_compile':str(scratch/'fresh'),
            'archive_sha256':p.sha((OUT/'archive.json').read_bytes()),'functions':checked,
            'edited_setter_relocated_from_compiler':True,'edited_image_reconstructed_from_baseline':True}
    (OUT/'verification-report.json').write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps({'status':'passed','accepted':len(checked),'native_bytes':result['native_bytes']}))


if __name__=='__main__':main()
