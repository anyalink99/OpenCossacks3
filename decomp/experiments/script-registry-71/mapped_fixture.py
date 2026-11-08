"""Trace complete installed registry bodies in owned relocated full images."""
import ast,copy,json,subprocess
from pathlib import Path
EXP=Path(__file__).resolve().parent;UNIT='pascal-script-registry-71'

def program():
    tree=ast.parse((EXP.parent/'scene-profiles-62/mapped_fixture.py').read_text())
    old=next(ast.literal_eval(q.value)for q in tree.body if isinstance(q,ast.Assign)and any(isinstance(t,ast.Name)and t.id=='PROGRAM'for t in q.targets))
    def part(a,b):return old[old.index(a):old.index(b)]
    helpers=part('function U16','function OnReadInteger');relocate=part('procedure RelocateImage(','procedure LoadOwnedImage;');loader=part('procedure LoadOwnedImage;','procedure Test;')
    loader=loader.replace('PatchEntry($496A8C,@OnReadInteger);','').replace('Move(ReaderAddress^,Selected,SizeOf(Selected));','')
    registry=json.loads((EXP/'registry.json').read_bytes());oracle=json.loads((EXP/'oracle.json').read_bytes());handlers=json.loads((EXP/'handlers.json').read_bytes())
    cases='\n'.join(f"{i}:begin ReaderAddress:=Pointer(Cardinal(Image)+${r['va']-0x400000:X});BodySize:={r['size']};Start:={o['offset']};ExpectedCount:={o['count']};end;"for i,(r,o)in enumerate(zip(registry,oracle['functions'])))
    native=','.join(f"${h['native_va']:X}"for h in handlers)
    return '''program MappedRegistryChecks;
{$APPTYPE CONSOLE}{$IMAGEBASE $10000000}{$Q-}
uses Windows,SysUtils,Classes,C3ScriptBridge,C3ScriptHandlers,C3ScriptFixtureData;
type PCard=^Cardinal;
 TRecorder=class(TScriptRegistrar)
 procedure RegisterFunction(const Declaration:AnsiString;Handler:PNativeHandlerIdentity);override;
 end;
const NativeHandlers:array[0..324]of Cardinal=('''+native+''');
var Raw:TMemoryStream;Image,ReaderAddress:Pointer;ImageSize:Cardinal;
 Recorder:TRecorder;Selected:array[0..2983]of Byte;
 Checks,I,N,Start,ExpectedCount,Calls,TotalCalls,BodySize:Integer;Edited,GotStatus:Boolean;
 BeforeSP,AfterSP,BeforeFS,AfterFS,SeenBX,SeenSI,SeenDI,SeenBP:Cardinal;
procedure Check(B:Boolean);begin Inc(Checks);if not B then begin WriteLn('Mapped registry check ',Checks);Halt(1);end;end;
procedure TRecorder.RegisterFunction(const Declaration:AnsiString;Handler:PNativeHandlerIdentity);
var Position,Ordinal:Integer;
begin
 Check(Self=Recorder);Check(Calls<ExpectedCount);Position:=Start+Calls;Inc(Calls);Inc(TotalCalls);
 Check(Declaration=AnsiString(ExpectedDeclarations[Position]));Ordinal:=ExpectedOrdinals[Position];
 Check((Ordinal>=0)and(Ordinal<HandlerCount));
 Check(Cardinal(Handler)=Cardinal(Image)+NativeHandlers[Ordinal]-$400000);
end;
procedure Invoke;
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
 mov eax,Recorder
 call dword ptr [ReaderAddress]
 mov GotStatus,al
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
'''+helpers+relocate+loader+'''
begin
 Edited:=ParamStr(2)='1';LoadOwnedImage;Recorder:=TRecorder.Create;Check(TScriptRegistrar.InstanceSize=4);
 for I:=0 to 1 do begin case I of
'''+cases+'''
 end;Move(ReaderAddress^,Selected,BodySize);Calls:=0;Invoke;
 Check(BeforeSP=AfterSP);Check(BeforeFS=AfterFS);Check(SeenBX=$11223344);Check(SeenSI=$22334455);Check(SeenDI=$33445566);Check(SeenBP=$44556677);
 Check(Calls=ExpectedCount);Check(GotStatus=not(Edited and(I=0)));
 for N:=0 to BodySize-1 do Check(PByte(Cardinal(ReaderAddress)+Cardinal(N))^=Selected[N]);
 end;
 Check(TotalCalls=325);Recorder.Free;Check(VirtualFree(Image,0,MEM_RELEASE));Raw.Free;
 WriteLn('{"checks":',Checks,',"registrations":325,"functions":2,"entry_executed":false}');
end.
'''

def run(project,cfg,compiler,baseline,edited):
    directory=project/UNIT;(directory/'MappedRegistryChecks.dpr').write_bytes(program().encode());settings=copy.deepcopy(cfg);settings.update(entry_point='MappedRegistryChecks.dpr',output_image='MappedRegistryChecks.exe');compiler(project,settings);rows=[]
    for path,flag in [(baseline,'0'),(edited,'1')]:
        value=subprocess.run([str(directory/'build/MappedRegistryChecks.exe'),str(path),flag],cwd=directory,capture_output=True,text=True,timeout=30)
        assert value.returncode==0,(value.stdout,value.stderr);rows.append(json.loads(value.stdout))
    return dict(baseline=rows[0],edited=rows[1],explicit_registrar_VMT_model=1,native_entry_patches=0,installed_function_patches=0,callback_bodies_executed=0,scope='Both complete installed registry bodies in each owned relocated full image; all 325 declaration bytes, native handler addresses and order, status, unchanged body bytes, stack/FS and four nonvolatile registers. A source-owned registrar VMT receives registrations. No native callback dereference/execution, VM/platform/Steam/camera APIs, native owning registrar lifetime, exception unwind, PE entry or game.')
