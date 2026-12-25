library Carrier;

uses
  OSWSilhouette;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TConnectivity;
    1: Result := @TConnectivity.AddQuad;
  end;
end;

exports
  Keep;

begin
end.
