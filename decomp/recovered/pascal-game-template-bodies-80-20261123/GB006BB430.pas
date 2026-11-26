//6BB430 156 _Unit394.sub_006BB430 sub_006BB430
unit GB006BB430;
interface
type
TOb = class(TObject) end;
T4C = class(TObject) end;
TR = class(TObject)
  Pad0: array[0..$4C-$4-1] of Byte;
  F4C: T4C;
end;
TQ = class(TObject) end;
function dep_00705944: TR;
function dep_007102A4(P: T4C): TQ;
function dep_00836294(Q: TQ; N: Integer): TOb;
procedure dep_008364D0(O: TOb; A, B: Boolean; S: Single);
procedure sub_006BB430(R1, R2, R3: Integer; A1: Single; A2: Integer; A3: Single; A4: TOb);
implementation
function dep_00705944: TR; begin Result := nil; end;
function dep_007102A4(P: T4C): TQ; begin Result := nil; end;
function dep_00836294(Q: TQ; N: Integer): TOb; begin Result := nil; end;
procedure dep_008364D0(O: TOb; A, B: Boolean; S: Single); begin end;
procedure sub_006BB430(R1, R2, R3: Integer; A1: Single; A2: Integer; A3: Single; A4: TOb);
var V: Single; O: TOb;
begin
  if dep_00705944.F4C <> nil then
  begin
    O := A4;
    if O <> nil then
    begin
      V := A3;
      if V > 0 then
        dep_008364D0(O, True, True, V)
      else
        dep_008364D0(O, True, False, 0);
    end;
    O := dep_00836294(dep_007102A4(dep_00705944.F4C), A2);
    if O <> nil then
    begin
      V := A1;
      if V > 0 then
        dep_008364D0(O, False, True, V)
      else
        dep_008364D0(O, False, False, 0);
    end;
  end;
end;
end.
