library Carrier;

uses
  OSWVectorLists;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TAffineVectorList;
    1: Result := TVectorList;
    2: Result := @TAffineVectorList.FindOrAdd;
    3: Result := @TVectorList.AddPoint;
    4: Result := Pointer(TVectorList(nil).AddPoint(0, 0, 0));
  end;
end;

exports
  Keep;

begin
end.
