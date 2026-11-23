unit GB00739C74;
interface
type
TV00739C74 = class;
TW00739C74_1 = class;
TW00739C74_2 = class;
TW00739C74_3 = class;
TW00739C74_4 = class;
TW00739C74_5 = class;
TW00739C74_6 = class;
TW00739C74_7 = class;
TW00739C74_8 = class;
TW00739C74_9 = class;
TW00739C74_10 = class;
TV00739C74 = class(TObject)
  Pad0: array[0..27] of Byte;
  F20: TW00739C74_2;
  F24: TW00739C74_1;
  F28: TW00739C74_3;
  Pad1: array[0..7] of Byte;
  F34: TW00739C74_4;
  F38: TW00739C74_6;
  F3C: TW00739C74_7;
  F40: TW00739C74_8;
  F44: AnsiString;
  F48: AnsiString;
  F4C: AnsiString;
  F50: AnsiString;
  Pad2: array[0..0] of Byte;
  F55: Boolean;
  Pad3: array[0..1] of Byte;
  F58: TW00739C74_9;
  Pad4: array[0..43] of Byte;
  F88: TW00739C74_10;
  Pad5: array[0..0] of Byte;
  F8D: Boolean;
  function dep_00739BD8: Integer;
  procedure dep_00739C58;
  procedure sub_00739C74;
end;
TW00739C74_1 = class(TObject)
  procedure dep_0073B8AC;
end;
TW00739C74_2 = class(TObject)
  procedure dep_0080C5C4;
end;
TW00739C74_3 = class(TObject)
  procedure dep_0085208C;
end;
TW00739C74_4 = class(TObject)
  procedure dep_00861204;
  procedure dep_00860F78(P0: Integer);
end;
TW00739C74_5 = class(TObject)
  procedure dep_00425D38;
end;
TW00739C74_6 = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: Byte;
  Pad1: array[0..2] of Byte;
  F34: TW00739C74_5;
end;
TW00739C74_7 = class(TObject)
  procedure dep_00599ACC;
  procedure dep_00599900(P0: Integer);
end;
TW00739C74_8 = class(TObject)
  procedure dep_0083616C;
end;
TW00739C74_9 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TV00739C74;
  procedure dep_008628BC;
end;
TW00739C74_10 = class(TObject)
  procedure dep_00895878;
end;
procedure dep_005DBDC0(P0: Integer);
implementation
function TV00739C74.dep_00739BD8: Integer;
begin Result := 0; end;
procedure TV00739C74.dep_00739C58;
begin end;
procedure TW00739C74_1.dep_0073B8AC;
begin end;
procedure TW00739C74_2.dep_0080C5C4;
begin end;
procedure TW00739C74_3.dep_0085208C;
begin end;
procedure TW00739C74_4.dep_00861204;
begin end;
procedure TW00739C74_4.dep_00860F78(P0: Integer);
begin end;
procedure TW00739C74_5.dep_00425D38;
begin end;
procedure TW00739C74_7.dep_00599ACC;
begin end;
procedure TW00739C74_7.dep_00599900(P0: Integer);
begin end;
procedure TW00739C74_8.dep_0083616C;
begin end;
procedure TW00739C74_9.dep_008628BC;
begin end;
procedure TW00739C74_10.dep_00895878;
begin end;
procedure dep_005DBDC0(P0: Integer);
begin end;
procedure TV00739C74.sub_00739C74;
begin
  if dep_00739BD8 <> 0 then begin
F24.dep_0073B8AC;
F20.dep_0080C5C4;
F28.dep_0085208C;
dep_005DBDC0(dep_00739BD8);
end;
  F34.dep_00861204;
  F34.dep_00860F78(0);
  F38.F34.dep_00425D38;
  F38.F30 := 0;
  F3C.dep_00599ACC;
  F3C.dep_00599900(0);
  F40.dep_0083616C;
  if F55 then begin
F44 := '';
F48 := '';
F4C := '';
F50 := '';
if F58 <> nil then begin
F58.dep_008628BC;
F58.F10 := Self;
end;
end;
  if F8D then begin
F88.dep_00895878;
end;
  dep_00739C58;
end;
end.
