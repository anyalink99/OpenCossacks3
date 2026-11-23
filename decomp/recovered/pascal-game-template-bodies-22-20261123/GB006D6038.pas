unit GB006D6038;
interface
type
TV006D6038 = class;
TV006D6038 = class(TObject)
  Pad0: array[0..16] of Byte;
  F15: Byte;
  procedure sub_006D6038(A: Integer);
end;
implementation
procedure TV006D6038.sub_006D6038(A: Integer);
begin
  F15 := (A xor 1);
end;
end.
