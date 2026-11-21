"""Check the static TColor array used by the nested SynEdit registry reader."""
import re
from struct import pack

from address_link import relocation_types
from runtime_slots import slot


def facts(v, require, c, n, mapped, rows, sources):
    selected = [r for r in rows if r['va']==0x8A1914]
    if not selected:
        return {}
    row, = selected
    source=sources['synedithighlighter'].read_text(encoding='latin1')
    graphics=(v.D/'reference/delphi7/Source/Vcl/Graphics.pas').read_text(encoding='latin1')
    definition=re.search(r'Pal16:\s*array\s*\[0\.\.15\]\s*of TColor\s*=\s*\(([^)]+)\)',source)
    require(definition and 'Pal16[StrToInt(bgIndex16)]' in source and 'Pal16[StrToInt(fgIndex16)]' in source,
            'Different lexical Pascal palette and consumers')
    colors={symbol.casefold():int(value,16) for symbol,value in
            re.findall(r'(cl\w+)\s*=\s*TColor\(\$([0-9a-f]+)\);',graphics,re.I)}
    labels=[part.strip().casefold() for part in definition[1].split(',')]
    require(len(labels)==16, 'Different palette extent')
    values=[colors[label] for label in labels]
    encoded=pack('<16I',*values)
    cells=[]
    for image,at in ((c,row['compiled_va']),(n,row['va'])):
        table=slot(image,at+305)
        require(slot(image,at+364)==table
                and all(v.image_bytes(image,at+offset-3,3)==bytes.fromhex('8b1485') for offset in (305,364)),
                'Different DWORD color index scale')
        require(v.image_bytes(image,table,len(encoded))==encoded
                and not any(table<=p<table+len(encoded) for p in relocation_types(image)),
                'Different complete static Delphi color palette')
        cells.append(table)
    require(mapped[2,'synedithighlighter.pal16']=={cells[0]}, 'Different palette MAP symbol')
    return {tuple(cells):dict(kind='paired_source_declared_TColor_palette',index_width=4,
                              operands=[305,364],colors=labels,values=values)}
