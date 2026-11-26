//sym TV005E2924.Create
//binds {"GB005E2924.TP005E2924.Create": 4383680}
unit GB005E2924;
interface
type
TP005E2924 = class(TObject)
  constructor Create(AOwner: TObject);
end;
TD0089DD0C = class(TObject)
  constructor dep_0089DD0C;
end;
TD0089DD0CC = class of TD0089DD0C;
TD00862740 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TObject;
  constructor dep_00862740;
end;
TD00862740C = class of TD00862740;
TD005E2544 = class(TObject)
  constructor dep_005E2544(O: TObject);
end;
TD005E2544C = class of TD005E2544;
TD00404544 = class(TObject)
  constructor dep_00404544;
end;
TD00404544C = class of TD00404544;
TQ = class(TObject)
  Pad0: array[0..107] of Byte;
  F70: Integer;
end;
TV005E2924 = class(TP005E2924)
  Pad0: array[0..43] of Byte;
  F30: TD00862740;
  F34: Integer;
  F38: TD0089DD0C;
  F3C: TD00404544;
  F40, F44, F48: AnsiString;
  F4C: TD005E2544;
  F50: Integer;
  F54: TD005E2544;
  F58, F5C, F60: AnsiString;
  F64: TD005E2544;
  F68, F6C, F70, F74: AnsiString;
  F78: Integer;
  Pad1: Integer;
  F80: Double;
  F88, F8C, F90, F94, F98, F9C: AnsiString;
  procedure dep_005E291C(I: Integer);
  constructor Create(P: TQ);
end;
var dep_0089D1DC: TD0089DD0CC; dep_0086245C: TD00862740C; dep_005E0800: TD005E2544C; dep_004229D8: TD00404544C;
implementation
constructor TP005E2924.Create(AOwner: TObject); begin end;
constructor TD0089DD0C.dep_0089DD0C; begin end;
constructor TD00862740.dep_00862740; begin end;
constructor TD005E2544.dep_005E2544(O: TObject); begin end;
constructor TD00404544.dep_00404544; begin end;
procedure TV005E2924.dep_005E291C(I: Integer); begin end;
constructor TV005E2924.Create(P: TQ);
begin
  inherited Create(nil);
  F34 := 0;
  F38 := dep_0089D1DC.dep_0089DD0C;
  F40 := ''; F44 := ''; F48 := '';
  F50 := 0;
  F30 := dep_0086245C.dep_00862740;
  F30.F10 := Self;
  F4C := dep_005E0800.dep_005E2544(Self);
  F54 := dep_005E0800.dep_005E2544(Self);
  F58 := ''; F5C := ''; F60 := '';
  F3C := dep_004229D8.dep_00404544;
  F64 := dep_005E0800.dep_005E2544(Self);
  F68 := ''; F6C := ''; F70 := ''; F74 := '';
  F78 := 1000;
  F80 := 0;
  F88 := ''; F8C := ''; F90 := ''; F94 := ''; F98 := ''; F9C := '';
  dep_005E291C(P.F70);
end;
end.
