unit GB00705C50;
interface
type
TB = class(TObject)
  F4: Integer;
  F8: AnsiString;
  Pad0: array[0..$18-$C-1] of Byte;
  F18: Boolean;
end;
TD00862740 = class(TObject)
  constructor dep_00862740;
  function dep_00863B8C: TB;
end;
TD00862740C = class of TD00862740;
TX = class(TObject)
  Pad0: array[0..$A8-5] of Byte;
  FA8: TD00862740;
  FAC: TB;
  function sub_00705C50: TD00862740;
end;
var
  dep_0086245C: TD00862740C;
implementation
constructor TD00862740.dep_00862740; begin end;
function TD00862740.dep_00863B8C: TB; begin Result := nil; end;
function TX.sub_00705C50: TD00862740;
begin
  if FA8 = nil then begin
    FA8 := dep_0086245C.dep_00862740;
    FAC := FA8.dep_00863B8C;
    FAC.F8 := '';
    FAC.F18 := False;
  end;
  Result := FA8;
end;
end.
