unit GB005624AC;
interface
type
TVec3 = record X, Y, Z: Single; end;
TI = class(TObject)
  procedure dep_00560F50(var A, B: TVec3);
end;
TIArr = array[0..1023] of TI;
TL = class(TObject)
  Pad0: array[0..8-5] of Byte;
  F8: ^TIArr;
  FC: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TL;
  procedure sub_005624AC(var A, B: TVec3);
end;
procedure dep_004A2188(var V: TVec3; X, Y, Z: Single);
implementation
procedure TI.dep_00560F50(var A, B: TVec3); begin end;
procedure dep_004A2188(var V: TVec3; X, Y, Z: Single); begin end;
procedure TX.sub_005624AC(var A, B: TVec3);
begin
  if FC.FC > 0 then
    FC.F8^[0].dep_00560F50(A, B)
  else begin
    dep_004A2188(A, -0.5, -0.5, -0.5);
    dep_004A2188(B, 0.5, 0.5, 0.5);
  end;
end;
end.
