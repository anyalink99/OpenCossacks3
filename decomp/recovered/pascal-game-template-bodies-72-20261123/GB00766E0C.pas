//binds {"GB00766E0C.TP00766E0C.Create": 4348400}
unit GB00766E0C;
interface
type
TP00766E0C = class(TObject)
  constructor Create(AOwner: TObject);
end;
TD0089DD0C = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Boolean;
  constructor dep_0089DD0C;
end;
TD0089DD0CC = class of TD0089DD0C;
TD004AA4E4 = class(TObject)
  Pad0: array[0..$19-5] of Byte;
  F19: Boolean;
  constructor dep_004AA4E4;
end;
TD004AA4E4C = class of TD004AA4E4;
TD00862740 = class(TObject)
  constructor dep_00862740;
end;
TD00862740C = class of TD00862740;
TV00766E0C = class(TP00766E0C)
  Pad0: array[0..$C-5] of Byte;
  FC: AnsiString;
  F10: Boolean;
  Pad1: array[0..$24-$11-1] of Byte;
  F24: Integer;
  F28: Integer;
  F2C: Integer;
  F30: Integer;
  F34: TD0089DD0C;
  F38: TD0089DD0C;
  F3C: TD004AA4E4;
  F40: TD00862740;
  F44: Boolean;
  F48: Integer;
  F4C: Integer;
  F50: Integer;
  F54: AnsiString;
  F58: AnsiString;
  F5C: AnsiString;
  F60: AnsiString;
  F64: Integer;
  F68: Integer;
  F6C: Boolean;
  F6D: Boolean;
  F6E: Boolean;
  F6F: Boolean;
  F70: Boolean;
  F71: Boolean;
  F72: Boolean;
  function dep_00425A7C: Integer;
  procedure dep_00767EA4(A, B, C, D: Single);
  constructor Create(AOwner: TObject);
end;
var dep_0089D1DC: TD0089DD0CC; dep_004A8D5C: TD004AA4E4C; dep_0086245C: TD00862740C;
function dep_0040DDF8(const Fmt: AnsiString; const Args: array of const): AnsiString;
implementation
constructor TP00766E0C.Create(AOwner: TObject); begin end;
constructor TD0089DD0C.dep_0089DD0C; begin end;
constructor TD004AA4E4.dep_004AA4E4; begin end;
constructor TD00862740.dep_00862740; begin end;
function TV00766E0C.dep_00425A7C: Integer; begin Result := 0; end;
procedure TV00766E0C.dep_00767EA4(A, B, C, D: Single); begin end;
function dep_0040DDF8(const Fmt: AnsiString; const Args: array of const): AnsiString; begin Result := ''; end;
constructor TV00766E0C.Create(AOwner: TObject);
begin
  inherited Create(AOwner);
  FC := dep_0040DDF8('AIRegion%d', [dep_00425A7C]);
  F10 := False;
  F34 := dep_0089D1DC.dep_0089DD0C;
  F34.F18 := False;
  F38 := dep_0089D1DC.dep_0089DD0C;
  F38.F18 := False;
  F3C := dep_004A8D5C.dep_004AA4E4;
  F3C.F19 := False;
  F40 := dep_0086245C.dep_00862740;
  F44 := False;
  F48 := 1000;
  F4C := 0;
  F50 := 0;
  F54 := '';
  F6D := True;
  F24 := 1;
  F28 := 1;
  F2C := 0;
  F30 := 0;
  F58 := '';
  F5C := '';
  F60 := '';
  F64 := 0;
  F68 := 0;
  F6C := False;
  F6E := True;
  F6F := True;
  F70 := True;
  F71 := True;
  F72 := True;
  dep_00767EA4(-1, -1, 1, 1);
end;
end.
