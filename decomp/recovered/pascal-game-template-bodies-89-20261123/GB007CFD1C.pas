unit GB007CFD1C;
interface
type
TVec3 = record X, Y, Z: Single; end;
T44 = class(TObject)
  procedure dep_00890D00(const V: TVec3);
end;
TX = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: T44;
  Pad1: array[0..$15C-$48-1] of Byte;
  F15C: Boolean;
  procedure sub_007CFD1C(V: TVec3);
end;
implementation
procedure T44.dep_00890D00(const V: TVec3); begin end;
procedure TX.sub_007CFD1C(V: TVec3);
begin
  F15C := True;
  F44.dep_00890D00(V);
  F15C := False;
end;
end.
