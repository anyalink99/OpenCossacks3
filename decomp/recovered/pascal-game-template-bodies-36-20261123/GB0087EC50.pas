unit GB0087EC50;
interface
type
TW0087EC50_0 = class;
TV0087EC50 = class;
TW0087EC50_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV0087EC50 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Integer;
  procedure sub_0087EC50(A: TW0087EC50_0; B: Integer);
end;
implementation
function TW0087EC50_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV0087EC50.sub_0087EC50(A: TW0087EC50_0; B: Integer);
begin
  if not A.dep_0040BE30('TargetObject') then Exit;
  F18 := B;
end;
end.
