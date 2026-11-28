unit GB0043A844;
interface
function dep_0043A6A8(A, B: Pointer): Integer;
function Add(A, B: Pointer): Integer;
implementation
function dep_0043A6A8(A, B: Pointer): Integer; begin Result := 0; end;
function Add(A, B: Pointer): Integer;
begin
  Result := dep_0043A6A8(A, B);
end;
end.
