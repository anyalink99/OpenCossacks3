unit GB005E1CE0;
interface
type
TV005E1CE0 = class;
TW005E1CE0_1 = class;
TW005E1CE0_2 = class;
TW005E1CE0_3 = class;
TV005E1CE0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW005E1CE0_2;
  FC: AnsiString;
  F10: AnsiString;
  F14: AnsiString;
  F18: Byte;
  F19: Byte;
  Pad1: array[0..1] of Byte;
  F1C: AnsiString;
  F20: AnsiString;
  F24: AnsiString;
  F28: AnsiString;
  F2C: Integer;
  F30: AnsiString;
  F34: AnsiString;
  F38: AnsiString;
  F3C: AnsiString;
  F40: Byte;
  F41: Byte;
  F42: Byte;
  F43: Byte;
  F44: TW005E1CE0_3;
  procedure sub_005E1CE0(A: TW005E1CE0_1);
end;
TW005E1CE0_1 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  FC: AnsiString;
  F10: AnsiString;
  F14: AnsiString;
  F18: Byte;
  F19: Byte;
  Pad1: array[0..1] of Byte;
  F1C: AnsiString;
  F20: AnsiString;
  F24: AnsiString;
  F28: AnsiString;
  F2C: Integer;
  F30: AnsiString;
  F34: AnsiString;
  F38: AnsiString;
  F3C: AnsiString;
  F40: Byte;
  F41: Byte;
  F42: Byte;
  F43: Byte;
  F44: Integer;
end;
TW005E1CE0_2 = class(TObject)
  procedure dep_005E1808(P0: Integer);
end;
TW005E1CE0_3 = class(TObject)
  procedure dep_00895878;
  procedure dep_00898270(P0: Integer; P1: Byte);
end;
implementation
procedure TW005E1CE0_2.dep_005E1808(P0: Integer);
begin end;
procedure TW005E1CE0_3.dep_00895878;
begin end;
procedure TW005E1CE0_3.dep_00898270(P0: Integer; P1: Byte);
begin end;
procedure TV005E1CE0.sub_005E1CE0(A: TW005E1CE0_1);
begin
  if Pointer(A) = nil then Exit;
  FC := A.FC;
  F10 := A.F10;
  F14 := A.F14;
  F18 := A.F18;
  F19 := A.F19;
  F1C := A.F1C;
  F20 := A.F20;
  F24 := A.F24;
  F28 := A.F28;
  F2C := A.F2C;
  F30 := A.F30;
  F34 := A.F34;
  F38 := A.F38;
  F8.dep_005E1808(A.F8);
  F3C := A.F3C;
  F40 := A.F40;
  F41 := A.F41;
  F42 := A.F42;
  F43 := A.F43;
  F44.dep_00895878;
  F44.dep_00898270(A.F44, 1);
end;
end.
