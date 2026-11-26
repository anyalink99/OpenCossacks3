unit GB004A39B0;
//SYM sub_004A39B0
interface
type
TV = record X, Y, Z: Single; end;
function dep_004A399C(const A, B: TV): Single;
function sub_004A39B0(const A, B: TV): Single;
implementation
function dep_004A399C(const A, B: TV): Single; begin Result := 0; end;
function sub_004A39B0(const A, B: TV): Single;
begin
  Result := Sqrt(dep_004A399C(A, B));
end;
end.
