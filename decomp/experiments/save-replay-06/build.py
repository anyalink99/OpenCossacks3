import copy,json,shutil,sys,tempfile
from pathlib import Path
EXP=Path(__file__).resolve().parent;D=EXP.parents[1];ROOT=D.parent
sys.path.insert(0,str(D/'toolchain/c3'))
import ghidra_rpc_pilot as p
from fixed_image import compile_pascal
from library_batch import map_entries
from graph_link import code_symbols,bounded_body
from rtl_catalog import canonical

def run():
 n,index,m,pins=p.inputs();settings=copy.deepcopy(m['pascal'])
 for k in ['compiler','library_directory']:settings[k]=str((D/'recovered'/settings[k]).resolve())
 for k in ['libraries','compiler_support']:
  for x in settings.get(k,[]):x['path']=str((D/'recovered'/x['path']).resolve())
 settings.update(source_directory='src',entry_point='EnvironmentProbe.dpr',output_image='EnvironmentProbe.dll')
 out=Path(tempfile.mkdtemp(prefix='c3env-'));(out/'src').mkdir()
 for dirname in ['pascal-environment-state','pascal-map-state','pascal-replay-codecs','pascal-save-replay']:
  for src in (D/'recovered'/dirname).iterdir():
   if src.suffix in ['.pas','.dpr','.inc']:shutil.copy2(src,out/'src'/src.name)
 try:c=compile_pascal(out,settings)
 except Exception:print(out,flush=True);raise
 text=(out/'src/build/EnvironmentProbe.map').read_text();entries=map_entries(text,c);names={r['symbol']:r['address']for r in sorted(entries,key=lambda x:x['segment'],reverse=True)}
 getters={'Year':0x872ebc,'Month':0x872ec8,'Day':0x872ed4,'Hour':0x872ee0,'Minute':0x872eec,'Second':0x872ef8}
 methods=dict(getters);methods.update({'Set'+k:v for k,v in zip(getters,[0x872f04,0x872f98,0x87302c,0x8730c0,0x873150,0x8731e0])});methods.update(Load=0x8734d8,Save=0x8735b0)
 targets={'C3EnvironmentState.TEnvironmentClock.'+k:v for k,v in methods.items()}
 targets.update({'C3EnvironmentState.TEnvironmentState.'+k:v for k,v in {'Load':0x59e674,'Save':0x59e890,'LoadCamera':0x5a164c,'SaveCamera':0x5a16ec}.items()})
 targets.update({'C3EnvironmentState.TSkyPart.Load':0x58e1fc,'C3EnvironmentState.TSkyPart.Save':0x58e460});targets.update({'C3EnvironmentState.TAirPart.'+k:v for k,v in {'Load':0x58f034,'Save':0x58f2c4,'SetWeather':0x58ead0,'SetWeatherTarget':0x58eb00,'SetWeatherInterval':0x58eb90,'SetWind':0x58ec10,'SetWindTarget':0x58ec20,'SetWindInterval':0x58ec94}.items()});targets.update({'C3EnvironmentState.'+k:v for k,v in {'TCloudItem.Reset':0x59094c,'TCloudItem.Load':0x590a1c,'TCloudItem.Save':0x590bd8,'TCloudsPart.Load':0x591ffc,'TCloudsPart.Save':0x59216c}.items()});targets.update({'C3EnvironmentState.TLightsPart.'+k:v for k,v in {'Load':0x592cc4,'Save':0x5930a8,'Add':0x592a34,'Clear':0x592b84,'Count':0x592bbc}.items()});bs=dict(targets)
 for stage in ['04','05']:bs.update(json.loads((D/f'experiments/save-replay-{stage}/proof.json').read_bytes())['binding_names'])
 bs.update({'C3EnvironmentState.'+k:v for k,v in {'TLightsPart.Item':0x592b50,'ReadString':0x846a44,'WriteString':0x846a88,'TLightList.Item':0x89df30,'TLightView.SetConstant':0x4cf78c,'TLightView.SetLinear':0x4cf7ac,'TLightView.SetQuadratic':0x4cf7cc,'TLightView.SetShining':0x4cf74c,'TLightView.SetStyle':0x4cf69c,'TLightView.SetExponent':0x4cf6f4,'TLightView.SetCutoff':0x4cf6d4,'NativeLightClass':0x4c7f60,'TCoordinatesView.SetComponent':0x890d34,'TCoordinatesView.Assign':0x890d00,'TNativeNode.ChildCount':0x4c9d90,'TNativeNode.Child':0x4c9d70,'TCloudItem.SetActive':0x5909d4,'TCloudItem.SetHDispersion':0x5909dc,'TCloudItem.SetBillboardFactor':0x5909ec,'TCloudItem.SetAlphaLerpDistance':0x5909fc,'TCloudItem.SetSpeedFactor':0x590a0c,'TCloudItem.SetScale':0x4cb1b4,'TCloudItem.GetScale':0x4cb5e4,'SetTextureMode':0x4ef2a0,'SetBlendMode':0x4ef140,'DefaultCloudPosition':0x8fc308,'DefaultCloudBlend':0x5909d0,'ClampInteger':0x4a6e54,'RoundScalar':0x4a6a5c,'TAirPart.SetFlag16':0x58ebfc,'TAirPart.SetWord12':0x58ec00,'TAirPart.SetWord14':0x58ec08,'TAirPart.SetFlag3A':0x58ed04,'TColorView.SetComponent':0x4e9a9c,'TMaterialView.SetFileName':0x4ef2c0,'TFogView.SetNear':0x58cbb8,'TFogView.SetFar':0x58cbf8,'TFogView.SetMode14':0x58cc38,'TFogView.SetMode18':0x58cc4c,'TSkyPayload.Load':0x58ba1c,'TSkyPayload.Save':0x58bb1c,'TCameraParameters.SetA4':0x58253c,'TCameraParameters.SetF0':0x58449c,'TCameraParameters.SetAC':0x582564,'TCameraParameters.SetB0':0x58257c,'TEnvironmentState.LoadComposite':0x59fa88,'TEnvironmentState.SaveComposite':0x5a07e8,'TEnvironmentState.SetLensFile':0x59ea68,'TSkyPart.Load':0x58e1fc,'TSkyPart.Save':0x58e460,'TAirPart.Load':0x58f034,'TAirPart.Save':0x58f2c4,'TCloudsPart.Load':0x591ffc,'TCloudsPart.Save':0x59216c,'TLightsPart.Load':0x592cc4,'TLightsPart.Save':0x5930a8}.items()})
 for name,va in getters.items():
  row=index['ranges'][str(va)]['chunks'][0];calls=[i for i in p.decode(p.image_bytes(n,va,row['end']-va),va)if i.mnemonic=='call'];assert len(calls)==1;bs['DateUtils.'+name+'Of']=int(calls[0].op_str,16)
 bs.update({'DateUtils.DecodeDateTime':0x50d824,'DateUtils.IsValidDateTime':0x50d630,'DateUtils.EncodeDateTime':0x50d7bc})
 cat=json.loads((D/'reference/library_matches.json').read_bytes());cn={canonical(k):v for k,v in names.items()};bindings={names[k]:v for k,v in bs.items()if k in names}
 for r in cat['matches']+cat['identities']:
  if canonical(r['symbol'])in cn:bindings[cn[canonical(r['symbol'])]]=int(r['address'],16)
 for name,target in bs.items():
  if name in names:bindings[names[name]]=target
 import struct
 sec=c.sections[0];data=sec.get_data();base=c.OPTIONAL_HEADER.ImageBase+sec.VirtualAddress;classfacts=[]
 meta=json.loads((D/'reference/delphi_metadata.json').read_bytes())
 for off in range(len(data)-76):
  vmt=base+off+76
  if struct.unpack_from('<I',data,off)[0]!=vmt:continue
  try:
   ptr,size,parent=struct.unpack_from('<III',data,off+32);ln=p.image_bytes(c,ptr,1)[0];name=p.image_bytes(c,ptr+1,ln).decode()
  except Exception:continue
  if name!='TCloudItem':continue
  native=next(x for x in meta['classes']if x['name']=='TXCloud');assert size==native['size']==196;bindings[vmt]=native['vmt'];bindings[base+off]=native['vmt_header'];classfacts.append({'name':name,'size':size,'native_vmt':native['vmt'],'compiled_vmt':vmt,'role':'borrowed_is_class_identity_only'})
 syms=code_symbols(text,c,'C3EnvironmentState',allow_methods=True);rows=[]
 for sym,va in targets.items():
  at=names[sym];row={'va':va,'map_symbol':sym,'compiled_va':at,'map_upper_bound':syms[at]['upper_bound'],'native_upper_bound':min(int(k)for k in index['ranges']if int(k)>va)}
  try:
   code,g=bounded_body(c,at,row['map_upper_bound'],profile='recovery',finally_handlers=(names['System.@HandleFinally'],));native,ng=bounded_body(n,va,row['native_upper_bound'],profile='recovery',finally_handlers=(0x404d1c,))
   row.update(size=len(code),native_size=len(native),code=code.hex(),native=native.hex(),graph=g,native_graph=ng)
   row['patches']=p.prove_body(code,at,c,native,va,n,bindings,finally_handlers=(0x404d1c,));row['status']='proved'
  except ValueError as error:row['status']=str(error)
  rows.append(row);print(f'{va:08X}',sym.split('.')[-1],row.get('size'),row.get('native_size'),row['status'],flush=True)
 assert sum(x['native_size']for x in rows if x['status']=='proved')<=10000
 return {'functions':rows,'pins':{k:v for k,v in pins.items()if k!='manifest_sha256'},'binding_names':bs,'hard_full_native_byte_limit':10000,'classes':classfacts},c,n,index,names,bindings,out,settings,entries
if __name__=='__main__':
 r,c,n,index,names,bindings,out,settings,entries=run();(ROOT/'.local/environment-preview06.json').write_text(json.dumps(r|{'out':str(out),'names':names,'bindings':bindings},indent=2,default=vars))
