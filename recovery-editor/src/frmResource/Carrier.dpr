library Carrier;

uses
  frmResource;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormResource;
    1: Result := @FormResource;
  end;
end;

exports
  Keep;

begin
end.
