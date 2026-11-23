unit GB0057CDBC;
interface
type
TV0057CDBC = class;
TW0057CDBC_1 = class;
TW0057CDBC_2 = class;
TW0057CDBC_3 = class;
TV0057CDBC = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: TW0057CDBC_2;
  F34: TW0057CDBC_1;
  F38: TW0057CDBC_3;
  F3C: Byte;
  procedure sub_0057CDBC(A: Integer);
end;
TW0057CDBC_1 = class(TObject)
  procedure dep_0048B2C8(P0: Integer);
  procedure dep_00579EF0;
end;
TW0057CDBC_2 = class(TObject)
  procedure dep_004D2BC4(P0: Integer);
end;
TW0057CDBC_3 = class(TObject)
  procedure dep_004D2BC4(P0: Integer);
end;
implementation
procedure TW0057CDBC_1.dep_0048B2C8(P0: Integer);
begin end;
procedure TW0057CDBC_1.dep_00579EF0;
begin end;
procedure TW0057CDBC_2.dep_004D2BC4(P0: Integer);
begin end;
procedure TW0057CDBC_3.dep_004D2BC4(P0: Integer);
begin end;
procedure TV0057CDBC.sub_0057CDBC(A: Integer);
begin
  F34.dep_0048B2C8(A);
  F30.dep_004D2BC4(A);
  F38.dep_004D2BC4(A);
  if F3C <> 1 then Exit;
  F34.dep_00579EF0;
end;
end.
