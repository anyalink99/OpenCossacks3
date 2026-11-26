unit GB0056A690;
interface
type
TR8 = record A, B: Integer; end;
TR16 = record A, B: TR8; end;
TX = class(TObject)
  Pad0: array[0..$108-5] of Byte;
  F108: TR16;
  F118: TR8;
  procedure sub_0056A690(const R: TR16);
end;
implementation
procedure TX.sub_0056A690(const R: TR16);
begin
  F108 := R;
  F118 := R.B;
end;
end.
