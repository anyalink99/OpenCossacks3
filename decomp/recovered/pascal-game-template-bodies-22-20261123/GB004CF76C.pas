unit GB004CF76C;
interface
type
TW004CF76C_0 = class;
TV004CF76C = class;
TW004CF76C_0 = class(TObject)
  procedure dep_004E9A90(P0: Integer);
end;
TV004CF76C = class(TObject)
  Pad0: array[0..191] of Byte;
  FC4: TW004CF76C_0;
  procedure sub_004CF76C(A: Integer);
end;
implementation
procedure TW004CF76C_0.dep_004E9A90(P0: Integer);
begin end;
procedure TV004CF76C.sub_004CF76C(A: Integer);
begin
  FC4.dep_004E9A90((A + 24));
end;
end.
