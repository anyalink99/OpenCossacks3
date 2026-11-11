"""Execute installed entrypoints, with explicit adapters to real fixture TList."""
from pathlib import Path
import copy,json,subprocess
import build

HEADER=r'''program TextureUsersOwnedChecks86;
{$APPTYPE CONSOLE}{$IMAGEBASE $10000000}{$R-}{$Q-}
uses Windows,Classes,SysUtils,TextureUsers86;
type PCard=^Cardinal;PText=^AnsiString;
var Raw:TMemoryStream;Image,ImageSaved,Entry:Pointer;ImageSize:Cardinal;
 Buffer,SavedBuffer:array[0..47]of Byte;View:TTextureUsersView;List:TList;
 CurrentUser:Pointer;Ref:array[0..15]of Pointer;RefCount,Checks,Calls,Models,I,J,K,N,Round,BeforeCalls:Integer;
 Edited,Adding,CallerMode:Boolean;
 ActorBuffer:array[0..127]of Byte;OwnerBuffer:array[0..79]of Byte;
 OldBuffer,NewBuffer:array[0..47]of Byte;Actor,Owner,OldItem,NewItem,NextItem,LibraryToken:Pointer;
 OldList,NewList:TList;CallerText:AnsiString;Finds,Assigns,Changes,AddsSeen,RemovesSeen,CallerChecks,Witness:Integer;
 SeenBX,SeenSI,SeenDI,SeenBP,BeforeSP,AfterSP,BeforeFS,AfterFS:Cardinal;
procedure Check(B:Boolean);begin Inc(Checks);if not B then begin WriteLn('Texture86 assertion ',Checks);Halt(1);end;end;
function OnAdd(Self:TList;User:Pointer):Integer;
begin if CallerMode then begin Check(Self=NewList);Check(User=Actor);Inc(AddsSeen);end
 else begin Check(Adding);Check(Self=List);Check(User=CurrentUser);end;Inc(Models);Result:=Self.Add(User);end;
function OnRemove(Self:TList;User:Pointer):Integer;
begin if CallerMode then begin Check(Self=OldList);Check(User=Actor);Inc(RemovesSeen);end
 else begin Check(not Adding);Check(Self=List);Check(User=CurrentUser);end;Inc(Models);Result:=Self.Remove(User);end;
function OnFind(Self:Pointer;const Name:AnsiString):Pointer;
begin Check(CallerMode);Check(Self=LibraryToken);Check(Name=CallerText);Inc(Finds);Result:=NextItem;end;
procedure OnAssign(var Dest:AnsiString;const Source:AnsiString);
begin Check(CallerMode);Check(Cardinal(@Dest)=Cardinal(Actor)+$3C);Check(Source=CallerText);Inc(Assigns);Dest:=Source;end;
procedure OnChanged(Self,Sender:Pointer);
begin Check(CallerMode);Check(Self=Actor);Check(Sender=Actor);Inc(Changes);end;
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
 mov edx,CurrentUser
 mov eax,View
 call dword ptr [Entry]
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
procedure TestCaller;
var RegisteredFlag,NotifyFlag,Choice,HaveOwner,A:Integer;Active,Changed:Boolean;Expected:Pointer;
begin
 CallerMode:=True;OldList:=TList.Create;NewList:=TList.Create;CallerText:='next-texture';
 FillChar(OldBuffer,SizeOf(OldBuffer),$A5);FillChar(NewBuffer,SizeOf(NewBuffer),$A5);
 OldItem:=@OldBuffer[16];NewItem:=@NewBuffer[16];
 TTextureUsersView(OldItem).Users:=OldList;TTextureUsersView(NewItem).Users:=NewList;
 Owner:=@OwnerBuffer[16];LibraryToken:=@OwnerBuffer[0];
 try
 for RegisteredFlag:=0 to 1 do for NotifyFlag:=0 to 1 do for Choice:=0 to 2 do for HaveOwner:=0 to 1 do begin
 FillChar(ActorBuffer,SizeOf(ActorBuffer),$A5);Actor:=@ActorBuffer[16];FillChar(Actor^,76,0);
 FillChar(OwnerBuffer,SizeOf(OwnerBuffer),$A5);PCard(Cardinal(Owner)+$34)^:=Cardinal(LibraryToken);
 if HaveOwner<>0 then PCard(Cardinal(Actor)+$38)^:=Cardinal(Owner);
 PCard(Cardinal(Actor)+$44)^:=Cardinal(OldItem);PByte(Cardinal(Actor)+$48)^:=RegisteredFlag;PByte(Cardinal(Actor)+$49)^:=NotifyFlag;
 OldList.Clear;NewList.Clear;OldList.Add(Actor);
 if Choice=0 then NextItem:=NewItem else if Choice=1 then NextItem:=OldItem else NextItem:=nil;
 Expected:=NextItem;if HaveOwner=0 then Expected:=nil;Changed:=Expected<>OldItem;
 if Edited then Active:=NotifyFlag<>0 else Active:=RegisteredFlag<>0;
 Finds:=0;Assigns:=0;Changes:=0;AddsSeen:=0;RemovesSeen:=0;
 View:=TTextureUsersView(Actor);CurrentUser:=Pointer(PChar(CallerText));Entry:=Pointer(Cardinal(Image)+$EF2C0);Invoke;Inc(Calls);Inc(CallerChecks);
 Check(BeforeSP=AfterSP);Check(BeforeFS=AfterFS);Check(SeenBX=$11223344);Check(SeenSI=$22334455);Check(SeenDI=$33445566);Check(SeenBP=$44556677);
 Check(Finds=HaveOwner);Check(Assigns=1);Check(PText(Cardinal(Actor)+$3C)^=CallerText);
 Check(PCard(Cardinal(Actor)+$44)^=Cardinal(Expected));
 if Changed and(NotifyFlag<>0)then Check(Changes=1)else Check(Changes=0);
 if Changed and Active then begin
 Check(RemovesSeen=1);Check(OldList.Count=0);
 if Expected<>nil then begin Check(AddsSeen=1);Check(NewList.Count=1);Check(NewList[0]=Actor);end
 else begin Check(AddsSeen=0);Check(NewList.Count=0);end;
 end else begin Check(RemovesSeen=0);Check(AddsSeen=0);Check(OldList.Count=1);Check(OldList[0]=Actor);Check(NewList.Count=0);end;
 if(RegisteredFlag=0)and(NotifyFlag=1)and(Choice=0)and(HaveOwner=1)then Witness:=OldList.Count*10+NewList.Count;
 PText(Cardinal(Actor)+$3C)^:='';
 for A:=0 to 15 do begin Check(ActorBuffer[A]=$A5);Check(OldBuffer[A]=$A5);Check(NewBuffer[A]=$A5);end;
 for A:=92 to 127 do Check(ActorBuffer[A]=$A5);
 for A:=32 to 47 do begin Check(OldBuffer[A]=$A5);Check(NewBuffer[A]=$A5);end;
 end;
 Check(CallerChecks=24);if Edited then Check(Witness=1)else Check(Witness=10);
 finally OldList.Free;NewList.Free;CallerText:='';end;
end;
function UserValue(V:Cardinal):Pointer;
begin if V<>0 then Inc(V,Cardinal(Round)*16);Result:=Pointer(V);end;
procedure CallAndCheck;
var A,B:Integer;
begin
 BeforeCalls:=Models;Invoke;Inc(Calls);
 Check(BeforeSP=AfterSP);Check(BeforeFS=AfterFS);
 Check(SeenBX=$11223344);Check(SeenSI=$22334455);Check(SeenDI=$33445566);Check(SeenBP=$44556677);
 if Adding then begin
 Ref[RefCount]:=CurrentUser;Inc(RefCount);Check(Models=BeforeCalls+1);
 end else begin
 Check(Models=BeforeCalls+1);A:=0;while(A<RefCount)and(Ref[A]<>CurrentUser)do Inc(A);
 if A<RefCount then begin for B:=A to RefCount-2 do Ref[B]:=Ref[B+1];Dec(RefCount);end;
 end;
 Check(List.Count=RefCount);for A:=0 to RefCount-1 do Check(List[A]=Ref[A]);
 Check(CompareMem(@Buffer[0],@SavedBuffer[0],SizeOf(Buffer)));
end;
const Adds:array[0..7]of Cardinal=(0,$1111,$FFFF0000,$1111,0,$12345678,$80000000,$12345678);
 Removes:array[0..9]of Cardinal=($DEADBEEF,$1111,0,$12345678,$1111,0,$FFFF0000,$80000000,$12345678,$DEADBEEF);
begin
 Edited:=ParamStr(2)='1';LoadOwnedImage;
 PatchEntry($24BA4,@OnAdd);PatchEntry($24EEC,@OnRemove);
 PatchEntry($F0D48,@OnFind);PatchEntry($5454,@OnAssign);PatchEntry($EFCD4,@OnChanged);
 Check(FlushInstructionCache(GetCurrentProcess,Image,ImageSize));
 GetMem(ImageSaved,ImageSize);Move(Image^,ImageSaved^,ImageSize);
 List:=TList.Create;
 try
 for Round:=0 to 7 do begin
 List.Clear;RefCount:=0;FillChar(Buffer,SizeOf(Buffer),$A5);
 View:=TTextureUsersView(@Buffer[16]);View.Users:=List;Move(Buffer,SavedBuffer,SizeOf(Buffer));
 Adding:=True;Entry:=Pointer(Cardinal(Image)+$F051C);
 for I:=0 to 7 do begin CurrentUser:=UserValue(Adds[I]);CallAndCheck;end;
 Adding:=False;Entry:=Pointer(Cardinal(Image)+$F0528);
 for I:=0 to 9 do begin CurrentUser:=UserValue(Removes[I]);CallAndCheck;end;
 Check(RefCount=0);Check(List.Count=0);
 end;
 Check(Calls=144);Check(Models=144);TestCaller;
 Check(CompareMem(Image,ImageSaved,ImageSize));
 finally List.Free;FreeMem(ImageSaved);end;
 Check(Calls=168);Check(Models=156);
 Check(VirtualFree(Image,0,MEM_RELEASE));Raw.Free;
 WriteLn('{"checks":',Checks,',"installed_invocations":',Calls,',"modeled_native_list_calls":',Models,',"caller_policy_witness":',Witness,',"entry_executed":false}');
end.
'''

def program(root):
 m=build.load('_texture86_loader',root/'decomp/experiments/scene-profiles-62/mapped_fixture.py');src=m.PROGRAM
 helpers=src[src.index('function U16'):src.index('function OnReadInteger')]
 reloc=src[src.index('procedure RelocateImage'):src.index('procedure LoadOwnedImage')]
 loader=src[src.index('procedure LoadOwnedImage'):src.index(' ReaderAddress:=')]+'\nend;\n'
 rows=[dict(va=va,size=9)for _,va in build.API]
 rows.append(dict(va=0x4ef2c0,size=107))
 ledger=json.loads((root/'recovery/accepted.json').read_bytes())
 for target in build.TARGETS.values():
  assert all(target+5<=lo or hi<=target for row in ledger['functions']for lo,hi in row['ranges']),'Model overlaps accepted source'
 guard=build.load('_texture86_patch_guard',root/'decomp/experiments/asset-libraries-83/fixture_contracts.py')
 return guard.protect(HEADER+helpers+reloc+loader+TAIL,root,rows)

def run(root,project,cfg,images):
 directory=project/build.UNIT;(directory/'TextureUsersOwnedChecks86.dpr').write_bytes(program(root).encode())
 settings=copy.deepcopy(cfg);settings.update(entry_point='TextureUsersOwnedChecks86.dpr',output_image='TextureUsersOwnedChecks86.exe')
 build.base.carrier_compile.compile_carrier(project,settings);results=[]
 for image,mode in images:
  result=subprocess.run([str(directory/'build/TextureUsersOwnedChecks86.exe'),str(image),mode],cwd=directory,capture_output=True,text=True,timeout=30)
  assert result.returncode==0,(result.stdout,result.stderr);results.append(json.loads(result.stdout))
 return dict(results=results,entry_executed=False,game_executed=False,native_list_implementations_modeled=True,
   scope='Actual installed 9-byte entrypoints and existing 107-byte material caller, real fixture TList and string adapters, explicit lookup/change models, nil/duplicate/high-bit pointers, all registration/notification flag combinations, SP/FS/nonvolatile registers, guarded borrowed buffers and whole mapped-image preservation. The caller policy changes; the new adapters stay byte-exact. Native owner/list lifetime and natural game behavior are untested.')
