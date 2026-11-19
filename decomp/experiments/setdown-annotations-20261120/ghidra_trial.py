"""Snapshot the saved project and exercise annotations on that private copy."""
from hashlib import sha256
import json
import os
from pathlib import Path
import shutil
import subprocess
import sys
from uuid import uuid4


HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]


def inventory(rep):
    return {p.relative_to(rep).as_posix():sha256(p.read_bytes()).hexdigest()
            for p in sorted(rep.rglob('*')) if p.is_file()}


def run():
    if sys.argv[1:] not in ([],['--inspect']):
        raise ValueError('Use --inspect or run the complete archive trial')
    inspect_only = sys.argv[1:]==['--inspect']
    if not inspect_only:
        subprocess.run([sys.executable,str(HERE/'table.py')],cwd=ROOT,check=True)
    config = json.loads((ROOT/'.local/recovery-config.json').read_bytes())
    original = Path(config['ghidra_project'])
    dest = ROOT/'recovery-local/setdown-annotations'/uuid4().hex
    dest.mkdir(parents=True)
    copied = dest/original.name
    rep = original.with_suffix('.rep')
    marker = original.read_bytes()
    before = inventory(rep)
    shutil.copyfile(original,copied)
    shutil.copytree(rep,copied.with_suffix('.rep'))
    assert copied.read_bytes()==marker and before and inventory(copied.with_suffix('.rep'))==before==inventory(rep)
    # Never pass the original project to a writable Ghidra session.
    env = os.environ.copy()
    env['GHIDRA_INSTALL_DIR'] = config['ghidra_install']
    rpc = Path(config['ghidra_rpc_dir'])
    python = rpc/'.venv/Scripts/python.exe'
    if not env.get('JAVA_HOME'):
        jdk, = (ROOT/'.local/tools').glob('jdk-21*')
        env['JAVA_HOME'] = str(jdk)
    env['PATH'] = str(Path(env['JAVA_HOME'])/'bin')+os.pathsep+env.get('PATH','')
    phases = ['inspect'] if inspect_only else ['inspect','exercise','reopen','verify-conflict']
    for phase in phases:
        subprocess.run([str(python),str(HERE/'sync_copy.py'),str(copied),phase],
                       cwd=rpc,env=env,check=True,timeout=150)
    if original.read_bytes()!=marker or inventory(rep)!=before:
        raise ValueError('Source project changed during snapshot or trial')
    print(dest,flush=True)
    if len(phases)>1:
        result = {phase:json.loads((dest/(phase+'.json')).read_bytes()) for phase in phases}
        result['original_inventory_sha256'] = sha256(json.dumps(before,sort_keys=True).encode()).hexdigest()
        result['original_files_checked'] = len(before)
        (HERE/'ghidra-result.json').write_text(json.dumps(result,indent=2)+'\n')


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('The archive trial requires assertions')
    run()
