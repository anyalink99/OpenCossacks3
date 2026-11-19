"""Bind compiler-emitted empty narrow PChar literals in VCL window methods."""
from pathlib import Path

from address_link import address_fields, relocation_types
from trial import read, require, v


HERE = Path(__file__).resolve().parent
INPUTS = (Path(__file__).resolve(),)


def bindings(compiled, native, mapped, idr, map_text, pairs, index):
    for row in read(HERE / 'forecast.json')['bodies']:
        source = (v.D / 'recovered' / row['source_path']).read_text(encoding='latin1')
        _, own, after = source.partition(row['declaration'])
        require(own and row['statement'] in after.split('\nend;', 1)[0], 'Pascal empty PChar use changed')
        ca, = mapped[1, row['symbol'].casefold()]
        evidence = []
        for image, start in ((compiled, ca), (native, row['va'])):
            code = v.image_bytes(image, start, row['size'])
            field, = [item for item in address_fields(v.decode(code, start), start, image)
                      if item.offset == row['operand']]
            end = start + row['size']
            literal = field.target
            relocs = relocation_types(image)
            require(field.kind == 'image_immediate' and field.width == 4 and
                    relocs.get(start + field.offset) == 3 and literal == ((end + 3) & ~3),
                    'PChar operand does not address the aligned pool following its method')
            section = image.get_section_by_rva(literal - image.OPTIONAL_HEADER.ImageBase)
            require(section.Name.rstrip(b'\0') == b'CODE' and not section.Characteristics & 0x80000000 and
                    v.image_bytes(image, literal, 4) == bytes(4) and
                    not any(literal + offset in relocs for offset in range(4)),
                    'Aligned slot no longer encodes a read-only empty PChar')
            evidence.append(dict(method=start, pool=literal, operand=field.offset, encoding='00'))
        va = evidence[1]['pool']
        require(va == row['literal'] and not any(
            chunk['start'] <= va < chunk['end'] for owner in index['ranges'].values() for chunk in owner['chunks']),
            'Native literal moved or overlaps executable ownership')
        yield evidence[0]['pool'], va, dict(kind='Source-owned empty PChar argument', statement=row['statement'],
                                          evidence=evidence)
