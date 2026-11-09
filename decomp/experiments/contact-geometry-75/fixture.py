"""Real scalar native geometry on owned finite/precomputed group frames."""
import ast,copy,json,subprocess
from pathlib import Path
EXP=Path(__file__).resolve().parent;UNIT='pascal-contact-geometry-75'
BRIDGES={'ContactGeometry75.UpdateBounds':0x7b3c28,'ContactGeometry75.PointClass':0x50ef78,'ContactGeometry75.SegmentDistance':0x4a5d98,'GroupGeometry.Normalize':0x4a3308,'GroupGeometry.RotateY':0x4a3c30,'GroupGeometry.Scale':0x4a368c,'GroupGeometry.Add':0x4a2338,'GroupGeometry.Subtract':0x4a2504}
HEADER=r"""program GeometryChecks;
{$APPTYPE CONSOLE}{$IMAGEBASE $10000000}
uses Windows,Classes,SysUtils,GroupGeometry,ContactGeometry75;
type PCard=^Cardinal;TDistanceFn=function(A,B:PGroup):Single;
var Raw:TMemoryStream;Image,ReaderAddress:Pointer;ImageSize:Cardinal;
 AB,BB:array[-16..447]of Byte;FA,FB:array[-16..91]of Byte;
 BA,BC:array[-16..447]of Byte;BF,BG:array[-16..91]of Byte;
 A,B:PGroup;Origin,Direction,Point:TVector3;DF:TDistanceFn;
 Checks,Scenarios,I,J,K,L,Mode,Heading,Sign:Integer;X,Z,Expected,Actual,ReverseValue,Threshold:Single;
 Edited,SourceMode:Boolean;Context:string;
 ArgAddress,ArgA,ArgB,ArgC:Pointer;ArgThreshold,ArgResult:Single;ArgBool:Boolean;
 BeforeSP,AfterSP,BeforeFS,AfterFS,SeenBX,SeenSI,SeenDI,SeenBP:Cardinal;
procedure Check(Value:Boolean);begin Inc(Checks);if not Value then begin WriteLn('FAIL ',Checks,' ',Context);Halt(1);end;end;
function Vec(X,Y,Z:Single):TVector3;begin Result.X:=X;Result.Y:=Y;Result.Z:=Z;end;
procedure ABI;
begin Context:='ABI';Check(BeforeSP=AfterSP);Check(BeforeFS=AfterFS);Check(SeenBX=$11223344);Check(SeenSI=$22334455);Check(SeenDI=$33445566);Check(SeenBP=$44556677);end;
procedure InvokeDistance;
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
 mov eax,ArgA
 mov edx,ArgB
 call dword ptr [ArgAddress]
 fstp dword ptr ArgResult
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
function DistanceCall(P,Q:PGroup):Single;
begin ArgAddress:=@DF;ArgA:=P;ArgB:=Q;InvokeDistance;ABI;Result:=ArgResult;end;
procedure Bridge(Entry:Pointer;VA:Cardinal);
var Old,Unused:Cardinal;
begin Check(VirtualProtect(Entry,5,PAGE_EXECUTE_READWRITE,Old));PByte(Entry)^:=$E9;
 PCard(Cardinal(Entry)+1)^:=Cardinal(Image)+VA-$400000-Cardinal(Entry)-5;
 Check(VirtualProtect(Entry,5,Old,Unused));Check(FlushInstructionCache(GetCurrentProcess,Entry,5));end;
procedure Snapshot;
begin Move(AB,BA,SizeOf(AB));Move(BB,BC,SizeOf(BB));Move(FA,BF,SizeOf(FA));Move(FB,BG,SizeOf(FB));end;
procedure Unchanged;
begin Context:='borrowed frame guards';for L:=-16 to 447 do begin Check(AB[L]=BA[L]);Check(BB[L]=BC[L]);end;
 for L:=-16 to 91 do begin Check(FA[L]=BF[L]);Check(FB[L]=BG[L]);end;end;
procedure Init;
begin FillChar(AB,SizeOf(AB),$A5);FillChar(BB,SizeOf(BB),$A5);FillChar(FA,SizeOf(FA),$A5);FillChar(FB,SizeOf(FB),$A5);
 A:=PGroup(@AB[0]);B:=PGroup(@BB[0]);A^.Formation:=PFormation(@FA[0]);B^.Formation:=PFormation(@FB[0]);
 PCard(@FA[12])^:=0;PCard(@FB[12])^:=0;
 with A^.Formation^ do begin Left:=1;Right:=1;Front:=1;Back:=1;end;
 with B^.Formation^ do begin Left:=1;Right:=1;Front:=1;Back:=1;end;
 A^.Position:=Vec(0,0,0);B^.Position:=Vec(0,0,0);A^.Direction:=Vec(0,0,1);B^.Direction:=Vec(0,0,1);
 A^.FallbackDirection:=Vec(0,0,1);B^.FallbackDirection:=Vec(0,0,1);A^.DirectionCount:=1;B^.DirectionCount:=1;
 A^.WidthScale:=1;A^.DepthScale:=1;B^.WidthScale:=1;B^.DepthScale:=1;end;
procedure Near(V,E:Single);
begin Context:='distance '+FloatToStr(V)+' expected '+FloatToStr(E);Check(Abs(V-E)<0.0001);end;
"""
BODY=r"""
 Context:='layouts';Check(SizeOf(TVector3)=12);Check(SizeOf(TFormation)=76);Check(SizeOf(TGroup)=332);
 Init;Check(Cardinal(@A^.Formation)-Cardinal(A)=20);Check(Cardinal(@A^.Position)-Cardinal(A)=72);Check(Cardinal(@A^.Direction)-Cardinal(A)=84);
 Check(Cardinal(@A^.FallbackDirection)-Cardinal(A)=112);Check(Cardinal(@A^.WidthScale)-Cardinal(A)=136);Check(Cardinal(@A^.DepthScale)-Cardinal(A)=140);Check(Cardinal(@A^.DirectionCount)-Cardinal(A)=328);
 Check(Cardinal(@A^.Formation^.Left)-Cardinal(A^.Formation)=60);Check(Cardinal(@A^.Formation^.Back)-Cardinal(A^.Formation)=72);
 Context:='scalar mode';Check((PByte(Cardinal(Image)+$4F4C08)^and 1)=0);
 for Mode:=0 to 1 do for Heading:=0 to 3 do for I:=-5 to 5 do for J:=-5 to 5 do begin
 Init;A^.DirectionCount:=Mode;B^.DirectionCount:=Mode;
 case Heading of 0:Direction:=Vec(0,0,1);1:Direction:=Vec(1,0,0);2:Direction:=Vec(0,0,-1);else Direction:=Vec(-1,0,0);end;
 A^.Direction:=Direction;B^.Direction:=Direction;A^.FallbackDirection:=Direction;B^.FallbackDirection:=Direction;
 B^.Position:=Vec(I,0,J);Snapshot;X:=Abs(I)-2;if X<0 then X:=0;Z:=Abs(J)-2;if Z<0 then Z:=0;Expected:=Sqrt(X*X+Z*Z);
 Actual:=DistanceCall(A,B);ReverseValue:=DistanceCall(B,A);Near(Actual,Expected);Near(ReverseValue,Expected);Unchanged;Inc(Scenarios);end;
 Init;B^.Position:=Vec(0.5,5,0.5);Snapshot;Actual:=DistanceCall(A,B);ReverseValue:=DistanceCall(B,A);
 if Edited then Expected:=5 else Expected:=0;Near(Actual,Expected);Near(ReverseValue,Expected);Unchanged;Inc(Scenarios);
 Init;B^.Position:=Vec(5,3,0);Snapshot;Near(DistanceCall(A,B),Sqrt(18));Near(DistanceCall(B,A),Sqrt(18));Unchanged;Inc(Scenarios);
 Check(VirtualFree(Image,0,MEM_RELEASE));Raw.Free;
 WriteLn('{"checks":',Checks,',"scenarios":',Scenarios,',"boundary_models":0,"entry_executed":false}');
end.
"""
def program(source=False):
    tree=ast.parse((EXP.parent/'scene-profiles-62/mapped_fixture.py').read_text())
    old=next(ast.literal_eval(q.value)for q in tree.body if isinstance(q,ast.Assign)and any(isinstance(t,ast.Name)and t.id=='PROGRAM'for t in q.targets))
    def part(a,b):return old[old.index(a):old.index(b)]
    loader=part('procedure LoadOwnedImage;','procedure Test;').replace('PatchEntry($496A8C,@OnReadInteger);','').replace('Move(ReaderAddress^,Selected,SizeOf(Selected));','')
    setup="Edited:=ParamStr(2)='1';Context:='loader';LoadOwnedImage;\n"
    if source:
        setup+='\n'.join(f'Bridge(@{k},${v:X});'for k,v in BRIDGES.items())
        setup+='\nDF:=ContactGeometry75.Distance;\n'
    else:setup+='DF:=TDistanceFn(Cardinal(Image)+$3BEB40);\n'
    return HEADER+part('function U16','function OnReadInteger')+part('procedure RelocateImage(','procedure LoadOwnedImage;')+loader+'\nbegin\n'+setup+BODY

def execute(project,cfg,compiler,images,source=False):
    folder=project/UNIT;(folder/'GeometryChecks.dpr').write_bytes(program(source).encode());settings=copy.deepcopy(cfg);settings.update(entry_point='GeometryChecks.dpr',output_image='GeometryChecks.exe');compiler(project,settings);rows=[]
    for image,flag in images:
        p=subprocess.run([str(folder/'build/GeometryChecks.exe'),str(image),flag],cwd=folder,capture_output=True,text=True,timeout=45);assert p.returncode==0,(p.stdout,p.stderr);rows.append(json.loads(p.stdout))
    return rows

def run(project,cfg,compiler,n):
    native=project/'owned-native.exe';native.write_bytes(n.__data__)
    r=execute(project,cfg,compiler,[(native,'0')],True)[0]
    return dict(r,source_boundary_bridges_to_real_native=len(BRIDGES),installed_source_entry_patches=0,scope='Fresh Pascal distance, reused Pascal corners, real native scalar math and precomputed zero-grid bounds branch on finite owned borrowed frames. No result models, active grid recomputation, owning lifetime, nonfinite/degenerate geometry, PE entry or game execution.')

def mapped(project,cfg,compiler,baseline,edited):
    a,b=execute(project,cfg,compiler,[(baseline,'0'),(edited,'1')])
    return dict(baseline=a,edited=b,installed_source_entry_patches=0,native_service_entry_patches=0,boundary_models=0,owned_clock_cell_redirects=0,scope='The installed Pascal distance body execute with unchanged real native callees. Scalar finite/precomputed zero-grid branch only; no PE entry or installed game.')
