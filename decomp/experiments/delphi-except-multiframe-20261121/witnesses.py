"""Reproduce exact stock runtime and independently sourced address witnesses."""
from collections import defaultdict
import json

from address_link import relocation_types
from runtime_slots import slot

RUNTIME_NAMES={'finally':'system.@handlefinally','any':'system.@handleanyexception',
               'typed':'system.@handleonexception','done':'system.@doneexcept','raise':'system.@raiseagain'}
NATIVE_RUNTIMES={'finally':0x404d1c,'any':0x404a68,'typed':0x404b94,'done':0x404dd0,'raise':0x404d7c}


def recover(v, helper, c, native, text, index, stock, idr, accepted_by, installed, d, allowed_parents):
    exp=v.D/'experiments'
    nt=NATIVE_RUNTIMES
    runtime_names=RUNTIME_NAMES
    old_prior=v.load('_paired_historical_caller',exp/'delphi-editor-marks-and-socket-lists-20261121/witnesses.py')
    vf=v.load('_paired_message_tables',exp/'delphi-vcl-drawing-and-window-finally-20261121/witnesses.py')
    runtime=v.load('_pinned_delphi_runtime',exp/'save-replay-01/runtime_identity.py')
    gl=v.load('_initialized_vcl_globals',exp/'official-vcl-142/object_globals.py')
    meta=json.loads((v.D/'reference/delphi_metadata.json').read_bytes())
    helper.require(meta['input_sha256']==v.sha(native.__data__),'Different native class inventory')
    kmeta=defaultdict(list)
    for q in meta['classes']:
        kmeta[q['name'].casefold()].append(q)
    entries=v.s.base.b.b.b.map_entries(text,c)
    mapped,_=helper.symbols(entries)
    c_runtime={key:next(iter(mapped[1,lab])) for key,lab in runtime_names.items() if len(mapped[1,lab])==1}
    _,_,runtime_abi=runtime.verify(c,native,entries)
    runtime_spans=[]
    for role in ('finally','typed','raise'):
      ca=c_runtime[role]
      na=nt[role]
      bound=min(q['address'] for q in entries if q['segment']==1 and q['address']>ca)
      code=v.image_bytes(c,ca,bound-ca)
      base=v.image_bytes(native,na,len(code))
      a=runtime.normalized(c,code,ca);b=runtime.normalized(native,base,na)
      assert a==b,(role,len(code))
      if role=='typed':
        table_read=bytes.fromhex('8b4a048b59058d7109')
        invoke=bytes.fromhex('ff6304')
        for marker in (table_read,invoke):
          assert code.count(marker)==base.count(marker)==1 and code.index(marker)==base.index(marker)
      runtime_spans.append(dict(role=role,address=na,size=len(code),native_sha256=v.sha(base),compiled_sha256=v.sha(code)))
    labels=defaultdict(set)
    for q in entries: labels[q['address']].add((q['segment'],q['symbol']))
    try:
      obj,report=gl.pin(c,native,{r['symbol']:r['address'] for r in entries
                                if mapped[r['segment'],r['symbol'].casefold()]=={r['address']}},index,v.s)
    except (AssertionError,ValueError,KeyError):
      obj,report={},[]
    pairs=defaultdict(dict)
    for ca,na in obj.items():
      proof=next((q for q in report if ca==q['compiled_va'] or ca in q['compiled_cells']),None)
      if proof:
        pairs[ca][na]=dict(kind='exact_vcl_initialized_object_storage',symbol=proof['symbol'],
                           native_initializer_sha256=proof['native_initializer_sha256'])
    for key,ca in c_runtime.items():
      pairs[ca][nt[key]]=dict(kind='exact_delphi_exception_runtime',role=key)
    imports=helper.import_thunks(c),helper.import_thunks(native)
    rcs,rns=relocation_types(c),relocation_types(native)
    needs={(a['target'],b['target']) for row in d for a,b in zip(row['compiled_fields'],row['native_fields'])
           if a['relative'] and not row['va']<=b['target']<row['va']+row['size']}
    needs.update((row['compiled_va'],row['va']) for row in d)
    for va in allowed_parents:
      parent=installed[va]
      if va not in accepted_by or accepted_by[va]['ranges']!=[[va,va+parent['size']]]:continue
      name=parent.get('map_symbol') or parent['unit']+'.'+parent['name']
      if len(mapped[1,name.casefold()])!=1:continue
      pc,=mapped[1,name.casefold()]
      try:
        pb=v.image_bytes(native,va,parent['size'])
        if v.sha(pb)!=parent['baseline_sha256']:continue
        fields=old_prior.paired_fields(v,c,native,pc,va,parent['size'])
      except (ValueError,KeyError):continue
      if (pc,va) in needs:
        pairs[pc][va]=dict(kind='exact_installed_map_owned_body',parent=va,symbol=name,native_sha256=parent['baseline_sha256'])
      for off,(a,b) in fields.items():
        if (a.target,b.target) in needs and a.relative and b.relative and a.kind==b.kind=='relative_branch':
          if v.image_bytes(c,pc+off-1,1)==v.image_bytes(native,va+off-1,1)==b'\xe8':
            pairs[a.target][b.target]=dict(kind='exact_installed_direct_call',parent=va,operand=off,
                                           parent_native_sha256=parent['baseline_sha256'],symbol=name)
    classes={}
    def typed(a,b):
      pa,pb=(a.target,b.target)
      for indirection in (0,1):
        try:
          cbase=v.s.ptr(c,pa) if indirection else pa+76
          nbase=v.s.ptr(native,pb) if indirection else pb+76
          if indirection and (rcs.get(pa)!=3 or rns.get(pb)!=3):continue
          if rcs.get(cbase-76)!=3 or rns.get(nbase-76)!=3:continue
          chain=old_prior.class_chain(v,c,cbase)
          if not chain or chain!=old_prior.class_chain(v,native,nbase):continue
          if not any(q['vmt']==nbase and q['size']==chain[0][1] for q in kmeta[chain[0][0].casefold()]):continue
          return dict(kind='paired_delphi_class_cell',class_chain=chain,compiled_vmt=cbase,native_vmt=nbase,
                      indirection=indirection)
        except (ValueError,KeyError,IndexError):continue
      return None
    def peer(a,b):
        if len(pairs[a.target])==1 and b.target in pairs[a.target]:return pairs[a.target][b.target]
        if a.relative:
          ci,ni=(f(at) for f,at in zip(imports,(a.target,b.target)))
          if ci and ci==ni:return dict(kind='same_import_thunk',library=ci[0].decode(),symbol=ci[1].decode())
          shared=[label for seg,label in labels[a.target] if seg==1 and mapped[seg,label.casefold()]=={a.target}
                  and idr[label.casefold()]=={b.target}]
          if shared:return dict(kind='unique_paired_code_labels',symbols=sorted(shared))
          if any(row['address'].casefold()==hex(b.target) and (1,row['symbol']) in labels[a.target]
                 and mapped[1,row['symbol'].casefold()]=={a.target} for row in stock['matches']+stock['identities']):
            return dict(kind='exact_pinned_stock_label')
        else:
          out=typed(a,b)
          if out:return out
        return None
    def owning(va,ca,label):
      if idr[label]=={va}:
        return dict(kind='unique_compiled_and_native_symbol',symbol=label)
      cls=label.split('.')[-2]
      for q in kmeta[cls]:
        try:
          cv,nv=classes.setdefault(cls,v.s.class_identity(c,native,q['name']))
          if q['vmt']!=nv or v.s.ptr(c,cv-40)!=q['size']:continue
          for vmt in q['virtual_methods']:
            k=vmt['offset']
            if vmt['address']==va and slot(c,cv+k)==ca and slot(native,nv+k)==va and rcs.get(cv+k)==rns.get(nv+k)==3:
              return dict(kind='paired_class_virtual_slot',class_name=q['name'],offset=k,compiled_vmt=cv,native_vmt=nv)
          if any(m['address']==va for m in q.get('dynamic_methods',[])):
            ld,rd=vf.messages(v,c,cv),vf.messages(v,native,nv)
            sel=[k for k,p in rd.items() if p==va and ld.get(k)==ca]
            if len(sel)==1 and any(m['index']==sel[0] and m['address']==va for m in q['dynamic_methods']):
              return dict(kind='paired_class_message_slot',class_name=q['name'],message=sel[0],compiled_vmt=cv,native_vmt=nv)
        except (ValueError,KeyError,IndexError):continue
      if b:=pairs[ca].get(va):
        if len(pairs[ca])==1 and b['kind']=='exact_installed_direct_call':
          return b
      return None
    return entries, mapped, c_runtime, runtime_abi+runtime_spans, peer, owning
