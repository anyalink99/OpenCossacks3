"""Exercise the mixed build CLI with the single installed SetDown layer and no ASM jobs."""
import hashlib
import json
from pathlib import Path
import shutil
import subprocess
import sys
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
REC = ROOT/'decomp/recovered'
sys.path.insert(0,str(HERE.parent/'fixed-map-bindings-127'))
import install
import setdown_data as data
from fixed_image_cached import backend


def sha(raw):
    return hashlib.sha256(raw).hexdigest()


def cached_trial(project, expected):
    store = backend.configure(project/'build/cache')
    build = install.build_function(backend.compile_pascal)
    out = project/'build/cached.exe'
    modes = []
    for attempt in range(2):
        build(project, REC/'tools/nasm.exe', out, workers=1)
        assert out.read_bytes()==expected
        event, = store.events[attempt:]
        modes.append(event['mode'])
    assert modes==['miss','hit'],modes
    cached_map = store.root/'entries/compile'/event['key']/'symbols.map'
    cached_map.write_bytes(b'invalid MAP')
    build(project, REC/'tools/nasm.exe', out, workers=1)
    assert out.read_bytes()==expected and [r['mode'] for r in store.events]==['miss','hit','miss']
    return dict(events=modes, corrupted_map='recompiled')


def run():
    if not __debug__:
        raise RuntimeError('Strict verification requires assertions')
    manifest = json.loads((REC/'project.json').read_bytes())
    layer = data.owner(manifest)
    frozen = (HERE.parent/'vcl-setdown-20261118/proof.json').read_bytes()
    assert sha(frozen)=='2fec7e65ad212a53aba8036f8cac6ce32dd5ed5bf78de2da5d72d38f8d1d00a1'
    proof = json.loads(frozen)
    interval = proof['native_storage_query']['storage']
    lo = interval['file_offset']
    pair = b''.join(n.to_bytes(4,'little') for n in interval['values'])
    original = (REC/'opaque.bin').read_bytes()
    assert sha(original)==manifest['opaque_sha256'] and original[lo:lo+8]==pair
    # Validate non-overlap against ALL installed rows, before narrowing the run.
    masked = data.load_template(REC,manifest)
    assert masked[lo:lo+8]==bytes(8) and masked[:lo]==original[:lo] and masked[lo+8:]==original[lo+8:]
    expected = bytearray(original)
    setter, = layer['functions']
    source_row, = proof['functions']
    offset = setter['file_offset']
    expected[offset:offset+94] = bytes.fromhex(source_row['native'])
    # This digest describes a deliberately partial test image, not the game EXE.
    scoped = {**manifest,'pascal':None,'pascal_layers':[layer],'chunks':[],
              'original_sha256':sha(expected),'claim':'Private one-layer SetDown test image'}
    results = {}
    with TemporaryDirectory(prefix='sd-',dir=ROOT/'.local') as tmp:
        project = Path(tmp)
        for item in layer['sources']:
            dest = project/item['path']
            dest.parent.mkdir(parents=True,exist_ok=True)
            shutil.copyfile(REC/item['path'],dest)
        for key in ('compiler','library_directory'):
            layer[key] = str(REC/layer[key])
        for item in [*layer['libraries'],*layer['compiler_support']]:
            item['path'] = str(REC/item['path'])
        (project/'project.json').write_text(json.dumps(scoped))
        opaque = project/'opaque.bin'
        def cli(name, *, edit=False, rejection=None):
            out = project/'build'/(name+'.exe')
            args = [sys.executable,str(ROOT/'decomp/decomp.py'),'mixed','build','--project',str(project),
                    '--nasm',str(REC/'tools/nasm.exe'),'--output',str(out),'--workers','1']
            if edit:
                args.append('--allow-changes')
            result = subprocess.run(args,cwd=ROOT,capture_output=True,text=True)
            if rejection:
                assert result.returncode and rejection in result.stderr and not out.exists(),result.stderr
                results[name] = dict(refusal=rejection)
                return
            if result.returncode:
                raise ValueError(result.stderr+result.stdout)
            report = json.loads((project/'build/report.json').read_bytes())
            image = out.read_bytes()
            assert report['assembly_chunks_built']==0 and report['coverage']['pascal_recompiled_bodies']==1
            assert report['source_data']['source_coverage_credit']==0
            assert report['source_data']['emitted_bytes']==image[lo:lo+8].hex()
            assert image[:lo]==expected[:lo] and image[lo+8:]==expected[lo+8:]
            wanted = pair[4:]+pair[:4] if edit else pair
            assert image[lo:lo+8]==wanted and image[offset:offset+94]==bytes.fromhex(source_row['native'])
            results[name] = dict(output_sha256=sha(image),emitted=image[lo:lo+8].hex(),
                                 body_sha256=sha(image[offset:offset+94]),compiled_va=report['source_data']['compiled_va'])
        for name,poison in [('baseline',pair),('zero',bytes(8)),('distinct',bytes.fromhex('deadbeef76543210'))]:
            opaque.write_bytes(original[:lo]+poison+original[lo+8:])
            cli(name)
            assert opaque.read_bytes()[lo:lo+8]==poison
        results['cached_compiler'] = cached_trial(project,expected)
        altered = bytearray(opaque.read_bytes())
        altered[lo-1] ^= 1
        opaque.write_bytes(altered)
        cli('neighbor',rejection='outside DownMessage')
        altered[lo-1] ^= 1
        opaque.write_bytes(altered)
        unit = project/'pascal-vcl-142/ComCtrls.pas'
        src = unit.read_bytes()
        declaration = b'DownMessage: array[Boolean] of Integer = (TB_PRESSBUTTON, TB_CHECKBUTTON);'
        assert src.count(declaration)==1
        unit.write_bytes(src.replace(declaration,declaration.replace(b'TB_PRESSBUTTON, TB_CHECKBUTTON',b'TB_CHECKBUTTON, TB_PRESSBUTTON')))
        cli('unapproved_source_edit',rejection='Pascal source changed')
        cli('swapped_source',edit=True)
        results['changed_file_offsets'] = [lo+i for i,(a,b) in enumerate(zip(pair,pair[4:]+pair[:4])) if a!=b]
        unit.write_bytes(src)
        scoped['chunks'] = [dict(file_offset=lo+7,size=1)]
        (project/'project.json').write_text(json.dumps(scoped))
        cli('overlap',rejection='overlaps a generated interval')
    assert sha((REC/'opaque.bin').read_bytes())==sha(original)
    return dict(scope='one existing Pascal layer, no ASM or full checkpoint',installed_bodies_checked=1,
                native_va=interval['va'],file_offset=lo,full_ownership_layers=len(manifest['pascal_layers']),
                results=results,source_credit=0)


if __name__=='__main__':
    (HERE/'results.json').write_text(json.dumps(run(),indent=2)+'\n')
