"""Acquire public historic Pascal Script sources and author/project metadata."""
import concurrent.futures
import hashlib
import json
from pathlib import Path
import subprocess
import sys
from urllib.parse import urlencode

ROOT = Path(__file__).resolve().parents[3]
OUT = Path(__file__).resolve().parent
LOCAL = ROOT / '.local/pascal-script-lineage-20261117'
sys.stdout.reconfigure(errors='backslashreplace')


def sha(data):
    return hashlib.sha256(data).hexdigest()


def save(name, obj):
    (OUT / name).write_bytes((json.dumps(obj, indent=2) + '\n').encode())


def fetch(item):
    label, url = item
    target = LOCAL / (label + '.response')
    result = subprocess.run(['curl.exe', '-sSL', '--max-time', '50', '-w', '%{http_code}\n%{url_effective}',
                             '-o', str(target), url], capture_output=True, timeout=55)
    raw = target.read_bytes() if target.exists() else b''
    return {'label': label, 'url': url, 'exit_code': result.returncode, 'http': result.stdout.decode(errors='replace'),
            'error': result.stderr.decode(errors='replace'), 'local': target.relative_to(ROOT).as_posix(),
            'bytes': len(raw), 'sha256': sha(raw)}


def main():
    LOCAL.mkdir(parents=True, exist_ok=True)
    queries = [('official-history', 'https://www.remobjects.com/ps'),
               ('antp-sources', 'https://antp.be/software/moviecatalog/sources'),
               ('ucla-ifps', 'https://www.physics.ucla.edu/cms/mey/ZACH_FINAL/ifps/'),
               ('ucla-history', 'https://www.physics.ucla.edu/cms/mey/ZACH_FINAL/ifps/history.txt'),
               ('author-cdx', 'https://web.archive.org/cdx/search/cdx?' + urlencode([
                   ('url', 'carlo-kok.com/'), ('matchType', 'domain'), ('output', 'json'),
                   ('filter', 'statuscode:200'), ('filter', 'original:.*\\.(zip|rar)'),
                   ('collapse', 'digest'), ('fl', 'timestamp,original,mimetype,digest,length')])),
               ('innerfuse-repos', 'https://api.github.com/search/repositories?q=innerfuse&per_page=100')]
    results = []
    with concurrent.futures.ThreadPoolExecutor(max_workers=3) as pool:
        for row in pool.map(fetch, queries):
            results.append(row)
            save('acquisition.json', {'requests': results})
            print(row['label'], row['http'], row['bytes'], row['error'][:100], flush=True)
    repo = LOCAL / 'remobjects.git'
    if not repo.exists():
        subprocess.run(['git', 'clone', '--bare', 'https://github.com/remobjects/pascalscript.git', str(repo)], check=True)
    print('Full exposed RemObjects history cloned', flush=True)


if __name__ == '__main__':
    main()
