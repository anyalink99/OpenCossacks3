unit GB00544A54;
interface
type
TW00544A54_0 = class;
TW00544A54_1 = class;
TW00544A54_2 = class;
TV00544A54 = class;
TW00544A54_4 = class;
TW00544A54_5 = class;
TW00544A54_0 = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: TW00544A54_1;
end;
TW00544A54_1 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_004F0BE4(P0: Integer): TW00544A54_4;
end;
TW00544A54_2 = class(TObject)
  F4: TW00544A54_0;
end;
TV00544A54 = class(TObject)
  Pad0: array[0..27] of Byte;
  F20: TW00544A54_2;
  procedure sub_00544A54;
end;
TW00544A54_4 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW00544A54_5;
end;
TW00544A54_5 = class(TObject)
  function dep_004EF158: Integer;
end;
procedure dep_004ED22C(P0: Integer);
implementation
function TW00544A54_1.dep_00425DDC: Integer;
begin Result := 0; end;
function TW00544A54_1.dep_004F0BE4(P0: Integer): TW00544A54_4;
begin Result := nil; end;
function TW00544A54_5.dep_004EF158: Integer;
begin Result := 0; end;
procedure dep_004ED22C(P0: Integer);
begin end;
procedure TV00544A54.sub_00544A54;
var L0: Integer; I1: Integer;
begin
  L0 := F20.F4.F34.dep_00425DDC;
  for I1 := (L0 - 1) downto 0 do begin
dep_004ED22C(F20.F4.F34.dep_004F0BE4(I1).F18.dep_004EF158);
end;
end;
end.
