unit GC00504308;
interface
type
TAffineVector = record X, Y, Z: Single; end;
TVector = array[0..3] of Single;
TProcI00504308 = procedure(A: Integer); stdcall;
TProcII00504308 = procedure(A, B: Integer); stdcall;
TProcIP00504308 = procedure(A: Integer; P: Pointer); stdcall;
TProc000504308 = procedure; stdcall;
TProcP00504308 = procedure(P: Pointer); stdcall;
TProc400504308 = procedure(A, B, C: Integer; D: Pointer); stdcall;
var
  dep_00902464: TProc400504308;
  dep_008F4A98: TAffineVector;
  dep_008F4A68: TAffineVector;
  dep_008F4B04: TVector;
  dep_00902174: TProcI00504308;
  dep_009021C4: TProcIP00504308;
  dep_009021E4: TProcIP00504308;
  dep_00901B84: Boolean;
  dep_009029A0: TProcII00504308;
  dep_009029A4: TProc000504308;
  dep_00902E0C: TProcP00504308;
implementation
end.
