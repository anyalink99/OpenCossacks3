unit GB00569194;
interface
type
TV00569194 = class;
TW00569194_1 = class;
TW00569194_2 = class;
TW00569194_3 = class;
TW00569194_4 = class;
TV00569194 = class(TObject)
  Pad0: array[0..239] of Byte;
  FF4: Integer;
  function dep_00568C80: Integer;
  function dep_00568C70: TW00569194_3;
  function sub_00569194: Integer;
end;
TW00569194_1 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW00569194_2;
end;
TW00569194_2 = class(TObject)
  function dep_004EFD28: Integer;
end;
TW00569194_3 = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: TW00569194_4;
end;
TW00569194_4 = class(TObject)
  function dep_004F0BE4(P0: Integer): TW00569194_1;
end;
implementation
function TV00569194.dep_00568C80: Integer;
begin Result := 0; end;
function TV00569194.dep_00568C70: TW00569194_3;
begin Result := nil; end;
function TW00569194_2.dep_004EFD28: Integer;
begin Result := 0; end;
function TW00569194_4.dep_004F0BE4(P0: Integer): TW00569194_1;
begin Result := nil; end;
function TV00569194.sub_00569194: Integer;
var L0: Integer;
begin
  L0 := FF4;
  if L0 >= 0 then begin
if L0 < dep_00568C80 then begin
Result := dep_00568C70.F34.dep_004F0BE4(FF4).F18.dep_004EFD28;
Exit;
end;
end;
  Result := 0;
end;
end.
