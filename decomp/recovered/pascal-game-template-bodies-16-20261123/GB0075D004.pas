unit GB0075D004;
interface
type
TV0075D004 = class;
TW0075D004_1 = class;
TV0075D004 = class(TObject)
  F4: TW0075D004_1;
  Pad0: array[0..131] of Byte;
  F8C: Boolean;
  procedure sub_0075D004;
end;
TW0075D004_1 = class(TObject)
  procedure dep_0075D640(P0: TObject);
end;
implementation
procedure TW0075D004_1.dep_0075D640(P0: TObject);
begin end;
procedure TV0075D004.sub_0075D004;
begin
  if F8C then Exit;
  F4.dep_0075D640(Self);
  F8C := True;
end;
end.
