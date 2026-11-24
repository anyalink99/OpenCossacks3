unit GB00547620;
interface
type TA4 = array[0..134217727] of Integer; PA4 = ^TA4;
type
TW00547620_0 = class;
TV00547620 = class;
TW00547620_0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
end;
TV00547620 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW00547620_0;
  function sub_00547620(A: Integer): Integer;
end;
implementation
function TV00547620.sub_00547620(A: Integer): Integer;
begin
  Result := PA4(F8.F8)^[A];
end;
end.
