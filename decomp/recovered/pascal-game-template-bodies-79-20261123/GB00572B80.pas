unit GB00572B80;
interface
type
TD00862740 = class(TObject) constructor dep_00862740; end;
TD00862740C = class of TD00862740;
TD00573E0C = class(TObject)
  constructor dep_00573E0C(A: Pointer);
  procedure dep_00573D38(A: TObject);
end;
TD00573E0CC = class of TD00573E0C;
TP00572B80 = class(TObject)
  constructor Create(AOwner: TObject);
end;
TV00572B80 = class(TP00572B80)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: AnsiString;
  F14: AnsiString;
  F18: Integer;
  F1C: Boolean;
  F20: TD00862740;
  F24: TD00862740;
  F28: Boolean;
  F29: Boolean;
  F2C: Integer;
  F30: Integer;
  F34: TD00573E0C;
  function dep_00572B6C: Pointer;
  constructor Create(AOwner: TObject);
end;
var
  dep_0086245C: TD00862740C;
  dep_00573764: TD00573E0CC;
implementation
constructor TD00862740.dep_00862740; begin end;
constructor TD00573E0C.dep_00573E0C(A: Pointer); begin end;
procedure TD00573E0C.dep_00573D38(A: TObject); begin end;
constructor TP00572B80.Create(AOwner: TObject); begin end;
function TV00572B80.dep_00572B6C: Pointer; begin Result := nil; end;
constructor TV00572B80.Create(AOwner: TObject);
begin
  inherited Create(AOwner);
  F10 := '';
  F14 := '';
  F18 := 100;
  F1C := False;
  F20 := dep_0086245C.dep_00862740;
  F24 := dep_0086245C.dep_00862740;
  F28 := False;
  F29 := False;
  F2C := 500;
  F30 := 500;
  F34 := dep_00573764.dep_00573E0C(dep_00572B6C);
  F34.dep_00573D38(Self);
  FC := 0;
end;
end.
