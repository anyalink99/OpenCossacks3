"""Owned complete-image CPU checks; PE entry and game are never executed."""
import copy,json,subprocess
import build
loader=build.load('_script80_owned_loader62',build.D/'experiments/scene-profiles-62/mapped_fixture.py')

HEADER=r'''program Script80MappedChecks;
{$APPTYPE CONSOLE}{$IMAGEBASE $10000000}{$R-}{$Q-}{$C-}
uses Windows,SysUtils,Classes,ScriptNative80,ScriptGuiNative80;
type PCard=^Cardinal;
 TUnary=function(Value:Single):Single;stdcall;
 TBinary=function(A,B:Single):Single;stdcall;
 TRange=function(Value,First,Last:Single):Boolean;stdcall;
 TIntRange=function(Value,First,Last:Integer):Boolean;stdcall;
 TIntChange=procedure(var Value:Integer;Amount:Integer);stdcall;
 TSetSync=procedure(Handle,Value:Integer);stdcall;
 TGetSync=function(Handle:Integer):Integer;stdcall;
 TByteValue=function(Value:Byte):AnsiChar;stdcall;
 TObjectBuffer=record Pre:array[0..15]of Byte;Data:array[0..439]of Byte;Post:array[0..15]of Byte;end;
 TSmallBuffer=record Pre:array[0..15]of Byte;Data:array[0..127]of Byte;Post:array[0..15]of Byte;end;
var Raw:TMemoryStream;Image:Pointer;ImageSize:Cardinal;
 Checks,Calls,I,J,K,V,GetResult,PendingHandle,PendingValue,BoundaryCalls:Integer;
 BeforeSP,AfterSP,BeforeFS,AfterFS,SeenBX,SeenSI,SeenDI,SeenBP:Cardinal;
 Edited,ResolvePresent,PropertyPresent:Boolean;
 ObjBuffer:TObjectBuffer;ContextBuffer,PropertyBuffer,FrameBuffer:TSmallBuffer;
 Obj:TGameObjectView;Ctx:TContextView;Props:TPropertiesView;Frame:TFrameAnimationView;
 SetSyncAddress,GetSyncAddress:Pointer;
 AbsValue,SqrtValue,SqrValue:TUnary;MaxValue,MinValue:TBinary;
 InRange:TRange;InRangeInt:TIntRange;IncrementValue,DecrementValue:TIntChange;Character:TByteValue;
 Saved:array[0..4095]of Byte;SavedAddresses:array[0..4095]of Pointer;SavedCount:Integer;
procedure Check(Value:Boolean);begin Inc(Checks);if not Value then begin WriteLn('Script80 mapped assertion ',Checks);Halt(1);end;end;
function OnContext:TContextView;begin Inc(BoundaryCalls);Result:=Ctx;end;
function OnResolve(Owner:TContextView;Handle:Integer):TGameObjectView;
begin Inc(BoundaryCalls);Check(Owner=Ctx);Check(Handle=117);if ResolvePresent then Result:=Obj else Result:=nil;end;
procedure InvokeSet;assembler;
asm
 push ebx
 push esi
 push edi
 push ebp
 mov ebx,$11223344
 mov esi,$22334455
 mov edi,$33445566
 mov ebp,$44556677
 mov BeforeSP,esp
 mov eax,fs:[0]
 mov BeforeFS,eax
 push PendingValue
 push PendingHandle
 call dword ptr [SetSyncAddress]
 mov AfterSP,esp
 mov eax,fs:[0]
 mov AfterFS,eax
 mov SeenBX,ebx
 mov SeenSI,esi
 mov SeenDI,edi
 mov SeenBP,ebp
 pop ebp
 pop edi
 pop esi
 pop ebx
end;
procedure PreserveCheck;begin Check(BeforeSP=AfterSP);Check(BeforeFS=AfterFS);Check(SeenBX=$11223344);Check(SeenSI=$22334455);Check(SeenDI=$33445566);Check(SeenBP=$44556677);end;
procedure SaveBody(RVA,Count:Cardinal);var N:Cardinal;begin for N:=0 to Count-1 do begin Check(SavedCount<Length(Saved));SavedAddresses[SavedCount]:=Pointer(Cardinal(Image)+RVA+N);Saved[SavedCount]:=PByte(SavedAddresses[SavedCount])^;Inc(SavedCount);end;end;
'''

TESTS=r'''
procedure GuardCheck;
var N:Integer;
begin
 for N:=0 to 15 do begin
 Check(ObjBuffer.Pre[N]=$A5);Check(ObjBuffer.Post[N]=$A5);
 Check(ContextBuffer.Pre[N]=$A5);Check(ContextBuffer.Post[N]=$A5);
 Check(PropertyBuffer.Pre[N]=$A5);Check(PropertyBuffer.Post[N]=$A5);
 Check(FrameBuffer.Pre[N]=$A5);Check(FrameBuffer.Post[N]=$A5);
 end;
end;
procedure Test;
var A,B,Expected:Single;R:Integer;
begin
 FillChar(ObjBuffer,SizeOf(ObjBuffer),$A5);FillChar(ContextBuffer,SizeOf(ContextBuffer),$A5);
 FillChar(PropertyBuffer,SizeOf(PropertyBuffer),$A5);FillChar(FrameBuffer,SizeOf(FrameBuffer),$A5);
 Obj:=TGameObjectView(@ObjBuffer.Data[0]);Ctx:=TContextView(@ContextBuffer.Data[0]);Props:=TPropertiesView(@PropertyBuffer.Data[0]);Frame:=TFrameAnimationView(@FrameBuffer.Data[0]);
 Obj.Properties:=Props;
 for I:=-128 to 128 do begin
  A:=I/4;B:=(17-I)/8;
  Check(AbsValue(A)=Abs(A));Inc(Calls);
  Check(Abs(SqrtValue(I*I)-Abs(I))<0.0001);Inc(Calls);
  Check(SqrValue(A)=A*A);Inc(Calls);
  if Edited then begin if A<B then Expected:=A else Expected:=B;end
  else begin if A>B then Expected:=A else Expected:=B;end;
  Check(MaxValue(A,B)=Expected);Inc(Calls);
  if A<B then Expected:=A else Expected:=B;Check(MinValue(A,B)=Expected);Inc(Calls);
  Check(InRange(A,-10,10)=((A>=-10)and(A<=10)));Inc(Calls);
  Check(InRangeInt(I,-50,50)=((I>=-50)and(I<=50)));Inc(Calls);
  V:=I;IncrementValue(V,7);Check(V=I+7);Inc(Calls);DecrementValue(V,11);Check(V=I-4);Inc(Calls);
  Check(Ord(Character(Byte(I)))=Byte(I));Inc(Calls);
  for J:=0 to 1 do for K:=0 to 1 do begin
   ResolvePresent:=J<>0;PropertyPresent:=K<>0;
   if PropertyPresent then Props.FrameAnimation:=Frame else Props.FrameAnimation:=nil;
   Frame.SyncOption:=$A5;PendingHandle:=117;PendingValue:=I;
   InvokeSet;PreserveCheck;Inc(Calls);
   if ResolvePresent and PropertyPresent then Check(Frame.SyncOption=Byte(I))else Check(Frame.SyncOption=$A5);
   R:=TGetSync(GetSyncAddress)(117);Inc(Calls);
   if ResolvePresent and PropertyPresent then Check(R=Byte(I))else Check(R=0);
   GuardCheck;
  end;
 end;
 for I:=0 to SavedCount-1 do Check(PByte(SavedAddresses[I])^=Saved[I]);
end;
begin
 Edited:=ParamStr(2)='1';LoadOwnedImage;
 AbsValue:=TUnary(Cardinal(Image)+$20E224);SqrtValue:=TUnary(Cardinal(Image)+$20E2F4);SqrValue:=TUnary(Cardinal(Image)+$20E30C);
 MaxValue:=TBinary(Cardinal(Image)+$20E264);MinValue:=TBinary(Cardinal(Image)+$20E28C);
 InRange:=TRange(Cardinal(Image)+$20E3EC);InRangeInt:=TIntRange(Cardinal(Image)+$20E410);
 IncrementValue:=TIntChange(Cardinal(Image)+$20E2B4);DecrementValue:=TIntChange(Cardinal(Image)+$20E2C4);Character:=TByteValue(Cardinal(Image)+$20E080);
 SetSyncAddress:=Pointer(Cardinal(Image)+$250288);GetSyncAddress:=Pointer(Cardinal(Image)+$250250);
 PatchEntry($305944,@OnContext);PatchEntry($306090,@OnResolve);
 Check(FlushInstructionCache(GetCurrentProcess,Image,ImageSize));
__SAVE_BODIES__
 Test;Check(Calls=4626);Check(BoundaryCalls=4112);
 Check(VirtualFree(Image,0,MEM_RELEASE));Raw.Free;
 WriteLn('{"checks":',Checks,',"installed_calls":',Calls,',"modeled_context_calls":',BoundaryCalls,',"entry_executed":false,"game_executed":false}');
end.
'''

def program():
    p=loader.PROGRAM
    helpers=p[p.index('function U16'):p.index('function OnReadInteger')]
    relocation=p[p.index('procedure RelocateImage'):p.index('procedure LoadOwnedImage')]
    image=p[p.index('procedure LoadOwnedImage'):p.index(' ReaderAddress:=')]+ '\nend;\n'
    sample={0x60e224,0x60e2f4,0x60e30c,0x60e264,0x60e28c,0x60e3ec,0x60e410,0x60e2b4,0x60e2c4,0x60e080,0x650288,0x650250}
    rows=[q for q in build.read('api.json')if q['va']in sample];assert len(rows)==12
    save='\n'.join('SaveBody($%X,%d);'%(q['va']-0x400000,q['size'])for q in rows)
    return HEADER+helpers+relocation+image+TESTS.replace('__SAVE_BODIES__',save)

def run(project,cfg,baseline,edited):
    directory=project/build.UNIT;(directory/'Script80MappedChecks.dpr').write_bytes(program().encode())
    settings=copy.deepcopy(cfg);settings.update(entry_point='Script80MappedChecks.dpr',output_image='Script80MappedChecks.exe')
    build.base.carrier_compile.compile_carrier(project,settings);results=[]
    for path,flag in [(baseline,'0'),(edited,'1')]:
        result=subprocess.run([str(directory/'build/Script80MappedChecks.exe'),str(path),flag],cwd=directory,capture_output=True,text=True,timeout=30)
        assert result.returncode==0,(result.stdout,result.stderr);results.append(json.loads(result.stdout))
    return dict(baseline=results[0],edited=results[1],installed_bodies_exercised=12,selected_entry_patches=0,modeled_native_entries=[0x705944,0x706090],
                scope='Actual12 installed bodies from each complete EXE; pure scalar math plus valid/nil-handle/nil-frame-property and byte-truncation paths for animation synchronization. Guards, stack/FS/nonvolatile registers and unchanged selected code checked. Context/Resolve are explicit models. No VM execution, real game objects, natural frames, GUI rendering, managed engine lifetime or PE entry.')
