unit GB007AEAC4;
interface
type
TW007AEAC4_0 = class;
TV007AEAC4 = class;
TW007AEAC4_0 = class(TObject)
  function dep_004A3264: Single;
  procedure dep_004A368C(var P0; P1: Single);
end;
TV007AEAC4 = class(TObject)
  Pad0: array[0..619] of Byte;
  F270: Integer;
  F274: Integer;
  F278: Integer;
  procedure sub_007AEAC4(A: TW007AEAC4_0);
end;
implementation
function TW007AEAC4_0.dep_004A3264: Single;
begin Result := 0; end;
procedure TW007AEAC4_0.dep_004A368C(var P0; P1: Single);
begin end;
procedure TV007AEAC4.sub_007AEAC4(A: TW007AEAC4_0);
var S0: array[0..0] of Single; S4: array[0..0] of Integer; S8: array[0..0] of Integer; SC: array[0..0] of Integer;
begin
  S0[0] := A.dep_004A3264;
  if 0.000001000000000000000000036250363 > S0[0] then Exit;
  A.dep_004A368C(S4[0], (1.0 / Sqrt(S0[0])));
  F270 := S4[0];
  F274 := S8[0];
  F278 := SC[0];
end;
end.
