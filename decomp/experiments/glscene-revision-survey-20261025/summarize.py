"""Deduplicate candidate addresses across revisions; keep proof tiers separate."""
import argparse
from collections import defaultdict
import hashlib,json
from pathlib import Path

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--artifacts',type=Path,required=True);a=ap.parse_args();out=a.artifacts.resolve()
 allrows=defaultdict(list);revisions={};builds=[];errors=[]
 for reportpath in sorted(out.glob('scan-*.json')):
  report=json.loads(reportpath.read_bytes())
  for rev in report['revisions']:
   revrows=defaultdict(list)
   for probe in rev['probes']:
    if 'findings_path' not in probe:
     if 'error' in probe:errors.append({'revision':rev['revision'],'unit':probe['unit'],'report':reportpath.name,'error':probe['error']})
     continue
    p=Path(probe['findings_path']);findings=json.loads(p.read_bytes())
    builds.append({'revision':rev['revision'],'unit':probe['unit'],'report':reportpath.name,'linked_symbols':probe['upstream_linked_symbols'],'findings_sha256':hashlib.sha256(p.read_bytes()).hexdigest()})
    for f in findings:
     for h in f['matches']:
      row={'revision':rev['revision'],'unit':probe['unit'],'symbol':f['symbol'],'size':f['size'],'kind':f['kind'],'ambiguous':f['ambiguous'],'already_accepted':h['already_accepted'],'evidence':str(p),'probe_address':f['probe_address'],'probe_references':f['probe_references'],'native_references':h['references']}
      revrows[h['address']].append(row);allrows[h['address']].append(row)
   target=revisions.setdefault(rev['revision'],defaultdict(list))
   for va,rows in revrows.items():target[va].extend(rows)
 def metrics(rows):
  def count(pred):
   selected={va:max(r['size'] for r in rs if pred(r)) for va,rs in rows.items() if any(pred(r) for r in rs)}
   merged=[]
   for lo,size in sorted(selected.items()):
    hi=lo+size
    if merged and lo<=merged[-1][1]:merged[-1][1]=max(merged[-1][1],hi)
    else:merged.append([lo,hi])
   total=sum(hi-lo for lo,hi in merged)
   return {'addresses':len(selected),'bytes':total,'percent_of_fixed_index':total/2997258*100}
  fresh=lambda r:not r['already_accepted']
  return {'all_candidates':count(lambda r:True),'fresh_candidates_including_ambiguity':count(fresh),'fresh_single_address_candidates':count(lambda r:fresh(r) and not r['ambiguous']), 'fresh_single_address_literal':count(lambda r:fresh(r) and not r['ambiguous'] and r['kind']=='literal'), 'fresh_single_address_literal_at_least_16_bytes':count(lambda r:fresh(r) and not r['ambiguous'] and r['kind']=='literal' and r['size']>=16),'fresh_single_address_structural_at_least_16_bytes':count(lambda r:fresh(r) and not r['ambiguous'] and r['kind']!='literal' and r['size']>=16)}
 summary={'claim':'Candidate survey only. No source installed or accepted; source coverage increase is zero. Address-masked comparisons do not prove reference identities.','totals':metrics(allrows),'revisions':{k:metrics(v) for k,v in sorted(revisions.items())},'successful_builds':builds,'refusals':errors,'new_accepted_bytes':0}
 (out/'summary.json').write_text(json.dumps(summary,indent=2)+'\n')
 # One row per native address, bounded example list instead of duplicate probes.
 catalog=[{'address':va,'hex_address':'%08X'%va,'size':max(r['size'] for r in rows),'already_accepted':any(r['already_accepted'] for r in rows),'examples':list({(r['revision'],r['symbol'],r['kind'],r['ambiguous']):r for r in rows}.values())} for va,rows in sorted(allrows.items())]
 (out/'candidate-catalog.json').write_text(json.dumps(catalog,indent=2)+'\n')
 print(json.dumps(summary['totals'],indent=2))
 print('successful builds',len(builds),'refusals',len(errors))
 for rev,m in summary['revisions'].items():print(rev, m['fresh_single_address_literal'],m['fresh_single_address_candidates'])
if __name__=='__main__':main()
