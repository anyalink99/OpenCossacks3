unit GB007AEA4C;
interface
type
TS = set of 0..15;
{$A1}
TX = class(TObject)
  Pad0: array[0..$29C-5] of Byte;
  F29C: TS;
  procedure sub_007AEA4C(B: Boolean);
end;
implementation
procedure TX.sub_007AEA4C(B: Boolean);
begin
  if B then begin
    F29C := F29C + [3];
    Exit;
  end;
  F29C := F29C - [3];
end;
end.
