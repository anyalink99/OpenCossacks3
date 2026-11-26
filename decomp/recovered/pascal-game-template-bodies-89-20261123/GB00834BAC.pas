unit GB00834BAC;
//SYM TX.SetFrequency
interface
type
TS8 = set of 0..7;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TS8;
  Pad1: array[0..$1C-$D-1] of Byte;
  F1C: Integer;
  procedure SetFrequency(V: Integer);
end;
implementation
procedure TX.SetFrequency(V: Integer);
begin
  if V <> F1C then begin
    FC := FC + [2];
    F1C := V;
  end;
end;
end.
