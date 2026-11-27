unit GB00849FCC;
interface
type
TXCollisionMask = class(TObject)
  F4: array of array of Boolean;
  F8: Integer;
  FC: Integer;
  F10: Boolean;
  procedure dep_0084A1C8(A, B: Integer);
  procedure dep_0084A0E0;
  constructor Create(A, B: Integer);
end;
implementation
procedure TXCollisionMask.dep_0084A1C8(A, B: Integer); begin end;
procedure TXCollisionMask.dep_0084A0E0; begin end;
constructor TXCollisionMask.Create(A, B: Integer);
begin
  F4 := nil;
  F10 := True;
  dep_0084A1C8(A, B);
  dep_0084A0E0;
end;
end.
