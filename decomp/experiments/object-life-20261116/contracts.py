"""Native ABI, data, source ownership and borrowed-class layout evidence."""
import importlib.util
import json
import re
from pathlib import Path
from address_link import image_bytes, sha, relocation_types

EXP = Path(__file__).resolve().parent
D = EXP.parents[1]
UNIT = 'pascal-object-life-20261116'
spec = importlib.util.spec_from_file_location('_life_metadata18', D/'experiments/save-replay-18/metadata_contract.py')
meta = importlib.util.module_from_spec(spec)
spec.loader.exec_module(meta)

def owners():
    result = {}
    for name, address in re.findall(r'^ 0001:[0-9A-Fa-f]{8} +(.*?)_([0-9A-Fa-f]{8})$', (EXP/'native-identities.map').read_text(), re.M):
        result.setdefault(int(address, 16), []).append(name)
    return result

def boundaries(c, n, names, bindings):
    records = []
    for q in json.loads((EXP/'abi.json').read_bytes()):
        symbol, va = q['symbol'], q['va']
        if symbol not in names:
            continue
        assert bindings[names[symbol]] == va
        assert sha(image_bytes(n, va, 16)) == q['prefix_sha256']
        for ch in q['indexed_chunks']:
            assert sha(image_bytes(n, ch['start'], ch['end']-ch['start'])) == ch['sha256']
        assert q['native_owners'] or symbol in ('LifeFrames.WhiteVector', 'LifeFrames.ZeroVector')
        if symbol.startswith('LifeFrames.') and symbol not in ('LifeFrames.WhiteVector', 'LifeFrames.ZeroVector'):
            source = (D/'recovered'/UNIT/'LifeFrames.pas').read_text()
            assert q['declaration'] in source
        records.append(dict(q, compiled_va=names[symbol], native_va=va))
    assert image_bytes(n, 0x6d2b5c, 7) == bytes.fromhex('8b40188b400cc3')
    assert image_bytes(n, 0x4a6e54, 14) == bytes.fromhex('3bd07e038bc2c33bc87d028bc1c3')
    for symbol, va, width, value in [('WhiteVector',0x8fce14,16,bytes.fromhex('0000803f')*4), ('ZeroVector',0x8fc308,12,bytes(12))]:
        pointer = int.from_bytes(image_bytes(n,va,4),'little')
        assert image_bytes(n,pointer,width) == value and relocation_types(n)[va] == 3
        section = c.get_section_by_rva(names['LifeFrames.'+symbol]-c.OPTIONAL_HEADER.ImageBase)
        assert section.SizeOfRawData == 0 and section.Characteristics & 0x80000000
    # Actual imports, rather than a guessed target inferred from candidate CALLs.
    for symbol, va, import_name in [('glGetFloatv',0x4afbbc,b'glGetFloatv'),('glColor4fv',0x4afca4,b'glColor4fv')]:
        for pe, at in [(n,va),(c,names['LifeFrames.'+symbol])]:
            data = image_bytes(pe,at,6)
            assert data[:2] == b'\xff\x25'
            slot = int.from_bytes(data[2:],'little')
            hits = [(entry.dll.lower(), item.name) for entry in pe.DIRECTORY_ENTRY_IMPORT for item in entry.imports if item.address == slot]
            assert hits == [(b'opengl32.dll',import_name)]
    return records

def layouts(c,n):
    result = []
    for source, native, size in [('TLifeFrameView','TXLifeColor',128),('TLifeEffectView','TXLifeColorEffect',324),('TRenderEffectView','TXAlphaFadeAnimationEffect',176)]:
        cv, = meta.vmts(c,source)
        nv, = meta.vmts(n,native)
        assert meta.pointer(c,cv-40) == meta.pointer(n,nv-40) == size
        result.append(dict(source_type=source,native_type=native,compiled_vmt=cv,native_vmt=nv,size=size,allocation_allowed=False,metadata_installed=False))
    return result

def source_ownership(rows,c,text):
    source = (D/'recovered'/UNIT/'LifeFrames.pas').read_text()
    clean = re.sub(r'\{.*?\}|\(\*.*?\*\)|//[^\n]*',lambda m:'\n'*m[0].count('\n'),source,flags=re.S)
    impl = clean.lower().index('implementation')
    heads = list(re.finditer(r'(?m)^(?:procedure|function) +([\w.]+)',clean[impl:]))
    pieces = {}
    for i,h in enumerate(heads):
        lo = impl+h.start()
        hi = impl+heads[i+1].start() if i+1<len(heads) else len(clean)
        part = clean[lo:hi]
        if re.search(r'\bbegin\b',part,re.I) and not re.search(r'\b(?:asm|assembler|external)\b',part,re.I):
            pieces['LifeFrames.'+h[1]] = (clean.count('\n',0,lo)+1,clean.count('\n',0,hi)+1)
    section = re.search(r'(?is)Line numbers for LifeFrames\([^\n]+\).*?(?=\nLine numbers for |\Z)',text)
    assert section
    code_base = c.OPTIONAL_HEADER.ImageBase+next(s.VirtualAddress for s in c.sections if s.Characteristics&0x20)
    lines = [(code_base+int(off,16),int(line)) for line,off in re.findall(r'(\d+)\s+0001:([0-9a-fA-F]{8})',section[0])]
    idr = owners()
    for row in rows:
        lo,hi = pieces[row['symbol']]
        assert any(row['compiled_va']<=at<row['compiled_va']+row['size'] and lo<=line<=hi for at,line in lines)
        assert idr[row['va']] and all(name.startswith('XObjectEffect.') for name in idr[row['va']])
        row['source_lines'] = [lo,hi]
        row['native_IDR_owners'] = sorted(idr[row['va']])
