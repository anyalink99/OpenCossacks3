unit GB0073EFCC;
interface
type
TW0073EFCC_0 = ^TW0073EFCC_0R;
TV0073EFCC = class;
TW0073EFCC_0R = record
  F0: Single;
end;
TV0073EFCC = class(TObject)
  function dep_007406DC(P0: Single; P1: Single): Integer;
  procedure sub_0073EFCC(A: TW0073EFCC_0; B: Integer; S0: Single; S1: Single);
end;
function dep_0080FFE0(P0: Integer): Single;
implementation
function TV0073EFCC.dep_007406DC(P0: Single; P1: Single): Integer;
begin Result := 0; end;
function dep_0080FFE0(P0: Integer): Single;
begin Result := 0; end;
procedure TV0073EFCC.sub_0073EFCC(A: TW0073EFCC_0; B: Integer; S0: Single; S1: Single);
begin
  A.F0 := dep_0080FFE0(dep_007406DC(S0, S1));
end;
end.
