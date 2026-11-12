"""Real Delphi source on owned buffers; RefreshNative is an explicit callback model."""
import copy,json,subprocess
import build

PROGRAM=r'''program CursorChecks;
{$APPTYPE CONSOLE}{$R-}{$Q-}
uses SysUtils,CursorScalars;
var Buffer,Saved:array[0..435]of Byte;Position,PositionSaved:array[0..67]of Byte;
 View:TCursorView;Point:TCursorPositionView;I,J,K,Checks,Calls:Integer;
 OldValue,NewValue,Expected,ExpectedCalls:Integer;Edited:Boolean;Want:Single;
const Values:array[0..6]of Integer=(-2147483647,-16777217,-1,0,1,16777217,2147483647);
procedure Check(B:Boolean);begin Inc(Checks);if not B then begin WriteLn('assertion ',Checks);Halt(1);end;end;
begin
 Set8087CW($133F);Edited:=ParamStr(1)='1';
 Check(SizeOf(Pointer)=4);Check(SizeOf(Integer)=4);Check(SizeOf(Single)=4);Check(SizeOf(Boolean)=1);
 Check(TCursorView.InstanceSize=$194);Check(TCursorPositionView.InstanceSize=$24);
 Check(Cardinal(@TCursorView(Pointer($10000)).Position)-$10000=$44);
 Check(Cardinal(@TCursorView(Pointer($10000)).CursorIndex)-$10000=$188);
 Check(Cardinal(@TCursorView(Pointer($10000)).CursorFlag)-$10000=$190);
 Check(Cardinal(@TCursorPositionView(Pointer($10000)).X)-$10000=$1C);
 Check(Cardinal(@TCursorPositionView(Pointer($10000)).Y)-$10000=$20);
 View:=TCursorView(@Buffer[16]);Point:=TCursorPositionView(@Position[16]);
 for I:=0 to High(Values)do for J:=0 to High(Values)do begin
  FillChar(Buffer,SizeOf(Buffer),$A5);FillChar(Position,SizeOf(Position),$5A);
  View.Position:=Point;Move(Buffer,Saved,SizeOf(Buffer));Move(Position,PositionSaved,SizeOf(Position));
  RefreshCount:=0;View.SetCoordinates(Values[I],Values[J]);Inc(Calls);
  Want:=Values[I];Check(Point.X=Want);Want:=Values[J];Check(Point.Y=Want);
  Check(RefreshCount=0);Check(CompareMem(@Buffer,@Saved,SizeOf(Buffer)));
  for K:=0 to High(Position)do if(K<16+$1C)or(K>=16+$24)then Check(Position[K]=PositionSaved[K]);
  OldValue:=Values[I];NewValue:=Values[J];View.CursorIndex:=OldValue;
  Move(Buffer,Saved,SizeOf(Buffer));RefreshCount:=0;RefreshSelf:=nil;
  if Edited then ExpectedCalls:=Ord(NewValue>=OldValue)else ExpectedCalls:=Ord(NewValue<>OldValue);
  if ExpectedCalls<>0 then Expected:=NewValue else Expected:=OldValue;
  View.SetCursorIndex(NewValue);Inc(Calls);Check(View.CursorIndex=Expected);Check(RefreshCount=ExpectedCalls);
  if ExpectedCalls<>0 then Check(RefreshSelf=View)else Check(RefreshSelf=nil);
  for K:=0 to High(Buffer)do if(K<16+$188)or(K>=16+$18C)then Check(Buffer[K]=Saved[K]);
 end;
 for I:=0 to 1 do for J:=0 to 1 do begin
  FillChar(Buffer,SizeOf(Buffer),$A5);View.CursorFlag:=I<>0;Move(Buffer,Saved,SizeOf(Buffer));
  RefreshCount:=0;RefreshSelf:=nil;View.SetCursorFlag(J<>0);Inc(Calls);
  Check(View.CursorFlag=(J<>0));Check(RefreshCount=Ord(I<>J));
  if I<>J then Check(RefreshSelf=View)else Check(RefreshSelf=nil);
  for K:=0 to High(Buffer)do if K<>16+$190 then Check(Buffer[K]=Saved[K]);
 end;
 Check(Calls=102);
 WriteLn('{"checks":',Checks,',"invocations":',Calls,',"coordinate_pairs":49,"index_pairs":49,"flag_pairs":4}');
end.
'''

def run(project,cfg,edited=False):
    directory=project/build.UNIT;source=directory/'CursorScalars.pas';original=source.read_bytes()
    try:
        source.write_bytes(b'{$DEFINE CURSOR_FIXTURE}\n'+original)
        (directory/'CursorChecks.dpr').write_bytes(PROGRAM.encode())
        settings=copy.deepcopy(cfg);settings.update(entry_point='CursorChecks.dpr',output_image='CursorChecks.exe')
        build.base.carrier_compile.compile_carrier(project,settings)
        result=subprocess.run([str(directory/'build/CursorChecks.exe'),'1'if edited else'0'],capture_output=True,text=True,timeout=30)
        assert result.returncode==0,(result.stdout,result.stderr)
        return dict(results=json.loads(result.stdout),native_refresh_modeled=True,game_executed=False,
                    scope='Actual Pascal on owned borrowed-layout buffers; real D7 integer-to-Single conversion; index and Boolean state transitions; modeled native Refresh callback; layout and unrelated-byte preservation. No native GUI allocation, input or rendering.')
    finally:source.write_bytes(original)
