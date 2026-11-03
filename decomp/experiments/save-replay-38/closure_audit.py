"""Reproducible bounded save/replay frontier audit; never asserts global closure.

Seeds are explicit installed serialization methods, including table-aware CFGs.
Direct named boundaries and unresolved virtual calls are reported separately;
stock code and merely named native facades never become recovered source.
"""
import argparse,collections,json,re,sys
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path.insert(0,str(D/'toolchain/c3'))
import ghidra_rpc_pilot as p
from address_link import decode,image_bytes,sha
from capstone.x86_const import X86_OP_IMM
import epoch

def run(snapshot_rows=None,snapshot_bindings=None):
 n,index,_,pins=p.inputs()
 snapshot=snapshot_rows is not None
 if snapshot:
  import copy
  manifest=copy.deepcopy(epoch.historical('decomp/recovered/project.json'))
  ledger=copy.deepcopy(epoch.historical('recovery/accepted.json'))
  for q in snapshot_rows:ledger['functions'].append({'va':q['va'],'ranges':[[q['va'],q['va']+q['size']]]})
  fresh=[]
  for q in snapshot_rows:
   proof={'instruction_sizes':q['instruction_sizes']}
   if q.get('cfg_profile')=='d7-guarded-dense-case-v1':proof['native_case_shape']=q['native_graph']
   fresh.append({'va':q['va'],'name':q['name'],'map_symbol':q['map_symbol'],'size':q['size'],'baseline_sha256':q['native_sha256'],'link_proof':proof})
  manifest['pascal_layers'].append({'module':'save-replay-38-closure','functions':fresh})
  reports=list(epoch.historical_proofs().values())+[{'binding_names':snapshot_bindings}]
  old=epoch.historical('decomp/experiments/save-replay-37/remaining-scope.json')
 else:
  manifest=json.loads((D/'recovered/project.json').read_bytes());ledger=json.loads((ROOT/'recovery/accepted.json').read_bytes())
  reports=[json.loads(f.read_bytes())for f in sorted((D/'experiments').glob('*/proof.json'))]
  old=json.loads((EXP.parent/'save-replay-37/remaining-scope.json').read_bytes())
 accepted={q['va']for q in ledger['functions']};intervals=[r for q in ledger['functions']for r in q['ranges']]
 candidates={int(q['va'],16):q for q in old if q['disposition']=='source_candidate'}
 names=collections.defaultdict(set)
 for report in reports:
  for name,va in report.get('binding_names',{}).items():names[va].add(name)
 lib=json.loads((D/'reference/library_matches.json').read_bytes());stock={int(q['address'],16)for q in lib['matches']+lib['identities']}
 roots=[];direct=[];dynamic=[];tables=0
 for layer in manifest['pascal_layers']:
  module=layer.get('module','')or''
  if not module.startswith(('save-replay-','object-graph-')):continue
  for row in layer['functions']:
   symbol=row.get('map_symbol',row['name']);method=symbol.rsplit('.',1)[-1]
   if not re.match(r'(?i)(load|save|read|write)',method):continue
   roots.append({'va':row['va'],'symbol':symbol,'module':module,'size':row['size']})
   raw=image_bytes(n,row['va'],row['size']);assert sha(raw)==row['baseline_sha256']
   proof=row['link_proof'];shape=proof.get('native_case_shape')
   if shape:
    tables+=1;instructions=[]
    for off,size in shape['instructions']:
     one=decode(raw[off:off+size],row['va']+off);assert len(one)==1 and one[0].size==size;instructions+=one
    covered={i for off,size in shape['instructions']for i in range(off,off+size)}
    for table in shape['tables']:covered.update(range(table['offset'],table['offset']+4*table['count']))
    assert covered==set(range(row['size']))
   else:
    instructions=decode(raw,row['va']);assert [q.size for q in instructions]==proof['instruction_sizes']
   for q in instructions:
    if q.mnemonic!='call':continue
    site={'caller':row['va'],'caller_symbol':symbol,'site':q.address,'bytes':bytes(q.bytes).hex()}
    if len(q.operands)==1 and q.operands[0].type==X86_OP_IMM:
     va=q.operands[0].imm&0xffffffff
     kind='accepted_source_entry'if va in accepted else'accepted_code_interval'if any(a<=va<b for a,b in intervals)else'known_tail_candidate'if va in candidates else'stock_catalog_boundary'if va in stock else'named_stock_boundary'if any(x.startswith(('System.','Classes.','SysUtils.','Variants.'))for x in names[va])else'retained_named_native'if names[va]else'unclassified_native'
     direct.append(site|{'target':va,'kind':kind,'known_names':sorted(names[va])})
    else:dynamic.append(site|{'operand':q.op_str,'status':'receiver/VMT dispatch requires explicit target ownership review'})
 frontier=collections.defaultdict(list)
 for call in direct:
  if call['kind']in ['retained_named_native','unclassified_native']:frontier[call['target']].append(call['site'])
 serializers=[]
 for va,sites in sorted(frontier.items()):
  if not any(re.search(r'\.(Load|Save|Read|Write)',name)for name in names[va]):continue
  chunks=index['ranges'].get(str(va),{}).get('chunks',[])
  serializers.append({'va':va,'known_names':sorted(names[va]),'sites':sites,'indexed_chunks':chunks,'indexed_bytes':sum(x['end']-x['start']for x in chunks),'index_inventory_sha256':sha(b''.join(image_bytes(n,x['start'],x['end']-x['start'])for x in chunks)),'source_credit':False,'status':'retained direct serialization boundary; format ownership and complete bounds still require analysis'})
 pending=[q for va,q in candidates.items()if va not in accepted]
 result={'scope_epoch':'save-replay-38'if snapshot else'live','baseline_git_commit':epoch.HISTORICAL if snapshot else None,'status':'not_complete','binary_sha256':ledger['binary_sha256'],'index_sha256':ledger['index_sha256'],'seed_contract':'Installed save-replay/object-graph layer methods whose names start Load/Save/Read/Write. This is a declared seed set, not an exhaustive definition of every game format.','roots':roots,'decoded_roots':len(roots),'table_aware_roots':tables,'undecoded_roots':0,'direct_calls':direct,'direct_counts':dict(collections.Counter(q['kind']for q in direct)),'dynamic_calls':dynamic,'unclassified_direct_targets':len({q['target']for q in direct if q['kind']=='unclassified_native'}),'retained_direct_serializers':serializers,'retained_direct_serializer_count':len(serializers),'retained_direct_serializer_indexed_bytes':sum(q['indexed_bytes']for q in serializers),'known_tail_remaining':{'functions':len(pending),'indexed_bytes':sum(q['indexed_bytes']for q in pending),'candidates':pending},'closure_requirements':['Prove the remaining explicitly inventoried candidates.','Classify and, within the chosen format scope, recover retained child serialization boundaries; helper names alone are not source evidence.','Resolve virtual receiver/VMT targets and review constructor/post-load callbacks.','Validate supported versions, round trips and malformed/truncated inputs against an owned representative corpus.'],'limits':['No source credit for stock/runtime identities, names, facades, ASM or stubs.','The direct serializer inventory is a lower bound inside the declared roots, not a total remaining byte estimate.','Virtual callsites are not distinct missing functions and do not have a guessed byte total.','No game process, installed assets or external file/profile changes.']}
 return result

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');ap.add_argument('--check-snapshot',action='store_true');args=ap.parse_args()
 if args.freeze or args.check_snapshot:
  current=json.loads((EXP/'proof.json').read_bytes());result=run(current['functions'],current['binding_names'])
 else:result=run()
 frozen=EXP/'closure-audit.json'
 if args.freeze:frozen.write_bytes((json.dumps(result,indent=2,sort_keys=True)+'\n').encode())
 elif args.check_snapshot:assert json.loads(frozen.read_bytes())==result
 path=ROOT/'.local/save-replay-closure-audit.json';path.parent.mkdir(exist_ok=True);path.write_bytes((json.dumps(result,indent=2)+'\n').encode())
 print(json.dumps({k:result[k]for k in ['scope_epoch','status','decoded_roots','table_aware_roots','undecoded_roots','direct_counts','unclassified_direct_targets','retained_direct_serializer_count','retained_direct_serializer_indexed_bytes']},indent=2));print('known tail',result['known_tail_remaining']['functions'],result['known_tail_remaining']['indexed_bytes'])
if __name__=='__main__':main()
