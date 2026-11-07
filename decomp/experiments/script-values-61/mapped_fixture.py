"""Execute selected bytes of owned full EXEs; never invoke their entry point."""
import json,copy,subprocess
UNIT='pascal-script-values'
PROGRAM=r'''program MappedValuesChecks;
{$APPTYPE CONSOLE}
{$IMAGEBASE $10000000}
uses Windows,SysUtils,Classes;
type PInt=^Integer;PCard=^Cardinal;PPtr=^Pointer;
 TItem=packed record Reserved:array[0..11]of Byte;Name:AnsiString end;
 TLight=function(Index:Integer):AnsiString;stdcall;
var Root,World,Lighting,Collection:array[0..1023]of Byte;
 Items:array[0..2]of TItem;Checks,Lookups:Integer;Edited:Boolean;
 Raw:TMemoryStream;Image:Pointer;ImageSize:Cardinal;Light:TLight;Selected:array[0..100]of Byte;
procedure Check(Value:Boolean);begin Inc(Checks);if not Value then raise Exception.Create('Mapped fixture check '+IntToStr(Checks));end;
function U16(Offset:Cardinal):Word;begin Check(Offset+2<=Cardinal(Raw.Size));Result:=PWord(Cardinal(Raw.Memory)+Offset)^;end;
function U32(Offset:Cardinal):Cardinal;begin Check(Offset+4<=Cardinal(Raw.Size));Result:=PCard(Cardinal(Raw.Memory)+Offset)^;end;
function GetRoot:Pointer;begin Result:=@Root;end;
function Count(Owner:Pointer):Integer;begin Check(Owner=@Collection);Result:=3;end;
function Item(Owner:Pointer;Index:Integer):Pointer;begin Check(Owner=@Collection);Check((Index>=0)and(Index<3));Inc(Lookups);Result:=@Items[Index];end;
procedure AssignString(var Dest:AnsiString;const Value:AnsiString);begin Dest:=Value;end;
procedure ClearString(var Dest:AnsiString);begin Dest:='';end;
procedure Patch(Address:Cardinal;Target:Pointer);
begin Check((Address>=$400000)and(Address+5<=$400000+ImageSize));Check((Address+5<=$603ACC)or(Address>=$603ACC+101));
 Address:=Cardinal(Image)+Address-$400000;PByte(Address)^:=$E9;PCard(Address+1)^:=Cardinal(Target)-Address-5;end;
procedure LoadOwnedImage;
var PE,Opt,Sections,N,I,At,VA,Size,Offset,Headers:Cardinal;
begin Raw:=TMemoryStream.Create;Raw.LoadFromFile(ParamStr(1));Check(U16(0)=$5A4D);PE:=U32($3C);Check(U32(PE)=$4550);Check(U16(PE+4)=$14C);
 Opt:=PE+24;Check(U16(Opt)=$10B);Check(U32(Opt+28)=$400000);ImageSize:=U32(Opt+56);Headers:=U32(Opt+60);Check((ImageSize>$500000)and(ImageSize<$1000000));Check(Headers<=Cardinal(Raw.Size));
 { This selected body has only internal relative branches/calls and no absolute
   relocations. The wrapper proves this before running either owned process. }
 Image:=VirtualAlloc(nil,ImageSize,MEM_RESERVE or MEM_COMMIT,PAGE_EXECUTE_READWRITE);Check(Image<>nil);Move(Raw.Memory^,Image^,Headers);
 Sections:=Opt+U16(PE+20);N:=U16(PE+6);Check(N<64);
 for I:=0 to N-1 do begin At:=Sections+40*I;VA:=U32(At+12);Size:=U32(At+16);Offset:=U32(At+20);Check((VA+Size<=ImageSize)and(Offset+Size<=Cardinal(Raw.Size)));if Size>0 then Move(PByte(Cardinal(Raw.Memory)+Offset)^,PByte(Cardinal(Image)+VA)^,Size);end;
 Move(PByte(Cardinal(Image)+$203ACC)^,Selected,SizeOf(Selected));
 { All reachable calls of this one non-SEH body have these five targets. }
 Patch($705944,@GetRoot);Patch($425DDC,@Count);Patch($7E9E34,@Item);Patch($405454,@AssignString);Patch($405400,@ClearString);
 Check(FlushInstructionCache(GetCurrentProcess,Image,ImageSize));Light:=TLight(Cardinal(Image)+$203ACC);
end;
procedure ReadLight(Index:Integer;const Expected:AnsiString);
var Value:AnsiString;begin Value:=Light(Index);Check(Value=Expected);end;
procedure Exercise;
var I,J:Integer;
begin FillChar(Root,SizeOf(Root),0);FillChar(World,SizeOf(World),0);FillChar(Lighting,SizeOf(Lighting),0);FillChar(Collection,SizeOf(Collection),0);
 PPtr(Cardinal(@Root)+$4C)^:=@World;PPtr(Cardinal(@World)+$50)^:=@Lighting;PPtr(Cardinal(@Lighting)+$188)^:=@Collection;
 for I:=0 to 2 do begin Items[I].Name:='mapped-light-'+IntToStr(I);UniqueString(Items[I].Name);end;
 for J:=0 to 15 do begin ReadLight(-1,'');ReadLight(Low(Integer),'');
 if Edited then ReadLight(0,'')else ReadLight(0,'mapped-light-0');ReadLight(1,'mapped-light-1');ReadLight(2,'mapped-light-2');ReadLight(3,'');ReadLight(High(Integer),'');
 if Edited then Check(Lookups=2*(J+1))else Check(Lookups=3*(J+1));
 PPtr(Cardinal(@Root)+$4C)^:=nil;ReadLight(1,'');PPtr(Cardinal(@Root)+$4C)^:=@World;
 for I:=0 to 2 do Check(PInt(Cardinal(Pointer(Items[I].Name))-8)^=1);
 end;
 for I:=0 to High(Selected)do Check(PByte(Cardinal(Image)+$203ACC+Cardinal(I))^=Selected[I]);
end;
begin try Edited:=ParamStr(2)='1';LoadOwnedImage;Exercise;Check(VirtualFree(Image,0,MEM_RELEASE));Raw.Free;
 WriteLn('{"checks":',Checks,',"lookups":',Lookups,',"entry_executed":false}');
except on E:Exception do begin WriteLn('Owned mapped fixture error: '+E.Message);Halt(1);end;end;end.
'''
def run(project,cfg,compile_carrier,baseline,edited):
 directory=project/UNIT;(directory/'MappedValuesChecks.dpr').write_text(PROGRAM)
 settings=copy.deepcopy(cfg);settings.update(entry_point='MappedValuesChecks.dpr',output_image='MappedValuesChecks.exe');pe=compile_carrier(project,settings);assert pe.OPTIONAL_HEADER.ImageBase==0x10000000
 results=[]
 for path,mode in[(baseline,'0'),(edited,'1')]:
  result=subprocess.run([str(directory/'build/MappedValuesChecks.exe'),str(path),mode],cwd=directory,capture_output=True,text=True,timeout=30);assert result.returncode==0,(result.stdout,result.stderr);counts=json.loads(result.stdout);assert counts['entry_executed']is False and counts['lookups']==(48 if mode=='0'else 32);results.append(counts)
 return dict(baseline=results[0],edited=results[1],selected_entry=0x603acc,selected_full_body_bytes=101,owned_processes=2,full_image_entry_executed=False,game_executed=False,callback_targets=[0x705944,0x425ddc,0x7e9e34,0x405454,0x405400],scope='Actual relocation-free GetLightPatternID bytes copied with each complete EXE into owned memory; five explicit relative callback substitutions outside the selected body. Selected code bytes remain unchanged. Signed index boundaries, missing world, returned strings and caller-scope refcount cleanup on real Win32 CPU. The rest of the image is not claimed as rebased/executable; PE entry/import initialization, game assets, VM, natural frames, renderer and native owning objects are not executed.')
