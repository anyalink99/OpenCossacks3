unit GB0074D98C;
interface
type
TE = class(TObject)
  procedure dep_0059E068(const S: AnsiString);
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: AnsiString;
  Pad10: array[0..$58-$10-1] of Byte;
  F58: AnsiString;
  function dep_0075386C: TE;
  procedure sub_0074D98C(const Value: AnsiString);
end;
implementation
function dep_004C3618(const S: AnsiString): Boolean; begin Result := False; end;
procedure TE.dep_0059E068(const S: AnsiString); begin end;
function TX.dep_0075386C: TE; begin Result := nil; end;
procedure TX.sub_0074D98C(const Value: AnsiString);
begin
  if dep_0075386C <> nil then
    if dep_004C3618(FC + Value) then begin
      dep_0075386C.dep_0059E068(FC + Value);
      F58 := Value;
    end;
end;
end.