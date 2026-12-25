library Carrier;

uses
  FRTextureEdit;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := TRTextureEdit;
end;

exports
  Keep;

begin
end.
