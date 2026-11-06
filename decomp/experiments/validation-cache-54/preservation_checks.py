"""Real protected-input mutations in an owned historical Git snapshot."""
import json
from . import backend,engine,reference

def run():
 out=reference.snapshot();namespace=dict(engine.preservation.__globals__);namespace['ROOT']=out
 preserve=backend.clone(engine.preservation,namespace);control=preserve();cases=[]
 manifest=json.loads((out/'decomp/recovered/project.json').read_bytes())
 source=manifest['pascal_layers'][-1]['sources'][0]['path']
 for label,rel in [('source','decomp/recovered/'+source),('metadata','decomp/experiments/model-formats-53/classes.json'),('proof','decomp/experiments/model-formats-53/proof.json'),('checker','decomp/toolchain/c3/address_link.py'),('index','decomp/reference/native_ranges.json')]:
  path=out/rel;data=path.read_bytes()
  try:
   path.write_bytes(data+b' ')
   try:preserve()
   except (ValueError,AssertionError):cases.append(label)
   else:raise AssertionError('Protected input mutation accepted: '+label)
  finally:path.write_bytes(data)
  if preserve()!=control:raise AssertionError('Restored preservation control differs')
 for label,rel in [('installed manifest','decomp/recovered/project.json'),('accepted interval','recovery/accepted.json'),('historical verifier','recovery/accepted.json')]:
  path=out/rel;data=path.read_bytes();changed=json.loads(data)
  if label=='installed manifest':changed['pascal_layers'][0]['functions'][0]['size']+=1
  elif label=='accepted interval':changed['functions'][0]['ranges'][0][1]+=1
  else:changed['experiment_verifiers'][next(iter(changed['experiment_verifiers']))]='fabricated.py'
  try:
   path.write_text(json.dumps(changed),encoding='utf8')
   try:preserve()
   except (ValueError,AssertionError):cases.append(label)
   else:raise AssertionError('Protected contract mutation accepted: '+label)
  finally:path.write_bytes(data)
  if preserve()!=control:raise AssertionError('Restored contract control differs')
 return dict(passed=True,cases=cases,positive_controls=1+len(cases),original_files_modified=False)
