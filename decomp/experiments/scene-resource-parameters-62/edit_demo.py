"""Actual Pascal edit -> complete EXE -> owned resource-graph behavior."""
import sys, json, shutil, argparse, importlib, importlib.util
from pathlib import Path
if sys.flags.optimize: raise RuntimeError('SceneResourceParameters62 requires enabled assertions')
EXP = Path(__file__).resolve().parent; D = EXP.parents[1]; ROOT = D.parent
sys.path.insert(0, str(EXP))
import build, mapped_fixture
spec = importlib.util.spec_from_file_location('_scene_resource_parameters62_cache_location', D/'experiments/script-api-58/edit_demo.py')
previous = importlib.util.module_from_spec(spec); spec.loader.exec_module(previous)
sys.path.insert(0, str(D/'toolchain/c3'))
import fixed_image_cached as backend
from address_link import load_pe, image_bytes, relocation_types, decode, sha
from capstone.x86_const import X86_OP_MEM, X86_OP_IMM, X86_REG_ECX
ENC = lambda x: (json.dumps(x, indent=2, sort_keys=True)+'\n').encode()


def run(cache=None):
    backend.configure(previous.cache_location(cache))
    services = importlib.import_module('_c3_validation54.backend')
    engine = importlib.import_module('_c3_validation54.engine')
    with services.store().lock('workspace', 'environment62-edit'):
        workspace = engine.Workspace(services.store().root/'workspaces/environment62-edit'); workspace.prepare()
        project = workspace.root/'recovered'
        shutil.copytree(D/'recovered', project, ignore=shutil.ignore_patterns('build', '__pycache__'))
        manifest = json.loads((project/'project.json').read_bytes()); nasm = project/'tools/nasm.exe'
        a = project/'build/baseline.exe'; b = project/'build/edited.exe'
        baseline = backend.build_project(project, nasm, output=a)
        assert baseline['whole_file_byte_exact'] and baseline['sha256'] == manifest['original_sha256']
        source=project/build.UNIT/'ResourceProfile.pas';text=source.read_bytes()
        old=b"Name:=ReadText(Values,'Name',Name);";new=b"Name:=ReadText(Values,'Name',ProfileName);"
        assert text.count(old)==1;source.write_bytes(text.replace(old,new))
        edited = backend.build_project(project, nasm, output=b, allow_changes=True)
        original, changed = a.read_bytes(), b.read_bytes()
        positions = [i for i, (x, y) in enumerate(zip(original, changed)) if x != y]
        assert len(original) == len(changed) == manifest['original_size'] and len(positions) == 1
        ap,bp=load_pe(original),load_pe(changed)
        addresses=[ap.OPTIONAL_HEADER.ImageBase+ap.get_rva_from_offset(i)for i in positions]
        assert len(addresses)==1 and 0x750c70<=addresses[0]<0x7524cb
        assert original[positions[0]]==4 and changed[positions[0]]==0x10
        native,*_=build.base.p.inputs()
        selected=[(0x750c70,6235)]
        allowed={v for k,v in build.RTL.items()if k.startswith('ResourceNative.')or k.startswith('System.')or k=='SysUtils.Trim'}
        for pe in [ap,bp]:
            for va,size in selected:
                code=image_bytes(pe,va,size)
                if pe is ap:assert code==image_bytes(native,va,size)
                assert all(k==3 for a,k in relocation_types(pe).items()if va<=a<va+size)
                build.bitset_finally.bounded(pe,va,va+size,0x404d1c)
                for q in decode(code,va):
                    for op in q.operands:
                        if op.type==X86_OP_MEM:assert not op.mem.segment or q.address in {z for f in build.bitset_finally.bounded(pe,va,va+size,0x404d1c)[1]['frames']for z in[f['registration']+8,f['registration']+11,f['unlink']+5]}
                    if q.mnemonic=='call':
                        op=q.operands[0]
                        if op.type==X86_OP_IMM:assert op.imm in allowed
                        else:assert op.type==X86_OP_MEM and op.mem.base==X86_REG_ECX and not op.mem.index and op.mem.disp==0x138
        layer = next(q for q in manifest['pascal_layers'] if q.get('module') == build.MODULE)
        cfg = dict(layer)
        cpu = mapped_fixture.run(project, cfg, build.base.carrier_compile.compile_carrier, a, b)
        assert sha(a.read_bytes()) == baseline['sha256'] and sha(b.read_bytes()) == edited['sha256']
        return dict(schema=1, module='scene-resource-parameters-62-full-EXE-source-edit', functions=[],
                    baseline_sha256=baseline['sha256'], edited_sha256=edited['sha256'],
                    size=len(changed), changed_bytes=1, changed_vas=addresses,
                    before=[4], after=[0x10], mapped_CPU=cpu, game_executed=False,
                    scope='Actual Pascal Name fallback redirection to ProfileName changes one complete-EXE byte. The complete6235-byte resource reader executes in an owned graph, with explicit native/RTL service callbacks and four retained global-cell redirections. Selected target function bytes stay unchanged; no real VFS, scripts, PE entry, game or rendering')


def main():
    ap = argparse.ArgumentParser(); ap.add_argument('--freeze', action='store_true'); ap.add_argument('--cache', type=Path); a = ap.parse_args()
    result = run(a.cache); path = EXP/'edit-demo.json'
    if a.freeze: assert not path.exists(); path.write_bytes(ENC(result))
    else: assert json.loads(path.read_bytes()) == result
    print(ENC(result).decode(), flush=True)


if __name__ == '__main__': main()
