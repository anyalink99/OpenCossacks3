unit GB0074DD24;
interface
type
TE = class(TObject)
  procedure dep_005D6200(const S: AnsiString);
end;
TF = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TE;
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: AnsiString;
  Pad10: array[0..$40-$10-1] of Byte;
  F40: AnsiString;
  function dep_0075380C: TF;
  procedure sub_0074DD24(const Value: AnsiString);
end;
implementation
function dep_004C3618(const S: AnsiString): Boolean; begin Result := False; end;
procedure TE.dep_005D6200(const S: AnsiString); begin end;
function TX.dep_0075380C: TF; begin Result := nil; end;
procedure TX.sub_0074DD24(const Value: AnsiString);
begin
  if dep_004C3618(FC + Value) then begin
    if dep_0075380C <> nil then
      dep_0075380C.F30.dep_005D6200(FC + Value);
    F40 := Value;
  end;
end;
end.