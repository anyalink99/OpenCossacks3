unit GB00569BAC_R2a;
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
  procedure sub_00569BAC(var AMin, AMax: TVec3);
end;
procedure dep_004A2188(var V: TVec3; X, Y, Z: Single);
implementation
procedure dep_004A2188(var V: TVec3; X, Y, Z: Single); begin end;
procedure TM.dep_005624AC(var A, B: TVec3); begin end;
function TA.dep_005658F4(P: Integer): TM; begin Result := nil; end;
procedure TX.sub_00569BAC(var AMin, AMax: TVec3);
begin
  if Assigned(FA0) then
    FA0.dep_005658F4(FA4).dep_005624AC(AMin, AMax)
  else begin
    dep_004A2188(AMin, -0.5, -0.5, -0.5);
    dep_004A2188(AMax, 0.5, 0.5, 0.5);
  end;
end;
end.
