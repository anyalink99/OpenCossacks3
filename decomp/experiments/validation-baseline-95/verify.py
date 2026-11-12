"""Fast fresh routing regressions and preserved source94 scope; no nested full builds."""
import argparse,hashlib,json
from pathlib import Path
import runner as r
HERE=Path(__file__).resolve().parent;ROOT=r.ROOT;BASE='cd8c9fc78167004597f0136f6d2aab608a6e3e5d'
checks=r.load('_baseline95_checks',HERE/'checks.py')
ENC=lambda value:(json.dumps(value,indent=2,sort_keys=True)+'\n').encode()
SHA=lambda data:hashlib.sha256(data).hexdigest()
def inputs():return {p.name:SHA(p.read_bytes())for p in sorted([*HERE.glob('*.py'),HERE/'README.md'])}
def preserve():
 old=r.p.tree(BASE);current=r.p.tree('HEAD');r.p.compare_trees(old,current)
 project=json.loads((ROOT/'decomp/recovered/project.json').read_bytes());ledger=json.loads((ROOT/'recovery/accepted.json').read_bytes());before=r.p.load_json(BASE,'decomp/recovered/project.json');accepted=r.p.load_json(BASE,'recovery/accepted.json')
 r.p.metadata(before,project,accepted,ledger)
 # Hash every protected installed source directly; append-only future modules
 # remain allowed without turning this verifier into another whole build.
 for layer in [before['pascal']]+before['pascal_layers']:
  for item in layer.get('sources',[]):r.p.require(SHA((ROOT/'decomp/recovered'/item['path']).read_bytes())==item['sha256'],'Historical installed source changed')
 return dict(base=BASE,protected_indexed_bytes=accepted['source']['indexed_bytes'],protected_bodies=accepted['source']['unique_bodies'])
def run():
 regression=checks.run();r.p.require(regression==dict(methods=12,passed=True),'Wrong routing regression suite');preserved=preserve();return dict(schema=1,functions=[],source_credit=0,regressions=regression,preservation=preserved,current_baseline='canonical-cache95',unchanged_history_and_verifier_obligations=True,one_time_real_build_test='benchmark.py --cache CACHE')
def main():
 p=argparse.ArgumentParser();p.add_argument('--freeze',action='store_true');p.add_argument('--draft',action='store_true');a=p.parse_args();before=inputs()
 if not(a.freeze or a.draft):r.p.require(json.loads((HERE/'inputs-sha256.json').read_bytes())==before,'Baseline95 implementation changed')
 result=run();r.p.require(before==inputs(),'Verifier inputs changed')
 if a.freeze:
  r.p.require(not(HERE/'proof.json').exists(),'Proof already exists');(HERE/'proof.json').write_bytes(ENC(result));(HERE/'inputs-sha256.json').write_bytes(ENC(before))
 elif not a.draft:r.p.require(json.loads((HERE/'proof.json').read_bytes())==result,'Baseline95 proof differs')
 print(json.dumps(dict(passed=True,regressions=result['regressions'],source_credit=0)))
if __name__=='__main__':main()
