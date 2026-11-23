unit GB004EFDA4;
interface
type
TV004EFDA4 = class;
TW004EFDA4_1 = class;
TW004EFDA4_2 = class;
TW004EFDA4_3 = class;
TW004EFDA4_4 = class;
TW004EFDA4_5 = class;
TV004EFDA4 = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: TW004EFDA4_1;
  function dep_004EF158: TW004EFDA4_5;
  function sub_004EFDA4: Integer;
end;
TW004EFDA4_1 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW004EFDA4_3;
  Pad1: array[0..3] of Byte;
  F20: TW004EFDA4_4;
end;
TW004EFDA4_2 = class(TObject)
  Pad0: array[0..91] of Byte;
  F60: Integer;
end;
TW004EFDA4_3 = class(TObject)
  function dep_004EF158: TW004EFDA4_2;
end;
TW004EFDA4_4 = class(TObject)
  Pad0: array[0..27] of Byte;
  F20: Single;
end;
TW004EFDA4_5 = class(TObject)
  Pad0: array[0..91] of Byte;
  F60: Integer;
end;
function dep_004A6A5C(P0: Single): Integer; stdcall;
implementation
function TV004EFDA4.dep_004EF158: TW004EFDA4_5;
begin Result := nil; end;
function TW004EFDA4_3.dep_004EF158: TW004EFDA4_2;
begin Result := nil; end;
function dep_004A6A5C(P0: Single): Integer; stdcall;
begin Result := 0; end;
function TV004EFDA4.sub_004EFDA4: Integer;
var L0: TW004EFDA4_1;
begin
  L0 := F44;
  if L0 <> nil then begin
Result := dep_004A6A5C((L0.F18.dep_004EF158.F60 * F44.F20.F20));
Exit;
end;
  Result := dep_004EF158.F60;
end;
end.
