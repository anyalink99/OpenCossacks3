"""Index observed x86 operands and Delphi metadata for the pinned Cossacks image."""
import argparse
from collections import Counter
from concurrent.futures import ProcessPoolExecutor
import hashlib
import json
import os
from pathlib import Path
import sqlite3
import struct
import subprocess
import time

import capstone as cs
from capstone.x86_const import X86_OP_IMM, X86_OP_MEM, X86_OP_REG
import pefile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
REF = ROOT / 'decomp/reference'
IMAGE = ROOT / 'decomp/game/cossacks.exe'
INDEX = REF / 'native_index_v2.json'
META = REF / 'delphi_metadata.json'
LEDGER = ROOT / 'recovery/accepted.json'
PIN = '1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040'
SCHEMA = """
CREATE TABLE function(va INTEGER PRIMARY KEY, status TEXT, extent_kind TEXT, decoded INTEGER, span_bytes INTEGER);
CREATE TABLE span(owner INTEGER,start INTEGER,end INTEGER);
CREATE TABLE label(owner INTEGER,name TEXT);
CREATE TABLE operand(owner INTEGER,site INTEGER,kind TEXT,target INTEGER,base TEXT,idx TEXT,disp INTEGER,width INTEGER,access INTEGER);
CREATE TABLE abi(owner INTEGER,site INTEGER,kind TEXT,value TEXT);
CREATE TABLE class(vmt INTEGER PRIMARY KEY,name TEXT,parent INTEGER,instance_bytes INTEGER);
CREATE TABLE vslot(vmt INTEGER,offset INTEGER,target INTEGER);
CREATE TABLE field(vmt INTEGER,offset INTEGER,name TEXT,type TEXT);
CREATE TABLE provenance(key TEXT PRIMARY KEY,value TEXT);
"""
def read(path):
    return json.loads(path.read_bytes())

def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def init_worker():
    global DEC, DATA, BASE, LIMIT, CODE
    pe = pefile.PE(str(IMAGE), fast_load=True)
    BASE = pe.OPTIONAL_HEADER.ImageBase
    LIMIT = BASE + pe.OPTIONAL_HEADER.SizeOfImage
    DATA = pe.get_memory_mapped_image()
    CODE = [(BASE+s.VirtualAddress, BASE+s.VirtualAddress+min(s.SizeOfRawData,s.Misc_VirtualSize))
            for s in pe.sections if s.Characteristics & 0x20000000]
    DEC = cs.Cs(cs.CS_ARCH_X86, cs.CS_MODE_32)
    DEC.detail = True

def inspect_batch(rows):
    functions, edges, abi = [], [], []
    for va, status, kind, spans in rows:
        decoded = total = 0
        for lo, hi in spans:
            total += hi-lo
            if not any(left <= lo < hi <= right for left,right in CODE):
                continue
            entry_block = lo == va
            written = set()
            for ins in DEC.disasm(DATA[lo-BASE:hi-BASE], lo):
                decoded += ins.size
                ops = ins.operands
                flow = ins.group(cs.CS_GRP_CALL) or ins.group(cs.CS_GRP_JUMP)
                if entry_block:
                    reads,writes = ins.regs_access()
                    for reg in reads:
                        name = ins.reg_name(reg)
                        if name in ('eax','edx','ecx') and name not in written:
                            abi.append((va,ins.address,'entry_register_read',name))
                            written.add(name)
                    # Any partial write invalidates the incoming full-register observation thereafter.
                    for reg in writes:
                        name = ins.reg_name(reg)
                        for full,aliases in (('eax',('eax','ax','al','ah')),('ecx',('ecx','cx','cl','ch')),('edx',('edx','dx','dl','dh'))):
                            if name in aliases:
                                written.add(full)
                    entry_block = not (flow or ins.group(cs.CS_GRP_RET) or ins.group(cs.CS_GRP_INT))
                if ins.group(cs.CS_GRP_RET):
                    abi.append((va,ins.address,'ret_stack_bytes',str(ops[0].imm if ops else 0)))
                for op in ops:
                    target = base = idx = disp = None
                    if op.type == X86_OP_IMM:
                        target = op.imm & 0xffffffff
                        if flow:
                            tag = 'call' if ins.group(cs.CS_GRP_CALL) else 'jump'
                        elif BASE <= target < LIMIT:
                            tag = 'image_immediate_candidate'
                        else:
                            continue
                    elif op.type == X86_OP_MEM:
                        base,idx = ins.reg_name(op.mem.base),ins.reg_name(op.mem.index)
                        disp = op.mem.disp
                        if flow:
                            tag = 'indirect_call' if ins.group(cs.CS_GRP_CALL) else 'indirect_jump'
                        else:
                            tag = 'address_expression' if ins.mnemonic == 'lea' else 'memory'
                        if op.mem.segment:
                            base = f'{ins.reg_name(op.mem.segment)}:{base or ""}'
                        if not base and BASE <= (disp & 0xffffffff) < LIMIT:
                            target = disp & 0xffffffff
                    elif flow and op.type == X86_OP_REG:
                        tag = 'indirect_call' if ins.group(cs.CS_GRP_CALL) else 'indirect_jump'
                        base = ins.reg_name(op.reg)
                    else:
                        continue
                    edges.append((va,ins.address,tag,target,base,idx,disp,op.size,op.access))
        functions.append((va,status,kind,decoded,total))
    return os.getpid(), functions, edges, abi

def build(out, workers):
    root_hash = sha(IMAGE)
    if root_hash != PIN or read(META)['input_sha256'] != PIN or read(LEDGER)['binary_sha256'] != PIN:
        raise ValueError('Native baseline mismatch')
    if out.exists():
        raise FileExistsError(out)
    temp = out.with_suffix('.building')
    if temp.exists():
        raise FileExistsError(temp)
    out.parent.mkdir(parents=True,exist_ok=True)
    con = sqlite3.connect(temp)
    con.executescript(SCHEMA)
    records = {r['va']:r for r in read(INDEX)['rows']}
    owners = {r['va']:r['ranges'] for r in read(LEDGER)['functions']}
    jobs = []
    for va in sorted(records.keys() | owners.keys()):
        r = records.get(va,{})
        ranges = [(x['start'],x['end']) for x in r.get('ranges',[])]
        kind = 'index_owner'
        if va in owners:
            ranges, kind = owners[va], 'ledger'
        elif not ranges:
            ranges, kind = r.get('candidate_ranges',[]), 'candidate'
        jobs.append((va,r.get('ownership_status','ledger_only'),kind,ranges))
        con.executemany('insert into span values(?,?,?)',((va,a,b) for a,b in ranges))
        con.executemany('insert into label values(?,?)',((va,n) for n in r.get('names',[])))
    meta = read(META)
    pe = pefile.PE(str(IMAGE),fast_load=True)
    raw = pe.get_memory_mapped_image()
    invalid_slots = 0
    for c in meta['classes']:
        vmt = c['vmt']
        con.execute('insert into class values(?,?,?,?)',(vmt,c['name'],c['parent'],c['size']))
        for slot in c['virtual_methods']:
            offset = vmt + slot['offset'] - meta['image_base']
            if not 0 <= offset <= len(raw)-4 or struct.unpack_from('<I',raw,offset)[0] != slot['address']:
                invalid_slots += 1
                continue
            con.execute('insert into vslot values(?,?,?)',(vmt,slot['offset'],slot['address']))
        con.executemany('insert into field values(?,?,?,?)',((vmt,f['offset'],f['name'],f['type']) for f in c['fields']))
    con.executemany('insert into label values(?,?)',((e['address'],e['name']) for e in meta['entrypoints'] if e.get('name')))
    chunks = [jobs[i:i+160] for i in range(0,len(jobs),160)]
    start = time.monotonic()
    pids = Counter()
    done = 0
    with ProcessPoolExecutor(max_workers=workers,initializer=init_worker) as pool:
        for pid,functions,edges,abi in pool.map(inspect_batch,chunks):
            con.executemany('insert into function values(?,?,?,?,?)',functions)
            con.executemany('insert into operand values(?,?,?,?,?,?,?,?,?)',edges)
            con.executemany('insert into abi values(?,?,?,?)',abi)
            done += len(functions)
            pids[pid] += len(functions)
            if done%3200 == 0 or done == len(jobs):
                print(f'{done}/{len(jobs)} owners, {time.monotonic()-start:.1f}s',flush=True)
    con.executescript("""
    CREATE INDEX incoming ON operand(target,owner);
    CREATE INDEX outgoing ON operand(owner,site);
    CREATE INDEX entry_abi ON abi(owner);
    CREATE INDEX names ON label(owner);
    CREATE INDEX slot_target ON vslot(target);
    CREATE INDEX class_slots ON vslot(vmt,offset);
    CREATE INDEX fields ON field(vmt,offset);
    """)
    provenance = {str(p.relative_to(ROOT)):sha(p) for p in (IMAGE,INDEX,META,LEDGER,Path(__file__).resolve())}
    provenance.update(capstone=cs.__version__,pefile=pefile.__version__,base=subprocess.check_output(['git','rev-parse','HEAD'],cwd=ROOT,text=True).strip())
    con.executemany('insert into provenance values(?,?)',provenance.items())
    summary = {t:con.execute('select count(*) from '+t).fetchone()[0] for t in ('function','operand','abi','class','vslot','field')}
    summary.update(invalid_slots=invalid_slots,worker_rows=sorted(pids.values()),seconds=round(time.monotonic()-start,2),provenance=provenance)
    summary['partial_decodes'] = con.execute('select count(*) from function where decoded < span_bytes').fetchone()[0]
    if con.execute('pragma integrity_check').fetchone()[0] != 'ok':
        raise ValueError('SQLite integrity check failed')
    con.commit()
    con.close()
    temp.replace(out)
    out.with_suffix('.json').write_text(json.dumps(summary,indent=2)+'\n')
    print(json.dumps(summary,sort_keys=True),flush=True)

if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--out',type=Path,required=True)
    parser.add_argument('--workers',type=int,default=2)
    args = parser.parse_args()
    build(args.out,args.workers)
