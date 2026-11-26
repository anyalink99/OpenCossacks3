unit GB005BB784;
interface
type
TArr = array[0..0] of Integer;
PArr = ^TArr;
TX = class(TObject)
  Pad0: array[0..$A8-5] of Byte;
  FA8: Integer;
  Pad1: array[0..$210-$AC-1] of Byte;
  F210: Boolean;
  Pad2: array[0..$218-$211-1] of Byte;
  F218: PArr;
  F21C: Integer;
  procedure sub_005BB784(B: Boolean);
end;
implementation
procedure TX.sub_005BB784(B: Boolean);
var I: Integer;
begin
  if F210 <> B then begin
    F210 := B;
    F21C := 0;
    for I := 0 to FA8 - 1 do F218^[I] := 0;
  end;
end;
end.
