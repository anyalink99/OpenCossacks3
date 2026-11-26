unit GB004CA884;
interface
type
TV = record X, Y, Z, W: Single; end;
TM = record A: array[0..15] of Single; end;
TF = class(TObject)
  Pad: array[0..$1C-5] of Byte;
  F1C, F20, F24: Single;
end;
TX = class(TObject)
  Pad: array[0..$50-5] of Byte;
  F50: TF;
  function dep_004CA664: TV;
  function dep_004CA25C: TM;
  function sub_004CA884(P: Pointer): Boolean;
end;
function dep_004A4814(const V: TV; const M: TM): TV;
implementation
function TX.dep_004CA664: TV; begin end;
function TX.dep_004CA25C: TM; begin end;
function dep_004A4814(const V: TV; const M: TM): TV; begin end;
function TX.sub_004CA884(P: Pointer): Boolean;
var L3, L1: TV;
begin
  L1 := dep_004CA664;
  L3 := dep_004A4814(TV(P^), dep_004CA25C);
  Result := (Abs(L3.X * F50.F1C) <= L1.X) and (Abs(L3.Y * F50.F20) <= L1.Y) and (Abs(L3.Z * F50.F24) <= L1.Z);
end;
end.
