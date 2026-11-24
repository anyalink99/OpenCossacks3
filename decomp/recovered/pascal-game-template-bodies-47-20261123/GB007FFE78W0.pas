unit GB007FFE78W0;
interface
type
TW007FFE78_0 = class;
TV007FFE78 = class;
TW007FFE78_0 = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: Integer;
  F38: Integer;
  F3C: AnsiString;
end;
TV007FFE78 = class(TObject)
  Pad0: array[0..55] of Byte;
  F3C: AnsiString;
  procedure dep_007FFD60(P0: Integer);
  procedure dep_007FFCC4(P0: Integer);
  procedure sub_007FFE78(A: TW007FFE78_0);
end;
TC007FEA4C = class(TW007FFE78_0) end;
implementation
procedure TV007FFE78.dep_007FFD60(P0: Integer);
begin end;
procedure TV007FFE78.dep_007FFCC4(P0: Integer);
begin end;
procedure TV007FFE78.sub_007FFE78(A: TW007FFE78_0);
begin
  if not (A is TC007FEA4C) then Exit;
with TW007FFE78_0(A) do begin
  dep_007FFD60(F34);
  dep_007FFCC4(F38);
  Self.F3C := F3C;
end;
end;
end.
