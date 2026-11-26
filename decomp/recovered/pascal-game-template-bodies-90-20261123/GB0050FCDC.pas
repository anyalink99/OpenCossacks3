unit GB0050FCDC;
interface
type TV = record X, Y: Single; end;
function sub_0050FCDC(const A, B: TV): Single;
implementation
function sub_0050FCDC(const A, B: TV): Single;
begin
  Result := A.X * B.X + A.Y * B.Y;
end;
end.
