"""Call complete wrapper bodies from owned mapped full EXEs; never call PE entry."""
import ast,copy,json,subprocess
from pathlib import Path
EXP=Path(__file__).resolve().parent;UNIT='pascal-archive-loaders-70'

def program():
    tree=ast.parse((EXP.parent/'scene-profiles-62/mapped_fixture.py').read_text())
    old=next(ast.literal_eval(q.value)for q in tree.body if isinstance(q,ast.Assign)and any(isinstance(t,ast.Name)and t.id=='PROGRAM'for t in q.targets))
    def part(a,b):return old[old.index(a):old.index(b)]
    helpers=part('function U16','function OnReadInteger');relocate=part('procedure RelocateImage(','procedure LoadOwnedImage;');loader=part('procedure LoadOwnedImage;','procedure Test;')
    rows=json.loads((EXP/'api.json').read_bytes())
    patches={0x4c3618:'OnExists',0x4c32fc:'OnOpen',0x405454:'OnAssign',0x404574:'OnFree',**{r['load_va']:'OnLoad'for r in rows}}
    loader=loader.replace('PatchEntry($496A8C,@OnReadInteger);','\n'.join(f'PatchEntry(${a-0x400000:X},@{v});'for a,v in patches.items())).replace('Move(ReaderAddress^,Selected,SizeOf(Selected));','')
    cases='\n'.join(f"{i}:begin ReaderAddress:=Pointer(Cardinal(Image)+${r['va']-0x400000:X});Offset:={r['filename_offset']};BodySize:={108 if r['filename_offset']>=128 else 105};end;"for i,r in enumerate(rows))
    return '''program MappedArchiveChecks;
{$APPTYPE CONSOLE}{$IMAGEBASE $10000000}
uses Windows,SysUtils,Classes;
type PCard=^Cardinal;PText=^AnsiString;
 TTracked=class(TMemoryStream)destructor Destroy;override;end;
var Raw:TMemoryStream;Image,ReaderAddress,Owner:Pointer;ImageSize:Cardinal;
 Buffer:array[-16..287]of Byte;Selected:array[0..107]of Byte;Name:AnsiString;Field:PText;
 Checks,I,J,N,Offset,BodySize,Opened,Loaded,Freed:Integer;Edited,Exists:Boolean;
 BeforeSP,AfterSP,BeforeFS,AfterFS,SeenBX,SeenSI,SeenDI,SeenBP:Cardinal;
procedure Check(B:Boolean);begin Inc(Checks);if not B then begin WriteLn('Mapped archive check ',Checks);Halt(1);end;end;
destructor TTracked.Destroy;begin Inc(Freed);inherited;end;
function OnExists(const Value:AnsiString):Boolean;begin Check(Value=Name);Result:=Exists;end;
function OnOpen(const Value:AnsiString;Mode:Word;Compressed:Boolean):TStream;
begin Check(Value=Name);if Edited and(I=0)then Check(Mode=$21)else Check(Mode=$20);Check(not Compressed);Inc(Opened);Result:=TTracked.Create;end;
procedure OnLoad(Value:Pointer;Stream:TStream);begin Check(Value=Owner);Check(Stream<>nil);Check(Field^='old');Inc(Loaded);end;
procedure OnAssign(var Dest:AnsiString;const Value:AnsiString);begin Check(@Dest=Field);Check(Loaded=1);Dest:=Value;end;
procedure OnFree(Value:TObject);begin Value.Free;end;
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
 mov eax,Owner
 mov edx,Name
 call dword ptr [ReaderAddress]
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
 Edited:=ParamStr(2)='1';LoadOwnedImage;Owner:=@Buffer[0];Name:='archive.bin';
 for I:=0 to 18 do begin case I of
'''+cases+'''
 end;Move(ReaderAddress^,Selected,BodySize);
 for J:=0 to 1 do begin
 Exists:=J<>0;Opened:=0;Loaded:=0;Freed:=0;
 FillChar(Buffer,SizeOf(Buffer),$A5);Field:=PText(Cardinal(Owner)+Cardinal(Offset));Pointer(Field^):=nil;Field^:='old';
 Invoke;Check(BeforeSP=AfterSP);Check(BeforeFS=AfterFS);Check(SeenBX=$11223344);Check(SeenSI=$22334455);Check(SeenDI=$33445566);Check(SeenBP=$44556677);
 Check(Opened=J);Check(Loaded=J);Check(Freed=J);if Exists then Check(Field^=Name)else Check(Field^='old');Field^:='';
 for N:=-16 to 287 do if(N<Offset)or(N>=Offset+4)then Check(Buffer[N]=$A5);
 for N:=0 to BodySize-1 do Check(PByte(Cardinal(ReaderAddress)+Cardinal(N))^=Selected[N]);
 end;end;
 Name:='';Check(VirtualFree(Image,0,MEM_RELEASE));Raw.Free;
 WriteLn('{"checks":',Checks,',"invocations":38,"entry_executed":false}');
end.
'''

def run(project,cfg,compiler,baseline,edited):
    directory=project/UNIT;(directory/'MappedArchiveChecks.dpr').write_bytes(program().encode());settings=copy.deepcopy(cfg);settings.update(entry_point='MappedArchiveChecks.dpr',output_image='MappedArchiveChecks.exe');compiler(project,settings);rows=[]
    for path,flag in [(baseline,'0'),(edited,'1')]:
        value=subprocess.run([str(directory/'build/MappedArchiveChecks.exe'),str(path),flag],cwd=directory,capture_output=True,text=True,timeout=30)
        assert value.returncode==0,(value.stdout,value.stderr);rows.append(json.loads(value.stdout))
    return dict(baseline=rows[0],edited=rows[1],boundary_entry_models=23,installed_function_patches=0,scope='All nineteen complete mapped wrappers from each full EXE, absent/success paths, stream cleanup, post-load commit, guarded fields, stack/FS and four nonvolatile registers. Existence/open/load/assignment/free entry models are explicit. Exception unwinding is checked in source fixtures, not in mapped native code. Native filesystem/decoders, native owning objects and PE entry excluded.')
