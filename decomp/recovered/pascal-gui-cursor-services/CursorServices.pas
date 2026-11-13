unit CursorServices;
interface
type
 { Borrowed native prefixes; never allocate, copy, finalize or free these views. }
 TControlCursorView=class
 private Pad004:array[0..$73]of Byte;
 public Cursor:SmallInt;                           { +$78 }
  procedure SetCursor(Value:SmallInt);
  function PerformNative(Msg,WParam:Cardinal;LParam:Integer):Integer;
 end;
 TWindowCursorView=class
 private Pad004:array[0..$57]of Byte;
 public Control:TControlCursorView;               { +$5C }
 private Pad060:array[0..$87]of Byte;
 public Cursor:SmallInt;                           { +$E8 }
  procedure SetCursor(Value:SmallInt);
 end;
 TCursorHostView=class
 private Pad004:array[0..$2B]of Byte;
 public Window:TWindowCursorView;Control:TControlCursorView; { +$30,+$34 }
  procedure SetIcon(Value:SmallInt);
 end;
{$IFDEF CURSOR_SERVICES_FIXTURE}
var Calls:Integer;CallSelf:array[0..3]of Pointer;
 Messages,WParams:array[0..3]of Cardinal;LParams:array[0..3]of Integer;
{$ENDIF}
implementation
procedure TControlCursorView.SetCursor(Value:SmallInt);
begin
 if Value<>Cursor then begin Cursor:=Value;PerformNative($B00F,0,0);end;
end;
procedure TWindowCursorView.SetCursor(Value:SmallInt);
begin
 if Value<>Cursor then begin Cursor:=Value;if Control<>nil then Control.SetCursor(Value);end;
end;
procedure TCursorHostView.SetIcon(Value:SmallInt);
begin Window.SetCursor(Value);Control.SetCursor(Value);end;
function TControlCursorView.PerformNative(Msg,WParam:Cardinal;LParam:Integer):Integer;
begin
 { Uninstalled native message dispatch anchor, result ignored by SetCursor. }
 {$IFDEF CURSOR_SERVICES_FIXTURE}
 if Calls>High(CallSelf)then Halt(2);
 CallSelf[Calls]:=Self;Messages[Calls]:=Msg;WParams[Calls]:=WParam;LParams[Calls]:=LParam;
 Inc(Calls);
 {$ENDIF}
 Result:=0;
end;
end.
