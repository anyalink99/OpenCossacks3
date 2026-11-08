"""Owned execution of the unchanged target bytes from each complete EXE.

Three explicit service entry models support managed strings. The selected reader
is never patched; neither the PE entry point nor the installed game is executed.
"""
import ast,copy,json,subprocess
from pathlib import Path
EXP=Path(__file__).resolve().parent


def program():
    old=EXP.parent/'scene-profiles-62/mapped_fixture.py'
    tree=ast.parse(old.read_text(encoding='utf8'))
    text=next(ast.literal_eval(q.value)for q in tree.body if isinstance(q,ast.Assign)and any(isinstance(t,ast.Name)and t.id=='PROGRAM'for t in q.targets))
    def section(a,b):
        assert text.count(a)==text.count(b)==1
        return text[text.index(a):text.index(b)]
    helpers=section('function U16','function OnReadInteger')
    invoke=section('procedure InvokeReader;','procedure RelocateImage(')
    relocate=section('procedure RelocateImage(','procedure LoadOwnedImage;')
    loader=section('procedure LoadOwnedImage;','procedure Test;')
    assert loader.count('$319E94')==1 and loader.count('PatchEntry($496A8C,@OnReadInteger);')==1
    loader=loader.replace('$319E94','$1DF3FC').replace('PatchEntry($496A8C,@OnReadInteger);',
        'PatchEntry($496BAC,@OnReadText);\n PatchEntry($5454,@OnAssign);\n PatchEntry($5424,@OnClearArray);')
    return '''program MappedSeasonalTextureChecks;
{$APPTYPE CONSOLE}{$IMAGEBASE $10000000}
uses Windows,SysUtils,Classes,SeasonalTextures64;
type PCard=^Cardinal;PText=^AnsiString;
var Raw:TMemoryStream;Image,ReaderAddress,ValuesPointer:Pointer;ImageSize:Cardinal;
 V:TSeasonalTextureProfileView;Buffer:array[-16..39]of Byte;Values:Cardinal;
 Selected:array[0..230]of Byte;Checks,I,J,K,N,Calls,TotalCalls,ClearCalls,AssignCalls:Integer;
 SeenBX,SeenSI,SeenDI,SeenBP,BeforeSP,AfterSP,BeforeFS,AfterFS:Cardinal;
 Edited,Overrides,Reads:Boolean;Expected:AnsiString;
procedure Check(B:Boolean);begin Inc(Checks);if not B then begin WriteLn('Mapped seasonal texture check ',Checks);Halt(1);end;end;
function KeyName(Index:Integer):AnsiString;
begin case Index of 0:Result:='TexName';1:Result:='Summer';2:Result:='Autumn';3:Result:='Winter';4:Result:='Spring';else begin Check(False);Result:='';end;end;end;
function OnReadText(Owner:Pointer;const Key,Default:AnsiString):AnsiString;
begin Check(Owner=ValuesPointer);Check((Calls>=0)and(Calls<5));Check(Key=KeyName(Calls));Check(Default='');
 Inc(Calls);Inc(TotalCalls);if Overrides then Result:=Chr(I)+Key else Result:=Default;end;
procedure OnAssign(var Dest:AnsiString;const Source:AnsiString);
begin Inc(AssignCalls);Dest:=Source;end;
procedure OnClearArray(var First;Count:Integer);
var X:Integer;
begin Check(Count=5);Inc(ClearCalls);for X:=0 to Count-1 do PText(Cardinal(@First)+Cardinal(4*X))^:='';end;
'''+helpers+invoke+relocate+loader+'''
procedure Test;
begin
 FillChar(Buffer,SizeOf(Buffer),$A5);V:=TSeasonalTextureProfileView(@Buffer[0]);
 PCard(@Buffer[0])^:=$51525354;FillChar(Buffer[4],20,0);
 Check(Cardinal(@V.TexName)-Cardinal(V)=4);Check(Cardinal(@V.Summer)-Cardinal(V)=8);
 Check(Cardinal(@V.Autumn)-Cardinal(V)=12);Check(Cardinal(@V.Winter)-Cardinal(V)=16);Check(Cardinal(@V.Spring)-Cardinal(V)=20);
 for N:=0 to 4 do PText(Cardinal(V)+4+Cardinal(4*N))^:='old:'+KeyName(N);
 if K=0 then ValuesPointer:=nil else ValuesPointer:=@Values;
 Calls:=0;InvokeReader;Reads:=(K<>0)xor Edited;
 Check(BeforeSP=AfterSP);Check(BeforeFS=AfterFS);Check(SeenBX=$11223344);Check(SeenSI=$22334455);Check(SeenDI=$33445566);Check(SeenBP=$44556677);
 if Reads then Check(Calls=5)else Check(Calls=0);
 for N:=0 to 4 do begin
  if Reads then begin if Overrides then Expected:=Chr(I)+KeyName(N)else Expected:='';end else Expected:='old:'+KeyName(N);
  Check(PText(Cardinal(V)+4+Cardinal(4*N))^=Expected);
  PText(Cardinal(V)+4+Cardinal(4*N))^:='';
 end;
 Check(PCard(@Buffer[0])^=$51525354);for N:=-16 to -1 do Check(Buffer[N]=$A5);for N:=24 to 39 do Check(Buffer[N]=$A5);
 for N:=0 to High(Selected)do Check(PByte(Cardinal(ReaderAddress)+Cardinal(N))^=Selected[N]);
end;
begin
 Edited:=ParamStr(2)='1';LoadOwnedImage;
 Check(TSeasonalTextureProfileView.InstanceSize=24);
 for J:=0 to 1 do begin Overrides:=J<>0;for K:=0 to 1 do for I:=0 to 255 do Test;end;
 Check(TotalCalls=2560);Check(AssignCalls=2560);Check(ClearCalls=1024);
 Expected:='';Check(VirtualFree(Image,0,MEM_RELEASE));Raw.Free;
 WriteLn('{"checks":',Checks,',"reader_invocations":1024,"text_reads":2560,"array_cleanup":1024,"entry_executed":false}');
end.
'''


def run(project,cfg,compiler,baseline,edited):
    directory=project/'pascal-scene-profile-readers'
    (directory/'MappedSeasonalTextureChecks.dpr').write_bytes(program().encode())
    settings=copy.deepcopy(cfg);settings.update(entry_point='MappedSeasonalTextureChecks.dpr',output_image='MappedSeasonalTextureChecks.exe')
    compiler(project,settings)
    results=[]
    for path,flag in [(baseline,'0'),(edited,'1')]:
        value=subprocess.run([str(directory/'build/MappedSeasonalTextureChecks.exe'),str(path),flag],cwd=directory,capture_output=True,text=True,timeout=45)
        assert value.returncode==0,(value.stdout,value.stderr)
        results.append(json.loads(value.stdout))
    return dict(baseline=results[0],edited=results[1],boundary_entry_models=3,installed_function_patches=0,
                scope='Actual231-byte reader from both complete EXEs, HIGHLOW relocation, nil/default/override with all256 ANSI bytes; five ordered keys, owned managed-string assignment/cleanup models, four preserved registers, stack/FS, field layout and guards. No PE entry/native parser/exception-unwind/game/lifetime claim; nonnil result is unspecified and ignored.')
