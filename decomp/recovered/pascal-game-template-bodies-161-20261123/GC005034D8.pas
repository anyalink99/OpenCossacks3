unit GC005034D8;
interface
type
TVec3 = record X, Y, Z: Single; end;
TVector = array[0..3] of Single;
TMatrix = array[0..3] of TVector;
var
  dep_008F4B04: TVector;
  dep_008F4A98: TVec3;
  dep_008F4A68: TVec3;
  dep_00901B84: Boolean;
  dep_00902464: procedure(L, C, T: Integer; V: Pointer); stdcall;
  dep_00902174: procedure(T: Integer); stdcall;
  dep_009029A0: procedure(F, C: Integer); stdcall;
  dep_009029A4: procedure; stdcall;
  dep_00902E0C: procedure(P: Pointer); stdcall;
  dep_009021E4: procedure(T: Integer; P: Pointer); stdcall;
implementation
end.
