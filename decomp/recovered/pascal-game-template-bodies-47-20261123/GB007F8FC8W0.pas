unit GB007F8FC8W0;
interface
type
TW007F8FC8_0 = class;
TV007F8FC8 = class;
TW007F8FC8_0 = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: Integer;
  F38: Integer;
  F3C: AnsiString;
  F40: Integer;
  Pad1: array[0..3] of Byte;
  F48: Integer;
  F4C: Integer;
  F50: Byte;
end;
TV007F8FC8 = class(TObject)
  Pad0: array[0..55] of Byte;
  F3C: AnsiString;
  Pad1: array[0..7] of Byte;
  F48: Integer;
  F4C: Integer;
  F50: Byte;
  procedure dep_007F8E50(P0: Integer);
  procedure dep_007F8D7C(P0: Integer);
  procedure dep_007F8E7C(P0: Integer);
  procedure sub_007F8FC8(A: TW007F8FC8_0);
end;
TC007F8858 = class(TW007F8FC8_0) end;
implementation
procedure TV007F8FC8.dep_007F8E50(P0: Integer);
begin end;
procedure TV007F8FC8.dep_007F8D7C(P0: Integer);
begin end;
procedure TV007F8FC8.dep_007F8E7C(P0: Integer);
begin end;
procedure TV007F8FC8.sub_007F8FC8(A: TW007F8FC8_0);
begin
  if not (A is TC007F8858) then Exit;
with TW007F8FC8_0(A) do begin
  dep_007F8E50(F34);
  dep_007F8D7C(F38);
  Self.F3C := F3C;
  dep_007F8E7C(F40);
  Self.F48 := F48;
  Self.F4C := F4C;
  Self.F50 := F50;
end;
end;
end.
