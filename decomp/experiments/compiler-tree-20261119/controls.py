"""Exercise the ordinary CLI and independently rated producer on disposable compiler/carrier copies."""
import copy
from contextlib import redirect_stdout
import io
import json
import os
from pathlib import Path
import shutil
from tempfile import TemporaryDirectory
from unittest.mock import patch

from measure import HERE, ROOT, inputs, old_context, pre, prep, saved_context, shared
import recovery
import recovery_manifest_view
from carrier_context import file_hash


def run():
    home,manifest,sources=inputs()
    original=pre.read(home/'producer.json')
    assert file_hash(home/'producer.json')==shared.RECEIPT
    config=pre.v.settings(manifest)
    compiled=Path(config['compiler'])
    libdir=Path(config['library_directory'])
    expected={r['symbol']:r['proof'] for r in prep.inputs() if r['rank']==26}
    results=[]
    with TemporaryDirectory(dir=ROOT/'.local') as folder:
        tmp=Path(folder)
        carrier=tmp/'carrier'
        shutil.copytree(home,carrier)
        dirs={compiled.parent:tmp/'bin',libdir:tmp/'lib'}
        for source,dest in dirs.items():
            shutil.copytree(source,dest)
        def relocate(path):
            for source,dest in dirs.items():
                if path.is_relative_to(source):
                    return dest/path.relative_to(source)
            raise ValueError('Test ref outside the two tool roots')
        view=copy.deepcopy(manifest)
        pascal=view['pascal']
        pascal['compiler']=str(relocate(compiled))
        pascal['library_directory']=str(dirs[libdir])
        for key in ('libraries','compiler_support'):
            for ref,path in zip(pascal[key],config[key],strict=True):
                ref['path']=str(relocate(Path(path['path'])))
        receipt=carrier/'producer.json'
        baseline=old_context(carrier,view,sources)
        assert saved_context(carrier,view,sources)==baseline
        assert {k for k,v in baseline.items() if v!=original['context'][k]}=={
            'working_directory','settings','compiler_tree_sha256'}
        assert {k for k,v in baseline['settings'].items() if v!=original['context']['settings'][k]}=={
            'compiler','library_directory'}

        def bind(ctx):
            receipt.write_text(json.dumps(dict(original,context=ctx)))
            return file_hash(receipt)
        pin=bind(baseline)
        get_view=recovery_manifest_view.for_carrier
        def copied_view(project,digest,cache):
            read,mode=get_view(project,digest,cache)
            assert read==manifest
            return view,mode
        def invoke():
            out=io.StringIO()
            with patch.object(recovery_manifest_view,'for_carrier',copied_view),redirect_stdout(out):
                assert recovery.main(shared.command([26],carrier=carrier,receipt=pin))==0
            assert {r['symbol']:r['proof_sha256'] for r in json.loads(out.getvalue())['queue']['attempts']}==expected
        def refusal(label,path,expected_error):
            try:
                invoke()
            except ValueError as exc:
                assert expected_error in str(exc),str(exc)
                results.append(dict(case=label,file=path.name,refusal=str(exc).split(':')[0]))
            else:
                raise AssertionError('Accepted '+label)
        invoke()
        pinned_compiler=Path(pascal['compiler'])
        library=Path(pascal['libraries'][0]['path'])
        support=next(Path(r['path']) for r in pascal['compiler_support'] if Path(r['path'])!=pinned_compiler)
        for label,path in [('compiler',pinned_compiler),('library',library),('support',support)]:
            data=path.read_bytes()
            stat=path.stat()
            path.write_bytes(data[:-1]+bytes([data[-1]^1]))
            os.utime(path,ns=(stat.st_atime_ns,stat.st_mtime_ns))
            refusal('same_size_mtime_'+label,path,'Compiler/library input changed')
            path.write_bytes(data)
            os.utime(path,ns=(stat.st_atime_ns,stat.st_mtime_ns))
        moved=tmp/'held-library'
        library.rename(moved)
        refusal('removed_pinned',library,'Compiler/library input changed')
        moved.rename(library)
        extra=dirs[libdir]/'tree-control.dat'
        extra.write_bytes(b'unlisted control')
        refusal('added_unlisted',extra,'Changed compiler context')
        with_extra=old_context(carrier,view,sources)
        assert with_extra['compiler_tree_files']==baseline['compiler_tree_files']+1
        assert saved_context(carrier,view,sources)==with_extra
        pin=bind(with_extra)
        invoke()
        extra.unlink()
        refusal('removed_unlisted',extra,'Changed compiler context')
        pin=bind(baseline)
        invoke()
    return dict(baseline_files=baseline['compiler_tree_files'],refusals=results,restored_proofs=expected)


if __name__=='__main__':
    (HERE/'controls.json').write_text(json.dumps(run(),indent=2)+'\n',encoding='utf-8')
