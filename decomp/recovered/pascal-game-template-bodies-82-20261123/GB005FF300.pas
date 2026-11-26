unit GB005FF300;
interface
type
TVec3 = record X, Y, Z: Single; end;
TM = class(TObject)
  Pad0: array[0..$124-5] of Byte;
  F124: TVec3;
end;
TA = class(TObject)
  function dep_00710280: TM;
end;
TOb = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TA;
end;
function dep_00705944: TOb;
function dep_004A2188(X: Single; Y: Single; Z: Single): TVec3;
procedure sub_005FF300(X: Single; Y: Single; Z: Single); stdcall;
implementation
function TA.dep_00710280: TM; begin Result := nil; end;
function dep_00705944: TOb; begin Result := nil; end;
function dep_004A2188(X: Single; Y: Single; Z: Single): TVec3; begin end;
procedure sub_005FF300(X: Single; Y: Single; Z: Single); stdcall;
var V: TVec3;
begin
  V := dep_004A2188(X, Y, Z);
  dep_00705944.F4C.dep_00710280.F124 := V;
end;
end.
