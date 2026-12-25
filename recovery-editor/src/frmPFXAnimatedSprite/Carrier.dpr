library Carrier;

uses
  frmPFXAnimatedSprite;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFormPFXAnimatedSprite;
    1: Result := @FormPFXAnimatedSprite;
    2: Result := @ReleaseFormPFXAnimatedSprite;
  end;
end;

exports
  Keep;

begin
end.
