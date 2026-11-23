unit GB004CF77C;
interface
type
TW004CF77C_0 = class;
TV004CF77C = class;
TW004CF77C_0 = class(TObject)
  procedure dep_004E9A90(P0: Integer);
end;
TV004CF77C = class(TObject)
  Pad0: array[0..195] of Byte;
  FC8: TW004CF77C_0;
  procedure sub_004CF77C(A: Integer);
end;
implementation
procedure TW004CF77C_0.dep_004E9A90(P0: Integer);
begin end;
procedure TV004CF77C.sub_004CF77C(A: Integer);
begin
  FC8.dep_004E9A90((A + 24));
end;
end.
