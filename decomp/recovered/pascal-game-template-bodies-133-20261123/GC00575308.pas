unit GC00575308;
interface
type
TVec4 = packed object
  X, Y, Z, W: Single;
  procedure dep_004A229C(const V: Pointer);
end;
TGLv = procedure(P: Pointer); stdcall;
var dep_008F4AD4: TVec4; dep_00902E0C: TGLv;
implementation
procedure TVec4.dep_004A229C(const V: Pointer); begin end;
end.
