unit GB00579FC8;
interface
type
TV00579FC8 = class;
TW00579FC8_1 = class;
TV00579FC8 = class(TObject)
  procedure dep_0048F1B0(P0: TObject);
  procedure sub_00579FC8(A: TW00579FC8_1);
end;
TW00579FC8_1 = class(TObject)
  F4: Integer;
  Pad0: array[0..27] of Byte;
  F24: Integer;
end;
implementation
procedure TV00579FC8.dep_0048F1B0(P0: TObject);
begin end;
procedure TV00579FC8.sub_00579FC8(A: TW00579FC8_1);
begin
  dep_0048F1B0(A);
  A.F4 := ((A.F4 or 33554432) or 67108864);
  A.F24 := (A.F24 or 32);
end;
end.
