library Carrier;

uses
  frmPFXFire;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormPFXFire;
    1: Result := @FormPFXFire;
    2: Result := @ReleaseFormPFXFire;
  end;
end;

exports
  Keep;

begin
end.
