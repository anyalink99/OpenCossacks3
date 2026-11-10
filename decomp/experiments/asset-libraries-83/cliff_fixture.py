"""Owned cliff CPU fixture; no PE entry, renderer, factories or native lifetimes."""
from pathlib import Path
import importlib.util,json,copy,subprocess
HEADER=r'''program Cliff83OwnedChecks;
{$APPTYPE CONSOLE}{$IMAGEBASE $10000000}{$R-}{$Q-}{$C-}
uses Windows,Classes,SysUtils,CliffBlocks83;
type PCard=^Cardinal;
 TOneVector=procedure(Self:TCliffBlockView;const Value:TCliffVector);
 TName=procedure(Self:TCliffBlockView;const Value:AnsiString);
 TIndex=procedure(Self:TCliffBlockView;Value:Integer);
 TAssign=procedure(Self:TCliffBlockView;Source:TObject);
 TPlain=procedure(Self:TCliffBlockView);
 TBuffer=record Pre:array[0..15]of Byte;Data:array[0..511]of Byte;Post:array[0..15]of Byte;end;
 TVertices=record Pre:array[0..15]of Byte;Data:array[0..24]of TCliffVector3;Post:array[0..15]of Byte;end;
var Raw:TMemoryStream;Image:Pointer;ImageSize:Cardinal;Checks,Calls,ModelCalls,Changed,Extents,I,J,K,N:Integer;
 Buffers:array[0..11]of TBuffer;Vertices:TVertices;Sizes:array[0..11]of Integer;
 V,S:TCliffBlockView;Model,OtherModel:TCliffSceneObjectView;ScaleCoord,PositionCoord:TCliffCoordinatesView;
 Meshes:TCliffMeshListView;Mesh:TCliffMeshView;Points:TCliffVerticesView;Material:TCliffMaterialView;
 ModelVMT:array[0..47]of Pointer;Edited:Boolean;LastScale,LastPosition,Input:TCliffVector;
 SeenName:AnsiString;SeenMaterialIndex,SeenModelIndex:Integer;
 Assign:TAssign;SetName,SetMaterialName:TName;SetMaterialIndex:TIndex;
 SetScale,SetPosition,SetCorners:TOneVector;ApplyHeight:TPlain;
 MethodAddress,Argument:Pointer;
 BeforeSP,AfterSP,BeforeFS,AfterFS,SeenBX,SeenSI,SeenDI,SeenBP:Cardinal;
procedure Check(B:Boolean);begin Inc(Checks);if not B then begin WriteLn('Cliff83 assertion ',Checks);Halt(1);end;end;
procedure OnAnsiAssign(var Dest:AnsiString;const Source:AnsiString);begin Inc(ModelCalls);Dest:=Source;end;
procedure OnParentAssign(Self,Source:TObject);begin Inc(ModelCalls);Check(Self=V);Check(Source<>nil);end;
procedure OnModelAssign(Self,Source:TObject);begin Inc(ModelCalls);Check(Self=Model);Check(Source=OtherModel);end;
procedure OnCoordinates(Self:TCliffCoordinatesView;const Value:TCliffVector);
begin Inc(ModelCalls);Check((Self=ScaleCoord)or(Self=PositionCoord));if Self=ScaleCoord then LastScale:=Value else LastPosition:=Value;end;
procedure OnMaterialName(Self:TCliffMaterialView;const Value:AnsiString);begin Inc(ModelCalls);Check(Self=Material);SeenName:=Value;end;
procedure OnMaterialIndex(Self:TCliffMaterialView;Value:Integer);begin Inc(ModelCalls);Check(Self=Material);SeenMaterialIndex:=Value;end;
procedure OnModelIndex(Self:TCliffSceneObjectView;Value:Integer);begin Inc(ModelCalls);Check(Self=Model);SeenModelIndex:=Value;end;
function OnMeshes(Self:TCliffSceneObjectView):TCliffMeshListView;begin Inc(ModelCalls);Check(Self=Model);Result:=Meshes;end;
procedure OnChanged(Self:TCliffSceneObjectView);begin Inc(ModelCalls);Check(Self=Model);Inc(Changed);end;
procedure OnExtents(Self:TCliffSceneObjectView;var Minimum,Maximum:TCliffVector3);
begin Inc(ModelCalls);Inc(Extents);Check(Self=Model);Minimum.X:=0;Minimum.Y:=0;Minimum.Z:=0;Maximum.X:=1;Maximum.Y:=1;Maximum.Z:=1;end;
function OnMesh(Self:TCliffMeshListView;Index:Integer):TCliffMeshView;begin Inc(ModelCalls);Check(Self=Meshes);Check(Index=0);Result:=Mesh;end;
function OnVertex(Self:TCliffVerticesView;Index:Integer):TCliffVector3;begin Inc(ModelCalls);Check(Self=Points);Check((Index>=0)and(Index<25));Result:=Vertices.Data[Index];end;
procedure OnAddScaled(Self:TCliffVerticesView;Index:Integer;const Value:TCliffVector3;Factor:Single);
begin Inc(ModelCalls);Check(Self=Points);Check((Index>=0)and(Index<25));Check(Factor=-1);Check(Value.Y=0);Check(Value.Z=0);
 Vertices.Data[Index].X:=Vertices.Data[Index].X+Value.X*Factor;
 Vertices.Data[Index].Y:=Vertices.Data[Index].Y+Value.Y*Factor;
 Vertices.Data[Index].Z:=Vertices.Data[Index].Z+Value.Z*Factor;end;
procedure Invoke;assembler;
asm
 push ebx
 push esi
 push edi
 push ebp
 mov ebx,$11223344
 mov esi,$22334455
 mov edi,$33445566
 mov ebp,$44556677
 mov BeforeSP,esp
 mov eax,fs:[0]
 mov BeforeFS,eax
 mov edx,Argument
 mov eax,V
 call dword ptr [MethodAddress]
 mov AfterSP,esp
 mov eax,fs:[0]
 mov AfterFS,eax
 mov SeenBX,ebx
 mov SeenSI,esi
 mov SeenDI,edi
 mov SeenBP,ebp
 pop ebp
 pop edi
 pop esi
 pop ebx
end;
'''
TAIL=r'''
procedure ABI;
begin Check(BeforeSP=AfterSP);Check(BeforeFS=AfterFS);Check(SeenBX=$11223344);Check(SeenSI=$22334455);Check(SeenDI=$33445566);Check(SeenBP=$44556677);end;
procedure Guards;
var A,B:Integer;
begin for A:=0 to 11 do begin for B:=0 to 15 do begin Check(Buffers[A].Pre[B]=$A5);Check(Buffers[A].Post[B]=$A5);end;
 for B:=Sizes[A]to 511 do Check(Buffers[A].Data[B]=$A5);end;
 for B:=0 to 15 do begin Check(Vertices.Pre[B]=$A5);Check(Vertices.Post[B]=$A5);end;end;
function Near(A,B:Single):Boolean;begin Result:=Abs(A-B)<0.0001;end;
procedure Same(const A,B:TCliffVector);begin Check(A.X=B.X);Check(A.Y=B.Y);Check(A.Z=B.Z);Check(A.W=B.W);end;
function Golden(U,W:Single;const H:TCliffVector):Single;
begin if U+W<=1 then Result:=(1-U-W)*H.X+U*H.Y+W*H.Z else Result:=(1-W)*H.Y+(1-U)*H.Z+(U+W-1)*H.W;end;
procedure Test;
var A,B:Integer;Before:TCliffVector;Expected,U,W,Base:Single;Other:TObject;
begin
 FillChar(Buffers,SizeOf(Buffers),$A5);FillChar(Vertices,SizeOf(Vertices),$A5);
 for A:=0 to 11 do begin Sizes[A]:=4;end;Sizes[0]:=$10C;Sizes[1]:=$10C;Sizes[2]:=$A4;Sizes[3]:=$A4;Sizes[4]:=40;Sizes[5]:=40;Sizes[6]:=16;Sizes[7]:=16;Sizes[8]:=12;Sizes[9]:=4;
 for A:=0 to 11 do FillChar(Buffers[A].Data,Sizes[A],0);
 V:=TCliffBlockView(@Buffers[0].Data);S:=TCliffBlockView(@Buffers[1].Data);Model:=TCliffSceneObjectView(@Buffers[2].Data);OtherModel:=TCliffSceneObjectView(@Buffers[3].Data);
 ScaleCoord:=TCliffCoordinatesView(@Buffers[4].Data);PositionCoord:=TCliffCoordinatesView(@Buffers[5].Data);Meshes:=TCliffMeshListView(@Buffers[6].Data);Mesh:=TCliffMeshView(@Buffers[7].Data);Points:=TCliffVerticesView(@Buffers[8].Data);Material:=TCliffMaterialView(@Buffers[9].Data);
 PCard(V)^:=Cardinal(Image)+$44E308;PCard(S)^:=Cardinal(Image)+$44E308;
 ModelVMT[2]:=@OnModelAssign;ModelVMT[$A0 div 4]:=@OnChanged;ModelVMT[$BC div 4]:=@OnMeshes;PCard(Model)^:=Cardinal(@ModelVMT);PCard(OtherModel)^:=Cardinal(@ModelVMT);
 V.Model:=Model;S.Model:=OtherModel;Model.Scale:=ScaleCoord;Model.Position:=PositionCoord;Model.Material:=Material;Mesh.Vertices:=Points;Meshes.Count:=1;Points.Count:=25;
 try
 for I:=-8 to 8 do begin
  S.Active:=Odd(I);S.MaterialName:='cliff-material';S.ResourceFile:='owned-model';S.Name:='owned-cliff';S.MaterialIndex:=I;S.NativeContext:=Pointer($12345678);S.NativeFC:=I+1;S.Native100:=I+2;S.Native104:=I+3;S.Native108:=I+4;
  S.Scale.X:=I;S.Scale.Y:=I+1;S.Scale.Z:=I+2;S.Scale.W:=I+3;S.Position:=S.Scale;S.CornerHeights:=S.Scale;S.HeightDelta:=S.Scale;
  Argument:=S;MethodAddress:=Pointer(Cardinal(Image)+$44F3F0);Invoke;Inc(Calls);ABI;
  Check(V.Active=S.Active);Same(V.Scale,S.Scale);Same(V.Position,S.Position);Same(V.CornerHeights,S.CornerHeights);Same(V.HeightDelta,S.HeightDelta);Check(V.MaterialName=S.MaterialName);Check(V.ResourceFile=S.ResourceFile);Check(V.Name=S.Name);Check(V.NativeContext=S.NativeContext);Check(V.MaterialIndex=I);Check(V.NativeFC=I+1);Check(V.Native100=I+2);Check(V.Native104=I+3);Check(V.Native108=I+4);
  Other:=TObject.Create;try Before:=V.Scale;Assign(V,Other);Inc(Calls);Same(V.Scale,Before);finally Other.Free;end;
  SetName(V,'renamed');Inc(Calls);Check(V.Name='renamed');SetMaterialName(V,'terrain');Inc(Calls);Check(V.MaterialName='terrain');Check(SeenName='terrain');SetMaterialIndex(V,I);Inc(Calls);Check(V.MaterialIndex=I);Check(SeenMaterialIndex=I);Check(SeenModelIndex=I);
  Input.X:=I+1;Input.Y:=I+2;Input.Z:=I+3;Input.W:=I+4;SetPosition(V,Input);Inc(Calls);Same(V.Position,Input);Same(LastPosition,Input);
  for J:=-2 to 2 do begin Input.X:=J;Input.Y:=2;Input.Z:=3;Input.W:=4;V.Scale.X:=77;V.Scale.Y:=78;V.Scale.Z:=79;V.Scale.W:=80;Before:=V.Scale;Argument:=@Input;MethodAddress:=Pointer(Cardinal(Image)+$44F690);Invoke;Inc(Calls);ABI;
   if((not Edited)and(J<>0))or(Edited and(J>0))then begin Same(V.Scale,Input);Same(LastScale,Input);end else Same(V.Scale,Before);
  end;
  for A:=0 to 4 do for B:=0 to 4 do begin N:=A*5+B;Vertices.Data[N].X:=I+N/4;Vertices.Data[N].Y:=A/4;Vertices.Data[N].Z:=B/4;end;
  ScaleCoord.ScaleAxis20:=2;V.CornerHeights.X:=0;V.CornerHeights.Y:=0;V.CornerHeights.Z:=0;V.CornerHeights.W:=0;
  Input.X:=I;Input.Y:=I+1;Input.Z:=-2*I;Input.W:=I-3;Changed:=0;Extents:=0;Argument:=@Input;MethodAddress:=Pointer(Cardinal(Image)+$44F640);Invoke;Inc(Calls);ABI;Same(V.CornerHeights,Input);Same(V.HeightDelta,Input);Check(Changed=1);Check(Extents=1);
  for A:=0 to 4 do for B:=0 to 4 do begin N:=A*5+B;U:=A/4;W:=B/4;Base:=I+N/4;Expected:=Base-Golden(U,W,Input)/2;Check(Near(Vertices.Data[N].X,Expected));Check(Vertices.Data[N].Y=U);Check(Vertices.Data[N].Z=W);end;
  Changed:=0;Extents:=0;SetCorners(V,Input);Inc(Calls);Check(Changed=0);Check(Extents=0);
  Meshes.Count:=0;ApplyHeight(V);Inc(Calls);Check(Changed=1);Check(Extents=1);Meshes.Count:=1;
  Guards;
 end;
 finally V.Name:='';V.MaterialName:='';V.ResourceFile:='';S.Name:='';S.MaterialName:='';S.ResourceFile:='';SeenName:='';end;
end;
begin
 Edited:=ParamStr(2)='1';LoadOwnedImage;
 Assign:=TAssign(Pointer(Cardinal(Image)+$44F3F0));SetName:=TName(Pointer(Cardinal(Image)+$44F628));SetCorners:=TOneVector(Pointer(Cardinal(Image)+$44F640));SetScale:=TOneVector(Pointer(Cardinal(Image)+$44F690));SetPosition:=TOneVector(Pointer(Cardinal(Image)+$44F6E8));SetMaterialName:=TName(Pointer(Cardinal(Image)+$44F710));SetMaterialIndex:=TIndex(Pointer(Cardinal(Image)+$44F740));ApplyHeight:=TPlain(Pointer(Cardinal(Image)+$44FA40));
 PatchEntry($5454,@OnAnsiAssign);PatchEntry($CAB18,@OnParentAssign);PatchEntry($490CD0,@OnCoordinates);PatchEntry($EF2C0,@OnMaterialName);PatchEntry($EF2AC,@OnMaterialIndex);PatchEntry($1098C4,@OnModelIndex);PatchEntry($109758,@OnExtents);PatchEntry($FB2F0,@OnMesh);PatchEntry($A9D98,@OnVertex);PatchEntry($A9F04,@OnAddScaled);
 Check(FlushInstructionCache(GetCurrentProcess,Image,ImageSize));Test;Check(VirtualFree(Image,0,MEM_RELEASE));Raw.Free;
 WriteLn('{"checks":',Checks,',"native_entry_invocations":',Calls,',"modeled_calls":',ModelCalls,',"entry_executed":false}');
end.
'''
def program(root,rows):
 sp=importlib.util.spec_from_file_location('_cliff83_loader',root/'decomp/experiments/scene-profiles-62/mapped_fixture.py');m=importlib.util.module_from_spec(sp);sp.loader.exec_module(m);src=m.PROGRAM;helpers=src[src.index('function U16'):src.index('function OnReadInteger')];reloc=src[src.index('procedure RelocateImage'):src.index('procedure LoadOwnedImage')];image=src[src.index('procedure LoadOwnedImage'):src.index(' ReaderAddress:=')]+'\nend;\n'
 saves=[];checks=[];offset=0
 for q in rows:
  rva=q['va']-0x400000;size=q['size'];saves.append(f'Move(PByte(Cardinal(Image)+${rva:X})^,Saved[{offset}],{size});');checks.append(f'for N:=0 to {size-1} do Check(PByte(Cardinal(Image)+${rva:X}+Cardinal(N))^=Saved[{offset}+N]);');offset+=size
 assert len(rows)==9 and offset==1237
 header=HEADER.replace('procedure Check(B:Boolean);',f'var Saved:array[0..{offset-1}]of Byte;\nprocedure Check(B:Boolean);')
 tail=TAIL.replace('Check(FlushInstructionCache(GetCurrentProcess,Image,ImageSize));Test;Check(VirtualFree', '\n'.join(saves)+'\nCheck(FlushInstructionCache(GetCurrentProcess,Image,ImageSize));Test;'+ '\n'.join(checks)+'\nCheck(VirtualFree')
 spec=importlib.util.spec_from_file_location('_assets83_cliff_patch_contract',Path(__file__).with_name('fixture_contracts.py'));guard=importlib.util.module_from_spec(spec);spec.loader.exec_module(guard)
 return guard.protect(header+helpers+reloc+image+tail,root,rows)

def run(root,project,cfg,compiler,images,rows):
 directory=project/cfg['source_directory'];(directory/'Cliff83OwnedChecks.dpr').write_bytes(program(root,rows).encode());settings=copy.deepcopy(cfg);settings.update(entry_point='Cliff83OwnedChecks.dpr',output_image='Cliff83OwnedChecks.exe');compiler(project,settings);results=[]
 for path,flag in images:
  value=subprocess.run([str(directory/'build/Cliff83OwnedChecks.exe'),str(path),flag],cwd=directory,capture_output=True,text=True,timeout=30);assert value.returncode==0,(value.stdout,value.stderr);results.append(json.loads(value.stdout))
 return dict(results=results,entry_executed=False,constructor_executed=False,scope='Owned original-RTTI cliff views, explicit parent/child/material/list/parser-boundary models, actual native pure vector/plane helpers, four-corner mesh deformation against an independent barycentric oracle, source scale-policy edit and guarded borrowed buffers. No source-view allocation, renderer, game or owning native lifetime.')
