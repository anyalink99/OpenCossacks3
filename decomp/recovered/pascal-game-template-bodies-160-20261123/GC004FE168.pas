unit GC004FE168;
interface
type
TAffineVector = record X, Y, Z: Single; end;
TVector = array[0..3] of Single;
TProcI004FE168 = procedure(A: Integer); stdcall;
TProcII004FE168 = procedure(A, B: Integer); stdcall;
TProcIP004FE168 = procedure(A: Integer; P: Pointer); stdcall;
TProc0004FE168 = procedure; stdcall;
TProcP004FE168 = procedure(P: Pointer); stdcall;
TProc4004FE168 = procedure(A, B, C, D: Integer); stdcall;
var
  dep_00902464: TProc4004FE168;
  dep_008F4A98: TAffineVector;
  dep_008F4A68: TAffineVector;
  dep_008F4B04: TVector;
  dep_00902174: TProcI004FE168;
  dep_009021C4: TProcIP004FE168;
  dep_009021E4: TProcIP004FE168;
  dep_00901B84: Boolean;
  dep_009029A0: TProcII004FE168;
  dep_009029A4: TProc0004FE168;
  dep_00902E0C: TProcP004FE168;
implementation
end.
