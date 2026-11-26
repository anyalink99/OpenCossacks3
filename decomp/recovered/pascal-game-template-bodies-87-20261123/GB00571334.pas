unit GB00571334;
{$G+}
interface
uses GC00571334;
type
TX = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: Single;
  Pad1: array[0..$84-$C-1] of Byte;
  F84: Boolean;
  procedure sub_00571334;
end;
implementation
procedure TX.sub_00571334;
begin
  if F84 then dep_009034B4($100A, F8);
end;
end.
