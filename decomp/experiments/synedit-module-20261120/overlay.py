"""Apply only selected, byte-proved SynEdit slots to a disposable reference copy."""
from collections import defaultdict
import json
import re
import struct
import subprocess

from address_link import image_bytes, relocation_types, replay_link, sha
from d7_case_link import PROFILE as CASE_PROFILE, replay as replay_case
from except_bounds import PROFILE as EXCEPT_PROFILE
from tables import TOKEN_PROFILE

EXPERIMENT_PROFILES = {'strict table replay': TOKEN_PROFILE, 'strict exception replay': EXCEPT_PROFILE}
PROVED = {'accepted fresh replay', 'strict body replay', *EXPERIMENT_PROFILES}


def git(root, *args):
    return subprocess.check_output(['git', *args], cwd=root)


def snapshots(root, binary_hash):
    remote_main = git(root, 'rev-parse', 'refs/remotes/origin/main').decode().strip()
    coordination = git(root, 'rev-parse', 'refs/remotes/origin/recovery-coordination').decode().strip()
    ledger = git(root, 'show', remote_main+':recovery/accepted.json')
    claims = git(root, 'show', coordination+':claims.json')
    remote = json.loads(ledger)
    assert remote['binary_sha256'] == binary_hash
    busy = []
    for claim in json.loads(claims)['claims']:
        if claim['status'] not in ('active', 'validating', 'publishing') or claim['binary_sha256'] != binary_hash:
            continue
        for target in claim['targets']:
            busy.extend((a, b, claim['id']) for a, b in target['ranges'])
    return remote['functions'], busy, dict(remote_main=remote_main, coordination=coordination,
                                           remote_ledger_sha256=sha(ledger), claims_sha256=sha(claims))


def declaration(source_directory, symbol):
    unit, label = symbol.split('.', 1)
    location = source_directory / (unit+'.pas')
    # Preserve newlines while removing comments and string literals. A sample
    # language string may contain "asm" while its Pascal method contains none.
    text = location.read_text(encoding='latin1')
    token = re.compile(r"'(?:[^'\n]|'')*'|\{.*?\}|\(\*.*?\*\)|//[^\n]*", re.S)
    clean = token.sub(lambda m: '\n' * m[0].count('\n'), text)
    start = re.search(r'(?im)^implementation\s*$', clean).end()
    headers = list(re.finditer(
        r'(?im)^(?P<indent>[ \t]*)(?:class\s+)?(?:constructor|destructor|procedure|function)\s+(?P<name>[\w.]+)',
        clean[start:]))
    matching = [(i, match) for i, match in enumerate(headers) if match['name'].casefold() == label.casefold()]
    assert len(matching) == 1, symbol
    i, match = matching[0]
    end = next((start+m.start() for m in headers[i+1:] if len(m['indent']) <= len(match['indent'])), len(clean))
    body = clean[start+match.start():end]
    assert re.search(r'\bbegin\b', body, re.I) and not re.search(r'\b(?:asm|assembler|external|forward)\b', body, re.I), symbol
    return dict(file=location.name, sha256=sha(location.read_bytes()),
                declaration_start=clean.count('\n', 0, start+match.start())+1)


def indexed_owners(va, end, index):
    own_bytes = 0
    for key, row in index['ranges'].items():
        for r in row['chunks']:
            overlap = max(0, min(end, r['end']) - max(va, r['start']))
            if not overlap:
                continue
            if int(key) != va:
                return None
            own_bytes += overlap
    return own_bytes


def ordinary_replay(compiled, row, proof):
    at, va, size = proof['compiled_va'], row['va'], row['size']
    code = image_bytes(compiled, at, size)
    if proof.get('cfg_profile') == CASE_PROFILE:
        return replay_case(code, at, compiled, va, proof)
    return replay_link(code, at, compiled, va, proof)


def produce(root, home, native, compiled, manifest, index, local_ledger, report, sources, link_proof):
    installed = defaultdict(list)
    layers = {s.get('module'):s for s in manifest['pascal_layers']}
    for layer in [manifest['pascal'], *manifest['pascal_layers']]:
        for row in layer['functions']:
            installed[row['va']].append(row)
    remote, claims, snapshot = snapshots(root, report['pins']['binary_sha256'])
    ledger = [*local_ledger.values(), *remote]
    ledger_spans = [(a, b, row['va']) for row in ledger for a,b in row['ranges']]
    installed_spans = [(va, va+row['size']) for va, rows in installed.items() for row in rows]
    rows, blocked = [], []
    for entry in report['results']:
        if entry['verdict'] not in PROVED:
            continue
        symbol, va = entry['symbol'], entry['va']
        row = entry.get('proof', entry)
        size = row['size']
        end = va + size
        old_pilot = va==0x8A6C8C and symbol=='SynEditTextBuffer.TSynEditUndoList.Unlock'
        status = 'prior_source' if va in installed else ('prior_ledger' if old_pilot else 'local_candidate')
        if status == 'prior_source':
            assert any(r['size'] == size for r in installed[va]), symbol
        else:
            if entry.get('owner') != 'bound':
                blocked.append(dict(symbol=symbol, va=va, size=size, reason='additional native owner proof'))
                continue
            if any(a < end and va < b and not (old_pilot and (a, b)==(va, end))
                   for a,b,_ in ledger_spans):
                blocked.append(dict(symbol=symbol, va=va, size=size, reason='existing accepted ledger interval'))
                continue
            if any(a < end and va < b for a,b in installed_spans):
                blocked.append(dict(symbol=symbol, va=va, size=size, reason='existing manifest interval'))
                continue
            if any(a < end and va < b for a,b,_ in claims):
                blocked.append(dict(symbol=symbol, va=va, size=size, reason='active claim in cached coordination'))
                continue
        indexed = indexed_owners(va, end, index)
        if indexed is None and status != 'prior_source':
            blocked.append(dict(symbol=symbol, va=va, size=size, reason='other native index owner'))
            continue
        if entry['verdict'] == 'accepted fresh replay':
            previous, = [s for s in layers[entry['layer']]['functions'] if s['va'] == va]
            linked = ordinary_replay(compiled, row, previous['link_proof'])
        elif entry['verdict'] in EXPERIMENT_PROFILES:
            assert row['graph']['profile'] == EXPERIMENT_PROFILES[entry['verdict']]
            assert row['graph'] == row['native_graph']
            fresh = image_bytes(compiled, row['compiled_va'], size)
            assert sha(fresh) == row['compiled_sha256']
            linked = bytearray(fresh)
            for patch in row['patches']:
                at, width = patch['offset'], patch['width']
                linked[at:at+width] = bytes.fromhex(patch['native_field_hex'])
            linked = bytes(linked)
        else:
            linked = ordinary_replay(compiled, row, link_proof(row))
        assert linked == image_bytes(native, va, size) and sha(linked) == row['native_sha256']
        note = dict(symbol=symbol, va=va, size=size, indexed_bytes=indexed, status=status,
                    native_sha256=row['native_sha256'])
        if status in ('local_candidate', 'prior_ledger'):
            note.update(source=declaration(sources, symbol), proof=row,
                        owner_evidence=entry['owner_evidence'])
        rows.append((note, linked))

    for unit, records in report['initialization'].items():
        for compare in records[2:]:
            row = compare['proof']
            if 'error' in row:
                continue
            va, size = row['va'], row['size']
            end = va + size
            assert not any(a < end and va < b for a,b,_ in ledger_spans + claims)
            assert not any(a < end and va < b for a,b in installed_spans)
            assert indexed_owners(va, end, index) is not None
            linked = ordinary_replay(compiled, row, link_proof(row))
            assert linked == image_bytes(native, va, size)
            name = f"{unit}.{compare['phase']}"
            rows.append((dict(symbol=name, va=va, size=size, status='compiler_lifecycle',
                              native_sha256=row['native_sha256'], proof=row), linked))
        if any('error' in entry['proof'] for entry in records[2:]):
            continue
        compiled_record, native_record = records[:2]
        targets = {entry['proof']['compiled_va']:entry['proof']['va'] for entry in records[2:]}
        ca, va = (record['table_entry'] for record in (compiled_record, native_record))
        for pe, at in ((compiled, ca), (native, va)):
            assert all(relocation_types(pe).get(at+offset)==3 for offset in (0, 4))
        fresh = image_bytes(compiled, ca, 8)
        linked = struct.pack('<II', *(targets[at] for at in struct.unpack('<II', fresh)))
        assert linked == image_bytes(native, va, 8)
        assert not any(a < va+8 and va < b for a,b,_ in ledger_spans + claims)
        assert not any(a < va+8 and va < b for a,b in installed_spans)
        assert indexed_owners(va, va+8, index) == 0
        rows.append((dict(symbol=unit+'.unit_entry', va=va, size=8, status='compiler_unit_table',
                          native_sha256=sha(linked), compiled_bytes=fresh.hex(),
                          compiled_va=ca, targets=targets), linked))

    rows.sort(key=lambda pair: pair[0]['va'])
    previous_end = 0
    output = bytearray(native.__data__)
    # Poison the full selected ranges before replaying. The executable is
    # created only after every byte in every poisoned range is regenerated.
    for row, _ in rows:
        va, size = row['va'], row['size']
        offset = native.get_offset_from_rva(va-manifest['image_base'])
        assert previous_end <= offset < offset+size <= len(output)
        row['file_offset'] = offset
        output[offset:offset+size] = bytes(value ^ 0xff for value in output[offset:offset+size])
        previous_end = offset + size
    for row, code in rows:
        offset = row['file_offset']
        assert len(code) == row['size'] and bytes(output[offset:offset+len(code)]) != code
        output[offset:offset+len(code)] = code
    digest = sha(output)
    assert digest == report['pins']['binary_sha256'] and output == native.__data__
    destination = home / 'Cossacks3-SynEdit-local.exe'
    destination.write_bytes(output)
    return dict(scope='local replacement of proven ranges in the pinned reference image',
                full_image_sha256=digest, full_image_bytes=len(output), snapshot=snapshot,
                rows=[row for row,_ in rows], blocked=blocked)
