"""Owned water dataflow CPU fixture; GL, material, shadow and lifetime services are explicit models."""
from pathlib import Path
import copy,json,subprocess,importlib.util,re
HEADER=r'''program Water84OwnedChecks;
{$APPTYPE CONSOLE}{$IMAGEBASE $10000000}{$R-}{$Q-}{$C-}
uses Windows,Classes,SysUtils,WaterUniformNames,WaterParameters,VectorParameterNative,WaterParameterNative,WaterUniformEdits84,WaterRuntimeTypes84,WaterMaterialCaches84,WaterParameterApply84,WaterResources84;
type PCard=^Cardinal;PText=^AnsiString;TFloatArray=array[0..15]of Single;PFloatArray=^TFloatArray;
 TBuffer=record Pre:array[0..15]of Byte;Data:array[0..1151]of Byte;Post:array[0..15]of Byte;end;
 TDefault=procedure(Self:TEditableWaterUniformNamesView);
 TAssignNames=procedure(Self:TEditableWaterUniformNamesView;Source:TWaterUniformNamesView);
 TUpload=procedure(Self:TEditableWaterUniformNamesView;const Context:TWaterRenderContextView;Runtime:TWaterRuntimeView);
 TApply=procedure(Self:TEditableWaterParameterView;Runtime:TEditableWaterRuntimeView);
 TSetMaterialLibrary=procedure(Self:TEditableWaterRuntimeView;Value:TMaterialLookupView);
 TSetMaterialName=procedure(Self:TEditableWaterRuntimeView;const Value:AnsiString);
 TLibIndex=function(Self:TWaterResourceLibraryView;Value:TWaterResourceView):Integer;
 TLibFindIndex=function(Self:TWaterResourceLibraryView;const Name:AnsiString):Integer;
 TLibItem=function(Self:TWaterResourceLibraryView;Index:Integer):TWaterResourceView;
 TLibFind=function(Self:TWaterResourceLibraryView;const Name:AnsiString):TWaterResourceView;
 TLibClear=procedure(Self:TWaterResourceLibraryView);
 TEvent=record Name:AnsiString;Kind:Integer;IntegerValue:Integer;Values:TFloatArray;end;
 TListPrefix=record VMT,Native004:Pointer;Items:Pointer;Count:Integer;end;
var Raw:TMemoryStream;Image:Pointer;ImageSize:Cardinal;Checks,Calls,Models,EventCount,I,J,K,N,Seed,Gate,MaskCase,Want,Key,SeenShadowEnabled,SeenShadowID,SeenShadowUnit,ClearCalls,MaterialCalls,CustomCalls:Integer;
 Buffers:array[0..15]of TBuffer;Sizes:array[0..15]of Integer;
 Names:TEditableWaterUniformNamesView;SourceNames:TWaterUniformNamesView;Parameters:TEditableWaterParameterView;Runtime:TEditableWaterRuntimeView;
 Context:^TWaterRenderContextView;State:TWaterStateView;SceneBuffer:TWaterBufferView;Fog:TWaterFogView;HeightMap:TWaterHeightMapView;
 Shadow:TWaterShadowView;Color:TUniformColorView;Frame:TWaterFrameView;MatrixView:TUniformMatrixView;
 ProgramObject:TWaterUniformProgramView;MaterialLibrary:TMaterialLookupView;CustomUniforms:TCustomUniformSetView;
 ResourceLibrary:TWaterResourceLibraryView;List:TListPrefix;ListVMT:array[0..19]of Pointer;Items:array[0..3]of TWaterResourceView;
 Events:array[0..31]of TEvent;ExpectedNames:array[0..29]of AnsiString;Edited,ShadowEnabled:Boolean;ShadowID:Cardinal;Stage:AnsiString;
 SetDefaults:TDefault;AssignNames:TAssignNames;Upload:TUpload;Apply:TApply;SetMaterialLibrary:TSetMaterialLibrary;SetNormal,SetDiffuse,SetCustom:TSetMaterialName;
 LibIndex:TLibIndex;LibFindIndex:TLibFindIndex;LibItem:TLibItem;LibFind:TLibFind;LibClear:TLibClear;
 MethodAddress,SelfAddress,Argument1,Argument2:Pointer;
 BeforeSP,AfterSP,BeforeFS,AfterFS,SeenBX,SeenSI,SeenDI,SeenBP:Cardinal;
procedure Check(B:Boolean);begin Inc(Checks);if not B then begin WriteLn('Water84 assertion ',Checks,' stage ',Stage);Halt(1);end;end;
procedure OnText(var Dest:AnsiString;const Source:AnsiString);begin Inc(Models);Dest:=Source;end;
function OnSameText(const A,B:AnsiString):Boolean;begin Inc(Models);Result:=SameText(A,B);end;
procedure OnClear(Self:Pointer);begin Inc(Models);Check(Self=@List);Inc(ClearCalls);List.Count:=0;end;
function OnMaterial(Self:TMaterialLookupView;const Name:AnsiString):Pointer;
begin Inc(Models);Inc(MaterialCalls);Check(Self=MaterialLibrary);if Name='normal_map'then Result:=Pointer($A101)else if Name='diffuse_map'then Result:=Pointer($A202)else if Name='custom_map'then Result:=Pointer($A303)else Result:=nil;end;
procedure OnCustom(Self:TCustomUniformSetView;Source:Pointer);begin Inc(Models);Inc(CustomCalls);Check(Self=CustomUniforms);Check(Source=Parameters.CustomUniforms);end;
function OnEnabled(Self:TWaterShadowView):Boolean;begin Inc(Models);Inc(SeenShadowEnabled);Check(Self=Shadow);Result:=ShadowEnabled;end;
function OnID(Self:TWaterShadowView):Cardinal;begin Inc(Models);Inc(SeenShadowID);Check(Self=Shadow);Result:=ShadowID;end;
function OnUnit(Self:TWaterShadowView):Integer;begin Inc(Models);Inc(SeenShadowUnit);Check(Self=Shadow);Result:=11;end;
procedure Event(Self:TWaterUniformProgramView;const Name:AnsiString;Kind:Integer);
begin Inc(Models);Check(Self=ProgramObject);Check(EventCount<32);Events[EventCount].Name:=Name;Events[EventCount].Kind:=Kind;Inc(EventCount);end;
procedure OnInteger(Self:TWaterUniformProgramView;const Name:AnsiString;Value:Integer);begin Event(Self,Name,0);Events[EventCount-1].IntegerValue:=Value;end;
procedure OnSingle(Self:TWaterUniformProgramView;const Name:AnsiString;Value:Single);begin Event(Self,Name,1);Events[EventCount-1].Values[0]:=Value;end;
procedure OnVector2(Self:TWaterUniformProgramView;const Name:AnsiString;const Value:TFloat2);
var Q:Integer;begin Event(Self,Name,2);for Q:=0 to 1 do Events[EventCount-1].Values[Q]:=PFloatArray(@Value)^[Q];end;
procedure OnVector4(Self:TWaterUniformProgramView;const Name:AnsiString;const Value:TFloat4);
var Q:Integer;begin Event(Self,Name,3);for Q:=0 to 3 do Events[EventCount-1].Values[Q]:=PFloatArray(@Value)^[Q];end;
procedure OnMatrix(Self:TWaterUniformProgramView;const Name:AnsiString;const Value:TWaterMatrix);
var Q:Integer;begin Event(Self,Name,4);for Q:=0 to 15 do Events[EventCount-1].Values[Q]:=PFloatArray(@Value)^[Q];end;
procedure Invoke;assembler;
asm
 push ebx
 push esi
 push edi
 push ebp
 mov BeforeSP,esp
 xor eax,eax
 mov eax,fs:[eax]
 mov BeforeFS,eax
 mov ebx,$13579BDF
 mov esi,$2468ACE0
 mov edi,$31415926
 mov ebp,$27182818
 mov eax,SelfAddress
 mov edx,Argument1
 mov ecx,Argument2
 call MethodAddress
 mov AfterSP,esp
 mov SeenBX,ebx
 mov SeenSI,esi
 mov SeenDI,edi
 mov SeenBP,ebp
 xor eax,eax
 mov eax,fs:[eax]
 mov AfterFS,eax
 pop ebp
 pop edi
 pop esi
 pop ebx
end;
procedure ABI;begin Check(BeforeSP=AfterSP);Check(BeforeFS=AfterFS);Check(SeenBX=$13579BDF);Check(SeenSI=$2468ACE0);Check(SeenDI=$31415926);Check(SeenBP=$27182818);end;
procedure Guards;var A,B:Integer;begin for A:=0 to 15 do begin for B:=0 to 15 do begin Check(Buffers[A].Pre[B]=$A5);Check(Buffers[A].Post[B]=$A5);end;for B:=Sizes[A]to 1151 do Check(Buffers[A].Data[B]=$A5);end;end;
function Near(A,B:Single):Boolean;begin Result:=Abs(A-B)<0.0001;end;
procedure CheckEvent(Ordinal:Integer);
var E,Q,ExpectedInteger:Integer;F:Single;V:TFloatArray;
begin
 E:=Want;Inc(Want);Check(E<EventCount);Check(Events[E].Name=ExpectedNames[Ordinal]);
 if Ordinal in[0,1,19,20,21,22,25,26,27]then begin
 Check(Events[E].Kind=0);case Ordinal of
 0:ExpectedInteger:=3;1:ExpectedInteger:=4;
 19:if(State.Flags and $80)<>0 then ExpectedInteger:=Fog.Mode+1 else ExpectedInteger:=0;
 20:ExpectedInteger:=7;21:ExpectedInteger:=1024;22:ExpectedInteger:=512;
 25:ExpectedInteger:=Ord(ShadowEnabled and(ShadowID<>0));26:ExpectedInteger:=11;else ExpectedInteger:=2048;end;
 Check(Events[E].IntegerValue=ExpectedInteger);end
 else if Ordinal in[3,4,5,28]then begin Check(Events[E].Kind=3);for Q:=0 to 3 do begin
 case Ordinal of 3:F:=10+Q;4:F:=Seed+Q/4;5:F:=Seed+4+Q/4;else F:=20+Q;end;
 Check(Near(Events[E].Values[Q],F));end;end
 else if Ordinal in[17,18]then begin Check(Events[E].Kind=2);for Q:=0 to 1 do begin if Ordinal=17 then F:=Seed+8+Q else F:=Seed+10+Q;Check(Near(Events[E].Values[Q],F));end;end
 else if Ordinal=29 then begin Check(Events[E].Kind=4);for Q:=0 to 15 do Check(Near(Events[E].Values[Q],30+Q/4));end
 else begin Check(Events[E].Kind=1);case Ordinal of
 2:F:=(Seed+0.5)*(Seed+12);
 6:F:=Seed+0.25;7:F:=Seed+0.5;8:F:=Seed+0.75;9:F:=Seed+1;10:F:=Seed+1.25;
 11:F:=Seed+1.5;12:F:=Seed+1.75;13:F:=Seed+2;14:F:=Seed+2.25;15:F:=Seed+2.5;16:F:=Seed+2.75;
 23:F:=-8;else begin Check(Ordinal=24);F:=16;end;end;Check(Near(Events[E].Values[0],F));end;
end;
'''
TAIL=r'''
procedure Test;
var A,B,Q,ShadowCase,HeightCase,PreviousMaterials,PreviousCustom:Integer;Text:AnsiString;
begin
 Stage:='setup';FillChar(Buffers,SizeOf(Buffers),$A5);FillChar(Sizes,SizeOf(Sizes),0);
 Sizes[0]:=TEditableWaterUniformNamesView.InstanceSize;Sizes[1]:=TWaterUniformNamesView.InstanceSize;Sizes[2]:=TEditableWaterParameterView.InstanceSize;Sizes[3]:=TEditableWaterRuntimeView.InstanceSize;
 Sizes[4]:=SizeOf(TWaterRenderContextView);Sizes[5]:=TWaterStateView.InstanceSize;Sizes[6]:=TWaterBufferView.InstanceSize;Sizes[7]:=TWaterFogView.InstanceSize;Sizes[8]:=TWaterHeightMapView.InstanceSize;Sizes[9]:=TWaterShadowView.InstanceSize;Sizes[10]:=TUniformColorView.InstanceSize;Sizes[11]:=TWaterFrameView.InstanceSize;Sizes[12]:=TUniformMatrixView.InstanceSize;Sizes[13]:=TWaterResourceLibraryView.InstanceSize;Sizes[14]:=TWaterResourceView.InstanceSize;Sizes[15]:=TWaterResourceView.InstanceSize;
 for A:=0 to 15 do FillChar(Buffers[A].Data,Sizes[A],0);
 Names:=TEditableWaterUniformNamesView(@Buffers[0].Data);SourceNames:=TWaterUniformNamesView(@Buffers[1].Data);Parameters:=TEditableWaterParameterView(@Buffers[2].Data);Runtime:=TEditableWaterRuntimeView(@Buffers[3].Data);Context:=@Buffers[4].Data;
 State:=TWaterStateView(@Buffers[5].Data);SceneBuffer:=TWaterBufferView(@Buffers[6].Data);Fog:=TWaterFogView(@Buffers[7].Data);HeightMap:=TWaterHeightMapView(@Buffers[8].Data);Shadow:=TWaterShadowView(@Buffers[9].Data);Color:=TUniformColorView(@Buffers[10].Data);Frame:=TWaterFrameView(@Buffers[11].Data);MatrixView:=TUniformMatrixView(@Buffers[12].Data);ResourceLibrary:=TWaterResourceLibraryView(@Buffers[13].Data);
 ProgramObject:=TWaterUniformProgramView(@NodeTokens[0]);MaterialLibrary:=TMaterialLookupView(@NodeTokens[1]);CustomUniforms:=TCustomUniformSetView(@NodeTokens[2]);
 Context.Buffer:=SceneBuffer;Context.State:=State;SceneBuffer.Fog:=Fog;Shadow.Color:=Color;Shadow.Size:=2048;Frame.CameraMatrix:=MatrixView;
 Runtime.ProgramObject:=ProgramObject;Runtime.Frame:=Frame;Runtime.UniformNames:=Names;Runtime.CustomUniforms:=CustomUniforms;
 for Q:=0 to 3 do begin PFloatArray(@Context.EyePosition)^[Q]:=10+Q;PFloatArray(@Color.Color)^[Q]:=20+Q;end;
 for Q:=0 to 15 do PFloatArray(@MatrixView.Matrix)^[Q]:=30+Q/4;
 try
 Stage:='uniform defaults';SetDefaults(Names);Inc(Calls);
 {DEFAULT_CHECKS}
 Check(Names.WaterStates={DEFAULT_FLAGS});
 Stage:='names clone';for Q:=0 to 29 do begin Text:='u'+IntToStr(Q);PText(Cardinal(SourceNames)+4+Q*4)^:=Text;ExpectedNames[Q]:=Text;end;
 if Edited then ExpectedNames[0]:=ExpectedNames[1];SourceNames.WaterStates:=$3FFFFFFF;
 AssignNames(Names,SourceNames);Inc(Calls);for Q:=0 to 29 do Check(PText(Cardinal(Names)+4+Q*4)^=ExpectedNames[Q]);Check(Names.WaterStates=$3FFFFFFF);AssignNames(Names,nil);Inc(Calls);for Q:=0 to 29 do Check(PText(Cardinal(Names)+4+Q*4)^=ExpectedNames[Q]);
 Stage:='resource lookup';ListVMT[19]:=@OnClear;List.VMT:=@ListVMT;List.Items:=@Items;List.Count:=3;ResourceLibrary.Items:=TWaterListView(@List);
 Items[0]:=TWaterResourceView(@Buffers[14].Data);Items[1]:=TWaterResourceView(@Buffers[15].Data);Items[2]:=Items[0];Items[0].Name:='lake';Items[1].Name:='River';
 Check(LibIndex(ResourceLibrary,Items[0])=0);Inc(Calls);Check(LibIndex(ResourceLibrary,Items[1])=1);Inc(Calls);Check(LibIndex(ResourceLibrary,nil)=-1);Inc(Calls);
 for Q:=-2 to 4 do begin if(Q>=0)and(Q<3)then Check(LibItem(ResourceLibrary,Q)=Items[Q])else Check(LibItem(ResourceLibrary,Q)=nil);Inc(Calls);end;
 Check(LibFindIndex(ResourceLibrary,'LAKE')=0);Inc(Calls);Check(LibFindIndex(ResourceLibrary,'river')=1);Inc(Calls);Check(LibFindIndex(ResourceLibrary,'missing')=-1);Inc(Calls);
 Check(LibFind(ResourceLibrary,'RIVER')=Items[1]);Inc(Calls);Check(LibFind(ResourceLibrary,'missing')=nil);Inc(Calls);
 LibClear(ResourceLibrary);Inc(Calls);Check(List.Count=0);Check(ClearCalls=1);Check(LibFindIndex(ResourceLibrary,'lake')=-1);Inc(Calls);
 Stage:='material caches';Runtime.NormalMapMaterial:=Pointer(1);Runtime.DiffuseMapMaterial:=Pointer(2);Runtime.CustomMaterial:=Pointer(3);SetMaterialLibrary(Runtime,nil);Inc(Calls);Check(Runtime.NormalMapMaterial=nil);Check(Runtime.DiffuseMapMaterial=nil);Check(Runtime.CustomMaterial=nil);
 SetNormal(Runtime,'normal_map');Inc(Calls);SetDiffuse(Runtime,'diffuse_map');Inc(Calls);SetCustom(Runtime,'custom_map');Inc(Calls);Check(Runtime.NormalMapMaterial=nil);Check(Runtime.DiffuseMapMaterial=nil);Check(Runtime.CustomMaterial=nil);
 SetMaterialLibrary(Runtime,MaterialLibrary);Inc(Calls);SetNormal(Runtime,'normal_map');Inc(Calls);SetDiffuse(Runtime,'diffuse_map');Inc(Calls);SetCustom(Runtime,'custom_map');Inc(Calls);Check(Runtime.NormalMapMaterial=Pointer($A101));Check(Runtime.DiffuseMapMaterial=Pointer($A202));Check(Runtime.CustomMaterial=Pointer($A303));SetNormal(Runtime,'missing');Inc(Calls);Check(Runtime.NormalMapMaterial=nil);
 Parameters.NormalMapLibMaterialName:='normal_map';Parameters.DiffuseMapLibMaterialName:='diffuse_map';Parameters.CustomLibMaterialName:='custom_map';Parameters.ShaderUniforms:=SourceNames;Parameters.CustomUniforms:=Pointer($11223344);Parameters.TextureCombiners:='fixture combiner';
 for Seed:=-2 to 2 do begin
 Stage:='apply parameters';Parameters.MaxDepth:=Seed+16;Parameters.MinDepth:=Seed-16;Parameters.MaxAlpha:=0.75;Parameters.MinAlpha:=0.25;
 for Q:=0 to 3 do begin PFloatArray(@Parameters.DeepColor)^[Q]:=Seed+Q/4;PFloatArray(@Parameters.ShallowColor)^[Q]:=Seed+4+Q/4;PFloatArray(@Parameters.DiffuseTexScale0)^[Q]:=40+Q;PFloatArray(@Parameters.DiffuseTexScale1)^[Q]:=50+Q;end;
 Parameters.ReflectionAmount:=Seed+0.25;Parameters.WaterAmount:=Seed+0.5;Parameters.FresnelPower:=Seed+0.75;Parameters.FresnelBias:=Seed+1;Parameters.HDRMultiplier:=Seed+1.25;Parameters.WaveFreq:=Seed+1.5;Parameters.WaveAmp:=Seed+1.75;Parameters.DistFactor:=Seed+2;Parameters.BumpFactor:=Seed+2.25;Parameters.TexScaleS:=Seed+2.5;Parameters.TexScaleT:=Seed+2.75;
 Parameters.WaveDir0.X:=Seed+8;Parameters.WaveDir0.Y:=Seed+9;Parameters.WaveDir1.X:=Seed+10;Parameters.WaveDir1.Y:=Seed+11;Parameters.Speed:=Seed+12;
 Parameters.CustomEnable:=True;Parameters.CustomShaderID:=37;Parameters.CustomReflection:=True;Parameters.CustomReflectionUnit:=9;Parameters.CustomTexCoord:=True;Parameters.CustomTexCoordScale:=2.5;Parameters.CustomTexReflectMatrix:=True;Parameters.CustomTexReflectMatrixUnit:=10;Parameters.CustomUseUniforms:=True;Parameters.HeightMapTexUnit:=7;Parameters.MirrorTexUnit:=3;Parameters.NormalTexUnit:=4;Parameters.DiffuseTexUnit:=5;Parameters.BlendingMode:=2;
 PreviousMaterials:=MaterialCalls;PreviousCustom:=CustomCalls;Apply(Parameters,nil);Inc(Calls);Check(MaterialCalls=PreviousMaterials);Check(CustomCalls=PreviousCustom);
 SelfAddress:=Parameters;Argument1:=Runtime;Argument2:=nil;MethodAddress:=Pointer(Cardinal(Image)+$452F5C);Invoke;Inc(Calls);ABI;Check(MaterialCalls=PreviousMaterials+3);Check(CustomCalls=PreviousCustom+1);
 Check(Runtime.MaxDepth=Seed+16);Check(Runtime.MinDepth=Seed-16);Check(Runtime.MaxAlpha=0.75);Check(Runtime.MinAlpha=0.25);Check(Runtime.TimeFactor=Seed+12);Check(Runtime.NormalMapMaterial=Pointer($A101));Check(Runtime.DiffuseMapMaterial=Pointer($A202));Check(Runtime.CustomMaterial=Pointer($A303));Check(Runtime.CustomEnable);Check(Runtime.CustomShaderID=37);Check(Runtime.CustomReflection);Check(Runtime.CustomReflectionUnit=9);Check(Runtime.CustomTexCoord);Check(Runtime.CustomTexCoordScale=2.5);Check(Runtime.CustomTexReflectMatrix);Check(Runtime.CustomTexReflectMatrixUnit=10);Check(Runtime.CustomUseUniforms);Check(Runtime.HeightMapTexUnit=7);Check(Runtime.DiffuseTexUnit=5);Check(Runtime.BlendingMode=2);Check(Runtime.TextureCombiners='fixture combiner');
 for Q:=0 to 3 do begin Check(PFloatArray(@Runtime.DiffuseTexScale0)^[Q]=40+Q);Check(PFloatArray(@Runtime.DiffuseTexScale1)^[Q]=50+Q);end;
 for Q:=0 to 29 do Check(PText(Cardinal(Names)+4+Q*4)^=ExpectedNames[Q]);
 Runtime.Time:=Seed+0.5;Runtime.HeightMapWidth:=1024;Runtime.HeightMapHeight:=512;Runtime.HeightMapMinimum:=-8;Runtime.HeightMapMaximum:=16;
 Stage:='uniform dispatch';
 for HeightCase:=0 to 2 do for ShadowCase:=0 to 3 do for MaskCase:=0 to 36 do begin
 if HeightCase=0 then Runtime.HeightMap:=nil else begin Runtime.HeightMap:=HeightMap;HeightMap.Native008:=HeightCase-1;end;
 if ShadowCase=0 then Runtime.Shadow:=nil else Runtime.Shadow:=Shadow;ShadowEnabled:=ShadowCase<>1;if ShadowCase=3 then ShadowID:=17 else ShadowID:=0;
 State.Flags:=Byte((HeightCase and 1)*$80);Fog.Mode:=ShadowCase;
 case MaskCase of 0:Names.WaterStates:=0;1:Names.WaterStates:=$3FFFFFFF;2:Names.WaterStates:=$15555555;3:Names.WaterStates:=$2AAAAAAA;34:Names.WaterStates:=$40000000;35:Names.WaterStates:=$80000000;36:Names.WaterStates:=$FFFFFFFF;else Names.WaterStates:=Cardinal(1)shl(MaskCase-4);end;
 EventCount:=0;SeenShadowEnabled:=0;SeenShadowID:=0;SeenShadowUnit:=0;SelfAddress:=Names;Argument1:=Context;Argument2:=Runtime;MethodAddress:=Pointer(Cardinal(Image)+$454054);Invoke;Inc(Calls);ABI;
 Want:=0;for Key:=0 to 29 do if(Names.WaterStates and(Cardinal(1)shl Key))<>0 then begin
 if(Key>=20)and(Key<=24)then begin if HeightCase=2 then CheckEvent(Key);end
 else if Key>=25 then begin if ShadowCase<>0 then CheckEvent(Key);end else CheckEvent(Key);end;
 Check(EventCount=Want);
 if(ShadowCase<>0)and(Names.WaterStates and $2000000<>0)then begin Check(SeenShadowEnabled=1);if ShadowEnabled then Check(SeenShadowID=1)else Check(SeenShadowID=0);end else begin Check(SeenShadowEnabled=0);Check(SeenShadowID=0);end;
 if(ShadowCase<>0)and(Names.WaterStates and $4000000<>0)then Check(SeenShadowUnit=1)else Check(SeenShadowUnit=0);
 end;
 Guards;
 end;
 finally
 for Q:=0 to 29 do begin PText(Cardinal(Names)+4+Q*4)^:='';PText(Cardinal(SourceNames)+4+Q*4)^:='';ExpectedNames[Q]:='';end;
 for Q:=0 to 31 do Events[Q].Name:='';Parameters.Name:='';Parameters.NormalMapLibMaterialName:='';Parameters.DiffuseMapLibMaterialName:='';Parameters.CustomLibMaterialName:='';Parameters.TextureCombiners:='';Runtime.TextureCombiners:='';Items[0].Name:='';Items[1].Name:='';Text:='';
 end;
end;
begin
 Edited:=ParamStr(2)='1';LoadOwnedImage;
 SetDefaults:=TDefault(Pointer(Cardinal(Image)+$453AD4));AssignNames:=TAssignNames(Pointer(Cardinal(Image)+$453EF0));Upload:=TUpload(Pointer(Cardinal(Image)+$454054));Apply:=TApply(Pointer(Cardinal(Image)+$452F5C));
 SetMaterialLibrary:=TSetMaterialLibrary(Pointer(Cardinal(Image)+$455B10));SetNormal:=TSetMaterialName(Pointer(Cardinal(Image)+$455A80));SetDiffuse:=TSetMaterialName(Pointer(Cardinal(Image)+$455AB0));SetCustom:=TSetMaterialName(Pointer(Cardinal(Image)+$455AE0));
 LibIndex:=TLibIndex(Pointer(Cardinal(Image)+$4534D8));LibFindIndex:=TLibFindIndex(Pointer(Cardinal(Image)+$4534E4));LibItem:=TLibItem(Pointer(Cardinal(Image)+$453530));LibFind:=TLibFind(Pointer(Cardinal(Image)+$453558));LibClear:=TLibClear(Pointer(Cardinal(Image)+$4534CC));
 PatchEntry($5454,@OnText);PatchEntry($BE30,@OnSameText);PatchEntry($F20B4,@OnMaterial);PatchEntry($458E88,@OnCustom);
 PatchEntry($C0F90,@OnSingle);PatchEntry($C0FB8,@OnInteger);PatchEntry($C0FDC,@OnVector2);PatchEntry($C102C,@OnVector4);PatchEntry($C1058,@OnMatrix);PatchEntry($41C014,@OnEnabled);PatchEntry($41EA54,@OnID);PatchEntry($41EA4C,@OnUnit);
 {SAVE}
 Check(FlushInstructionCache(GetCurrentProcess,Image,ImageSize));Test;
 {BODY_CHECKS}
 Check(VirtualFree(Image,0,MEM_RELEASE));Raw.Free;
 WriteLn('{"checks":',Checks,',"installed_invocations":',Calls,',"modeled_calls":',Models,',"entry_executed":false}');end.
'''

def program(root,rows,defaults,flags):
    spec=importlib.util.spec_from_file_location('_water84_loader',root/'decomp/experiments/scene-profiles-62/mapped_fixture.py');m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m);src=m.PROGRAM
    helpers=src[src.index('function U16'):src.index('function OnReadInteger')];reloc=src[src.index('procedure RelocateImage'):src.index('procedure LoadOwnedImage')];image=src[src.index('procedure LoadOwnedImage'):src.index(' ReaderAddress:=')]+'\nend;\n'
    save=[];checks=[];offset=0
    for q in rows:
        size=q.get('size',q.get('native_size'));rva=q['va']-0x400000;save.append(f'Move(PByte(Cardinal(Image)+${rva:X})^,Saved[{offset}],{size});');checks.append(f'for N:=0 to {size-1} do Check(PByte(Cardinal(Image)+${rva:X}+Cardinal(N))^=Saved[{offset}+N]);');offset+=size
    assert len(rows)==13 and offset==2419
    header=HEADER.replace('procedure Check(B:Boolean);',f'var Saved:array[0..{offset-1}]of Byte;NodeTokens:array[0..3]of Integer;\nprocedure Check(B:Boolean);')
    tail=TAIL.replace('{DEFAULT_CHECKS}','\n'.join(f"Check(Names.{name}='{value}');"for name,value in defaults)).replace('{DEFAULT_FLAGS}',f'${flags:X}').replace('{SAVE}','\n'.join(save)).replace('{BODY_CHECKS}','\n'.join(checks))
    spec=importlib.util.spec_from_file_location('_water84_patch_guard',root/'decomp/experiments/asset-libraries-83/fixture_contracts.py');guard=importlib.util.module_from_spec(spec);spec.loader.exec_module(guard)
    program=guard.protect(header+helpers+reloc+image+tail,root,rows)
    assert not any(';'in literal for literal in re.findall(r"'(?:[^']|'')*'",program))
    return program.replace(';',';\n')

def run(root,project,cfg,compiler,images,rows,defaults,flags):
    directory=project/cfg['source_directory'];(directory/'Water84OwnedChecks.dpr').write_bytes(program(root,rows,defaults,flags).encode());settings=copy.deepcopy(cfg);settings.update(entry_point='Water84OwnedChecks.dpr',output_image='Water84OwnedChecks.exe');compiler(project,settings);results=[]
    for path,edited in images:
        value=subprocess.run([str(directory/'build/Water84OwnedChecks.exe'),str(path),edited],cwd=directory,capture_output=True,text=True,timeout=30);assert value.returncode==0,(value.stdout,value.stderr);results.append(json.loads(value.stdout))
    return dict(results=results,entry_executed=False,native_factories_executed=False,GL_executed=False,scope='Owned borrowed-view water parameter/runtime/uniform dataflow, every flag and nil/disabled heightmap/shadow branch, material caches, actual native list helpers, name lookup and source name-routing edit. Explicit native text/material/custom-uniform/shadow/GL models. No renderer, game, native owning lifetime or natural camera frame.')
