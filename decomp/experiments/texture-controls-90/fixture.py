"""Execute owned whole-image texture methods with explicit context/GL boundary models."""
from pathlib import Path
import copy,json,subprocess,tempfile
import build

HEADER=r'''program Texture90Owned;
{$APPTYPE CONSOLE}{$R-}{$Q-}{$B-}
uses Windows,Classes,SysUtils,TextureControl90;
type PCard=^Cardinal;PWord=^Word;PByte=^Byte;
 TSelfProc=procedure(Self:Pointer);
 TIntProc=procedure(Self:Pointer;Value:Integer);
 TFloatProc=procedure(Self:Pointer;Value:Single);
 TAssignProc=procedure(Self,Source:Pointer);
 TFloatFunction=function(Self:Pointer):Single;
 TApplyProc=procedure(Self:Pointer;var Context:TRenderContext;Sender:TObject);
 TUnapplyProc=function(Self:Pointer;var Context:TRenderContext):Boolean;
var Raw:TMemoryStream;Image:Pointer;ImageSize,Checks:Cardinal;
 MRaw,SRaw,HRaw,TRaw:array[0..287]of Byte;
 M:TMipmapView;Shader:TShaderView;Handle:THandleView;Texture:TTextureView;
 VM:array[0..17]of Pointer;Context:TRenderContext;
 Current,Capable,KeepApplied,Edited:Boolean;
 Changes,Allocations,Allocates,Initializes,Applies,Unapplies,Activations,Deactivations,Updates,GLCalls:Integer;
 I,J:Integer;Target:Cardinal;ExpectedMax:Single;Phase:AnsiString;
 Selected:array[0..13]of AnsiString;
 Seen:array[0..13]of Pointer;
 Sizes:array[0..13]of Integer;
 BeforeSP,AfterSP,BeforeFS,AfterFS,SeenBX,SeenSI,SeenDI,SeenBP:Cardinal;
 InitAddress:Pointer;
procedure Check(Value:Boolean);begin Inc(Checks);if not Value then begin WriteLn('fixture failure ',Checks,' I=',I,' phase=',Phase);Halt(71);end;end;
function Address(VA:Cardinal):Pointer;begin Result:=Pointer(Cardinal(Image)+VA-$400000);end;
procedure OnChange(Self:Pointer);begin Check(Self=Texture);Inc(Changes);end;
function OnCapable(Self:Pointer):Boolean;begin Check(Self=Texture);Result:=Capable;end;
function OnCurrent(Self:Pointer):Boolean;begin Check(Self=Texture);Result:=Current;end;
procedure OnActivate(Self:Pointer);begin Check(Self=Texture);Check(not Current);Current:=True;Inc(Activations);end;
procedure OnDeactivate(Self:Pointer);begin Check(Self=Texture);Check(Current);Current:=False;Inc(Deactivations);end;
procedure OnAllocate(Self:Pointer);
begin
 Check(Self=Handle);Check(Handle.Handle=0);
 Check(TMethod(Handle.OnAllocate).Code=Address($4EB7FC));Check(TMethod(Handle.OnAllocate).Data=Shader);
 Check(TMethod(Handle.OnDestroy).Code=Address($4EB7EC));Check(TMethod(Handle.OnDestroy).Data=Shader);
 Handle.Handle:=$55;Inc(Allocations);
end;
procedure OnUpdated(Self:Pointer);begin Check(Self=Handle);Inc(Updates);end;
procedure OnDoAllocate(Self:Pointer);begin Check(Self=Shader);Check(Handle.Handle=$55);Inc(Allocates);end;
procedure OnInitialize(Self:Pointer);begin Check(Self=Shader);Check(not Shader.Dirty);Check(Current);Inc(Initializes);end;
procedure OnApply(Self:Pointer;var R:TRenderContext;Sender:TObject);
begin Check(Self=Shader);Check(@R=@Context);Check(Sender=Texture);Inc(Applies);end;
function OnUnapply(Self:Pointer;var R:TRenderContext):Boolean;
begin Check(Self=Shader);Check(@R=@Context);Inc(Unapplies);Result:=KeepApplied;end;
procedure OnParameteri(A,B:Cardinal;Value:Integer);stdcall;
begin
 Check(A=Target);Check((GLCalls=0)or(GLCalls=1));
 if GLCalls=0 then begin Check(B=$813C);Check(Value=M.BaseLevel);end
 else begin Check(B=$813D);Check(Value=M.MaxLevel);end;Inc(GLCalls);
end;
procedure OnParameterf(A,B:Cardinal;Value:Single);stdcall;
begin
 Check(A=Target);Check((GLCalls=2)or(GLCalls=3));
 if GLCalls=2 then begin Check(B=$813A);Check(Value=M.MinLOD);end
 else begin Check(B=$813B);Check(Value=M.MaxLOD);end;Inc(GLCalls);
end;
procedure InvokeInitialize;assembler;
asm
 push ebx;push esi;push edi;push ebp
 mov ebx,$11223344;mov esi,$22334455;mov edi,$33445566;mov ebp,$44556677
 mov BeforeSP,esp;mov eax,fs:[0];mov BeforeFS,eax
 mov eax,Shader;call dword ptr [InitAddress]
 mov AfterSP,esp;mov eax,fs:[0];mov AfterFS,eax
 mov SeenBX,ebx;mov SeenSI,esi;mov SeenDI,edi;mov SeenBP,ebp
 pop ebp;pop edi;pop esi;pop ebx
end;
'''

TAIL=r'''
procedure PatchEntry(VA:Cardinal;Target:Pointer);
var P:PByte;
begin P:=Address(VA);P^:=$E9;PCard(Cardinal(P)+1)^:=Cardinal(Target)-Cardinal(P)-5;end;
procedure Prepare;
const VAs:array[0..13]of Cardinal=($4EB694,$4EB6C8,$4EB760,$4EB794,$4EB804,$4EB844,$4EB858,$4EB86C,$4EB890,$4EB8B4,$4EB8F0,$4EB900,$4EB910,$4EB998);
 Lens:array[0..13]of Integer=(50,150,50,34,9,17,17,34,34,47,13,13,79,37);
begin
 PatchEntry($4EBD60,@OnChange);PatchEntry($4ED284,@OnCapable);
 PatchEntry($4C00DC,@OnCurrent);PatchEntry($4C0464,@OnActivate);PatchEntry($4C04C8,@OnDeactivate);
 PatchEntry($4C06C0,@OnAllocate);PatchEntry($4C0710,@OnUpdated);
 PatchEntry($4AFC4C,@OnParameteri);PatchEntry($4AFC3C,@OnParameterf);
 for I:=0 to 13 do begin Sizes[I]:=Lens[I];Seen[I]:=Address(VAs[I]);SetLength(Selected[I],Lens[I]);Move(Seen[I]^,Selected[I][1],Lens[I]);end;
 Check(FlushInstructionCache(GetCurrentProcess,Image,ImageSize));
 FillChar(MRaw,SizeOf(MRaw),$A5);FillChar(SRaw,SizeOf(SRaw),$A5);
 FillChar(HRaw,SizeOf(HRaw),$A5);FillChar(TRaw,SizeOf(TRaw),$A5);
 M:=TMipmapView(@MRaw[16]);Shader:=TShaderView(@SRaw[16]);Handle:=THandleView(@HRaw[16]);Texture:=TTextureView(@TRaw[16]);
 FillChar(VM,SizeOf(VM),0);VM[$38 div 4]:=@OnDoAllocate;VM[$3C div 4]:=@OnApply;VM[$40 div 4]:=@OnUnapply;VM[$44 div 4]:=@OnInitialize;
 PCard(Shader)^:=Cardinal(@VM[0]);PCard(M)^:=Cardinal(Address($4E7D90));
 Shader.Handle:=Handle;Handle.Context:=TContextView(Texture);M.Owner:=Texture;
 InitAddress:=Address($4EB6C8);Target:=$0DE1;
end;
procedure TestMipmaps;
var Other:array[0..39]of Byte;Old:Integer;
begin
 Phase:='mipmap defaults';
 Check(TFloatFunction(Address($4EB8F0))(M)=-1000);
 Check(TFloatFunction(Address($4EB900))(M)=ExpectedMax);
 TSelfProc(Address($4EB8B4))(M);Check(M.BaseLevel=0);Check(M.MaxLevel=1000);Check(M.MinLOD=-1000);Check(M.MaxLOD=ExpectedMax);
 Changes:=0;Phase:='mipmap setters';
 TIntProc(Address($4EB844))(M,I-257);Check(M.BaseLevel=I-257);Check(Changes=1);
 TIntProc(Address($4EB844))(M,I-257);Check(Changes=1);
 TIntProc(Address($4EB858))(M,I+32);Check(M.MaxLevel=I+32);Check(Changes=2);
 TFloatProc(Address($4EB86C))(M,I/4);Check(M.MinLOD=I/4);Check(Changes=3);
 TFloatProc(Address($4EB86C))(M,I/4);Check(Changes=3);
 TFloatProc(Address($4EB890))(M,I/8);Check(M.MaxLOD=I/8);Check(Changes=4);
 TFloatProc(Address($4EB890))(M,I/8);Check(Changes=4);
 Phase:='mipmap assign';FillChar(Other,SizeOf(Other),0);TMipmapView(@Other[8]).BaseLevel:=7;TMipmapView(@Other[8]).MaxLevel:=31;
 TMipmapView(@Other[8]).MinLOD:=-5;TMipmapView(@Other[8]).MaxLOD:=13;
 TAssignProc(Address($4EB998))(M,@Other[8]);Check(Changes=5);Check(M.Owner=Texture);
 Check(M.BaseLevel=7);Check(M.MaxLevel=31);Check(M.MinLOD=-5);Check(M.MaxLOD=13);
 TAssignProc(Address($4EB998))(M,nil);Check(Changes=5);
 Phase:='mipmap GL';for J:=0 to 1 do begin Capable:=J<>0;GLCalls:=0;TIntProc(Address($4EB910))(M,Target);if Capable then Check(GLCalls=4)else Check(GLCalls=0);end;
end;
procedure TestShader;
var Keep:Boolean;
begin
 Phase:='shader';
 Shader.Enabled:=False;Shader.Applied:=False;Shader.Dirty:=False;Handle.Handle:=0;
 Allocations:=0;Allocates:=0;Initializes:=0;Applies:=0;Unapplies:=0;Updates:=0;Activations:=0;Deactivations:=0;
 TApplyProc(Address($4EB760))(Shader,Context,TObject(Texture));Check(Shader.Applied);Check(Allocations=0);Check(Applies=0);
 Check(not TUnapplyProc(Address($4EB794))(Shader,Context));Check(not Shader.Applied);Check(Unapplies=0);
 TIntProc(Address($4EB804))(Shader,1);Check(Shader.Enabled);
 TApplyProc(Address($4EB760))(Shader,Context,TObject(Texture));Check(Shader.Applied);Check(Allocations=1);Check(Allocates=1);Check(Applies=1);Check(Shader.Dirty);
 TSelfProc(Address($4EB694))(Shader);Check(Allocations=1);
 Phase:='shader initialize';Current:=False;InvokeInitialize;Check(Initializes=1);Check(Updates=1);Check(Activations=1);Check(Deactivations=1);Check(not Current);Check(not Shader.Dirty);
 Check(BeforeSP=AfterSP);Check(BeforeFS=AfterFS);Check(SeenBX=$11223344);Check(SeenSI=$22334455);Check(SeenDI=$33445566);Check(SeenBP=$44556677);
 InvokeInitialize;Check(Initializes=1);Check(Updates=1);
 Shader.Dirty:=True;Current:=True;InvokeInitialize;Check(Initializes=2);Check(Updates=2);Check(Activations=1);Check(Deactivations=1);Check(Current);
 Phase:='shader unapply';KeepApplied:=True;Check(TUnapplyProc(Address($4EB794))(Shader,Context));Check(Shader.Applied);
 KeepApplied:=False;Check(not TUnapplyProc(Address($4EB794))(Shader,Context));Check(not Shader.Applied);Check(Unapplies=2);
 TIntProc(Address($4EB804))(Shader,0);Check(not Shader.Enabled);
end;
procedure Guards;
var A,B:Integer;
begin
 Phase:='guards';
 for A:=0 to 15 do begin Check(MRaw[A]=$A5);Check(SRaw[A]=$A5);Check(HRaw[A]=$A5);Check(TRaw[A]=$A5);end;
 for A:=40 to High(MRaw)do Check(MRaw[A]=$A5);
 for A:=88 to High(SRaw)do Check(SRaw[A]=$A5);
 for A:=48 to High(HRaw)do Check(HRaw[A]=$A5);
 for A:=0 to High(TRaw)do Check(TRaw[A]=$A5);
 for A:=0 to 13 do for B:=1 to Sizes[A]do Check(PByte(Cardinal(Seen[A])+Cardinal(B-1))^=Byte(Selected[A][B]));
end;
begin
 Edited:=ParamStr(2)='1';if Edited then ExpectedMax:=999 else ExpectedMax:=1000;
 LoadOwnedImage;Prepare;
 for I:=0 to 255 do begin TestMipmaps;TestShader;Guards;end;
 Check(VirtualFree(Image,0,MEM_RELEASE));Raw.Free;
 WriteLn('{"checks":',Checks,',"iterations":256,"methods":14,"boundary_entry_patches":9,"installed_function_patches":0,"entry_executed":false}');
end.
'''

def program():
    old=build.load('_texture90_loader',build.D/'experiments/scene-profiles-62/mapped_fixture.py').PROGRAM
    words=old[old.index('function U16'):old.index('procedure PatchEntry')]
    loader=old[old.index('procedure RelocateImage'):old.index(' ReaderAddress:=')]
    loader+=' Check(FlushInstructionCache(GetCurrentProcess,Image,ImageSize));\nend;\n'
    return HEADER+words+loader+TAIL


def run(project,cfg,images):
    out=Path(tempfile.mkdtemp(prefix='c3-texture90-'));success=False
    try:
        build.stage_sources(project,out,cfg);directory=out/build.UNIT
        (directory/'Texture90Owned.dpr').write_bytes(program().encode())
        settings=copy.deepcopy(cfg);settings.update(entry_point='Texture90Owned.dpr',output_image='Texture90Owned.exe')
        build.base.carrier_compile.compile_carrier(out,settings)
        results=[]
        for path,flag in images:
            value=subprocess.run([str(directory/'build/Texture90Owned.exe'),str(path),flag],cwd=directory,capture_output=True,text=True,timeout=45)
            assert value.returncode==0,(value.returncode,value.stdout,value.stderr)
            result=json.loads(value.stdout);assert result['iterations']==256 and result['methods']==14 and result['installed_function_patches']==0
            results.append(result)
        success=True
        return dict(results=results,scope='Actual 14 methods from each complete relocated EXE. Nine explicit context/handle/observer/GL entry models and four synthetic virtual callbacks. No PE entry, real driver/context, callbacks from natural frames, lifetime or exception unwinding tested.')
    finally:
        if success:build.cleanup(out)
        else:
            folder=build.ROOT/'.local/probe90';folder.mkdir(exist_ok=True)
            (folder/'last-failed-fixture.json').write_bytes(build.ENC(dict(directory=str(out))))
