library Carrier;

uses
  frmParticleCube;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TParticleCubeForm;
    1: Result := @frmParticleCube.ParticleCubeForm;
    2: Result := @ReleaseParticleCubeForm;
    3: Result := @TParticleCubeForm.SetParticleCube;
    4: Result := @TParticleCubeForm.UpdateData;
  end;
end;

exports
  Keep;

begin
end.
