"""Search within two saved DLLs with blinded MAP-confirmed correspondences."""
from collections import Counter, defaultdict
from hashlib import sha256
import math
import os
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory, mkdtemp
from time import perf_counter

from pe_trial import ROOT, HERE, archive
from library_batch import map_entries
from recovery_map_bounds import MapBounds
from capstone import Cs, CS_ARCH_X86, CS_MODE_32
from capstone.x86_const import X86_OP_IMM


def digest(data):
    return sha256(data).hexdigest()


def collect_image(raw,text,normalize=None):
    pe = archive.load_pe(raw)
    entries = map_entries(text,pe)
    names = defaultdict(set)
    symbols = defaultdict(set)
    for e in entries:
        if e['segment']==1:
            names[e['symbol']].add(e['address'])
            symbols[e['address']].add(e['symbol'])
    index = MapBounds(text,pe,entries)
    units = {s.split('.')[0] for s in names}
    bounds = {}
    for unit in units:
        try:
            bounds.update(index.for_unit(unit))
        except ValueError:
            continue
    decoder = Cs(CS_ARCH_X86,CS_MODE_32)
    decoder.detail = True
    records = {}
    for name,addresses in sorted(names.items()):
        if len(addresses)!=1:
            continue
        address, = addresses
        if address not in bounds or len(symbols[address])!=1:
            continue
        size = bounds[address]['upper_bound']-address
        if not 24<=size<=512:
            continue
        code = pe.get_data(address-pe.OPTIONAL_HEADER.ImageBase,size)
        if len(code)!=size:
            continue
        calls, shape = set(), []
        instructions = list(decoder.disasm(code,address))
        for ins in instructions:
            shape.append(ins.size)
            if ins.mnemonic=='call' and ins.operands and ins.operands[0].type==X86_OP_IMM:
                calls.update(symbols[ins.operands[0].imm])
        content = normalize(pe,address,code,instructions) if normalize else code
        records[name] = dict(address=address,sha256=digest(content),calls=sorted(calls),shape=shape)
    return records


def cohort(ref,query,minimum=5):
    positives = []
    units = Counter()
    for name in sorted(ref.keys() & query.keys()):
        unit = name.split('.')[0]
        if ref[name]['sha256']!=query[name]['sha256'] and units[unit]<4:
            positives.append(name)
            units[unit]+=1
        if len(positives)>=20:
            break
    if len(positives)<minimum:
        raise ValueError('Insufficient non-identical archive correspondences')
    query_hashes = {query[name]['sha256'] for name in positives}
    # Use matching-unit distractors first, then fill from other known functions.
    candidates = [*positives]
    seen = {ref[name]['sha256'] for name in candidates}
    ordered = sorted(ref,key=lambda name:(name.split('.')[0] not in units,name))
    for name in ordered:
        raw = ref[name]['sha256']
        if name not in candidates and raw not in seen and raw not in query_hashes:
            candidates.append(name)
            seen.add(raw)
        if len(candidates)==60:
            break
    references = {f'r{i}':dict(label=n,**ref[n]) for i,n in enumerate(candidates)}
    queries = {f'q{i}':dict(label=n,answer=f'r{i}',**query[n]) for i,n in enumerate(positives)}
    return references,queries


def score(ref,query,paths):
    rows = defaultdict(dict)
    for line in paths.read_text().splitlines():
        q,r,raw = line.split('\t')
        value = float(raw)
        if not math.isfinite(value):
            raise ValueError('Invalid BSim similarity')
        rows[q][r] = value
    report = []
    for key,body in query.items():
        answer = body['answer']
        eligible = {r:v for r,v in ref.items() if v['sha256']!=body['sha256']}
        # Use the bank's name-blinded common-call and instruction-length criteria.
        simple = [(r,1+int(body['shape']==rinfo['shape']),abs(body['address']-rinfo['address']))
                  for r,rinfo in eligible.items() if set(body['calls']) & set(rinfo['calls'])]
        simple_order = [r for r,_,_ in sorted(simple,key=lambda x:(-x[1],x[2],x[0]))]
        sim_order = sorted((r for r in rows[key] if r in eligible),
                           key=lambda r:(-rows[key][r],r))
        def rank(order):
            return 1+order.index(answer) if answer in order else None
        accepted_sim = rows[key].get(answer)
        pessimistic = (sum(rows[key][r]>=accepted_sim for r in sim_order)
                       if accepted_sim is not None else None)
        matches = [dict(symbol=ref[r]['label'], dll_va=hex(ref[r]['address']), similarity=rows[key][r])
                   for r in sim_order[:5]]
        report.append(dict(label=body['label'],query_dll_va=hex(body['address']),
                           baseline_rank=rank(simple_order),bsim_rank=pessimistic,
                           bsim_top5=sim_order[:5],matches=matches,bsim_similarity=accepted_sim,
                           score_ties=(sum(rows[key][r]==accepted_sim for r in sim_order)
                                       if accepted_sim is not None else None)))
    return report,{k:sum(row[k] is not None and row[k]<=5 for row in report)
                   for k in ('baseline_rank','bsim_rank')}


def main(out, candidates=(362,400,48,265,300,302,412,460,25,27,174,4,5), *,
         normalize=None, excluded=(), minimum=5):
    work = Path(mkdtemp(prefix='ghidra-vcl-pilot-',dir=out))
    inputs = ROOT/'.local/canonical-pe-cache-242d3222/artifacts'
    jobs = archive.read(inputs/'jobs.json')
    corpus = []
    seen = set(excluded)
    for number in candidates:
        job = jobs[number]
        if job['image'] in seen:
            continue
        seen.add(job['image'])
        raw = (inputs/(job['image']+'.pe')).read_bytes()
        symbols = (inputs/(job['map']+'.map')).read_bytes()
        if digest(raw)!=job['image'] or digest(symbols)!=job['map']:
            raise ValueError('Unmatched archive image or map')
        records = collect_image(raw,symbols.decode('utf8'),normalize)
        for old_num,old_raw,old in corpus:
            try:
                cohort(old,records,minimum)
            except ValueError:
                continue
            pair = (old_num,number)
            ref_binary,ref,query_binary,query = old_raw,old,raw,records
            break
        else:
            corpus.append((number,raw,records))
            continue
        break
    else:
        raise ValueError('No two archived artifacts with sufficient blind correspondences')
    r,q = cohort(ref,query,minimum)
    files = []
    for name,binary,rows in (('reference.dll',ref_binary,r),('query.dll',query_binary,q)):
        path = work/name
        path.write_bytes(binary)
        files.append(path)
        (work/(name+'.tsv')).write_text(''.join(f"{key}\t{v['address']:08x}\n" for key,v in rows.items()),
                                       encoding='ascii')
    config = archive.read(ROOT/'.local/recovery-config.json')
    ghidra = Path(config['ghidra_install'])
    jdk, = sorted((ROOT/'.local/tools').glob('jdk-21*'))
    env = {**os.environ,'JAVA_HOME':str(jdk),'PATH':str(jdk/'bin')+os.pathsep+os.environ['PATH']}
    headless = ghidra/'support'/'analyzeHeadless.bat'
    if not headless.is_file():
        raise ValueError('Missing local Ghidra headless launcher')
    start = perf_counter()
    # Headless rejects dot-prefixed path components for the Ghidra project itself.
    with TemporaryDirectory(prefix='bsim-project-',dir=ROOT) as project:
        if Path(project).resolve().parent!=ROOT:
            raise ValueError('Unexpected temporary project path')
        command = [str(headless),project,'blind-pilot','-import',*map(str,files),'-noanalysis',
                   '-scriptPath',str(HERE),'-postScript','ArchivedBSim.java',str(work)]
        with (out/'bsim.log').open('wb') as log:
            subprocess.run(command,cwd=work,env=env,stdin=subprocess.DEVNULL,stdout=log,
                           stderr=subprocess.STDOUT,check=True,timeout=180)
    elapsed = perf_counter()-start
    pairs,top = score(r,q,work/'scores.tsv')
    refs = len((work/'reference.dll.vectors').read_text().splitlines())
    queries = len((work/'query.dll.vectors').read_text().splitlines())
    archive.write(out/'bsim.json',dict(schema='bsim-archive-v1', references=len(r),queries=len(q),
                                      reference_vectors=refs,query_vectors=queries,
                                      top5=top,pairs=pairs,setup_and_query_seconds=elapsed,
                                      archive_images=[digest(ref_binary),digest(query_binary)], archive_jobs=pair,
                                      archive_maps=[jobs[n]['map'] for n in pair],
                                      normalization='address operands' if normalize else 'exact bytes'))
    print('BSim',len(q),'queries',top,flush=True)


if __name__=='__main__':
    main(Path(sys.argv[1]).resolve())
