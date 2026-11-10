"""Execute the installed ray/plane function from owned complete EXEs, no PE entry."""
import ast
import copy
import json
import subprocess
from pathlib import Path

HERE = Path(__file__).resolve().parent
HEADER = r'''program SourceDataChecks;
{$APPTYPE CONSOLE}{$IMAGEBASE $10000000}
uses Windows,SysUtils,Classes;
type PCard=^Cardinal; PFloat=^Single; TVector=array[0..3]of Single;
 TRay=function(const A,B,C,D:TVector; P:Pointer):Boolean;
var Raw:TMemoryStream; Image,ReaderAddress:Pointer;ImageSize:Cardinal;
 Checks,I,J,Calls:Integer; Ray:TRay; A,B,C,D:TVector;
 Expected,Actual,Edited:Boolean; Epsilon,Value:Single;
 BeforeSP,AfterSP,BeforeFS,AfterFS,SeenBX,SeenSI,SeenDI,SeenBP:Cardinal;
procedure Check(OK:Boolean);begin Inc(Checks);if not OK then begin WriteLn('FAIL ',Checks,' case ',I,' sign ',J);Halt(1);end;end;
procedure InvokeRay;begin Actual:=Ray(A,B,C,D,nil);end;
procedure InvokeGuarded;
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
 call InvokeRay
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
BODY = r'''
begin
 Edited:=ParamStr(2)='1';LoadOwnedImage;
 Ray:=TRay(Cardinal(Image)+$A74DC);
 if Edited then Epsilon:=0.25 else Epsilon:=1e-30;
 Check(PFloat(Cardinal(Image)+$4F4BD8)^=Epsilon);
 FillChar(A,SizeOf(A),0);FillChar(B,SizeOf(B),0);
 FillChar(C,SizeOf(C),0);FillChar(D,SizeOf(D),0);D[0]:=1;
 for J:=-1 to 1 do for I:=0 to 7 do begin
 case I of
 0:Value:=0;1:Value:=1e-31;2:Value:=1e-30;3:Value:=1e-29;
 4:Value:=0.125;5:Value:=0.25;6:Value:=0.5;else Value:=2;end;
 B[0]:=Value*J;Expected:=(B[0]>Epsilon)or(B[0]<-Epsilon);
 InvokeGuarded;Inc(Calls);Check(Actual=Expected);
 Check(BeforeSP=AfterSP);Check(BeforeFS=AfterFS);
 Check(SeenBX=$11223344);Check(SeenSI=$22334455);Check(SeenDI=$33445566);Check(SeenBP=$44556677);
 Check(B[0]=Value*J);Check(D[0]=1);Check(A[0]=0);Check(C[0]=0);
 Check(PFloat(Cardinal(Image)+$4F4BD8)^=Epsilon);
 end;
 Check(VirtualFree(Image,0,MEM_RELEASE));Raw.Free;
 WriteLn('{"checks":',Checks,',"ray_calls":',Calls,',"entry_executed":false,"boundary_models":0}');
end.
'''


def program():
    # Reuse only the existing bounds-checked PE loader/relocator, no test callbacks.
    tree = ast.parse((HERE.parent / 'scene-profiles-62/mapped_fixture.py').read_text())
    old = next(ast.literal_eval(node.value) for node in tree.body if isinstance(node, ast.Assign)
               and any(isinstance(t, ast.Name) and t.id == 'PROGRAM' for t in node.targets))
    def part(a, b):
        return old[old.index(a):old.index(b)]
    loader = part('procedure LoadOwnedImage;', 'procedure Test;')
    loader = loader.replace('PatchEntry($496A8C,@OnReadInteger);', '')
    loader = loader.replace('Move(ReaderAddress^,Selected,SizeOf(Selected));', '')
    return (HEADER + part('function U16', 'function OnReadInteger') +
            part('procedure RelocateImage(', 'procedure LoadOwnedImage;') + loader + BODY)


def run(project, cfg, compiler, baseline, edited):
    directory = project / cfg['source_directory']
    (directory / 'SourceDataChecks.dpr').write_text(program(), encoding='ascii')
    cfg = copy.deepcopy(cfg)
    cfg.update(entry_point='SourceDataChecks.dpr', output_image='SourceDataChecks.exe')
    compiler(project, cfg)
    results = []
    for image, flag in [(baseline, '0'), (edited, '1')]:
        result = subprocess.run([str(directory / 'build/SourceDataChecks.exe'), str(image), flag],
                                cwd=directory, capture_output=True, text=True, timeout=30)
        if result.returncode:
            raise RuntimeError((result.returncode, result.stdout, result.stderr))
        results.append(json.loads(result.stdout))
    return dict(baseline=results[0], edited=results[1], installed_function_patches=0,
                scope='Real RayCastPlaneIntersect and real dot-product helper from complete owned EXEs; '
                      '24 signed/zero/equality/near-threshold calls each, nil intersection output, '
                      'stack/FS/nonvolatile registers. No PE entry, game, renderer or exhaustive data-writer audit.')
