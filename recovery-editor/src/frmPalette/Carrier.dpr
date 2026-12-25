library Carrier;

uses
  XGameObject, XDecal, frmPalette;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TPaletteForm;
    1: Result := @FormPaletteForm;
    2: Result := @TPaletteForm.GetGameObjectItem;
    3: Result := @TPaletteForm.PanelsCheck;
    100: Result := TXGameObject;
    101: Result := TXDecal;
  end;
end;

exports
  Keep;

begin
end.
