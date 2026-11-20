"""Tie native SysUtils constants to paired executable sources and their consumers."""
from pathlib import Path

from address_link import has_relocation
from trial import digest, read, require, v

SOURCE = v.D/'recovered/pascal-fast-rtl-123/SysUtils.pas'
UPSTREAM = SOURCE.parent/'upstream.json'
INPUTS = Path(__file__).resolve(), SOURCE, UPSTREAM


def sysutils_bindings(compiled, native, mapped, idr, rows):
    source = SOURCE.read_text(encoding='latin1')
    require(digest(SOURCE)==read(UPSTREAM)['sources'][SOURCE.name]['sha256'],
            'Different pinned Delphi SysUtils source')
    native_entries = {at for candidates in idr.values() for at in candidates}
    for row in rows:
        start, end = row['va'], row['va'] + row['size']
        require(idr[row['original_symbol']] == {start}
                and not any(start < at < end for at in native_entries),
                'Ambiguous or overlapping SysUtils native owner')
    tables = (
        ('AccessMode', 0x42314C, 0x8F286C, bytes.fromhex('0000008000000040000000c0'),
         'AccessMode: array[0..2] of LongWord'),
        ('ShareMode', 0x423158, 0x8F2878, bytes.fromhex('0000000000000000010000000200000003000000'),
         'ShareMode: array[0..4] of LongWord'),
        ('Format', 0x423190, 0x8F28B0, b'%.*d', "Format: array[0..3] of Char = '%.*d';"),
        ('EmptyDateTimeFormat', 0x40AA18, 0x40FC68, b'C\0', "else AppendFormat('C');"),
    )
    for name, ca, va, raw, declaration in tables:
        require(declaration in source, 'Missing typed SysUtils constant')
        if name!='EmptyDateTimeFormat':
            require(mapped[2, 'sysutils.'+name.casefold()]=={ca}, 'Wrong SysUtils constant in Delphi MAP')
        for pe, at in ((compiled,ca),(native,va)):
            require(v.image_bytes(pe,at,len(raw))==raw and not has_relocation(pe,at,len(raw)),
                    'Different SysUtils constant value or relocation')
        yield ca,va,dict(kind='Matching SysUtils table or literal and source use', symbol=name, bytes=raw.hex())
