"""Read-only ISO9660 extraction of compiler files using exact HTTP byte ranges.

Does not run an installer, alter the registry, or install an IDE. Partial media
is NOT certified by the whole-ISO SHA-1; individual file hashes are recorded.
"""
import concurrent.futures
import hashlib
import json
from pathlib import Path
import struct
import time

import requests
from setup_compiler import LOCAL, MEDIA, stage_existing


def records(data, encoding='ascii'):
    offset = 0
    while offset < len(data):
        length = data[offset]
        if not length:
            offset = (offset // 2048 + 1) * 2048
            continue
        row = data[offset:offset+length]
        if len(row) != length or length < 34:
            raise ValueError('Malformed ISO9660 directory')
        offset += length
        raw_name = row[33:33+row[32]]
        if raw_name in (b'\x00', b'\x01'):
            continue
        name = raw_name.decode(encoding)
        if name in ('.', '..') or '/' in name or '\\' in name:
            raise ValueError('Unsafe ISO filename')
        yield name, struct.unpack_from('<I', row, 2)[0], struct.unpack_from('<I', row, 10)[0], bool(row[25] & 2)


def range_bytes(start, length):
    end = start + length - 1
    error = None
    for attempt in range(4):
        try:
            url = MEDIA['urls'][attempt % len(MEDIA['urls'])]
            response = requests.get(url + '?c3-range={}-{}'.format(start, end),
                                    headers={'Range': 'bytes={}-{}'.format(start, end)}, timeout=(30, 90))
            response.raise_for_status()
            expected = 'bytes {}-{}/{}'.format(start, end, MEDIA['size'])
            if response.status_code != 206 or response.headers.get('Content-Range') != expected or len(response.content) != length:
                raise ValueError('Server returned the wrong media range')
            return response.content
        except (requests.RequestException, ValueError) as failure:
            error = failure
            time.sleep(1)
    raise RuntimeError('Unable to read original media range') from error


def joliet_paths(read):
    volume = read(17*2048, 2048)
    if volume[:7] != b'\x02CD001\x01' or volume[88:91] not in (b'%/@', b'%/C', b'%/E'):
        raise ValueError('Original compiler media requires Joliet long filenames')
    root = volume[156:190]
    pending = [('', struct.unpack_from('<I', root, 2)[0], struct.unpack_from('<I', root, 10)[0])]
    canonical = {}
    while pending:
        path, lba, size = pending.pop()
        for name, loc, length, directory in records(read(lba*2048, size), 'utf-16-be'):
            child = path + '/' + name
            if directory:
                pending.append((child, loc, length))
            else:
                canonical[(loc*2048, length)] = child
    return canonical


def main():
    partial = LOCAL / 'downloads' / (MEDIA['filename'] + '.part')
    prefix = partial.read_bytes() if partial.exists() else b''
    def read(start, size):
        if start+size <= len(prefix):
            return prefix[start:start+size]
        return range_bytes(start, size)
    pvd = read(16*2048, 2048)
    if pvd[:7] != b'\x01CD001\x01':
        raise ValueError('Not ISO9660 media')
    root = pvd[156:190]
    pending = [('', struct.unpack_from('<I', root, 2)[0], struct.unpack_from('<I', root, 10)[0])]
    files = []
    while pending:
        path, lba, size = pending.pop()
        for name, loc, length, directory in records(read(lba*2048, size)):
            child = path + '/' + name
            if directory:
                pending.append((child, loc, length))
            else:
                files.append((child, loc*2048, length))
    base = '/INSTALL/PROGRA~1/BORLAND/DELPHI7/'
    chosen = [row for row in files if row[0].startswith(base) and
              (row[0][len(base):].startswith('BIN/') and
               (row[0].endswith('/DCC32.EXE') or row[0].endswith('.DLL')) or
               row[0][len(base):].startswith('LIB/') and '/' not in row[0][len(base+'LIB/'):])]
    destination = LOCAL / 'toolchains' / 'media-files'
    canonical = joliet_paths(read)
    def target_for(row):
        path = canonical.get((row[1], row[2]), '')
        if '/DELPHI7/' not in path.upper():
            raise ValueError('Compiler file has no canonical Joliet name')
        relative = path[path.upper().index('/DELPHI7/')+len('/DELPHI7/'):]
        return destination / relative
    for row in chosen:
        legacy = destination / row[0][len(base):]
        target = target_for(row)
        if not target.exists() and legacy.is_file() and legacy.stat().st_size == row[2]:
            target.parent.mkdir(parents=True, exist_ok=True)
            legacy.replace(target)
    def fetch_group(group):
        start = group[0][1]
        end = max(row[1]+row[2] for row in group)
        data = read(start, end-start)
        for row in group:
            target = target_for(row)
            target.parent.mkdir(parents=True, exist_ok=True)
            target.write_bytes(data[row[1]-start:row[1]-start+row[2]])
    def describe(row):
        path, start, length = row
        target = target_for(row)
        target.parent.mkdir(parents=True, exist_ok=True)
        return {'path': path, 'canonical_path':canonical[(start,length)], 'offset': start, 'size': length,
                'sha256': hashlib.sha256(target.read_bytes()).hexdigest()}
    print('Extracting {} original files, {:.1f} MiB'.format(len(chosen), sum(r[2] for r in chosen)/1048576), flush=True)
    missing = sorted((r for r in chosen if not target_for(r).exists() or target_for(r).stat().st_size != r[2]), key=lambda r:r[1])
    groups = []
    for row in missing:
        if groups and row[1] - (groups[-1][-1][1]+groups[-1][-1][2]) < 65536 and row[1]+row[2]-groups[-1][0][1] < 2*1048576:
            groups[-1].append(row)
        else:
            groups.append([row])
    print('HTTP range groups: {}'.format(len(groups)), flush=True)
    with concurrent.futures.ThreadPoolExecutor(max_workers=8) as pool:
        futures = [pool.submit(fetch_group, group) for group in groups]
        for count, future in enumerate(concurrent.futures.as_completed(futures), 1):
            future.result()
            print('Media ranges: {}/{}'.format(count, len(groups)), flush=True)
    extracted = [describe(row) for row in chosen]
    stage_existing(destination, destination/'LIB')
    report = {'media': MEDIA, 'whole_media_hash_verified': False, 'files': extracted}
    (LOCAL/'toolchains'/'media-ranges.json').write_text(json.dumps(report, indent=2), encoding='utf-8')
    print('Compiler staged from original media; per-file provenance recorded', flush=True)


if __name__ == '__main__':
    main()
