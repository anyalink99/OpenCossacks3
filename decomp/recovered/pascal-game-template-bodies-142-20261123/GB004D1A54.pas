unit GB004D1A54;
interface
type
TR = record A: array[0..15] of Integer; end;
TX = class(TObject)
  Pad0: array[0..$28-5] of Byte;
  F28: TR;
  Pad1: array[0..$AC-$68-1] of Byte;
  FAC: array of TR;
  procedure sub_004D1A54;
end;
implementation
procedure TX.sub_004D1A54;
var N: Integer;
begin
  N := High(FAC);
  F28 := FAC[N];
  SetLength(FAC, N);
end;
end.
