unit GB00565974;
interface
type TA4 = array[0..134217727] of Integer; PA4 = ^TA4;
type
TW00565974_0 = class;
TW00565974_1 = class;
TV00565974 = class;
TW00565974_3 = class;
TW00565974_4 = class;
TW00565974_0 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Boolean;
end;
TW00565974_1 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
end;
TV00565974 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  Pad1: array[0..139] of Byte;
  F9C: Single;
  Pad2: array[0..87] of Byte;
  FF8: Byte;
  Pad3: array[0..94] of Byte;
  F158: TW00565974_1;
  F15C: Integer;
  Pad4: array[0..3] of Byte;
  F164: Single;
  Pad5: array[0..3] of Byte;
  F16C: Single;
  procedure dep_00565A0C(P0: TObject);
  procedure dep_005656E8(P0: Integer);
  function dep_00565734: TW00565974_4;
  procedure dep_0055385C(P0: TObject);
  procedure sub_00565974(A: TW00565974_3);
end;
TW00565974_3 = class(TObject)
  Pad0: array[0..91] of Byte;
  F60: Byte;
  Pad1: array[0..160] of Byte;
  F102: Boolean;
end;
TW00565974_4 = class(TObject)
  Pad0: array[0..128] of Byte;
  F85: Byte;
end;
implementation
procedure TV00565974.dep_00565A0C(P0: TObject);
begin end;
procedure TV00565974.dep_005656E8(P0: Integer);
begin end;
function TV00565974.dep_00565734: TW00565974_4;
begin Result := nil; end;
procedure TV00565974.dep_0055385C(P0: TObject);
begin end;
procedure TV00565974.sub_00565974(A: TW00565974_3);
begin
  if not TW00565974_0(PA4(F158.F8)^[F15C]).F18 then begin
dep_00565A0C(A);
end;
  if (A.F102) and (FC = 300) then begin
if F164 > F9C then Exit;
end;
  if (F164 >= F16C) and (A.F60 <> 2) then Exit;
  if A.F102 then begin
dep_005656E8(1);
end;
  FF8 := dep_00565734.F85;
  dep_0055385C(A);
end;
end.
