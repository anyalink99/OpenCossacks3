unit GB006F8C04;
{$G+}
interface
uses GC006F8C04;
type
TW006F8C04_0 = ^TW006F8C04_0R;
TW006F8C04_0R = record
  F0: Integer;
end;
TV006F8C04 = class(TObject) procedure sub_006F8C04(A: Integer; B: Integer; S0: Integer; S1: TW006F8C04_0; S2: Integer); end;
implementation
procedure TV006F8C04.sub_006F8C04(A: Integer; B: Integer; S0: Integer; S1: TW006F8C04_0; S2: Integer);
begin
  if Integer(@dep_00904964) = 0 then Exit;
  dep_00904964(S2, S1.F0, S0);
end;
end.
