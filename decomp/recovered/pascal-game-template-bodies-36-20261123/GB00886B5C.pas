unit GB00886B5C;
interface
type
TV00886B5C = class;
TW00886B5C_1 = class;
TW00886B5C_2 = class;
TV00886B5C = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TW00886B5C_2;
  F14: Boolean;
  F15: Boolean;
  F16: Boolean;
  procedure dep_004CC950(P0: TObject);
  procedure sub_00886B5C(A: TW00886B5C_1);
end;
TW00886B5C_1 = class(TObject)
  procedure dep_0042C238(P0: Integer);
  procedure dep_0042DA78(P0: Integer);
  procedure dep_0042BA14(P0: Boolean);
end;
TW00886B5C_2 = class(TObject)
  Pad0: array[0..123] of Byte;
  F80: Integer;
end;
implementation
procedure TV00886B5C.dep_004CC950(P0: TObject);
begin end;
procedure TW00886B5C_1.dep_0042C238(P0: Integer);
begin end;
procedure TW00886B5C_1.dep_0042DA78(P0: Integer);
begin end;
procedure TW00886B5C_1.dep_0042BA14(P0: Boolean);
begin end;
procedure TV00886B5C.sub_00886B5C(A: TW00886B5C_1);
begin
  dep_004CC950(A);
  A.dep_0042C238(0);
  if F10 <> nil then begin
A.dep_0042DA78(F10.F80);
end else begin
A.dep_0042DA78(0);
end;
  A.dep_0042BA14(F14);
  A.dep_0042BA14(F15);
  A.dep_0042BA14(F16);
end;
end.
