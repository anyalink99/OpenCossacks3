"""Record public distribution discovery responses without executing downloaded code."""
import concurrent.futures
import hashlib
import json
from pathlib import Path
import subprocess
import sys
from urllib.parse import urlencode

ROOT = Path(__file__).resolve().parents[3]
OUT = Path(__file__).resolve().parent
LOCAL = ROOT / '.local/paxcompiler-survey-20261117'
sys.stdout.reconfigure(errors='backslashreplace')


def sha(data):
    return hashlib.sha256(data).hexdigest()


def save(name, value):
    (OUT / name).write_bytes((json.dumps(value, indent=2) + '\n').encode())


def request(item):
    label, url = item
    target = LOCAL / (label + '.response')
    result = subprocess.run(['curl.exe', '-L', '-sS', '--max-time', '45', '-A', 'CossacksRecoveryResearch/1.0',
                             '-w', '%{http_code}\n%{url_effective}', '-o', str(target), url], capture_output=True, timeout=50)
    data = target.read_bytes() if target.exists() else b''
    return {'label': label, 'url': url, 'exit_code': result.returncode,
            'http': result.stdout.decode(errors='replace'), 'error': result.stderr.decode(errors='replace'),
            'bytes': len(data), 'sha256': sha(data), 'local': str(target.relative_to(ROOT))}


if __name__ == '__main__':
    LOCAL.mkdir(parents=True, exist_ok=True)
    queries = [
        ('official', 'https://www.paxcompiler.com/'),
        ('torry-d7', 'https://torry.net/download/vcl/vcltools/scripts/paxcompd7.zip'),
        ('torry-demo', 'https://torry.net/download/vcl/vcltools/scripts/paxtester.zip'),
        ('github-repositories', 'https://api.github.com/search/repositories?q=paxcompiler&per_page=100'),
        ('wayback-urls', 'https://web.archive.org/cdx/search/cdx?' + urlencode({'url': 'paxcompiler.com/', 'matchType': 'domain', 'output': 'json', 'filter': 'statuscode:200', 'collapse': 'urlkey', 'fl': 'timestamp,original,mimetype,digest,length'})),
        ('wayback-d7', 'https://web.archive.org/cdx/search/cdx?' + urlencode({'url': 'www.paxcompiler.com/paxcomp_d7.zip', 'output': 'json', 'filter': 'statuscode:200', 'collapse': 'digest', 'fl': 'timestamp,original,mimetype,digest,length'})),
        ('handyarchive', 'https://www.handyarchive.com/Development/Components-Libraries/33909-paxCompiler.html'),
    ]
    rows = []
    with concurrent.futures.ThreadPoolExecutor(max_workers=4) as pool:
        for row in pool.map(request, queries):
            rows.append(row)
            print(row['label'], row['http'], row['bytes'], row['error'][:100], flush=True)
            save('discovery.json', {'requests': rows})
