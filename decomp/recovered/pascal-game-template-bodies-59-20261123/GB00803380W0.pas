unit GB00803380W0;
interface
type
TW00803380_0 = class;
TV00803380 = class;
TW00803380_0 = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: Integer;
  F38: Integer;
  F3C: AnsiString;
  F40: Integer;
  F44: Boolean;
end;
TV00803380 = class(TObject)
  Pad0: array[0..55] of Byte;
  F3C: AnsiString;
  Pad1: array[0..3] of Byte;
  F44: Boolean;
  procedure dep_00803210(P0: Integer);
  procedure dep_00803150(P0: Integer);
  procedure dep_0080323C(P0: Integer);
  procedure sub_00803380(A: TW00803380_0);
end;
TC00801DBC = class(TW00803380_0) end;
implementation
procedure TV00803380.dep_00803210(P0: Integer);
begin end;
procedure TV00803380.dep_00803150(P0: Integer);
begin end;
procedure TV00803380.dep_0080323C(P0: Integer);
begin end;
procedure TV00803380.sub_00803380(A: TW00803380_0);
begin
  if not (A is TC00801DBC) then Exit;
with TW00803380_0(A) do begin
  dep_00803210(F34);
  dep_00803150(F38);
  Self.F3C := F3C;
  dep_0080323C(F40);
  Self.F44 := F44;
end;
end;
end.
