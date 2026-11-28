"""Version 1 profile of Delphi `external` routine thunks: `jmp dword ptr [IAT cell]`.

For a routine declared `external '<dll>' name '<name>'` (or `index <n>`) Delphi 7 links a 6-byte thunk FF 25 <cell>,
the cell being the first-thunk (IAT) slot of that import in the image's import directory. The strict body walks refuse
any indirect jump, and the whole-image replay's closed CFG does too, so such a thunk cannot be an ordinary row.

`prove` requires both bodies to be exactly this instruction and the compiled and native cells to be the IAT slots of the
same (DLL, name) in their own images' import directories (names compared case-insensitively for the DLL); the proof
records the import, both cells and the field patch. `replay` checks the compiled thunk and its cell against the proof
and writes the native cell. Rows carry cfg_profile d7-import-thunk-v1 and are installed by the dedicated-layer installer
of the iteration-149 chain head.
"""
import hashlib
import struct

PROFILE = 'd7-import-thunk-v1'


class ThunkFailure(ValueError):
    pass


def require(test, message):
    if not test:
        raise ThunkFailure('import_thunk_' + message)


def sha(data):
    return hashlib.sha256(data).hexdigest()


_CACHE = {}


def _imports(pe):
    key = id(pe)
    if key in _CACHE and _CACHE[key][0] is pe:
        return _CACHE[key][1]
    import pefile
    if not hasattr(pe, 'DIRECTORY_ENTRY_IMPORT'):
        pe.parse_data_directories(directories=[pefile.DIRECTORY_ENTRY['IMAGE_DIRECTORY_ENTRY_IMPORT']])
    out = {}
    for d in getattr(pe, 'DIRECTORY_ENTRY_IMPORT', ()):
        for imp in d.imports:
            name = imp.name.decode('ascii') if imp.name else f'#{imp.ordinal}'
            out[imp.address] = (d.dll.decode('ascii').lower(), name)
    _CACHE[key] = (pe, out)
    return out


def _cell(code):
    require(len(code) == 6 and code[:2] == b'\xff\x25', 'shape')
    return struct.unpack_from('<I', code, 2)[0]


def prove(code, at, compiled, raw, va, native):
    c, n = _cell(code), _cell(raw)
    ci, ni = _imports(compiled).get(c), _imports(native).get(n)
    require(ci is not None and ni is not None, 'cell_not_iat')
    require(ci == ni, 'different_import')
    return dict(schema=1, cfg_profile=PROFILE, compiled_va=at, native_va=va, size=6, compiled_sha256=sha(code),
                native_sha256=sha(raw), import_dll=ni[0], import_name=ni[1], compiled_cell=c, native_cell=n,
                patches=[dict(offset=2, width=4, kind='image_memory', compiled_target=c, native_target=n, relative=False,
                              evidence='import_thunk_iat_identity', access_width=4, literal_read=False,
                              native_field_hex=struct.pack('<I', n).hex(), dependency=None)])


def replay(code, at, pe, va, proof, allow_changes=False):
    require(proof.get('cfg_profile') == PROFILE, 'profile_changed')
    require((at, va) == (proof['compiled_va'], proof['native_va']), 'placement_changed')
    c = _cell(code)
    require(c == proof['compiled_cell'], 'compiled_cell_changed')
    require(_imports(pe).get(c) == (proof['import_dll'], proof['import_name']), 'compiled_import_changed')
    return b'\xff\x25' + struct.pack('<I', proof['native_cell'])
