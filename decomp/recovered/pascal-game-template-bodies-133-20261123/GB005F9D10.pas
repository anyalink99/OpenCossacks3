unit GB005F9D10;
interface
type
TX = class(TObject)
  F4: Integer;
  procedure Outer;
end;
implementation
procedure TX.Outer;
var Z: Integer;
  function dep_005F9B88(H: Byte; M: Byte): Boolean;
  begin
    Result := (H and M) <> 0;
  end;
  procedure dep_005F9BE0(Key: Byte; Count: Word; Flag: Boolean);
  begin
    Z := Key;
  end;
  procedure dep_005F9CC0(Key: Byte);
  begin
    Z := Key;
  end;
  procedure sub_005F9D10(Code, Count: Word; Flag: Boolean);
  var H: Byte;
  begin
    H := Hi(Code);
    if dep_005F9B88(Byte(Integer(H) * 1), 1) then dep_005F9BE0($10, 1, False);
    if dep_005F9B88(Byte(Integer(H) * 1), 2) then dep_005F9BE0($11, 1, False);
    if dep_005F9B88(Byte(Integer(H) * 1), 4) then dep_005F9BE0($12, 1, False);
    dep_005F9BE0(Code and $FF, Count, Flag);
    if dep_005F9B88(Byte(Integer(H) * 1), 1) then dep_005F9CC0($10);
    if dep_005F9B88(Byte(Integer(H) * 1), 2) then dep_005F9CC0($11);
    if dep_005F9B88(Byte(Integer(H) * 1), 4) then dep_005F9CC0($12);
  end;
begin
  sub_005F9D10(0, 0, False);
end;
end.
