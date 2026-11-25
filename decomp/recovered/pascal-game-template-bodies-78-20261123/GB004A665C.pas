unit GB004A665C;
interface
var dep_008F4BE0: Single;
procedure dep_004A6634(var A: Single; var B: Single; T: Single);
procedure sub_004A665C(var A: array of Single; var B: array of Single; X, Y: Single);
implementation
procedure dep_004A6634(var A: Single; var B: Single; T: Single); begin end;
procedure sub_004A665C(var A: array of Single; var B: array of Single; X, Y: Single);
var I: Integer; L, C1, C2: Single;
begin
  Y := Y + 1E-5;
  if High(A) > 0 then
    L := (Y - X) * dep_008F4BE0 / (High(A) - Low(A))
  else
    L := 0;
  if High(A) - Low(A) < 1000 then begin
    C1 := Sqr(Sin(L * 0.5)) * 2;
    C2 := Sin(L);
    dep_004A6634(A[0], B[0], X);
    for I := 0 to High(A) - 1 do begin
      B[I + 1] := B[I] - C1 * B[I] - C2 * A[I];
      A[I + 1] := A[I] - C1 * A[I] + C2 * B[I];
    end;
  end else
    for I := 0 to High(A) do
      dep_004A6634(A[I], B[I], (I - Low(A)) * L + X);
end;
end.
