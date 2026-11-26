unit GB00621AA0;
interface
type
TR = class(TObject)
  function dep_00896BAC(const N: AnsiString; const D: AnsiString): AnsiString;
  function dep_00896B1C(const N: AnsiString; D: Single): Single;
  function dep_008967B4(const N: AnsiString; D: Boolean): Boolean;
end;
TX = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: AnsiString;
  FC, F10, F14: Single;
  F18: Boolean;
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual;
  procedure V3(const S: AnsiString); virtual;
  function sub_00621AA0(R: TR): Boolean;
end;
implementation
function TR.dep_00896BAC(const N: AnsiString; const D: AnsiString): AnsiString; begin end;
function TR.dep_00896B1C(const N: AnsiString; D: Single): Single; begin Result := 0; end;
function TR.dep_008967B4(const N: AnsiString; D: Boolean): Boolean; begin Result := False; end;
procedure TX.V0; begin end; procedure TX.V1; begin end; procedure TX.V2; begin end;
procedure TX.V3(const S: AnsiString); begin end;
function TX.sub_00621AA0(R: TR): Boolean;
var RA: Boolean absolute Result;
begin
  Result := False;
  if R <> nil then begin
    V3(R.dep_00896BAC('Name', F8));
    FC := R.dep_00896B1C('TurnAngle', FC);
    F10 := R.dep_00896B1C('CurrentAngle', F10);
    F14 := R.dep_00896B1C('TimeInterval', F14);
    F18 := R.dep_008967B4('Enabled', F18);
    Result := True;
  end;
end;
end.
