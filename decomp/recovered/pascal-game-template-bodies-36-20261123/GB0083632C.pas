unit GB0083632C;
interface
type
TV0083632C = class;
TV0083632C = class(TObject)
  function dep_008364A4: Integer;
  function dep_00836280(P0: Integer; P1: Single; P2: Single): Integer;
  procedure sub_0083632C(A: Integer; B: Integer; S0: Single; S1: Single; S2: Integer; S3: Integer);
end;
procedure dep_008359F4(P0: Integer);
implementation
function TV0083632C.dep_008364A4: Integer;
begin Result := 0; end;
function TV0083632C.dep_00836280(P0: Integer; P1: Single; P2: Single): Integer;
begin Result := 0; end;
procedure dep_008359F4(P0: Integer);
begin end;
procedure TV0083632C.sub_0083632C(A: Integer; B: Integer; S0: Single; S1: Single; S2: Integer; S3: Integer);
var L0: Integer; I1: Integer;
begin
  L0 := dep_008364A4;
  for I1 := (L0 - 1) downto 0 do begin
dep_008359F4(dep_00836280(I1, S0, S1));
end;
end;
end.
