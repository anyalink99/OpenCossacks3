unit GB00567430I0;
interface
type TA4 = array[0..134217727] of Integer; PA4 = ^TA4;
type
TW00567430_0 = class;
TV00567430 = class;
TW00567430_2 = class;
TW00567430_3 = class;
TW00567430_4 = class;
TW00567430_0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  FC: Integer;
end;
TV00567430 = class(TObject)
  Pad0: array[0..339] of Byte;
  F158: TW00567430_0;
  Pad1: array[0..11] of Byte;
  F168: Single;
  Pad2: array[0..27] of Byte;
  F188: Boolean;
  Pad3: array[0..10] of Byte;
  F194: Single;
  Pad4: array[0..19] of Byte;
  F1AC: TW00567430_4;
  procedure dep_00565834(P0: Single);
  procedure sub_00567430;
end;
TW00567430_2 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: TW00567430_3;
  F20: Boolean;
end;
TW00567430_3 = class(TObject)
  Pad0: array[0..99] of Byte;
  F68: Single;
end;
TW00567430_4 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Single;
end;
implementation
procedure TV00567430.dep_00565834(P0: Single);
begin end;
procedure TV00567430.sub_00567430;
var I1: Integer;
begin
  for I1 := 0 to ((F158.FC) - 1) do begin
if (TW00567430_2(PA4(F158.F8)^[I1]).F20) and (TW00567430_2(PA4(F158.F8)^[I1]).F1C <> nil) then begin
if F168 < TW00567430_2(PA4(F158.F8)^[I1]).F1C.F68 then begin
dep_00565834(TW00567430_2(PA4(F158.F8)^[I1]).F1C.F68);
end;
end;
end;
  if F188 then begin
if F168 < F194 then begin
dep_00565834(F194);
end;
end;
  if F168 >= F1AC.F10 then Exit;
  dep_00565834(F1AC.F10);
end;
end.
