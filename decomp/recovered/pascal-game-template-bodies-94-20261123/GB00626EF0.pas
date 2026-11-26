unit GB00626EF0;
interface
type
TVec3 = record X, Y, Z: Single; end;
TR = class(TObject)
  function dep_00896BAC(const N: AnsiString; const D: AnsiString): AnsiString;
  function dep_00896B1C(const N: AnsiString; D: Single): Single;
  function dep_008974F4(const N: AnsiString; const D: TVec3; C: Integer): TVec3;
end;
TX = class(TObject)
  F4: Integer;
  F8: AnsiString;
  FC: TVec3;
  F18: TVec3;
  F24: Single;
  F28: Single;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3(const S: AnsiString); virtual;
  function sub_00626EF0(P: TR): Boolean;
end;
implementation
function TR.dep_00896BAC(const N: AnsiString; const D: AnsiString): AnsiString; begin end;
function TR.dep_00896B1C(const N: AnsiString; D: Single): Single; begin Result := 0; end;
function TR.dep_008974F4(const N: AnsiString; const D: TVec3; C: Integer): TVec3; begin end;
procedure TX.V0; begin end;
procedure TX.V1; begin end;
procedure TX.V2; begin end;
procedure TX.V3(const S: AnsiString); begin end;
function TX.sub_00626EF0(P: TR): Boolean;
var RA: Boolean absolute Result;
begin
  Result := False;
  if P <> nil then begin
    V3(P.dep_00896BAC('Name', F8));
    FC := P.dep_008974F4('Velocity', FC, 3);
    F18 := P.dep_008974F4('Gravity', F18, 3);
    F24 := P.dep_00896B1C('Time', F24);
    F28 := P.dep_00896B1C('SpeedFactor', F28);
    Result := True;
  end;
end;
end.
