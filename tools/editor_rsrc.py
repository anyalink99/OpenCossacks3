"""editor.exe .rsrc section from editable sources, rebuilt byte-exact.

    python tools/editor_rsrc.py extract [--editor EXE] [--dest DIR]   # one-time: exe -> sources (DIR must be new)
    python tools/editor_rsrc.py build   [--src DIR] --out FILE         # sources -> .rsrc section bytes
    python tools/editor_rsrc.py verify  [--editor EXE] [--src DIR]     # build, compare, negative test

Source tree (default recovery-editor/resources):
  manifest.json            PE resource tree: leaf order, codepages, timestamp, section placement, layout rules
  forms/<NAME>.dfm         149 Delphi text forms exactly as Delphi 7 ObjectBinaryToText writes them
                           (binary properties such as Bitmap/Glyph stay as the {hex} blocks Delphi emits)
  strings.json             RT_STRING tables: id -> {language: text}; block capacities in manifest.json
  images/*.png             cursors, bitmaps and the icon as editable PNGs (Act 1 resource-section-20261122 codec:
                           colour plane + separate 1-bit mask PNG, palettes kept, DIB header fields in manifest)
  DLGTEMPLATE.json, version.json, PACKAGEINFO.json, DVCLAL.json   typed descriptions (Act 1 formats)

Forms are encoded by an ObjectTextToBinary converter compiled fresh with the pinned Delphi 7.1 DCC32 on every
build. The directory (three levels, data entries, name pool, payload offsets, 4-byte payload alignment and the
file-alignment tail) is computed from the leaf list; nothing in `build` reads editor.exe.
"""
import argparse
import hashlib
import json
import os
import shutil
import struct
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
ACT1_SECTION = ROOT / 'decomp/experiments/resource-section-20261122'
ACT1_FORMS = ROOT / 'decomp/experiments/editor-resource-sources-20261121'
ACT1_DVCLAL = ROOT / 'decomp/experiments/dvclal-resource-20261203'
sys.dont_write_bytecode = True  # do not drop __pycache__ into the archived Act 1 experiment folders
sys.path.insert(0, str(ACT1_SECTION))
sys.path.insert(1, str(ACT1_DVCLAL))
import dib  # noqa: E402  Act 1 DIB <-> PNG codec
import metadata  # noqa: E402  Act 1 dialog / VERSIONINFO / PACKAGEINFO records
import dvclal  # noqa: E402  Act 1 DVCLAL edition check

DELPHI = ROOT / 'decomp/recovered/tools/Delphi71'
SYSUTILS = ROOT / 'decomp/reference/delphi7/Source/Rtl/Sys/SysUtils.pas'
DEFAULT_SRC = ROOT / 'recovery-editor/resources'
LOCAL_TMP = ROOT / '.local/tmp'
REFERENCE = json.loads((ROOT / 'recovery-editor/reference.json').read_bytes())
TYPE_NAMES = {1: 'RT_CURSOR', 2: 'RT_BITMAP', 3: 'RT_ICON', 5: 'RT_DIALOG', 6: 'RT_STRING', 10: 'RT_RCDATA',
              12: 'RT_GROUP_CURSOR', 14: 'RT_GROUP_ICON', 16: 'RT_VERSION'}


def sha(data):
    return hashlib.sha256(data).hexdigest()


def read_json(path):
    return json.loads(Path(path).read_bytes())


def save_json(path, obj):
    Path(path).write_bytes((json.dumps(obj, indent=1, ensure_ascii=False) + '\n').encode('utf-8'))


def stream_bytes(stream):
    """Bytes of an Act 1 emitter.Stream (which also carries NASM text we do not need)."""
    out = bytearray()
    for offset, raw, _ in stream.parts:
        if offset != len(out):
            raise ValueError('Stream with external storage')
        out += raw
    if len(out) != stream.size:
        raise ValueError('Stream size mismatch')
    return bytes(out)


def load_editor(path):
    raw = Path(path).read_bytes()
    if len(raw) != REFERENCE['size'] or sha(raw) != REFERENCE['sha256']:
        raise ValueError('Not the pinned GOG editor.exe (size/SHA-256 differ from recovery-editor/reference.json)')
    return raw


def rsrc_section(pe):
    sec, = [s for s in pe.sections if s.Name.rstrip(b'\0') == b'.rsrc']
    return sec


def env():
    LOCAL_TMP.mkdir(parents=True, exist_ok=True)
    e = dict(os.environ)
    e['TEMP'] = e['TMP'] = str(LOCAL_TMP)
    return e


class Converter:
    """FormResource.dpr (Act 1) compiled fresh with the pinned DCC32: decode/encode Delphi form streams."""

    def __init__(self, work):
        self.work = Path(work)
        shutil.copyfile(ACT1_FORMS / 'FormResource.dpr', self.work / 'FormResource.dpr')
        r = subprocess.run([str(DELPHI / 'bin/DCC32.EXE'), '-Q', '-B', '-U' + str(DELPHI / 'lib'), 'FormResource.dpr'],
                           cwd=self.work, capture_output=True, env=env())
        self.exe = self.work / 'FormResource.exe'
        if r.returncode or not self.exe.exists():
            raise RuntimeError('DCC32 failed: ' + r.stdout.decode('latin-1') + r.stderr.decode('latin-1'))

    def run(self, mode, data):
        src, dst = self.work / 'in.bin', self.work / 'out.bin'
        src.write_bytes(data)
        if dst.exists():
            dst.unlink()
        subprocess.run([str(self.exe), mode, str(src), str(dst)], check=True, capture_output=True, env=env())
        return dst.read_bytes()

    def text(self, binary):
        return self.run('decode', binary)

    def binary(self, text):
        return self.run('encode', text)


# ---------------------------------------------------------------- directory layout (Borland linker rules)

def order(key):
    """Named entries first, by upper-case name; then IDs ascending (PE requirement, as TLINK32 writes it)."""
    return (0, key.upper()) if isinstance(key, str) else (1, key)


def layout(leaves, sizes):
    """Offsets of every directory structure and payload, from the leaf identities and payload sizes."""
    tree = {}
    for r in leaves:
        tree.setdefault(r['type'], {}).setdefault(r['name'], {})[r['language']] = r
    levels = [[((), tree)]]
    for _ in range(2):  # breadth first: root, type directories, name directories
        levels.append([(path + (k,), node[k]) for path, node in levels[-1] for k in sorted(node, key=order)])
    nodes = [item for level in levels for item in level]
    node_offsets = {}
    cursor = 0
    for path, node in nodes:
        node_offsets[path] = cursor
        cursor += 16 + 8 * len(node)
    sequence = [path + (k,) for path, node in levels[-1] for k in sorted(node, key=order)]
    data_entries = {k: cursor + 16 * i for i, k in enumerate(sequence)}
    cursor += 16 * len(sequence)
    names = {}
    for _, node in nodes:  # name pool: first use, in directory order
        for k in sorted(node, key=order):
            if isinstance(k, str) and k not in names:
                names[k] = cursor
                cursor += 2 + 2 * len(k)
    cursor = (cursor + 3) & ~3
    offsets = {}
    for k in sequence:  # payloads in data-entry order, each 4-aligned
        offsets[k] = cursor
        cursor = (cursor + sizes[k] + 3) & ~3
    return nodes, node_offsets, sequence, data_entries, names, offsets, cursor


def directory(manifest, leaves, payloads):
    sizes = {k: len(v) for k, v in payloads.items()}
    nodes, node_offsets, sequence, data_entries, names, offsets, end = layout(leaves, sizes)
    lookup = {(r['type'], r['name'], r['language']): r for r in leaves}
    out = bytearray()
    for path, node in nodes:
        named = sum(isinstance(k, str) for k in node)
        out += struct.pack('<IIHHHH', 0, manifest['timestamp'], 0, 0, named, len(node) - named)
        for k in sorted(node, key=order):
            dest = path + (k,)
            name = (0x80000000 | names[k]) if isinstance(k, str) else k
            ptr = (0x80000000 | node_offsets[dest]) if len(path) < 2 else data_entries[dest]
            out += struct.pack('<II', name, ptr)
    for k in sequence:
        out += struct.pack('<IIII', manifest['rva'] + offsets[k], sizes[k], lookup[k]['codepage'], 0)
    for name, offset in names.items():
        assert len(out) == offset
        out += struct.pack('<H', len(name)) + name.encode('utf-16le')
    out += bytes(-len(out) % 4)
    for k in sequence:
        assert len(out) == offsets[k]
        data = payloads[k]
        out += data + bytes(-len(data) % 4)
    assert len(out) == end
    out += bytes(-len(out) % manifest['file_alignment'])
    if len(out) != manifest['raw_size']:
        print(f'warning: section is {len(out)} bytes, the PE header places {manifest["raw_size"]} '
              '(a raw size change needs new section placement)', file=sys.stderr)
    return bytes(out), {k: (offsets[k], sizes[k]) for k in sequence}


# ---------------------------------------------------------------- per-type payload codecs

def string_block(table, block, lang):
    """16 counted UTF-16 strings; the linker sizes the block as if every defined string kept its NUL
    terminator (2 bytes each, never written) and rounds to 4: the reserved tail is zero."""
    out = bytearray()
    defined = 0
    for i in range((block - 1) * 16, block * 16):
        raw = table.get(str(i), {}).get(str(lang), '').encode('utf-16le')
        out += struct.pack('<H', len(raw) // 2) + raw
        defined += bool(raw)
    capacity = (len(out) + 2 * defined + 3) & ~3
    return bytes(out) + bytes(capacity - len(out))


def read_string_block(raw, block, lang, table):
    p = 0
    for i in range((block - 1) * 16, block * 16):
        n, = struct.unpack_from('<H', raw, p)
        text = raw[p + 2:p + 2 + 2 * n].decode('utf-16le')
        p += 2 + 2 * n
        if text:
            table.setdefault(str(i), {})[str(lang)] = text
    if any(raw[p:]):
        raise ValueError('Nonzero bytes after the 16 strings of a block')
    return p


def group_payload(r, image, image_size, src):
    t = r['type']
    spec = image['dib']
    w, h, _, _, _ = dib.raster.load(src / 'images' / spec['image'])
    out = struct.pack('<HHH', 0, 2 if t == 12 else 1, 1)
    out += struct.pack('<HH', w, 2 * h) if t == 12 else bytes((w % 256, h % 256, 0, 0))
    return out + struct.pack('<HHIH', 1, spec['bits'], image_size, r['image'])


def payloads(src, manifest, converter):
    leaves = manifest['leaves']
    lookup = {(r['type'], r['name'], r['language']): r for r in leaves}
    strings = read_json(src / 'strings.json')
    out = {}
    for r in leaves:
        k = (r['type'], r['name'], r['language'])
        t = r['type']
        if 'form' in r:
            data = converter.binary((src / r['form']).read_bytes())
        elif 'dib' in r:
            data = (struct.pack('<HH', *r['hotspot']) if t == 1 else b'') + \
                   stream_bytes(dib.encode(src / 'images', r['dib']))
        elif t in (12, 14):
            continue
        elif t == 6:
            data = string_block(strings, r['name'], r['language'])
        elif t == 5:
            data = stream_bytes(metadata.dialog(read_json(src / r['description'])))
        elif t == 16:
            data = stream_bytes(metadata.version(read_json(src / r['description'])))
        elif r['name'] == 'PACKAGEINFO':
            data = stream_bytes(metadata.package(read_json(src / r['description'])))
        elif r['name'] == 'DVCLAL':
            d = read_json(src / r['description'])
            data = bytes.fromhex(d['key'])
            if d['resource'] != {'type': 10, 'name': 'DVCLAL', 'language': 0} or len(data) != 16 or \
                    dvclal.edition_of(data, SYSUTILS.read_text('latin-1')) != d['edition']:
                raise ValueError('DVCLAL key/edition disagree')
        else:
            raise ValueError('Unclassified resource ' + str(k))
        out[k] = data
    for r in leaves:  # groups last: they quote the size of the image resource they reference
        if r['type'] in (12, 14):
            image = (1 if r['type'] == 12 else 3, r['image'], r['language'])
            out[(r['type'], r['name'], r['language'])] = group_payload(r, lookup[image], len(out[image]), src)
    return {(r['type'], r['name'], r['language']): out[(r['type'], r['name'], r['language'])] for r in leaves}


def build(src, work=None):
    src = Path(src)
    manifest = read_json(src / 'manifest.json')
    leaves = [dict(r, name=r['name']) for r in manifest['leaves']]
    with tempfile.TemporaryDirectory(prefix='ersrc', dir=LOCAL_TMP) as tmp:
        conv = Converter(tmp)
        data = payloads(src, manifest, conv)
    return directory(manifest, leaves, data)


# ---------------------------------------------------------------- extract (one-time, documents provenance)

def extract(editor, dest):
    import pefile
    dest = Path(dest)
    if dest.exists():
        raise FileExistsError(dest)
    raw_image = load_editor(editor)
    pe = pefile.PE(data=raw_image)
    sec = rsrc_section(pe)
    LOCAL_TMP.mkdir(parents=True, exist_ok=True)
    stage = Path(tempfile.mkdtemp(prefix='ersrc-extract', dir=LOCAL_TMP))
    try:
        (stage / 'forms').mkdir()
        (stage / 'images').mkdir()
        (stage / '.converter').mkdir()
        conv = Converter(stage / '.converter')
        leaves, strings = [], {}
        for typ in pe.DIRECTORY_ENTRY_RESOURCE.entries:
            for name in typ.directory.entries:
                for lang in name.directory.entries:
                    t = typ.id
                    n = str(name.name) if name.name is not None else name.id
                    l = lang.id
                    leaf = lang.data.struct
                    raw = pe.get_data(leaf.OffsetToData, leaf.Size)
                    r = dict(type=t, name=n, language=l, codepage=leaf.CodePage)
                    if t in (1, 2, 3):
                        prefix = {1: 'cursor', 2: 'bitmap', 3: 'icon'}[t]
                        p = 4 if t == 1 else 0
                        if t == 1:
                            r['hotspot'] = list(struct.unpack_from('<HH', raw))
                        r['dib'] = dib.decode(raw[p:], stage / 'images' / f'{prefix}-{n}.png', t != 2)
                    elif t == 10 and raw[:4] == b'TPF0':
                        text = conv.text(raw)
                        if conv.binary(text) != raw:
                            raise ValueError(f'Form {n} does not round-trip through ObjectBinaryToText')
                        r['form'] = f'forms/{n}.dfm'
                        (stage / r['form']).write_bytes(text)
                    elif t in (12, 14):
                        r['image'] = struct.unpack_from('<H', raw, len(raw) - 2)[0]
                    elif t == 6:
                        read_string_block(raw, n, l, strings)
                    elif t == 5:
                        r['description'] = f'{n}.json'
                        spec = metadata.read_dialog(raw)
                        save_json(stage / r['description'], spec)
                    elif t == 16:
                        spec, end = metadata.read_version(raw)
                        if end != len(raw):
                            raise ValueError('Version extent mismatch')
                        r['description'] = 'version.json'
                        save_json(stage / r['description'], spec)
                    elif n == 'PACKAGEINFO':
                        r['description'] = 'PACKAGEINFO.json'
                        save_json(stage / r['description'], metadata.read_package(raw))
                    elif n == 'DVCLAL':
                        r['description'] = 'DVCLAL.json'
                        save_json(stage / r['description'], dict(
                            resource=dict(type=10, name='DVCLAL', language=0),
                            edition=dvclal.edition_of(raw, SYSUTILS.read_text('latin-1')), key=raw.hex(),
                            note='Delphi licence key linked by the original (Professional edition) compiler; '
                                 'see decomp/experiments/dvclal-resource-20261203.'))
                    else:
                        raise ValueError(f'Unclassified resource {(t, n, l)}')
                    leaves.append(r)
        save_json(stage / 'strings.json', dict(sorted(strings.items(), key=lambda kv: int(kv[0]))))
        manifest = dict(
            schema=1,
            target=dict(file='editor.exe (GOG 2.0.0.2843)', sha256=REFERENCE['sha256'], section='.rsrc',
                        raw_offset=sec.PointerToRawData),
            timestamp=pe.DIRECTORY_ENTRY_RESOURCE.struct.TimeDateStamp,
            rva=sec.VirtualAddress, raw_size=sec.SizeOfRawData,
            file_alignment=pe.OPTIONAL_HEADER.FileAlignment,
            rules=[
                'Directory tables are breadth first: root, then one table per type, then one per (type,name); '
                'each table is 16 bytes + 8 per entry; Characteristics 0, TimeDateStamp = timestamp, version 0.0.',
                'Entries in every table: named first (sorted by upper-case name), then IDs ascending.',
                'Data entries (16 bytes: RVA, size, codepage, 0) follow the tables, in leaf order of the third level.',
                'Name pool follows: UTF-16 length + name (no terminator), each name once, in order of first use '
                'while walking the tables; then zero padding to 4.',
                'Payloads in data-entry order, each followed by zeros to a 4-byte boundary; '
                'the section ends with zeros to file_alignment (raw_size).',
                'Payload sizes are not stored: each comes from its source. An RT_STRING block is sized as if every '
                'defined string kept a 2-byte NUL (not written), rounded up to 4; the reserved tail is zero.',
                'Group cursor/icon payloads are derived from the referenced image (size, bit depth, PNG geometry).',
            ],
            leaves=leaves)
        save_json(stage / 'manifest.json', manifest)
        (stage / '.gitattributes').write_bytes(b'*.dfm -text\n*.png binary\n')
        built, _ = build(stage)
        native = raw_image[sec.PointerToRawData:sec.PointerToRawData + sec.SizeOfRawData]
        if built != native:
            raise ValueError('Extracted sources do not rebuild the section (%d differing bytes)'
                             % sum(a != b for a, b in zip(built, native)))
        shutil.rmtree(stage / '.converter')
        dest.parent.mkdir(parents=True, exist_ok=True)
        stage.rename(dest)
    finally:
        if stage.exists():
            shutil.rmtree(stage)
    print(f'extracted {len(leaves)} resources into {dest}')


# ---------------------------------------------------------------- verify

def verify(editor, src):
    import pefile
    src = Path(src)
    raw_image = load_editor(editor)
    pe = pefile.PE(data=raw_image, fast_load=True)
    sec = rsrc_section(pe)
    native = raw_image[sec.PointerToRawData:sec.PointerToRawData + sec.SizeOfRawData]
    manifest = read_json(src / 'manifest.json')
    assert (manifest['rva'], manifest['raw_size'], manifest['target']['raw_offset']) == \
        (sec.VirtualAddress, sec.SizeOfRawData, sec.PointerToRawData)
    built, offsets = build(src)
    same = sum(a == b for a, b in zip(built, native))
    print(f'.rsrc rebuilt: {same:,} / {len(native):,} bytes identical; sha256 {sha(built)}')
    if built != native:
        raise SystemExit('MISMATCH: first difference at section offset 0x%x' %
                         next(i for i, (a, b) in enumerate(zip(built, native)) if a != b))
    leaves = manifest['leaves']
    kinds = {}
    for r in leaves:
        kind = 'form' if 'form' in r else TYPE_NAMES[r['type']]
        kinds[kind] = kinds.get(kind, 0) + 1
    strings = read_json(src / 'strings.json')
    print('resources:', len(leaves), kinds, '| strings:', sum(len(v) for v in strings.values()))

    # Negative test: change one form caption by one character; exactly that byte of the section must change.
    form = next(r for r in leaves if 'form' in r and r['name'] == 'TFORM1') if \
        any(r.get('name') == 'TFORM1' and 'form' in r for r in leaves) else next(r for r in leaves if 'form' in r)
    text = (src / form['form']).read_bytes()
    line = next(x for x in text.split(b'\r\n') if x.strip().startswith(b"Caption = '") and len(x.strip()) > 13)
    old = line.strip()[len(b"Caption = '"):-1]
    new = bytes([old[0] ^ 0x20 if chr(old[0]).isalpha() else ord('X')]) + old[1:]
    with tempfile.TemporaryDirectory(prefix='ersrc-neg', dir=LOCAL_TMP) as tmp:
        edited = Path(tmp) / 'src'
        shutil.copytree(src, edited)
        edited_text = text.replace(line, line.replace(b"'" + old + b"'", b"'" + new + b"'"), 1)
        (edited / form['form']).write_bytes(edited_text)
        built2, _ = build(edited)
    k = (form['type'], form['name'], form['language'])
    start, size = offsets[k]
    native_form = native[start:start + size]
    needle = bytes([len(old)]) + old
    hits = [i for i in range(len(native_form)) if native_form.startswith(needle, i)]
    expected = [start + hits[0] + 1]  # first byte of the first occurrence of the caption string
    diff = [i for i, (a, b) in enumerate(zip(built2, native)) if a != b]
    print(f'negative test: {form["form"]} Caption {old.decode("latin-1")!r} -> {new.decode("latin-1")!r}: '
          f'changed section offsets {[hex(i) for i in diff]} (file {[hex(i + sec.PointerToRawData) for i in diff]}), '
          f'expected {[hex(i) for i in expected]}')
    if len(built2) != len(native) or diff != expected or built2[diff[0]] != new[0]:
        raise SystemExit('Negative test FAILED')

    # Size-changing edit: the caption grows by 5 characters. The directory, data entries and every later payload
    # offset are regenerated; a PE parser must find all other resources unchanged and the form with the new text.
    longer = old + b'!!!!!'
    with tempfile.TemporaryDirectory(prefix='ersrc-grow', dir=LOCAL_TMP) as tmp:
        edited = Path(tmp) / 'src'
        shutil.copytree(src, edited)
        edited_text = text.replace(line, line.replace(b"'" + old + b"'", b"'" + longer + b"'"), 1)
        (edited / form['form']).write_bytes(edited_text)
        built3, offsets3 = build(edited)
        image = bytearray(raw_image)
        image[sec.PointerToRawData:sec.PointerToRawData + sec.SizeOfRawData] = built3
        pe3 = pefile.PE(data=bytes(image))
        conv = Converter(Path(tmp))
        moved = changed = 0
        for typ in pe3.DIRECTORY_ENTRY_RESOURCE.entries:
            for name in typ.directory.entries:
                for lang in name.directory.entries:
                    key = (typ.id, str(name.name) if name.name is not None else name.id, lang.id)
                    d = lang.data.struct
                    data = pe3.get_data(d.OffsetToData, d.Size)
                    o, s = offsets[key]
                    moved += offsets3[key][0] != o
                    if key == k:
                        if conv.text(data) != edited_text or s + 5 != len(data):
                            raise SystemExit('Size-changing edit FAILED: edited form does not decode back')
                        changed += 1
                    elif data != native[o:o + s]:
                        raise SystemExit(f'Size-changing edit FAILED: {key} changed')
    print(f'size-changing edit: caption +5 chars -> form {size} -> {size + 5} bytes, {moved} payloads moved, '
          f'all other {len(leaves) - changed} resources identical under pefile, section still {len(built3):,} bytes')
    print('verify OK')


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = ap.add_subparsers(dest='cmd', required=True)
    default_exe = os.environ.get('COSSACKS_EDITOR_EXE', str(Path(__file__).resolve().parents[1] / '.local/ed2/editor.exe'))
    e = sub.add_parser('extract')
    e.add_argument('--editor', default=default_exe)
    e.add_argument('--dest', default=str(DEFAULT_SRC))
    b = sub.add_parser('build')
    b.add_argument('--src', default=str(DEFAULT_SRC))
    b.add_argument('--out', required=True)
    v = sub.add_parser('verify')
    v.add_argument('--editor', default=default_exe)
    v.add_argument('--src', default=str(DEFAULT_SRC))
    a = ap.parse_args()
    if a.cmd == 'extract':
        extract(a.editor, a.dest)
    elif a.cmd == 'build':
        data, _ = build(a.src)
        Path(a.out).write_bytes(data)
        print(f'wrote {len(data):,} bytes, sha256 {sha(data)}')
    else:
        verify(a.editor, a.src)


if __name__ == '__main__':
    main()
