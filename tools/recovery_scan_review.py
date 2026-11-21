"""Route rejected candidates to their relevant Delphi-specific witness."""
from collections import Counter
from functools import lru_cache
from bisect import bisect_right
import re
import recovery_scan_engine as engine
import recovery_scan_strategies as st
from recovery_scan_inputs import PROJECT
from recovery_scan_profiles import Profiles,switch

class Review:
    def __init__(self,image,text,entries,item):
        self.c=image
        self.n=engine.NATIVE
        self.names=engine.COMMON['names']
        self.entries=entries
        self.item=item
        self.bounds=engine.MapBounds(text,image,entries)
        self.methods=lru_cache(maxsize=32)(self.bounds.for_unit)
        self.lines=engine.line_tables(text,image)
        self.bindings=engine.unique_bindings(entries,self.names)
        self.profiles=Profiles(image,self.n,entries,self.bindings)
        self.vmt=lru_cache(maxsize=128)(self.class_check)
        self.life=lru_cache(maxsize=128)(lambda unit,ca,va:st.lifecycle_pair(image,self.n,entries,self.names,unit,ca,va))
        self.ctors=lru_cache(maxsize=256)(lambda ca,ct,va,nt:st.constructor_witness(image,self.n,entries,self.names,ca,ct,va,nt))
    def class_check(self,unit,ca):
        parts=self.methods(unit)[ca]['name'].split('.')
        if len(parts)!=2 or parts[1].lower()!='destroy': return None
        c=st.destructor(self.c,parts[0])
        n=st.destructor(self.n,parts[0])
        if not c or not n or c['destroy']!=ca: return None
        return dict(compiled=c,native=n,slot=-4)
    def reject_class(self,candidate):
        name,ca,_,va,_=candidate
        if not name.endswith('.destroy'): return None
        unit=name.split('.')[0]
        try: view=self.vmt(unit,ca)
        except (KeyError,ValueError,IndexError): return None
        if view and (view['native']['destroy']!=va or view['compiled']['chain']!=view['native']['chain']):
            return dict(symbol=name,compiled=ca,va=va,seed=self.item['seed'],carrier=self.item['key'],
                    status='deferred',reason='Different Delphi destructor slot or class layout',vmt=view)
    def early_lexical(self, candidate):
        name,ca,top,va,_=candidate
        unit,method=name.split('.',1)
        path=self.item['units'][unit]
        _,declarations=engine.source(PROJECT/path,self.item['source_hashes'][path])
        lines={n for pos,n in self.lines[unit] if ca<=pos<top}
        alternatives=[d for d in declarations.get(method,()) if any(d['first_line']<=n<d['end_line'] for n in lines)]
        # A complete shorter extent can only remove MAP lines. Reject only when
        # every remaining declaration is excluded independently of that extent.
        reason=None
        if not alternatives: reason='MAP does not identify one full declaration and lexical parent'
        elif all(engine.declarations.SCAFFOLD.fullmatch(d['body'].strip()) for d in alternatives):
            reason='Empty or constant scaffold'
        if reason:
            return dict(symbol=name,compiled=ca,va=va,seed=self.item['seed'],carrier=self.item['key'],
                        status='deferred',reason=reason,lexical_candidates=[
                            dict(signature=d['declaration'],parent=d['parent']) for d in alternatives])
    def review(self,row):
        name=row['symbol']
        va,ca=row['va'],row['compiled']
        unit,method=name.split('.',1)
        upper=self.methods(unit)[ca]['upper_bound']
        owners=engine.COMMON['owners']
        starts=engine.COMMON['starts']
        j=bisect_right(starts,va)
        nt=owners.get(va) or (starts[j] if j<len(starts) else va)
        if row.get('extents'):
            sizes=row['extents']
            row['first_different_block']=st.first_difference(self.c,ca,sizes['compiled'],self.n,va,sizes['native'])
            for label,image,at,top in (('compiled',self.c,ca,upper),('native',self.n,va,nt)):
                size=sizes[label]
                last=[i.address for i in engine.decode(engine.image_bytes(image,at,size),at) if i.mnemonic.startswith('ret')]
                sizes[label+'_boundary']=dict(last_return=max(last,default=None),end=at+size,next_bound=top,
                    following=engine.image_bytes(image,at+size,min(8,max(0,top-at-size))).hex())
        if method in ('initialization','finalization'):
            if method=='finalization':
                evidence=self.life(unit,ca,va)
                row['lifecycle']=evidence
                if evidence.get('status')=='paired_unit_counter':
                    known=self.bindings.copy()
                    cc=evidence['compiled']['cell']
                    nc=evidence['native']['cell']
                    if cc in known and known[cc]!=nc: raise ValueError('Conflicting lifecycle counter identity')
                    known[cc]=nc
                    handlers=tuple(c for c,n in known.items() if n==0x404d1c)
                    try:
                        code,_=engine.bounded_body(self.c,ca,upper,profile='recovery',finally_handlers=handlers)
                        raw,_=engine.bounded_body(self.n,va,nt,profile='recovery',finally_handlers=(0x404d1c,) if handlers else ())
                        engine.prove_body(code,ca,self.c,raw,va,self.n,known,finally_handlers=(0x404d1c,) if handlers else ())
                        row['counter_trial']='operands matched; source and ownership still required'
                    except ValueError as exc:
                        row['counter_trial']=str(exc)
            row['route']='unit_startup_table'
        decl=row.get('declaration') or {}
        if decl.get('parent'):
            row['nested_frame']=dict(lexical_parent=decl['parent'],lines=decl.get('map_lines'),
                compiled=st.frame_accesses(self.c,ca,row['size']),native=st.frame_accesses(self.n,va,row['size']))
        if row.get('first_refusals'):
            row['route']='cfg'
            for fail in row['first_refusals']:
                op=fail.get('instruction')
                if not op: continue
                if method.endswith('.create') and op[1:3]==['pop','dword ptr fs:[0]']:
                    row['route']='constructor_frame'
                    row['constructor_graphs']=self.ctors(ca,upper,va,nt)
                    break
                if op[1]=='jmp' and fail['error']=='graph_indirect_control_flow':
                    row['route']='jump_table'
                    graphs=[]
                    for side,at,top in ((0,ca,upper),(1,va,nt)):
                        result=self.profiles.bounds(switch,side,at,top)
                        graphs.append(result[1]['tables'] if result else None)
                    row['switch_tables']=graphs
                    break
        if name.count('.')>=1 and row.get('reason','').startswith('MAP does not') and method not in ('initialization','finalization'):
            path=self.item['units'][unit]
            _,decls=engine.source(PROJECT/path,self.item['source_hashes'][path])
            refs={n for pos,n in self.lines[unit] if ca<=pos<upper}
            row['lexical_candidates']=[dict(signature=d['declaration'],parent=d['parent'],lines=sorted(
                n for n in refs if d['first_line']<=n<d['end_line'])) for d in decls.get(method,())]
