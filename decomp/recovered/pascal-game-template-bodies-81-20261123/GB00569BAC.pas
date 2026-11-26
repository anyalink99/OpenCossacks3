unit GB00569BAC;
//sym TX.sub_00569BAC
interface
type
TVec3 = record X, Y, Z: Single; end;
PVec3 = ^TVec3;
TM = class(TObject)
  procedure dep_005624AC(var A, B: TVec3);
end;
TA = class(TObject)
  function dep_005658F4(P: Integer): TM;
end;
TX = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: TA;
  FA4: Integer;
  procedure sub_00569BAC(A, B: PVec3);
end;
procedure dep_004A2188(var V: TVec3; X, Y, Z: Single);
implementation
procedure dep_004A2188(var V: TVec3; X, Y, Z: Single); begin end;
procedure TM.dep_005624AC(var A, B: TVec3); begin end;
function TA.dep_005658F4(P: Integer): TM; begin Result := nil; end;
procedure TX.sub_00569BAC(A, B: PVec3);
var L: TA;
begin
  Self := Self; Self := Self; Self := Self; A := A; B := B;
  L := FA0;
  if L <> nil then
    L.dep_005658F4(FA4).dep_005624AC(A^, B^)
  else begin
    dep_004A2188(A^, -0.5, -0.5, -0.5);
    dep_004A2188(B^, 0.5, 0.5, 0.5);
  end;
end;
end.
