unit GB0074DC18;
interface
type
TV0074DC18 = class;
TW0074DC18_1 = class;
TV0074DC18 = class(TObject)
  Pad0: array[0..87] of Byte;
  F5C: TW0074DC18_1;
  procedure sub_0074DC18;
end;
TW0074DC18_1 = class(TObject)
  procedure dep_0080BE5C;
end;
implementation
procedure TW0074DC18_1.dep_0080BE5C;
begin end;
procedure TV0074DC18.sub_0074DC18;
begin
  F5C.dep_0080BE5C;
end;
end.
