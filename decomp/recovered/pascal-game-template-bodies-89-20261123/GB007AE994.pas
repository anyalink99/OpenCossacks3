unit GB007AE994;
interface
type
TE = (e0, e1, e2, e3, e4, e5, e6, e7, e8, e9, e10, e11, e12, e13, e14, e15);
TS = set of TE;
TX = class(TObject)
  Pad0: array[0..$29C-5] of Byte;
  F29C: TS;
  procedure sub_007AE994(Value: Boolean);
end;
implementation
procedure TX.sub_007AE994(Value: Boolean);
begin
  if Value then F29C := F29C + [e6] else F29C := F29C - [e6];
end;
end.
