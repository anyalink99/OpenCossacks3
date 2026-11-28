unit GB0087F2C8;
interface
type
TC = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18, F1C, F20, F24: Single;
end;
TFX = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TC;
  F34: TC;
  F38: TC;
  procedure GetColor(const Name: AnsiString; var R, G, B, A: Single);
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
implementation
function dep_0040BE30(const S1, S2: AnsiString): Boolean; begin Result := False; end;
procedure TFX.GetColor(const Name: AnsiString; var R, G, B, A: Single);
begin
  if dep_0040BE30(Name, 'InnerColor') then
  begin
    R := F30.F18;
    G := F30.F1C;
    B := F30.F20;
    A := F30.F24;
  end
  else if dep_0040BE30(Name, 'OuterColor') then
  begin
    R := F34.F18;
    G := F34.F1C;
    B := F34.F20;
    A := F34.F24;
  end
  else if dep_0040BE30(Name, 'CoreColor') then
  begin
    R := F38.F18;
    G := F38.F1C;
    B := F38.F20;
    A := F38.F24;
  end
  else
  begin
    R := 0;
    G := 0;
    B := 0;
    A := 0;
  end;
end;
end.
