unit GB005FF61C;
interface
type
TVec3 = record X, Y, Z: Single; end;
PVec3 = ^TVec3;
TR = class(TObject)
  procedure dep_007AEAC4(const V: TVec3);
  procedure dep_007A8C3C(B: Boolean);
end;
TB = class(TObject)
  function dep_00710280: TR;
end;
TM = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TB;
end;
function dep_00705944: TM;
function dep_004A2144(X, Y, Z: Single): TVec3;
procedure sub_005FF61C(X, Y, Z: Single); stdcall;
implementation
procedure TR.dep_007AEAC4(const V: TVec3); begin end;
procedure TR.dep_007A8C3C(B: Boolean); begin end;
function TB.dep_00710280: TR; begin Result := nil; end;
function dep_00705944: TM; begin Result := nil; end;
function dep_004A2144(X, Y, Z: Single): TVec3; begin end;
procedure sub_005FF61C(X, Y, Z: Single); stdcall;
begin
  dep_00705944.F4C.dep_00710280.dep_007AEAC4(dep_004A2144(X, Y, Z));
  dep_00705944.F4C.dep_00710280.dep_007A8C3C(True);
end;
end.
