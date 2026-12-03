"""DVCLAL licence resource from its data description (owner decision DATA7 Q3, 2026-12-03).

decomp/recovered/source-resource-dvclal/DVCLAL.json describes the RT_RCDATA resource 'DVCLAL' that DCC32 links into
every Delphi program: the compiler edition and its 16-byte key. `assembly` turns the description into the NASM text of
the resource data; `edition_of` classifies a key with the RTL's own check (SysUtils.pas: AL1 = xor of the four
LongWords, AL2 = ror-5/xor chain; edition index i when AL1 = AL1s[i] and AL2 = AL2s[i]), with AL1s/AL2s parsed from
the pinned Delphi 7 SysUtils.pas, so the description's edition and key must agree. Nothing here reads the native image.
"""
import json
import re
import struct

DESCRIPTION = 'decomp/recovered/source-resource-dvclal/DVCLAL.json'
SYSUTILS = 'decomp/reference/delphi7/Source/Rtl/Sys/SysUtils.pas'
EDITIONS = ('Standard', 'Professional', 'Enterprise')  # AL1s/AL2s index 0, 1, 2 (RPR: 1 or 2; RCS: 2)


def require(test, message):
    if not test:
        raise ValueError(message)


def constants(sysutils_text):
    """(AL1s, AL2s) of SysUtils.pas."""
    out = []
    for name in ('AL1s', 'AL2s'):
        m = re.search(r'^\s*%s: array\[0\.\.3\] of LongWord = \(([^)]*)\);' % name, sysutils_text, re.M)
        require(m, 'SysUtils.pas without ' + name)
        values = [int(v.strip().lstrip('$'), 16) for v in m.group(1).split(',')]
        require(len(values) == 4, name + ' has four values')
        out.append(values)
    return tuple(out)


def al1(key):
    a, b, c, d = struct.unpack('<4I', key)
    return a ^ b ^ c ^ d


def al2(key):
    words = struct.unpack('<4I', key)
    x = words[0]
    for w in words[1:]:
        x = (((x >> 5) | (x << 27)) & 0xFFFFFFFF) ^ w
    return x


def edition_of(key, sysutils_text):
    al1s, al2s = constants(sysutils_text)
    hits = [EDITIONS[i] for i in range(3) if al1(key) == al1s[i] and al2(key) == al2s[i]]
    require(len(hits) == 1, 'Key is not a Delphi edition key')
    return hits[0]


def load(read):
    d = json.loads(read(DESCRIPTION))
    require(d['resource'] == {'type': 10, 'name': 'DVCLAL', 'language': 0}, 'Not the RT_RCDATA DVCLAL resource')
    key = bytes.fromhex(d['key'])
    require(len(key) == 16, 'DVCLAL key is 16 bytes')
    require(d['edition'] in EDITIONS, 'Unknown edition')
    require(edition_of(key, read(SYSUTILS).decode('latin-1')) == d['edition'], 'Edition and key disagree')
    return d, key


def assembly(read):
    d, key = load(read)
    words = struct.unpack('<4I', key)
    text = ['bits 32', '; RT_RCDATA DVCLAL: Delphi %s edition key (%s)' % (d['edition'], DESCRIPTION),
            '    dd ' + ', '.join('0x%08x' % w for w in words)]
    return ('\n'.join(text) + '\n').encode('ascii'), key
