"""Time repeated read-only project inventories across all 503 saved compiler settings."""
import argparse
from collections import Counter
import hashlib
import json
from pathlib import Path
from statistics import median
import subprocess
import sys
from time import perf_counter
from unittest.mock import patch

from input_reads import ManifestReads, ProjectAudit, SourceReads

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path[:0] = [str(HERE.parent/'archive-retry-pe-20261120'),
                str(HERE.parent/'compiler-inventory-20261120')]
from pe_benchmark import backend, peak_mib
import compiler_inventory

MODES = dict(stock=(False,False),source=(True,False),manifest=(False,True),combined=(True,True))


class PlainManifest:
    def __init__(self):
        self.reads = self.parses = 0

    def loads(self, raw):
        self.reads += 1
        self.parses += 1
        return json.loads(raw)


def sample(project,mode):
    source,manifest = MODES[mode]
    parser = ManifestReads() if manifest else PlainManifest()
    read_source = SourceReads(backend.inputs) if source else backend.inputs.source_inventory
    counts = Counter()
    read_bytes,read_text = Path.read_bytes,Path.read_text

    def called(method,path,*args,**kwargs):
        suffix = path.suffix.lower()
        if suffix in ('.pas','.inc','.dpr'):
            counts['pascal_'+method.__name__] += 1
        if path==project/'project.json':
            counts['manifest_file_reads'] += 1
        return method(path,*args,**kwargs)

    def inventory(project,settings,scan=None):
        counts['jobs'] += 1
        return compiler_inventory.compiler(backend.inputs,project,settings,scan)

    with (patch.object(backend.inputs,'source_inventory',read_source),
          patch.object(backend.inputs,'compiler',inventory),
          patch.object(Path,'read_bytes',lambda path,*a,**k:called(read_bytes,path,*a,**k)),
          patch.object(Path,'read_text',lambda path,*a,**k:called(read_text,path,*a,**k))):
        audit = ProjectAudit(backend,parser)
        start = perf_counter()
        first = audit(project,project/'tools/nasm.exe',{})
        parser.loads((project/'project.json').read_bytes())
        second = audit(project,project/'tools/nasm.exe',{})
        seconds = perf_counter()-start
        peak = peak_mib()
    if first!=second:
        raise ValueError('Frozen project inputs changed within a sample')
    # Hash the complete audit after measuring; preserve proof and dependency fields.
    digest = hashlib.sha256(backend.ENC(first)).hexdigest()
    if len(first['compilers'])!=503 or counts['jobs']!=1006:
        raise ValueError('Incorrect saved audit cohort')
    return dict(mode=mode,seconds=seconds,peak_mib=peak,counts=counts,reads=parser.reads,
                parses=parser.parses,matching_jobs=503,signature=digest,
                supported=sum('unsupported' not in r for r in first['compilers']))


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('project',type=Path)
    ap.add_argument('out',type=Path)
    ap.add_argument('--worker',choices=MODES)
    args = ap.parse_args()
    project = args.project.resolve()
    if args.worker:
        print(json.dumps(sample(project,args.worker)))
        return
    args.out.mkdir(parents=True,exist_ok=True)
    values = []
    for order in (('stock','source','manifest','combined'),('combined','manifest','source','stock'),
                  ('manifest','stock','combined','source')):
        for mode in order:
            cmd = [sys.executable,__file__,str(project),str(args.out),'--worker',mode]
            result = json.loads(subprocess.check_output(cmd))
            values.append(result)
            print(mode,round(result['seconds'],2),round(result['peak_mib'],1),flush=True)
    if len({r['signature'] for r in values})!=1:
        raise ValueError('Audit content differs')
    medians = {mode:{k:median(r[k] for r in values if r['mode']==mode) for k in ('seconds','peak_mib')}
               for mode in MODES}
    (args.out/'audit.json').write_text(json.dumps(dict(medians=medians,samples=values),indent=2)+'\n',
                                     encoding='utf8')


if __name__=='__main__':
    main()
