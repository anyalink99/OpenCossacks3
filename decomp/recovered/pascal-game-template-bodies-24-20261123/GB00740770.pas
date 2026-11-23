unit GB00740770;
interface
type
TV00740770 = class;
TW00740770_1 = class;
TW00740770_2 = class;
TV00740770 = class(TObject)
  Pad0: array[0..243] of Byte;
  FF8: TW00740770_2;
  FFC: Integer;
  F100: TW00740770_1;
  F104: Boolean;
  procedure dep_00740768(P0: Byte);
  procedure dep_00741574;
  procedure dep_00741538(P0: Byte);
  procedure sub_00740770(A: Integer);
end;
TW00740770_1 = class(TObject)
  procedure dep_00890CD0(P0: Integer);
end;
TW00740770_2 = class(TObject)
  Pad0: array[0..21] of Byte;
  F1A: Boolean;
  F1B: Boolean;
  F1C: Boolean;
  Pad1: array[0..2] of Byte;
  F20: Boolean;
end;
var dep_008FBD00: Integer;
implementation
procedure TV00740770.dep_00740768(P0: Byte);
begin end;
procedure TV00740770.dep_00741574;
begin end;
procedure TV00740770.dep_00741538(P0: Byte);
begin end;
procedure TW00740770_1.dep_00890CD0(P0: Integer);
begin end;
procedure TV00740770.sub_00740770(A: Integer);
begin
  FF8 := TW00740770_2(A);
  dep_00740768(0);
  dep_00741574;
  FFC := 0;
  F100.dep_00890CD0(dep_008FBD00);
  if FF8 = nil then Exit;
  if (FF8.F1C) and (FF8.F1B) then begin
dep_00740768(2);
end else begin
if FF8.F1B then begin
dep_00740768(1);
end else begin
if (FF8.F1C) and (FF8.F1A) then begin
dep_00740768(8);
end else begin
if (FF8.F1C) and (FF8.F20) then begin
dep_00740768(7);
end else begin
if FF8.F1A then begin
dep_00740768(5);
end else begin
if FF8.F1C then begin
dep_00740768(6);
end else begin
if FF8.F20 then begin
dep_00740768(4);
end;
end;
end;
end;
end;
end;
end;
  if F104 then Exit;
  dep_00741538(9);
end;
end.
