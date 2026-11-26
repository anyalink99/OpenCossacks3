unit GB00848410;
interface
type
TSL = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  function V1C: AnsiString; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V2C(const S: AnsiString); virtual;
end;
TD00404544 = class(TSL) constructor dep_00404544; end;
TD00404544C = class of TD00404544;
var dep_004229D8: TD00404544C;
procedure dep_00848270(L: TSL);
procedure sub_00848410(var S: AnsiString);
implementation
procedure TSL.V0; begin end;
procedure TSL.V1; begin end;
procedure TSL.V2; begin end;
procedure TSL.V3; begin end;
procedure TSL.V4; begin end;
procedure TSL.V5; begin end;
procedure TSL.V6; begin end;
procedure TSL.V8; begin end;
procedure TSL.V9; begin end;
procedure TSL.V10; begin end;
function TSL.V1C: AnsiString; begin Result := ''; end;
procedure TSL.V2C(const S: AnsiString); begin end;
constructor TD00404544.dep_00404544; begin end;
procedure dep_00848270(L: TSL); begin end;
procedure sub_00848410(var S: AnsiString);
var L: TSL;
begin
  L := dep_004229D8.dep_00404544;
  L.V2C(S);
  dep_00848270(L);
  S := L.V1C;
  L.Free;
end;
end.
