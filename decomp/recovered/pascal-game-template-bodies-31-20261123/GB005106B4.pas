unit GB005106B4;
interface
type
TV005106B4 = class(TObject) procedure sub_005106B4(A: Integer; B: Integer; S0: Single; S1: Single); end;
function dep_004A67B8(P0: Single): Single; stdcall;
procedure dep_004A6AA0(P0: Single); stdcall;
implementation
function dep_004A67B8(P0: Single): Single; stdcall;
begin Result := 0; end;
procedure dep_004A6AA0(P0: Single); stdcall;
begin end;
procedure TV005106B4.sub_005106B4(A: Integer; B: Integer; S0: Single; S1: Single);
var L4: Single; L8: Single; LC: Single;
begin
  L4 := (S1 / (S0 + S1));
  L8 := (1.0 - (Sqr(L4) * 2.0));
  LC := dep_004A67B8(L8);
  dep_004A6AA0((6.283185307179586477025617919 / LC));
end;
end.
