unit GB0088A9E4;
interface
type
TW0088A9E4_0 = class;
TV0088A9E4 = class;
TW0088A9E4_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV0088A9E4 = class(TObject)
  Pad0: array[0..79] of Byte;
  F54: Integer;
  procedure sub_0088A9E4(A: TW0088A9E4_0; B: Integer);
end;
implementation
function TW0088A9E4_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV0088A9E4.sub_0088A9E4(A: TW0088A9E4_0; B: Integer);
begin
  if not A.dep_0040BE30('ExpNumbParticles') then Exit;
  F54 := B;
end;
end.
