"""Complete official-source, layout, native-entry ownership and installation proof."""
import argparse,copy,json,re,sys
from pathlib import Path
import build
ROOT,D,EXP,ENC=build.ROOT,build.D,build.EXP,build.ENC
sha,image_bytes,decode=build.sha,build.image_bytes,build.decode
SIZES={0x42e490:81,0x42ee54:12,0x42ee60:62,0x42eea0:43,0x42ec98:43,
       0x42ec64:21,0x42ec7c:27,0x42ecd0:9,0x42ee40:20,0x42ede4:89,0x42ed80:39,
       0x42ebe8:65,0x42ec30:51,0x42ecdc:68,0x42ed20:88}
def read(path):return json.loads(path.read_bytes())

def inputs():
 paths={EXP/'build.py',EXP/'verify.py',D/'recovered/build/cossacks.exe',
        D/'experiments/fast-classes-103/inputs-sha256.json',
        D/'experiments/fast-sysutils-106/proof.json'}
 original=read(D/'experiments/fast-classes-103/inputs-sha256.json')
 for name,digest in original.items():
  path=D/name;assert sha(path.read_bytes())==digest;paths.add(path)
 for module in [build.b,build.prep,build.obs]:
  for name in build.prep.helper_inventory(ROOT,module):paths.add(ROOT/name)
 for name in build.sources():paths.add(D/'recovered'/name)
 # The boundary helper reads these source/JSON witnesses dynamically.
 for row in build.b.read('historical-boundaries.json').values():paths.add(ROOT/row['file'])
 result={p.relative_to(D).as_posix():sha(p.read_bytes()) for p in sorted(paths)}
 assert all(not name.startswith('../') for name in result)
 return result

def source_audit(rows):
 source=D/'recovered'/build.SHARED/'Classes.pas'
 assert sha(source.read_bytes())==read(source.parent/'upstream.json')['source_sha256']
 text=source.read_text();text=text[text.lower().index('implementation'):]
 heads=list(re.finditer(r'(?im)^\s*(?:class\s+)?(?:procedure|function|constructor|destructor)\s+([\w.]+)',text))
 bodies={h.group(1).lower():text[h.start():heads[i+1].start() if i+1<len(heads) else len(text)] for i,h in enumerate(heads)}
 for row in rows:
  body=bodies[row['name'].lower()]
  assert not re.search(r'\b(?:asm|assembler|external)\b',body,re.I)
  assert len(body.splitlines())>=4 and row['size']>=9
  row['source_body_sha256']=sha(body.encode())

def contracts(report,c,n,names,index):
 assert {r['va']:r['size'] for r in report['functions']}==SIZES and not report['deferred']
 ptr=lambda pe,at:int.from_bytes(image_bytes(pe,at,4),'little')
 classes={}
 for name,size in [('TBasicAction',84),('TBasicActionLink',20),('TComponent',48),('TList',16)]:
  cv,nv=build.b.prior.class_identity(c,n,name)
  assert ptr(c,cv-40)==ptr(n,nv-40)==size
  classes[name]=(cv,nv)
 assert [x['instance_size'] for x in report['layout']['compiled']]==[84,20,88,24]
 for symbol,offset in [('ActionFamilyLayout.TActionView.ClientsOffset',80),('ActionFamilyLayout.TLinkView.ActionOffset',16)]:
  assert image_bytes(c,names[symbol],8)==bytes.fromhex('8d50')+bytes([offset])+bytes.fromhex('2bd08bc2c3')
 props={x['class_name']:{p['name']:p for p in x['properties']} for x in report['layout']['compiled']}
 for name,offset,kind in [('ActionComponent',48,7),('OnChange',56,8),('OnExecute',64,8),('OnUpdate',72,8)]:
  assert props['TActionView'][name]['field_offset']==offset and props['TActionView'][name]['kind']==kind
 for name,offset,kind in [('Action',16,7),('OnChange',8,8)]:
  assert props['TLinkView'][name]['field_offset']==offset and props['TLinkView'][name]['kind']==kind
 # Native callback sequences independently establish Code/Data and Sender ABI.
 rows={r['name']:r for r in report['functions']}
 for name,offset,sender in [('TBasicAction.Change',56,'eax'),('TBasicActionLink.Change',8,'dword ptr [eax + 0x10]')]:
  row=rows[name];ins=list(decode(bytes.fromhex(row['native']),row['va']))
  assert ('mov','edx, '+sender) in [(i.mnemonic,i.op_str) for i in ins]
  assert any(i.mnemonic=='mov' and i.op_str==f'eax, dword ptr [ebx + 0x{offset+4:x}]' for i in ins)
  assert any(i.mnemonic=='call' and i.op_str==('dword ptr [ebx + 8]' if offset==8 else 'dword ptr [ebx + 0x38]') for i in ins)
 register=bytes.fromhex(rows['TBasicAction.RegisterChanges']['native'])
 assert register[:6]==bytes.fromhex('8942108b4050')
 assert bytes.fromhex('894330') in bytes.fromhex(rows['TBasicAction.SetActionComponent']['native'])
 witnesses=[]
 slots={'TBasicActionLink':{0x42ebe8:20,0x42ec30:-4,0x42ec64:4,0x42ec98:12,0x42ec7c:24,0x42ecd0:28},
        'TBasicAction':{0x42ecdc:44,0x42ed20:-4,0x42ed80:16,0x42ee40:48,0x42ede4:52}}
 for name,entries in slots.items():
  cv,nv=classes[name]
  for va,offset in entries.items():
   row=next(r for r in report['functions'] if r['va']==va)
   assert ptr(n,nv+offset)==va and ptr(c,cv+offset)==row['compiled_va']
   witnesses.append(dict(kind='independent_class_slot',class_name=name,native_vmt=nv,compiled_vmt=cv,offset=offset,va=va))
 spans=sorted((va,va+size) for va,size in SIZES.items());assert all(b<=c for (a,b),(c,d) in zip(spans,spans[1:]))
 for va,end in spans:
  for owner,desc in index['ranges'].items():
   for chunk in desc['chunks']:
    if va<chunk['end'] and chunk['start']<end:assert int(owner)==va,'Conflicting indexed owner'
 manifest=read(D/'recovered/project.json')
 for layer in [manifest['pascal'],*manifest['pascal_layers']]:
  if layer.get('module','').startswith(build.MODULE):continue
  for row in layer.get('functions',[]):assert not any(a<row['va']+row['size'] and row['va']<b for a,b in spans)
 for row in read(ROOT/'recovery/accepted.json')['functions']:
  if row['va'] in SIZES:assert 'decomp/experiments/action-family-20261118/proof.json' in row['proof_sources']
  else:assert not any(a<hi and lo<b for a,b in spans for lo,hi in row['ranges'])
 # An independently discovered VMT/dynamic entry may not sit inside an owned body.
 meta=read(D/'reference/delphi_metadata.json');assert meta['input_sha256']==sha(bytes(n.__data__))
 for cls in meta['classes']:
  entries=[m['address'] for m in cls['virtual_methods']+cls['dynamic_methods']]
  for entry in entries:assert not any(a<entry<b for a,b in spans),'Interior class entry'
 for row in report['functions']:
  if not row['native_chunks']:assert any(w['va']==row['va'] for w in witnesses)
 report['ownership']=dict(entry_witnesses=witnesses,intervals=spans,fixed_index_conflicts=0,installed_conflicts=0,
  accepted_conflicts=0,interior_metadata_entries=0,unindexed_bytes=sum(r['outside_index_bytes'] for r in report['functions']),
  basis='Independent class-slot entries plus complete native CFG/constructor envelope and identical source body; canonical return paths and full interval conflict checks')
 report['abi']=dict(class_sizes={k:int.from_bytes(image_bytes(n,v[1]-40,4),'little') for k,v in classes.items()},
  action_component=48,action_clients=80,link_action=16,action_change_event=[56,60],link_change_event=[8,12],
  clients_ownership='Action owns its TList; registered links and callback receivers remain borrowed; native notification lifetime protocol retained.')

def install(report,n,update):
 path=D/'recovered/project.json';manifest=read(path)
 for batch in ['clients','routing','lifetime']:
  rows=[r for r in report['functions'] if r['batch']==batch]
  layer=copy.deepcopy(manifest['pascal']);layer.pop('skipped',None)
  layer.update(module=build.MODULE+'-'+batch,origin='recovered_pascal',compiler_profile=build.b.base.carrier_compile.PROFILE,
   source_directory=build.UNIT,entry_point='ActionFamily.dpr',output_image='ActionFamily.dll',
   claim='Official Classes source; complete native/compiled CFG, layout, ownership and strict replay',
   sources=[dict(path=name,sha256=digest) for name,digest in sorted(report['sources'].items())],
   functions=[dict(name=r['name'],map_symbol=r['symbol'],unit='Classes',va=r['va'],size=r['size'],indexed_bytes=r['indexed_bytes'],
    file_offset=n.get_offset_from_rva(r['va']-manifest['image_base']),baseline_sha256=r['native_sha256'],
    instructions=len(r['instruction_sizes']),link_proof=build.b.proof(r)) for r in rows])
  old=[x for x in manifest['pascal_layers'] if x.get('module')==layer['module']]
  if update:assert not old;manifest['pascal_layers'].append(layer)
  else:assert old==[layer]
 if update:path.write_bytes(ENC(manifest))

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');ap.add_argument('--install',action='store_true');args=ap.parse_args()
 before=inputs()
 if not args.freeze:assert before==read(EXP/'inputs-sha256.json')
 report,c,n,index,names,bindings,out,cfg=build.run()
 source_audit(report['functions']);contracts(report,c,n,names,index)
 report.update(full_native_bytes=718,indexed_bytes=sum(r['indexed_bytes'] for r in report['functions']),
   outside_index_bytes=sum(r['outside_index_bytes'] for r in report['functions']),accepted_count=15)
 assert inputs()==before
 if args.freeze:
  with (EXP/'proof.json').open('xb') as f:f.write(ENC(report))
  with (EXP/'inputs-sha256.json').open('xb') as f:f.write(ENC(before))
 else:assert report==read(EXP/'proof.json')
 install(report,n,args.install)
 (out/'accepted-proof.json').write_bytes(ENC(report))
 print(json.dumps(dict(passed=True,bodies=15,bytes=718,indexed_bytes=report['indexed_bytes'],outside_index_bytes=report['outside_index_bytes'],groups=3)))

if __name__=='__main__':main()
