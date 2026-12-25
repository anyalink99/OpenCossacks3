library Carrier;

uses
  XMath;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := @QuadrangleRectangleIntersect;
    1: Result := @BinToSign;
    2: Result := @BinToBool;
  end;
end;

exports
  Keep;

begin
end.
