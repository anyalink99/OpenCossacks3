unit GB007CC638;
//sym TX.sub_007CC638
interface
type
TVec3 = record X, Y, Z: Single; end;
TP = class(TObject)
  function dep_00890D28: TVec3;
end;
TX = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TP;
  function dep_007CC45C: TVec3;
  function sub_007CC638(P: TX): Byte;
end;
function dep_004A2504(const A, B: TVec3): TVec3;
function dep_004A2A60(const A, B: TVec3): TVec3;
implementation
function TP.dep_00890D28: TVec3; begin end;
function TX.dep_007CC45C: TVec3; begin end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
function dep_004A2A60(const A, B: TVec3): TVec3; begin end;
function TX.sub_007CC638(P: TX): Byte;
var D, A, E: TVec3;
begin
  Result := 0;
  if P <> nil then begin
    A := dep_007CC45C;
    D := dep_004A2504(P.F44.dep_00890D28, F44.dep_00890D28);
    A.Y := 0;
    D.Y := 0;
    E := dep_004A2A60(A, D);
    if E.Y > 0 then Result := 2 else Result := 1;
  end;
end;
end.
