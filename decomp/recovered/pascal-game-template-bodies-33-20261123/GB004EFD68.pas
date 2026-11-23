unit GB004EFD68;
interface
type
TV004EFD68 = class;
TW004EFD68_1 = class;
TW004EFD68_2 = class;
TW004EFD68_3 = class;
TW004EFD68_4 = class;
TW004EFD68_5 = class;
TV004EFD68 = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: TW004EFD68_1;
  function dep_004EF158: TW004EFD68_5;
  function sub_004EFD68: Integer;
end;
TW004EFD68_1 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW004EFD68_3;
  Pad1: array[0..3] of Byte;
  F20: TW004EFD68_4;
end;
TW004EFD68_2 = class(TObject)
  Pad0: array[0..87] of Byte;
  F5C: Integer;
end;
TW004EFD68_3 = class(TObject)
  function dep_004EF158: TW004EFD68_2;
end;
TW004EFD68_4 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Single;
end;
TW004EFD68_5 = class(TObject)
  Pad0: array[0..87] of Byte;
  F5C: Integer;
end;
function dep_004A6A5C(P0: Single): Integer; stdcall;
implementation
function TV004EFD68.dep_004EF158: TW004EFD68_5;
begin Result := nil; end;
function TW004EFD68_3.dep_004EF158: TW004EFD68_2;
begin Result := nil; end;
function dep_004A6A5C(P0: Single): Integer; stdcall;
begin Result := 0; end;
function TV004EFD68.sub_004EFD68: Integer;
var L0: TW004EFD68_1;
begin
  L0 := F44;
  if L0 <> nil then begin
Result := dep_004A6A5C((L0.F18.dep_004EF158.F5C * F44.F20.F1C));
Exit;
end;
  Result := dep_004EF158.F5C;
end;
end.
