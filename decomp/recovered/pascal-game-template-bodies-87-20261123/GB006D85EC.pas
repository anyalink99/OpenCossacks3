unit GB006D85EC;
interface
type
TP = class(TObject)
  Pad0: array[0..$60-5] of Byte;
  F60: Byte;
  Pad1: array[0..$102-$61-1] of Byte;
  F102: Boolean;
end;
TY = class(TObject)
  procedure dep_005D9E4C(A: Integer; B: Integer);
end;
TX = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TY;
  F14: Integer;
  F18: Boolean;
  function dep_004CC5C8: Integer;
  procedure sub_006D85EC(Q: Integer; P: TP);
end;
implementation
procedure TY.dep_005D9E4C(A: Integer; B: Integer); begin end;
function TX.dep_004CC5C8: Integer; begin Result := 0; end;
procedure TX.sub_006D85EC(Q: Integer; P: TP);
begin
  if not P.F102 and (P.F60 <> 2) and F18 and (F10 <> nil) then
    F10.dep_005D9E4C(dep_004CC5C8, F14);
end;
end.
