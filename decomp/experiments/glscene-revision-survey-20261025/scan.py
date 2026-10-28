"""Compile historical upstream sources; report candidates, never source credit.

No upstream source is rewritten, no generated DLL is executed, and no address
masking result is promoted to proof. MAP/closed CFG bounds come from the existing
geometry_catalog implementation. References stay explicit in the JSON reports.
"""
import argparse
from collections import defaultdict
import hashlib
import json
from pathlib import Path
import re
import subprocess
import sys
import time

ROOT=Path(__file__).resolve().parents[2]
sys.path.insert(0,str(ROOT/'toolchain/c3'))
from geometry_catalog import public_headers,retention_probe,probe_spans,structural_body,relocation_rvas
from inventory import image,TARGET
from rtl_catalog import map_symbols
import pefile

def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def save(p,d):p.write_text(json.dumps(d,indent=2)+'\n',encoding='utf-8')

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--only',nargs='*');ap.add_argument('--units',nargs='*');ap.add_argument('--mode',choices=['geometry','classes','both'],default='both');ap.add_argument('--label',default='');ap.add_argument('--artifacts',type=Path,default=ROOT.parent/'.local/glscene-revision-survey');a=ap.parse_args()
 out=a.artifacts.resolve()
 native,_=image();indexpath=ROOT/'reference/native_ranges.json';index=json.loads(indexpath.read_bytes())
 assert index['snapshot']['sha256']==TARGET
 ledgerpath=ROOT.parent/'recovery/accepted.json';ledger=json.loads(ledgerpath.read_bytes())
 accepted=[(lo,hi) for f in ledger['functions'] for lo,hi in f['ranges']]
 ranges=lambda pe:[(pe.OPTIONAL_HEADER.ImageBase+s.VirtualAddress,pe.OPTIONAL_HEADER.ImageBase+s.VirtualAddress+s.Misc_VirtualSize) for s in pe.sections]
 nr=ranges(native);nrel=set(relocation_rvas(native));by_size=defaultdict(list)
 for f in index['snapshot']['functions']:
  if f['chunks']==[[f['ea'],f['ea']+f['size']]]:by_size[f['size']].append(f)
 cache={}
 def candidates(size):
  if size not in cache:
   result=defaultdict(list)
   for f in by_size[size]:
    code=native.get_data(f['ea']-native.OPTIONAL_HEADER.ImageBase,size)
    shaped=structural_body(code,f['ea'],nr,nrel,native.OPTIONAL_HEADER.ImageBase)
    if shaped is not None:
     key,refs=shaped
     result[key].append({'address':f['ea'],'size':size,'references':refs,'already_accepted':any(f['ea']<hi and lo<f['ea']+size for lo,hi in accepted)})
   cache[size]=result
  return cache[size]
 compiler=ROOT/'recovered/tools/Delphi7/bin/DCC32.EXE';lib=ROOT/'recovered/tools/Delphi7/lib'
 report={'scope':'Upstream complete-body candidates; no recovery credit','binary_sha256':TARGET,'index_sha256':sha(indexpath),'ledger_sha256':sha(ledgerpath),'compiler_sha256':sha(compiler),'mode':a.mode,'revisions':[]}
 reportpath=out/('scan-'+a.mode+a.label+'.json')
 names={'geometry','vectorgeometry','glvectorgeometry','geometrybb'}
 classunits={'persistentclasses','glpersistentclasses','xcollection','glxcollection','glcoordinates','coordinates','glscene','globjects','glgeomobjects','gltexture','glmaterial','vectorlists','glvectorlists','glvectorfileobjects'}
 for rev in sorted((out/'sources').iterdir()):
  if a.only and rev.name not in a.only:continue
  # A source tree may contain several SVN branches. Pick trunk when present.
  base=rev/'trunk' if (rev/'trunk').exists() else rev
  paths=[p for p in base.rglob('*.pas') if not any(x.lower() in ('demos','examples','tags','branches','advdemos') for x in p.relative_to(base).parts)]
  wanted=[p for p in paths if p.stem.lower() in (names if a.mode=='geometry' else classunits if a.mode=='classes' else names|classunits)]
  if a.units:wanted=[p for p in wanted if p.stem.lower() in {u.lower() for u in a.units}]
  row={'revision':rev.name,'probes':[]};report['revisions'].append(row)
  source_dirs=sorted({p.parent for p in paths}|{p.parent for p in base.rglob('*.inc')})
  for path in sorted(wanted):
   unit=path.stem;build=out/('build'+a.label)/rev.name/unit;build.mkdir(parents=True,exist_ok=True)
   item={'unit':unit,'source':str(path),'source_sha256':sha(path)};row['probes'].append(item)
   try:
    text=path.read_text(encoding='latin-1')
    if path.stem.lower() in names:
     scanner_text=re.sub(r'(?i)\{\$i\s+\.\.[/\\]GLScene\.inc\}', '{$I GLSCENE.INC}', text)
     headers,_=public_headers(scanner_text)
     probe=retention_probe(headers).replace('GLVectorGeometry.',unit+'.')
     vt=next((p.stem for p in paths if p.stem.lower() in ('vectortypes','glvectortypes')),None)
     cp=next((p.stem for p in paths if p.stem.lower() in ('crossplatform','glcrossplatform')),None)
     uses=[x for x in (vt,unit) if x]
     if unit.lower()=='geometrybb':uses.insert(0,next(p.stem for p in paths if p.stem.lower() in ('geometry','vectorgeometry','glvectorgeometry')))
     probe=probe.replace('uses GLVectorTypes, GLCrossPlatform, GLVectorGeometry;','uses '+', '.join(dict.fromkeys(uses))+';')
     item['retention']='typed public routine anchors';item['anchor_count']=len(headers)
    else:
     interface=re.split(r'(?im)^implementation\s*$',text)[0]
     interface=re.sub(r'(?s)\{(?!\$).*?\}|\(\*.*?\*\)|//[^\n]*','',interface)
     classes=sorted(set(re.findall(r'(?im)^\s*(\w+)\s*=\s*class\s*(?:\([^)]*\))?\s*(?:\r?\n|;)',interface)))
     if not classes:raise ValueError('No class declarations for VMT retention')
     parts=['library GeometryCatalogProbe;','uses '+unit+';']
     for i,c in enumerate(classes):parts.append('function Keep%d: TClass; begin Result := %s; end;'%(i,c))
     parts+=['exports '+', '.join('Keep%d'%i for i in range(len(classes)))+';','begin end.']
     probe='\n'.join(parts);item['retention']='class VMT anchors only; unreferenced nonvirtual routines may be omitted';item['anchor_count']=len(classes)
    source=build/'GeometryCatalogProbe.dpr';source.write_text(probe,encoding='utf-8')
    # Old DCC32 does not reliably resolve Unix-style relative include paths.
    # Supply identical include bytes in the probe directory; never alter code.
    include=next((p for p in base.rglob('*.inc') if p.name.lower()=='glscene.inc'),None)
    if include:
     (build/'GLScene.inc').write_bytes(include.read_bytes())
     item['staged_include_sha256']=sha(include)
    resources=out/'vcl-resources'
    if resources.exists():
     item['vcl_link_resources']=[]
     for resource in resources.glob('*.RES'):
      (build/resource.name).write_bytes(resource.read_bytes())
      item['vcl_link_resources'].append({'name':resource.name,'sha256':sha(resource)})
    incdirs=[build,*[d for d in source_dirs if any(d.glob('*.inc'))]]
    cmd=[str(compiler),'-B','-Q','-GD','-$O+','-$R-','-$Q-','-$B-','-U'+';'.join(map(str,[path.parent,*source_dirs,lib])),'-I'+';'.join(map(str,incdirs)),'-N'+str(build),'-E'+str(build),str(source)]
    p=subprocess.run(cmd,cwd=build,capture_output=True,text=True,errors='replace',timeout=45)
    (build/'compiler.log').write_text(p.stdout+p.stderr,encoding='utf-8');save(build/'command.json',cmd)
    item['compiler_exit_code']=p.returncode
    if p.returncode:
     item['error']=(p.stdout+p.stderr)[-1100:];print(rev.name,unit,'COMPILE REFUSAL',item['error'][-230:],flush=True);continue
    binary=source.with_suffix('.dll');pe=pefile.PE(str(binary));pr=ranges(pe);prel=set(relocation_rvas(pe))
    syms=map_symbols(source.with_suffix('.map').read_text(),pe)
    # Include upstream dependencies linked from source, exclude stock RTL units.
    upstream_names={p.stem.lower() for p in paths}
    selected=[s for s in syms if s['unit'].lower() in upstream_names]
    findings=[];spans=0
    for sym,code in probe_spans(pe,selected,syms):
     shaped=structural_body(code,sym['address'],pr,prel,pe.OPTIONAL_HEADER.ImageBase)
     if shaped is None:continue
     spans+=1;key,refs=shaped;hits=candidates(len(code)).get(key,[])
     if hits:findings.append({'symbol':sym['symbol'],'probe_address':sym['address'],'size':len(code),'probe_references':refs,'kind':'literal' if not refs else 'structural_unresolved','ambiguous':len(hits)!=1,'matches':hits})
    save(build/'findings.json',findings)
    unique={h['address']:h for f in findings for h in f['matches']};fresh={va:h for va,h in unique.items() if not h['already_accepted']}
    item.update(dll_sha256=sha(binary),map_sha256=sha(source.with_suffix('.map')),upstream_linked_symbols=len(selected),eligible_complete_spans=spans,matched_symbols=len(findings),candidate_addresses=len(unique),candidate_bytes=sum(h['size'] for h in unique.values()),new_candidate_bytes=sum(h['size'] for h in fresh.values()),new_candidate_addresses=len(fresh),findings_path=str(build/'findings.json'))
    print(rev.name,unit,'linked',len(selected),'matched',len(findings),'fresh bytes',item['new_candidate_bytes'],flush=True)
   except Exception as e:item['error']=str(e);print(rev.name,unit,'ERROR',str(e),flush=True)
   finally:save(reportpath,report)
 save(reportpath,report)
 return 0
if __name__=='__main__':raise SystemExit(main())
