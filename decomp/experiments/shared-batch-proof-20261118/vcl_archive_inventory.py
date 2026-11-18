"""Inventory original Click/SetDown work directories against the saved producer receipts."""
from hashlib import sha256
import json
from pathlib import Path
import re

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]


def collect():
    receipts = {}
    for p in sorted((ROOT/'.local/shared-batch-proof').glob('*/run.json')):
        if not re.fullmatch('[a-f0-9]{32}',p.parent.name):
            continue
        data = json.loads(p.read_bytes())
        receipts[p.parent.name] = dict(sha256=sha256(p.read_bytes()).hexdigest(),artifacts=data.get('artifacts',{}))
    result = {}
    for family,required,dirs in [
        ('click',('Controls','Buttons','ComCtrls'),(ROOT/'.local/click-round-18').iterdir()),
        ('setdown',('ComCtrls',),(ROOT/'.local').glob('setdown-*'))]:
        proof = ROOT/f'decomp/experiments/vcl-{family}-20261118/proof.json'
        sources = json.loads(proof.read_bytes())['sources']
        cases = []
        for path in sorted(p for p in dirs if p.is_dir()):
            files = ['build/VCLProbe142.dll','build/VCLProbe142.map','build/compiler.log',*(u+'.dcu' for u in required)]
            artifacts = {f'pascal-vcl-142/{f}':sha256((path/'pascal-vcl-142'/f).read_bytes()).hexdigest() for f in files}
            matched = [key for key,r in receipts.items() if all(r['artifacts'].get(p)==h for p,h in artifacts.items())]
            cases.append(dict(folder=path.relative_to(ROOT).as_posix(),artifacts=artifacts,matching_receipts=matched,
                              matching_source_files=sum(sha256((path/p).read_bytes()).hexdigest()==h for p,h in sources.items())))
        result[family]=dict(source_files=len(sources),units=list(required),archives=cases,
                            proof=proof.relative_to(ROOT).as_posix(),proof_sha256=sha256(proof.read_bytes()).hexdigest())
    return dict(families=result,receipt_sha256={k:r['sha256'] for k,r in receipts.items()},
                provenance='Retrospective file hashes; original DCU-to-invocation receipts are required for automatic reuse')


if __name__=='__main__':
    print(json.dumps(collect(),indent=2))
