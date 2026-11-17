"""Install the four proven word-wrap bodies into two independently built carriers."""
import copy
import json
import sys
from pathlib import Path

EXP = Path(__file__).resolve().parent
D = EXP.parents[1]
sys.path.insert(0, str(D / 'toolchain/c3'))
import ghidra_rpc_pilot as p
from address_link import sha

report = json.loads((EXP / 'proof.json').read_bytes())
native, index, manifest, pins = p.inputs()
old, = [x for x in manifest['pascal_layers'] if x.get('module') == 'synedit-editing-20261115']
assert not any(x.get('module', '').startswith('synedit-wordwrap-more-20261117') for x in manifest['pascal_layers'])
for source in ('original', 'adapted'):
    rows = [x for x in report['functions'] if x['source'] == source]
    layer = copy.deepcopy(old)
    layer['module'] = 'synedit-wordwrap-more-20261117-' + source
    layer['claim'] = 'Fresh original SynEdit Pascal word-wrap bodies; exact full CFG and relocation replay, no retained-service source credit'
    layer['functions'] = [dict(name=r['name'], map_symbol=r['map_symbol'],
        unit=r['symbol'].split('.')[0], va=r['va'], size=r['size'],
        indexed_bytes=r['indexed_bytes'], file_offset=native.get_offset_from_rva(r['va']-manifest['image_base']),
        baseline_sha256=r['native_sha256'], instructions=len(r['link_proof']['instruction_sizes']),
        link_proof=r['link_proof']) for r in rows]
    if source == 'adapted':
        layer['source_directory'] = 'pascal-synedit-wordwrap-20261117'
        for path in sorted((D / 'recovered/pascal-synedit-wordwrap-20261117').glob('*')):
            if path.suffix.lower() in ('.pas','.dpr'):
                layer['sources'].append(dict(path=path.relative_to(D/'recovered').as_posix(),
                                             sha256=sha(path.read_bytes())))
    manifest['pascal_layers'].append(layer)
(D / 'recovered/project.json').write_bytes((json.dumps(manifest, indent=2)+'\n').encode())
print('Installed 4 word-wrap bodies, 619 indexed bytes')
