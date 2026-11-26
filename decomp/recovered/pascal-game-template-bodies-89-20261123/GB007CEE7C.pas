unit GB007CEE7C;
interface
type
TE = (e0, e1, e2, e3, e4, e5, e6, e7);
TS = set of TE;
TX = class(TObject)
  Pad0: array[0..$188-5] of Byte;
  F188: Integer;
  Pad1: array[0..$190-$18C-1] of Byte;
  F190: TS;
  procedure sub_007CEE7C(A: Integer);
end;
implementation
procedure TX.sub_007CEE7C(A: Integer);
begin
  if F188 <> A then begin
    F190 := F190 + [e3, e4];
    F188 := A;
  end;
end;
end.
