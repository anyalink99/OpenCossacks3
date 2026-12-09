"""Finish evidence for data-batch claims: published physical ownership by the claim's own experiment.

Data batches (fills, typeinfo tails, metadata witnesses, relocation words, literal pools, ...) own physical
bytes through source data routes, not ledger function ranges, so `finish` could only refuse them with
proof_missing.  This module supplies the missing completion path without relaxing anything:

* The evidence is a guarded source inventory directory produced by `recovery.py data-inventory`: the
  inventory script runs in this clean checkout whose HEAD is remote main, and provenance.json records that
  commit, the script and the sha256 of every output (the inventory also pins untracked local inputs such
  as the binary and DCUs, and a derived ledger, so its own pins cannot be compared with Git blobs).
  Finishing requires provenance of the remote main being finished against, unchanged outputs and the
  ledger's binary; any other inventory is refused (inventory_mismatch).
* The CSV must account for every file byte once, in order, and agree with summary.json's range count.
* Every byte of every claimed VA interval must lie in physical rows whose owner is source data or installed
  Pascal whose evidence/proof source lies in the claim's experiment directory (named in the claim task as
  `(<experiment>)` and present in remote main).  Bytes owned by another experiment, retained original bytes
  and memory-only addresses all refuse (data_proof_missing) with the first offending address.
"""
import bisect,csv,hashlib,json,re,subprocess,sys
from pathlib import Path

EXPERIMENT=re.compile(r'\(([a-z0-9][a-z0-9._-]*-\d{8}[a-z0-9-]*)\)')
OWNED=('source_owned_data','installed_pascal')

class DataRefusal(RuntimeError):
    def __init__(self,code,message):self.code=code;super().__init__(message)

def experiment_of(task):
    names=EXPERIMENT.findall(task)
    if len(set(names))!=1:raise DataRefusal('data_experiment_unknown','Claim task must name exactly one experiment as (<name>)')
    return names[0]

# guarded inventory v10 (route 19, Q-PUB-4): it runs v9/v8/v7 unchanged from their pinned bytes and is the one that counts
# trees with revisions recorded after an absorption (v7 refuses them: initialized-globals-2 'Changed input')
INVENTORY='decomp/experiments/source-inventory-v10-20261208/inventory.py'
OUTPUTS=('summary.json','physical-ranges.csv','owners.json')

def file_digest(path):
    h=hashlib.sha256()
    with open(path,'rb')as handle:
        for chunk in iter(lambda:handle.read(1<<20),b''):h.update(chunk)
    return h.hexdigest()

def blob_exists(root,base,path):
    return subprocess.run(['git','cat-file','-e',f'{base}:{path}'],cwd=root,capture_output=True).returncode==0

def produce(repo,output,script=INVENTORY,python=sys.executable):
    """Run the inventory on this clean checkout of remote main and record provenance of its outputs."""
    def state():
        base,_=repo.fetch()
        if repo.dirty():raise DataRefusal('dirty_worktree','Data inventory needs a clean checkout')
        if repo.rev()!=base:raise DataRefusal('stale_base','Data inventory needs HEAD == remote main')
        return base
    base=state()
    if not blob_exists(repo.root,base,script):raise DataRefusal('inventory_missing',script+' is absent from remote main')
    output=Path(output).resolve();output.mkdir(parents=True,exist_ok=False)
    run=subprocess.run([python,script,'--output',str(output)],cwd=repo.root,capture_output=True,text=True)
    if run.returncode:raise DataRefusal('inventory_failed',(run.stderr or run.stdout)[-2000:])
    if state()!=base:raise DataRefusal('stale_base','Remote main moved during the inventory')
    provenance={'schema':1,'main':base,'script':script,'outputs':{name:file_digest(output/name)for name in OUTPUTS}}
    (output/'provenance.json').write_text(json.dumps(provenance,indent=1)+'\n',encoding='utf-8')
    return provenance

def load_inventory(root,base,binary_sha256,directory):
    directory=Path(directory)
    try:provenance=json.loads((directory/'provenance.json').read_text(encoding='utf-8'))
    except FileNotFoundError:raise DataRefusal('inventory_mismatch','Inventory has no provenance; produce it with recovery.py data-inventory')
    if provenance.get('main')!=base:raise DataRefusal('inventory_mismatch',f'Inventory is not of remote main {base[:12]}')
    if provenance.get('script')!=INVENTORY:raise DataRefusal('inventory_mismatch','Inventory was produced by another script')
    for name in OUTPUTS:
        if (provenance.get('outputs')or{}).get(name)!=file_digest(directory/name):raise DataRefusal('inventory_mismatch',name+' changed after the inventory')
    summary=json.loads((directory/'summary.json').read_text(encoding='utf-8'))
    if summary.get('binary_sha256')!=binary_sha256:raise DataRefusal('inventory_mismatch','Inventory binary differs from the accepted ledger binary')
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
    starts=[s[0]for s in spans]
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
    if not blob_exists(root,base,f'decomp/experiments/{experiment}/proof.json'):
        raise DataRefusal('data_proof_missing',f'{experiment}/proof.json is absent from remote main')
    key=(str(directory),base)
    if inventory_cache is not None and key in inventory_cache:spans,owners=inventory_cache[key]
    else:
        spans,owners=load_inventory(root,base,accepted['binary_sha256'],directory)
        if inventory_cache is not None:inventory_cache[key]=(spans,owners)
    return {'experiment':experiment,'bytes':check_claim(row,spans,owners,experiment)}
