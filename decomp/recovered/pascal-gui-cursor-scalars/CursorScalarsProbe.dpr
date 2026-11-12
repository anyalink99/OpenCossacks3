library CursorScalarsProbe;
uses CursorScalars;
var View:TCursorView;X,Y:Integer;Flag:Boolean;
procedure Keep;
begin View.SetCoordinates(X,Y);View.SetCursorIndex(X);View.SetCursorFlag(Flag);end;
exports Keep;
begin end.
