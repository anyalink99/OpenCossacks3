unit GB007A2DD0;
interface
type
TW007A2DD0_0 = class;
TV007A2DD0 = class;
TW007A2DD0_2 = class;
TW007A2DD0_0 = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: TW007A2DD0_2;
end;
TV007A2DD0 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Integer;
  function dep_007A2DF0: TW007A2DD0_0;
  function sub_007A2DD0: Integer;
end;
TW007A2DD0_2 = class(TObject)
  function dep_007C0104(P0: Integer): Integer;
end;
implementation
function TV007A2DD0.dep_007A2DF0: TW007A2DD0_0;
begin Result := nil; end;
function TW007A2DD0_2.dep_007C0104(P0: Integer): Integer;
begin Result := 0; end;
function TV007A2DD0.sub_007A2DD0: Integer;
var T0: TW007A2DD0_0;
begin
  T0 := dep_007A2DF0;
  if T0 <> nil then begin
Result := T0.F30.dep_007C0104(F18);
Exit;
end;
  Result := 0;
end;
end.
