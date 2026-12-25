library Carrier;

uses
  frmPFXAtmosphere;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormPFXAtmosphere;
    1: Result := @FormPFXAtmosphere;
    2: Result := @ReleaseFormPFXAtmosphere;
  end;
end;

exports
  Keep;

begin
end.
