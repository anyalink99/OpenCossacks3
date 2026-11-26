unit GB006CC32C;
interface
type
TR = class(TObject)
  function dep_00896BAC(const N: AnsiString; const D: AnsiString): AnsiString;
  function dep_008967B4(const N: AnsiString; D: Boolean): Boolean;
  function dep_0089847C(const N: AnsiString): Boolean;
end;
TX = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: AnsiString;
  FC: Boolean;
  Pad1: array[0..2] of Byte;
  F10: Boolean;
  F11: Byte;
  F12: Boolean;
  F13: Byte;
  F14, F15: Boolean;
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual;
  procedure V3(const S: AnsiString); virtual;
  procedure dep_004CC92C(V: Boolean);
  function sub_006CC32C(R: TR): Boolean;
end;
implementation
function TR.dep_00896BAC(const N: AnsiString; const D: AnsiString): AnsiString; begin end;
function TR.dep_008967B4(const N: AnsiString; D: Boolean): Boolean; begin Result := False; end;
function TR.dep_0089847C(const N: AnsiString): Boolean; begin Result := False; end;
procedure TX.V0; begin end; procedure TX.V1; begin end; procedure TX.V2; begin end;
procedure TX.V3(const S: AnsiString); begin end;
procedure TX.dep_004CC92C(V: Boolean); begin end;
function TX.sub_006CC32C(R: TR): Boolean;
begin
  if R <> nil then begin
    V3(R.dep_00896BAC('Name', F8));
    F10 := R.dep_008967B4('ZWrite', F10);
    F12 := R.dep_008967B4('ZTest', F12);
    F14 := R.dep_008967B4('ColorBuffer', F14);
    F15 := R.dep_008967B4('NoColorBuffer', F15);
    if R.dep_0089847C('RenderDeferred') then
      dep_004CC92C(R.dep_008967B4('RenderDeferred', FC))
    else
      dep_004CC92C(R.dep_008967B4('Deferred', FC));
    Result := True;
  end else Result := False;
end;
end.
