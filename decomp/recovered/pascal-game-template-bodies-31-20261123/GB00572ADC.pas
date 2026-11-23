unit GB00572ADC;
interface
type
TV00572ADC = class;
TW00572ADC_1 = class;
TV00572ADC = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: TW00572ADC_1;
  function dep_00572B60: Integer;
  function sub_00572ADC(A: Integer): Integer;
end;
TW00572ADC_1 = class(TObject)
  function dep_00573D24(P0: Integer): Integer;
end;
implementation
function TV00572ADC.dep_00572B60: Integer;
begin Result := 0; end;
function TW00572ADC_1.dep_00573D24(P0: Integer): Integer;
begin Result := 0; end;
function TV00572ADC.sub_00572ADC(A: Integer): Integer;
begin
  if A >= 0 then begin
if A < dep_00572B60 then begin
Result := F34.dep_00573D24(A);
Exit;
end;
end;
  Result := 0;
end;
end.
