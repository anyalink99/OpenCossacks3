unit GB006F967C;
{$G+}
interface
uses GC006F967C;
type
TW006F967C_0 = ^TW006F967C_0R;
TW006F967C_0R = record
  F0: Integer;
end;
TV006F967C = class(TObject) function sub_006F967C(A: Integer; B: Integer; S0: Integer; S1: Integer; S2: TW006F967C_0): Integer; end;
implementation
function TV006F967C.sub_006F967C(A: Integer; B: Integer; S0: Integer; S1: Integer; S2: TW006F967C_0): Integer;
begin
  if Integer(@dep_00904AA8) <> 0 then begin
Result := dep_00904AA8(S2.F0, S1, S0);
end else begin
Result := 0;
end;
end;
end.
