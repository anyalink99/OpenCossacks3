"""Freeze/verify the local survey archive without compiling or running DLLs."""
import argparse,hashlib,json
from pathlib import Path
def digest(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--artifacts',type=Path,required=True);ap.add_argument('--create',action='store_true');a=ap.parse_args();root=a.artifacts.resolve();manifest=root/'artifact-manifest.json'
 excluded={'artifact-manifest.json','artifact-verification.json','claim.json'}
 if a.create:
  if manifest.exists():raise SystemExit('Refuse to overwrite frozen archive')
  rows=[{'path':p.relative_to(root).as_posix(),'size':p.stat().st_size,'sha256':digest(p)} for p in sorted(root.rglob('*')) if p.is_file() and p.name not in excluded]
  manifest.write_text(json.dumps({'claim':'Local candidate archive integrity only; not proof of recovered source','files':rows},indent=2)+'\n')
 data=json.loads(manifest.read_bytes());errors=[]
 for row in data['files']:
  p=root/row['path'];p.resolve().relative_to(root)
  if not p.is_file() or p.stat().st_size!=row['size'] or digest(p)!=row['sha256']:errors.append(row['path'])
 result={'ok':not errors,'checked_files':len(data['files']),'manifest_sha256':digest(manifest),'errors':errors,'runtime_tested':False,'new_accepted_bytes':0}
 (root/'artifact-verification.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result,indent=2))
 if errors:raise SystemExit(1)
if __name__=='__main__':main()
