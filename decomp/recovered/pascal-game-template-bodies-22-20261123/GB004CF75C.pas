unit GB004CF75C;
interface
type
TW004CF75C_0 = class;
TV004CF75C = class;
TW004CF75C_0 = class(TObject)
  procedure dep_004E9A90(P0: Integer);
end;
TV004CF75C = class(TObject)
  Pad0: array[0..187] of Byte;
  FC0: TW004CF75C_0;
  procedure sub_004CF75C(A: Integer);
end;
implementation
procedure TW004CF75C_0.dep_004E9A90(P0: Integer);
begin end;
procedure TV004CF75C.sub_004CF75C(A: Integer);
begin
  FC0.dep_004E9A90((A + 24));
end;
end.
