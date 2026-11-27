unit GB008699DC;
interface
{$A-}
type
TC008670D4 = class(TObject) end;
TL44 = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Single;
  F20: Single;
end;
TX = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TL44;
  Pad1: array[0..$58-$48-1] of Byte;
  F58: TObject;
  Pad2: array[0..$A8-$5C-1] of Byte;
  FA8: Integer;
  FAC: Integer;
  Pad3: array[0..$C6-$B0-1] of Byte;
  FC6: Boolean;
  Pad4: array[0..$F4-$C7-1] of Byte;
  FF4: Single;
  FF8: Single;
  Pad5: array[0..$102-$FC-1] of Byte;
  F102: Integer;
  F106: Integer;
  F10A: Integer;
  F10E: Integer;
  procedure dep_00869264;
  function dep_00868138: Integer;
  function dep_0086835C: Integer;
  procedure sub_008699DC;
end;
function dep_004A6A5C(S: Single): Integer;
implementation
procedure TX.dep_00869264; begin end;
function TX.dep_00868138: Integer; begin Result := 0; end;
function TX.dep_0086835C: Integer; begin Result := 0; end;
function dep_004A6A5C(S: Single): Integer; begin Result := 0; end;
procedure TX.sub_008699DC;
begin
  if F58 is TC008670D4 then TX(F58).sub_008699DC;
  dep_00869264;
  F44.F1C := dep_00868138;
  F44.F20 := dep_0086835C;
  if FC6 then
  begin
    F102 := 0;
    F106 := 0;
    F10A := -1;
    F10E := -1;
  end
  else
  begin
    F102 := dep_004A6A5C(F44.F1C);
    F106 := dep_004A6A5C(F44.F20);
    F10A := dep_004A6A5C(FA8 * FF4 + F102);
    F10E := dep_004A6A5C(FAC * FF8 + F106);
  end;
end;
end.
