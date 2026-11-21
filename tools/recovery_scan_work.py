"""Authenticated screening cache; the installer independently recompiles every new body."""
from collections import Counter
from functools import lru_cache
import json
from pathlib import Path
import sqlite3
from time import monotonic
from types import FunctionType

import recovery_scan_engine as engine
from recovery_scan_review import Review
from recovery_scan_pe_cache import cached_carrier
from address_link import Field,image_bytes,has_relocation
from recovery_scan_inputs import digest,fingerprint

def instruction(i):
    return [i.address,i.mnemonic,i.op_str,bytes(i.bytes).hex()]

def failure(exc):
    tb=exc.__traceback__
    while tb and tb.tb_frame.f_code is not engine.bounded_body.__code__:
        tb=tb.tb_next
    local=tb.tb_frame.f_locals if tb else {}
    at=local.get('at')
    ins=local.get('ins')
    neighbors=[instruction(i) for a,i in sorted(local.get('visited',{}).items())
               if at is not None and at-16<=a<=at+12]
    return dict(error=str(exc),site=at,instruction=instruction(ins) if ins and ins.address==at else None,near=neighbors)

class WorkCache:
    def __init__(self,common):
        from recovery_scan import atomic_json
        self.atomic_json=atomic_json
        directory=Path(common['work_cache'])
        directory.mkdir(parents=True,exist_ok=True)
        self.db=sqlite3.connect(directory/'graphs.sqlite',timeout=30)
        self.db.execute('CREATE TABLE IF NOT EXISTS graph(key TEXT PRIMARY KEY,value TEXT NOT NULL,hash TEXT NOT NULL)')
        self.db.execute('CREATE TABLE IF NOT EXISTS carrier(key TEXT PRIMARY KEY,payload BLOB,checksum TEXT)')
        self.scope=common['checker_context']
        self.hashes={id(engine.NATIVE):engine.BASELINE}
        self.peers={}
        self.counters=Counter()
        self.per_body={}
        self.carriers={}
        self.line_tables=lru_cache(maxsize=3)(engine.line_tables)
        self.pending={}
        self.leaves={}
        # The original function and the original checker globals remain available
        # to independent verifiers. Only these worker-local inputs are memoized.
        self.run=FunctionType(engine.run_carrier.__code__,dict(vars(engine),read_carrier=self.carrier,
                              line_tables=self.line_tables,bounded_body=self.bound),engine.run_carrier.__name__)
    def carrier(self,item):
        key=item['key']
        if key not in self.carriers:
            if len(self.carriers)>=3:
                old=self.carriers.pop(next(iter(self.carriers)))
                self.hashes.pop(id(old[0]),None)
            image,text,entries=cached_carrier(self.db,self.scope,item,self.counters)
            self.hashes[id(image)]=item['dll_hash']
            self.carriers[key]=image,text,entries
        return self.carriers[key]
    def bound(self,pe,address,upper,profile='recovery',finally_handlers=()):
        key=fingerprint((self.scope,self.hashes[id(pe)],address,upper,profile,list(finally_handlers)))
        # Across different DLLs share only complete position-independent leaf
        # shapes with no literals, flow targets, image operands, or relocations.
        leaf=None
        if 0<upper-address<=48 and not has_relocation(pe,address,upper-address):
            leaf=image_bytes(pe,address,upper-address)
            if leaf in self.leaves:
                self.counters['leaf_reuse']+=1
                size=self.leaves[leaf]
                self.per_body[id(pe),address]=dict(size=size)
                return leaf[:size],[]
        record=self.pending.get(key)
        if record is None:
            saved=self.db.execute('SELECT value,hash FROM graph WHERE key=?',(key,)).fetchone()
            if saved:
                if fingerprint((key,saved[0]))!=saved[1]: raise RuntimeError('Damaged CFG cache')
                record=json.loads(saved[0])
                self.counters['persistent_cfg_hits']+=1
        else:
            self.counters['local_cfg_hits']+=1
        if record is None:
            self.counters['fresh_cfg']+=1
            try:
                code,fields=engine.bounded_body(pe,address,upper,profile=profile,finally_handlers=finally_handlers)
                record=dict(size=len(code),sha=digest(code),fields=[vars(f) for f in fields])
                if leaf and not fields:
                    ops=engine.decode(code,address)
                    if (ops[-1].mnemonic=='ret' and ops[-1].size==1 and
                        all(i.mnemonic in ('mov','inc','dec','xor','test','cmp','and','or','not','neg','nop') and
                            all(op.type==engine.capstone.x86.X86_OP_REG or (op.type==engine.capstone.x86.X86_OP_MEM and
                                op.mem.base and not op.mem.segment and abs(op.mem.disp)<4096) for op in i.operands) for i in ops[:-1])):
                        self.leaves[leaf]=len(code)
            except engine.LinkFailure as exc:
                record=failure(exc)
            self.pending[key]=record
        self.per_body[id(pe),address]=record
        if 'error' in record:
            raise engine.LinkFailure(record['error'])
        code=image_bytes(pe,address,record['size'])
        if digest(code)!=record['sha']: raise RuntimeError('CFG body changed')
        return code,[Field(**f) for f in record['fields']]
    def flush(self):
        values=[]
        for key,record in self.pending.items():
            value=json.dumps(record,separators=(',',':'))
            values.append((key,value,fingerprint((key,value))))
        with self.db: self.db.executemany('INSERT OR IGNORE INTO graph VALUES(?,?,?)',values)
        self.pending.clear()

CACHE=None
def init(common):
    global CACHE
    engine.init_worker(common)
    CACHE=WorkCache(common)

def run(item,candidates,minimum,anchors=()):
    import recovery_scan as scanner
    begin=monotonic()
    cache=CACHE
    cache.counters.clear()
    cache.per_body.clear()
    image,text,entries=cache.carrier(item)
    review=Review(image,text,entries,item)
    incoming=[]
    rejected=[]
    for candidate in candidates:
        veto=review.reject_class(candidate)
        if veto: rejected.append(veto)
        else: incoming.append(candidate)
    cache.counters['vmt_rejections']=len(rejected)
    witnesses={}
    for a in anchors: witnesses.setdefault((a['symbol'],a['ca'],a['va']),[]).append(a)
    def key(r): return r[0],r[1],r[3]
    anchored=[r for r in incoming if not r[4] and key(r) in witnesses]
    ordinary=[r for r in incoming if r[4] or key(r) not in witnesses]
    rows=scanner.run_trials(item,ordinary,minimum,runner=cache.run) if ordinary else []
    if anchored:
        remaining=[]
        for candidate in anchored:
            veto=review.early_lexical(candidate)
            if veto:
                veto['anchor_witnesses']=witnesses[key(candidate)]
                rows.append(veto)
                cache.counters['early_source_rejections']+=1
            else: remaining.append(candidate)
        for row in scanner.run_trials(item,remaining,1,runner=cache.run) if remaining else ():
            row['anchor_witnesses']=witnesses[row['symbol'],row['compiled'],row['va']]
            rows.append(row)
    rows.extend(rejected)
    for row in rows:
        if row['status']=='ready': continue
        records=[cache.per_body.get((id(pe),row[k])) for pe,k in ((image,'compiled'),(engine.NATIVE,'va'))]
        problems=[dict(side=s,**r) for s,r in zip(('compiled','native'),records) if r and 'error' in r]
        if problems: row['first_refusals']=problems
        if 'size or ownership' in row.get('reason','').lower() and all(r and 'size' in r for r in records):
            a,b=[r['size'] for r in records]
            row['extents']=dict(compiled=a,native=b,overlap=engine.conflicting_owner(row['va'],row['va']+b))
        try:
            review.review(row)
        except (ValueError,IndexError,KeyError) as exc:
            row['witness_refusal']=str(exc)
    cache.flush()
    return rows,dict(cache.counters,worker_s=monotonic()-begin)
