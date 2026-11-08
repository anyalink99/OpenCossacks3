"""Fresh execution of the unchanged v1 checker at its original immutable scope."""
import json,subprocess,sys,uuid
from pathlib import Path
if sys.flags.optimize:raise RuntimeError('Flow63 requires assertions')
import common
flow=common.flow;ROOT=common.ROOT

def run():
    common.audit_v1()
    config=json.loads((ROOT/'.local/recovery-config.json').read_bytes())
    cache=Path(config.get('validation_cache')or ROOT/'.local/flow63-archive-cache')
    flow.fixed_image_cached.configure(cache)
    storage=ROOT/'.local';flow.preflight(storage,1)
    parent=storage/('v1-replay-'+uuid.uuid4().hex[:10]);archive=flow.Archive(parent,common.HEAD);snapshot=None
    log=storage/('v1-replay-'+parent.name+'.log')
    try:
        snapshot=archive.snapshot()
        with log.open('w',encoding='utf8')as out:
            setup=subprocess.run([sys.executable,'tools/recovery.py','setup','--skip-venv'],cwd=snapshot,stdout=out,stderr=subprocess.STDOUT)
            if setup.returncode:raise RuntimeError('v1 replay setup failed')
            cfg=snapshot/'.local/recovery-config.json';data=json.loads(cfg.read_bytes());data['validation_cache']=str(cache);cfg.write_bytes(flow.ENC(data))
            result=subprocess.run([sys.executable,'decomp/experiments/validation-flow-63/verify.py'],cwd=snapshot,stdout=out,stderr=subprocess.STDOUT)
        if result.returncode:raise RuntimeError('Original v1 verifier failed; local log='+log.name)
        common.audit_v1()
        return dict(passed=True,original_checker_unchanged=True,checkpoint=common.HEAD,coverage_credit=0)
    finally:
        if snapshot is not None:flow.safe_remove(snapshot,archive.root)
        if archive.path.exists():archive.path.unlink()

if __name__=='__main__':print(json.dumps(run()))
