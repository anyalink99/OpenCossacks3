"""Build and poison-test four Delphi managed-string initializer tables."""
import argparse
import csv
import importlib.util
from pathlib import Path
import subprocess
import sys
import tempfile


HERE = Path(__file__).resolve().parent
EXPERIMENTS = HERE.parent
REGISTRY = EXPERIMENTS / 'delphi-registry-close-lifecycle-20261122'
INI_TYPINFO = EXPERIMENTS / 'delphi-ini-typinfo-lifecycle-20261122'
VARIANTS = EXPERIMENTS / 'delphi-variants-runtime-lifecycle-20261122'
RESIDUE = EXPERIMENTS / 'data-section-20261122/residual.tsv'
spec = importlib.util.spec_from_file_location('managed_registry_storage', REGISTRY / 'verify.py')
shared = importlib.util.module_from_spec(spec)
spec.loader.exec_module(shared)
from pascal_batch import ROOT, PROJECT, base, digest, read
from recovery_scan_inputs import BASELINE
from address_link import ansi_literal, image_bytes, relocation_types
from physical import PREFIX, addresses, assembly, owners, payload


WITNESSES = {
    'Variants.CText': dict(carrier='fast-script-98af', proof=VARIANTS,
        source='pascal-fast-script-98af/VariantView98af.pas', slots=['VariantView98af.CText'],
        final_compiled='VariantView98af.Finalization', final_native='Variants.Finalization', operand=57),
    'TypInfo.BooleanIdents and DotSep': dict(carrier=INI_TYPINFO.name, proof=INI_TYPINFO,
        source='pascal-fast-rtl-123/TypInfo.pas', slots=['TypInfo.BooleanIdents','TypInfo.DotSep'],
        final_compiled='TypInfo.Finalization', final_native='TypInfo.Finalization', operand=36),
    'IniFiles.Values': dict(carrier=INI_TYPINFO.name, proof=INI_TYPINFO,
        source='pascal-rtl-ini-typinfo-lifecycle/IniFiles.pas', slots=['IniFiles.Values'],
        final_compiled='IniFiles.Finalization', final_native='IniFiles.Finalization', operand=26),
    'Registry.Values': dict(carrier=REGISTRY.name+'-startup', proof=REGISTRY,
        source='pascal-rtl-registry-close/Registry.pas', slots=['Registry.Values'],
        final_compiled='Registry.Finalization', final_native='Registry.Finalization', operand=26),
}


def compiled_tables(project, root):
    carriers = list(dict.fromkeys(value['carrier'] for value in WITNESSES.values()))
    outputs, pins = {}, {}
    for ordinal, carrier in enumerate(carriers):
        seed, = [layer for layer in project['pascal_layers'] if layer.get('module') == carrier]
        settings = {key: value for key, value in seed.items() if key not in ('module','functions','claim','skipped')}
        compiled, text = base.shared.compile_owned(base.helper, root / str(ordinal), settings)
        outputs[carrier] = compiled, base.map_entries(text, compiled)
        pins.update({'decomp/recovered/' + row['path']: row['sha256'] for row in settings['sources']})
    return outputs, pins


def map_address(entries, name, segment):
    address, = {row['address'] for row in entries
                if row['segment'] == segment and row['symbol'].casefold() == name.casefold()}
    return address


def ordered_literals(image, at, size):
    relocs = relocation_types(image)
    out = []
    for offset in range(0, size, 4):
        assert relocs.get(at + offset) == 3
        value = ansi_literal(image, shared.word(image, at + offset))
        assert value is not None
        out.append(value[8:-1].decode('ascii'))
    return out


def table_for(case, native, outputs, project, accepted):
    name, va, size, anchor = (case[k] for k in ('symbol','va','size','literal_pool'))
    spec = WITNESSES[name]
    c, entries = outputs[spec['carrier']]
    old, = [row for row in read(spec['proof'] / 'proof.json')['functions'] if row['symbol'] == spec['final_native']]
    assert accepted[old['va']]['ranges'] == [[old['va'], old['va'] + old['size']]]
    file_of_proof = (spec['proof'] / 'proof.json').relative_to(ROOT).as_posix()
    assert file_of_proof in accepted[old['va']]['proof_sources']
    compiled_final = map_address(entries, spec['final_compiled'], 1)
    assert compiled_final == old['compiled_va']
    assert digest(image_bytes(c, compiled_final, old['size'])) == old['compiled_sha256']
    assert digest(image_bytes(native, old['va'], old['size'])) == old['native_sha256']
    ct = map_address(entries, spec['slots'][0], 2)
    field = spec['operand']
    for image, site, table in ((c, compiled_final, ct), (native, old['va'], va)):
        assert relocation_types(image).get(site + field) == 3 and shared.word(image, site + field) == table
        if len(spec['slots']) == 2:
            assert relocation_types(image).get(site + 26) == 3
            assert shared.word(image, site + 26) == table + 8
    if len(spec['slots']) == 2:
        assert map_address(entries, spec['slots'][1], 2) == ct + 8
    strings = ordered_literals(c, ct, size)
    assert strings == ordered_literals(native, va, size)
    # Start at the independently linked CODE pool and reproduce Delphi's
    # alignment from the lengths of the typed Pascal strings.
    native_pool = addresses(anchor, strings)
    for index, (target, literal) in enumerate(zip(native_pool, strings)):
        assert shared.word(native, va + index * 4) == target
        assert ansi_literal(native, target)[8:] == literal.encode('ascii') + b'\0'
        assert shared.section(native, target).Characteristics & 0x20000000
    file_offset = native.get_offset_from_rva(va - project['image_base'])
    source = PREFIX + f'{va:08x}.asm'
    data = payload(anchor, strings)
    asm = assembly(name, anchor, strings)
    assert data == image_bytes(native, va, size) and len(data) == size
    row = dict(source=source, va=va, file_offset=file_offset, size=size,
               source_sha256=digest(asm), baseline_sha256=digest(data), instructions=0,
               reassembled_instructions=0, reassembled_bytes=0, opaque_instruction_bytes=0, fallbacks=[])
    return dict(symbol=name, source='decomp/recovered/' + spec['source'], interval=row, strings=strings,
                literal_pool=anchor, compiled_table=ct, compiled_map_symbols=spec['slots'],
                compiled_finalizer=compiled_final, native_finalizer=old['va'], abi_proof=file_of_proof)


def challenge(project, opaque, tables):
    with tempfile.TemporaryDirectory(prefix='managed-string-poison-', dir=ROOT / '.local') as tmp:
        work = Path(tmp)
        (work / 'asm').mkdir()
        corrupted = bytearray(opaque)
        spans = []
        rows = []
        for table in tables:
            row = table['interval']
            start, size = row['file_offset'], row['size']
            corrupted[start:start+size] = bytes(value ^ 0xff for value in opaque[start:start+size])
            spans.append([start, start+size])
            rows.append(row)
            asm = assembly(table['symbol'], table['literal_pool'], table['strings'])
            (work / row['source']).write_bytes(asm)
        poison = bytes(corrupted)
        (work / 'opaque.bin').write_bytes(poison)

        def run(chunks, target):
            config = dict(project, chunks=chunks, pascal=None, pascal_layers=[],
                          opaque_sha256=digest(poison), original_sha256=digest(target))
            (work / 'project.json').write_bytes(base.v.ENC(config))
            args = [sys.executable, '-B', str(ROOT/'decomp/decomp.py'),'mixed','build','--project',str(work),
                    '--nasm',str(PROJECT/'tools/nasm.exe'),'--workers','1']
            output = subprocess.run(args, capture_output=True, check=False)
            if output.returncode:
                raise ValueError((output.stdout+output.stderr).decode(errors='replace'))
            got = (work / 'build/cossacks.exe').read_bytes()
            assert got == target
            return digest(got)

        blank = run([], poison)
        rebuilt = run(rows, opaque)
        assert blank != rebuilt
    return dict(poisoned_template_sha256=digest(poison), retained_without_producers_sha256=blank,
                restored_template_sha256=rebuilt, restored_byte_count=sum(b-a for a,b in spans),
                distinct_file_intervals=spans, mutation='xor ff in each owned interval')


def verify(install):
    project = read(PROJECT / 'project.json')
    native = base.engine.load_image()
    baseline = bytes(native.__data__)
    assert digest(baseline) == BASELINE == project['original_sha256']
    opaque = (PROJECT / 'opaque.bin').read_bytes()
    assert digest(opaque) == project['opaque_sha256']
    with RESIDUE.open(encoding='ascii', newline='') as handle:
        residual = list(csv.DictReader(handle, delimiter='\t'))
    cases = read(HERE / 'cases.json')
    assert {case['symbol'] for case in cases} == WITNESSES.keys()
    accepted = {r['va']:r for r in read(ROOT/'recovery/accepted.json')['functions']}
    taken = [(r['file_offset'], r['file_offset'] + r['size']) for r in project['chunks']
             if not r['source'].startswith(PREFIX)]
    old = [row for row in project['chunks'] if row['source'].startswith(PREFIX)]
    if install:
        assert not old and not (HERE/'proof.json').exists()
    with tempfile.TemporaryDirectory(prefix='lstr-data-', dir=ROOT / '.local') as temp:
        producers, pins = compiled_tables(project, Path(temp))
        tables = [table_for(case, native, producers, project, accepted) for case in cases]
    for table in tables:
        row = table['interval']
        va, size, off = row['va'], row['size'], row['file_offset']
        assert opaque[off:off+size] == baseline[off:off+size]
        assert any(int(d['start_va'],16)<=va and va+size<=int(d['end_va_exclusive'],16)
                   and d['reason']=='pointers to native AnsiString literals' for d in residual)
        assert not any(a < off+size and off < b for a,b in taken)
        assert not any(a < va+size and va < b for r in accepted.values() for a,b in r['ranges'])
        taken.append((off, off+size))
    poison = challenge(project, opaque, tables)
    assert poison['restored_byte_count'] == 112
    for p in (Path(__file__), HERE/'cases.json', HERE/'physical.py', RESIDUE,
              ROOT/'decomp/decomp.py', ROOT/'decomp/toolchain/c3/address_link.py',
              *(Path(ROOT/table['abi_proof']) for table in tables)):
        pins[p.relative_to(ROOT).as_posix()] = digest(p.read_bytes())
    receipt = dict(module=HERE.name, functions=[], physical_bytes=112, image_sha256=BASELINE,
                   tables=tables, poison=poison, inputs=pins,
                   pins=dict(index_sha256=digest(shared.FIXED_INDEX.read_bytes())))
    path = HERE/'proof.json'
    raw = base.encode(receipt)
    if install:
        rows = [table['interval'] for table in tables]
        assert all(not (PROJECT/row['source']).exists() for row in rows)
        project['chunks'].extend(rows)
        manifest = base.v.ENC(project)
        for table in tables:
            asm = assembly(table['symbol'], table['literal_pool'], table['strings'])
            (PROJECT/table['interval']['source']).write_bytes(asm)
        path.write_bytes(raw)
        (PROJECT/'project.json').write_bytes(manifest)
    else:
        assert old == [table['interval'] for table in tables] and path.read_bytes() == raw
    result = owners(lambda member:(ROOT/member).read_bytes(),project,baseline)
    assert len(result) == 4 and sum(row['size'] for row in result) == 112
    print('112 unique AnsiString DATA bytes from three fresh Delphi producers and the poisoned mixed template')


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    verify(parser.parse_args().install)
