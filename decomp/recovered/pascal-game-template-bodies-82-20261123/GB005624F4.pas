unit GB005624F4;
interface
type
TVec3 = record X, Y, Z: Single; end;
TI = class(TObject)
  procedure dep_00560F80(A: Integer; var Mn: TVec3; var Mx: TVec3);
end;
TIArr = array[0..0] of TI;
PIArr = ^TIArr;
TL = class(TObject)
  F4: Integer;
  F8: PIArr;
  FC: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TL;
  procedure sub_005624F4(A: Integer; var Mn: TVec3; var Mx: TVec3);
end;
procedure dep_004A2188(var V: TVec3; X, Y, Z: Single);
implementation
procedure TI.dep_00560F80(A: Integer; var Mn: TVec3; var Mx: TVec3); begin end;
procedure dep_004A2188(var V: TVec3; X, Y, Z: Single); begin end;
procedure TX.sub_005624F4(A: Integer; var Mn: TVec3; var Mx: TVec3);
begin
  if FC.FC > 0 then
    FC.F8^[0].dep_00560F80(A, Mn, Mx)
  else begin
    dep_004A2188(Mn, -0.5, -0.5, -0.5);
    dep_004A2188(Mx, 0.5, 0.5, 0.5);
  end;
end;
end.
