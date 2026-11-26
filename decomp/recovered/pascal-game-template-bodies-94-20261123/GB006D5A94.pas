unit GB006D5A94;
interface
type
TR = class(TObject)
  function dep_00896BAC(const N: AnsiString; const D: AnsiString): AnsiString;
  function dep_008967B4(const N: AnsiString; D: Boolean): Boolean;
end;
TX = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: AnsiString;
  Pad1: array[0..3] of Byte;
  F10: Boolean;
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual;
  procedure V3(const S: AnsiString); virtual;
  function sub_006D5A94(R: TR): Boolean;
end;
implementation
function TR.dep_00896BAC(const N: AnsiString; const D: AnsiString): AnsiString; begin end;
function TR.dep_008967B4(const N: AnsiString; D: Boolean): Boolean; begin Result := False; end;
procedure TX.V0; begin end; procedure TX.V1; begin end; procedure TX.V2; begin end;
procedure TX.V3(const S: AnsiString); begin end;
function TX.sub_006D5A94(R: TR): Boolean;
begin
  if R <> nil then begin
    V3(R.dep_00896BAC('Name', F8));
    F10 := R.dep_008967B4('FullHierarchy', F10);
    Result := True;
  end else Result := False;
end;
end.
