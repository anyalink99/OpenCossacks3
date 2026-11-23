unit GB007175F0;
interface
type
TW007175F0_0 = ^TW007175F0_0R;
TV007175F0 = class;
TW007175F0_0R = record
  F0: Single;
end;
TV007175F0 = class(TObject)
  function dep_007101F8(P0: Single; P1: Single): Integer;
  procedure sub_007175F0(A: TW007175F0_0; B: Integer; S0: Single; S1: Single);
end;
function dep_0080FFE0(P0: Integer): Single;
implementation
function TV007175F0.dep_007101F8(P0: Single; P1: Single): Integer;
begin Result := 0; end;
function dep_0080FFE0(P0: Integer): Single;
begin Result := 0; end;
procedure TV007175F0.sub_007175F0(A: TW007175F0_0; B: Integer; S0: Single; S1: Single);
begin
  A.F0 := dep_0080FFE0(dep_007101F8(S0, (-S1)));
end;
end.
