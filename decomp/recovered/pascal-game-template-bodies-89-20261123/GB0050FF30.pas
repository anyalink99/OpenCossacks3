unit GB0050FF30;
interface
type
TR = record X0, Y0, X1, Y1: Single; end;
function sub_0050FF30(const A, B: TR): Boolean;
implementation
function sub_0050FF30(const A, B: TR): Boolean;
begin
  Result := (A.X0 <= B.X1) and (A.Y0 <= B.Y1) and (B.X0 <= A.X1) and (B.Y0 <= A.Y1);
end;
end.
