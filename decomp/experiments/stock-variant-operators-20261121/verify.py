"""Retain stock Variant operations through public entry points and prove each native owner."""
import argparse
from collections import defaultdict
from functools import lru_cache
from pathlib import Path
import sys
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent/'cadencer-subscriber-properties-20261121'))
from pascal_batch import ROOT,PROJECT,base,read,digest,recipe,verify,image_bytes
from recovery_scan_anchors import mask
from recovery_scan_inputs import names_and_bounds
from recovery_scan_strategies import load
from runtime_slots import call

SLUG='pascal-stock-variant-operators'
SOURCE=base.SOURCE.as_posix()
prior=HERE.parent/'fast-script-98af'
numeric=HERE.parent/'variants-any-numeric-and-copy-20261120/proof.json'
cache={}

def setup(c,n,entries):
    hashes={}
    nm=names_and_bounds()[0]
    ids={**nm,**{'c3stock'+k:v for k,v in nm.items() if k.startswith('variants.')}}
    known=base.engine.unique_bindings(entries,ids)
    mapped=defaultdict(set)
    for r in entries:
        if r['segment']==1: mapped[r['symbol'].lower()].add(r['address'])
    native_ledger={r['va'] for r in read(ROOT/'recovery/accepted.json')['functions']}
    anchors={}
    for path in [prior/'proof.json',numeric]:
        for r in read(path)['functions']:
            if r['va'] not in native_ledger: continue
            if r['va'] not in (0x4207c4,0x41973c,0x419854,0x41bd30):continue
            method=r['symbol'].split('.',1)[1].lower()
            size=r['size'];va=r['va']
            assert digest(image_bytes(n,va,size))==r['native_sha256']
            hits=[]
            for ca in mapped['c3stockvariants.'+method]:
                try:
                    if mask(c,ca,size)==mask(n,va,size):hits.append(ca)
                except ValueError: pass
            assert len(hits)==1,(method,hits)
            ca,=hits;known[ca]=va;anchors[method]=[ca,va]
            if va==0x41bd30:
                fields=[q for q in r['patches'] if q['native_target']==0x41bde0]
                assert len(fields)==1
                off=fields[0]['offset']-1
                rebuilt=call(c,ca+off);orig=call(n,va+off)
                assert mapped['c3stockvariants._vartodouble']=={rebuilt} and orig==0x41bde0
                known[rebuilt]=orig;anchors['_vartodouble']=[rebuilt,orig]
    def imports(pe):
        return {imp.address:(lib.dll.decode().lower(),imp.name.decode()) for lib in pe.DIRECTORY_ENTRY_IMPORT for imp in lib.imports if imp.name}
    ini,=mapped['varutils.initializevarutils']
    slots,ole=load('fast-script-98af/native_abi.py').ole_slots(c,n,{'VarUtils.InitializeVarUtils':ini},imports(c),imports(n))
    for ca,(va,name) in slots.items():
        if name=='VarNeg':
            from recovery_scan_strategies import slot
            cs,=mapped['c3stockvariants.negateviaos']; ns,=nm['variants.negateviaos']
            pairs=[]
            for pe,start,target in ((c,cs,ca),(n,ns,va)):
                assert image_bytes(pe,start+5,1)==bytes.fromhex('a1') and image_bytes(pe,start+10,4)==bytes.fromhex('8b00ffd0')
                alias=slot(pe,start+6)
                assert slot(pe,alias)==target
                pairs.append(alias)
            known[ca]=va;known[pairs[0]]=pairs[1];anchors['VarUtils.VarNeg']=[ca,va];anchors['VarNeg variable references']=pairs
    return ids,known,anchors

def bindings(case,ca,c,va,n,entries,layer):
    if not cache:cache['data']=setup(c,n,entries)
    ids,known,anchors=cache['data']
    method=case['method']
    idr='variants.'+(('@'+method[1:]) if method.startswith('_') else method).lower()
    assert ids[idr]=={va}
    return (),(),known,dict(idr=idr,native_owner=va,validated_anchors=anchors)

def run(install):
    current=read(PROJECT/'project.json')
    seed,=[l for l in current['pascal_layers'] if l.get('module')=='remainder-seven-20261121']
    dpr='VariantOperationProbe.dpr';src=(PROJECT/SOURCE).read_bytes()
    assert src==base.STOCK.read_bytes().replace(b'unit Variants;',b'unit C3StockVariants;',1)
    layer=recipe(seed,SLUG,dpr,[SLUG+'/'+dpr])
    verify(HERE,layer,'C3StockVariants',SOURCE,read(HERE/'cases.json'),bindings,install,
           (base.STOCK,prior/'proof.json',prior/'native_abi.py',numeric,ROOT/'tools/recovery_scan_anchors.py'))
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--install',action='store_true')
    run(p.parse_args().install)
