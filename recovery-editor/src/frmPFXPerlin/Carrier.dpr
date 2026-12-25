library Carrier;

uses
  frmPFXPerlin;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormPFXPerlin;
    1: Result := @FormPFXPerlin;
    2: Result := @ReleaseFormPFXPerlin;
  end;
end;

exports
  Keep;

begin
end.
