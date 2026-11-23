unit GB006F95D8;
{$G+}
interface
uses GC006F95D8;
type
TW006F95D8_0 = ^TW006F95D8_0R;
TW006F95D8_1 = ^TW006F95D8_1R;
TW006F95D8_0R = record
  F0: Integer;
end;
TW006F95D8_1R = record
  F0: Integer;
end;
TV006F95D8 = class(TObject) function sub_006F95D8(A: Integer; B: Integer; S0: Integer; S1: Integer; S2: Integer; S3: TW006F95D8_1; S4: Byte; S5: Integer; S6: Integer; S7: TW006F95D8_0; S8: Byte): Integer; end;
implementation
function TV006F95D8.sub_006F95D8(A: Integer; B: Integer; S0: Integer; S1: Integer; S2: Integer; S3: TW006F95D8_1; S4: Byte; S5: Integer; S6: Integer; S7: TW006F95D8_0; S8: Byte): Integer;
begin
  if Integer(@dep_00904A9C) <> 0 then begin
Result := (dep_00904A9C(S8, S7.F0, S6, S5, S4, S3.F0, S2, S1, S0) and 127);
end else begin
Result := 0;
end;
end;
end.
