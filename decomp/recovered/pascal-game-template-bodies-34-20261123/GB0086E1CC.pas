unit GB0086E1CC;
interface
type
TV0086E1CC = class;
TW0086E1CC_1 = class;
TW0086E1CC_2 = class;
TW0086E1CC_3 = class;
TW0086E1CC_4 = class;
TW0086E1CC_5 = class;
TW0086E1CC_6 = class;
TW0086E1CC_7 = class;
TV0086E1CC = class(TObject)
  F4: TW0086E1CC_1;
  Pad0: array[0..27] of Byte;
  F24: AnsiString;
  F28: Integer;
  Pad1: array[0..27] of Byte;
  F48: TW0086E1CC_7;
  function sub_0086E1CC: Integer;
end;
TW0086E1CC_1 = class(TObject)
  Pad0: array[0..67] of Byte;
  F48: TW0086E1CC_4;
end;
TW0086E1CC_2 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TW0086E1CC_3;
end;
TW0086E1CC_3 = class(TObject)
  function dep_00872708(const P0: AnsiString): Integer;
end;
TW0086E1CC_4 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW0086E1CC_2;
end;
TW0086E1CC_5 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TW0086E1CC_6;
end;
TW0086E1CC_6 = class(TObject)
  function dep_00872708(const P0: AnsiString): Integer;
end;
TW0086E1CC_7 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW0086E1CC_5;
end;
TC0086DBE0 = class(TV0086E1CC) end;
implementation
function TW0086E1CC_3.dep_00872708(const P0: AnsiString): Integer;
begin Result := 0; end;
function TW0086E1CC_6.dep_00872708(const P0: AnsiString): Integer;
begin Result := 0; end;
function TV0086E1CC.sub_0086E1CC: Integer;
var L0: TW0086E1CC_1;
begin
  if F28 = 0 then begin
L0 := F4;
if L0 <> nil then begin
F28 := L0.F48.F18.F10.dep_00872708(F24);
end else begin
if (Self is TC0086DBE0) then begin
F28 := F48.F18.F10.dep_00872708(F24);
end;
end;
end;
  Result := F28;
end;
end.
