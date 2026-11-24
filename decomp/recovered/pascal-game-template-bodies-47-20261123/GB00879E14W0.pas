unit GB00879E14W0;
interface
type
TW00879E14_0 = class;
TV00879E14 = class;
TW00879E14_0 = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: Integer;
  F38: Integer;
  F3C: AnsiString;
  Pad1: array[0..15] of Byte;
  F50: Integer;
end;
TV00879E14 = class(TObject)
  Pad0: array[0..55] of Byte;
  F3C: AnsiString;
  procedure dep_00879CC4(P0: Integer);
  procedure dep_00879C28(P0: Integer);
  procedure dep_00879CF0(P0: Integer);
  procedure sub_00879E14(A: TW00879E14_0);
end;
TC00879480 = class(TW00879E14_0) end;
implementation
procedure TV00879E14.dep_00879CC4(P0: Integer);
begin end;
procedure TV00879E14.dep_00879C28(P0: Integer);
begin end;
procedure TV00879E14.dep_00879CF0(P0: Integer);
begin end;
procedure TV00879E14.sub_00879E14(A: TW00879E14_0);
begin
  if not (A is TC00879480) then Exit;
with TW00879E14_0(A) do begin
  dep_00879CC4(F34);
  dep_00879C28(F38);
  Self.F3C := F3C;
  dep_00879CF0(F50);
end;
end;
end.
