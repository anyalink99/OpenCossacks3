unit GB005B4E7C;
interface
type
TV005B4E7C = class;
TW005B4E7C_1 = class;
TV005B4E7C = class(TObject)
  F4: AnsiString;
  F8: AnsiString;
  FC: Integer;
  F10: AnsiString;
  F14: Byte;
  Pad0: array[0..10] of Byte;
  F20: Integer;
  F24: Byte;
  F25: Byte;
  Pad1: array[0..1] of Byte;
  F28: Integer;
  procedure sub_005B4E7C(A: TW005B4E7C_1);
end;
TW005B4E7C_1 = class(TObject)
  procedure dep_005B47B0(const P0: AnsiString);
  procedure dep_005B4774(P0: Integer);
  procedure dep_005B4760(P0: Byte);
  procedure dep_005B4838(P0: Byte);
end;
implementation
procedure TW005B4E7C_1.dep_005B47B0(const P0: AnsiString);
begin end;
procedure TW005B4E7C_1.dep_005B4774(P0: Integer);
begin end;
procedure TW005B4E7C_1.dep_005B4760(P0: Byte);
begin end;
procedure TW005B4E7C_1.dep_005B4838(P0: Byte);
begin end;
procedure TV005B4E7C.sub_005B4E7C(A: TW005B4E7C_1);
begin
  A.dep_005B47B0(F4);
  A.dep_005B47B0(F8);
  A.dep_005B4774(FC);
  A.dep_005B4774(F20);
  A.dep_005B47B0(F10);
  A.dep_005B4760(F14);
  A.dep_005B4838(F24);
  A.dep_005B4760(F25);
  A.dep_005B4774(F28);
end;
end.
