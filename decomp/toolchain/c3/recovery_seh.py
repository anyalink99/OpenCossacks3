"""One strict Delphi finally frame and pinned runtime identities, not general SEH."""
import json
from pathlib import Path
import struct

from address_link import LinkFailure, relocation_types, sha
from seh_supplement import finally_tail


def finally_layout(pe, raw, address, upper, handlers):
    """Discover only the existing registration/unlink/cleanup/thunk shape.

    MAP is the independent upper bound. No expected native body size is used.
    Extra/nested FS frames, except tables and constructor variants stay blocked.
    """
    if not handlers or not raw.startswith(bytes.fromhex('558bec')):
        return None
    relocs={a for a,t in relocation_types(pe).items() if t==3}
    signature=bytes.fromhex('33c05568')
    layouts=[];offset=raw.find(signature)
    while offset>=0:
        if offset+14<=len(raw):
            handler=struct.unpack_from('<I',raw,offset+4)[0]
            if address<handler<upper and address+offset+4 in relocs:
                for runtime in handlers:
                    result=finally_tail(raw,address,handler,runtime,relocs,recovery_epilogue=True)
                    if result and result['end']<=upper:
                        # Unlink is an exact sequence independently checked by
                        # finally_tail; every allowed FS instruction is explicit.
                        unlink=bytes.fromhex('33c05a595964891068')+struct.pack('<I',result['continuation'])
                        unlinks=[n for n in range(handler-address) if raw.startswith(unlink,n)]
                        if len(unlinks)!=1:
                            raise LinkFailure('recovery_seh_ambiguous_unlink')
                        result.update(registration=address+offset,
                                      fs_instructions=[address+offset+8,address+offset+11,address+unlinks[0]+5])
                        layouts.append(result)
        offset=raw.find(signature,offset+1)
    if len(layouts)>1:
        raise LinkFailure('recovery_seh_multiple_frames_not_supported')
    return layouts[0] if layouts else None


def native_finally_handlers(pe):
    """Use the existing identity catalog only for the exact pinned game image.

    The catalog identifies this runtime symbol; it does not prove its source.
    Cache on the immutable PE object to avoid hashing 5MB for each candidate.
    """
    if hasattr(pe,'_recovery_finally_handlers'):
        return pe._recovery_finally_handlers
    from fixed_image import ROOT, TARGET
    result=()
    if sha(pe.__data__)==TARGET:
        path=ROOT/'reference/library_matches.json'
        catalog=json.loads(path.read_text(encoding='utf-8'))
        if catalog['input_sha256']!=TARGET:
            raise LinkFailure('recovery_runtime_catalog_target_mismatch')
        addresses={int(r['address'],16) for r in catalog['identities']+catalog['matches']
                   if r['symbol'].lower()=='system.@handlefinally'}
        if len(addresses)!=1:
            raise LinkFailure('recovery_runtime_identity_ambiguous')
        result=tuple(sorted(addresses))
    pe._recovery_finally_handlers=result
    return result


def runtime_bindings(map_text, compiled, native):
    from library_batch import map_entries
    handlers=native_finally_handlers(native)
    if not handlers:
        return {}
    addresses={r['address'] for r in map_entries(map_text,compiled)
               if r['symbol'].lower()=='system.@handlefinally'}
    if len(addresses)>1:
        raise LinkFailure('compiled_finally_identity_ambiguous')
    return {a:handlers[0] for a in addresses}
