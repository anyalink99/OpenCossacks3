unit GB0061F004;
interface
type
TW0061F004_0 = class;
TV0061F004 = class;
TW0061F004_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV0061F004 = class(TObject)
  Pad0: array[0..83] of Byte;
  F58: Integer;
  procedure sub_0061F004(A: TW0061F004_0; B: Integer; S0: Integer);
end;
implementation
function TW0061F004_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV0061F004.sub_0061F004(A: TW0061F004_0; B: Integer; S0: Integer);
begin
  if not A.dep_0040BE30('ReachedEpsilon') then Exit;
  F58 := S0;
end;
end.
