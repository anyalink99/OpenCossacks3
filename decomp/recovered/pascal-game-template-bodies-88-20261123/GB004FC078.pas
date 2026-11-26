unit GB004FC078;
interface
type
TF = class(TObject)
  Pad0: array[0..$108-5] of Byte;
  F108: set of 0..7;
end;
TQ = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: TF;
end;
TS = class(TObject)
  Pad0: array[0..$F8-5] of Byte;
  FF8: Integer;
  FFC: Integer;
  F100: Single;
  F104: Boolean;
  procedure dep_00504308(A, B: Integer; C: Single; P: TQ);
  procedure dep_005034D8(A, B: Integer; C: Single; P: TQ);
  procedure dep_00500B58(A, B: Integer; C: Single; P: TQ);
  procedure dep_0050057C(A, B: Integer; C: Single; P: TQ);
  procedure dep_005022EC(A: Integer; P: TQ; C: Integer);
  procedure dep_00501420(A: Integer; P: TQ; C: Integer);
  procedure dep_004FFC78(A: Integer; P: TQ);
  procedure dep_004FF680(A: Integer; P: TQ);
  procedure sub_004FC078(P: TQ);
end;
implementation
procedure TS.dep_00504308(A, B: Integer; C: Single; P: TQ); begin end;
procedure TS.dep_005034D8(A, B: Integer; C: Single; P: TQ); begin end;
procedure TS.dep_00500B58(A, B: Integer; C: Single; P: TQ); begin end;
procedure TS.dep_0050057C(A, B: Integer; C: Single; P: TQ); begin end;
procedure TS.dep_005022EC(A: Integer; P: TQ; C: Integer); begin end;
procedure TS.dep_00501420(A: Integer; P: TQ; C: Integer); begin end;
procedure TS.dep_004FFC78(A: Integer; P: TQ); begin end;
procedure TS.dep_004FF680(A: Integer; P: TQ); begin end;
procedure TS.sub_004FC078(P: TQ);
var A, B: Boolean;
begin
  A := 0 in P.F64.F108;
  B := 1 in P.F64.F108;
  if F104 then begin
    if B then begin
      if A then dep_00504308(FF8, FFC, F100, P)
      else dep_005034D8(FF8, FFC, F100, P);
    end else if A then dep_00500B58(FF8, FFC, F100, P)
    else dep_0050057C(FF8, FFC, F100, P);
    Exit;
  end;
  if B then begin
    if A then dep_005022EC(FF8, P, 0)
    else dep_00501420(FF8, P, 0);
  end else if A then dep_004FFC78(FF8, P)
  else dep_004FF680(FF8, P);
end;
end.
