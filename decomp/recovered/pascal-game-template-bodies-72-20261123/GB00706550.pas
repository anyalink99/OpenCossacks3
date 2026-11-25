//binds {"GB00706550.TP00706550.Create": 5459412}
unit GB00706550;
interface
type
TP00706550 = class(TObject)
  constructor Create(A: TObject; B, C: Integer);
end;
TD008958C4 = class(TObject) constructor dep_008958C4(A: TObject); end; TD008958C4C = class of TD008958C4;
TD0089DD0C = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Boolean;
  constructor dep_0089DD0C;
end; TD0089DD0CC = class of TD0089DD0C;
TD004A9B84 = class(TObject)
  Pad0: array[0..$19-5] of Byte;
  F19: Boolean;
  constructor dep_004A9B84;
end; TD004A9B84C = class of TD004A9B84;
TD00404544 = class(TObject) constructor dep_00404544; end; TD00404544C = class of TD00404544;
TD00862740 = class(TObject) constructor dep_00862740; end; TD00862740C = class of TD00862740;
TV00706550 = class(TP00706550)
  Pad0: array[0..$54-5] of Byte;
  F54: TD0089DD0C;
  F58: TD004A9B84;
  F5C: TD0089DD0C;
  F60: TD0089DD0C;
  F64: TD0089DD0C;
  F68: TD00404544;
  F6C: Boolean;
  F70: TD008958C4;
  F74: TD008958C4;
  F78: Pointer;
  F7C: Pointer;
  F80: TD00862740;
  F84: TD0089DD0C;
  F88: TD0089DD0C;
  F8C: TD0089DD0C;
  F90: AnsiString;
  F94: Pointer;
  F98: TD00404544;
  F9C: TD00404544;
  FA0: TD00404544;
  FA4: TD00404544;
  FA8: Pointer;
  FAC: Pointer;
  Pad1: array[0..$FC-$B0-1] of Byte;
  FFC: Pointer;
  procedure dep_00706880;
  constructor Create(A: TObject; B, C: Integer);
end;
var dep_00894DBC: TD008958C4C; dep_0089D1DC: TD0089DD0CC; dep_004A89AC: TD004A9B84C; dep_004229D8: TD00404544C; dep_0086245C: TD00862740C;
implementation
constructor TP00706550.Create(A: TObject; B, C: Integer); begin end;
constructor TD008958C4.dep_008958C4(A: TObject); begin end;
constructor TD0089DD0C.dep_0089DD0C; begin end;
constructor TD004A9B84.dep_004A9B84; begin end;
constructor TD00404544.dep_00404544; begin end;
constructor TD00862740.dep_00862740; begin end;
procedure TV00706550.dep_00706880; begin end;
constructor TV00706550.Create(A: TObject; B, C: Integer);
begin
  inherited Create(A, B, C);
  F70 := dep_00894DBC.dep_008958C4(nil);
  F74 := F70;
  F54 := dep_0089D1DC.dep_0089DD0C;
  F54.F18 := False;
  F58 := dep_004A89AC.dep_004A9B84;
  F58.F19 := False;
  F5C := dep_0089D1DC.dep_0089DD0C;
  F5C.F18 := False;
  F60 := dep_0089D1DC.dep_0089DD0C;
  F60.F18 := False;
  F64 := dep_0089D1DC.dep_0089DD0C;
  F64.F18 := False;
  F68 := dep_004229D8.dep_00404544;
  F6C := False;
  F78 := nil;
  FFC := nil;
  F7C := nil;
  F80 := dep_0086245C.dep_00862740;
  dep_00706880;
  F94 := nil;
  F8C := dep_0089D1DC.dep_0089DD0C;
  F88 := dep_0089D1DC.dep_0089DD0C;
  F84 := dep_0089D1DC.dep_0089DD0C;
  F90 := '';
  F98 := dep_004229D8.dep_00404544;
  FA0 := dep_004229D8.dep_00404544;
  F9C := dep_004229D8.dep_00404544;
  FA4 := dep_004229D8.dep_00404544;
  FA8 := nil;
  FAC := nil;
end;
end.
