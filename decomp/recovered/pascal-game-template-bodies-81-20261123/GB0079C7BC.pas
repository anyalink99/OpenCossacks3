unit GB0079C7BC;
interface
type
TVec3 = record X, Y, Z: Single; end;
TS = class(TObject) public
  FPad: array[0..$3B] of Byte; F40: Single;
  function dep_0079BDC0(B: Integer): Integer;
  function dep_0079BE00(N: Integer): Integer;
  procedure dep_0079C8A4(S, E: Integer);
  procedure dep_0079CAD8(A: Integer; var L: TVec3; S, E: Integer; F: Single);
  procedure sub_0079C7BC(A: Integer; const V: TVec3; B: Integer);
end;
procedure dep_004A35D4(var V: TVec3; F: Single);
implementation
function TS.dep_0079BDC0(B: Integer): Integer; begin Result := 0; end;
function TS.dep_0079BE00(N: Integer): Integer; begin Result := 0; end;
procedure TS.dep_0079C8A4(S, E: Integer); begin end;
procedure TS.dep_0079CAD8(A: Integer; var L: TVec3; S, E: Integer; F: Single); begin end;
procedure dep_004A35D4(var V: TVec3; F: Single); begin end;
procedure TS.sub_0079C7BC(A: Integer; const V: TVec3; B: Integer);
var L: TVec3; S, E: Integer;
begin
  L := V;
  if dep_0079BDC0(B) > 0 then begin
    S := dep_0079BE00(1);
    E := dep_0079BDC0(B) + S - 1;
    dep_004A35D4(L, -1);
    dep_0079C8A4(S, E);
    dep_0079CAD8(A, L, S, E, F40);
  end;
end;
end.
