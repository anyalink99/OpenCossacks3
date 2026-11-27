unit GC005022EC;
interface
type
  TVector = array[0..3] of Single;
  TAffineVector = array[0..2] of Single;
  TMatrix = array[0..3] of TVector;
var
  dep_008F4A98: TAffineVector;
  dep_008F4A68: TAffineVector;
  dep_008F4B04: TVector;
  dep_00901B84: Boolean;
  dep_00902464: procedure(Loc, Count: Integer; Transpose: Boolean; P: Pointer); stdcall;
  dep_00902174: procedure(T: Cardinal); stdcall;
  dep_009029A0: procedure(First, Count: Integer); stdcall;
  dep_009029A4: procedure; stdcall;
  dep_00902E0C: procedure(P: Pointer); stdcall;
  dep_009021C4: procedure(T: Cardinal; P: Pointer); stdcall;
  dep_009021E4: procedure(T: Cardinal; P: Pointer); stdcall;
implementation
end.
