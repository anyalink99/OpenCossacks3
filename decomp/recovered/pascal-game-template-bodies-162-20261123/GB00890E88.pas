unit GB00890E88;
interface
type
TVec3 = record X, Y, Z: Single; end;
TVec4 = record X, Y, Z, W: Single; end;
TP = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TVec4;
  procedure M(var V: TVec3);
end;
procedure dep_004A21A0(var V: TVec3; const S: TVec4);
implementation
procedure dep_004A21A0(var V: TVec3; const S: TVec4); begin end;
procedure TP.M(var V: TVec3);
begin
  dep_004A21A0(V, FC);
end;
end.
