unit GB0071D94C;
interface
type
TM = class(TObject)
  Pad: array[4..7] of Byte;
  F8: Integer;
end;
TX = class(TObject)
  F4: TM;
  Pad: array[8..$B3] of Byte;
  FB4: array of array of Boolean;
  FB8: array of array of Boolean;
  procedure sub_0071D94C;
end;
implementation
procedure TX.sub_0071D94C;
var I, J: Integer;
begin
  with F4 do
  begin
    SetLength(FB4, F8 * 3 + 3, F8 * 3 + 3);
    for I := 0 to F8 * 3 + 2 do
      for J := 0 to F8 * 3 + 2 do
        FB4[I][J] := False;
    SetLength(FB8, F8 * 3 + 3, F8 * 3 + 3);
    for I := 0 to F8 * 3 + 2 do
      for J := 0 to F8 * 3 + 2 do
        FB8[I][J] := False;
  end;
end;
end.
