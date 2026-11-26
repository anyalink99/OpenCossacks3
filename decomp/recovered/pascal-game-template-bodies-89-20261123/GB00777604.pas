unit GB00777604;
//SYM TX.sub_00777604
interface
type
TR = record A, B, C, D: Integer; end;
TX = class(TObject)
  Pad0: array[0..$B0-5] of Byte;
  FB0: TR;
  procedure sub_00777604(R: TR);
end;
implementation
procedure TX.sub_00777604(R: TR);
begin
  FB0 := R;
end;
end.
