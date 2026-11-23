unit GB0075CF6C;
interface
type
TV0075CF6C = class;
TW0075CF6C_1 = class;
TV0075CF6C = class(TObject)
  F4: TW0075CF6C_1;
  Pad0: array[0..129] of Byte;
  F8A: Boolean;
  procedure sub_0075CF6C;
end;
TW0075CF6C_1 = class(TObject)
  procedure dep_0075D340(P0: TObject);
end;
implementation
procedure TW0075CF6C_1.dep_0075D340(P0: TObject);
begin end;
procedure TV0075CF6C.sub_0075CF6C;
begin
  if F8A then Exit;
  F4.dep_0075D340(Self);
  F8A := True;
end;
end.
