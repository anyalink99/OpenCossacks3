"""Owned complete-image invalidation fixture; no engine allocator or PE entry."""
import copy,json,subprocess
import build
loader=build.load('_cache93_loader62',build.D/'experiments/scene-profiles-62/mapped_fixture.py')
HEADER=r'''program Cache93Mapped;
{$APPTYPE CONSOLE}{$IMAGEBASE $10000000}{$R-}{$Q-}{$C-}{$B-}
uses Windows,SysUtils,Classes,HeightFieldCache93;
type PCard=^Cardinal;
var Raw:TMemoryStream;Image:Pointer;ImageSize:Cardinal;
 Checks,Calls,I,J,K,W,H,N,A,B,Expected:Integer;
 Buffer,Before:array[-16..435]of Byte;Grid:array[0..103]of Byte;
 Sector,OldSector:array[0..3,-16..63]of Byte;
 S:TSectorRows93;Heights:TCornerHeightRows93;Marks:TCornerMarkRows93;
 Owner,Address:Pointer;Edited,Active:Boolean;Code:array[0..232]of Byte;RebuildCode:array[0..400]of Byte;ReleaseCode:array[0..149]of Byte;
 BeforeSP,AfterSP,BeforeFS,AfterFS,SeenBX,SeenSI,SeenDI,SeenBP:Cardinal;
procedure Check(V:Boolean);begin Inc(Checks);if not V then begin WriteLn('Cache93 failure ',Checks,' k=',K,' w=',W,' h=',H);Halt(71);end;end;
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
 call dword ptr [Address]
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
procedure Test;
begin
 FillChar(Buffer,SizeOf(Buffer),$A5);FillChar(Grid,SizeOf(Grid),$A6);
 FillChar(Sector,SizeOf(Sector),$A7);Move(Sector,OldSector,SizeOf(Sector));
 Owner:=@Buffer[0];PInteger(@Grid[4])^:=W;PInteger(@Grid[8])^:=H;
 PCard(Cardinal(Owner)+$A0)^:=Cardinal(@Grid[0]);
 SetLength(S,2,2);for A:=0 to 1 do for B:=0 to 1 do S[A,B]:=TSectorView93(@Sector[A*2+B,0]);
 SetLength(Heights,W,H);SetLength(Marks,W*2,H*2);
 for A:=0 to W-1 do for B:=0 to H-1 do Heights[A,B]:=1234;
 for A:=0 to W*2-1 do for B:=0 to H*2-1 do Marks[A,B]:=42;
 PCard(Cardinal(Owner)+$130)^:=0;if K and 1<>0 then PCard(Cardinal(Owner)+$130)^:=Cardinal(Pointer(S));
 PInteger(Cardinal(Owner)+$134)^:=2;PInteger(Cardinal(Owner)+$138)^:=2;
 PCard(Cardinal(Owner)+$140)^:=0;if K and 2<>0 then PCard(Cardinal(Owner)+$140)^:=Cardinal(Pointer(Heights));
 PCard(Cardinal(Owner)+$144)^:=0;if K and 4<>0 then PCard(Cardinal(Owner)+$144)^:=Cardinal(Pointer(Marks));
 Move(Buffer,Before,SizeOf(Buffer));Address:=Pointer(Cardinal(Image)+$417F70);Invoke;Inc(Calls);
 Check(BeforeSP=AfterSP);Check(BeforeFS=AfterFS);Check(SeenBX=$11223344);Check(SeenSI=$22334455);Check(SeenDI=$33445566);Check(SeenBP=$44556677);
 for N:=Low(Buffer)to High(Buffer)do if N=$169 then Check(Buffer[N]=1)else Check(Buffer[N]=Before[N]);
 for A:=0 to 3 do for N:=-16 to 63 do if(N=$24)and(K and 1<>0)then Check(Sector[A,N]=1)else Check(Sector[A,N]=OldSector[A,N]);
 Active:=(K and 6=6)and(W>0)and(H>0);
 for A:=0 to W-1 do for B:=0 to H-1 do begin Expected:=1234;if Active then if Edited then Expected:=-3 else Expected:=-2;Check(Heights[A,B]=Expected);end;
 for A:=0 to W*2-1 do for B:=0 to H*2-1 do begin Expected:=42;if Active then Expected:=-1;Check(Marks[A,B]=Expected);end;
 { Actual release with empty counts and nil arrays: no native allocation/free. }
 PInteger(Cardinal(Owner)+$134)^:=0;PInteger(Cardinal(Owner)+$138)^:=0;
 PCard(Cardinal(Owner)+$140)^:=0;PCard(Cardinal(Owner)+$144)^:=0;
 Buffer[$148]:=$A4;Buffer[$169]:=0;Move(Buffer,Before,SizeOf(Buffer));
 Address:=Pointer(Cardinal(Image)+$4185F0);Invoke;Inc(Calls);
 Check(BeforeSP=AfterSP);Check(BeforeFS=AfterFS);Check(SeenBX=$11223344);Check(SeenSI=$22334455);Check(SeenDI=$33445566);Check(SeenBP=$44556677);
 for N:=Low(Buffer)to High(Buffer)do if N=$148 then Check(Buffer[N]=$A5)else if N=$169 then Check(Buffer[N]=1)else Check(Buffer[N]=Before[N]);
 { Actual rebuild no-op branch: bit zero clear. }
 Buffer[$148]:=$A4;Move(Buffer,Before,SizeOf(Buffer));Address:=Pointer(Cardinal(Image)+$41805C);Invoke;Inc(Calls);
 Check(BeforeSP=AfterSP);Check(BeforeFS=AfterFS);Check(SeenBX=$11223344);Check(SeenSI=$22334455);Check(SeenDI=$33445566);Check(SeenBP=$44556677);
 for N:=Low(Buffer)to High(Buffer)do Check(Buffer[N]=Before[N]);
end;
begin
 Edited:=ParamStr(2)='1';LoadOwnedImage;Address:=Pointer(Cardinal(Image)+$417F70);Move(Address^,Code,SizeOf(Code));
 Move(PByte(Cardinal(Image)+$41805C)^,RebuildCode,SizeOf(RebuildCode));Move(PByte(Cardinal(Image)+$4185F0)^,ReleaseCode,SizeOf(ReleaseCode));
 Check(FlushInstructionCache(GetCurrentProcess,Image,ImageSize));
 for K:=0 to 7 do for W:=0 to 3 do for H:=0 to 3 do Test;
 for N:=0 to High(Code)do Check(PByte(Cardinal(Image)+$417F70+Cardinal(N))^=Code[N]);
 for N:=0 to High(RebuildCode)do Check(PByte(Cardinal(Image)+$41805C+Cardinal(N))^=RebuildCode[N]);
 for N:=0 to High(ReleaseCode)do Check(PByte(Cardinal(Image)+$4185F0+Cardinal(N))^=ReleaseCode[N]);
 S:=nil;Heights:=nil;Marks:=nil;
 Check(VirtualFree(Image,0,MEM_RELEASE));Raw.Free;
 WriteLn('{"checks":',Checks,',"installed_calls":',Calls,',"entry_executed":false,"game_executed":false}');
end.
'''
def program():
 p=loader.PROGRAM;helpers=p[p.index('function U16'):p.index('function OnReadInteger')];relocation=p[p.index('procedure RelocateImage'):p.index('procedure LoadOwnedImage')];image=p[p.index('procedure LoadOwnedImage'):p.index(' ReaderAddress:=')]+'\nend;\n'
 return HEADER.replace('procedure Invoke;',helpers+relocation+image+'procedure Invoke;',1)
def run(project,cfg,images):
 directory=project/build.UNIT;(directory/'Cache93Mapped.dpr').write_bytes(program().encode());settings=copy.deepcopy(cfg);settings.update(entry_point='Cache93Mapped.dpr',output_image='Cache93Mapped.exe');build.base.carrier_compile.compile_carrier(project,settings);results=[]
 for path,flag in images:
  result=subprocess.run([str(directory/'build/Cache93Mapped.exe'),str(path),flag],cwd=directory,capture_output=True,text=True,timeout=30);assert result.returncode==0,(result.stdout,result.stderr);results.append(json.loads(result.stdout))
 return dict(images=results,installed_bodies_exercised=3,installed_entry_patches=0,modeled_native_entries=[],scope='Actual Invalidate plus empty-cache ReleaseCache and no-rebuild Rebuild branches from complete baseline/edited EXEs:128 cases/384 calls per image. All sectors, signed heights and 2x marks, object/sector guards, stack/FS/nonvolatile registers and unchanged installed code. Native DynArrayClear executes nil-only paths. No PE entry, native allocation/nonempty destruction, rebuilding allocation branch, rendering or engine-owned objects.')
