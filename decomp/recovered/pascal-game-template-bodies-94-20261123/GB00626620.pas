unit GB00626620;
interface
type
TVec3 = record X, Y, Z: Single; end;
TR = class(TObject)
  function dep_00896BAC(const N: AnsiString; const D: AnsiString): AnsiString;
  function dep_00896B1C(const N: AnsiString; D: Single): Single;
  function dep_008967B4(const N: AnsiString; D: Boolean): Boolean;
  function dep_008974F4(const N: AnsiString; const D: TVec3; C: Integer): TVec3;
end;
TX = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: AnsiString;
  FC: Single;
  F10: TVec3;
  F1C: TVec3;
  Pad1: array[0..$34-$28-1] of Byte;
  F34: Boolean;
  Pad2: array[0..2] of Byte;
  F38: Single;
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual;
  procedure V3(const S: AnsiString); virtual;
  function sub_00626620(R: TR): Boolean;
end;
implementation
function TR.dep_00896BAC(const N: AnsiString; const D: AnsiString): AnsiString; begin end;
function TR.dep_00896B1C(const N: AnsiString; D: Single): Single; begin Result := 0; end;
function TR.dep_008967B4(const N: AnsiString; D: Boolean): Boolean; begin Result := False; end;
function TR.dep_008974F4(const N: AnsiString; const D: TVec3; C: Integer): TVec3; begin end;
procedure TX.V0; begin end; procedure TX.V1; begin end; procedure TX.V2; begin end;
procedure TX.V3(const S: AnsiString); begin end;
function TX.sub_00626620(R: TR): Boolean;
var RA: Boolean absolute Result;
begin
  Result := False;
  if R <> nil then begin
    V3(R.dep_00896BAC('Name', F8));
    FC := R.dep_00896B1C('Radius', FC);
    F10 := R.dep_008974F4('MoveDir', F10, 3);
    F1C := R.dep_008974F4('RollDir', F1C, 3);
    F34 := R.dep_008967B4('OverrideTLFAnimation', F34);
    F38 := R.dep_00896B1C('angle', F38);
    Result := True;
  end;
end;
end.
