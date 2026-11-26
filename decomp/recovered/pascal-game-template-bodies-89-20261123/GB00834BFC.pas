unit GB00834BFC;
interface
type
TS = set of 0..7;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TS;
  Pad1: array[0..$18-$D-1] of Byte;
  F18: Single;
  F1C: Integer;
  procedure sub_00834BFC(V: Single);
end;
implementation
procedure TX.sub_00834BFC(V: Single);
begin
  if F1C <> V then begin
    FC := FC + [2];
    F18 := V;
  end;
end;
end.
