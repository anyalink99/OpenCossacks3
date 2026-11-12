"""Build the current complete baseline in the existing owned canonical cache workspace."""
import argparse,copy,hashlib,importlib,json,shutil,sys,time
from pathlib import Path
ROOT=Path(__file__).resolve().parents[3]
sys.path.insert(0,str(ROOT/'decomp/toolchain/c3'))
import fixed_image_cached as backend
services=importlib.import_module('_c3_validation54.backend')
engine=importlib.import_module('_c3_validation54.engine')
SHA=lambda data:hashlib.sha256(data).hexdigest()
ENC=lambda value:(json.dumps(value,indent=2,sort_keys=True)+'\n').encode()
def require(ok,message):
 if not ok:raise ValueError(message)

def verify_output(report,data,manifest,output):
 require(report.get('whole_file_byte_exact')is True,'Baseline must be whole-file exact')
 require(report.get('source_edits_allowed')is False,'Baseline cannot allow source changes')
 require(report.get('sha256')==SHA(data)==manifest['original_sha256'],'Baseline digest differs')
 require(report.get('size')==len(data)==manifest['original_size'],'Baseline length differs')
 require(Path(report['output']).resolve()==output.resolve(),'Wrong baseline output')

def build(source,cache,output=None,workers=4,nonce=''):
 started=time.perf_counter();source=Path(source)
 require(not source.is_symlink() and source.resolve()==(ROOT/'decomp/recovered').resolve(),'Only the current recovered project is allowed')
 source=source.resolve();require(source.is_dir(),'Invalid source project')
 output=Path(output or source/'build/cossacks.exe').resolve();directory=(source/'build').resolve()
 require(directory.parent==source and output.parent==directory,'Output must stay in this project build directory')
 manifest=json.loads((source/'project.json').read_bytes());backend.configure(Path(cache));ctx=services.context()
 # Raw inventories suffice for copy equality: this source is not compiled.
 # The backend independently classifies and verifies all compiler inputs.
 before=services.inputs.files(source)
 # This is the same bounded, marked, symlink-checked workspace used by accepted
 # edit demonstrations. Absolute compiler paths stay stable across snapshots.
 with services.store().lock('workspace','canonical-edit'):
  workspace=engine.Workspace(services.store().root/'workspaces/edit');workspace.prepare();project=workspace.root/'recovered'
  shutil.copytree(source,project,ignore=shutil.ignore_patterns('build','__pycache__','.git','.local'))
  copied=services.inputs.files(project)
  require(copied==before,'Canonical copy differs from current source inputs')
  target=project/'build/baseline95.exe';report=backend.build_project(project,project/'tools/nasm.exe',output=target,workers=workers)
  data=target.read_bytes();verify_output(report,data,manifest,target)
  require(services.inputs.files(source)==before,'Current inputs changed during build')
  require(services.context()==ctx,'Builder runtime changed during build')
  summary=services.store().summary()
 # Materialize into this validation snapshot, not into an installed game folder.
 directory.mkdir(exist_ok=True);require(not directory.is_symlink(),'Linked build directory')
 for path in [output,directory/'report.json']:
  require(not path.is_symlink(),'Linked output')
  if path.exists():require(path.is_file(),'Output is not a regular file');path.unlink()
 current=copy.deepcopy(report);current['output']=str(output);output.write_bytes(data);(directory/'report.json').write_bytes(ENC(current))
 verify_output(current,output.read_bytes(),manifest,output)
 evidence=dict(schema=1,route='canonical-cache95',request_nonce=nonce,whole_file_byte_exact=True,sha256=current['sha256'],size=current['size'],input_files_digest=SHA(ENC(before)),cache_events=summary,seconds=time.perf_counter()-started)
 folder=ROOT/'.local/baseline95';folder.mkdir(parents=True,exist_ok=True);(folder/'current.json').write_bytes(ENC(evidence));return evidence

def main():
 p=argparse.ArgumentParser();p.add_argument('--cache',type=Path,required=True);p.add_argument('--project',type=Path,default=ROOT/'decomp/recovered');p.add_argument('--output',type=Path);p.add_argument('--workers',type=int,choices=range(1,5),default=4);p.add_argument('--nonce',default='');a=p.parse_args();print(json.dumps(build(a.project,a.cache,a.output,a.workers,a.nonce)),flush=True)
if __name__=='__main__':main()
