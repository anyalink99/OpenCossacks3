library ClassesGeometryProbe;

uses
  Windows,
  Classes in '..\pascal-fast-classes-115\Classes.pas';

function InvalidLongPoint(const Value: TPoint): Boolean;
begin
  Result := Classes.InvalidPoint(Value);
end;

function InvalidSmallPoint(const Value: TSmallPoint): Boolean;
begin
  Result := Classes.InvalidPoint(Value);
end;

function RectangleFromEdges(Left, Top, Right, Bottom: Integer): TRect;
begin
  Result := Classes.Rect(Left, Top, Right, Bottom);
end;

exports SmallPoint, Bounds, InvalidLongPoint, InvalidSmallPoint, RectangleFromEdges;

begin
end.
