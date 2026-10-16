"""Replay frozen complete frame proofs without rewriting historical metadata."""
import argparse,json,shutil,sys,time
from pathlib import Path
import build_recovery as b
OUT=Path(__file__).resolve().parent;ROOT=OUT.parents[1]
sys.path.insert(0,str(ROOT/'toolchain/c3'))
import ghidra_rpc_pilot as p
from fixed_image import compile_pascal

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--archive',type=Path,default=OUT/'frame-final-archive.json');args=ap.parse_args()
    archive=p.read(args.archive);frozen=OUT/archive['checkpoint']
    for name,digest in archive['artifacts'].items():assert p.sha((frozen/name).read_bytes())==digest,name
    old=p.read(frozen/'report.json');native,index,manifest,pins=p.inputs()
    for key in ['binary_sha256','index_sha256','checker_sha256','bounds_checker_sha256','seh_checker_sha256']:
        assert old['pins'][key]==pins[key],key
    evidence=p.read(OUT/'evidence/007A6430.json');owner=evidence['ownership']
    assert p.sha((ROOT/'reference/delphi_metadata.json').read_bytes())==owner['metadata_file_sha256']
    assert int.from_bytes(p.image_bytes(native,owner['relocated_pointer_va'],4),'little')==0x7a6430
    assert str(0x7a6430)not in index['ranges']
    assert not any(c['start']<0x7a66c8 and c['end']>0x7a6430 for r in index['ranges'].values()for c in r['chunks'])
    scratch=ROOT/'.local'/('camera-frame-replay-'+str(time.time_ns()));directory=scratch/'fresh';directory.mkdir(parents=True)
    for name in ['CameraFrame.pas','CameraMotion.pas','CameraPresets.pas','Pilot.dpr']:shutil.copyfile(frozen/name,directory/name)
    compile_pascal(scratch,p.settings_for(manifest,'fresh'));fresh=b.prove(directory,old)
    for a,z in zip(old['functions'],fresh['functions']):
        assert a['status'].endswith('_exact')and z['status'].endswith('_exact')
        for key in ['name','va','native_bytes','indexed_bytes','native_sha256','compiled_bytes','compiled_sha256','patches']:assert a[key]==z[key],(a['name'],key)
    result={'status':'passed','fresh_complete_proofs':len(fresh['functions']),
      'indexed_bytes':sum(r['indexed_bytes']for r in fresh['functions']),
      'outside_index_bytes':sum(r['native_bytes']-r['indexed_bytes']for r in fresh['functions']),
      'source_sha256':fresh['source_sha256'],'pins':pins,'scope':'Historical frozen input/proofs preserved; manifest changes are integration state, not native evidence.'}
    (OUT/'frame-final-verification.json').write_bytes((json.dumps(result,indent=2)+'\n').encode())
    print(json.dumps(result))
if __name__=='__main__':main()
