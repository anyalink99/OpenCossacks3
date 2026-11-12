"""Execute four unchanged installed bodies from owned mapped complete EXEs."""
import copy,json,subprocess
import build
loader=build.load('_terrain92_loader62',build.D/'experiments/scene-profiles-62/mapped_fixture.py')
HEADER=r'''program Terrain92Mapped;
{$APPTYPE CONSOLE}{$IMAGEBASE $10000000}{$R-}{$Q-}{$C-}{$B-}
uses Windows,SysUtils,Classes,TerrainQueries92;
type PCard=^Cardinal;TSetter=procedure(Owner:Pointer;Value:Integer);
var Raw:TMemoryStream;Image:Pointer;ImageSize:Cardinal;
 Checks,Calls,BoundaryCalls,I,J,K,X,Y,Width,Height,Expected,SeenX,SeenY:Integer;
 Buffer,Before:array[-16..255]of Byte;Tile:TTerrainTile92;
 Owner:Pointer;Address:Pointer;SetWidth,SetHeight:TSetter;Seen:Byte;
 BeforeSP,AfterSP,BeforeFS,AfterFS,SeenBX,SeenSI,SeenDI,SeenBP:Cardinal;
 Edited:Boolean;Code:array[0..224]of Byte;CodePositions:array[0..224]of Pointer;CodeCount:Integer;
procedure Check(B:Boolean);begin Inc(Checks);if not B then begin WriteLn('Terrain92 failure ',Checks,' x=',X,' y=',Y,' w=',Width,' h=',Height,' k=',K);Halt(71);end;end;
procedure OnResize(Self:Pointer;A,B:Integer);
begin Check(Self=Owner);SeenX:=A;SeenY:=B;Inc(BoundaryCalls);end;
function OnCell(Self:Pointer;A,B:Cardinal):TTerrainTile92;
begin Check(Self=Pointer($12345678));Check(A=Cardinal(X)shr 1);Check(B=Cardinal(Y)shr 1);Inc(BoundaryCalls);Result:=Tile;end;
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
 mov eax,Owner
 mov edx,X
 mov ecx,Y
 call dword ptr [Address]
 mov Seen,al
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
procedure SaveBody(RVA,Size:Integer);
var N:Integer;
begin for N:=0 to Size-1 do begin CodePositions[CodeCount]:=Pointer(Cardinal(Image)+Cardinal(RVA+N));Code[CodeCount]:=PByte(CodePositions[CodeCount])^;Inc(CodeCount);end;end;
procedure Test;
var A,B,N,OldCalls,LimitY:Integer;
begin
 for A:=0 to 1 do for B:=0 to 1 do begin Tile.Heights[A,B]:=ShortInt(-128+A*100+B*27);Tile.Occupied[A,B]:=(A<>B);end;
 for I:=0 to 3 do begin
  Width:=I;Height:=4-I;FillChar(Buffer,SizeOf(Buffer),$A5);Owner:=@Buffer[0];
  PCard(Cardinal(Owner)+$C8)^:=$12345678;PInteger(Cardinal(Owner)+$D4)^:=Width;PInteger(Cardinal(Owner)+$D8)^:=Height;Move(Buffer,Before,SizeOf(Buffer));
  SetWidth(Owner,17);Inc(Calls);Check(SeenX=17);if Edited then Check(SeenY=Width)else Check(SeenY=Height);
  SetHeight(Owner,-19);Inc(Calls);Check(SeenX=Width);Check(SeenY=-19);
  for K:=0 to 1 do for X:=-2 to 8 do for Y:=-2 to 8 do begin
   if K=0 then begin Address:=Pointer(Cardinal(Image)+$40E1A4);LimitY:=Height*2;end
   else begin Address:=Pointer(Cardinal(Image)+$40E208);LimitY:=Width*2;end;
   OldCalls:=BoundaryCalls;Invoke;Inc(Calls);
   Check(BeforeSP=AfterSP);Check(BeforeFS=AfterFS);Check(SeenBX=$11223344);Check(SeenSI=$22334455);Check(SeenDI=$33445566);Check(SeenBP=$44556677);
   Expected:=0;
   if(X>=0)and(Y>=0)and(X<Width*2)and(Y<LimitY)then begin
    if K=0 then Expected:=Byte(Tile.Heights[X and 1,Y and 1])else Expected:=Ord(Tile.Occupied[X and 1,Y and 1]);Check(BoundaryCalls=OldCalls+1);
   end else Check(BoundaryCalls=OldCalls);
   Check(Seen=Expected);
   for N:=Low(Buffer)to High(Buffer)do Check(Buffer[N]=Before[N]);
  end;
 end;
 for N:=0 to CodeCount-1 do Check(PByte(CodePositions[N])^=Code[N]);
end;
begin
 Edited:=ParamStr(2)='1';LoadOwnedImage;
 SetWidth:=TSetter(Cardinal(Image)+$40CFB0);SetHeight:=TSetter(Cardinal(Image)+$40CFBC);
 PatchEntry($40CF5C,@OnResize);PatchEntry($42ED00,@OnCell);
 SaveBody($40CFB0,12);SaveBody($40CFBC,14);SaveBody($40E1A4,99);SaveBody($40E208,100);
 Check(FlushInstructionCache(GetCurrentProcess,Image,ImageSize));Test;
 Check(VirtualFree(Image,0,MEM_RELEASE));Raw.Free;
 WriteLn('{"checks":',Checks,',"installed_calls":',Calls,',"modeled_calls":',BoundaryCalls,',"entry_executed":false,"game_executed":false}');
end.
'''
def program():
 p=loader.PROGRAM;helpers=p[p.index('function U16'):p.index('function OnReadInteger')];relocation=p[p.index('procedure RelocateImage'):p.index('procedure LoadOwnedImage')];image=p[p.index('procedure LoadOwnedImage'):p.index(' ReaderAddress:=')]+'\nend;\n'
 return HEADER.replace('procedure OnResize',helpers+relocation+image+'procedure OnResize',1)
def run(project,cfg,images):
 directory=project/build.UNIT;(directory/'Terrain92Mapped.dpr').write_bytes(program().encode());settings=copy.deepcopy(cfg);settings.update(entry_point='Terrain92Mapped.dpr',output_image='Terrain92Mapped.exe');build.base.carrier_compile.compile_carrier(project,settings);results=[]
 for path,flag in images:
  result=subprocess.run([str(directory/'build/Terrain92Mapped.exe'),str(path),flag],cwd=directory,capture_output=True,text=True,timeout=30);assert result.returncode==0,(result.stdout,result.stderr);results.append(json.loads(result.stdout))
 return dict(images=results,installed_bodies_exercised=4,installed_entry_patches=0,modeled_native_entries=[0x80cf5c,0x82ed00],scope='Four actual full-EXE terrain bodies; 4 distinct width/height pairs, negative/inside/outside coordinates, signed tile heights, occupied bits, native integer predicate without patching, original width-based Y occupancy bound, full object and outer guards, nonvolatile registers/stack/FS on both readers, unchanged selected code. Resize and 13-byte tile result are explicit models. No PE entry, game, renderer or native allocation/ownership.')
