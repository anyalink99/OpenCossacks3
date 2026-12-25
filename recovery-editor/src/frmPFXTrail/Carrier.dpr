library Carrier;

uses
  frmPFXTrail;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormPFXTrail;
    1: Result := @FormPFXTrail;
    2: Result := @ReleaseFormPFXTrail;
  end;
end;

exports
  Keep;

begin
end.
