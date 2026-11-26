unit GB00614578;
interface
type
TVec3 = record X, Y, Z: Single; end;
TEv = procedure(var Y: Single; X, Z: Single) of object;
TOb = class(TObject)
  function dep_004CA538(const V: TVec3): TVec3;
end;
T4 = class(TObject)
  Pad0: array[0..$18-4-1] of Byte;
  F18: TEv;
  function dep_004CC5C8: TOb;
end;
TN = class(TObject)
  F4: TVec3;
  F10: TVec3;
end;
TX = class(TObject)
  F4: T4;
  F8: TVec3;
  F14: TN;
  F18: TN;
  procedure sub_00614578;
end;
function dep_00510528(const A, B: TVec3): TVec3;
implementation
function TOb.dep_004CA538(const V: TVec3): TVec3; begin end;
function T4.dep_004CC5C8: TOb; begin end;
function dep_00510528(const A, B: TVec3): TVec3; begin end;
procedure TX.sub_00614578;
begin
  F14.F10 := F4.dep_004CC5C8.dep_004CA538(F14.F4);
  F4.F18(F14.F10.Y, F14.F10.X, F14.F10.Z);
  F18.F10 := F4.dep_004CC5C8.dep_004CA538(F18.F4);
  F4.F18(F18.F10.Y, F18.F10.X, F18.F10.Z);
  F8 := dep_00510528(F18.F10, F14.F10);
end;
end.
