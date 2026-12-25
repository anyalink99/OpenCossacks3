library Carrier;

uses
  frmParticleItem;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TParticleItemForm;
    1: Result := @frmParticleItem.ParticleItemForm;
    2: Result := @ReleaseParticleItemForm;
    3: Result := @TParticleItemForm.SetParticleItem;
    4: Result := @TParticleItemForm.SetMaterialLibraryInterface;
    5: Result := @TParticleItemForm.UpdateData;
  end;
end;

exports
  Keep;

begin
end.
