unit GC0056DEC4pv;
interface
type
  TVec3 = array[0..2] of Single;
  TFIsEn = function(B: Pointer): Boolean; stdcall;
  TFSet = procedure(B: Pointer; const A, C: TVec3); stdcall;
  TFSet2 = procedure(B: Pointer; I: Integer); stdcall;
var
  dep_009031BC: TFSet2;
  dep_009031E4: TFSet;
  dep_009031EC: TFIsEn;
implementation
end.
