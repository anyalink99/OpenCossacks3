"""Finish evidence for data-batch claims: published physical ownership by the claim's own experiment.

Data batches (fills, typeinfo tails, metadata witnesses, relocation words, literal pools, ...) own physical
bytes through source data routes, not ledger function ranges, so `finish` could only refuse them with
proof_missing.  This module supplies the missing completion path without relaxing anything:

* The evidence is a guarded source inventory directory (inventory v7 or later layout: summary.json,
  physical-ranges.csv, owners.json).  Every input the inventory pinned in summary.json must have exactly the
  pinned bytes in the remote main commit being finished against, and the inventory's binary must be the
  ledger's binary.  An inventory of any other tree is refused (inventory_mismatch).
* The CSV must account for every file byte once, in order, and agree with summary.json's range count.
* Every byte of every claimed VA interval must lie in physical rows whose owner is source data or installed
  Pascal whose evidence/proof source lies in the claim's experiment directory (named in the claim task as
  `(<experiment>)` and present in remote main).  Bytes owned by another experiment, retained original bytes
  and memory-only addresses all refuse (data_proof_missing) with the first offending address.
"""
import csv,hashlib,json,re,subprocess
from pathlib import Path

EXPERIMENT=re.compile(r'\(([a-z0-9][a-z0-9._-]*-\d{8}[a-z0-9-]*)\)')
OWNED=('source_owned_data','installed_pascal')

class DataRefusal(RuntimeError):
    def __init__(self,code,message):self.code=code;super().__init__(message)

def experiment_of(task):
    names=EXPERIMENT.findall(task)
    if len(set(names))!=1:raise DataRefusal('data_experiment_unknown','Claim task must name exactly one experiment as (<name>)')
    return names[0]

def blob_digests(root,base,paths):
    """sha256 of each path's blob at base (None when absent), via one cat-file batch."""
    query=''.join(f'{base}:{p}\n' for p in paths).encode('utf-8')
    out=subprocess.run(['git','cat-file','--batch'],cwd=root,input=query,capture_output=True,check=True).stdout
    result,pos={},0
    for path in paths:
        end=out.index(b'\n',pos);header=out[pos:end].decode('utf-8',errors='replace');pos=end+1
        if header.endswith(' missing'):result[path]=None;continue
        size=int(header.split()[2]);result[path]=hashlib.sha256(out[pos:pos+size]).hexdigest();pos+=size+1
    return result

def load_inventory(root,base,binary_sha256,directory):
    directory=Path(directory)
    summary=json.loads((directory/'summary.json').read_text(encoding='utf-8'))
    pins=summary.get('input_sha256')or{}
    if summary.get('binary_sha256')!=binary_sha256:raise DataRefusal('inventory_mismatch','Inventory binary differs from the accepted ledger binary')
    if not pins:raise DataRefusal('inventory_mismatch','Inventory pins no inputs')
    actual=blob_digests(root,base,sorted(pins))
    changed=[p for p in sorted(pins)if actual[p]!=pins[p]]
    if changed:raise DataRefusal('inventory_mismatch',f'Inventory is not of remote main {base[:12]}: {len(changed)} pinned inputs differ, first {changed[0]}')
    owners=json.loads((directory/'owners.json').read_text(encoding='utf-8'))
    rows=[];expected=0
    with open(directory/'physical-ranges.csv',encoding='utf-8',newline='')as handle:
        for row in csv.DictReader(handle):
            start,end,size=int(row['file_start'],16),int(row['file_end'],16),int(row['bytes'])
            if start!=expected or end-start!=size or size<=0:raise DataRefusal('inventory_mismatch','Physical ranges do not tile the file at offset '+hex(expected))
            expected=end;rows.append(row)
    if expected!=summary.get('file_bytes')or len(rows)!=summary.get('physical_ranges'):
        raise DataRefusal('inventory_mismatch','Physical ranges disagree with the inventory summary')
    spans=[]
    for row in rows:
        if not row['va_start']:continue
        lo=int(row['va_start'],16);spans.append((lo,lo+int(row['bytes']),row))
    spans.sort(key=lambda s:s[0])
    return spans,owners

def owner_sources(owner):
    values=[owner.get('evidence'),owner.get('source'),owner.get('source_directory'),*(owner.get('proof_sources')or[])]
    return [v for v in values if isinstance(v,str)]

def check_claim(row,spans,owners,experiment):
    """Every claimed byte must be physical and owned by `experiment`; returns the byte count."""
    prefix='decomp/experiments/'+experiment+'/'
    starts=[s[0]for s in spans];import bisect
    total=0
    for target in row['targets']:
        for lo,hi in target['ranges']:
            at=lo
            while at<hi:
                i=bisect.bisect_right(starts,at)-1
                if i<0 or not spans[i][0]<=at<spans[i][1]:raise DataRefusal('data_proof_missing',f'{at:08X} has no physical file byte')
                span_lo,span_hi,phys=spans[i]
                owner=owners[int(phys['owner_id'])]
                if phys['source_availability']not in OWNED or owner.get('kind')not in OWNED:
                    raise DataRefusal('data_proof_missing',f'{at:08X} is not source-owned in remote main ({phys["source_availability"]})')
                if not any(v.startswith(prefix)for v in owner_sources(owner)):
                    raise DataRefusal('data_proof_missing',f'{at:08X} is owned by another source ({next(iter(owner_sources(owner)),"unnamed")}), not {experiment}')
                step=min(hi,span_hi)-at;total+=step;at+=step
    return total

def verify(root,base,accepted,row,directory,inventory_cache=None):
    if not row['targets']:raise DataRefusal('validation_required','Resource-only claims complete through guarded publish, or are explicitly released')
    experiment=experiment_of(row['task'])
    if not blob_digests(root,base,[f'decomp/experiments/{experiment}/proof.json'])[f'decomp/experiments/{experiment}/proof.json']:
        raise DataRefusal('data_proof_missing',f'{experiment}/proof.json is absent from remote main')
    key=(str(directory),base)
    if inventory_cache is not None and key in inventory_cache:spans,owners=inventory_cache[key]
    else:
        spans,owners=load_inventory(root,base,accepted['binary_sha256'],directory)
        if inventory_cache is not None:inventory_cache[key]=(spans,owners)
    return {'experiment':experiment,'bytes':check_claim(row,spans,owners,experiment)}
