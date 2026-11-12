"""One-time real build/invalidation experiment; not repeated by the normal verifier."""
import argparse,json,shutil,time,uuid
from pathlib import Path
import baseline as b

def run(cache):
 source=b.ROOT/'decomp/recovered';manifest=json.loads((source/'project.json').read_bytes());before=(source/'project.json').read_bytes();results=[]
 for label in ['first_current','repeat_current']:
  value=b.build(source,cache,nonce=label);results.append(dict(label=label,**value))
 warm=results[-1]['cache_events'];b.require(warm.get('compile:miss',{}).get('count',0)==0,'Unchanged cacheable carrier recompiled');b.require(warm.get('assembly:miss',{}).get('count',0)==0,'Unchanged assembly cache missed')
 # A nonce comment forces exactly one genuinely unseen source fingerprint.
 # The actual executable edit is a one-byte reserve constant100 ->97.
 with b.services.store().lock('workspace','canonical-edit'):
  project=b.services.store().root/'workspaces/edit/recovered';path=project/'pascal-sector-geometry-94/SectorGeometry94.pas';original=path.read_bytes();needle=b'SetLength(Vertices,VertexCount+100)';b.require(original.count(needle)==1,'Reserve edit anchor differs');events=len(b.services.store().events);started=time.perf_counter()
  try:
   path.write_bytes(original.replace(needle,b'SetLength(Vertices,VertexCount+97)')+('\n{ baseline95-invalidation-'+uuid.uuid4().hex+' }\n').encode());output=project/'build/baseline95-edited.exe';report=b.backend.build_project(project,project/'tools/nasm.exe',output=output,allow_changes=True)
   data=output.read_bytes();base=(source/'build/cossacks.exe').read_bytes();positions=[i for i,(x,y)in enumerate(zip(base,data))if x!=y];b.require(len(data)==len(base)==manifest['original_size']and len(positions)==1,'Edit changed unexpected full-image bytes')
   from address_link import load_pe
   pe=load_pe(base);va=pe.OPTIONAL_HEADER.ImageBase+pe.get_rva_from_offset(positions[0]);b.require(va==0x81abcd,'Wrong edited method')
   rows=b.services.store().events[events:];misses=[q for q in rows if q['kind']=='compile'and q['mode']=='miss'];b.require(len(misses)==1,'Edit must invalidate exactly one cacheable carrier')
   # The authenticated receipt must identify the edited unit, not an unrelated layer.
   entry=b.services.store().root/'entries/compile'/misses[0]['key'];receipt=json.loads((entry/'receipt.json').read_bytes());compiler=receipt['payload']['inputs']['compiler'];b.require(Path(compiler['directory']).name=='pascal-sector-geometry-94','Wrong recompiled carrier')
   summary={}
   for q in rows:summary[q['kind']+':'+q['mode']]=summary.get(q['kind']+':'+q['mode'],0)+1
   edited=dict(sha256=report['sha256'],changed_bytes=1,changed_va=va,compiled_carriers=1,events=summary,seconds=time.perf_counter()-started)
  finally:path.write_bytes(original)
 b.require((source/'project.json').read_bytes()==before,'Installed project changed')
 result=dict(schema=1,passed=True,functions=[],source_credit=0,baseline_sha256=manifest['original_sha256'],runs=results,edited=edited,scope='Two fresh current-image materializations via authenticated cache; real unique one-unit edit; actual bytes and receipt input prove one carrier invalidation. No old suite or native game run.')
 folder=b.ROOT/'.local/baseline95';folder.mkdir(parents=True,exist_ok=True);(folder/'benchmark.json').write_bytes(b.ENC(result));return result
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('--cache',type=Path,required=True);a=p.parse_args();print(json.dumps(run(a.cache)),flush=True)
