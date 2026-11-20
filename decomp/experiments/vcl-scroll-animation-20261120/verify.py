"""Exact stock VCL proofs for Boolean-to-Win32 BOOL and scrollbar property calls."""
import argparse
from copy import deepcopy
import importlib.util
from pathlib import Path
import re
import struct
import tempfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
SHARED = HERE.parent / 'delphi-file-dialog-20261120/verify.py'
SCOPE = (('Forms.SetAnimation', 0x47B14C, 38, '3c01'),
         ('Forms.UpdateScrollProperties', 0x4742BC, 264, '80fb01'))
TABLE_DECLS = (
    ('Props: array[TScrollBarKind, TPropKind] of Integer', (
        'WSB_PROP_HSTYLE', 'WSB_PROP_CXHSCROLL', 'WSB_PROP_CXHTHUMB', 'WSB_PROP_CYHSCROLL', 'WSB_PROP_HBKGCOLOR',
        'WSB_PROP_VSTYLE', 'WSB_PROP_CYVSCROLL', 'WSB_PROP_CYVTHUMB', 'WSB_PROP_CXVSCROLL', 'WSB_PROP_VBKGCOLOR')),
    ('Styles: array[TScrollBarStyle] of Integer', ('FSB_REGULAR_MODE', 'FSB_ENCARTA_MODE', 'FSB_FLAT_MODE')),
)
REFERENCE = ROOT / 'decomp/reference/delphi7/Source/Rtl/Win/CommCtrl.pas'


def body(v, require, pe, start, upper, compare):
    from address_link import address_fields, closed_cfg
    from capstone import Cs, CS_ARCH_X86, CS_MODE_32
    from capstone.x86 import X86_OP_IMM, X86_OP_MEM
    require(start < upper <= start + 512, 'Invalid named body bound')
    decoder = Cs(CS_ARCH_X86, CS_MODE_32)
    decoder.detail = True
    found = []
    raw = v.image_bytes(pe, start, upper - start)
    for ins in decoder.disasm(raw, start):
        found.append(ins)
        if ins.mnemonic == 'ret':
            break
    require(found and bytes(found[-1].bytes) == b'\xc3', 'No plain RET within owner bound')
    end = found[-1].address + found[-1].size
    supported = {'add', 'call', 'cmc', 'cmp', 'jle', 'lea', 'mov', 'movzx', 'pop', 'push', 'ret', 'sbb'}
    for ins in found:
        require(ins.mnemonic in supported and not any(op.type == X86_OP_MEM and op.mem.segment for op in ins.operands),
                'Unexpected opcode or segment prefix')
        if ins.mnemonic in ('call', 'jle'):
            require(len(ins.operands) == 1 and ins.operands[0].type == X86_OP_IMM, 'Unexpected indirect control flow')
            if ins.mnemonic == 'jle':
                require(start <= ins.operands[0].imm < end, 'Conditional branch is outside this body')
    flag, = [i for i, ins in enumerate(found) if ins.mnemonic == 'cmc']
    require(flag and flag + 1 < len(found) and
            [bytes(ins.bytes).hex() for ins in found[flag-1:flag+2]] == [compare, 'f5', '1bc0'],
            'Delphi Boolean to BOOL conversion differs')
    code = raw[:end-start]
    fields = address_fields(found, start, pe)
    closed_cfg(found, start, fields)
    graph = dict(upper=upper, end=end, instructions=[[i.address-start, i.size] for i in found],
                 references=[vars(q) for q in fields], bool_conversion_offset=found[flag].address-start)
    return code, graph


def table_bindings(helper, source, compiled, native, mapped):
    from address_link import relocation_types
    require = helper.require
    pascal = source.read_text(encoding='latin1')
    reference = REFERENCE.read_text(encoding='latin1')
    values = []
    for declaration, expected in TABLE_DECLS:
        match, = re.findall(re.escape(declaration) + r'\s*=\s*(.*?);', pascal, flags=re.S)
        constants = tuple(re.findall(r'\b[A-Z][A-Z0-9_]+\b', re.sub(r'\{.*?\}', '', match, flags=re.S)))
        require(constants == expected, 'Scrollbar array declarations changed')
        for label in constants:
            number, = re.findall(r'\b' + label + r'\s*=\s*(\$[0-9A-F]+|\d+)\s*;', reference)
            values.append(int(number[1:], 16) if number.startswith('$') else int(number))
    payload = struct.pack('<13i', *values)
    cells = []
    for pe in (compiled, native):
        sec, = (s for s in pe.sections if s.Name.rstrip(b'\0') == b'DATA')
        data = sec.get_data()
        require(data.count(payload) == 1, 'Named Props and Styles records are ambiguous')
        at = pe.OPTIONAL_HEADER.ImageBase + sec.VirtualAddress + data.index(payload)
        require(not any(at <= r < at + len(payload) for r in relocation_types(pe)), 'Scrollbar tables contain relocation')
        cells.append(at)
    ca, va = cells
    require(mapped[2, 'forms.props'] == {ca} and mapped[2, 'forms.styles'] == {ca+40}, 'Wrong compiled tables')
    for offset in (0, 4, 8, 12, 16, 40):
        yield ca+offset, va+offset, dict(kind='Unique typed scrollbar property/style record', offset=offset,
                                        values=values, data_section='DATA')


def verify(home, install):
    spec = importlib.util.spec_from_file_location('_scroll_shared', SHARED)
    shared = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(shared)
    helper = shared.load(shared.VCL, '_scroll_stock')
    v, require, read = helper.v, helper.require, helper.read
    native, index, manifest, pins = v.s.base.p.inputs()
    cfg = {key: value for key, value in helper.layer_seed(manifest).items()
           if key not in ('functions', 'module', 'claim', 'skipped')}
    compiled, text = helper.carrier(home, cfg, fresh=not install)
    entries = v.s.base.b.b.b.map_entries(text, compiled)
    mapped, idr = helper.symbols(entries)
    for path in helper.IDR:
        for name, address in shared.IDR_LINE.findall(path.read_text()):
            idr[name.casefold()].add(int(address, 16))
    bounds = v.code_symbols(text, compiled, 'Forms', allow_methods=True)
    ledger = read(ROOT / 'recovery/accepted.json')['functions']
    module = HERE.name
    layers = [manifest['pascal'], *manifest['pascal_layers']]
    report_path, pin_path = (HERE / name for name in ('proof.json', 'inputs-sha256.json'))
    report_rel = report_path.relative_to(ROOT).as_posix()
    occupied = [(row['va'], row['va'] + row['size']) for layer in layers if layer.get('module') != module
                for row in layer['functions']]
    cases, graphs = {}, {}
    for name, va, size, compare in SCOPE:
        ca, = mapped[1, name.casefold()]
        end = va + size
        require(idr[name.casefold()] == {va} and
                index['ranges'][str(va)]['chunks'] == [dict(start=va,end=end)], 'Native ownership differs')
        require(not any(lo < end and va < hi for lo, hi in occupied), 'Overlapping Pascal/DCU')
        require(not any(p['start'] < end and va < p['end'] for key, row in index['ranges'].items()
                        if key != str(va) for p in row['chunks']), 'Overlapping native index owner')
        require(not any(va < a < end for addresses in idr.values() for a in addresses), 'Interior IDR entry')
        for r in ledger:
            if any(a < end and va < b for a,b in r['ranges']):
                require(r['va'] == va and r['ranges'] == [[va,end]] and report_rel in r['proof_sources'], 'Ledger conflict')
        a, cg = body(v, require, compiled, ca, bounds[ca]['upper_bound'], compare)
        b, ng = body(v, require, native, va, end, compare)
        require(len(a) == len(b) == size, 'Both complete bodies must match indexed size')
        cases[name], graphs[name] = (ca, a, va, b), (cg, ng)

    pairs, evidence = {}, {}
    source_path = 'pascal-vcl-142/Forms.pas'
    for ca, va, basis in (*shared.named_calls(helper, entries, mapped, idr, compiled, native, cases),
                           *table_bindings(helper, home/source_path, compiled, native, mapped)):
        require(pairs.setdefault(ca,va) == va, 'Conflicting operand identity')
        evidence[ca] = dict(basis, compiled=ca,native=va)
    rows, installed = [], []
    for name, (ca, code, va, raw) in cases.items():
        size = len(raw)
        patches = v.prove_body(code, ca, compiled, raw, va, native, pairs)
        source = helper.source_check.source_owner((home/source_path).parent, name, text, compiled, ca, size)
        cg, ng = graphs[name]
        method = name.split('.',1)[1]
        proof = dict(va=va, compiled_va=ca, size=size, symbol=name, map_symbol=name, name=method,
                     native_chunks=index['ranges'][str(va)]['chunks'], indexed_bytes=size, outside_index_bytes=0,
                     code=code.hex(), native=raw.hex(), instruction_sizes=[s for _,s in cg['instructions']],
                     native_sha256=v.sha(raw), compiled_sha256=v.sha(code), profile='ordinary', graph=cg, native_graph=ng,
                     patches=patches, compiled_finally_handlers=[], source=dict(source,path=source_path), status='full_pascal_exact')
        link = v.proof(proof)
        require(v.replay_link(code,ca,compiled,va,link) == raw, 'Exact replay differed')
        rows.append(proof)
        installed.append(dict(unit='Forms',name=method,map_symbol=name,size=size,va=va,indexed_bytes=size,
                              instructions=len(cg['instructions']),link_proof=link,baseline_sha256=v.sha(raw),
                              file_offset=native.get_offset_from_rva(va-manifest['image_base'])))
    used = {p['compiled_target'] for row in rows for p in row['patches'] if p['evidence']=='pinned_symbol_binding'}
    total = sum(row['size'] for row in rows)
    report = dict(module=module, functions=rows, bindings={a:evidence[a] for a in sorted(used)}, accepted_count=len(rows),
                  sources={r['path']:r['sha256'] for r in cfg['sources']},
                  pins={k:digest for k,digest in pins.items() if k!='manifest_sha256'}, full_native_bytes=total,
                  indexed_bytes=total,outside_index_bytes=0,source_edit_completed=False,runtime_tested=False)
    cfg.update(module=module,claim='VCL animation flag and flat scrollbar property selection.',functions=installed)
    hashes = {'decomp/'+name:digest for name,digest in helper.inventory().items()}
    for path in (HERE/'verify.py', SHARED, REFERENCE, shared.VCL/'inputs-sha256.json'):
        hashes[path.relative_to(ROOT).as_posix()] = helper.digest(path)
    existing = [layer for layer in layers if layer.get('module') == module]
    if install:
        require(not existing and not report_path.exists() and not pin_path.exists(), 'Already installed')
        manifest['pascal_layers'].append(cfg)
        (v.D/'recovered/project.json').write_bytes(v.ENC(manifest))
        report_path.write_bytes(v.ENC(report))
        pin_path.write_bytes(v.ENC(hashes))
    else:
        require(existing == [cfg] and report_path.read_bytes() == v.ENC(report), 'Fresh proof differs')
        require(read(pin_path) == hashes, 'Frozen input hashes differ')
    print(f'{len(rows)} VCL Forms routines / {total} exact bytes')


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument('--install',type=Path)
    mode.add_argument('--work',type=Path)
    args = parser.parse_args()
    if args.install or args.work:
        verify((args.install or args.work).resolve(),bool(args.install))
    else:
        with tempfile.TemporaryDirectory(prefix='d7scroll-') as folder:
            verify(Path(folder)/'p',False)


if __name__ == '__main__':
    main()
