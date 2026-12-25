library Carrier;

uses
  StdCtrls, framePFXTracePreset;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TFramePFXTraceParticlePreset;
    1: Result := @TFramePFXTraceParticlePreset.SetPreset;
    2: Result := @TFramePFXTraceParticlePreset.PresetApply;
  end;
end;

// A class that is reached only through class methods or "is" is linked as nil
function KeepClass(Index: Integer): TClass; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TComboBox;
  end;
end;

exports
  Keep, KeepClass;

begin
end.
