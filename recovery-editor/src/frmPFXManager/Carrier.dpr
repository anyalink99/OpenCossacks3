library Carrier;

uses
  frmPFXManager;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormPFXManager;
    1: Result := @FormPFXManager;
    2: Result := @ReleaseFormPFXManager;
  end;
end;

exports
  Keep;

begin
end.
