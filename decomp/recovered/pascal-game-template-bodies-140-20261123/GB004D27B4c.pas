unit GB004D27B4c;
interface
{$A1}
type
TWS = set of 0..15;
TX = class(TObject)
  Pad: array[4..$122] of Byte;
  F123: TWS;
  procedure dep_004D2938;
  procedure SetContextOptions(Value: TWS);
end;
implementation
procedure TX.dep_004D2938; begin end;
procedure TX.SetContextOptions(Value: TWS);
begin
  if F123 <> Value then
  begin
    F123 := Value;
    dep_004D2938;
  end;
end;
end.
