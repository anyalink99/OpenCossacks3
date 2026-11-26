unit GB004FC1B4;
//SYM TX.sub_004FC1B4
interface
type
TS = set of 0..7;
TR = class(TObject) Pad0: array[0..$108-5] of Byte; F108: TS; end;
TA = class(TObject) Pad0: array[0..$64-5] of Byte; F64: TR; end;
TX = class(TObject)
  procedure dep_00504308(P1, P2: Integer; S: Single; A: TA);
  procedure dep_005034D8(P1, P2: Integer; S: Single; A: TA);
  procedure dep_00500B58(P1, P2: Integer; S: Single; A: TA);
  procedure dep_0050057C(P1, P2: Integer; S: Single; A: TA);
  procedure sub_004FC1B4(P1, P2: Integer; S: Single; A: TA);
end;
implementation
procedure TX.dep_00504308(P1, P2: Integer; S: Single; A: TA); begin end;
procedure TX.dep_005034D8(P1, P2: Integer; S: Single; A: TA); begin end;
procedure TX.dep_00500B58(P1, P2: Integer; S: Single; A: TA); begin end;
procedure TX.dep_0050057C(P1, P2: Integer; S: Single; A: TA); begin end;
procedure TX.sub_004FC1B4(P1, P2: Integer; S: Single; A: TA);
begin
  if 1 in A.F64.F108 then begin
    if 0 in A.F64.F108 then
      dep_00504308(P1, P2, S, A)
    else
      dep_005034D8(P1, P2, S, A);
  end else if 0 in A.F64.F108 then
    dep_00500B58(P1, P2, S, A)
  else
    dep_0050057C(P1, P2, S, A);
end;
end.
