unit GroupGeometry91;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils,ScriptNative80;
type TGroupGeometry91=class(TGroupView)
 function NativeMove(const Position,Direction:TVector3;Distance,Step:Single):TVector3;
 function ComeToNoTest(Other:TGroupView;Distance:Single):TVector3;
 function ComeTo(Other:TGroupView;Distance:Single):TVector3;
 function Evade(Other:TGroupView;Distance:Single):TVector3;
 function FastDistance(Other:TGroupView):Single;
 end;
function Normalized91(const Value:TVector3):TVector3;
function Negated91(const Value:TVector3):TVector3;
function Scaled91(const Value:TVector3;Scale:Single):TVector3;
function Added91(const A,B:TVector3):TVector3;
function Subtracted91(const A,B:TVector3):TVector3;
function Direction91(const A,B:TVector3):TVector3;
function PlanarDistance91(const A,B:TVector3):Single;
implementation
function TGroupGeometry91.NativeMove(const Position,Direction:TVector3;Distance,Step:Single):TVector3;begin raise Exception.Create('Retained native group movement boundary');end;
function Normalized91(const Value:TVector3):TVector3;begin raise Exception.Create('Retained vector boundary');end;
function Negated91(const Value:TVector3):TVector3;begin raise Exception.Create('Retained vector boundary');end;
function Scaled91(const Value:TVector3;Scale:Single):TVector3;begin raise Exception.Create('Retained vector boundary');end;
function Added91(const A,B:TVector3):TVector3;begin raise Exception.Create('Retained vector boundary');end;
function Subtracted91(const A,B:TVector3):TVector3;begin raise Exception.Create('Retained vector boundary');end;
function Direction91(const A,B:TVector3):TVector3;begin raise Exception.Create('Retained group direction boundary');end;
function PlanarDistance91(const A,B:TVector3):Single;begin raise Exception.Create('Retained group distance boundary');end;


function TGroupGeometry91.ComeToNoTest(Other:TGroupView;Distance:Single):TVector3;
var Direction:TVector3;
begin
 RecalculateCenter;Other.RecalculateCenter;
 Direction:=Direction91(CenterPosition,Other.CenterPosition);
 Direction:=Scaled91(Direction,Distance);
 Result:=Added91(Other.CenterPosition,Direction);
end;
function TGroupGeometry91.ComeTo(Other:TGroupView;Distance:Single):TVector3;
var Direction,Position:TVector3;
begin
 RecalculateCenter;Other.RecalculateCenter;
 Direction:=Direction91(CenterPosition,Other.CenterPosition);
 Position:=Other.CenterPosition;
 Result:=NativeMove(Position,Direction,Distance,1);
end;
function TGroupGeometry91.Evade(Other:TGroupView;Distance:Single):TVector3;
var Direction,Position:TVector3;
begin
 RecalculateCenter;Other.RecalculateCenter;
 Direction:=Subtracted91(Other.CenterPosition,CenterPosition);
 Direction:=Negated91(Normalized91(Direction));
 Position:=CenterPosition;
 Result:=NativeMove(Position,Direction,Distance,1);
end;
function TGroupGeometry91.FastDistance(Other:TGroupView):Single;
begin RecalculateCenter;Other.RecalculateCenter;Result:=PlanarDistance91(CenterPosition,Other.CenterPosition);end;
end.
