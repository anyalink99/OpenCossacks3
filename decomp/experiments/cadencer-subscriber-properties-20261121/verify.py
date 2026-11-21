from pathlib import Path
import argparse
from functools import lru_cache
from pascal_batch import ROOT,PROJECT,base,recipe,verify,read,digest,image_bytes,decode

HERE=Path(__file__).resolve().parent
SLUG='pascal-cadencer-subscriber-properties'
SOURCE=SLUG+'/CadencerProperties.pas'
META=ROOT/'decomp/reference/delphi_metadata.json'
CAD=HERE.parent/'glscene-osw-cadencer-20261121/proof.json'
@lru_cache(maxsize=1)
def evidence():
    meta=read(META)
    assert meta['input_sha256']==base.BASELINE
    accepted=read(CAD)
    pair=next(r for r in accepted['functions'] if r['va']==0x50abac)
    anchor=next(r for r in accepted['functions'] if r['va']==0x885844)
    return meta['classes'],pair,anchor
def bindings(case,ca,c,va,n,entries,layer):
    from runtime_slots import call
    classes,subscriber,fire=evidence()
    cl,=[r for r in classes if r['name']==case['cls']]
    prop,=[p for p in cl['properties'] if p['name']=='Cadencer']
    off=case['offset']
    assert cl['size']==case['instance_size'] and off+4<=cl['size']
    assert prop['type']=='TOSWCadencer' and prop['get']==dict(kind='Field',value=off) and prop['set']==dict(kind='Static',value=va)
    assert int.from_bytes(image_bytes(n,prop['address']+8,4),'little')==va
    assert int.from_bytes(image_bytes(n,prop['address']+4,4),'little')&0xffffff==off
    assert digest(image_bytes(n,fire['va'],fire['size']))==fire['native_sha256']
    known={}
    for at,name in [(19,'UnSubscribe'),(35,'Subscribe')]:
        target=call(n,fire['va']+at)
        sym='glcadencer.tglcadencer.'+name.lower()
        rebuilt,={r['address'] for r in entries if r['segment']==1 and r['symbol'].lower()==sym}
        assert call(c,ca+at)==rebuilt and call(n,va+at)==target
        known[rebuilt]=target
    assert call(n,va+35)==subscriber['va']
    assert image_bytes(n,va+6,3)==bytes([0x8b,0x43,off]) and image_bytes(n,va+26,3)==bytes([0x89,0x43,off])
    return (),(),known,dict(owner=cl['name'],instance_size=cl['size'],rtti=prop['address'],field_offset=off,field_width=4,
                        calls_from_accepted_fire_setter=fire['va'],value_type=prop['type'])
def run(install):
    p=read(PROJECT/'project.json')
    seed,=[l for l in p['pascal_layers'] if l.get('module')=='glscene-osw-cadencer-20261121-01']
    dpr='CadencerPropertyProbe.dpr'
    layer=recipe(seed,SLUG,dpr,[SOURCE,SLUG+'/'+dpr])
    verify(HERE,layer,'CadencerProperties',SOURCE,read(HERE/'cases.json'),bindings,install,(META,CAD))
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--install',action='store_true')
    run(p.parse_args().install)
