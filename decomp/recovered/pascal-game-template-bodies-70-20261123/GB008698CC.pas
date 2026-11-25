unit GB008698CC;
interface
type
TW44 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Single;
  F20: Single;
end;
TC008670D4 = class(TObject) end;
{$A-}
TV008698CC = class(TObject)
  Pad0: array[0..$3F] of Byte;
  F44: TW44;
  Pad1: array[0..$5F] of Byte;
  FA8: Integer;
  FAC: Integer;
  Pad2: array[0..$15] of Byte;
  FC6: Boolean;
  Pad3: array[0..$2C] of Byte;
  FF4: Single;
  FF8: Single;
  Pad4: array[0..5] of Byte;
  F102: Integer;
  F106: Integer;
  F10A: Integer;
  F10E: Integer;
  procedure dep_00869264;
  function dep_00868138: Integer;
  function dep_0086835C: Integer;
  function dep_004C9D90: Integer;
  function dep_004C9D70(I: Integer): TObject;
  procedure sub_008698CC;
end;
{$A+}
function dep_004A6A5C(V: Single): Integer;
implementation
function dep_004A6A5C(V: Single): Integer;
begin Result := 0; end;
procedure TV008698CC.dep_00869264;
begin end;
function TV008698CC.dep_00868138: Integer;
begin Result := 0; end;
function TV008698CC.dep_0086835C: Integer;
begin Result := 0; end;
function TV008698CC.dep_004C9D90: Integer;
begin Result := 0; end;
function TV008698CC.dep_004C9D70(I: Integer): TObject;
begin Result := nil; end;
procedure TV008698CC.sub_008698CC;
var I: Integer;
begin
  dep_00869264;
  F44.F1C := dep_00868138;
  F44.F20 := dep_0086835C;
  if FC6 then begin
    F102 := 0;
    F106 := 0;
    F10A := -1;
    F10E := -1;
  end else begin
    F102 := dep_004A6A5C(F44.F1C);
    F106 := dep_004A6A5C(F44.F20);
    F10A := dep_004A6A5C(FA8 * FF4 + F102);
    F10E := dep_004A6A5C(FAC * FF8 + F106);
  end;
  for I := dep_004C9D90 - 1 downto 0 do
    if dep_004C9D70(I) is TC008670D4 then
      TV008698CC(dep_004C9D70(I)).sub_008698CC;
end;
end.
