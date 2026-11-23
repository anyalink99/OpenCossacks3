unit GB0083456C;
interface
type
TV0083456C = class;
TV0083456C = class(TObject)
  Pad0: array[0..155] of Byte;
  FA0: Integer;
  function dep_004C9D90: Integer;
  function dep_004C9D70(P0: Integer): Integer;
  procedure sub_0083456C(A: Integer);
end;
var dep_00832BEC: TClass;
function dep_0040470C(P0: Integer; P1: TClass): Boolean;
procedure dep_00833A58(P0: Integer; P1: Integer);
implementation
function TV0083456C.dep_004C9D90: Integer;
begin Result := 0; end;
function TV0083456C.dep_004C9D70(P0: Integer): Integer;
begin Result := 0; end;
function dep_0040470C(P0: Integer; P1: TClass): Boolean;
begin Result := False; end;
procedure dep_00833A58(P0: Integer; P1: Integer);
begin end;
procedure TV0083456C.sub_0083456C(A: Integer);
var L0: Integer; I1: Integer;
begin
  FA0 := A;
  L0 := dep_004C9D90;
  for I1 := 0 to (L0 - 1) do begin
if dep_0040470C(dep_004C9D70(I1), dep_00832BEC) then begin
dep_00833A58(dep_004C9D70(I1), FA0);
end;
end;
end;
end.
