unit GB0075E708;
interface
type
TV0075E708 = class;
TW0075E708_1 = class;
TW0075E708_2 = class;
TV0075E708 = class(TObject)
  F4: TW0075E708_2;
  Pad0: array[0..10] of Byte;
  F13: Boolean;
  procedure dep_0075E0D0;
  procedure sub_0075E708;
end;
TW0075E708_1 = class(TObject)
  procedure dep_00742674;
end;
TW0075E708_2 = class(TObject)
  Pad0: array[0..99] of Byte;
  F68: TW0075E708_1;
end;
implementation
procedure TV0075E708.dep_0075E0D0;
begin end;
procedure TW0075E708_1.dep_00742674;
begin end;
procedure TV0075E708.sub_0075E708;
begin
  if (F13) and (F4 <> nil) then begin
F4.F68.dep_00742674;
end;
  dep_0075E0D0;
end;
end.
