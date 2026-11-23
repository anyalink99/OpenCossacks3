unit GB00562BA8;
interface
type TD005469DC = class(TObject) constructor dep_005469DC; end; TD005469DCC = class of TD005469DC;
type TD00858E14 = class(TObject) constructor dep_00858E14; end; TD00858E14C = class of TD00858E14;
type
TV00562BA8 = class;
TW00562BA8_1 = class;
TW00562BA8_2 = class;
TV00562BA8 = class(TObject)
  Pad0: array[0..343] of Byte;
  F15C: Integer;
  F160: Integer;
  F164: Integer;
  Pad1: array[0..7] of Byte;
  F170: Integer;
  Pad2: array[0..11] of Byte;
  F180: Integer;
  F184: Integer;
  F188: Byte;
  F189: Byte;
  Pad3: array[0..1] of Byte;
  F18C: Integer;
  F190: Integer;
  F194: Integer;
  F198: Integer;
  F19C: Integer;
  F1A0: Integer;
  F1A4: Integer;
  F1A8: Integer;
  F1AC: TW00562BA8_1;
  F1B0: Byte;
  Pad4: array[0..2] of Byte;
  F1B4: TW00562BA8_2;
  procedure dep_00565834(P0: Single);
  procedure sub_00562BA8;
end;
TW00562BA8_1 = class(TObject)
  procedure dep_00546B10;
end;
TW00562BA8_2 = class(TObject)
  procedure dep_008590D4;
end;
var dep_005463C0: TD005469DCC;
var dep_00857D00: TD00858E14C;
implementation
constructor TD00858E14.dep_00858E14;
begin end;
constructor TD005469DC.dep_005469DC;
begin end;
procedure TV00562BA8.dep_00565834(P0: Single);
begin end;
procedure TW00562BA8_1.dep_00546B10;
begin end;
procedure TW00562BA8_2.dep_008590D4;
begin end;
procedure TV00562BA8.sub_00562BA8;
begin
  F15C := 0;
  F160 := 0;
  F170 := 0;
  F164 := 0;
  dep_00565834(50.0);
  F180 := 1065353216;
  F184 := 0;
  F188 := 0;
  F189 := 0;
  F18C := 0;
  F190 := 0;
  F194 := 0;
  F198 := 0;
  F19C := 0;
  F1A0 := 0;
  F1A4 := 0;
  F1A8 := 0;
  if Pointer(F1AC) = nil then begin
F1AC := TW00562BA8_1(dep_005463C0.dep_005469DC);
end;
  F1AC.dep_00546B10;
  if Pointer(F1B4) = nil then begin
F1B4 := TW00562BA8_2(dep_00857D00.dep_00858E14);
end;
  F1B4.dep_008590D4;
  F1B0 := 0;
end;
end.
