unit GB00851D44;
interface
type
TV00851D44 = class;
TW00851D44_1 = class;
TW00851D44_2 = class;
TW00851D44_3 = class;
TW00851D44_4 = class;
TV00851D44 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TW00851D44_2;
  Pad1: array[0..3] of Byte;
  F18: TW00851D44_1;
  procedure dep_00851D84;
  procedure sub_00851D44(A: Integer);
end;
TW00851D44_1 = class(TObject)
  function dep_00739BD8: TW00851D44_4;
end;
TW00851D44_2 = class(TObject)
  Pad0: array[0..235] of Byte;
  FF0: Integer;
end;
TW00851D44_3 = class(TObject)
  Pad0: array[0..395] of Byte;
  F190: Integer;
end;
TW00851D44_4 = class(TObject)
  Pad0: array[0..191] of Byte;
  FC4: TW00851D44_3;
end;
implementation
procedure TV00851D44.dep_00851D84;
begin end;
function TW00851D44_1.dep_00739BD8: TW00851D44_4;
begin Result := nil; end;
procedure TV00851D44.sub_00851D44(A: Integer);
begin
  F18 := TW00851D44_1(A);
  if F18 <> nil then begin
F10.FF0 := F18.dep_00739BD8.FC4.F190;
end else begin
F10.FF0 := 0;
end;
  dep_00851D84;
end;
end.
