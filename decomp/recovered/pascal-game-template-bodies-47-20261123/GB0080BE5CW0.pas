unit GB0080BE5CW0;
interface
type
TW0080BE5C_0 = class;
TV0080BE5C = class;
TW0080BE5C_0 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: AnsiString;
  F1C: Integer;
  F20: Integer;
end;
TV0080BE5C = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: AnsiString;
  F1C: Integer;
  F20: Integer;
  procedure dep_00425C8C(P0: TObject);
  procedure sub_0080BE5C(A: TW0080BE5C_0);
end;
TC00809C64 = class(TW0080BE5C_0) end;
implementation
procedure TV0080BE5C.dep_00425C8C(P0: TObject);
begin end;
procedure TV0080BE5C.sub_0080BE5C(A: TW0080BE5C_0);
begin
  if not (A is TC00809C64) then Exit;
with TW0080BE5C_0(A) do begin
  Self.F1C := F1C;
  Self.F20 := F20;
  Self.F18 := F18;
end;
  dep_00425C8C(A);
end;
end.
