unit GB00622F2C;
interface
type
TV00622F2C = class;
TW00622F2C_1 = class;
TV00622F2C = class(TObject)
  Pad0: array[0..75] of Byte;
  F50: Single;
  F54: Single;
  F58: Boolean;
  F59: Boolean;
  F5A: Boolean;
  Pad1: array[0..0] of Byte;
  F5C: Integer;
  Pad2: array[0..7] of Byte;
  F68: AnsiString;
  F6C: AnsiString;
  F70: Single;
  F74: Single;
  F78: Boolean;
  procedure dep_0062025C(P0: TObject);
  procedure sub_00622F2C(A: TW00622F2C_1);
end;
TW00622F2C_1 = class(TObject)
  procedure dep_0042C238(P0: Integer);
  procedure dep_0042C108(P0: Single);
  procedure dep_0042BA14(P0: Boolean);
  procedure dep_0042B928(var P0; P1: Integer);
  procedure dep_0042DA78(const P0: AnsiString);
end;
implementation
procedure TV00622F2C.dep_0062025C(P0: TObject);
begin end;
procedure TW00622F2C_1.dep_0042C238(P0: Integer);
begin end;
procedure TW00622F2C_1.dep_0042C108(P0: Single);
begin end;
procedure TW00622F2C_1.dep_0042BA14(P0: Boolean);
begin end;
procedure TW00622F2C_1.dep_0042B928(var P0; P1: Integer);
begin end;
procedure TW00622F2C_1.dep_0042DA78(const P0: AnsiString);
begin end;
procedure TV00622F2C.sub_00622F2C(A: TW00622F2C_1);
begin
  dep_0062025C(A);
  A.dep_0042C238(1);
  A.dep_0042C108(F50);
  A.dep_0042C108(F54);
  A.dep_0042BA14(F58);
  A.dep_0042BA14(F59);
  A.dep_0042BA14(F5A);
  A.dep_0042B928(F5C, 12);
  A.dep_0042DA78(F68);
  A.dep_0042DA78(F6C);
  A.dep_0042C108(F70);
  A.dep_0042C108(F74);
  A.dep_0042BA14(F78);
end;
end.
