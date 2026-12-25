library Carrier;

uses
  frmParticleCubeManager;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TParticleCubeManagerForm;
    1: Result := @frmParticleCubeManager.ParticleCubeManagerForm;
    2: Result := @ReleaseParticleCubeManagerForm;
    3: Result := @TParticleCubeManagerForm.SetParticleCubeManager;
    4: Result := @TParticleCubeManagerForm.UpdateData;
  end;
end;

exports
  Keep;

begin
end.
