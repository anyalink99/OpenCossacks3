unit GB007F0048W1;
interface
type
TW007F0048_0 = class;
TV007F0048 = class;
TW007F0048_0 = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: Integer;
  F38: Integer;
  F3C: AnsiString;
  F40: Integer;
  Pad1: array[0..3] of Byte;
  F48: Integer;
  F4C: Integer;
  F50: Integer;
  F54: Integer;
  F58: Integer;
  F5C: Integer;
  F60: Integer;
  F64: Integer;
  F68: Byte;
  Pad2: array[0..2] of Byte;
  F6C: Integer;
  F70: Boolean;
end;
TV007F0048 = class(TObject)
  Pad0: array[0..55] of Byte;
  F3C: AnsiString;
  Pad1: array[0..7] of Byte;
  F48: Integer;
  F4C: Integer;
  F50: Integer;
  F54: Integer;
  F58: Integer;
  F5C: Integer;
  F60: Integer;
  F64: Integer;
  F68: Byte;
  Pad2: array[0..6] of Byte;
  F70: Boolean;
  procedure dep_007EFE0C(P0: Integer);
  procedure dep_007EFCC0(P0: Integer);
  procedure dep_007EFE38(P0: Integer);
  procedure dep_007EFEC8(P0: Integer);
  procedure sub_007F0048(A: TW007F0048_0);
end;
TC007EC8C4 = class(TW007F0048_0) end;
implementation
procedure TV007F0048.dep_007EFE0C(P0: Integer);
begin end;
procedure TV007F0048.dep_007EFCC0(P0: Integer);
begin end;
procedure TV007F0048.dep_007EFE38(P0: Integer);
begin end;
procedure TV007F0048.dep_007EFEC8(P0: Integer);
begin end;
procedure TV007F0048.sub_007F0048(A: TW007F0048_0);
begin
  if not (A is TC007EC8C4) then Exit;
with TW007F0048_0(A) do begin
  dep_007EFE0C(F34);
  dep_007EFCC0(F38);
  Self.F3C := F3C;
  dep_007EFE38(F40);
  Self.F48 := F48;
  Self.F4C := F4C;
  Self.F50 := F50;
  Self.F54 := F54;
  Self.F58 := F58;
  Self.F5C := F5C;
  Self.F60 := F60;
  Self.F64 := F64;
  Self.F68 := F68;
  dep_007EFEC8(F6C);
  Self.F70 := F70;
end;
end;
end.
