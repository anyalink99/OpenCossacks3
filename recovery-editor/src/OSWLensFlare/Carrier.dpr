library Carrier;

uses
  OSWLensFlare;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TOSWFlareGradient;
    1: Result := @TOSWFlareGradient.SaveToStruct;
  end;
end;

exports
  Keep;

begin
end.
