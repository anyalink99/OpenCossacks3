unit GB0087E550W0;
interface
type
TW0087E550_0 = class;
TV0087E550 = class;
TW0087E550_0 = class(TObject)
  Pad0: array[0..51] of Byte;
  F38: Integer;
  F3C: Integer;
  Pad1: array[0..3] of Byte;
  F44: Integer;
  F48: AnsiString;
end;
TV0087E550 = class(TObject)
  Pad0: array[0..67] of Byte;
  F48: AnsiString;
  procedure dep_0087E678(P0: Integer);
  procedure dep_0087E6A4(P0: Integer);
  procedure dep_0087E460(P0: Integer);
  procedure sub_0087E550(A: TW0087E550_0);
end;
TC0087DDD8 = class(TW0087E550_0) end;
implementation
procedure TV0087E550.dep_0087E678(P0: Integer);
begin end;
procedure TV0087E550.dep_0087E6A4(P0: Integer);
begin end;
procedure TV0087E550.dep_0087E460(P0: Integer);
begin end;
procedure TV0087E550.sub_0087E550(A: TW0087E550_0);
begin
  if not (A is TC0087DDD8) then Exit;
with TW0087E550_0(A) do begin
  dep_0087E678(F38);
  dep_0087E6A4(F3C);
  dep_0087E460(F44);
  Self.F48 := F48;
end;
end;
end.
