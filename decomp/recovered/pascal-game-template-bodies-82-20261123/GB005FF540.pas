unit GB005FF540;
interface
type
TV4 = record X, Y, Z, W: Single; end;
TM = class(TObject)
  function dep_004CA428: TV4;
end;
TA = class(TObject)
  function dep_00710280: TM;
end;
TOb = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TA;
end;
function dep_00705944: TOb;
procedure sub_005FF540(var A: Single; var B: Single; var C: Single); stdcall;
implementation
function TM.dep_004CA428: TV4; begin end;
function TA.dep_00710280: TM; begin Result := nil; end;
function dep_00705944: TOb; begin Result := nil; end;
procedure sub_005FF540(var A: Single; var B: Single; var C: Single); stdcall;
var M: TM;
begin
  M := dep_00705944.F4C.dep_00710280;
  A := M.dep_004CA428.X;
  B := M.dep_004CA428.Y;
  C := M.dep_004CA428.Z;
end;
end.
