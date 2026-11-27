unit GB004AF500;
interface
type
TSingleArray = array[0..$FFFFFF] of Single;
PSingleArray = ^TSingleArray;
function sub_004AF500(D: PSingleArray; N: Integer): PSingleArray;
implementation
function sub_004AF500(D: PSingleArray; N: Integer): PSingleArray;
var C, A, B: PSingleArray; K, I, J, M, L: Integer;
begin
  K := 0;
  L := N - 1;
  M := L;
  GetMem(A, N * SizeOf(Single));
  GetMem(B, L * SizeOf(Single));
  try
    A[K] := 1.4142135;
    B[K] := 0.7071068;
    for I := K + 1 to M - 1 do
    begin
      A[I] := Sqrt(4 - B[I - 1] * B[I - 1]);
      B[I] := 1 / A[I];
    end;
    A[M] := Sqrt(2 - B[M - 1] * B[M - 1]);
    GetMem(C, N * SizeOf(Single));
    try
      C[K] := D[K] / A[K];
      for J := K + 1 to M do
        C[J] := (D[J] - C[J - 1] * B[J - 1]) / A[J];
      GetMem(Result, N * SizeOf(Single));
      Result[M] := C[M] / A[M];
      for J := M - 1 downto K do
        Result[J] := (C[J] - Result[J + 1] * B[J]) / A[J];
    finally
      FreeMem(C);
    end;
  finally
    FreeMem(A);
    FreeMem(B);
  end;
end;
end.
