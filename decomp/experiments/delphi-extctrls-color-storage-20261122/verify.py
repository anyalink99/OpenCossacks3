"""Build and challenge the initial ExtCtrls color table from Delphi source."""
import argparse
import importlib.util
from pathlib import Path
import re
import struct
import subprocess
import sys
import tempfile


HERE = Path(__file__).resolve().parent
PEER = HERE.parent / 'delphi-extctrls-record-finalization-20261122'
spec = importlib.util.spec_from_file_location('extctrls_record_witness', PEER / 'verify.py')
peer = importlib.util.module_from_spec(spec)
spec.loader.exec_module(peer)
from pascal_batch import ROOT, PROJECT, base, digest, read
from recovery_scan_inputs import BASELINE
from address_link import has_relocation, image_bytes
from physical import ASSEMBLY, OFFSET, SIZE, VA, assembly, owners, payload


SOURCE = 'pascal-vcl-142/ExtCtrls.pas'
SOURCE_REF = 'decomp/recovered/' + SOURCE
CARRIER = 'delphi-unit-import-tables-20261121-02'
RESIDUE = HERE.parent / 'data-section-20261122/residual.tsv'
SYMBOL = 'ExtCtrls.ColorToPretyName'


def compile_table(project, baseline):
    seed, = [layer for layer in project['pascal_layers'] if layer.get('module') == CARRIER]
    settings = {key: val for key, val in seed.items() if key not in ('module','functions','claim','skipped')}
    owner, = read(PEER / 'proof.json')['functions']
    assert owner['symbol'] == 'ExtCtrls.Finalization'
    assert owner['ownership']['native_storage']['data'] == VA
    assert owner['native_sha256'] == digest(image_bytes(baseline, owner['va'], owner['size']))
    callee_type = owner['ownership']['compiled_storage']['descriptor']['cell']
    native_type = owner['ownership']['native_storage']['descriptor']['cell']
    with tempfile.TemporaryDirectory(prefix='extctrls-data-build-', dir=ROOT / '.local') as tmp:
        work = Path(tmp) / 'carrier'
        compiled, text = base.shared.compile_owned(base.helper, work, settings)
        rows = base.map_entries(text, compiled)
        address, = {item['address'] for item in rows
                    if item['segment'] == 2 and item['symbol'].casefold() == SYMBOL.casefold()}
        end, = {item['address'] for item in rows
                if item['segment'] == 1 and item['symbol'].casefold() == 'extctrls.finalization'}
        assert end == owner['compiled_va']
        assert digest(image_bytes(compiled, end, owner['size'])) == owner['compiled_sha256']
        assert peer.shared.word(compiled, end + 26) == address
        assert peer.shared.word(compiled, end + 31) == 47
        assert peer.shared.word(compiled, end + 37) == callee_type
        assert peer.descriptor(compiled, callee_type) == owner['ownership']['compiled_storage']['descriptor']
        assert peer.descriptor(baseline, native_type) == owner['ownership']['native_storage']['descriptor']
        assert not has_relocation(compiled, address, SIZE) and not has_relocation(baseline, VA, SIZE)
        data = image_bytes(compiled, address, SIZE)
        assert data == image_bytes(baseline, VA, SIZE)
        assert [(number, None) for number, _ in struct.iter_unpack('<II', data)] == [
            tuple(row) for row in owner['ownership']['entries']]
        doc = (work / SOURCE).read_text(encoding='latin1')
        declaration, = re.findall(r'(?s)ColorToPretyName: array\[0\.\.46\] of TIdentMapEntry = \((.*?)\);', doc)
        names = re.findall(r'\(Value:\s*(cl\w+);\s*Name:\s*(clName\w+)\)', declaration)
        cells = list(struct.iter_unpack('<II', data))
        assert len(names) == len(cells) == 47 and all(pointer == 0 for _, pointer in cells)
        entries = [dict(color=color, resource=resource, value=value)
                   for (color, resource), (value, _) in zip(names, cells)]
    inputs = {'decomp/recovered/' + row['path']: row['sha256'] for row in settings['sources']}
    compiled_table = dict(map_symbol=SYMBOL, va=address, byte_width=SIZE, stride=8, length=47,
                          initialized_pointer=0, compiled_data_sha256=digest(data),
                          native_type_cell=native_type, compiled_type_cell=callee_type)
    return entries, inputs, compiled_table


def test_poison(project, opaque, row, asm):
    with tempfile.TemporaryDirectory(prefix='extctrls-poison-', dir=ROOT / '.local') as tmp:
        work = Path(tmp)
        path = work / ASSEMBLY
        path.parent.mkdir()
        path.write_bytes(asm)
        poisoned = bytearray(opaque)
        poisoned[OFFSET:OFFSET + SIZE] = bytes(byte ^ 0xff for byte in opaque[OFFSET:OFFSET + SIZE])
        poisoned = bytes(poisoned)
        (work / 'opaque.bin').write_bytes(poisoned)

        def mixed(chunks, expected):
            config = dict(project, chunks=chunks, pascal=None, pascal_layers=[],
                          opaque_sha256=digest(poisoned), original_sha256=digest(expected))
            (work / 'project.json').write_bytes(base.v.ENC(config))
            command = [sys.executable, '-B', str(ROOT/'decomp/decomp.py'), 'mixed', 'build',
                       '--project', str(work), '--nasm', str(PROJECT/'tools/nasm.exe'), '--workers', '1']
            run = subprocess.run(command, capture_output=True, check=False)
            if run.returncode:
                raise ValueError((run.stdout + run.stderr).decode(errors='replace'))
            result = (work / 'build/cossacks.exe').read_bytes()
            assert result == expected
            return digest(result)

        untouched = mixed([], poisoned)
        restored = mixed([row], opaque)
        assert untouched != restored
    return dict(inverted_template_sha256=digest(poisoned), without_producer_sha256=untouched,
                restored_template_sha256=restored, restored_byte_count=SIZE,
                file_offset=OFFSET, mutation='xor ff in the owned interval')


def verify(install):
    case, = read(HERE / 'cases.json')
    assert (case['va'], case['size'], case['symbol']) == (VA, SIZE, SYMBOL)
    project = read(PROJECT / 'project.json')
    native = base.engine.load_image()
    baseline = bytes(native.__data__)
    assert digest(baseline) == BASELINE == project['original_sha256']
    opaque = (PROJECT / 'opaque.bin').read_bytes()
    assert digest(opaque) == project['opaque_sha256']
    assert native.get_offset_from_rva(VA - project['image_base']) == OFFSET
    assert opaque[OFFSET:OFFSET + SIZE] == baseline[OFFSET:OFFSET + SIZE]
    assert any(int(a,16) <= VA and VA + SIZE <= int(b,16) and reason == 'unbound storage'
               for a,b,_,_,reason in (line.split('\t') for line in RESIDUE.read_text().splitlines()[1:]))
    manifest_rows = [row for row in project['chunks'] if row['source'] == ASSEMBLY]
    assert not any(r['file_offset'] < OFFSET + SIZE and OFFSET < r['file_offset'] + r['size']
                   for r in project['chunks'] if r not in manifest_rows)
    assert not any(r['va'] < VA + SIZE and VA < r['va'] + r['size']
                   for layer in (project['pascal'], *project['pascal_layers']) for r in layer['functions'])
    path, receipt = PROJECT / ASSEMBLY, HERE / 'proof.json'
    if install:
        assert not manifest_rows and not path.exists() and not receipt.exists()
    entries, inputs, typed = compile_table(project, native)
    output = payload(entries)
    generated = assembly(entries)
    assert len(output) == SIZE and output == baseline[OFFSET:OFFSET + SIZE]
    row = dict(source=ASSEMBLY, va=VA, file_offset=OFFSET, size=SIZE, source_sha256=digest(generated),
               baseline_sha256=digest(output), instructions=0, reassembled_instructions=0,
               reassembled_bytes=0, opaque_instruction_bytes=0, fallbacks=[])
    poison = test_poison(project, opaque, row, generated)
    for p in (Path(__file__), HERE / 'cases.json', HERE / 'physical.py', PEER / 'verify.py', PEER / 'proof.json', RESIDUE,
              ROOT / 'decomp/decomp.py', ROOT / 'decomp/toolchain/c3/address_link.py'):
        inputs[p.relative_to(ROOT).as_posix()] = digest(p.read_bytes())
    proof = dict(module=HERE.name, functions=[], physical_bytes=SIZE, image_sha256=BASELINE,
                 source=SOURCE_REF, interval=row, typed_compiler=typed, members=entries, poison=poison,
                 inputs=inputs, pins=dict(index_sha256=digest(peer.shared.FIXED_INDEX.read_bytes())))
    data = base.encode(proof)
    if install:
        project['chunks'].append(row)
        manifest = base.v.ENC(project)
        path.write_bytes(generated)
        receipt.write_bytes(data)
        (PROJECT / 'project.json').write_bytes(manifest)
    else:
        assert manifest_rows == [row] and path.read_bytes() == generated and receipt.read_bytes() == data
    result = owners(lambda member: (ROOT / member).read_bytes(), project, baseline)
    assert len(result) == 1 and result[0]['size'] == SIZE and result[0]['source'] == SOURCE_REF
    print(f'{SIZE} unique ExtCtrls DATA bytes generated by normal mixed builder on the poisoned template')


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    verify(parser.parse_args().install)
