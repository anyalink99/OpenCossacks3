unit GB0079C6B8;
interface
type
TVec3 = record X, Y, Z: Single; end;
TX = class(TObject)
  Pad0: array[0..$40-$4-1] of Byte;
  F40: Single;
  function dep_0079BDC0(A: Integer): Integer;
  function dep_0079BE00(A: Integer): Integer;
  procedure dep_0079C8A4(A, B: Integer);
  procedure dep_0079CAD8(P: Integer; const V: TVec3; A, B: Integer; S: Single);
  procedure sub_0079C6B8(P1, P2: Integer; const A1: TVec3; A2: Integer);
end;
procedure dep_004A35D4(var V: TVec3; S: Single);
implementation
function TX.dep_0079BDC0(A: Integer): Integer; begin end;
function TX.dep_0079BE00(A: Integer): Integer; begin end;
procedure TX.dep_0079C8A4(A, B: Integer); begin end;
procedure TX.dep_0079CAD8(P: Integer; const V: TVec3; A, B: Integer; S: Single); begin end;
procedure dep_004A35D4(var V: TVec3; S: Single); begin end;
procedure TX.sub_0079C6B8(P1, P2: Integer; const A1: TVec3; A2: Integer);
var
  L: TVec3;
  B, I: Integer;
begin
  L := A1;
  if dep_0079BDC0(A2) > 0 then
  begin
    B := dep_0079BE00(1);
    I := dep_0079BDC0(A2) div 2 + B + dep_0079BDC0(A2) mod 2 - 1;
    dep_004A35D4(L, -1);
    dep_0079C8A4(B, I);
    dep_0079CAD8(P1, L, B, I, F40 / 2);
    B := I + 1;
    I := dep_0079BE00(1) + dep_0079BDC0(A2) - 1;
    dep_004A35D4(L, -1);
    dep_0079CAD8(P2, L, B, I, F40 / 2);
  end;
end;
end.
