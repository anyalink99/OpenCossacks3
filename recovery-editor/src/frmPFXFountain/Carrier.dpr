library Carrier;

uses
  frmPFXFountain;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormPFXFountain;
    1: Result := @FormPFXFountain;
    2: Result := @ReleaseFormPFXFountain;
  end;
end;

exports
  Keep;

begin
end.
