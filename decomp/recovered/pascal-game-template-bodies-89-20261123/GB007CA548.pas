unit GB007CA548;
interface
type
TS = set of 0..7;
TX = class(TObject)
  Pad0: array[0..$B0-5] of Byte;
  FB0: Integer;
  Pad1: array[0..$190-$B4-1] of Byte;
  F190: TS;
  procedure sub_007CA548(V: Integer);
end;
implementation
procedure TX.sub_007CA548(V: Integer);
begin
  if V <> FB0 then begin
    F190 := F190 + [0, 4];
    FB0 := V;
  end;
end;
end.
