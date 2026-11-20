"""Recover two SysUtils date bodies from Delphi 7 source."""

import argparse
import importlib.util
from pathlib import Path
import tempfile
import struct

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
EXP = HERE.parent
SHARED = EXP / 'delphi-file-dialog-20261120'
BATCH = EXP / 'rtl-probe123-batch-20261120/verify.py'
ENTRY = 'RTLDateTablesProbe'
CARRIER = 'pascal-rtl-ansi-dates-20261121'
DPR = f'{CARRIER}/{ENTRY}.dpr'
SCOPE = (
    ('TryEncodeDate', 0x40ED28, 'function TryEncodeDate(Year, Month, Day: Word; out Date: TDateTime): Boolean;', ENTRY),
    ('DecodeDateFully', 0x40EE28, 'function DecodeDateFully(const DateTime: TDateTime; var Year, Month, Day, DOW: Word): Boolean;', ENTRY),
)
MATH_SOURCE = ROOT / 'decomp/reference/delphi7/Source/Rtl/Common/Math.pas'


def date_dependencies(helper, batch, compiled, native, text, mapped, idr, index, handler):
    v, require = helper.v, helper.require
    from address_link import relocation_types

    ca, = mapped[2, ENTRY.casefold()+'.monthdays']
    va = 0x8F2808
    days = (31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31)
    table = struct.pack('<24H', *days, *((31,29)+days[2:]))
    for image, location in ((compiled,ca), (native,va)):
        require(v.image_bytes(image, location, len(table)) == table
                and not any(location <= a < location+len(table) for a in relocation_types(image)),
                'Typed MonthDays table differs')
    result = {ca: (va, dict(symbol='MonthDays', compiled=ca, native=va,
                            declaration='array[Boolean] of array[1..12] of Word', bytes=table.hex()))}

    div, = mapped[1, 'math.divmod']
    native_div, = idr['sysutils.divmod']
    extent, = index['ranges'][str(native_div)]['chunks']
    top = v.code_symbols(text, compiled, 'Math', allow_methods=True)[div]['upper_bound']
    code, _ = batch.graph(helper, compiled, div, top, handler, (), False)
    raw, _ = batch.graph(helper, native, native_div, extent['end'], batch.FINALLY, (), False)
    math_source = MATH_SOURCE.read_text(encoding='latin1')
    require('procedure DivMod(Dividend: Integer; Divisor: Word;\n  var Result, Remainder: Word);' in math_source,
            'DivMod argument ABI differs')
    require(code == raw and len(code) == extent['end']-native_div
            and not v.prove_body(code, div, compiled, raw, native_div, native, {}), 'DivMod ABI body differs')
    result[div] = native_div, dict(symbol='Math.DivMod to SysUtils.DivMod', compiled=div, native=native_div,
                                  size=len(code), native_sha256=v.sha(raw), compiled_sha256=v.sha(code),
                                  dependency_source_credit=0)
    return result


def code_source(helper, path, text, compiled, declaration, at, size):
    lines = path.read_text(encoding='ascii').splitlines()
    start = lines.index(declaration)
    end = next(i for i in range(start+1, len(lines)) if lines[i].startswith(('function ', 'exports ')))
    body = '\n'.join(lines[start+1:end]).casefold()
    mapped = helper.source_check.vcl.scene.line_table(text, compiled, ENTRY)
    active = [line for address,line in mapped if at <= address < at+size and start < line <= end]
    helper.require(active and '\nbegin' in body and not any(word in body for word in ('asm', 'external')),
                   'DPR Pascal source and MAP extent no longer agree')
    return dict(path=DPR, declaration=declaration, first_line=start+1, end_line=end+1, map_lines=active)


def verify(work, install):
    spec = importlib.util.spec_from_file_location('_rtl_ansi_shared', SHARED/'verify.py')
    shared = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(shared)
    h = shared.load(shared.RTL, '_rtl_ansi_maps')
    v, require, read = h.v, h.require, h.read
    batch = v.load('_rtl_ansi_cfg', BATCH)
    native, index, manifest, pins = v.s.base.p.inputs()
    layer = h.layer_seed(manifest)
    layer.update(source_directory=CARRIER, entry_point=ENTRY+'.dpr', output_image=ENTRY+'.dll',
                 unit_directories=[h.CARRIER],
                 sources=[item for item in layer['sources'] if not item['path'].endswith('.dpr')]
                 + [dict(path=DPR, sha256=h.digest(v.D/'recovered'/DPR))])
    compiled, text = shared.compile_owned(h, work, layer)
    entries = v.s.base.b.b.b.map_entries(text, compiled)
    mapped, idr = h.symbols(entries)
    for path in h.IDR:
        for name, address in shared.IDR_LINE.findall(path.read_text()):
            idr[name.casefold()].add(int(address, 16))
    entries_native = {at for values in idr.values() for at in values}
    bounds = {at: row for unit in ('SysUtils', ENTRY)
              for at, row in v.code_symbols(text, compiled, unit, allow_methods=True).items()}
    handler, = mapped[1, 'system.@handlefinally']
    typed = date_dependencies(h, batch, compiled, native, text, mapped, idr, index, handler)
    owners = [manifest['pascal'], *manifest['pascal_layers']]
    ledger = read(ROOT/'recovery/accepted.json')['functions']
    report_path = HERE/'proof.json'
    pin_path = HERE/'inputs-sha256.json'
    report_rel = report_path.relative_to(ROOT).as_posix()
    occupied = [(row['va'], row['va']+row['size']) for item in owners if item.get('module') != HERE.name
                for row in item['functions']]
    rows, functions = [], []
    for name, va, declaration, compiled_unit in SCOPE:
        symbol, map_symbol = 'SysUtils.'+name, compiled_unit+'.'+name
        ca, = mapped[1, map_symbol.casefold()]
        chunk, = index['ranges'][str(va)]['chunks']
        end = chunk['end']
        size = end-va
        require(va in idr[symbol.casefold()] and chunk['start'] == va
                and not any(va < at < end for at in entries_native),
                'Native MAP owner or extent differs: '+symbol)
        require(not any(c['start'] < end and va < c['end'] for key,item in index['ranges'].items()
                        if key != str(va) for c in item['chunks']), 'Another native owner overlaps '+symbol)
        require(not any(lo < end and va < hi for lo,hi in occupied), 'Installed body overlaps '+symbol)
        for owner in ledger:
            if any(lo < end and va < hi for lo,hi in owner['ranges']):
                require(owner['va'] == va and owner['ranges'] == [[va,end]] and report_rel in owner['proof_sources'],
                        'Ledger overlap for '+symbol)
        code, cg = batch.graph(h, compiled, ca, bounds[ca]['upper_bound'], handler, (), False)
        raw, ng = batch.graph(h, native, va, end, batch.FINALLY, (), False)
        require(len(code) == len(raw) == size, 'Full CFG extent differs: '+symbol)
        source = code_source(h, work/DPR, text, compiled, declaration, ca, size)
        source['basis'] = 'Delphi 7 SysUtils date algorithm and typed MonthDays pointer slot'
        bindings, details = batch.candidate_targets(h, shared, entries, mapped, idr, compiled, native,
                                                     (symbol.casefold(),ca,va,code,raw), {})
        for address, (target, evidence) in typed.items():
            require(bindings.setdefault(address, target) == target, 'Typed calendar binding conflicts')
            details[address] = evidence
        patches = v.prove_body(code,ca,compiled,raw,va,native,bindings,finally_handlers=(batch.FINALLY,))
        used = {patch['compiled_target'] for patch in patches if patch['evidence'] == 'pinned_symbol_binding'}
        ins = [i.size for i in v.decode(code,ca)]
        row = dict(symbol=symbol, map_symbol=map_symbol, name=name, va=va, compiled_va=ca, size=size,
                   native_chunks=[chunk], indexed_bytes=size, outside_index_bytes=0,
                   code=code.hex(), native=raw.hex(), native_sha256=v.sha(raw), compiled_sha256=v.sha(code),
                   source=source, graph=cg, native_graph=ng, instruction_sizes=ins,
                   compiled_finally_handlers=[handler] if cg.get('frames') else [], patches=patches,
                   bindings={a:details[a] for a in sorted(used)}, profile='ordinary', status='full_pascal_exact')
        link = v.proof(row)
        require(v.replay_link(code,ca,compiled,va,link) == raw, 'Exact replay differs: '+symbol)
        rows.append(row)
        functions.append(dict(unit=compiled_unit, name=name, map_symbol=map_symbol, va=va, size=size,
                              indexed_bytes=size, instructions=len(ins), link_proof=link,
                              baseline_sha256=row['native_sha256'],
                              file_offset=native.get_offset_from_rva(va-manifest['image_base'])))
    total = sum(row['size'] for row in rows)
    report = dict(module=HERE.name, functions=rows, accepted_count=len(rows), full_native_bytes=total,
                  indexed_bytes=total, outside_index_bytes=0,
                  sources={item['path']:item['sha256'] for item in layer['sources']},
                  pins={key:value for key,value in pins.items() if key != 'manifest_sha256'},
                  source_edit_completed=False, runtime_tested=False)
    layer.update(module=HERE.name, claim='Delphi date conversion and shared month table.', functions=functions)
    tracked = (Path(__file__), SHARED/'verify.py', BATCH, MATH_SOURCE,
               *(v.D/'recovered'/item['path'] for item in layer['sources']))
    hashes = {'decomp/'+name: digest for name,digest in h.inventory().items()}
    hashes.update({path.relative_to(ROOT).as_posix():h.digest(path) for path in tracked})
    existing = [item for item in owners if item.get('module') == HERE.name]
    if install:
        require(not existing and not report_path.exists() and not pin_path.exists(), 'Already installed')
        manifest['pascal_layers'].append(layer)
        (v.D/'recovered/project.json').write_bytes(v.ENC(manifest))
        report_path.write_bytes(v.ENC(report))
        pin_path.write_bytes(v.ENC(hashes))
    else:
        require(existing == [layer] and report_path.read_bytes() == v.ENC(report), 'Fresh proof differs')
        require(read(pin_path) == hashes, 'Pinned inputs differ')
    print(f'{len(rows)} Delphi string and buffer bodies / {total} exact native bytes')


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--install', action='store_true')
    parser.add_argument('--work', type=Path)
    args = parser.parse_args()
    if args.work:
        verify(args.work.resolve(), args.install)
    else:
        with tempfile.TemporaryDirectory(prefix='d7ansi-') as folder:
            verify(Path(folder)/'p', args.install)


if __name__ == '__main__':
    main()
