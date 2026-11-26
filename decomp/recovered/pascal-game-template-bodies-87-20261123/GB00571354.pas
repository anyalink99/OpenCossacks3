unit GB00571354;
{$G+}
interface
uses GC00571354;
type
TX = class(TObject)
  Pad0: array[0..$3C-5] of Byte;
  F3C: Single;
  Pad1: array[0..$84-$40-1] of Byte;
  F84: Boolean;
  procedure sub_00571354;
end;
implementation
procedure TX.sub_00571354;
begin
  if F84 then dep_0090357C(F3C);
end;
end.
