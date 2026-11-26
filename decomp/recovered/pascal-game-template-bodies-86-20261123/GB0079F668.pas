unit GB0079F668;
interface
type
TVec3 = record X, Y, Z: Single; end;
TX = class(TObject)
  function dep_0079BE00(A: Integer): Integer;
  procedure dep_0079CAD8(P: Pointer; const V: TVec3; A, B: Integer; S: Single);
  procedure sub_0079F668(P1: Pointer; const P2: TVec3; A1: Single);
end;
procedure dep_004A35D4(var V: TVec3; S: Single);
implementation
function TX.dep_0079BE00(A: Integer): Integer; begin Result := 0; end;
procedure TX.dep_0079CAD8(P: Pointer; const V: TVec3; A, B: Integer; S: Single); begin end;
procedure dep_004A35D4(var V: TVec3; S: Single); begin end;
procedure TX.sub_0079F668(P1: Pointer; const P2: TVec3; A1: Single);
var L: Integer; V: TVec3; N, M: Integer;
begin
  V := P2;
  N := dep_0079BE00(1);
  if N > 0 then begin
    L := 0;
    M := (N - 1) div 2 + (N - 1) mod 2 - 1;
    dep_004A35D4(V, -1);
    dep_0079CAD8(P1, V, L, M, A1 / 2);
    L := M + 1;
    M := N - 1;
    dep_004A35D4(V, -1);
    dep_0079CAD8(P1, V, L, M, A1 / 2);
  end;
end;
end.
