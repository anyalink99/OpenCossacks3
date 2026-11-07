"""Actual Pascal edit -> complete EXE -> exhaustive owned HexDig behavior."""
import sys, json, shutil, argparse, importlib, importlib.util
from pathlib import Path
if sys.flags.optimize: raise RuntimeError('Regex62 requires enabled assertions')
EXP = Path(__file__).resolve().parent; D = EXP.parents[1]; ROOT = D.parent
sys.path.insert(0, str(EXP))
import build, mapped_fixture
spec = importlib.util.spec_from_file_location('_regex62_cache_location', D/'experiments/script-api-58/edit_demo.py')
previous = importlib.util.module_from_spec(spec); spec.loader.exec_module(previous)
sys.path.insert(0, str(D/'toolchain/c3'))
import fixed_image_cached as backend
from address_link import load_pe, image_bytes, relocation_types, decode, sha
from capstone.x86_const import X86_OP_MEM, X86_OP_IMM
ENC = lambda x: (json.dumps(x, indent=2, sort_keys=True)+'\n').encode()


def run(cache=None):
    backend.configure(previous.cache_location(cache))
    services = importlib.import_module('_c3_validation54.backend')
    engine = importlib.import_module('_c3_validation54.engine')
    with services.store().lock('workspace', 'regex62-edit'):
        workspace = engine.Workspace(services.store().root/'workspaces/regex62-edit'); workspace.prepare()
        project = workspace.root/'recovered'
        shutil.copytree(D/'recovered', project, ignore=shutil.ignore_patterns('build', '__pycache__'))
        manifest = json.loads((project/'project.json').read_bytes()); nasm = project/'tools/nasm.exe'
        a = project/'build/baseline.exe'; b = project/'build/edited.exe'
        baseline = backend.build_project(project, nasm, output=a)
        assert baseline['whole_file_byte_exact'] and baseline['sha256'] == manifest['original_sha256']
        source = project/build.UNIT/'RegExpr.pas'; text = source.read_bytes()
        start = text.index(b' function HexDig (ch : REChar) : integer;')
        end = text.index(b' function EmitRange', start); body = text[start:end]
        old = b"Result := ord (ch) - ord ('0');"; new = b"Result := ord (ch) - ord ('1');"
        assert body.count(old) == 1
        source.write_bytes(text[:start]+body.replace(old, new)+text[end:])
        edited = backend.build_project(project, nasm, output=b, allow_changes=True)
        original, changed = a.read_bytes(), b.read_bytes()
        positions = [i for i, (x, y) in enumerate(zip(original, changed)) if x != y]
        assert len(original) == len(changed) == manifest['original_size'] and len(positions) == 1
        ap, bp = load_pe(original), load_pe(changed); va, size = 0x4acc08, 72
        addresses = [ap.OPTIONAL_HEADER.ImageBase+ap.get_rva_from_offset(i) for i in positions]
        assert addresses == [0x4acc43] and original[positions[0]] == 0x30 and changed[positions[0]] == 0x31
        native, *_ = build.base.p.inputs(); raw = image_bytes(ap, va, size)
        assert raw == image_bytes(native, va, size)
        for pe in [ap, bp]:
            code = image_bytes(pe, va, size)
            assert not any(va <= a < va+size for a in relocation_types(pe))
            ins = decode(code, va)
            assert [q.op_str for q in ins if q.mnemonic == 'call'] == ['dword ptr [ecx]']
            for q in ins:
                for op in q.operands:
                    if op.type == X86_OP_MEM: assert not op.mem.segment and (op.mem.base or op.mem.index)
                    if op.type == X86_OP_IMM and not q.mnemonic.startswith('j'): assert op.imm < 0x400000
            build.bitset_finally.bounded(pe, va, va+size, 0)
        layer = next(q for q in manifest['pascal_layers'] if q.get('module') == build.MODULE)
        cfg = dict(layer)
        cpu = mapped_fixture.run(project, cfg, build.base.carrier_compile.compile_carrier, a, b)
        assert sha(a.read_bytes()) == baseline['sha256'] and sha(b.read_bytes()) == edited['sha256']
        return dict(schema=1, module='regex-62-full-EXE-source-edit', functions=[],
                    baseline_sha256=baseline['sha256'], edited_sha256=edited['sha256'],
                    size=len(changed), changed_bytes=1, changed_vas=addresses,
                    before=[0x30], after=[0x31], mapped_CPU=cpu, game_executed=False,
                    scope='HexDig valid-digit result decreases by one; invalid digits still dispatch error108 and return0. Actual Pascal edit, complete EXE rebuild, owned execution of all256 byte inputs and ABI checks. Only this stated behavior is demonstrated; other native engine paths and game execution are not claimed.')


def main():
    ap = argparse.ArgumentParser(); ap.add_argument('--freeze', action='store_true'); ap.add_argument('--cache', type=Path); a = ap.parse_args()
    result = run(a.cache); path = EXP/'edit-demo.json'
    if a.freeze: assert not path.exists(); path.write_bytes(ENC(result))
    else: assert json.loads(path.read_bytes()) == result
    print(ENC(result).decode(), flush=True)


if __name__ == '__main__': main()
