unit GB00883060;
//SYM TX.sub_00883060
interface
type
TVec3 = record X, Y, Z: Single; end;
PVec3 = ^TVec3;
TP = class(TObject)
  function dep_0050FD4C(G: Integer): Boolean;
  procedure dep_004A3308(var V: TVec3);
end;
TX = class(TObject)
  Pad0: array[0..$8C-5] of Byte;
  F8C: TVec3;
  procedure sub_00883060(P: TP);
end;
var
  dep_008FC308: Integer;
  dep_008FC6BC: PVec3;
implementation
function TP.dep_0050FD4C(G: Integer): Boolean; begin Result := False; end;
procedure TP.dep_004A3308(var V: TVec3); begin end;
procedure TX.sub_00883060(P: TP);
var L: TVec3;
begin
  if P.dep_0050FD4C(dep_008FC308) then
    F8C := dep_008FC6BC^
  else begin
    P.dep_004A3308(L);
    F8C := L;
  end;
end;
end.
