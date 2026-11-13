library CursorServicesProbe;
uses CursorServices;
var Control:TControlCursorView;Window:TWindowCursorView;Host:TCursorHostView;Value:SmallInt;
procedure Keep;
begin Control.SetCursor(Value);Window.SetCursor(Value);Host.SetIcon(Value);end;
exports Keep;
begin end.
