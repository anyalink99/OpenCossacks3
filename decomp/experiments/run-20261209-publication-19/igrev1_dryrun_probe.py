"""Dry-run probe of Q-PUB-5 (evidence for igrev1-dryrun.txt): the witness replay of initialized-globals-revision-1 with recorded vs full-inventory owners; FIXOWN=1 corrects plan.OWN_PROOF."""
import sys, json, importlib.util, tempfile
from pathlib import Path
sys.argv=['verify.py']; sys.path.insert(0,'decomp/experiments/initialized-globals-revision-1-20261207')
p='decomp/experiments/initialized-globals-revision-1-20261207/verify.py'
spec=importlib.util.spec_from_file_location('igv',p); v=importlib.util.module_from_spec(spec); spec.loader.exec_module(v)
physical, plan, read = v.physical, v.plan, v.read
import os
if os.environ.get('FIXOWN'): plan.OWN_PROOF='decomp/experiments/initialized-globals-revision-1-20261207/proof.json'
inv=sys.argv_inv if hasattr(sys,'argv_inv') else 'C:/Temp/integ15/inv-pack-10'
current=json.loads(read('decomp/recovered/project.json'))
installed=any(c['source'].startswith(physical.PREFIX) for c in current['chunks'])
base=physical.prior_manifest(read,current) if installed else current
prior,_=physical.without_superseded(read,base)
exp=physical.EXP
layers=json.loads(read(exp+'layers.json')); pairings=json.loads(read(exp+'pairings.json')); placements=json.loads(read(exp+'placements.json'))
inst=plan.layers(prior)
native=plan.dsc.Image(read('decomp/game/cossacks.exe'))
scratch=Path(tempfile.mkdtemp(prefix='v',dir='C:/Temp'))
images={k:plan.compile_layer(layers[k],scratch) for k in sorted(layers)}
nrel=plan.dt.relocations(native)
rec=plan.recorded_owners(placements,pairings)
r1,p1=plan.replay(native,inst,pairings,images,rec,nrel)
full=plan.inventory_owners(inv)
print('recorded subset', set(rec.rows)<=set(full.rows))
r2,p2=plan.replay(native,inst,pairings,images,full,nrel)
for k in sorted(set(p1.cells)|set(p2.cells)):
    if p1.cells.get(k)!=p2.cells.get(k) or p1.via.get(k)!=p2.via.get(k):
        print('PLACE',k,p1.cells.get(k),p1.via.get(k),'|',p2.cells.get(k),p2.via.get(k))
print('records', sorted('%08x'%c for c in set(r1)^set(r2)))
