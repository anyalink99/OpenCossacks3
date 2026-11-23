unit GB00860F28;
interface
type
TV00860F28 = class;
TW00860F28_1 = class;
TW00860F28_2 = class;
TW00860F28_3 = class;
TW00860F28_4 = class;
TV00860F28 = class(TObject)
  F4: TW00860F28_4;
  Pad0: array[0..40] of Byte;
  F31: Boolean;
  Pad1: array[0..1] of Byte;
  F34: TW00860F28_1;
  procedure sub_00860F28;
end;
TW00860F28_1 = class(TObject)
  function dep_004056C0: Integer;
end;
TW00860F28_2 = class(TObject)
  procedure dep_00863A38(P0: TObject);
  procedure dep_00863984;
end;
TW00860F28_3 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TW00860F28_2;
end;
TW00860F28_4 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW00860F28_3;
end;
implementation
function TW00860F28_1.dep_004056C0: Integer;
begin Result := 0; end;
procedure TW00860F28_2.dep_00863A38(P0: TObject);
begin end;
procedure TW00860F28_2.dep_00863984;
begin end;
procedure TV00860F28.sub_00860F28;
begin
  if F31 then Exit;
  if F34.dep_004056C0 <= 0 then Exit;
  F4.F18.F14.dep_00863A38(F34);
  F4.F18.F14.dep_00863984;
end;
end.
