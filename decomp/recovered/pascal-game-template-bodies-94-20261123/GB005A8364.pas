unit GB005A8364;
interface
type
TX = class(TObject)
  Pad0: array[0..$A8-5] of Byte;
  FA8: Integer;
  FAC: Integer;
  Pad1: array[0..$290-$B0-1] of Byte;
  F290: Boolean;
  Pad2: array[0..2] of Byte;
  F294: Single;
  function dep_005A8C14: Single;
  procedure dep_005A8C70(V: Single);
  procedure dep_0086C8DC(var D: Double);
  procedure sub_005A8364(var D: Double);
end;
implementation
function TX.dep_005A8C14: Single; begin Result := 0; end;
procedure TX.dep_005A8C70(V: Single); begin end;
procedure TX.dep_0086C8DC(var D: Double); begin end;
procedure TX.sub_005A8364(var D: Double);
begin
  if F290 then begin
    if FA8 > 0 then
      dep_005A8C70(dep_005A8C14 + F294 * D / FA8);
  end else if FAC > 0 then
    dep_005A8C70(dep_005A8C14 + F294 * D / FAC);
  dep_0086C8DC(D);
end;
end.
