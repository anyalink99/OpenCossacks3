"""Install five proven original SynEdit bodies in one source carrier."""
import copy
import json
import sys
from pathlib import Path

EXP = Path(__file__).resolve().parent
D = EXP.parents[1]
sys.path.insert(0, str(D / 'toolchain/c3'))
import ghidra_rpc_pilot as p

report = json.loads((EXP / 'proof.json').read_bytes())
native, index, manifest, pins = p.inputs()
old, = [x for x in manifest['pascal_layers'] if x.get('module') == 'synedit-editing-20261115']
assert not any(x.get('module', '').startswith('synedit-wordwrap-more-20261117') for x in manifest['pascal_layers'])
assert len(report['functions']) == 5 and report['indexed_bytes'] == 735
assert all(r['source'] == 'original' for r in report['functions'])
layer = copy.deepcopy(old)
layer['module'] = 'synedit-wordwrap-more-20261117-original'
layer['claim'] = 'Five original SynEdit Pascal methods; full CFG and exact relocation replay'
layer['functions'] = [dict(name=r['name'], map_symbol=r['map_symbol'],
        unit=r['symbol'].split('.')[0], va=r['va'], size=r['size'],
        indexed_bytes=r['indexed_bytes'], file_offset=native.get_offset_from_rva(r['va']-manifest['image_base']),
        baseline_sha256=r['native_sha256'], instructions=len(r['link_proof']['instruction_sizes']),
        link_proof=r['link_proof']) for r in report['functions']]
manifest['pascal_layers'].append(layer)
(D / 'recovered/project.json').write_bytes((json.dumps(manifest, indent=2)+'\n').encode())
print('Installed 5 original SynEdit bodies, 735 indexed bytes')
