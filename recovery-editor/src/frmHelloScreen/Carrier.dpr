library Carrier;

uses
  frmHelloScreen;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormHelloScreen;
    1: Result := @FormHelloScreen;
    2: Result := @ReleaseFormHelloScreen;
  end;
end;

exports
  Keep;

begin
end.
