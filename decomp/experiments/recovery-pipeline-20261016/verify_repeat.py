"""Parent-side independent proof replay; no compiler/game execution."""
import json
import sys
from pathlib import Path

OUT=Path(__file__).resolve().parent
ROOT=OUT.parents[1]
sys.path.insert(0,str(ROOT/'toolchain/c3'))
import ghidra_rpc_pilot as pilot
from recovery_gate import implementation_fingerprint


def main():
    cal=OUT/'sol-repeat'
    read=pilot.read
    report=read(cal/'report.json');selection=read(cal/'selection.json')
    native,_,_,pins=pilot.inputs()
    assert report['pins']==selection['pins']==pins
    assert report['implementation']==implementation_fingerprint()
    assert report['selection_sha256']==pilot.sha((cal/'selection.json').read_bytes())
    by_name={r['name']:r for r in selection['functions']}
    verified={};artifacts={}
    for result in report['functions']:
        row=by_name[result['name']]
        for chunk in row['chunk_pins']:
            assert pilot.sha(pilot.image_bytes(native,chunk['start'],chunk['end']-chunk['start']))==chunk['sha256']
        if not result['accepted']:continue
        attempt=next(a for a in reversed(result['attempts']) if a['status'].endswith('_exact'))
        directory=cal/attempt['round'];unit=attempt['compiled_unit']
        proposals=read(directory/'submissions.json')
        proposal=next(p for p in proposals if p['name']==result['name'])
        source=directory/(unit+'.pas')
        assert source.read_text(encoding='utf-8')==proposal['source'].replace('PilotUnit',unit)
        binary=directory/'build/Pilot.dll';map_path=directory/'build/Pilot.map'
        pe=pilot.load_pe(binary.read_bytes())
        proof=pilot.check_compiled(pe,directory,row,native,proposal.get('dependencies',[]),unit)
        assert proof['compiled_sha256']==attempt['compiled_sha256']
        assert proof['status']==attempt['status']
        verified[result['name']]={'status':proof['status'],'bytes':row['declared_bytes'],'round':attempt['round'],'unit':unit}
        for p in (source,binary,map_path):artifacts[str(p.relative_to(OUT))]=pilot.sha(p.read_bytes())
    assert len(verified)==11
    assert sum(r['bytes'] for r in verified.values())==383
    out={'accepted':len(verified),'bytes':sum(r['bytes'] for r in verified.values()),
         'all_native_chunk_pins_unchanged':True,'source_matches_submissions':True,
         'rows':verified,'artifact_sha256':artifacts,'pins':pins,
         'scope':'Independent archived body proof replay, not behavior testing or fresh compilation'}
    (OUT/'repeat-independent-validation.json').write_text(json.dumps(out,indent=2)+'\n',encoding='utf-8')
    print('Independent repeat proof: 11 bodies / 383 bytes, all pinned native chunks verified')


if __name__=='__main__':main()
