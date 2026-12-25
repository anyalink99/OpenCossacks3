library Carrier;

uses
  frmPFXSprite;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormPFXSprite;
    1: Result := @FormPFXSprite;
    2: Result := @ReleaseFormPFXSprite;
  end;
end;

exports
  Keep;

begin
end.
