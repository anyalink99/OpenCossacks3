unit GB0061F170;
interface
type
TV0061F170 = class;
TW0061F170_1 = class;
TV0061F170 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Single;
  F10: Single;
  F14: Single;
  F18: Single;
  F1C: Integer;
  Pad1: array[0..7] of Byte;
  F28: Boolean;
  Pad2: array[0..2] of Byte;
  F2C: Single;
  F30: Single;
  F34: Integer;
  Pad3: array[0..7] of Byte;
  F40: Integer;
  Pad4: array[0..7] of Byte;
  F4C: Boolean;
  Pad5: array[0..2] of Byte;
  F50: Integer;
  procedure dep_004CC59C(P0: TObject);
  procedure sub_0061F170(A: TW0061F170_1);
end;
TW0061F170_1 = class(TObject)
  procedure dep_0042C238(P0: Integer);
  procedure dep_0042C108(P0: Single);
  procedure dep_0042B928(var P0; P1: Integer);
  procedure dep_0042BA14(P0: Boolean);
end;
implementation
procedure TV0061F170.dep_004CC59C(P0: TObject);
begin end;
procedure TW0061F170_1.dep_0042C238(P0: Integer);
begin end;
procedure TW0061F170_1.dep_0042C108(P0: Single);
begin end;
procedure TW0061F170_1.dep_0042B928(var P0; P1: Integer);
begin end;
procedure TW0061F170_1.dep_0042BA14(P0: Boolean);
begin end;
procedure TV0061F170.sub_0061F170(A: TW0061F170_1);
begin
  dep_004CC59C(A);
  A.dep_0042C238(0);
  A.dep_0042C108(FC);
  A.dep_0042C108(F10);
  A.dep_0042C108(F14);
  A.dep_0042C108(F18);
  A.dep_0042B928(F1C, 12);
  A.dep_0042BA14(F28);
  A.dep_0042C108(F2C);
  A.dep_0042C108(F30);
  A.dep_0042B928(F34, 12);
  A.dep_0042B928(F40, 12);
  A.dep_0042BA14(F4C);
  A.dep_0042C238(F50);
end;
end.
