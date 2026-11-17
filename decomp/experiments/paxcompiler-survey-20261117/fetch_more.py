"""Continue bounded acquisition after observed dead/redirected distribution links."""
import concurrent.futures
import json
import subprocess
from discover import LOCAL, OUT, request, save

queries = [
    ('official-http', 'http://www.paxcompiler.com/'),
    ('official-d7-http', 'http://www.paxcompiler.com/paxcomp_d7.zip'),
    ('github-pax', 'https://api.github.com/repos/cmx8818/PaxCompiler_4.2_D29'),
    ('github-pax-tree', 'https://api.github.com/repos/cmx8818/PaxCompiler_4.2_D29/git/trees/master?recursive=1'),
    ('available-2010', 'https://archive.org/wayback/available?url=www.paxcompiler.com/paxcomp_d7.zip&timestamp=20100101'),
    ('available-2012', 'https://archive.org/wayback/available?url=www.paxcompiler.com/paxcomp_d7.zip&timestamp=20120101'),
    ('available-2014', 'https://archive.org/wayback/available?url=www.paxcompiler.com/paxcomp_d7.zip&timestamp=20140101'),
    ('available-home', 'https://archive.org/wayback/available?url=www.paxcompiler.com/&timestamp=20140101'),
]
rows = []
with concurrent.futures.ThreadPoolExecutor(max_workers=3) as pool:
    for row in pool.map(request, queries):
        rows.append(row)
        print(row['label'], row['http'], row['bytes'], row['error'][:100], flush=True)
        save('discovery-extra.json', {'requests': rows})
repo = LOCAL / 'paxcompiler-git'
if not repo.exists():
    subprocess.run(['git', 'clone', '--bare', 'https://github.com/cmx8818/PaxCompiler_4.2_D29.git', str(repo)], check=True)
print('Git repository acquired', flush=True)
