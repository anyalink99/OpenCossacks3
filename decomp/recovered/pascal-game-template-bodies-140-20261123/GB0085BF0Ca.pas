unit GB0085BF0Ca;
interface
type
TP = record X, Y: Integer; end;
TPArr = array[0..0] of TP;
PPArr = ^TPArr;
TX = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: array of TP;
  procedure sub_0085BF0C(A, B, C: Integer);
end;
implementation
procedure TX.sub_0085BF0C(A, B, C: Integer);
var I: Integer;
begin
  B := B - A;
  for I := A to C - B - 2 do begin
    F20[I].X := F20[I + B + 1].X;
    F20[I].Y := F20[I + B + 1].Y;
  end;
end;
end.
