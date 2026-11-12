"""Reuse the unchanged sector94 metadata checker for both context views."""
def bind(b,c,n,names,bindings):
 contracts=b.load('_terrain96_existing_sector_contracts',b.D/'experiments/sector-geometry-94/sector_contracts.py')
 evidence=contracts.bind(b,c,n,names,bindings)
 u=lambda pe,v:int.from_bytes(b.image_bytes(pe,v,4),'little')
 slots=[]
 for cl in ['TBuildPreparation96','TBuildContext94']:
  cv,=b.base.meta.vmts(c,cl);init=u(c,cv-64)
  slots.append({u(c,init+14+i*8):u(c,init+10+i*8)for i in range(u(c,init+6))})
 assert slots[0]==slots[1]and set(slots[0])=={0x1b8,0x1c0},slots
 return dict(existing_sector_contracts=evidence,aliased_managed_slots=[0x1b8,0x1c0])
