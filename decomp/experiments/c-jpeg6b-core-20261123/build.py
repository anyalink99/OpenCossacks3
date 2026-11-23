"""Build the recovered_c layer for the IJG JPEG 6b core and prove it against the native EXE.

The 43 C units of Delphi 7's jpeg.pas are compiled from source with Borland C++ 5.6
(`-3 -a4 -pr -O2 -k- -d`) by the same producer the mixed build uses
(decomp/toolchain/c3/combined_source_install.py: compile_c_layer). Their OMF fixups are
replayed at the native bases of jpeg.pas (code 0x4D440C, data 0x8F4EB0); externals
outside the C core are the eight Pascal bridge routines of jpeg.pas (declared native
boundaries, no credit). The proof requires:

* every byte of both sections equal to the native EXE;
* the set of absolute address fields equal to the native .reloc entries in both sections;
* every C public named in the IDR map at the same address;
* rows only over code bytes that no installed layer or accepted ledger entry owns (the C
  data section is checked but not installed; source data adapters already own it).
"""
import json, re, sys
from pathlib import Path
if sys.flags.optimize:
    raise RuntimeError('Enabled assertions required')
EXP = Path(__file__).resolve().parent
D = EXP.parents[1]
ROOT = D.parent
sys.path.insert(0, str(D / 'toolchain/c3'))
from combined_source_install import C_ORIGIN, C_PROFILE, compile_c_layer
import capstone
from address_link import image_bytes, load_pe, relocation_types, sha
CS = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
CS.skipdata = True

UNIT = 'c-jpeg6b-core'
MODULE = 'c-jpeg6b-core-20261123'
TEXT, DATA = 0x4D440C, 0x8F4EB0
SIZES = {'_TEXT': 72916, '_DATA': 2172}
FLAGS = ['-3', '-a4', '-pr', '-O2', '-k-', '-d']
ENC = lambda v: (json.dumps(v, indent=2, sort_keys=True) + '\n').encode()
INPUTS = json.loads((D / 'experiments/jpeg-6b/source-inputs.json').read_bytes())


def idr_names():
    names = {}
    text = (ROOT / 'derived/cossacks_idr.map').read_text(encoding='latin1')
    for offset, label, address in re.findall(r'^\s*0001:([0-9a-f]+)\s+(\S+)_([0-9a-f]{8})\s*$', text, re.I | re.M):
        va = int(address, 16)
        if int(offset, 16) + 0x401000 == va:
            names.setdefault(label, va)
    return names


def settings():
    order = re.findall(r'(?i)\{\$L (\w+)\.obj\}', (D / 'recovered/pascal-fast-script-98aa/jpeg.pas').read_text(encoding='latin1'))
    order = list(dict.fromkeys(order))
    assert len(order) == 43
    names = idr_names()
    bridges = {n: names['jpeg.' + n] for n in ('_malloc', '_free', '_memset', '_memcpy', '_fread', '_fwrite', '_fflush', '__ftol')}
    return dict(
        module=MODULE, origin=C_ORIGIN, compiler_profile=C_PROFILE, source_directory=UNIT,
        compiler=dict(path='Bin/bcc32.exe', sha256=INPUTS['bcc32_sha256']), include_directory='Include',
        headers=[dict(path=k, sha256=v) for k, v in sorted(INPUTS['headers'].items())],
        flags=FLAGS, objects=order, bases={'_TEXT': TEXT, '_DATA': DATA}, sizes=SIZES, bridges=bridges,
        sources=[dict(path=f'{UNIT}/{k}', sha256=v) for k, v in sorted(INPUTS['jpeg_sources'].items())])


def owned():
    """Intervals already owned by installed layers or accepted ledger entries."""
    spans = []
    m = json.loads((D / 'recovered/project.json').read_bytes())
    for layer in [m['pascal']] + m['pascal_layers']:
        if layer.get('module') != MODULE:
            spans += [(q['va'], q['va'] + q['size']) for q in layer.get('functions', [])]
    for q in json.loads((ROOT / 'recovery/accepted.json').read_bytes())['functions']:
        if not any(s.startswith('decomp/experiments/' + MODULE) for s in q['proof_sources']):
            spans += [tuple(r) for r in q['ranges']]
    return spans


def run():
    native = load_pe((D / 'game/cossacks.exe').read_bytes())
    layer = settings()
    details = {}
    image = compile_c_layer(D / 'recovered', layer, details=details)
    for name, base in layer['bases'].items():
        assert image[name] == image_bytes(native, base, SIZES[name]), name
    relocs = relocation_types(native)
    within = {a for a in relocs if any(b <= a < b + SIZES[k] for k, b in layer['bases'].items())}
    assert within == set(details['absolute']), sorted(within ^ set(details['absolute']))[:8]
    names = idr_names()
    matched = []
    for name, va in details['publics'].items():
        if 'jpeg.' + name in names:
            assert names['jpeg.' + name] == va, name
            matched.append(name)
    taken = owned()
    index = json.loads((D / 'reference/native_ranges.json').read_bytes())
    indexed = sorted((c['start'], c['end']) for r in index['ranges'].values() for c in r['chunks'])
    entry_starts = sorted(int(k) for k in index['ranges'])
    rows = []
    # _DATA is compiled and compared above but not installed: data storage adapters already own it.
    spans = sorted((s for s in details['spans'] if s['section'] == '_TEXT'), key=lambda s: s['va'])
    for i, span in enumerate(spans):
        base = layer['bases'][span['section']]
        later = [s['va'] for s in spans[i + 1:] if s['section'] == span['section']]
        end = later[0] if later else base + SIZES[span['section']]
        cuts = sorted((max(a, span['va']), min(b, end)) for a, b in taken if a < end and span['va'] < b)
        cursor, part = span['va'], 0
        for lo, hi in cuts + [(end, end)]:
            if lo > cursor:
                # One row per native index entry: the ledger credits a row's indexed bytes from the
                # entry at the row's own address, so rows start at every entry inside the span.
                points = [cursor] + [s for s in entry_starts if cursor < s < lo] + [lo]
                for a, b in zip(points, points[1:]):
                    code = image[span['section']][a - base:b - base]
                    own = index['ranges'].get(str(a), {}).get('chunks', [])
                    cover = sum(max(0, min(c['end'], b) - max(c['start'], a)) for c in own)
                    assert cover == sum(max(0, min(hi_, b) - max(lo_, a)) for lo_, hi_ in indexed), hex(a)
                    instructions = sum(1 for i in CS.disasm(code, a) if i.mnemonic != '.byte') if span['section'] == '_TEXT' else 0
                    symbol = f"{UNIT}.{span['unit']}{span['section'].lower()}#{part}"
                    rows.append(dict(name=f"{span['unit']}{span['section'].lower()}", map_symbol=symbol, unit=span['unit'],
                                     section=span['section'], va=a, size=b - a, indexed_bytes=cover,
                                     file_offset=native.get_offset_from_rva(a - native.OPTIONAL_HEADER.ImageBase),
                                     baseline_sha256=sha(code), instructions=instructions,
                                     link_proof=dict(schema=1, cfg_profile=C_PROFILE, native_va=a,
                                                     compiled_va=a - base, size=b - a, native_sha256=sha(code))))
                    part += 1
            cursor = max(cursor, hi)
    report = dict(schema=1, module=MODULE, functions=rows, layer={k: v for k, v in layer.items() if k != 'functions'},
                  sections={k: dict(va=layer['bases'][k], size=SIZES[k], sha256=sha(image[k])) for k in SIZES},
                  absolute_fields=len(details['absolute']), relative_calls=len(details['relative']),
                  idr_public_matches=sorted(matched), excluded_owned=sorted(sorted({(a, b) for a, b in taken if any(
                      a < layer['bases'][k] + SIZES[k] and layer['bases'][k] < b for k in SIZES)})),
                  bridges=layer['bridges'])
    return report, layer, native


if __name__ == '__main__':
    report, _, _ = run()
    rows = report['functions']
    print(json.dumps(dict(rows=len(rows), bytes=sum(r['size'] for r in rows), indexed=sum(r['indexed_bytes'] for r in rows),
                          absolute=report['absolute_fields'], relative=report['relative_calls'],
                          idr_matches=len(report['idr_public_matches']), excluded=report['excluded_owned'])))
