"""Fetch pinned historical archives, verify SHA-256, extract source-only inputs."""
import argparse
import hashlib
from pathlib import Path, PurePosixPath
import subprocess
import zipfile

ARCHIVES = [
    ('glscene-0.9.1', 'glscene-0.9.1.zip',
     'https://downloads.sourceforge.net/project/glscene/GLScene/GLScene%20v0.9.1%20Beta/GLScene_v091A2.zip',
     'f4a6bf635dcb42c58391d32d8459ae06280a56a0764f1f6a59ca6bfd6f78e711'),
    ('glscene-1.0.0.0714', 'glscene-1.0.0.0714.zip',
     'https://downloads.sourceforge.net/project/glscene/GLScene/GLScene%20v1.0.0.0714/glscene_v_1000714.zip',
     '195d94adfc27eaf53cdee757645311c01537cd77a3b3afa06d5ca42ad1b154c6'),
    ('dws2-2.0', 'dws2src20-20030907.zip',
     'https://downloads.sourceforge.net/project/dws/DWSII%20-%20Stable/V%202.0/dws2src20-20030907.zip',
     'a05049f7dd4f5321d4b7726cb3b67fda59bcd5ab649a2b8517d406899b2a6796'),
]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--downloads', type=Path, required=True)
    args = parser.parse_args()
    args.downloads.mkdir(parents=True, exist_ok=True)
    for directory, filename, url, expected in ARCHIVES:
        archive = args.downloads / filename
        if not archive.exists():
            subprocess.run(['curl.exe', '--fail', '--silent', '--show-error', '--location',
                            '--max-time', '40', '--output', str(archive), url], check=True, timeout=45)
        if hashlib.sha256(archive.read_bytes()).hexdigest() != expected:
            raise ValueError('Archive hash mismatch: ' + str(archive))
        destination = (args.downloads / directory).resolve()
        with zipfile.ZipFile(archive) as contents:
            for member in contents.infolist():
                path = PurePosixPath(member.filename)
                if path.is_absolute() or '..' in path.parts or '\\' in member.filename or ':' in member.filename:
                    raise ValueError('Unsafe archive path: ' + member.filename)
                if path.suffix.lower() not in ('.pas', '.inc', '.txt', '.dpk'):
                    continue
                target = destination.joinpath(*path.parts)
                target.relative_to(destination)
                target.parent.mkdir(parents=True, exist_ok=True)
                target.write_bytes(contents.read(member))
        print(filename, expected)


if __name__ == '__main__':
    main()
