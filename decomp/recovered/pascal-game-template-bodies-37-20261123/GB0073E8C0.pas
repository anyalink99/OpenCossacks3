unit GB0073E8C0;
interface
type
TW0073E8C0_0 = ^TW0073E8C0_0R;
TV0073E8C0 = class;
TW0073E8C0_0R = record
  F0: Single;
end;
TV0073E8C0 = class(TObject)
  function dep_0073EA00(P0: Single; P1: Single): Integer;
  procedure sub_0073E8C0(A: TW0073E8C0_0; B: Integer; S0: Single; S1: Single);
end;
function dep_0080FFE0(P0: Integer): Single;
implementation
function TV0073E8C0.dep_0073EA00(P0: Single; P1: Single): Integer;
begin Result := 0; end;
function dep_0080FFE0(P0: Integer): Single;
begin Result := 0; end;
procedure TV0073E8C0.sub_0073E8C0(A: TW0073E8C0_0; B: Integer; S0: Single; S1: Single);
begin
  A.F0 := dep_0080FFE0(dep_0073EA00(S0, S1));
end;
end.
