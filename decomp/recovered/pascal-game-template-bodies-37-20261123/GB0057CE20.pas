unit GB0057CE20;
interface
type
TV0057CE20 = class;
TW0057CE20_1 = class;
TW0057CE20_2 = class;
TW0057CE20_3 = class;
TV0057CE20 = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: TW0057CE20_2;
  F34: TW0057CE20_1;
  F38: TW0057CE20_3;
  F3C: Byte;
  procedure sub_0057CE20(A: Integer);
end;
TW0057CE20_1 = class(TObject)
  procedure dep_0048B2EC(P0: Integer);
  procedure dep_00579EF0;
end;
TW0057CE20_2 = class(TObject)
  procedure dep_004D2BE8(P0: Integer);
end;
TW0057CE20_3 = class(TObject)
  procedure dep_004D2BE8(P0: Integer);
end;
implementation
procedure TW0057CE20_1.dep_0048B2EC(P0: Integer);
begin end;
procedure TW0057CE20_1.dep_00579EF0;
begin end;
procedure TW0057CE20_2.dep_004D2BE8(P0: Integer);
begin end;
procedure TW0057CE20_3.dep_004D2BE8(P0: Integer);
begin end;
procedure TV0057CE20.sub_0057CE20(A: Integer);
begin
  F34.dep_0048B2EC(A);
  F30.dep_004D2BE8(A);
  F38.dep_004D2BE8(A);
  if F3C <> 1 then Exit;
  F34.dep_00579EF0;
end;
end.
