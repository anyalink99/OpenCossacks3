unit GB0081EF34;
interface
type
TR = record A, B, C, D: Integer; end;
function dep_0081F8C4(P: Pointer): TR;
function dep_0050FF30(const A, B: TR): Boolean;
function sub_0081EF34(A, B: Pointer): Boolean;
implementation
function dep_0081F8C4(P: Pointer): TR; begin end;
function dep_0050FF30(const A, B: TR): Boolean; begin Result := False; end;
function sub_0081EF34(A, B: Pointer): Boolean;
begin
  Result := dep_0050FF30(dep_0081F8C4(A), dep_0081F8C4(B));
end;
end.
