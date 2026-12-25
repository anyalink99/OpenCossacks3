library Carrier;

uses
  frmLightPattern;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TLightPatternForm;
    1: Result := @LightPatternForm;
  end;
end;

exports
  Keep;

begin
end.
