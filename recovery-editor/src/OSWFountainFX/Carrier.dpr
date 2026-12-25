library Carrier;

uses
  OSWFountainFX;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TOSWBFountainFX;
    1: Result := @TOSWBFountainFX.SetAngleStartMax;
    2: Result := @TOSWBFountainFX.SetAngleStartMin;
  end;
end;

exports
  Keep;

begin
end.
