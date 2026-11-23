unit GB008345C4;
interface
type
TV008345C4 = class;
TV008345C4 = class(TObject)
  Pad0: array[0..159] of Byte;
  FA4: Byte;
  function dep_004C9D90: Integer;
  function dep_004C9D70(P0: Integer): Integer;
  procedure sub_008345C4(A: Byte);
end;
var dep_00832BEC: TClass;
function dep_0040470C(P0: Integer; P1: TClass): Boolean;
procedure dep_00833B50(P0: Integer; P1: Byte);
implementation
function TV008345C4.dep_004C9D90: Integer;
begin Result := 0; end;
function TV008345C4.dep_004C9D70(P0: Integer): Integer;
begin Result := 0; end;
function dep_0040470C(P0: Integer; P1: TClass): Boolean;
begin Result := False; end;
procedure dep_00833B50(P0: Integer; P1: Byte);
begin end;
procedure TV008345C4.sub_008345C4(A: Byte);
var L0: Integer; I1: Integer;
begin
  FA4 := A;
  L0 := dep_004C9D90;
  for I1 := 0 to (L0 - 1) do begin
if dep_0040470C(dep_004C9D70(I1), dep_00832BEC) then begin
dep_00833B50(dep_004C9D70(I1), FA4);
end;
end;
end;
end.
