unit GB00567064;
interface
type
TW3 = class(TObject)
  Pad0: array[0..79] of Byte;
  F54: Single;
  F58: Single;
  F5C: Single;
end;
TW2 = class(TObject)
  function dep_00562434: Integer;
  function dep_0056233C(I: Integer): TW3;
end;
TW1 = class(TObject)
  function dep_0089DF30(I: Integer): TW2;
end;
TV00567064 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  Pad1: array[0..139] of Byte;
  F9C: Single;
  Pad2: array[0..183] of Byte;
  F158: TW1;
  F15C: Integer;
  Pad3: array[0..39] of Byte;
  F188: Boolean;
  Pad4: array[0..2] of Byte;
  F18C: Single;
  F190: Single;
  Pad5: array[0..3] of Byte;
  F198: Single;
  F19C: Single;
  F1A0: Single;
  procedure sub_00567064;
end;
implementation
function TW2.dep_00562434: Integer; begin Result := 0; end;
function TW2.dep_0056233C(I: Integer): TW3; begin Result := nil; end;
function TW1.dep_0089DF30(I: Integer): TW2; begin Result := nil; end;
procedure TV00567064.sub_00567064;
var I: Integer;
begin
  if F188 then begin
    F19C := F190;
    F1A0 := F198;
    if (FC = 300) and (F1A0 > F9C) then F1A0 := F9C;
    if F19C > F1A0 then F19C := F1A0;
    for I := F158.dep_0089DF30(F15C).dep_00562434 - 1 downto 0 do
      if F158.dep_0089DF30(F15C).dep_0056233C(I).F58 = F18C then begin
        F19C := F158.dep_0089DF30(F15C).dep_0056233C(I).F54;
        F1A0 := F158.dep_0089DF30(F15C).dep_0056233C(I).F5C;
        if (FC = 300) and (F1A0 > F9C) then F1A0 := F9C;
        if F19C > F1A0 then F19C := F1A0;
        Break;
      end;
  end;
end;
end.
