unit GB00573D38;
interface
type
TV00573D38 = class;
TV00573D38 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Integer;
  function dep_00425DDC: Integer;
  function dep_00573DB0: AnsiString;
  function dep_00573D24(P0: Integer): Integer;
  procedure sub_00573D38(A: Integer; B: Integer);
end;
procedure dep_00573B98(P0: Integer; const P1: AnsiString);
implementation
function TV00573D38.dep_00425DDC: Integer;
begin Result := 0; end;
function TV00573D38.dep_00573DB0: AnsiString;
begin Result := ''; end;
function TV00573D38.dep_00573D24(P0: Integer): Integer;
begin Result := 0; end;
procedure dep_00573B98(P0: Integer; const P1: AnsiString);
begin end;
procedure TV00573D38.sub_00573D38(A: Integer; B: Integer);
var L0: Integer; I1: Integer;
begin
  if A <> F18 then begin
F18 := A;
end;
  L0 := dep_00425DDC;
  for I1 := 0 to (L0 - 1) do begin
dep_00573B98(dep_00573D24(I1), dep_00573DB0);
end;
end;
end.
