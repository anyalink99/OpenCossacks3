unit GB0057D3E4;
interface
type
TW0057D3E4_0 = class;
TV0057D3E4 = class;
TW0057D3E4_2 = class;
TW0057D3E4_3 = class;
TW0057D3E4_0 = class(TObject)
  procedure dep_0048B2C8(P0: Integer);
  procedure dep_0048B2EC(P0: Integer);
  procedure dep_00579EF0;
end;
TV0057D3E4 = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: TW0057D3E4_2;
  F34: TW0057D3E4_0;
  F38: TW0057D3E4_3;
  F3C: Byte;
  procedure sub_0057D3E4(A: Integer; B: Integer);
end;
TW0057D3E4_2 = class(TObject)
  procedure dep_004D2BC4(P0: Integer);
  procedure dep_004D2BE8(P0: Integer);
end;
TW0057D3E4_3 = class(TObject)
  procedure dep_004D2BC4(P0: Integer);
  procedure dep_004D2BE8(P0: Integer);
end;
implementation
procedure TW0057D3E4_0.dep_0048B2C8(P0: Integer);
begin end;
procedure TW0057D3E4_0.dep_0048B2EC(P0: Integer);
begin end;
procedure TW0057D3E4_0.dep_00579EF0;
begin end;
procedure TW0057D3E4_2.dep_004D2BC4(P0: Integer);
begin end;
procedure TW0057D3E4_2.dep_004D2BE8(P0: Integer);
begin end;
procedure TW0057D3E4_3.dep_004D2BC4(P0: Integer);
begin end;
procedure TW0057D3E4_3.dep_004D2BE8(P0: Integer);
begin end;
procedure TV0057D3E4.sub_0057D3E4(A: Integer; B: Integer);
begin
  F34.dep_0048B2C8(A);
  F30.dep_004D2BC4(A);
  F38.dep_004D2BC4(A);
  F34.dep_0048B2EC(B);
  F30.dep_004D2BE8(B);
  F38.dep_004D2BE8(B);
  if F3C <> 1 then Exit;
  F34.dep_00579EF0;
end;
end.
