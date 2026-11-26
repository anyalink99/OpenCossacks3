unit GB0079C83C;
interface
type
TVec3 = record X, Y, Z: Single; end;
TX = class(TObject)
  Pad: array[0..$40-4-1] of Byte;
  F40: Single;
  function dep_0079BDC0(A: Integer): Integer;
  function dep_0079BE00(A: Integer): Integer;
  procedure dep_0079CAD8(P: Integer; const V: TVec3; A, B: Integer; C: Single);
  procedure sub_0079C83C(P: Integer; const R: TVec3; A: Integer);
end;
implementation
function TX.dep_0079BDC0(A: Integer): Integer; begin Result := 0; end;
function TX.dep_0079BE00(A: Integer): Integer; begin Result := 0; end;
procedure TX.dep_0079CAD8(P: Integer; const V: TVec3; A, B: Integer; C: Single); begin end;
procedure TX.sub_0079C83C(P: Integer; const R: TVec3; A: Integer);
var N, C: Integer; L: TVec3;
begin
  L := R;
  if dep_0079BDC0(A) > 0 then
  begin
    N := dep_0079BE00(1);
    C := dep_0079BDC0(A) + N - 1;
    dep_0079CAD8(P, L, N, C, F40);
  end;
end;
end.
