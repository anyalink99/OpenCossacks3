unit GB00737250;
interface
type
TD00862740 = class(TObject) constructor dep_00862740; end;
TD00862740C = class of TD00862740;
TD00404544 = class(TObject)
  constructor dep_00404544;
  procedure dep_00427C4C(A: Boolean);
end;
TD00404544C = class of TD00404544;
TD008958C4 = class(TObject) constructor dep_008958C4(A: TObject); end;
TD008958C4C = class of TD008958C4;
TV00737250 = class(TObject)
  F4: Integer;
  F8: TObject;
  FC: TD00404544;
  F10: TD00404544;
  F14: TD00404544;
  F18: TD00404544;
  F1C: TD00862740;
  F20: TD008958C4;
  procedure dep_00737548(const S: AnsiString);
  constructor Create(AOwner: TObject);
end;
var
  dep_0086245C: TD00862740C;
  dep_004229D8: TD00404544C;
  dep_00894DBC: TD008958C4C;
implementation
constructor TD00862740.dep_00862740; begin end;
constructor TD00404544.dep_00404544; begin end;
procedure TD00404544.dep_00427C4C(A: Boolean); begin end;
constructor TD008958C4.dep_008958C4(A: TObject); begin end;
procedure TV00737250.dep_00737548(const S: AnsiString); begin end;
constructor TV00737250.Create(AOwner: TObject);
begin
  F8 := AOwner;
  F1C := dep_0086245C.dep_00862740;
  FC := dep_004229D8.dep_00404544;
  FC.dep_00427C4C(False);
  F10 := dep_004229D8.dep_00404544;
  F10.dep_00427C4C(False);
  F14 := dep_004229D8.dep_00404544;
  F14.dep_00427C4C(False);
  F18 := dep_004229D8.dep_00404544;
  F18.dep_00427C4C(False);
  F20 := dep_00894DBC.dep_008958C4(nil);
  dep_00737548('player0');
end;
end.
