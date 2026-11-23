unit GB004F2D90;
interface
type
TW004F2D90_0 = class;
TV004F2D90 = class;
TW004F2D90_0 = class(TObject)
  procedure dep_00402EAC;
end;
TV004F2D90 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW004F2D90_0;
  F1C: Integer;
  F20: Integer;
  procedure sub_004F2D90;
end;
implementation
procedure TW004F2D90_0.dep_00402EAC;
begin end;
procedure TV004F2D90.sub_004F2D90;
begin
  F18.dep_00402EAC;
  F1C := 0;
  F20 := 0;
  F18 := nil;
end;
end.
