"""Stage original Delphi 7 media or an existing compiler, without installing the IDE."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import shutil
import subprocess
import time

import requests

ROOT = Path(__file__).resolve().parents[2]
LOCAL = ROOT / '.local'
MEDIA = {
    'filename': 'delphi_7_ent_en.iso', 'size': 680765440,
    'sha1': 'e02f27ad3d1770dd204019ce60160e7f8bf347bd',
    'urls': ['https://ia601602.us.archive.org/20/items/delphi_7_pro_en/delphi_7_ent_en.iso',
             'https://ia801602.us.archive.org/20/items/delphi_7_pro_en/delphi_7_ent_en.iso'],
    'metadata': 'https://archive.org/metadata/delphi_7_pro_en',
}


def digest(path, algorithm='sha256'):
    h = hashlib.new(algorithm)
    with Path(path).open('rb') as stream:
        for block in iter(lambda: stream.read(1024*1024), b''):
            h.update(block)
    return h.hexdigest()


def sevenzip():
    for p in [shutil.which('7z'), r'C:\Program Files\7-Zip\7z.exe']:
        if p and Path(p).is_file():
            return p
    raise RuntimeError('7-Zip is required to extract the original media')


def download_media():
    destination = LOCAL / 'downloads' / MEDIA['filename']
    destination.parent.mkdir(parents=True, exist_ok=True)
    if destination.exists():
        if destination.stat().st_size == MEDIA['size'] and digest(destination, 'sha1') == MEDIA['sha1']:
            return destination
        raise RuntimeError('Existing compiler media has the wrong checksum: ' + str(destination))
    partial = destination.with_suffix('.iso.part')
    for attempt in range(6):
        offset = partial.stat().st_size if partial.exists() else 0
        if offset == MEDIA['size']:
            break
        if offset > MEDIA['size']:
            raise RuntimeError('Partial compiler media exceeds expected length')
        url = MEDIA['urls'][attempt % len(MEDIA['urls'])] + '?c3-download=' + str(offset)
        headers = {'Range': 'bytes={}-'.format(offset)} if offset else {}
        try:
            with requests.get(url, headers=headers, stream=True, timeout=(30, 60)) as response:
                response.raise_for_status()
                if offset:
                    expected = 'bytes {}-{} /{}'.format(offset, MEDIA['size']-1, MEDIA['size']).replace(' /','/')
                    if response.status_code != 206 or response.headers.get('Content-Range') != expected:
                        raise RuntimeError('Server did not honor the compiler-media resume range')
                elif response.status_code != 200:
                    raise RuntimeError('Unexpected partial initial download')
                milestone = offset // (64*1024*1024)
                print('Downloading original Delphi 7 media from byte {}'.format(offset), flush=True)
                with partial.open('ab' if offset else 'wb') as stream:
                    for block in response.iter_content(1024*1024):
                        stream.write(block)
                        offset += len(block)
                        if offset > MEDIA['size']:
                            raise RuntimeError('Compiler media is larger than expected')
                        current = offset // (64*1024*1024)
                        if current != milestone:
                            milestone = current
                            print('Media: {} / {} MiB'.format(offset//1048576, MEDIA['size']//1048576), flush=True)
            if offset == MEDIA['size']:
                break
        except requests.RequestException as error:
            if attempt == 5:
                raise RuntimeError('Compiler download failed: ' + str(error)) from error
            print('Retrying media download: ' + str(error), flush=True)
            time.sleep(2)
    if not partial.exists() or partial.stat().st_size != MEDIA['size'] or digest(partial, 'sha1') != MEDIA['sha1']:
        raise RuntimeError('Original media failed its archived SHA-1 checksum')
    partial.replace(destination)
    print('Original media checksum verified', flush=True)
    return destination


def stage_existing(directory, library=None):
    directory = Path(directory).resolve()
    compiler = next((p for p in directory.rglob('*') if p.is_file() and p.name.lower() == 'dcc32.exe'), None)
    if compiler is None:
        raise RuntimeError('DCC32.EXE not found in ' + str(directory))
    library = Path(library).resolve() if library else compiler.parent.parent / 'lib'
    if not library.is_dir() or not any(p.name.lower() == 'system.dcu' for p in library.iterdir()):
        raise RuntimeError('Compiler library directory needs System.dcu; pass --library-dir')
    binary_dir = LOCAL / 'toolchains' / 'original'
    library_dir = LOCAL / 'toolchains' / 'lib'
    binary_dir.mkdir(parents=True, exist_ok=True)
    library_dir.mkdir(parents=True, exist_ok=True)
    staged = []
    for p in compiler.parent.iterdir():
        if p.is_file() and (p.name.lower() == 'dcc32.exe' or p.suffix.lower() == '.dll'):
            target = binary_dir / p.name
            if p.resolve() != target.resolve():
                shutil.copyfile(p, target)
            staged.append({'name':p.name, 'sha256':digest(p)})
    for p in library.iterdir():
        if p.is_file():
            target = library_dir / p.name
            if p.resolve() != target.resolve():
                shutil.copyfile(p, target)
            staged.append({'name':'lib/'+p.name, 'sha256':digest(p)})
    report = {'source':str(directory), 'media':MEDIA, 'files':staged,
              'compiler':str(binary_dir/'dcc32.exe'), 'library':str(library_dir)}
    (LOCAL/'toolchains'/'provenance.json').write_text(json.dumps(report,indent=2),encoding='utf-8')
    print('Staged {} compiler/library files'.format(len(staged)), flush=True)


def main(arguments=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--compiler-dir', type=Path)
    parser.add_argument('--library-dir', type=Path)
    parser.add_argument('--download-only', action='store_true')
    parser.add_argument('--media-ranges', action='store_true', help='Extract only compiler files; records individual hashes, not a verified whole ISO')
    args = parser.parse_args(arguments)
    if args.compiler_dir:
        stage_existing(args.compiler_dir, args.library_dir)
        return 0
    if args.media_ranges:
        from media_ranges import main as extract_ranges
        extract_ranges()
        return 0
    media = download_media()
    listing = subprocess.check_output([sevenzip(), 'l', '-slt', str(media)])
    (LOCAL/'downloads'/'delphi7-media-listing.txt').write_bytes(listing)
    if args.download_only:
        print('Media ready: ' + str(media))
        return 0
    raise RuntimeError('Media verified; extraction inventory is in .local/downloads/delphi7-media-listing.txt')
