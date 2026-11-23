unit GB0075CFB8;
interface
type
TV0075CFB8 = class;
TW0075CFB8_1 = class;
TV0075CFB8 = class(TObject)
  F4: TW0075CFB8_1;
  Pad0: array[0..130] of Byte;
  F8B: Boolean;
  procedure sub_0075CFB8;
end;
TW0075CFB8_1 = class(TObject)
  procedure dep_0075D4C0(P0: TObject);
end;
implementation
procedure TW0075CFB8_1.dep_0075D4C0(P0: TObject);
begin end;
procedure TV0075CFB8.sub_0075CFB8;
begin
  if F8B then Exit;
  F4.dep_0075D4C0(Self);
  F8B := True;
end;
end.
