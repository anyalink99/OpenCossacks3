library ScrollPositionProbe;
uses ScrollPosition;
var View:TScrollBarView;Value:Single;
procedure Keep;
begin View.SetPosition(Value);Value:=View.GetPosition;end;
exports Keep;
begin end.
