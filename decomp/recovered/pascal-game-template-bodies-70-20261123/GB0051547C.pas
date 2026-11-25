unit GB0051547C;
interface
type
TS8 = set of 0..7;
TR = record B: Byte; S: Single; X: Integer; end;
TD0089DD0C = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Boolean;
  constructor dep_0089DD0C;
end;
TD0089DD0CC = class of TD0089DD0C;
TV0051547C = class(TObject)
  F4: Integer;
  F8: Single;
  Pad0: array[0..19] of Byte;
  F20: TD0089DD0C;
  F24: TD0089DD0C;
  F28: Integer;
  F2C: Integer;
  F30: Single;
  F34: Single;
  F38: Single;
  F3C: Single;
  Pad1: array[0..3] of Byte;
  F44: Integer;
  Pad2: array[0..7] of Byte;
  F50: Single;
  F54: TS8;
  F58: Single;
  F5C: TS8;
  F60: Single;
  F64: TS8;
  F68: Single;
  F6C: TS8;
  F70: Single;
  F74: TS8;
  F78: Single;
  F7C: Single;
  procedure dep_00515E40(I: Integer; const R: TR);
  constructor Create;
end;
var dep_005147D8: TD0089DD0CC;
implementation
constructor TD0089DD0C.dep_0089DD0C; begin end;
procedure TV0051547C.dep_00515E40(I: Integer; const R: TR); begin end;
constructor TV0051547C.Create;
var R: TR;
begin
  inherited Create;
  R.B := 0;
  R.S := 1.0;
  dep_00515E40(0, R);
  F20 := dep_005147D8.dep_0089DD0C;
  F20.F18 := False;
  F24 := dep_005147D8.dep_0089DD0C;
  F24.F18 := False;
  F8 := 1.0;
  F2C := 44100;
  F28 := 8;
  F30 := 10.0;
  F44 := 0;
  F34 := 1.0;
  F38 := 1.0;
  F3C := 1.0;
  F50 := 1.0;
  F54 := [2];
  F58 := 1.0;
  F5C := [2];
  F60 := 1.0;
  F64 := [2];
  F68 := 1.0;
  F6C := [2];
  F70 := 1.0;
  F74 := [2];
  F78 := 1.0;
  F7C := 1.0;
end;
end.
