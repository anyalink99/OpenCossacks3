unit GB00542994;
{$G+}
interface
uses GC00542994;
type
TX = class(TObject)
  procedure sub_00542994(var R: Single; var V: TVec4; P1, P2, P3: Single);
end;
function dep_004A323C(A, B: Single): Single;
implementation
function dep_004A323C(A, B: Single): Single; begin Result := 0; end;
procedure TX.sub_00542994(var R: Single; var V: TVec4; P1, P2, P3: Single);
begin
  R := dep_004A323C(P1, P2);
  R := Cos(R * 12) / ((6.28 * R + 1) * 2);
  V := dep_008F58FC;
end;
end.
