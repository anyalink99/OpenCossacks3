unit GB00834674;
interface
type
TV00834674 = class;
TV00834674 = class(TObject)
  Pad0: array[0..161] of Byte;
  FA6: Byte;
  function dep_004C9D90: Integer;
  function dep_004C9D70(P0: Integer): Integer;
  procedure sub_00834674(A: Byte);
end;
var dep_00832BEC: TClass;
function dep_0040470C(P0: Integer; P1: TClass): Boolean;
procedure dep_00833DA8(P0: Integer; P1: Byte);
implementation
function TV00834674.dep_004C9D90: Integer;
begin Result := 0; end;
function TV00834674.dep_004C9D70(P0: Integer): Integer;
begin Result := 0; end;
function dep_0040470C(P0: Integer; P1: TClass): Boolean;
begin Result := False; end;
procedure dep_00833DA8(P0: Integer; P1: Byte);
begin end;
procedure TV00834674.sub_00834674(A: Byte);
var L0: Integer; I1: Integer;
begin
  FA6 := A;
  L0 := dep_004C9D90;
  for I1 := 0 to (L0 - 1) do begin
if dep_0040470C(dep_004C9D70(I1), dep_00832BEC) then begin
dep_00833DA8(dep_004C9D70(I1), FA6);
end;
end;
end;
end.
