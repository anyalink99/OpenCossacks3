"""Execute the complete stdcall PFX callback from owned mapped full images."""
import ast,copy,json,subprocess
from pathlib import Path
EXP=Path(__file__).resolve().parent
UNIT='pascal-script-object-api-65'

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
    addresses=[0x705944,0x705d48,0x705d38,0x76046c,0x75f3c0,0x888a38,0x885498,0x8819ac,0x8813ac,0x879928,0x805484,0x80184c,0x7fe3a8,0x7f8710]
    names=['OnRuntime','OnHasObject','OnCurrentObject','OnFindManager','OnKind']+[f'OnLookup{i}'for i in range(1,10)]
    loader=loader.replace('$319E94','$24EB18').replace('PatchEntry($496A8C,@OnReadInteger);','\n'.join(f'PatchEntry(${va-0x400000:X},@{name});'for va,name in zip(addresses,names)))
    models=''
    for i in range(1,10):models+=f'function OnLookup{i}(Owner:Pointer;const Key:AnsiString):Pointer;begin Result:=Lookup(Owner,Key,{i});end;\n'
    return '''program MappedObjectEffectsChecks;
{$APPTYPE CONSOLE}{$IMAGEBASE $10000000}
uses Windows,SysUtils,Classes,ScriptObjectNative65;
type PCard=^Cardinal;
var Raw:TMemoryStream;Image,ReaderAddress:Pointer;ImageSize:Cardinal;
 RuntimeData:array[-16..95]of Byte;WorldData:array[-16..99]of Byte;
 LibraryData:array[-16..155]of Byte;ManagerData,ObjectData,ListData:array[-16..19]of Byte;
 Selected:array[0..404]of Byte;
 Checks,I,J,K,N,KindCode,Calls,RuntimeCalls,HasCalls,CurrentCalls,FindCalls,KindCalls,LookupCalls,Invocations:Integer;
 SeenBX,SeenSI,SeenDI,SeenBP,BeforeSP,AfterSP,BeforeFS,AfterFS:Cardinal;
 Edited,HasObject,ManagerPresent,Found,Entered,Got:Boolean;ManagerName,KeyName:AnsiString;
procedure Check(B:Boolean);begin Inc(Checks);if not B then begin WriteLn('Mapped PFX check ',Checks,' kind ',KindCode,' flags ',K);Halt(1);end;end;
function OnRuntime:Pointer;begin Inc(RuntimeCalls);Result:=@RuntimeData[0];end;
function OnHasObject(Owner:Pointer):Boolean;begin Check(Owner=@RuntimeData[0]);Inc(HasCalls);Result:=HasObject;end;
function OnCurrentObject(Owner:Pointer):Pointer;begin Check(Owner=@RuntimeData[0]);Inc(CurrentCalls);Result:=@ObjectData[0];end;
function OnFindManager(Owner:Pointer;const Name:AnsiString):Pointer;
begin Check(Owner=@ListData[0]);Check(Name=ManagerName);Inc(FindCalls);if ManagerPresent then Result:=@ManagerData[0]else Result:=nil;end;
function OnKind(Owner:Pointer):Byte;begin Check(Owner=@ManagerData[0]);Inc(KindCalls);Result:=KindCode;end;
function Lookup(Owner:Pointer;const Key:AnsiString;Kind:Integer):Pointer;
begin Check(Owner=@ObjectData[0]);Check(Key=KeyName);Check(Kind=KindCode);Inc(LookupCalls);if Found then Result:=@ObjectData[0]else Result:=nil;end;
'''+models+helpers+'''
procedure InvokeReader;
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
 push KeyName
 push ManagerName
 call ReaderAddress
 mov Got,al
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
'''+relocate+loader+'''
procedure Test;
var ExpectedKindCalls:Integer;
begin
 Inc(Invocations);RuntimeCalls:=0;HasCalls:=0;CurrentCalls:=0;FindCalls:=0;KindCalls:=0;LookupCalls:=0;
 HasObject:=K and 1<>0;ManagerPresent:=K and 2<>0;Found:=K and 4<>0;Entered:=HasObject xor Edited;
 ManagerName:=Chr(I)+'manager';KeyName:=Chr(255-I)+'key';InvokeReader;
 Check(BeforeSP=AfterSP);Check(BeforeFS=AfterFS);Check(SeenBX=$11223344);Check(SeenSI=$22334455);Check(SeenDI=$33445566);Check(SeenBP=$44556677);
 Check(HasCalls=1);Check(FindCalls=Ord(Entered));
 Check(CurrentCalls=Ord(Entered and ManagerPresent and(KindCode>=1)and(KindCode<=9)));
 Check(LookupCalls=CurrentCalls);Check(RuntimeCalls=1+Ord(Entered)+CurrentCalls);
 ExpectedKindCalls:=0;if Entered and ManagerPresent then begin ExpectedKindCalls:=9;if(KindCode>=1)and(KindCode<=9)then ExpectedKindCalls:=KindCode;end;
 Check(KindCalls=ExpectedKindCalls);
 Check(Got=(Entered and ManagerPresent and(KindCode>=1)and(KindCode<=9)and Found));
 for N:=-16 to 95 do if(N<76)or(N>79)then Check(RuntimeData[N]=$A5);
 for N:=-16 to 99 do if(N<80)or(N>83)then Check(WorldData[N]=$A5);
 for N:=-16 to 155 do if(N<136)or(N>139)then Check(LibraryData[N]=$A5);
 Check(PCard(@RuntimeData[76])^=Cardinal(@WorldData[0]));Check(PCard(@WorldData[80])^=Cardinal(@LibraryData[0]));Check(PCard(@LibraryData[136])^=Cardinal(@ListData[0]));
 for N:=-16 to 19 do begin Check(ManagerData[N]=$A5);Check(ObjectData[N]=$A5);Check(ListData[N]=$A5);end;
 for N:=0 to High(Selected)do Check(PByte(Cardinal(ReaderAddress)+Cardinal(N))^=Selected[N]);
end;
begin
 Edited:=ParamStr(2)='1';LoadOwnedImage;
 Check(TScriptRuntimeView.InstanceSize=80);Check(TSceneWorldView.InstanceSize=84);Check(TSceneLibrariesView.InstanceSize=140);
 FillChar(RuntimeData,SizeOf(RuntimeData),$A5);FillChar(WorldData,SizeOf(WorldData),$A5);FillChar(LibraryData,SizeOf(LibraryData),$A5);
 FillChar(ManagerData,SizeOf(ManagerData),$A5);FillChar(ObjectData,SizeOf(ObjectData),$A5);FillChar(ListData,SizeOf(ListData),$A5);
 PCard(@RuntimeData[76])^:=Cardinal(@WorldData[0]);PCard(@WorldData[80])^:=Cardinal(@LibraryData[0]);PCard(@LibraryData[136])^:=Cardinal(@ListData[0]);
 for J:=0 to 11 do begin KindCode:=J;if J=11 then KindCode:=255;for K:=0 to 7 do for I:=0 to 255 do Test;end;
 Check(Invocations=24576);ManagerName:='';KeyName:='';Check(VirtualFree(Image,0,MEM_RELEASE));Raw.Free;
 WriteLn('{"checks":',Checks,',"callback_invocations":',Invocations,',"entry_executed":false}');
end.
'''

def run(project,cfg,compiler,baseline,edited):
    directory=project/UNIT;(directory/'MappedObjectEffectsChecks.dpr').write_bytes(program().encode())
    settings=copy.deepcopy(cfg);settings.update(entry_point='MappedObjectEffectsChecks.dpr',output_image='MappedObjectEffectsChecks.exe');compiler(project,settings)
    rows=[]
    for path,flag in [(baseline,'0'),(edited,'1')]:
        value=subprocess.run([str(directory/'build/MappedObjectEffectsChecks.exe'),str(path),flag],cwd=directory,capture_output=True,text=True,timeout=45)
        assert value.returncode==0,(value.stdout,value.stderr);rows.append(json.loads(value.stdout))
    return dict(baseline=rows[0],edited=rows[1],boundary_entry_models=14,installed_function_patches=0,scope='Actual complete 405-byte stdcall PFX callback from both full EXEs. All nine manager kinds plus 0/10/255, all context/manager/hit combinations and all 256 ANSI bytes; dispatch arguments/counts, Boolean result, stack/FS/four nonvolatile registers, borrowed layouts and guards. Fourteen explicit retained entry models; no PE entry, game, PFX creation/rendering, native manager internals or native owning lifetime claim.')
