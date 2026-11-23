unit GB004EFD50;
interface
type
TV004EFD50 = class;
TW004EFD50_1 = class;
TW004EFD50_2 = class;
TV004EFD50 = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: TW004EFD50_1;
  procedure sub_004EFD50;
end;
TW004EFD50_1 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW004EFD50_2;
end;
TW004EFD50_2 = class(TObject)
  procedure dep_004EF158;
end;
procedure dep_004EF158;
implementation
procedure TW004EFD50_2.dep_004EF158;
begin end;
procedure dep_004EF158;
begin end;
procedure TV004EFD50.sub_004EFD50;
begin
  if F44 <> nil then begin
F44.F18.dep_004EF158;
Exit;
end;
  dep_004EF158;
end;
end.
