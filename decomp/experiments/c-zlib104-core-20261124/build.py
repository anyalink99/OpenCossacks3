"""Build all nine zlib 1.0.4 OMF modules and verify the complete native code and initialized data."""
import json
import re
import sys
from pathlib import Path
if sys.flags.optimize:
    raise RuntimeError('Enabled assertions required')
EXP = Path(__file__).resolve().parent
D = EXP.parents[1]
ROOT = D.parent
sys.path.insert(0, str(D / 'toolchain/c3'))
from zlib104_source_install import PROFILE, compile_layer
from address_link import image_bytes, load_pe, relocation_types, sha
import capstone

UNIT, MODULE = 'c-zlib104-core', 'c-zlib104-core-20261124'
TEXT = 0x497d28
BASES = dict(_TEXT=TEXT, _DATA=0x8f3f90, _BSS=0x9000fc)
SIZES = dict(_TEXT=35080, _DATA=1740, _BSS=6532)
ENC = lambda v: (json.dumps(v, indent=2, sort_keys=True) + '\n').encode()
OLD = D / 'experiments/zlib-104/exact-c-core-proof.json'


def run():
    old = json.loads(OLD.read_bytes())
    inputs = json.loads((EXP / 'source-inputs.json').read_bytes())
    layer = dict(module=MODULE, origin='recovered_c', compiler_profile=PROFILE, source_directory=UNIT,
                 compiler=dict(path='Bin/BCC32.EXE', sha256=old['compiler_sha256']), include_directory='Include',
                 objects='deflate inflate inftrees trees adler32 infblock infcodes infutil inffast'.split(),
                 bridges={'_memcpy':0x497750, '_memset':0x497738}, flags=old['flags'], bases=BASES, sizes=SIZES, **inputs)
    data = (D / 'game/cossacks.exe').read_bytes()
    assert sha(data) == old['binary_sha256']
    native = load_pe(data)
    details = {}
    image = compile_layer(D / 'recovered', layer, details=details)
    for k in BASES:
        assert sha(image[k]) == old['native'][k]['sha256']
        if k != '_BSS':
            assert image[k] == image_bytes(native, BASES[k], SIZES[k])
    relocs = relocation_types(native)
    native_fields = {p:t for p,t in relocs.items() if any(b <= p < b+SIZES[k] for k,b in BASES.items())}
    assert native_fields == dict.fromkeys(details['absolute'], 3)
    assert len(details['relative']) == 89 and not any(image['_BSS'])
    labels = {label.lower():int(va,16) for off,label,va in re.findall(
        r'^\s*0001:([0-9a-f]+)\s+(zlib\.\S+)_([0-9a-f]{8})\s*$', (ROOT/'derived/cossacks_idr.map').read_text(encoding='latin1'), re.I|re.M)
        if int(off,16)+0x401000 == int(va,16)}
    matched = []
    for symbol,address in details['publics'].items():
        name = 'zlib.' + symbol.lstrip('@').lower()
        if name in labels:
            assert labels[name] == address
            matched.append(name)
    assert sorted(matched) == old['native_symbols']
    index = json.loads((D / 'reference/native_ranges.json').read_bytes())['ranges']
    entries = sorted(int(k) for k in index)
    chunks = sorted((s['start'],s['end']) for entry in index.values() for s in entry['chunks'])
    spans = [s for s in details['spans'] if s['section'] == '_TEXT']
    cs = capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32)
    cs.skipdata = True
    rows = []
    for span, next_va in zip(spans, [s['va'] for s in spans[1:]]+[TEXT+SIZES['_TEXT']]):
        start = span['va']
        cuts = [start]+[a for a in entries if start<a<next_va]+[next_va]
        for i,(a,b) in enumerate(zip(cuts,cuts[1:])):
            body = image['_TEXT'][a-TEXT:b-TEXT]
            digest = sha(body)
            own = index.get(str(a),{}).get('chunks',[])
            credit = sum(max(0,min(s['end'],b)-max(s['start'],a)) for s in own)
            assert credit == sum(max(0,min(y,b)-max(x,a)) for x,y in chunks)
            unit = span['unit']
            rows.append(dict(name=unit+'_text', map_symbol=f'{UNIT}.{unit}_text#{i}',unit=unit,section='_TEXT',
                             va=a,size=b-a,indexed_bytes=credit,file_offset=native.get_offset_from_rva(a-0x400000),
                             baseline_sha256=digest,instructions=sum(i.mnemonic!='.byte' for i in cs.disasm(body,a)),
                             link_proof=dict(schema=1,cfg_profile=PROFILE,native_va=a,compiled_va=a-TEXT,size=b-a,native_sha256=digest)))
    proof=dict(schema=1,module=MODULE,functions=rows,sections=old['native'],idr_public_matches=sorted(matched),
               absolute_fields=details['absolute'],relative_calls=details['relative'])
    return proof, layer, native


if __name__ == '__main__':
    r, _, _ = run()
    print(len(r['functions']),sum(a['size'] for a in r['functions']))
