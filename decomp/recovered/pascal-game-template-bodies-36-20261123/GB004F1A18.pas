unit GB004F1A18;
interface
type
TV004F1A18 = class;
TW004F1A18_1 = class;
TW004F1A18_2 = class;
TW004F1A18_3 = class;
TW004F1A18_4 = class;
TV004F1A18 = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: TW004F1A18_1;
  procedure sub_004F1A18;
end;
TW004F1A18_1 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_004F0BE4(P0: Integer): TW004F1A18_3;
end;
TW004F1A18_2 = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: TW004F1A18_4;
end;
TW004F1A18_3 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW004F1A18_2;
end;
TW004F1A18_4 = class(TObject)
  function dep_004ED140: Boolean;
  procedure dep_004ED22C;
end;
implementation
function TW004F1A18_1.dep_00425DDC: Integer;
begin Result := 0; end;
function TW004F1A18_1.dep_004F0BE4(P0: Integer): TW004F1A18_3;
begin Result := nil; end;
function TW004F1A18_4.dep_004ED140: Boolean;
begin Result := False; end;
procedure TW004F1A18_4.dep_004ED22C;
begin end;
procedure TV004F1A18.sub_004F1A18;
var L0: Integer; I1: Integer;
begin
  L0 := F34.dep_00425DDC;
  for I1 := (L0 - 1) downto 0 do begin
if (F34.dep_004F0BE4(I1).F18.F30 <> nil) and (F34.dep_004F0BE4(I1).F18.F30.dep_004ED140) then begin
F34.dep_004F0BE4(I1).F18.F30.dep_004ED22C;
end;
end;
end;
end.
