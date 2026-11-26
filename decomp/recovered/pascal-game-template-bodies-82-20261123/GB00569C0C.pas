unit GB00569C0C;
interface
type
TVec3 = record X, Y, Z: Single; end;
TI = class(TObject)
  procedure dep_005610D0(var V: TVec3);
end;
TA = class(TObject)
  function dep_00565958(A, B: Integer): TI;
end;
TX = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: TA;
  FA4: Integer;
  FA8: Integer;
  procedure sub_00569C0C(var V: TVec3);
end;
procedure dep_004A2188(var V: TVec3; X, Y, Z: Single);
implementation
procedure TI.dep_005610D0(var V: TVec3); begin end;
function TA.dep_00565958(A, B: Integer): TI; begin Result := nil; end;
procedure dep_004A2188(var V: TVec3; X, Y, Z: Single); begin end;
procedure TX.sub_00569C0C(var V: TVec3);
begin
  if FA0 <> nil then
    FA0.dep_00565958(FA4, FA8).dep_005610D0(V)
  else
    dep_004A2188(V, 0.5, 0.5, 0.5);
end;
end.
