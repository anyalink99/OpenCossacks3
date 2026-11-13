unit CursorScalars;
interface
type
 { Borrowed native prefixes. Never allocate, copy or free these views. }
 TCursorPositionView=class
 private Pad004:array[0..$17]of Byte;
 public X,Y:Single;
 end;
 TCursorView=class
 private Pad004:array[0..$3F]of Byte;
 public Position:TCursorPositionView;          { +$44 }
 private Pad048:array[0..$13F]of Byte;
 public CursorIndex:Integer;                 { +$188 }
 private Pad18C:array[0..3]of Byte;
 public CursorFlag:Boolean;                  { +$190 }
  procedure SetCoordinates(X,Y:Integer);
  procedure SetCursorIndex(Value:Integer);
  procedure SetCursorFlag(Value:Boolean);
  procedure RefreshNative;
 end;
{$IFDEF CURSOR_FIXTURE}
var RefreshCount:Integer;RefreshSelf:TCursorView;
{$ENDIF}
implementation
uses CursorRuntime;
procedure TCursorView.SetCoordinates(X,Y:Integer);
begin
 Position.X:=X;
 Position.Y:=Y;
end;
procedure TCursorView.SetCursorIndex(Value:Integer);
begin
 if Value<>CursorIndex then begin CursorIndex:=Value;RefreshNative;end;
end;
procedure TCursorView.SetCursorFlag(Value:Boolean);
begin
 if Value<>CursorFlag then begin CursorFlag:=Value;RefreshNative;end;
end;
procedure TCursorView.RefreshNative;
begin
 { Uninstalled typed forwarding anchor. Native binding names the recovered Refresh. }
 {$IFDEF CURSOR_FIXTURE}Inc(RefreshCount);RefreshSelf:=Self;
 {$ELSE}TCursorRuntimeView(Self).Refresh;{$ENDIF}
end;
end.
