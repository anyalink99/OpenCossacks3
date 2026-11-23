unit GB005F1B40;
interface
type
TW005F1B40_0 = class;
TV005F1B40 = class;
TW005F1B40_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV005F1B40 = class(TObject)
  Pad0: array[0..35] of Byte;
  F28: Byte;
  procedure sub_005F1B40(A: TW005F1B40_0; B: Byte);
end;
implementation
function TW005F1B40_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV005F1B40.sub_005F1B40(A: TW005F1B40_0; B: Byte);
begin
  if not A.dep_0040BE30('DampingEnabled') then Exit;
  F28 := B;
end;
end.
