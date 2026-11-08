"""Owned PE mapping: execute both complete callbacks, without the game entry."""
import ast,copy,json,subprocess
from pathlib import Path
EXP=Path(__file__).resolve().parent;UNIT='pascal-project-options-66'

def program():
    tree=ast.parse((EXP.parent/'scene-profiles-62/mapped_fixture.py').read_text())
    text=next(ast.literal_eval(q.value)for q in tree.body if isinstance(q,ast.Assign)and any(isinstance(t,ast.Name)and t.id=='PROGRAM'for t in q.targets))
    def section(a,b):
        assert text.count(a)==text.count(b)==1
        return text[text.index(a):text.index(b)]
    helpers=section('function U16','function OnReadInteger')
    relocate=section('procedure RelocateImage(','procedure LoadOwnedImage;')
    loader=section('procedure LoadOwnedImage;','procedure Test;')
    assert loader.count('$319E94')==1 and loader.count('PatchEntry($496A8C,@OnReadInteger);')==1
    models={0x705944:'OnRuntime',0x7101f0:'OnProject',0x40be30:'OnSameText',0x40cb04:'OnParseBool',0x40cbfc:'OnBoolText',0x405400:'OnClear'}
    loader=loader.replace('$319E94','$2ACECC').replace('PatchEntry($496A8C,@OnReadInteger);','\n'.join(f'PatchEntry(${a-0x400000:X},@{b});'for a,b in models.items()))
    return '''program MappedOptionChecks;
{$APPTYPE CONSOLE}{$IMAGEBASE $10000000}
uses Windows,SysUtils,Classes;
type PCard=^Cardinal;TSetter=function(const Name,Value:AnsiString):Boolean;stdcall;
 TGetter=function(const Name:AnsiString):AnsiString;stdcall;
var Raw:TMemoryStream;Image,ReaderAddress:Pointer;ImageSize:Cardinal;
 R:array[-16..95]of Byte;W:array[-16..499]of Byte;P:array[-16..399]of Byte;
 Selected:array[0..2274]of Byte;SelectedGet:array[0..1789]of Byte;
 Setter:TSetter;Getter:TGetter;GetterAddress:Pointer;Checks,I,J,N:Integer;Edited,Expected,GotBool:Boolean;Name,Text,Got:AnsiString;
 BeforeSP,AfterSP,BeforeFS,AfterFS,SeenBX,SeenSI,SeenDI,SeenBP:Cardinal;
procedure Check(B:Boolean);begin Inc(Checks);if not B then begin WriteLn('Mapped options check ',Checks);Halt(1);end;end;
function OnRuntime:Pointer;begin Result:=@R[0];end;
function OnProject(Owner:Pointer):Pointer;begin Check(Owner=@W[0]);Result:=@P[0];end;
function OnSameText(const A,B:AnsiString):Boolean;begin Result:=SameText(A,B);end;
function OnParseBool(const Text:AnsiString;Default:Boolean):Boolean;begin Result:=StrToBoolDef(Text,Default);end;
function OnBoolText(Value,UseNames:Boolean):AnsiString;begin Result:=BoolToStr(Value,UseNames);end;
procedure OnClear(var Value:AnsiString);begin Value:='';end;
'''+helpers+invoke('Setter')+invoke('Getter')+'''
procedure CheckABI;
begin Check(BeforeSP=AfterSP);Check(BeforeFS=AfterFS);Check(SeenBX=$11223344);Check(SeenSI=$22334455);Check(SeenDI=$33445566);Check(SeenBP=$44556677);end;
'''+relocate+loader+'''
begin
 Edited:=ParamStr(2)='1';LoadOwnedImage;
 Setter:=TSetter(ReaderAddress);Getter:=TGetter(Cardinal(Image)+$2ADA80);GetterAddress:=Pointer(Cardinal(Image)+$2ADA80);
 Move(Pointer(Cardinal(Image)+$2ADA80)^,SelectedGet,SizeOf(SelectedGet));
 FillChar(R,SizeOf(R),$A5);FillChar(W,SizeOf(W),$A5);FillChar(P,SizeOf(P),$A5);
 PCard(@R[76])^:=Cardinal(@W[0]);
 for I:=0 to 2 do begin
 case I of 0:Name:='DOFEnable';1:Name:='SSAOEnable';2:Name:='FXAAEnable';end;
 for J:=0 to 5 do begin
 case J of 0:Text:='true';1:Text:='false';2:Text:='1';3:Text:='0';4:Text:='invalid';5:Text:='';end;
 Expected:=StrToBoolDef(Text,True);if Edited and(I=0)then Expected:=StrToBoolDef(Text,False);
 InvokeSetter;CheckABI;Check(not GotBool);Check(P[$160+I]=Ord(Expected));InvokeGetter;CheckABI;Check(Got=BoolToStr(Expected,False));
 for N:=-16 to 399 do if(N<$160)or(N>$162)then Check(P[N]=$A5);
 end;end;
 for I:=0 to 255 do begin Name:=Chr(I)+'unknown';InvokeSetter;CheckABI;Check(not GotBool);InvokeGetter;CheckABI;Check(Got='');end;
 for N:=-16 to 95 do if(N<76)or(N>79)then Check(R[N]=$A5);
 for N:=-16 to 499 do Check(W[N]=$A5);
 for N:=0 to High(Selected)do Check(PByte(Cardinal(ReaderAddress)+Cardinal(N))^=Selected[N]);
 for N:=0 to High(SelectedGet)do Check(PByte(Cardinal(Image)+$2ADA80+Cardinal(N))^=SelectedGet[N]);
 Name:='';Text:='';Got:='';Check(VirtualFree(Image,0,MEM_RELEASE));Raw.Free;
 WriteLn('{"checks":',Checks,',"entry_executed":false}');
end.
'''

def invoke(kind):
    args='push Text\n push Name\n call ReaderAddress\n mov GotBool,al'if kind=='Setter'else'push Name\n mov eax,offset Got\n push eax\n call GetterAddress'
    return '''procedure Invoke'''+kind+''';
asm
 push ebx
 push esi
 push edi
 push ebp
 mov BeforeSP,esp
 mov eax,fs:[0]
 mov BeforeFS,eax
 mov ebx,$11223344
 mov esi,$22334455
 mov edi,$33445566
 mov ebp,$44556677
 '''+args+'''
 mov SeenBX,ebx
 mov SeenSI,esi
 mov SeenDI,edi
 mov SeenBP,ebp
 mov AfterSP,esp
 mov eax,fs:[0]
 mov AfterFS,eax
 pop ebp
 pop edi
 pop esi
 pop ebx
end;
'''

def run(project,cfg,compiler,baseline,edited):
    directory=project/UNIT;(directory/'MappedOptionChecks.dpr').write_text(program())
    settings=copy.deepcopy(cfg);settings.update(entry_point='MappedOptionChecks.dpr',output_image='MappedOptionChecks.exe');compiler(project,settings)
    rows=[]
    for path,flag in [(baseline,'0'),(edited,'1')]:
        value=subprocess.run([str(directory/'build/MappedOptionChecks.exe'),str(path),flag],cwd=directory,capture_output=True,text=True,timeout=30)
        assert value.returncode==0,(value.stdout,value.stderr);rows.append(json.loads(value.stdout))
    return dict(baseline=rows[0],edited=rows[1],boundary_entry_models=6,installed_function_patches=0,scope='Both complete callbacks from owned full images: DOF/SSAO/FXAA and unknown-key branches, explicit Runtime/Project/RTL entry models, guarded borrowed buffers. Other branches, native resource services, PE entry, game and native owning lifetime are not executed.')
