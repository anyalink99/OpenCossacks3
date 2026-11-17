"""Read and search the versioned native discovery index; never an ownership gate."""
import argparse, hashlib, json
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
INDEX=ROOT/'decomp/reference/native_index_v2.json'
def load_index(root=None):
    root=Path(root) if root is not None else ROOT
    data=json.loads((root/'decomp/reference/native_index_v2.json').read_text(encoding='utf-8'))
    if data.get('schema') != 2: raise ValueError('Unsupported native index schema')
    for path, expected in data['input_sha256'].items():
        actual=hashlib.sha256((root/path).read_bytes()).hexdigest()
        if actual != expected: raise ValueError('Stale native index input: '+path)
    return data
def main(argv=None, root=None, remote='origin', main='main'):
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--va',help='exact VA (hex with 0x, or decimal)')
    p.add_argument('--name'); p.add_argument('--status'); p.add_argument('--all',action='store_true',help='include established owners and all other entries in unfiltered output'); p.add_argument('--limit',type=int,default=50)
    p.add_argument('--regions',action='store_true',help='Search the evidence inventory of previously unresolved executable bytes')
    p.add_argument('--evidence',action='store_true',help='Join saved candidate evidence without compiling or changing annotations')
    p.add_argument('--attempt-report',action='append',default=[],help='Repository-relative saved proof report with deferred records')
    p.add_argument('--journal',action='append',default=[],help='Repository-relative Process123 deferred-work journal')
    p.add_argument('--attempt-archive',action='append',default=[],help='Captured attempt manifest')
    p.add_argument('--format',choices=('summary','json'),help='Evidence view; defaults to compact summary')
    p.add_argument('--save-evidence',help='Save full evidence once under .local; refuses overwrite')
    a=p.parse_args(argv)
    if a.limit<0: p.error('--limit must be nonnegative; 0 means unlimited')
    va=int(a.va,0) if a.va else None
    if a.evidence:
        if a.regions or a.status or a.all: p.error('--evidence requires a VA or name, without region/status/all filters')
        from candidate_evidence import Packet, summary_text, relative_file
        packet=Packet(root or ROOT,remote=remote,main=main)
        packet.add_attempts(a.attempt_report,a.journal)
        packet.add_archives(a.attempt_archive)
        result=packet.query(va=va,name=a.name,limit=a.limit)
        raw=json.dumps(result,ensure_ascii=False,indent=2)+'\n'
        if a.save_evidence:
            target=relative_file(Path(root or ROOT).resolve(),a.save_evidence)
            target.relative_to((Path(root or ROOT)/'.local').resolve())
            target.parent.mkdir(parents=True,exist_ok=True)
            with target.open('xb') as stream:stream.write(raw.encode('utf-8'))
        print(raw,end='') if a.format=='json' else print(summary_text(result,a.save_evidence))
        return 0
    if a.attempt_report or a.journal or a.attempt_archive or a.format or a.save_evidence: p.error('Evidence options require --evidence')
    data=load_index(root)
    if a.regions:
        if a.name: p.error('--name applies to entry names; use --status for regions')
        if 'region_inventory' not in data: p.error('This index has no region inventory')
        report=json.loads(((Path(root) if root is not None else ROOT)/data['region_inventory']['report']).read_bytes())
        rows=report['regions']
        selected=[r for r in rows if (a.status is None or r['status']==a.status) and
                  (va is None or r['va_start']<=va<r['va_start']+r['file_end']-r['file_start'])]
        shown=selected[:a.limit] if a.limit else selected
        print(json.dumps({'scope':'previously_unresolved_regions','total':len(rows),'matched':len(selected),
                          'shown':len(shown),'summary':report['summary'],'rows':shown},ensure_ascii=False,indent=2))
        return 0
    rows=data['rows']; selected=[]
    for r in rows:
        if not (a.all or a.va or a.name or a.status) and ('mapped_executable_unindexed_candidate' not in r['evidence'].get('observations',{}).get('classifications',[]) or r['ownership_status'] in ('frozen_owner','accepted_owner')): continue
        if va is not None and r['va']!=va: continue
        if a.name and not any(a.name.casefold() in n.casefold() for n in r['names']): continue
        if a.status and r['ownership_status']!=a.status and r['evidence'].get('boundary',{}).get('status')!=a.status: continue
        selected.append(r)
    print(json.dumps({'total':len(rows),'matched':len(selected),'shown':len(selected[:a.limit] if a.limit else selected),'rows':selected[:a.limit] if a.limit else selected},ensure_ascii=False,indent=2))
    return 0
if __name__=='__main__': raise SystemExit(main())
