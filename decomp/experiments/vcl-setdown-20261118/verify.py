"""Fresh Pascal/MAP/CFG proof for ComCtrls.TToolButton.SetDown."""
import argparse
import copy
import importlib.util
import json
from pathlib import Path
import re
import shutil
import sys
import tempfile
from time import perf_counter

if not __debug__:
    raise RuntimeError('Assertions required')
EXP = Path(__file__).resolve().parent
D = EXP.parents[1]
ROOT = D.parent
sys.path.insert(0, str(EXP))
import storage_xrefs as x

spec = importlib.util.spec_from_file_location('setdown_carrier', EXP.parent/'vcl-click-20261118/verify.py')
carrier = importlib.util.module_from_spec(spec)
spec.loader.exec_module(carrier)
v = carrier.v
read = carrier.read
MODULE = EXP.name
SYMBOL = 'ComCtrls.TToolButton.SetDown'
VA = 0x45A5E8
RTL = D/'reference/delphi7/Source/Rtl/Win'
CALLEES = {'ComCtrls.TToolButton.GetIndex': 121, 'Controls.TControl.Perform': 107,
           'ComCtrls.TToolBar.UpdateButtonStates': 124}


def callee_report(version):
    return EXP.parent / f'official-vcl-{version}' / 'proof.json'


def inputs():
    paths = [Path(__file__), Path(x.__file__), RTL/'CommCtrl.pas', RTL/'Messages.pas', RTL/'Windows.pas',
             carrier.VCL/'native-idr-evidence.map', *(callee_report(n) for n in CALLEES.values())]
    return {**carrier.inputs(), **{p.relative_to(D).as_posix(): v.sha(p.read_bytes()) for p in paths}}


def mapped(entries, name, segment):
    [at] = {r['address'] for r in entries if r['segment'] == segment and r['symbol'] == name}
    return at


def unique_location(pe, sections, raw):
    matches = []
    for section in sections:
        data = section.get_data()[:section.Misc_VirtualSize]
        offset = data.find(raw)
        while offset >= 0:
            matches.append(pe.OPTIONAL_HEADER.ImageBase + section.VirtualAddress + offset)
            offset = data.find(raw, offset + 1)
    [address] = matches
    return address


def data_location(pe, raw):
    return unique_location(pe, [s for s in pe.sections if s.Name.rstrip(b'\0') == b'DATA'
                                and not s.Characteristics & 0x20000000], raw)


def check_access(pe, code, at, table):
    insns = v.decode(code, at)
    [i] = [i for i, ins in enumerate(insns) if ins.disp_size == 4
           and ins.address + ins.disp_offset in v.relocation_types(pe)
           and ins.disp & 0xffffffff == table]
    ins = insns[i]
    field = ins.address + ins.disp_offset
    assert v.relocation_types(pe)[field] == 3
    access = x.describe_field(ins, field, table)
    assert access == dict(effect='read', access_bytes=4, base=None, index='eax', segment=None, scale=4)
    # SETE defines AL as 0 or 1; the 32-bit AND clears every upper bit.
    assert [(k.mnemonic, k.op_str) for k in insns[i-3:i]] == [
        ('cmp', 'byte ptr [esi + 0x17d], 1'), ('sete', 'al'), ('and', 'eax, 0x7f')]
    assert ins.mnemonic == 'mov' and ins.reg_name(ins.operands[0].reg) == 'edx'
    assert all(not (insns[i-3].address < k.operands[0].imm <= ins.address)
               for k in insns if k.group(x.capstone.CS_GRP_JUMP))
    return dict(field_va=field, instruction_va=ins.address, index_values=[0, 1], **access)


def resolve_calls(native, built, index, entries):
    bindings = {}
    evidence = {}
    for symbol, version in CALLEES.items():
        path = callee_report(version)
        [row] = [r for r in read(path)['functions'] if r['symbol'] == symbol]
        assert row['status'] == 'full_pascal_exact'
        assert v.sha(v.image_bytes(native, row['va'], row['size'])) == row['native_sha256']
        at = mapped(entries, symbol, 1)
        bindings[at] = row['va']
        evidence[symbol] = dict(compiled_va=at, native_va=row['va'], proof=path.relative_to(D).as_posix())
    symbol = 'Windows.MakeLong'
    at = mapped(entries, symbol, 1)
    assert re.search(r'function MakeLong\(A, B: Word\): Longint;\s*begin\s*Result := A or B shl 16;\s*end;',
                     (RTL/'Windows.pas').read_text(encoding='latin1'), re.I)
    raw = v.image_bytes(built, at, 12)
    assert [(i.mnemonic, i.op_str) for i in v.decode(raw, at)] == [
        ('movzx','eax, ax'), ('movzx','edx, dx'), ('shl','edx, 0x10'), ('or','eax, edx'), ('ret','')]
    def location(pe):
        return unique_location(pe, [s for s in pe.sections if s.Characteristics & 0x20000000], raw)
    assert location(built) == at
    va = location(native)
    assert index['ranges'][str(va)]['chunks'] == [dict(start=va, end=va+len(raw))]
    assert v.prove_body(raw, at, built, v.image_bytes(native, va, len(raw)), va, native, {}) == []
    bindings[at] = va
    evidence[symbol] = dict(compiled_va=at, native_va=va, unique_complete_body=raw.hex())
    return bindings, evidence


def run():
    native, index, manifest, pins = v.s.base.p.inputs()
    assert pins['binary_sha256'] == x.IMAGE and pins['index_sha256'] == x.INDEX
    seed, = [layer for layer in manifest['pascal_layers'] if layer.get('module') == 'official-vcl-142']
    local = Path(tempfile.mkdtemp(prefix='setdown-', dir=ROOT/'.local'))
    folder = local/v.UNIT
    shutil.copytree(D/'recovered'/v.UNIT, folder, ignore=shutil.ignore_patterns('build','*.dcu','*.drc'))
    started = perf_counter()
    built = v.base.carrier_compile.compile_carrier(local, v.settings(manifest))
    print(f'Fresh Delphi compilation {perf_counter()-started:.3f}s', flush=True)
    assert (folder/'ComCtrls.dcu').stat().st_size > 1024
    sources = {r['path']: r['sha256'] for r in seed['sources']}
    assert all(v.sha((local/p).read_bytes()) == digest for p, digest in sources.items())
    text = (folder/'build'/(v.ENTRY+'.map')).read_text()
    entries = v.s.base.b.b.b.map_entries(text, built)
    at = mapped(entries, SYMBOL, 1)
    idr = (carrier.VCL/'native-idr-evidence.map').read_text()
    assert {int(addr, 16) for addr in re.findall(re.escape(SYMBOL)+r'_([0-9A-F]{8})\b', idr)} == {VA}
    chunks = index['ranges'][str(VA)]['chunks']
    [chunk] = chunks
    assert chunk == dict(start=VA, end=VA+94)
    assert not any(c['start'] < chunk['end'] and VA < c['end']
                   for key, owner in index['ranges'].items() if int(key) != VA for c in owner['chunks'])
    upper = v.code_symbols(text, built, 'ComCtrls', allow_methods=True)[at]['upper_bound']
    code, graph = v.s.managed.bounded(built, at, upper, 0)
    raw, native_graph = v.s.managed.bounded(native, VA, chunk['end'], 0)
    assert len(raw) == len(code) == 94
    [source] = v.source_entries()[SYMBOL.lower()]
    assert 'DownMessage: array[Boolean] of Integer = (TB_PRESSBUTTON, TB_CHECKBUTTON);' in source
    assert 'FToolBar.Perform(DownMessage[Style = tbsCheck], Index, MakeLong(Ord(Value), 0));' in source
    messages = (RTL/'Messages.pas').read_text(encoding='latin1')
    controls = (RTL/'CommCtrl.pas').read_text(encoding='latin1')
    [wm] = re.findall(r'^\s*WM_USER\s*=\s*\$([0-9A-Fa-f]+);', messages, re.M)
    values = []
    for name in ('TB_PRESSBUTTON', 'TB_CHECKBUTTON'):
        [offset] = re.findall(r'^\s*'+name+r'\s*=\s*WM_USER\s*\+\s*(\d+);', controls, re.M)
        values.append(int(wm, 16)+int(offset))
    table_bytes = b''.join(value.to_bytes(4,'little') for value in values)
    ca, na = data_location(built, table_bytes), data_location(native, table_bytes)
    assert mapped(entries, 'ComCtrls.DownMessage', 2) == ca
    for pe, addr in [(native, na), (built, ca)]:
        assert not any(addr-3 <= p < addr+8 for p in v.relocation_types(pe))
    native_access = check_access(native, raw, VA, na)
    compiled_access = check_access(built, code, at, ca)
    query = x.query(native, index, na, 2, 4)
    assert any(r['field_va'] == native_access['field_va'] and any(
        o.get('instruction_va') == native_access['instruction_va'] and o['indexed_entry_va'] == VA
        for o in r['owners']) for r in query['highlow_fields'])
    bindings, evidence = resolve_calls(native, built, index, entries)
    instructions = v.decode(code, at)
    calls = [i.operands[0].imm for i in instructions if i.mnemonic == 'call']
    assert len(calls) == 4 and set(calls) == set(bindings)
    patches = v.prove_body(code, at, built, raw, VA, native, bindings,
                           spans=[dict(rebuilt=ca, native=na, size=8)])
    row = dict(symbol=SYMBOL, map_symbol=SYMBOL, name='TToolButton.SetDown', va=VA, compiled_va=at,
               size=len(raw), indexed_bytes=len(raw), outside_index_bytes=0, native_chunks=chunks,
               code=code.hex(), native=raw.hex(), graph=graph, native_graph=native_graph,
               compiled_sha256=v.sha(code), native_sha256=v.sha(raw), patches=patches,
               compiled_finally_handlers=[], instruction_sizes=[i.size for i in instructions],
               profile='ordinary', status='full_pascal_exact')
    assert v.replay_link(code, at, built, VA, v.proof(row)) == raw
    report = dict(module=MODULE, functions=[row], pins={k:a for k,a in pins.items() if k!='manifest_sha256'},
                  sources=sources, call_boundaries=evidence, native_storage_query=query,
                  down_message=dict(compiled=x.storage(built, ca, 2, 4), compiled_access=compiled_access,
                                    native_access=native_access, retained=True, source_credit=0),
                  accepted_count=1, full_native_bytes=len(raw), indexed_bytes=len(raw), outside_index_bytes=0,
                  source_edit_completed=False, runtime_tested=False)
    return report, native, manifest, seed


def integrate(report, native, manifest, seed, install):
    [row] = report['functions']
    size = row['size']
    layer = copy.deepcopy(seed)
    layer.update(module=MODULE, claim='VCL toolbar Down setter with retained two-element message table.',
                 functions=[dict(unit='ComCtrls', name=row['name'], map_symbol=SYMBOL, va=VA, size=size,
                                 indexed_bytes=size, instructions=len(row['instruction_sizes']),
                                 link_proof=v.proof(row), baseline_sha256=row['native_sha256'],
                                 file_offset=native.get_offset_from_rva(VA-manifest['image_base']))])
    current = []
    for other in [manifest['pascal'], *manifest['pascal_layers']]:
        if other.get('module') == MODULE:
            current.append(other)
        else:
            assert all(r['va']+r['size'] <= VA or r['va'] >= VA+size for r in other.get('functions', []))
    for owner in read(ROOT/'recovery/accepted.json')['functions']:
        if any(a < VA+size and b > VA for a,b in owner['ranges']):
            assert not install and owner['va'] == VA and owner['ranges'] == [[VA,VA+size]]
            assert (EXP.relative_to(ROOT)/'proof.json').as_posix() in owner['proof_sources']
    if install:
        assert not current
        manifest['pascal_layers'].append(layer)
        (D/'recovered/project.json').write_bytes(v.ENC(manifest))
    else:
        assert current == [layer]


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--install-new', action='store_true')
    install = parser.parse_args().install_new
    before = inputs()
    proof_file, input_file = EXP/'proof.json', EXP/'inputs-sha256.json'
    if install:
        assert not proof_file.exists() and not input_file.exists()
    else:
        assert before == read(input_file)
    report, native, manifest, seed = run()
    assert inputs() == before
    data = v.ENC(report)
    if not install:
        assert data == proof_file.read_bytes()
    integrate(report, native, manifest, seed, install)
    if install:
        input_file.write_bytes(v.ENC(before))
        proof_file.write_bytes(data)
    print(f'{SYMBOL} 0x{VA:08X}, verified {report["indexed_bytes"]} bytes')


if __name__ == '__main__':
    main()
