"""Pair the static TColor palette Pal16 read by LoadNewStyle in both images.

Pal16 is a typed constant of TSynHighlighterAttributes.LoadFromBorlandRegistry (SynEditHighlighter.pas). LoadNewStyle
indexes it twice with the DWORD returned by TRegistry.ReadInteger ('Foreground Color', 'Background Color'). The
check binds the compiled MAP symbol to the native table only when both tables hold the sixteen Graphics.pas colours
of the declaration, carry no relocations and are read by the same two scaled-index operands.
"""
import re
from struct import pack

from address_link import relocation_types
from runtime_slots import slot

VA = 0x8A1C88


def facts(v, require, c, n, mapped, rows, sources):
    selected = [r for r in rows if r['va'] == VA]
    if not selected:
        return {}
    row, = selected
    source = sources['synedithighlighter'].read_text(encoding='latin1')
    graphics = (v.D / 'reference/delphi7/Source/Vcl/Graphics.pas').read_text(encoding='latin1')
    definition = re.search(r'Pal16:\s*array\s*\[0\.\.15\]\s*of TColor\s*=\s*\(([^)]+)\)', source)
    require(definition and source.count("fgColor := Pal16[ReadInteger('Foreground Color')]") == 1
            and source.count("bgColor := Pal16[ReadInteger('Background Color')]") == 1,
            'Different lexical Pascal palette and LoadNewStyle consumers')
    colors = {symbol.casefold(): int(value, 16) for symbol, value in
              re.findall(r'(cl\w+)\s*=\s*TColor\(\$([0-9a-f]+)\);', graphics, re.I)}
    labels = [part.strip().casefold() for part in definition[1].split(',')]
    require(len(labels) == 16, 'Different palette extent')
    values = [colors[label] for label in labels]
    encoded = pack('<16I', *values)
    table, = mapped[2, 'synedithighlighter.pal16']
    operands = sorted(a['offset'] for a in row['compiled_fields'] if a['target'] == table)
    require(len(operands) == 2, 'Different number of palette reads')
    cells = []
    for image, at, fields in ((c, row['compiled_va'], row['compiled_fields']), (n, VA, row['native_fields'])):
        targets = {f['target'] for f in fields if f['offset'] in operands}
        require(len(targets) == 1, 'Different palette operands')
        cell, = targets
        for offset in operands:
            code = v.image_bytes(image, at + offset - 3, 3)
            require(code[0] == 0x8B and code[1] & 0xC7 == 0x04 and code[2] == 0x85 and slot(image, at + offset) == cell,
                    'Different DWORD colour index scale')
        require(v.image_bytes(image, cell, len(encoded)) == encoded
                and not any(cell <= p < cell + len(encoded) for p in relocation_types(image)),
                'Different complete static Delphi colour palette')
        cells.append(cell)
    require(cells[0] == table, 'Different palette MAP symbol')
    return {tuple(cells): dict(kind='paired_source_declared_TColor_palette', index_width=4,
                               operands=operands, colors=labels, values=values)}
