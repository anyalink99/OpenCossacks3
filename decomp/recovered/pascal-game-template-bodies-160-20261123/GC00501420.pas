unit GC00501420;
interface
type
TVec3 = record X, Y, Z: Single; end;
PVec3 = ^TVec3;
TVec4 = array[0..3] of Single;
var
  dep_00901B84: Boolean;
  dep_009029A0: procedure(first, count: Integer); stdcall;
  dep_009029A4: procedure; stdcall;
  dep_00902174: procedure(target: Cardinal); stdcall;
  dep_009021E4: procedure(target: Cardinal; V: PSingle); stdcall;
  dep_00902E0C: procedure(V: PVec3); stdcall;
  dep_00902464: procedure(location, count: Integer; transpose: Boolean; value: Pointer); stdcall;
  dep_008F4B04: TVec4;
  dep_008F4A98: TVec3;
  dep_008F4A68: TVec3;
implementation
end.
