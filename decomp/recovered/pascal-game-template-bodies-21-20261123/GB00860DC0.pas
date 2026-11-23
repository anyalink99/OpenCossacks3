unit GB00860DC0;
interface
type
TW00860DC0_0 = class;
TV00860DC0 = class;
TW00860DC0_2 = class;
TW00860DC0_3 = class;
TW00860DC0_4 = class;
TW00860DC0_0 = class(TObject)
  function dep_004056C0: Integer;
end;
TV00860DC0 = class(TObject)
  F4: TW00860DC0_4;
  Pad0: array[0..43] of Byte;
  F34: TW00860DC0_0;
  Pad1: array[0..3] of Byte;
  F3C: Integer;
  procedure sub_00860DC0(A: Integer; B: Integer; S0: Integer; S1: Integer);
end;
TW00860DC0_2 = class(TObject)
  procedure dep_00863A38(P0: TObject);
  procedure dep_00863984;
end;
TW00860DC0_3 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TW00860DC0_2;
end;
TW00860DC0_4 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW00860DC0_3;
end;
implementation
function TW00860DC0_0.dep_004056C0: Integer;
begin Result := 0; end;
procedure TW00860DC0_2.dep_00863A38(P0: TObject);
begin end;
procedure TW00860DC0_2.dep_00863984;
begin end;
procedure TV00860DC0.sub_00860DC0(A: Integer; B: Integer; S0: Integer; S1: Integer);
begin
  if F34.dep_004056C0 > 0 then begin
F4.F18.F14.dep_00863A38(F34);
F4.F18.F14.dep_00863984;
end;
  F3C := (F3C + 1);
end;
end.
