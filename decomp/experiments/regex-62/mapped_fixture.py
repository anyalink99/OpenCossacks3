"""Run HexDig bytes from owned complete EXEs, without executing PE entry."""
import copy, json, subprocess
PROGRAM = r'''program MappedRegexChecks;
{$APPTYPE CONSOLE}{$IMAGEBASE $10000000}
uses Windows,SysUtils,Classes;
type PCard=^Cardinal;PPtr=^Pointer;TView=packed record VMT:Pointer end;
var Raw:TMemoryStream;Image,HexAddress,StaticLink:Pointer;ImageSize:Cardinal;
 Obj:TView;VMT:array[0..0]of Pointer;Parent:array[0..1]of Pointer;
 Checks,Errors:Integer;Edited:Boolean;Selected:array[0..71]of Byte;
 SeenBX,SeenSI,SeenDI,BeforeSP,AfterSP:Cardinal;
procedure Check(B:Boolean);begin Inc(Checks);if not B then raise Exception.Create('Mapped regex check '+IntToStr(Checks));end;
function U16(O:Cardinal):Word;begin Check(O+2<=Cardinal(Raw.Size));Result:=PWord(Cardinal(Raw.Memory)+O)^;end;
function U32(O:Cardinal):Cardinal;begin Check(O+4<=Cardinal(Raw.Size));Result:=PCard(Cardinal(Raw.Memory)+O)^;end;
procedure OnError(Self:Pointer;Code:Integer);
begin Check(Self=@Obj);Check(Code=108);Inc(Errors);end;
function InvokeHex(Value:Byte):Integer;assembler;
asm
 push ebx
 push esi
 push edi
 mov ebx,$11223344
 mov esi,$22334455
 mov edi,$33445566
 mov BeforeSP,esp
 push StaticLink
 call dword ptr [HexAddress]
 pop ecx
 mov AfterSP,esp
 mov SeenBX,ebx
 mov SeenSI,esi
 mov SeenDI,edi
 pop edi
 pop esi
 pop ebx
end;
procedure LoadOwnedImage;
var PE,Opt,Sections,N,I,At,VA,Size,Offset,Headers:Cardinal;
begin Raw:=TMemoryStream.Create;Raw.LoadFromFile(ParamStr(1));Check(U16(0)=$5A4D);PE:=U32($3C);Check(U32(PE)=$4550);Check(U16(PE+4)=$14C);
 Opt:=PE+24;Check(U16(Opt)=$10B);Check(U32(Opt+28)=$400000);ImageSize:=U32(Opt+56);Headers:=U32(Opt+60);Check((ImageSize>$500000)and(ImageSize<$1000000));Check(Headers<=Cardinal(Raw.Size));
 Image:=VirtualAlloc(nil,ImageSize,MEM_RESERVE or MEM_COMMIT,PAGE_EXECUTE_READWRITE);Check(Image<>nil);Move(Raw.Memory^,Image^,Headers);
 Sections:=Opt+U16(PE+20);N:=U16(PE+6);Check((N>0)and(N<64));
 for I:=0 to N-1 do begin At:=Sections+40*I;VA:=U32(At+12);Size:=U32(At+16);Offset:=U32(At+20);Check((VA+Size<=ImageSize)and(Offset+Size<=Cardinal(Raw.Size)));if Size>0 then Move(PByte(Cardinal(Raw.Memory)+Offset)^,PByte(Cardinal(Image)+VA)^,Size);end;
 Move(PByte(Cardinal(Image)+$ACC08)^,Selected,SizeOf(Selected));HexAddress:=Pointer(Cardinal(Image)+$ACC08);
 VMT[0]:=@OnError;Obj.VMT:=@VMT;Parent[0]:=@Obj;Parent[1]:=nil;StaticLink:=@Parent[1];
 Check(FlushInstructionCache(GetCurrentProcess,Image,ImageSize));
end;
procedure Exercise;
var I,J,N,Expected,Actual,PreviousErrors:Integer;Valid:Boolean;
begin
 for J:=0 to 7 do for I:=0 to 255 do begin
  PreviousErrors:=Errors;Actual:=InvokeHex(I);N:=I;
  if (N>=Ord('a'))and(N<=Ord('f'))then Dec(N,32);
  Valid:=((N>=Ord('0'))and(N<=Ord('9')))or((N>=Ord('A'))and(N<=Ord('F')));
  Expected:=0;
  if Valid then begin Expected:=N-Ord('0');if N>=Ord('A')then Dec(Expected,7);if Edited then Dec(Expected);end;
  Check(Actual=Expected);if Valid then Check(Errors=PreviousErrors)else Check(Errors=PreviousErrors+1);
  Check(SeenBX=$11223344);Check(SeenSI=$22334455);Check(SeenDI=$33445566);Check(BeforeSP=AfterSP);
 end;
 Check(Errors=234*8);
 for I:=0 to High(Selected)do Check(PByte(Cardinal(Image)+$ACC08+Cardinal(I))^=Selected[I]);
end;
begin try Edited:=ParamStr(2)='1';LoadOwnedImage;Exercise;Check(VirtualFree(Image,0,MEM_RELEASE));Raw.Free;
 WriteLn('{"checks":',Checks,',"inputs":2048,"error_callbacks":',Errors,',"entry_executed":false}');
except on E:Exception do begin WriteLn('Owned mapped regex error: '+E.Message);Halt(1);end;end;end.
'''


def run(project, cfg, compiler, baseline, edited):
    directory = project/'pascal-regex'
    (directory/'MappedRegexChecks.dpr').write_bytes(PROGRAM.encode())
    settings = copy.deepcopy(cfg)
    settings.update(entry_point='MappedRegexChecks.dpr', output_image='MappedRegexChecks.exe')
    compiler(project, settings)
    results = []
    for path, flag in [(baseline, '0'), (edited, '1')]:
        value = subprocess.run([str(directory/'build/MappedRegexChecks.exe'), str(path), flag],
                               cwd=directory, capture_output=True, text=True, timeout=30)
        assert value.returncode == 0, (value.stdout, value.stderr)
        results.append(json.loads(value.stdout))
    return dict(baseline=results[0], edited=results[1], image_code_patches=0,
                scope='Actual 72 HexDig bytes from each complete owned EXE; all 256 byte inputs repeated eight times, integer results, hidden static-link/frame ABI, error108 virtual callback, stack and callee-saved registers. Image bytes stay unchanged. The error callback is an explicit owned data/VMT model. PE entry/import initialization, other image routines, game/VM/renderer and native owning lifetime are not executed.')
