"""Replay frozen artifacts, then independently recompile and compare every proof."""
import json,sys,subprocess,time
from pathlib import Path
OUT=Path(__file__).resolve().parent;ROOT=OUT.parents[1]
sys.path.insert(0,str(OUT));import build
p=build.p
def main():
    native,index,_,pins=p.inputs();archive=p.read(OUT/'archive.json')
    for name,digest in archive['artifacts'].items():assert p.sha((OUT/name).read_bytes())==digest,name
    frozen=p.read(OUT/'pass05/report.json')
    for key in ('binary_sha256','index_sha256','manifest_sha256'):assert frozen['pins'][key]==pins[key]
    assert p.sha((OUT/'CameraMotion.pas').read_bytes())==frozen['source_sha256']
    # verify() only rewrites an equivalent report; archived checks remain frozen.
    scratch=ROOT/'.local'/('camera-motion-verify-'+str(time.time_ns()));scratch.mkdir()
    import shutil
    shutil.copytree(OUT/'pass05',scratch/'archived')
    replay=json.loads(json.dumps(build.verify(scratch/'archived',native,index,pins)))
    for key in ('functions','bindings','external_boundaries','source_sha256'):assert replay[key]==frozen[key],key
    subprocess.run([sys.executable,str(OUT/'build.py'),'--round','fresh','--workspace',str(scratch)],check=True)
    fresh=p.read(scratch/'fresh/report.json')
    for key in ('functions','bindings','external_boundaries','source_sha256'):assert fresh[key]==frozen[key],key
    assert len(fresh['functions'])==9 and all(r['status'].endswith('_exact')for r in fresh['functions'])
    result={'status':'passed','bodies':9,'indexed_bytes':sum(r['native_bytes']for r in fresh['functions']),
     'current_pins':pins,'frozen_pins':frozen['pins'],'archive_sha256':p.sha((OUT/'archive.json').read_bytes()),
     'fresh_compile':str(scratch/'fresh'),'claim':'No new candidate recovery; replay of the frozen threshold-crossing source only.'}
    (OUT/'verification-report.json').write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps(result))
if __name__=='__main__':main()
