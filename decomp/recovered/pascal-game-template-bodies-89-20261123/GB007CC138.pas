unit GB007CC138;
//SYM TX.sub_007CC138
interface
type
TV = record X, Y, Z: Single; end;
TX = class(TObject)
  Pad0: array[0..$F4-5] of Byte;
  FF4: TV;
  Pad1: array[0..$10C-$100-1] of Byte;
  F10C: Boolean;
  procedure sub_007CC138(const V: TV);
end;
implementation
procedure TX.sub_007CC138(const V: TV);
begin
  FF4 := V;
  F10C := True;
end;
end.
