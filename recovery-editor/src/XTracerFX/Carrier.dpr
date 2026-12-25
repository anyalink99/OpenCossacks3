library Carrier;

uses
  XTracerFX;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXTracerFXManager;
    1: Result := @TXTracerFXManager.GetParticleByIndex;
    2: Result := @TXTracerFXManager.GetParticlesCount;
    3: Result := @TXTracerFXManager.DeletePreset;
  end;
end;

exports
  Keep;

begin
end.
