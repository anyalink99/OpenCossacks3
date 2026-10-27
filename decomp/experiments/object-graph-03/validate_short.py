"""Run the unchanged guarded validation protocol in owned short-path storage."""
import argparse,json,re,sys,uuid
from pathlib import Path
ROOT=Path(__file__).resolve().parents[3]
sys.path.insert(0,str(ROOT/'tools'))
from recovery_coordination import Repository,encoded
from recovery import experiment_scripts

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--claim',required=True)
    ap.add_argument('--storage',type=Path,required=True)
    a=ap.parse_args()
    repo=Repository(ROOT)
    if repo.dirty():raise ValueError('Commit the proposed source/proofs first')
    repo.current(a.claim)  # Authenticate using the ordinary local owner token.
    original=repo.local
    common=Path(repo.git('rev-parse','--git-common-dir').stdout.strip())
    if not common.is_absolute():common=repo.root/common
    common=common.resolve();storage=a.storage.resolve()
    relative=storage.relative_to(common.parent)
    if not relative.parts or common==storage or common in storage.parents:
        raise ValueError('Use dedicated storage inside the owning clone, outside Git metadata')
    if any(not re.fullmatch(r'[A-Za-z0-9_.-]+',part)for part in relative.parts):
        raise ValueError('Storage components must be simple literal directory names')
    sample=storage/('validation-'+'0'*36)/'decomp/recovered/pascal-castle-presets/C3CastlePresets.pas'
    if len(str(sample))>125:raise ValueError('Choose shorter --storage for the pinned D7 source path')
    marker=storage/'.recovery-short-validation.json'
    identity={'schema':1,'purpose':'recovery-short-validation','git_common_dir':str(common)}
    if storage.exists():
        if not marker.is_file()or json.loads(marker.read_bytes())!=identity:
            raise ValueError('Preserve existing storage that is not marked as owned validation storage')
    exclude=common/'info/exclude'
    before=exclude.read_bytes()if exclude.exists()else b''
    rule=('/'+relative.as_posix()+'/').encode()
    if rule not in before.splitlines():
        if exclude.exists()and exclude.read_bytes()!=before:raise ValueError('Ignore file changed concurrently')
        exclude.write_bytes(before+(b'\n'if before and not before.endswith(b'\n')else b'')+rule+b'\n')
    storage.mkdir(parents=True,exist_ok=True)
    if not marker.exists():marker.write_bytes(encoded(identity))
    token=repo.token_path(a.claim).read_bytes()
    repo.local=storage
    target=repo.token_path(a.claim)
    if target.exists()and target.read_bytes()!=token:raise ValueError('Preserve a different stored owner token')
    target.write_bytes(token)
    if target.read_bytes()!=token:raise ValueError('Owner token copy differs')
    commands=[[sys.executable,'tools/recovery.py','setup','--skip-venv'],
              [sys.executable,'decomp/decomp.py','mixed','build','--project','recovered'],
              [sys.executable,'tools/recovery.py','ledger','--check']]
    ledger=json.loads((repo.root/'recovery/accepted.json').read_bytes())
    commands += [[sys.executable,name]for name in sorted(set(experiment_scripts(repo.root,ledger)))]
    result=repo.validate(a.claim,commands)
    if result['head']!=repo.rev()or any(r['exit_code']for r in result['commands']):
        raise ValueError('Validation does not describe the current successful commit')
    receipt=storage/(a.claim+'.validation.json')
    data=receipt.read_bytes();destination=original/receipt.name
    previous=destination.read_bytes()if destination.exists()else None
    if previous is not None:
        backup=original/(a.claim+'.previous-validation-'+uuid.uuid4().hex+'.json')
        backup.write_bytes(previous)
        if destination.read_bytes()!=previous:raise ValueError('Receipt changed concurrently')
    elif destination.exists():raise ValueError('Receipt appeared concurrently')
    destination.write_bytes(data)
    if destination.read_bytes()!=data:raise ValueError('Guarded receipt copy differs')
    print(json.dumps({'status':'passed','head':result['head'],'remote_base':result['remote_base'],
                      'commands_passed':len(result['commands']),'worktree':result['worktree']},indent=2))
if __name__=='__main__':main()
