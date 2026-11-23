unit GB006BBB24;
interface
type
TW006BBB24_0 = class;
TW006BBB24_1 = class;
TW006BBB24_0 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW006BBB24_1;
end;
TW006BBB24_1 = class(TObject)
  procedure dep_0051541C(P0: Single);
  procedure dep_005153E4(P0: Single);
end;
TV006BBB24 = class(TObject) procedure sub_006BBB24(A: Integer; B: Integer; S0: TW006BBB24_0; S1: Single; S2: Single); end;
implementation
procedure TW006BBB24_1.dep_0051541C(P0: Single);
begin end;
procedure TW006BBB24_1.dep_005153E4(P0: Single);
begin end;
procedure TV006BBB24.sub_006BBB24(A: Integer; B: Integer; S0: TW006BBB24_0; S1: Single; S2: Single);
begin
  if S0 = nil then Exit;
  S0.F18.dep_0051541C(S2);
  S0.F18.dep_005153E4(S1);
end;
end.
