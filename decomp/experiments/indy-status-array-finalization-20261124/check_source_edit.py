"""Verify the tenth status changes both compiler-generated counts in an isolated DLL."""
from pathlib import Path
from tempfile import TemporaryDirectory
import json,sys
ROOT = Path(__file__).resolve().parents[3]
sys.path[:0] = [str(ROOT / directory) for directory in
                ('tools', 'decomp/toolchain/c3', 'decomp/experiments/save-replay-38')]
import carrier_compile
from recovery_carriers import RECOVERED,EXCLUDED,digest
from recovery_scan_engine import map_entries
from address_link import image_bytes
from d7_unit_lifecycle import select_table
config=next(row for row in json.loads((RECOVERED/'project.json').read_bytes())['pascal_layers'] if row.get('module')=='network-indy-20261115')
with TemporaryDirectory(prefix='indy-edit-',dir=ROOT/'.local') as directory:
 home=Path(directory).resolve()
 cfg={k:v for k,v in config.items() if k not in EXCLUDED}
 cfg['sources']=[]
 for row in config['sources']:
  path=row['path']; src=RECOVERED/path; assert digest(src)==row['sha256'];raw=src.read_bytes()
  if src.name.casefold()=='idcomponent.pas':
   assert raw.count(b'ftpAborted);')==raw.count(b'RSStatusText);')==1
   raw=raw.replace(b'ftpAborted);',b'ftpAborted, ftpExtra);').replace(b'RSStatusText);',b'RSStatusText, RSStatusText);')
  dst=home/path;dst.parent.mkdir(parents=True,exist_ok=True);dst.write_bytes(raw)
  cfg['sources'].append(dict(path=path,sha256=digest(dst)))
 for k in ('compiler','library_directory'):cfg[k]=str((RECOVERED/cfg[k]).resolve())
 for k in ('compiler_support','libraries'):cfg[k]=[dict(q,path=str((RECOVERED/q['path']).resolve())) for q in cfg[k]]
 image=carrier_compile.compile_pascal(home,cfg);mp,=home.rglob('*.map')
 entries=map_entries(mp.read_text(encoding='latin1'),image)
 ini,={e['address'] for e in entries if e['symbol'].casefold()=='idcomponent.idcomponent' and e['segment']==1}
 _,table=select_table(image,[ini]);(_,fini),=[pair for pair in table if pair[0]==ini]
 ptr=int.from_bytes(image_bytes(image,ini+10,4),'little')
 assert int.from_bytes(image_bytes(image,ptr,4),'little')==10
 assert image_bytes(image,fini+30,5)==bytes.fromhex('b90a000000')
 print('One source-only status added: initializer resource count and finalizer element count both changed from 9 to 10.')
