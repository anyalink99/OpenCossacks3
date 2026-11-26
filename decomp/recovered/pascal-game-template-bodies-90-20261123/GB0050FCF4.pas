unit GB0050FCF4;
interface
type TV = record X, Y: Single; end;
function dep_0050FCDC(const A, B: TV): Single;
function sub_0050FCF4(const A: TV): Single;
implementation
function dep_0050FCDC(const A, B: TV): Single; begin Result := 0; end;
function sub_0050FCF4(const A: TV): Single;
begin
  Result := dep_0050FCDC(A, A);
end;
end.
