unit GB00777634;
interface
type
TR16 = record A, B, C, D: Single; end;
TX = class(TObject)
  Pad0: array[0..$C8-5] of Byte;
  FC8: TR16;
  procedure sub_00777634(R: TR16);
end;
implementation
procedure TX.sub_00777634(R: TR16);
begin
  FC8 := R;
end;
end.
