"""Verify the published renderer setters and both class-specific manager-list calls."""
from pathlib import Path
import argparse,sys
from functools import lru_cache
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent/'cadencer-subscriber-properties-20261121'))
from pascal_batch import ROOT,PROJECT,base,recipe,verify,read,digest,image_bytes,decode
from runtime_slots import call

SLUG='pascal-effect-renderer-subscriptions'
SOURCE=SLUG+'/EffectRenderers.pas'
META=ROOT/'decomp/reference/delphi_metadata.json'

@lru_cache(maxsize=1)
def metadata():
    doc=read(META)
    assert doc['input_sha256']==base.BASELINE
    return {r['name']:r for r in doc['classes']}

@lru_cache(maxsize=1)
def accepted():
    proj=read(PROJECT/'project.json')
    ledger={r['va'] for r in read(ROOT/'recovery/accepted.json')['functions']}
    return {f['va']:f for l in (proj['pascal'],*proj['pascal_layers']) for f in l['functions'] if f['va'] in ledger}

def bound(case,ca,c,va,n,entries,layer):
    def label(sym):
        a,={r['address'] for r in entries if r['segment']==1 and r['symbol'].casefold()==sym.casefold()}
        return a
    meta=metadata()
    cls=meta[case['cls']]
    rclass=meta[case['renderer']]
    prop,=[p for p in cls['properties'] if p['name']=='Renderer']
    setter=case['manager'];field=case['field']
    assert cls['size']==case['instance_size'] and rclass['size']==case['renderer_size'] and rclass['size']>=164
    assert prop['type']==rclass['name'] and prop['get']==dict(kind='Field',value=field) and prop['set']==dict(kind='Static',value=setter)
    assert int.from_bytes(image_bytes(n,prop['address']+4,4),'little')&0xffffff==field
    assert int.from_bytes(image_bytes(n,prop['address']+8,4),'little')==setter
    prefix=cls['name'][1:]
    set_c=label('EffectRenderers.Set'+prefix+'Renderer')
    mapping={}
    for offset,name,target in [(19,'Unregister',case['remove']),(35,'Register',case['add'])]:
        helper=label('EffectRenderers.'+name+prefix)
        assert call(n,setter+offset)==target and call(c,set_c+offset)==helper
        mapping[helper]=target
    assert image_bytes(n,case['remove'],6)==bytes.fromhex('8b80a0000000')
    particle=case['list']=='TList'
    if particle:
        bindings=[('Classes.TList.Add',0x424ba4,'Classes','TList.Add'),('Classes.TList.Remove',0x424eec,'Classes','TList.Remove')]
    else:
        bindings=[('PersistentClasses.TPersistentObjectList.Add',0x89dd90,'StorageList','TStorageList.Add'),
                  ('PersistentClasses.TPersistentObjectList.Remove',0x89e038,'StorageList','TStorageList.Remove')]
    for name,a,unit,method in bindings:
        f=accepted()[a]
        assert f['unit'].lower()==unit.lower() and f['name'].lower().endswith(method.lower())
        assert digest(image_bytes(n,a,f['size']))==f['baseline_sha256']
        mapping[label(name)]=a
    if not particle:
        remove=label(bindings[1][0])
        idx=label('PersistentClasses.TPersistentObjectList.IndexOf')
        def first_call(pe,start):
            dis=base.engine.capstone.Cs(base.engine.capstone.CS_ARCH_X86,base.engine.capstone.CS_MODE_32)
            ins=next(i for i in dis.disasm(image_bytes(pe,start,30),start) if i.mnemonic=='call')
            return call(pe,ins.address)
        assert first_call(n,0x89e038)==0x89df38 and first_call(c,remove)==idx
        mapping[idx]=0x89df38
    return (),(),mapping,dict(receiver=cls['name'],renderer=rclass['name'],rtti=prop['address'],property_offset=field,
          renderer_list_offset=160,list_type=case['list'],native_setter=setter,register=case['add'],unregister=case['remove'])

def run(install):
    p=read(PROJECT/'project.json')
    seed,=[l for l in p['pascal_layers'] if l.get('module')=='glscene-osw-cadencer-20261121-01']
    dpr='EffectRendererProbe.dpr'
    layer=recipe(seed,SLUG,dpr,[SOURCE,SLUG+'/'+dpr])
    verify(HERE,layer,'EffectRenderers',SOURCE,read(HERE/'cases.json'),bound,install,(META,))
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--install',action='store_true')
    run(p.parse_args().install)
