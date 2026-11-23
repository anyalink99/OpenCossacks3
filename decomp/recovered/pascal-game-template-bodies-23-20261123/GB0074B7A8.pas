unit GB0074B7A8;
interface
type
TV0074B7A8 = class;
TW0074B7A8_1 = class;
TW0074B7A8_2 = class;
TW0074B7A8_3 = class;
TW0074B7A8_4 = class;
TW0074B7A8_5 = class;
TV0074B7A8 = class(TObject)
  F4: TW0074B7A8_1;
  procedure dep_0074B78C(P0: Integer);
  procedure sub_0074B7A8;
end;
TW0074B7A8_1 = class(TObject)
  Pad0: array[0..199] of Byte;
  FCC: TW0074B7A8_2;
end;
TW0074B7A8_2 = class(TObject)
  Pad0: array[0..343] of Byte;
  F15C: TW0074B7A8_3;
  F160: TW0074B7A8_4;
  F164: TW0074B7A8_5;
end;
TW0074B7A8_3 = class(TObject)

end;
TW0074B7A8_4 = class(TObject)

end;
TW0074B7A8_5 = class(TObject)

end;
procedure dep_007D6E70(P0: TObject; P1: Integer);
implementation
procedure TV0074B7A8.dep_0074B78C(P0: Integer);
begin end;
procedure dep_007D6E70(P0: TObject; P1: Integer);
begin end;
procedure TV0074B7A8.sub_0074B7A8;
var L0: TW0074B7A8_2;
begin
  if F4 <> nil then begin
L0 := F4.FCC;
if TObject(L0.F15C) = Self then begin
L0.F15C := nil;
end;
if TObject(L0.F160) = Self then begin
dep_007D6E70(L0, 0);
end;
if TObject(L0.F164) = Self then begin
L0.F164 := nil;
end;
end;
  dep_0074B78C(0);
end;
end.
