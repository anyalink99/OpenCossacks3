unit GB0083461C;
interface
type
TV0083461C = class;
TV0083461C = class(TObject)
  Pad0: array[0..160] of Byte;
  FA5: Byte;
  function dep_004C9D90: Integer;
  function dep_004C9D70(P0: Integer): Integer;
  procedure sub_0083461C(A: Byte);
end;
var dep_00832BEC: TClass;
function dep_0040470C(P0: Integer; P1: TClass): Boolean;
procedure dep_00833D50(P0: Integer; P1: Byte);
implementation
function TV0083461C.dep_004C9D90: Integer;
begin Result := 0; end;
function TV0083461C.dep_004C9D70(P0: Integer): Integer;
begin Result := 0; end;
function dep_0040470C(P0: Integer; P1: TClass): Boolean;
begin Result := False; end;
procedure dep_00833D50(P0: Integer; P1: Byte);
begin end;
procedure TV0083461C.sub_0083461C(A: Byte);
var L0: Integer; I1: Integer;
begin
  FA5 := A;
  L0 := dep_004C9D90;
  for I1 := 0 to (L0 - 1) do begin
if dep_0040470C(dep_004C9D70(I1), dep_00832BEC) then begin
dep_00833D50(dep_004C9D70(I1), FA5);
end;
end;
end;
end.
