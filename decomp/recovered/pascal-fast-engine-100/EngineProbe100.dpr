library EngineProbe100;
uses SpatialPairs100;
var A,B:TChild;Margin:Single;Hit:Boolean;Box:TBox;
procedure Keep;
begin
 Hit:=SphereBoxOverlap(A,B);Hit:=RectanglesOverlap(A,B,Margin);
 Hit:=CirclesOverlap(A,B,Margin);Hit:=CircleRectangleOverlap(A,B,Margin);Hit:=BoxesOverlap(A,B,Margin);
 Margin:=A.AxisPositionX;Margin:=A.AxisPositionY;A.SetBox(Box);
end;
exports Keep;
begin end.
