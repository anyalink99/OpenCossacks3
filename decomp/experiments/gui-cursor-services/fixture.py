"""Actual recovered services on owned buffers; native message dispatch is modeled."""
import copy,json,subprocess
import build

PROGRAM=r'''program CursorServiceChecks;
{$APPTYPE CONSOLE}{$R-}{$Q-}
uses SysUtils,CursorServices;
type TControlBuffer=array[0..155]of Byte;TWindowBuffer=array[0..267]of Byte;
 THostBuffer=array[0..87]of Byte;
var A,B,ASaved,BSaved:TControlBuffer;W,WSaved:TWindowBuffer;H,HSaved:THostBuffer;
 C1,C2:TControlCursorView;Window:TWindowCursorView;Host:TCursorHostView;
 I,J,K,Connected,Alias,N,Invocations,ExpectedCalls:Integer;Edited:Boolean;
 OldValue,NewValue,Expected1,Expected2,ExpectedWindow:SmallInt;
 ExpectedSelf:array[0..3]of Pointer;
const Values:array[0..4]of SmallInt=(-32768,-1,0,1,32767);
procedure Check(B:Boolean);begin Inc(N);if not B then begin WriteLn('assertion ',N);Halt(1);end;end;
procedure Start;
begin
 FillChar(A,SizeOf(A),$A5);FillChar(B,SizeOf(B),$5A);
 FillChar(W,SizeOf(W),$CC);FillChar(H,SizeOf(H),$DD);
 C1.Cursor:=Values[(I+1)mod 5];C2.Cursor:=Values[(J+2)mod 5];
 Window.Cursor:=OldValue;Window.Control:=C1;Host.Window:=Window;Host.Control:=C2;
 Expected1:=C1.Cursor;Expected2:=C2.Cursor;ExpectedWindow:=OldValue;
 Calls:=0;ExpectedCalls:=0;FillChar(CallSelf,SizeOf(CallSelf),0);
end;
procedure Save;
begin Move(A,ASaved,SizeOf(A));Move(B,BSaved,SizeOf(B));Move(W,WSaved,SizeOf(W));Move(H,HSaved,SizeOf(H));end;
procedure ModelControl(var State:SmallInt;Who:Pointer);
var Notify:Boolean;
begin
 if Edited then Notify:=NewValue>=State else Notify:=NewValue<>State;
 if Notify then begin State:=NewValue;ExpectedSelf[ExpectedCalls]:=Who;Inc(ExpectedCalls);end;
end;
procedure Verify;
begin
 Check(C1.Cursor=Expected1);Check(C2.Cursor=Expected2);Check(Window.Cursor=ExpectedWindow);
 Check(Calls=ExpectedCalls);
 for K:=0 to Calls-1 do begin Check(CallSelf[K]=ExpectedSelf[K]);Check(Messages[K]=$B00F);Check(WParams[K]=0);Check(LParams[K]=0);end;
 for K:=0 to High(A)do if(K<16+$78)or(K>=16+$7A)then begin Check(A[K]=ASaved[K]);Check(B[K]=BSaved[K]);end;
 for K:=0 to High(W)do if(K<16+$E8)or(K>=16+$EA)then Check(W[K]=WSaved[K]);
 Check(CompareMem(@H,@HSaved,SizeOf(H)));
end;
begin
 Edited:=ParamStr(1)='1';C1:=TControlCursorView(@A[16]);C2:=TControlCursorView(@B[16]);
 Window:=TWindowCursorView(@W[16]);Host:=TCursorHostView(@H[16]);
 Check(SizeOf(SmallInt)=2);Check(SizeOf(Pointer)=4);
 Check(TControlCursorView.InstanceSize=$7C);Check(TWindowCursorView.InstanceSize=$EC);Check(TCursorHostView.InstanceSize=$38);
 Check(Cardinal(@C1.Cursor)-Cardinal(C1)=$78);Check(Cardinal(@Window.Cursor)-Cardinal(Window)=$E8);
 Check(Cardinal(@Window.Control)-Cardinal(Window)=$5C);
 Check(Cardinal(@Host.Window)-Cardinal(Host)=$30);Check(Cardinal(@Host.Control)-Cardinal(Host)=$34);
 for I:=0 to 4 do for J:=0 to 4 do begin
  OldValue:=Values[I];NewValue:=Values[J];Start;C1.Cursor:=OldValue;Expected1:=OldValue;Save;
  ModelControl(Expected1,C1);C1.SetCursor(NewValue);Inc(Invocations);Verify;
  for Connected:=0 to 1 do begin
   Start;if Connected=0 then Window.Control:=nil;Save;
   if NewValue<>OldValue then begin ExpectedWindow:=NewValue;if Connected<>0 then ModelControl(Expected1,C1);end;
   Window.SetCursor(NewValue);Inc(Invocations);Verify;
   for Alias:=0 to 1 do begin
    Start;if Connected=0 then Window.Control:=nil;if Alias<>0 then Host.Control:=C1;Save;
    if NewValue<>OldValue then begin ExpectedWindow:=NewValue;if Connected<>0 then ModelControl(Expected1,C1);end;
    if Alias<>0 then ModelControl(Expected1,C1)else ModelControl(Expected2,C2);
    Host.SetIcon(NewValue);Inc(Invocations);Verify;
   end;
  end;
 end;
 Check(Invocations=175);
 WriteLn('{"checks":',N,',"invocations":',Invocations,',"control_pairs":25,"window_cases":50,"host_cases":100}');
end.
'''

def run(project,cfg,edited=False):
    directory=project/build.UNIT;source=directory/'CursorServices.pas';original=source.read_bytes()
    try:
        source.write_bytes(b'{$DEFINE CURSOR_SERVICES_FIXTURE}\n'+original)
        (directory/'CursorServiceChecks.dpr').write_bytes(PROGRAM.encode())
        settings=copy.deepcopy(cfg);settings.update(entry_point='CursorServiceChecks.dpr',output_image='CursorServiceChecks.exe')
        build.base.carrier_compile.compile_carrier(project,settings)
        result=subprocess.run([str(directory/'build/CursorServiceChecks.exe'),'1'if edited else'0'],capture_output=True,text=True,timeout=30)
        assert result.returncode==0,(result.stdout,result.stderr)
        return dict(results=json.loads(result.stdout),game_executed=False,
                    scope='Actual recovered control/window/host source on owned raw buffers. Signed SmallInt extrema, unchanged/changed state, nil child control, alias/distinct host controls, exact message arguments/order and unrelated-byte preservation. Native message dispatch modeled; no native lifetime or rendered game execution.')
    finally:source.write_bytes(original)
