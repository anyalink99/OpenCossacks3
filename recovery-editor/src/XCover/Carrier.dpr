library Carrier;

uses
  XCover;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXCoverMeshLibrary;
    1: Result := @TXCoverMeshLibrary.Count;
  end;
end;

exports
  Keep;

begin
end.
