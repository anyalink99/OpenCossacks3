unit GB0057B150;
interface
type
TV0057B150 = class;
TV0057B150 = class(TObject)
  Pad0: array[0..99] of Byte;
  F68: Integer;
  procedure sub_0057B150;
end;
implementation
procedure TV0057B150.sub_0057B150;
begin
  F68 := (F68 + 1);
end;
end.
