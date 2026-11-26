unit GB005DE18C;
interface
type
TE = class(TObject)
  function dep_005DDBE8(X: Pointer): AnsiString;
end;
T4 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): TE;
end;
TX = class(TObject)
  F4: T4;
  procedure dep_005DE2D8(const S: AnsiString; var R: AnsiString);
  function sub_005DE18C(I: Integer; X: Pointer; B: Boolean): AnsiString;
end;
implementation
function TE.dep_005DDBE8(X: Pointer): AnsiString; begin end;
function T4.dep_0089DF30(I: Integer): TE; begin end;
procedure TX.dep_005DE2D8(const S: AnsiString; var R: AnsiString); begin end;
function TX.sub_005DE18C(I: Integer; X: Pointer; B: Boolean): AnsiString;
begin
  if (I >= 0) and (I < F4.FC) then
  begin
    if B then
      dep_005DE2D8(F4.dep_0089DF30(I).dep_005DDBE8(X), Result)
    else
      Result := F4.dep_0089DF30(I).dep_005DDBE8(X);
  end
  else
    Result := '';
end;
end.
