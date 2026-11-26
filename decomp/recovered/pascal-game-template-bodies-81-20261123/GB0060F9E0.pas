unit GB0060F9E0;
//sym sub_0060F9E0
interface
procedure sub_0060F9E0(P1, P2, X0, Y0, X1, Y1, X2, Y2, X3, Y3, X4, Y4, X5, Y5: Single); stdcall;
procedure dep_004A6EF0(const A: array of Single; const B: array of Single; Q1, Q2: Single);
implementation
procedure dep_004A6EF0(const A: array of Single; const B: array of Single; Q1, Q2: Single); begin end;
procedure sub_0060F9E0(P1, P2, X0, Y0, X1, Y1, X2, Y2, X3, Y3, X4, Y4, X5, Y5: Single); stdcall;
var A, B: array[0..5] of Single;
begin
  A[0] := X0; B[0] := Y0;
  A[1] := X1; B[1] := Y1;
  A[2] := X2; B[2] := Y2;
  A[3] := X3; B[3] := Y3;
  A[4] := X4; B[4] := Y4;
  A[5] := X5; B[5] := Y5;
  dep_004A6EF0(A, B, P1, P2);
end;
end.
