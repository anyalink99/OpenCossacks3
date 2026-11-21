"""Persist parsed MAP symbols and relocation indexes for authenticated Delphi carriers."""
import json
from pathlib import Path
import zlib

from recovery_pe_index import IndexedPE
import pefile
import recovery_scan_engine as engine
from recovery_scan_inputs import digest, fingerprint


def cached_carrier(db, scope, item, counters):
    key = fingerprint((scope, item['map_hash'], item['dll_hash']))
    cached = db.execute('SELECT payload,checksum FROM carrier WHERE key=?', (key,)).fetchone()
    if cached:
        payload, checksum = cached
        if digest(key.encode() + payload) != checksum:
            raise ValueError('Damaged PE/MAP index')
        path = Path(item['map'])
        mp, dll = path.read_bytes(), path.with_suffix('.dll').read_bytes()
        if digest(mp) != item['map_hash'] or digest(dll) != item['dll_hash']:
            raise ValueError('PE/MAP changed during scan')
        entries, addresses = json.loads(zlib.decompress(payload))
        image = IndexedPE(data=dll, fast_load=True)
        image.parse_data_directories(directories=[pefile.DIRECTORY_ENTRY['IMAGE_DIRECTORY_ENTRY_'+n]
                                                  for n in ('EXPORT', 'IMPORT')])
        image._c3_relocation_types = dict.fromkeys(addresses, 3)
        image._c3_relocation_addresses = addresses
        counters['pe_map_hits'] += 1
        return image, mp.decode('cp1252').replace('\r\n','\n'), entries
    image, text, entries = engine.read_carrier(item)
    if isinstance(image, IndexedPE):
        addresses = image._c3_relocation_addresses
        payload = zlib.compress(json.dumps([entries, addresses], separators=(',', ':')).encode(),1)
        with db:
            db.execute('INSERT OR IGNORE INTO carrier VALUES(?,?,?)',
                       (key, payload, digest(key.encode()+payload)))
    counters['pe_map_parses'] += 1
    return image, text, entries
