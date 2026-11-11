"""Fresh complete bodies, native ownership, real source ABI and negative controls."""
from pathlib import Path
import argparse,copy,json,subprocess,sys
if sys.flags.optimize:raise RuntimeError('Assets88 requires enabled assertions')
import build
from address_link import sha,replay_link
from capstone.x86 import X86_OP_MEM,X86_OP_IMM,X86_REG_EBP
EXP=build.EXP;D=build.D;ROOT=build.ROOT;ENC=build.ENC
LAYOUT=r'''program Assets88SourceABI;
{$APPTYPE CONSOLE}{$IMAGEBASE $10000000}{$R-}{$Q-}
uses SysUtils,DXTC88,DDSBuffers88,AnimationCatalog88,BitmapAssets88,OctreeGeometry88,ResourceFade88,MaterialDefinitions88,WaterDefinitions88,ScriptResourceAPI88,ScriptResourceNames88,ShaderTextureBindings88,CliffMeshResources88,MaterialResourceCache88,MovementResources88,TextureDefinitions88,TextureDefinitionData88;
var N,I:Integer;A:array[0..15]of Byte;L,M,H:Byte;P,Q:Pointer;
 ObjectRaw:array[0..191]of Byte;View:TDdsImageView;
procedure Check(B:Boolean);begin Inc(N);if not B then begin WriteLn('ABI assertion ',N,' surface=',TSurfaceDefinitionView.InstanceSize,' water=',TWaterCollectionView.InstanceSize,' context=',SizeOf(TBindingRenderContext),' onapply=',Cardinal(@TMethod(TShaderBindingItemView(Pointer($10000)).OnApply).Code)-$10000,' onunapply=',Cardinal(@TMethod(TShaderBindingItemView(Pointer($10000)).OnUnapply).Code)-$10000);Halt(N);end;end;
begin
Check(SizeOf(Pointer)=4);Check(SizeOf(Integer)=4);Check(SizeOf(Cardinal)=4);
Check(SizeOf(Word)=2);Check(SizeOf(Byte)=1);Check(SizeOf(Boolean)=1);
DecodeColor565($FFFF,L,M,H);Check(L=31);Check(M=63);Check(H=31);
DecodeColor565($F800,L,M,H);Check(L=0);Check(M=0);Check(H=31);
FillChar(A,SizeOf(A),$A5);DecodeDXT1toBitmap32(nil,@A,4,4);
DecodeDXT3toBitmap32(nil,@A,4,4);DecodeDXT5toBitmap32(nil,@A,4,4);
for I:=0 to 15 do Check(A[I]=$A5);
Check(SizeOf(TDdsPixelFormat)=32);Check(SizeOf(TDdsFileHeader)=128);Check(TDdsImageView.InstanceSize=160);
Check(SizeOf(TDdsSurface)=124);
Check(Cardinal(@TDdsImageView(Pointer($10000)).Header.Surface)-$10000=16);
Check(TCycleView.InstanceSize=56);Check(TCyclesView.InstanceSize=84);
Check(TCycleCatalogView.InstanceSize=20);Check(TAnimationControllerView.InstanceSize=80);
Check(TGameActorView.InstanceSize=288);Check(TActorMotionView.InstanceSize=84);
Check(Cardinal(@TGameActorView(Pointer($10000)).Motion)-$10000=$CC);
Check(Cardinal(@TGameActorView(Pointer($10000)).Audio)-$10000=$C8);
Check(Cardinal(@TActorMotionView(Pointer($10000)).FinishEvent)-$10000=$50);
Check(Cardinal(@TCycleView(Pointer($10000)).SoundName)-$10000=$2C);
Check(Cardinal(@TCycleView(Pointer($10000)).Loop)-$10000=$34);
Check(TDefinitionNode.InstanceSize=28);Check(TDefinitionDocument.InstanceSize=16);
Check(Cardinal(@TDefinitionNode(Pointer($10000)).Name)-$10000=20);
Check(TSurfaceDefinitionView.InstanceSize=76);Check(TMaterialLibraryDefinitionView.InstanceSize=56);
Check(TTextureLibraryItemView.InstanceSize=44);Check(TTexturePacketDefinitionView.InstanceSize=20);
Check(TWaterCollectionView.InstanceSize=40);
Check(TWaterDefinitionView.InstanceSize=252);
Check(TManagerEntryView.InstanceSize=20);Check(SizeOf(TXPFXType)=1);
Check(Cardinal(@TManagerEntryView(Pointer($10000)).Name)-$10000=12);
Check(Cardinal(@TManagerEntryView(Pointer($10000)).Manager)-$10000=16);
Check(TFireManagerView.InstanceSize=112);Check(TPerlinManagerView.InstanceSize=260);
Check(Cardinal(@TPerlinManagerView(Pointer($10000)).BlendingMode)-$10000=$34);
Check(Cardinal(@TPerlinManagerView(Pointer($10000)).SpritesPerTexture)-$10000=$100);
Check(Cardinal(@TPerlinManagerView(Pointer($10000)).ColorMode)-$10000=$101);
Check(TVectorParameterView.InstanceSize=44);Check(TFireEffectView.InstanceSize=20);
Check(Cardinal(@TVectorParameterView(Pointer($10000)).Value)-$10000=28);
Check(TResourceContextView.InstanceSize=80);Check(TResourceClientView.InstanceSize=84);
Check(TResourceProfileView.InstanceSize=140);
Check(SizeOf(ManagerTypeNames)=40);Check(SizeOf(ParticleBlendNames)=24);
Check(SizeOf(ParticleColorNames)=16);Check(SizeOf(ParticleSpriteNames)=8);
Check(SizeOf(MultitextureSupport)=1);Check(not MultitextureSupport);
Check(TShaderBindingItemView.InstanceSize=48);Check(TShaderBindingCollectionView.InstanceSize=12);
Check(TTextureBindingView.InstanceSize=224);Check(TLibraryMaterialBindingView.InstanceSize=132);
Check(TMaterialBindingView.InstanceSize=76);Check(SizeOf(TBindingRenderContext)=104);
Check(Cardinal(@TMethod(TShaderBindingItemView(Pointer($10000)).OnApply).Code)-$10000=24);
Check(Cardinal(@TMethod(TShaderBindingItemView(Pointer($10000)).OnUnapply).Code)-$10000=32);
Check(Cardinal(@TShaderBindingItemView(Pointer($10000)).Applied)-$10000=44);
Check(TLinkedTexturePacketView.InstanceSize=24);Check(TLinkedMaterialView.InstanceSize=20);
Check(TLinkedMaterialLibraryView.InstanceSize=84);
Check(Cardinal(@TLinkedTexturePacketView(Pointer($10000)).LibName)-$10000=16);
Check(Cardinal(@TLinkedTexturePacketView(Pointer($10000)).RefCount)-$10000=20);
Check(Cardinal(@TLinkedMaterialLibraryView(Pointer($10000)).TextureLibrary)-$10000=80);
Check(TMaterialResourceView.InstanceSize=72);Check(TMaterialResourceItemView.InstanceSize=28);
Check(TMaterialResourceItemsView.InstanceSize=24);
Check(Cardinal(@TResourceMaterialView(Pointer($10000)).TextureOffset)-$10000=28);
Check(Cardinal(@TResourceMaterialView(Pointer($10000)).TextureScale)-$10000=32);
Check(Cardinal(@TResourceMaterialView(Pointer($10000)).Texture2Name)-$10000=104);
Check(Cardinal(@TResourceMaterialView(Pointer($10000)).Tag)-$10000=120);
Check(TResourceLibraryView.InstanceSize=84);Check(TResourceMaterialView.InstanceSize=132);
Check(TResourceMaterialItemsView.InstanceSize=28);Check(TResourceTextureView.InstanceSize=56);
Check(TResourceSurfaceView.InstanceSize=76);Check(TDDSTextureImageView.InstanceSize=56);
Check(TRequestFlagsView.InstanceSize=4);Check(TResourceUsersView.InstanceSize=4);
Check(TTextureDefinitionView.InstanceSize=224);Check(TCubeImageView.InstanceSize=96);
Check(TGraphicFormatFactoryTag.InstanceSize=4);Check(SizeOf(DefaultMappingVector)=16);
Check(DefaultMappingVector[0]=1);Check(DefaultMappingVector[1]=1);Check(DefaultMappingVector[2]=1);Check(DefaultMappingVector[3]=0);
Check(Cardinal(@TTextureDefinitionView(Pointer($10000)).Image)-$10000=36);
Check(Cardinal(@TTextureDefinitionView(Pointer($10000)).Compression)-$10000=80);
Check(Cardinal(@TTextureDefinitionView(Pointer($10000)).FilteringQuality)-$10000=88);
Check(Cardinal(@TTextureDefinitionView(Pointer($10000)).EnvColor)-$10000=212);
Check(Cardinal(@TTextureDefinitionView(Pointer($10000)).Mipmap)-$10000=220);
Check(Cardinal(@TCubeImageView(Pointer($10000)).Names)-$10000=72);
Check(Cardinal(@TMaterialResourceView(Pointer($10000)).FileNames)-$10000=$30);
Check(Cardinal(@TMaterialResourceView(Pointer($10000)).Requests)-$10000=$34);
Check(Cardinal(@TMaterialResourceView(Pointer($10000)).Materials)-$10000=$38);
Check(Cardinal(@TMaterialResourceView(Pointer($10000)).SharedOwner)-$10000=$40);
Check(Cardinal(@TResourceMaterialView(Pointer($10000)).Surface)-$10000=$18);
Check(Cardinal(@TResourceMaterialView(Pointer($10000)).Requested)-$10000=$7C);
Check(Cardinal(@TResourceLibraryView(Pointer($10000)).Items)-$10000=$34);
Check(Cardinal(@TResourceLibraryView(Pointer($10000)).TextureLibrary)-$10000=$50);
Check(Cardinal(@TResourceTextureView(Pointer($10000)).Image)-$10000=$24);
Check(Cardinal(@TResourceTextureView(Pointer($10000)).MappingMode)-$10000=$34);
Check(Cardinal(@TDDSTextureImageView(Pointer($10000)).IgnoreDDSDetailLevel)-$10000=$34);
Check(SizeOf(TTextureCompressionMode)=1);
Check(TMovementInfoResourceView.InstanceSize=100);Check(TMovementPresetResourceView.InstanceSize=104);
Check(TMovementProfileLibraryView.InstanceSize=12);Check(TMovementItemsView.InstanceSize=16);
Check(TAnimationResolveContextView.InstanceSize=292);Check(SizeOf(TStepUpperBound)=4);
Check(Cardinal(@TMovementInfoResourceView(Pointer($10000)).NextMoveStep)-$10000=40);
Check(Cardinal(@TMovementInfoResourceView(Pointer($10000)).AnimCycle)-$10000=44);
Check(Cardinal(@TMovementInfoResourceView(Pointer($10000)).TRightIndex)-$10000=96);
Check(Cardinal(@TMovementItemsView(Pointer($10000)).Values)-$10000=8);
Check(Cardinal(@TMovementItemsView(Pointer($10000)).Count)-$10000=12);
Check(Cardinal(@TAnimationResolveContextView(Pointer($10000)).Animations)-$10000=$120);
Check(TCliffMeshResourceView.InstanceSize=268);
Check(Cardinal(@TCliffMeshResourceView(Pointer($10000)).Model)-$10000=$A4);
Check(Cardinal(@TCliffMeshResourceView(Pointer($10000)).MarginX)-$10000=$100);
Check(Cardinal(@TCliffMeshResourceView(Pointer($10000)).MarginY)-$10000=$104);
Check(Cardinal(@TCliffMeshResourceView(Pointer($10000)).MarginZ)-$10000=$108);
Check(Cardinal(@TWaterCollectionView(Pointer($10000)).Materials)-$10000=8);
Check(Cardinal(@TWaterCollectionView(Pointer($10000)).VertexProgramFileName)-$10000=24);
Check(SizeOf(TMaterialOptions)=1);Check(SizeOf(BlendNames)=24);Check(SizeOf(CullNames)=12);
Check(SizeOf(OptionNames)=8);Check(SizeOf(FadeOptionNames)=12);
Check(Cardinal(@TCycleView(Pointer($10000)).Weight)-$10000=12);
Check(Cardinal(@TCycleView(Pointer($10000)).Kind)-$10000=20);
Check(Cardinal(@TCyclesView(Pointer($10000)).Items)-$10000=76);
Check(Cardinal(@TCyclesView(Pointer($10000)).IsAlias)-$10000=81);
Check(Cardinal(@TAnimationControllerView(Pointer($10000)).Current)-$10000=16);
Check(Cardinal(@TAnimationControllerView(Pointer($10000)).TransitionCycle)-$10000=40);
Check(Cardinal(@TAnimationControllerView(Pointer($10000)).CachedAnimation)-$10000=64);
Check(TBitmap32View.InstanceSize=24);Check(SizeOf(TPixel32)=4);Check(SizeOf(TMinFilter)=1);
Check(Cardinal(@TBitmap32View(Pointer($10000)).FData)-$10000=4);
Check(Cardinal(@TBitmap32View(Pointer($10000)).FVerticalReverseOnAssignFromBitmap)-$10000=20);
Check(TOctreeGeometryView.InstanceSize=56);Check(SizeOf(TOctreeNode)=60);
Check(Cardinal(@TOctreeGeometryView(Pointer($10000)).MeshCount)-$10000=48);
Check(Cardinal(@TOctreeGeometryView(Pointer($10000)).TriangleFiler)-$10000=52);
Check(TTriangleVerticesView.InstanceSize=40);Check(TNativeNodeListView.InstanceSize=12);
Check(Cardinal(@TTriangleVerticesView(Pointer($10000)).Data)-$10000=36);
Check(Cardinal(@TNativeNodeListView(Pointer($10000)).Count)-$10000=8);
Check(SizeOf(TAffineVector)=12);Check(SizeOf(TVector)=16);
Check(Cardinal(@POctreeNode(Pointer($10000))^.TriArray)-$10000=24);
Check(Cardinal(@POctreeNode(Pointer($10000))^.ChildArray)-$10000=28);
Check(TResourceFadeView.InstanceSize=612);Check(SizeOf(TResourceFadeFlags)=1);Check(SizeOf(TProgressTime)=16);
Check(Cardinal(@TResourceFadeView(Pointer($10000)).Flags)-$10000=$214);
Check(Cardinal(@TResourceFadeView(Pointer($10000)).Value)-$10000=$244);
Check(Cardinal(@TResourceFadeView(Pointer($10000)).Active)-$10000=$248);
Check(Cardinal(@TResourceFadeView(Pointer($10000)).OffsetY)-$10000=$260);
Check(Cardinal(@TDdsImageView(Pointer($10000)).Owner)-$10000=4);
Check(Cardinal(@TDdsImageView(Pointer($10000)).Compression)-$10000=8);
Check(Cardinal(@TDdsImageView(Pointer($10000)).Header)-$10000=12);
Check(Cardinal(@TDdsImageView(Pointer($10000)).Components)-$10000=140);
Check(Cardinal(@TDdsImageView(Pointer($10000)).Height)-$10000=144);
Check(Cardinal(@TDdsImageView(Pointer($10000)).Width)-$10000=148);
Check(Cardinal(@TDdsImageView(Pointer($10000)).MipMapCount)-$10000=152);
Check(Cardinal(@TDdsImageView(Pointer($10000)).LocalData)-$10000=156);
Check(SizeOf(SharedData)=4);Check(SizeOf(SharedCapacity)=4);Check(SizeOf(UseSharedBuffer)=1);
Check(SharedData=nil);Check(SharedCapacity=0);SetSharedBufferEnabled(True);Check(SharedBufferEnabled);
P:=ResizeSharedData(8);Check(P<>nil);Check(SharedBuffer=P);Check(SharedCapacity=8);
PCardinal(P)^:=$12345678;Q:=ResizeSharedData(4);Check(Q=P);Check(SharedCapacity=8);
Q:=ResizeSharedData(32);Check(Q<>nil);Check(PCardinal(Q)^=$12345678);Check(SharedCapacity=32);
Check(ResizeSharedData(0)=nil);Check(SharedData=nil);Check(SharedCapacity=0);ReleaseSharedData;
FillChar(ObjectRaw,SizeOf(ObjectRaw),$A5);View:=TDdsImageView(@ObjectRaw[16]);View.LocalData:=nil;
SetSharedBufferEnabled(False);Check(not SharedBufferEnabled);Check(View.Data=nil);
GetMem(P,12);View.LocalData:=P;Check(View.Data=P);View.ReleaseLocalData;Check(View.LocalData=nil);View.ReleaseLocalData;
for I:=0 to 191 do if(I<172)or(I>175)then Check(ObjectRaw[I]=$A5);
WriteLn('{"checks":',N,',"pointer_bits":32,"native_decoder_arguments":4,"borrowed_view_constructed":false}');end.
'''
def ownership(rows,index):
 intervals=sorted((q['va'],q['va']+q['size'])for q in rows);owners={a for a,b in intervals}
 assert len(intervals)==len(set(intervals))
 assert all(b<=c for (a,b),(c,d)in zip(intervals,intervals[1:]))
 def overlaps(lo,hi):return any(lo<b and a<hi for a,b in intervals)
 for key,value in index['ranges'].items():
  for part in value['chunks']:
   if overlaps(part['start'],part['end']):assert int(key)in owners,'foreign native index owner'
 manifest=json.loads((D/'recovered/project.json').read_bytes())
 for layer in [manifest['pascal']]+manifest['pascal_layers']:
  if layer.get('module')!=build.MODULE:
   for row in layer.get('functions',[]):assert not overlaps(row['va'],row['va']+row['size'])
 for row in json.loads((ROOT/'recovery/accepted.json').read_bytes())['functions']:
  if row['va']in owners:assert 'decomp/experiments/asset-resources-88/proof.json'in row['proof_sources']
  else:
   for lo,hi in row['ranges']:assert not overlaps(lo,hi)
def negatives(report,c,n,names,bindings,index):
 checks=[]
 def reject(label,fn):
  try:fn()
  except(ValueError,AssertionError,KeyError):checks.append(dict(case=label,rejected=True))
  else:raise AssertionError('Corrupt input accepted: '+label)
 for row in report['functions']:
  code=bytes.fromhex(row['code']);raw=bytes.fromhex(row['native']);at=row['compiled_va'];va=row['va'];pr=build.proof(row)
  reject(row['symbol']+'_truncation',lambda:replay_link(code[:-1],at,c,va,pr))
  reject(row['symbol']+'_opcode',lambda:build.base.p.prove_body(bytes([code[0]^1])+code[1:],at,c,raw,va,n,bindings,spans=[]))
  slots=[i for i in build.decode(code,at)if i.disp_size and any(op.type==X86_OP_MEM and op.mem.base for op in i.operands)]
  if slots:
   ins=next((i for i in slots if any(op.type==X86_OP_MEM and op.mem.base==X86_REG_EBP for op in i.operands)),slots[0])
   wrong=bytearray(code);wrong[ins.address-at+ins.disp_offset]^=4
   reject(row['symbol']+'_memory_slot',lambda:build.base.p.prove_body(bytes(wrong),at,c,raw,va,n,bindings,spans=[]))
  globals=[op.mem.disp for i in build.decode(code,at)for op in i.operands if op.type==X86_OP_MEM and not op.mem.base and op.mem.disp in bindings]
  if globals:
   bad=dict(bindings);bad[globals[0]]+=4
   reject(row['symbol']+'_global_binding',lambda:build.base.p.prove_body(code,at,c,raw,va,n,bad,spans=[]))
  reject(row['symbol']+'_MAP_cutoff',lambda:build.prior.bound(c,at,at+len(code)-1,names['System.@HandleFinally']))
  calls=[i.operands[0].imm for i in build.decode(code,at)if i.mnemonic=='call'and i.operands[0].type==X86_OP_IMM]
  if calls:
   bad=dict(bindings);bad[calls[0]]+=4
   reject(row['symbol']+'_callee_binding',lambda:build.base.p.prove_body(code,at,c,raw,va,n,bad,spans=[]))
 wrong=copy.deepcopy(index);first=report['functions'][0]['va'];wrong['ranges']['1']={'chunks':[dict(start=first,end=first+1)]}
 reject('foreign_index_owner',lambda:ownership(report['functions'],wrong))
 for row in build.read('class-refs.json'):
  for field,value in [('native_cell',row['native_cell']+1),('native_class',row['native_class']+'!'),('native_owning_extent',row['native_owning_extent']+4),('source_borrowed_prefix',row['source_borrowed_prefix']+4)]:
   bad=copy.deepcopy(row);bad[field]=value
   reject(row['class_name']+'_'+field,lambda:build.prior.class_reference(c,n,bad,{}))
 for row in build.read('enum-tables.json'):
  bad=copy.deepcopy(row);bad['strings'][0]+='!'
  reject(row['symbol']+'_enum_name',lambda:build.bind_enum_tables(c,n,names,{},[bad]))
  bad=copy.deepcopy(row);bad['width']+=4
  reject(row['symbol']+'_enum_extent',lambda:build.bind_enum_tables(c,n,names,{},[bad]))
  bad=copy.deepcopy(row);bad['native_variable']+=4
  reject(row['symbol']+'_enum_address',lambda:build.bind_enum_tables(c,n,names,{},[bad]))
  if'native_cell'in row:
   bad=copy.deepcopy(row);bad['native_cell']+=1
   reject(row['symbol']+'_enum_cell_alignment',lambda:build.bind_enum_tables(c,n,names,{},[bad]))
   bad=copy.deepcopy(row);bad['native_cell']+=4
   reject(row['symbol']+'_enum_cell_target',lambda:build.bind_enum_tables(c,n,names,{},[bad]))
 for row in build.read('direct-globals.json'):
  bad=copy.deepcopy(row);bad['width']=3
  reject(row['symbol']+'_variable_width',lambda:build.bind_globals(c,n,names,{},[bad]))
  if'native_cell'not in row:continue
  at=names[row['symbol']];va=row['native_variable'];cell=row['native_cell']
  reject(row['symbol']+'_cell_alignment',lambda:build.bind_import_cell(c,n,at,va,cell+1,{}))
  reject(row['symbol']+'_cell_target',lambda:build.bind_import_cell(c,n,at,va+1,cell,{}))
 for table in report.get('tables',[]):
  if'native_cell'in table:
   at=names[table['symbol']];va=table['native_va'];cell=table['native_cell']
   reject(table['symbol']+'_table_cell_alignment',lambda:build.bind_import_cell(c,n,at,va,cell+1,{}))
   reject(table['symbol']+'_table_cell_target',lambda:build.bind_import_cell(c,n,at,va+4,cell,{}))
  config=[{k:v for k,v in table.items()if k in('symbol','native_va','width','hex','role','storage')}]
  config[0]['hex']='01'+config[0]['hex'][2:]
  if config[0]['hex']==table['hex']:config[0]['hex']='02'+config[0]['hex'][2:]
  reject(table['symbol']+'_table_payload',lambda:build.bind_tables(c,n,index,names,{},config))
  config[0]['width']=71
  reject(table['symbol']+'_table_width',lambda:build.bind_tables(c,n,index,names,{},config))
 return checks
def sources():
 paths={p for p in(build.D/'recovered'/build.UNIT).iterdir()if p.suffix in('.pas','.dpr')}
 paths.update(D/'recovered'/name for name in(build.read('imported-units.json')if(EXP/'imported-units.json').exists()else[]))
 return {p.relative_to(D/'recovered').as_posix():sha(p.read_bytes())for p in sorted(paths)}
def inputs():
 paths=set(EXP.glob('*.py'))|{EXP/'README.md',D/'recovered'/build.UNIT/'README.md'}
 paths.update(p for p in EXP.glob('*.json')if p.name not in ('proof.json','inputs-sha256.json'))
 paths.update(D/'recovered'/p for p in sources())
 paths.add(D/'experiments/scene-profiles-62/mapped_fixture.py')
 for module in list(sys.modules.values()):
  value=getattr(module,'__file__',None)
  if value:
   p=Path(value).resolve()
   if p.suffix=='.py'and p.is_relative_to(D.resolve()):paths.add(p)
 return {p.relative_to(D).as_posix():sha(p.read_bytes())for p in sorted(paths)}
def install(report,n,update):
 p=D/'recovered/project.json';m=json.loads(p.read_bytes());functions=[]
 for q in report['functions']:
  functions.append(dict(name=q['name'],map_symbol=q['map_symbol'],unit=q['symbol'].split('.')[0],va=q['va'],size=q['size'],indexed_bytes=q['indexed_bytes'],
   file_offset=n.get_offset_from_rva(q['va']-m['image_base']),baseline_sha256=q['native_sha256'],instructions=len(q['instruction_sizes']),link_proof=build.proof(q)))
 layer=dict(copy.deepcopy(m['pascal']),module=build.MODULE,origin='recovered_pascal',compiler_profile=build.base.carrier_compile.PROFILE,
  source_directory=build.UNIT,entry_point=build.ENTRY+'.dpr',output_image=build.ENTRY+'.dll',functions=functions,
  sources=[dict(path=k,sha256=v)for k,v in sorted(report['sources'].items())])
 if(EXP/'unit-directories.json').exists():layer['unit_directories']=build.read('unit-directories.json')
 old=[q for q in m['pascal_layers']if q.get('module')==build.MODULE]
 if update:
  assert len(old)<=1;m['pascal_layers']=[q for q in m['pascal_layers']if q.get('module')!=build.MODULE]+[layer];p.write_bytes((json.dumps(m,indent=2)+'\n').encode())
 else:assert old==[json.loads(ENC(layer))]
def produce():
 report,c,n,index,names,bindings,out,cfg=build.run()
 try:
  ownership(report['functions'],index);rows=report['functions']
  report.update(schema=1,module=build.MODULE,accepted_count=len(rows),indexed_bytes=sum(q['indexed_bytes']for q in rows),full_native_bytes=sum(q['size']for q in rows),
   outside_index_bytes=sum(q['outside_index_bytes']for q in rows),sources=sources(),negative_checks=negatives(report,c,n,names,bindings,index))
  if(EXP/'edit-demo.json').exists():report['source_edit_demonstration']='decomp/experiments/asset-resources-88/edit-demo.json'
  directory=out/build.UNIT;(directory/'Assets88SourceABI.dpr').write_bytes(LAYOUT.encode())
  probe=copy.deepcopy(cfg);probe.update(entry_point='Assets88SourceABI.dpr',output_image='Assets88SourceABI.exe');build.base.carrier_compile.compile_carrier(out,probe)
  value=subprocess.run([str(directory/'build/Assets88SourceABI.exe')],capture_output=True,text=True,timeout=30)
  assert value.returncode==0,(value.returncode,value.stdout,value.stderr);report['real_source_abi']=json.loads(value.stdout)
  return report,n
 finally:build.cleanup(out)
def main():
 p=argparse.ArgumentParser();p.add_argument('--draft',action='store_true');p.add_argument('--install',action='store_true');p.add_argument('--freeze',action='store_true');a=p.parse_args();before=inputs()
 if not(a.draft or a.freeze):assert json.loads((EXP/'inputs-sha256.json').read_bytes())==before
 report,n=produce();assert inputs()==before
 if a.draft:
  folder=ROOT/'.local/assets88';folder.mkdir(exist_ok=True);(folder/'draft-proof.json').write_bytes(ENC(report))
  if a.install:install(report,n,True)
 elif a.freeze:
  install(report,n,False);assert not(EXP/'proof.json').exists();(EXP/'proof.json').write_bytes(ENC(report));(EXP/'inputs-sha256.json').write_bytes(ENC(inputs()))
 else:install(report,n,False);assert json.loads((EXP/'proof.json').read_bytes())==report
 print(json.dumps(dict(passed=True,functions=report['accepted_count'],indexed_bytes=report['indexed_bytes'],full_bytes=report['full_native_bytes'],negatives=len(report['negative_checks']))),flush=True)
if __name__=='__main__':main()
