unit GB00562470a4;
interface
type
TV4 = record X, Y, Z, W: Single; end;
TArr = array[0..0] of Pointer;
TL = class(TObject) F4: Integer; F8: ^TArr; FC: Integer; end;
TX = class(TObject)
  Pad: array[4..$B] of Byte;
  FC: TL;
  procedure sub_00562470(var V: TV4);
end;
procedure dep_00560C3C(P: Pointer; var V: TV4);
procedure dep_004A225C(var V: TV4; X, Y, Z, W: Single);
implementation
procedure dep_00560C3C(P: Pointer; var V: TV4); begin end;
procedure dep_004A225C(var V: TV4; X, Y, Z, W: Single); begin end;
procedure TX.sub_00562470(var V: TV4);
var L: TL; S: TX; DP: Pointer;
begin
  L := FC;
  repeat
  S := Self;
  S := Self;
  DP := @V;
  if L.FC > 0 then
    dep_00560C3C(L.F8^[0], V)
  else
    dep_004A225C(V, 0.5, 0.5, 0.5, 0);
  until True;
end;
end.
