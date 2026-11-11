"""Owned PFX query graph, actual native lookup/RTTI/string callees, no models."""
from pathlib import Path
import copy,json,subprocess,tempfile
import build
HEADER=r'''program Assets88PFXOwned;
{$APPTYPE CONSOLE}{$IMAGEBASE $10000000}{$R-}{$Q-}
uses Windows,Classes,SysUtils;
type PCard=^Cardinal;PAnsi=^AnsiString;
 TQuery=function(const Name:AnsiString):AnsiString;stdcall;
 TExisting=function(const Name:AnsiString):Integer;stdcall;
 TSetBlend=procedure(const Name,Value:AnsiString);stdcall;
var Raw:TMemoryStream;Image,ImageSaved:Pointer;ImageSize:Cardinal;
 Checks,Calls,Mode,CaseIndex,I,J,ExpectedIndex:Integer;BeforeSP,BeforeFS,OldContext:Cardinal;
 ContextRaw:array[0..111]of Byte;ClientRaw:array[0..115]of Byte;
 ProfileRaw:array[0..171]of Byte;CollectionRaw:array[0..55]of Byte;
 ListRaw:array[0..47]of Byte;EntryRaw:array[0..51]of Byte;
 ManagerRaw:array[0..291]of Byte;EntryPointers:array[0..0]of Pointer;
 Known,Missing,Got,Expected:AnsiString;
 TypeNames:array[0..9]of AnsiString;BlendNames:array[0..5]of AnsiString;ColorNames:array[0..3]of AnsiString;SpriteNames:array[0..1]of AnsiString;
 OldTypes,OldBlend,OldColor,OldSprite:Cardinal;
 Context,Client,Profile,Collection,List,Entry,Manager:Pointer;
 KindQuery,BlendQuery,ColorQuery,SpriteQuery:TQuery;GetExisting:TExisting;SetBlend:TSetBlend;
procedure Check(B:Boolean);begin Inc(Checks);if not B then begin WriteLn('PFX88 check ',Checks,' mode ',Mode,' case ',CaseIndex,' got ',Got,' expected ',Expected);Halt(1);end;end;
procedure ABIFailure;begin WriteLn('PFX88 SP/FS at call ',Calls);Halt(1);end;
procedure StartCall;assembler;
asm mov BeforeSP,esp;mov eax,fs:[0];mov BeforeFS,eax end;
procedure EndCall;assembler;
asm cmp esp,BeforeSP;jne @bad;mov eax,fs:[0];cmp eax,BeforeFS;jne @bad;add Checks,2;inc Calls;jmp @done;@bad:call ABIFailure;@done:end;
function Native(VA:Cardinal):Pointer;begin Result:=Pointer(Cardinal(Image)+VA-$400000);end;
procedure Put(P:Pointer;Offset,Value:Cardinal);begin PCard(Cardinal(P)+Offset)^:=Value;end;
procedure Guard(P:Pointer;Size:Integer);
var N:Integer;begin for N:=0 to 15 do begin Check(PByte(Cardinal(P)+N)^=$A5);Check(PByte(Cardinal(P)+Size-16+N)^=$A5);end;end;
procedure BorrowNames(Cell:Cardinal;var Values:array of AnsiString;var Saved:Cardinal);
var N:Integer;Text,Table:Cardinal;
begin
 Table:=PCard(Native(Cell))^;Saved:=Table;
 for N:=0 to High(Values)do begin
  Text:=PCard(Table+4*Cardinal(N))^;Check(PCard(Text-8)^=$FFFFFFFF);
  SetLength(Values[N],PCard(Text-4)^);Move(Pointer(Text)^,Pointer(Values[N])^,Length(Values[N]));
  Check(PCard(Cardinal(Pointer(Values[N]))-8)^=1);
 end;
 PCard(Native(Cell))^:=Cardinal(@Values[0]);
end;
procedure CheckNames(var Values:array of AnsiString);
var N:Integer;begin for N:=0 to High(Values)do Check(PCard(Cardinal(Pointer(Values[N]))-8)^=1);end;
procedure QueryCheck(Query:TQuery;const Name,Want:AnsiString);
begin StartCall;Got:=Query(Name);EndCall;Expected:=Want;Check(Got=Want);Got:='';end;
'''
TAIL=r'''begin
 Checks:=0;Calls:=0;LoadOwnedImage;
 GetMem(ImageSaved,ImageSize);Move(Image^,ImageSaved^,ImageSize);
 FillChar(ContextRaw,SizeOf(ContextRaw),$A5);Context:=@ContextRaw[16];FillChar(Context^,80,0);
 FillChar(ClientRaw,SizeOf(ClientRaw),$A5);Client:=@ClientRaw[16];FillChar(Client^,84,0);
 FillChar(ProfileRaw,SizeOf(ProfileRaw),$A5);Profile:=@ProfileRaw[16];FillChar(Profile^,140,0);
 FillChar(CollectionRaw,SizeOf(CollectionRaw),$A5);Collection:=@CollectionRaw[16];FillChar(Collection^,24,0);
 FillChar(ListRaw,SizeOf(ListRaw),$A5);List:=@ListRaw[16];FillChar(List^,16,0);
 FillChar(EntryRaw,SizeOf(EntryRaw),$A5);Entry:=@EntryRaw[16];FillChar(Entry^,20,0);
 FillChar(ManagerRaw,SizeOf(ManagerRaw),$A5);Manager:=@ManagerRaw[16];FillChar(Manager^,260,0);
 Known:='Known';Missing:='Missing';EntryPointers[0]:=Entry;
 Put(Context,$4C,Cardinal(Client));Put(Client,$50,Cardinal(Profile));Put(Profile,$88,Cardinal(Collection));
 Put(Collection,8,Cardinal(List));Put(List,4,Cardinal(@EntryPointers));Put(List,12,1);
 Put(Entry,4,Cardinal(Collection));Put(Entry,12,Cardinal(Pointer(Known)));
 OldContext:=PCard(Native($905134))^;PCard(Native($905134))^:=Cardinal(Context);
 KindQuery:=TQuery(Native($6DEB1C));BlendQuery:=TQuery(Native($6DEF18));ColorQuery:=TQuery(Native($6DF30C));SpriteQuery:=TQuery(Native($6DF768));
 GetExisting:=TExisting(Native($6DEAC8));SetBlend:=TSetBlend(Native($6DEF70));
 BorrowNames($8FBDF4,TypeNames,OldTypes);BorrowNames($8FC658,BlendNames,OldBlend);BorrowNames($8FBC40,ColorNames,OldColor);BorrowNames($8FC288,SpriteNames,OldSprite);
 for Mode:=0 to 3 do for CaseIndex:=0 to 63 do begin
  if Mode=0 then Put(List,8,0)else Put(List,8,1);
  if Mode=1 then Put(Entry,16,0)else Put(Entry,16,Cardinal(Manager));
  if Mode=2 then Put(Manager,0,Cardinal(Native($884D98)))else Put(Manager,0,Cardinal(Native($50BBE8)));
  PByte(Cardinal(Manager)+$34)^:=CaseIndex mod 6;PByte(Cardinal(Manager)+$100)^:=CaseIndex mod 2;PByte(Cardinal(Manager)+$101)^:=CaseIndex mod 4;
  case Mode of 0:Expected:='';1:Expected:='pfxNone';2:Expected:='pfxFire';3:Expected:='pfxPerlin';end;
  QueryCheck(KindQuery,'KNOWN',Expected);
  if Mode=3 then begin
   QueryCheck(BlendQuery,Known,BlendNames[CaseIndex mod 6]);
   QueryCheck(ColorQuery,Known,ColorNames[CaseIndex mod 4]);
   QueryCheck(SpriteQuery,Known,SpriteNames[CaseIndex mod 2]);
   StartCall;SetBlend(Known,'bmAdditive');EndCall;Check(PByte(Cardinal(Manager)+$34)^=2);
   StartCall;SetBlend(Known,'not-an-enum');EndCall;Check(PByte(Cardinal(Manager)+$34)^=2);
   PByte(Cardinal(Manager)+$34)^:=CaseIndex mod 6;
  end else begin QueryCheck(BlendQuery,Known,'');QueryCheck(ColorQuery,Known,'');QueryCheck(SpriteQuery,Known,'');end;
  QueryCheck(KindQuery,Missing,'');QueryCheck(BlendQuery,Missing,'');QueryCheck(ColorQuery,Missing,'');QueryCheck(SpriteQuery,Missing,'');
  StartCall;SetBlend(Missing,'bmAdditive');EndCall;Check(PByte(Cardinal(Manager)+$34)^=CaseIndex mod 6);
  if Mode<>0 then begin StartCall;ExpectedIndex:=GetExisting('KNOWN');EndCall;Check(ExpectedIndex=0);Check(PCard(Cardinal(List)+8)^=1);end;
 end;
 Got:='';Expected:='';CheckNames(TypeNames);CheckNames(BlendNames);CheckNames(ColorNames);CheckNames(SpriteNames);
 PCard(Native($8FBDF4))^:=OldTypes;PCard(Native($8FC658))^:=OldBlend;PCard(Native($8FBC40))^:=OldColor;PCard(Native($8FC288))^:=OldSprite;PCard(Native($905134))^:=OldContext;
 Guard(@ContextRaw,SizeOf(ContextRaw));Guard(@ClientRaw,SizeOf(ClientRaw));Guard(@ProfileRaw,SizeOf(ProfileRaw));Guard(@CollectionRaw,SizeOf(CollectionRaw));Guard(@ListRaw,SizeOf(ListRaw));Guard(@EntryRaw,SizeOf(EntryRaw));Guard(@ManagerRaw,SizeOf(ManagerRaw));
 Check(CompareMem(Image,ImageSaved,ImageSize));Check(VirtualFree(Image,0,MEM_RELEASE));FreeMem(ImageSaved);Raw.Free;
 WriteLn('{"checks":',Checks,',"calls":',Calls,',"native_boundary_models":0,"installed_function_patches":0,"entry_executed":false,"native_allocation_path_executed":false,"owned_managed_enum_names":22,"temporary_data_cells":5}');
end.
'''
def program():
 old=build.load('_assets88_pfx_loader',build.D/'experiments/scene-profiles-62/mapped_fixture.py').PROGRAM
 words=old[old.index('function U16'):old.index('procedure PatchEntry')]
 loader=old[old.index('procedure RelocateImage'):old.index(' ReaderAddress:=')]
 loader+=' Check(FlushInstructionCache(GetCurrentProcess,Image,ImageSize));\nend;\n'
 return HEADER+words+loader+TAIL

def run(project,cfg,images):
 out=Path(tempfile.mkdtemp(prefix='c3-assets88-'));success=False
 try:
  directory=out/build.UNIT;build.stage_sources(project,out,cfg)
  (directory/'Assets88PFXOwned.dpr').write_bytes(program().encode())
  settings=copy.deepcopy(cfg);settings.update(entry_point='Assets88PFXOwned.dpr',output_image='Assets88PFXOwned.exe')
  build.base.carrier_compile.compile_carrier(out,settings);results=[]
  for path,flag in images:
   result=subprocess.run([str(directory/'build/Assets88PFXOwned.exe'),str(path)],cwd=directory,capture_output=True,text=True,timeout=30)
   assert result.returncode==0,(result.returncode,result.stdout,result.stderr)
   row=json.loads(result.stdout);assert row['calls']>=2000 and row['native_boundary_models']==0;results.append(row)
  success=True
  return dict(results=results,scope='Owned raw resource graph with real mapped Context/Find/Kind/collection/string callees. Empty collection, absent name, nil manager, fire and Perlin types; all valid Perlin enum indices, direct blending setter and unknown-enum fallback; existing-only GetOrCreate path. No owning factory, emission, rendering, entrypoint or game path. Context and four enum table cells restored; SP/FS, data guards, caller-owned string refcounts and whole mapped image unchanged. Enum payloads match baseline but22 strings are caller-owned managed buffers; native immutable-literal copying and native heap allocation are excluded.')
 finally:
  if success:build.cleanup(out)
  else:
   folder=build.ROOT/'.local/assets88';folder.mkdir(exist_ok=True);(folder/'last-failed-pfx-fixture.json').write_bytes(build.ENC(dict(directory=str(out))))
