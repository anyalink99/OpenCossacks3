unit GB0081F038;
interface
type
TR = record A, B, C, D: Integer; end;
function dep_0081F8C4(P: Pointer): TR;
function dep_0081FA30(P: Pointer): Single;
function dep_0081FA54(P: Pointer): Single;
function dep_0081F8A4(P: Pointer): Single;
procedure dep_0050FF64(const R: TR; A, B, C: Single);
procedure sub_0081F038(A, B: Pointer);
implementation
function dep_0081F8C4(P: Pointer): TR; begin end;
function dep_0081FA30(P: Pointer): Single; begin Result := 0; end;
function dep_0081FA54(P: Pointer): Single; begin Result := 0; end;
function dep_0081F8A4(P: Pointer): Single; begin Result := 0; end;
procedure dep_0050FF64(const R: TR; A, B, C: Single); begin end;
procedure sub_0081F038(A, B: Pointer);
begin
  dep_0050FF64(dep_0081F8C4(B), dep_0081FA30(A), dep_0081FA54(A), dep_0081F8A4(A));
end;
end.
