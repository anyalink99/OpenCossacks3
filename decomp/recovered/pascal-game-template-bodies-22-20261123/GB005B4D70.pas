unit GB005B4D70;
interface
type
TV005B4D70 = class;
TW005B4D70_1 = class;
TV005B4D70 = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Byte;
  Pad0: array[0..2] of Byte;
  F10: Integer;
  F14: Byte;
  Pad1: array[0..2] of Byte;
  F18: Integer;
  procedure sub_005B4D70(A: TW005B4D70_1);
end;
TW005B4D70_1 = class(TObject)
  procedure dep_005B47B0(P0: Integer);
  procedure dep_005B4760(P0: Byte);
  procedure dep_005B4774(P0: Integer);
  procedure dep_005B484C(P0: Byte);
end;
implementation
procedure TW005B4D70_1.dep_005B47B0(P0: Integer);
begin end;
procedure TW005B4D70_1.dep_005B4760(P0: Byte);
begin end;
procedure TW005B4D70_1.dep_005B4774(P0: Integer);
begin end;
procedure TW005B4D70_1.dep_005B484C(P0: Byte);
begin end;
procedure TV005B4D70.sub_005B4D70(A: TW005B4D70_1);
begin
  A.dep_005B47B0(F4);
  A.dep_005B47B0(F8);
  A.dep_005B4760(FC);
  A.dep_005B4774(F10);
  A.dep_005B484C(F14);
  A.dep_005B4774(F18);
end;
end.
