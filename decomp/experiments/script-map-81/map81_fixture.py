"""Owned installed-body CPU fixtures; explicit models, no PE entry or game."""
import copy,json,subprocess
import build
loader=build.load('_map81_owned_loader62',build.D/'experiments/scene-profiles-62/mapped_fixture.py')

HEADER=r'''program Map81MappedChecks;
{$APPTYPE CONSOLE}{$IMAGEBASE $10000000}{$R-}{$Q-}{$C-}
uses Windows,Classes,SysUtils,ScriptMapNative81;
type PCard=^Cardinal;PShort=^ShortString;
 TBounds=function(H:TMapHeightValuesView;X,Y:Integer):Boolean;
 TReindex=procedure(N:TMapTrackNodesView);
 TSpan=procedure(Index:Integer;Radius:Byte;var First,Last:Integer);
 TCenter=function(Index:Integer):Single;
 TRadius=function(Radius:Byte):Integer;
 TByIndex=function(Index:Integer):Integer;stdcall;
 TByPosition=function(X,Y,Z:Single):Integer;stdcall;
 TPosition=procedure(Handle:Integer;var X,Y,Z:Single);stdcall;
 TNeighbour=function(Handle,Index:Integer):Integer;stdcall;
 TIdentifier=function:AnsiString;stdcall;
 TBuffer=record Pre:array[0..15]of Byte;Data:array[0..383]of Byte;Post:array[0..15]of Byte;end;
var Raw:TMemoryStream;Image:Pointer;ImageSize:Cardinal;Checks,Calls,ModelCalls,I,J,K,PendingIndex,Returned:Integer;
 Buffers:array[0..7]of TBuffer;Ctx:TMapContextView;World:TMapWorldView;Grid:TMapGridView;Owner:TMapGridOwnerView;Archive:TMapTrackArchiveView;Nodes:TMapTrackNodesView;Node:TMapTrackNodeView;Neighbours:TMapNeighboursView;
 Height:TMapHeightValuesView;HeightBuffer:TBuffer;NodeArray:array[0..2]of TMapTrackNodeView;
 NativeCellBounds,NativeCentered:TBounds;NativeReindex:TReindex;NativeSpan:TSpan;NativeCenter:TCenter;NativeRadius:TRadius;A,B,R,ExpectedR:Integer;
 Saved:array[0..4095]of Byte;SavedAt:array[0..4095]of PByte;SavedCount:Integer;
 Edited,Present:Boolean;X,Y,Z:Single;Name:AnsiString;
 ByIndex:TByIndex;ByPosition:TByPosition;PositionByIndex,PositionByHandle:TPosition;Neighbour:TNeighbour;Identifier:TIdentifier;IndexAddress:Pointer;
 BeforeSP,AfterSP,BeforeFS,AfterFS,SeenBX,SeenSI,SeenDI,SeenBP:Cardinal;
procedure Check(B:Boolean);begin Inc(Checks);if not B then begin WriteLn('Map81 assertion ',Checks,' I=',I,' J=',J,' R=',R,' ExpectedR=',ExpectedR,' A=',A,' B=',B);Halt(1);end;end;
function OnContext:TMapContextView;begin Inc(ModelCalls);Result:=Ctx;end;
function OnResolve(C:TMapContextView;Handle:Integer):TMapTrackNodeView;begin Inc(ModelCalls);Check(C=Ctx);Check(Handle=117);if Present then Result:=Node else Result:=nil;end;
function OnNodes(A:TMapTrackArchiveView):TMapTrackNodesView;begin Inc(ModelCalls);Check(A=Archive);Result:=Nodes;end;
function OnItem(N:TMapTrackNodesView;Index:Integer):TMapTrackNodeView;begin Inc(ModelCalls);Check(N=Nodes);Check((Index>=0)and(Index<3));Result:=Node;end;
function OnNearest(N:TMapTrackNodesView;const V:TMapVector3):TMapTrackNodeView;begin Inc(ModelCalls);Check(N=Nodes);Check(V.X=I);Check(V.Y=I+1);Check(V.Z=I+2);Result:=Node;end;
function OnNeighbour(N:TMapNeighboursView;Index:Integer):TMapTrackNodeView;begin Inc(ModelCalls);Check(N=Neighbours);Check(Index=2);Result:=Node;end;
procedure OnShort(var Value:AnsiString;const Prefix);begin Inc(ModelCalls);Value:=PShort(@Prefix)^;end;
function OnVector(X,Y,Z:Single):TMapVector3;begin Inc(ModelCalls);Result.X:=X;Result.Y:=Y;Result.Z:=Z;end;
procedure InvokeIndex;assembler;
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
 push PendingIndex
 call dword ptr [IndexAddress]
 mov Returned,eax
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

function OnIntegerRange(Value,First,Last:Integer):Boolean;begin Inc(ModelCalls);Result:=(Value>=First)and(Value<=Last);end;
function OnNearestInteger(Value:Single):Integer;begin Inc(ModelCalls);Result:=Trunc(Value+0.5);end;
procedure SaveBody(RVA:Cardinal;Count:Integer);var N:Integer;begin for N:=0 to Count-1 do begin Check(SavedCount<4096);SavedAt[SavedCount]:=PByte(Cardinal(Image)+RVA+Cardinal(N));Saved[SavedCount]:=SavedAt[SavedCount]^;Inc(SavedCount);end;end;
'''
TESTS=r'''
procedure Test;
begin
 FillChar(Buffers,SizeOf(Buffers),$A5);
 Ctx:=TMapContextView(@Buffers[0].Data);World:=TMapWorldView(@Buffers[1].Data);Grid:=TMapGridView(@Buffers[2].Data);Owner:=TMapGridOwnerView(@Buffers[3].Data);Archive:=TMapTrackArchiveView(@Buffers[4].Data);Nodes:=TMapTrackNodesView(@Buffers[5].Data);Node:=TMapTrackNodeView(@Buffers[6].Data);Neighbours:=TMapNeighboursView(@Buffers[7].Data);
 Ctx.World:=World;World.Grid:=Grid;Grid.Owner:=Owner;Owner.TrackArchive:=Archive;Nodes.Count:=3;Node.Neighbours:=Neighbours;PShort(@Grid.UniqueIdLength)^:='map-81-pilot';
 for I:=-64 to 64 do begin
  Node.Position.X:=I;Node.Position.Y:=I+1;Node.Position.Z:=I+2;
  for J:=-2 to 4 do begin
   PendingIndex:=J;InvokeIndex;Inc(Calls);
   if(J>=0)and(J<3)then Check(Returned=Integer(Node))else Check(Returned=0);
   Check(BeforeSP=AfterSP);Check(BeforeFS=AfterFS);Check(SeenBX=$11223344);Check(SeenSI=$22334455);Check(SeenDI=$33445566);Check(SeenBP=$44556677);
   PositionByIndex(J,X,Y,Z);Inc(Calls);if(J>=0)and(J<3)then begin Check(X=I);Check(Y=I+1);Check(Z=I+2);end else begin Check(X=0);Check(Y=0);Check(Z=0);end;
  end;
  for J:=0 to 1 do begin
   Present:=J<>0;PositionByHandle(117,X,Y,Z);Inc(Calls);
   if Present then begin if Edited then Check(X=I+2)else Check(X=I);Check(Y=I+1);Check(Z=I+2);end else begin Check(X=0);Check(Y=0);Check(Z=0);end;
   if Present then Check(Neighbour(117,2)=Integer(Node))else Check(Neighbour(117,2)=0);Inc(Calls);
  end;
  Check(ByPosition(I,I+1,I+2)=Integer(Node));Inc(Calls);Name:=Identifier;Check(Name='map-81-pilot');Inc(Calls);
  for J:=0 to 7 do for K:=0 to 15 do begin Check(Buffers[J].Pre[K]=$A5);Check(Buffers[J].Post[K]=$A5);end;
 end;

 FillChar(HeightBuffer,SizeOf(HeightBuffer),$A5);Height:=TMapHeightValuesView(@HeightBuffer.Data);Height.Width:=8;Height.Height:=6;
 for I:=-12 to 12 do for J:=-10 to 10 do begin
  Check(NativeCellBounds(Height,I,J)=((I>=0)and(I<8)and(J>=0)and(J<6)));Inc(Calls);
  Check(NativeCentered(Height,I,J)=((I>=-4)and(I<=4)and(J>=-3)and(J<=3)));Inc(Calls);
 end;
 NodeArray[0]:=Node;NodeArray[1]:=Node;NodeArray[2]:=Node;Nodes.Items:=PMapNodeArray(@NodeArray);Nodes.Count:=3;Node.Index:=-9;NativeReindex(Nodes);Inc(Calls);Check(Node.Index=2);
 Nodes.Count:=0;NativeReindex(Nodes);Inc(Calls);Check(Node.Index=2);
 for I:=-16 to 16 do for J:=0 to 7 do begin
  ExpectedR:=Trunc(J/2+0.5)*2+1;R:=NativeRadius(J);Inc(Calls);Check(R=ExpectedR);
  NativeSpan(I,J,A,B);Inc(Calls);if Odd(I)then begin Check(A=-(R-1));Check(B=R);end else begin Check(A=-R);Check(B=R-1);end;
  X:=NativeCenter(I);Inc(Calls);if Odd(I)then Check(X=I+1)else Check(X=I-1);
 end;
 for I:=0 to 15 do begin Check(HeightBuffer.Pre[I]=$A5);Check(HeightBuffer.Post[I]=$A5);end;
 for I:=0 to SavedCount-1 do Check(SavedAt[I]^=Saved[I]);
end;
begin
 Edited:=ParamStr(2)='1';LoadOwnedImage;
 ByIndex:=TByIndex(Pointer(Cardinal(Image)+$28A670));IndexAddress:=Pointer(Cardinal(Image)+$28A670);
 ByPosition:=TByPosition(Pointer(Cardinal(Image)+$28A6B0));PositionByIndex:=TPosition(Pointer(Cardinal(Image)+$28A6F0));
 PositionByHandle:=TPosition(Pointer(Cardinal(Image)+$28A8F8));Neighbour:=TNeighbour(Pointer(Cardinal(Image)+$28A8CC));Identifier:=TIdentifier(Pointer(Cardinal(Image)+$28A5A0));
 PatchEntry($305944,@OnContext);PatchEntry($3063AC,@OnResolve);PatchEntry($3E5FA8,@OnNodes);PatchEntry($3E4A40,@OnItem);PatchEntry($3E4D2C,@OnNearest);PatchEntry($24D50,@OnNeighbour);PatchEntry($5664,@OnShort);PatchEntry($A2144,@OnVector);
 NativeCellBounds:=TBounds(Pointer(Cardinal(Image)+$42EB88));NativeCentered:=TBounds(Pointer(Cardinal(Image)+$42EB00));NativeReindex:=TReindex(Pointer(Cardinal(Image)+$3E4AFC));
 NativeSpan:=TSpan(Pointer(Cardinal(Image)+$42DFF4));NativeCenter:=TCenter(Pointer(Cardinal(Image)+$42E02C));NativeRadius:=TRadius(Pointer(Cardinal(Image)+$42DFC8));
 PatchEntry($10FBA0,@OnIntegerRange);PatchEntry($A6A6C,@OnNearestInteger);
 Check(FlushInstructionCache(GetCurrentProcess,Image,ImageSize));__SAVE_BODIES__ Test;Check(Calls=4424);Check(VirtualFree(Image,0,MEM_RELEASE));Raw.Free;
 WriteLn('{"checks":',Checks,',"installed_calls":',Calls,',"modeled_calls":',ModelCalls,',"entry_executed":false}');end.
'''

def program():
    p=loader.PROGRAM;helpers=p[p.index('function U16'):p.index('function OnReadInteger')];relocation=p[p.index('procedure RelocateImage'):p.index('procedure LoadOwnedImage')];image=p[p.index('procedure LoadOwnedImage'):p.index(' ReaderAddress:=')]+'\nend;\n'
    sample={0x68a670,0x68a6b0,0x68a6f0,0x68a8f8,0x68a8cc,0x68a5a0,0x82eb88,0x82eb00,0x7e4afc,0x82dff4,0x82e02c,0x82dfc8};rows=[q for q in build.read('api.json')if q['va']in sample];assert len(rows)==12
    save='\n'.join('SaveBody($%X,%d);'%(q['va']-0x400000,q['size'])for q in rows)
    return HEADER+helpers+relocation+image+TESTS.replace('__SAVE_BODIES__',save)

def run(project,cfg,baseline,edited):
    directory=project/build.UNIT;(directory/'Map81MappedChecks.dpr').write_bytes(program().encode());settings=copy.deepcopy(cfg);settings.update(entry_point='Map81MappedChecks.dpr',output_image='Map81MappedChecks.exe');build.base.carrier_compile.compile_carrier(project,settings);results=[]
    for path,flag in [(baseline,'0'),(edited,'1')]:
        result=subprocess.run([str(directory/'build/Map81MappedChecks.exe'),str(path),flag],cwd=directory,capture_output=True,text=True,timeout=30);assert result.returncode==0,(result.stdout,result.stderr);results.append(json.loads(result.stdout))
    return dict(baseline=results[0],edited=results[1],installed_bodies_exercised=12,selected_entry_patches=0,modeled_native_entries=[0x705944,0x7063AC,0x7E5FA8,0x7E4A40,0x7E4D2C,0x424D50,0x405664,0x4A2144,0x50FBA0,0x4A6A6C],scope='Actual twelve installed bodies from each complete EXE. Six Script track/map callbacks plus native grid boundary predicates, node reindex, pattern radius/span/center. Valid/nil/out-of-bounds/parity paths; guards, stack/FS/nonvolatile registers and unchanged selected code. Explicit context/lookup/vector/string/range/round models. No natural frames, game/VM/GUI, native owning lifetimes or PE entry.')
