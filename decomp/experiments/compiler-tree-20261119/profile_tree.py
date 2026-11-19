"""Instrument paths and content reads while preparing the exact saved VCL compiler context."""
from collections import Counter
from contextlib import ExitStack
from pathlib import Path
import sys
from time import perf_counter
from unittest.mock import patch

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0,str(ROOT/'tools'))
import recovery_prebind as pre
import project_manifest


def inputs():
    project = pre.v.D/'recovered'
    home = ROOT/'.local/paired19/12'
    pascal,_ = project_manifest.pascal_parts(project)
    return home, {'pascal':pascal}, pre.read(pre.forms.FROZEN)['sources']


def old_context(home,manifest,sources):
    from carrier_context import compilation_context
    return compilation_context(home,pre.v.settings(manifest),sources)


def trace(verifier):
    home,manifest,sources = inputs()
    cfg=pre.v.settings(manifest)
    roots=(Path(cfg['compiler']).parent,Path(cfg['library_directory']))
    paths={}
    seconds=Counter()
    read_bytes=Counter()
    def observe(method,original):
        def timed(path,*args,**kwargs):
            start=perf_counter()
            result=original(path,*args,**kwargs)
            duration=perf_counter()-start
            if any(path.is_relative_to(root) for root in roots):
                counts=paths.setdefault(str(path),Counter())
                phase='repeat' if counts[method] else 'first'
                seconds[method+'_'+phase]+=duration
                if method=='read_bytes':
                    read_bytes[phase]+=len(result)
                counts[method]+=1
            return result
        return timed
    with ExitStack() as ctx:
        for method in ('resolve','read_bytes'):
            ctx.enter_context(patch.object(Path,method,observe(method,getattr(Path,method))))
        import carrier_context
        import recovery_compiler_context
        for module in (carrier_context,recovery_compiler_context):
            ctx.enter_context(patch.object(module,'file_hash',observe('file_hash',module.file_hash)))
        context=verifier(home,manifest,sources)
    assert context==pre.read(home/'producer.json')['context']
    hist={}
    for method in ('resolve','read_bytes','file_hash'):
        hist[method]=dict(Counter(c[method] for c in paths.values() if c[method]))
    distribution={str(Path(p).relative_to(pre.v.D/'recovered').as_posix()):dict(c) for p,c in sorted(paths.items())}
    return dict(histogram=hist,seconds=seconds,read_bytes=read_bytes,paths=distribution,
                tree_count=context['compiler_tree_files'],tree_sha256=context['compiler_tree_sha256'])


if __name__=='__main__':
    result=trace(old_context)
    print({k:v for k,v in result.items() if k!='paths'})
