unit GC005D1DF0;
interface
type
TBind = procedure(Target, Id: Cardinal); stdcall;
TBlit = procedure(A, B, C, D, E, F, G, H: Integer; Mask, Filter: Cardinal); stdcall;
var
  dep_00902BDC: TBind;
  dep_00902C0C: TBlit;
implementation
end.
