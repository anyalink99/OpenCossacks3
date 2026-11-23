unit GB004C96D4;
interface
type
TV004C96D4 = class;
TW004C96D4_1 = class;
TV004C96D4 = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: TW004C96D4_1;
  F34: Integer;
  Pad1: array[0..3] of Byte;
  F3C: Byte;
  procedure sub_004C96D4;
end;
TW004C96D4_1 = class(TObject)
  procedure dep_00402EAC;
end;
implementation
procedure TW004C96D4_1.dep_00402EAC;
begin end;
procedure TV004C96D4.sub_004C96D4;
begin
  if (F3C and 16) = 0 then begin
F30.dep_00402EAC;
end;
  F30 := nil;
  F34 := 0;
end;
end.
