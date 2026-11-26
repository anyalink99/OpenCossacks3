unit GB004D2CF8;
interface
type
TQ = class(TObject)
  procedure dep_004D12D8;
end;
TX = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TQ;
  Pad1: array[0..$58-$34-1] of Byte;
  F58: Integer;
  procedure SetV(V: Integer);
end;
implementation
procedure TQ.dep_004D12D8; begin end;
procedure TX.SetV(V: Integer);
begin
  if F58 <> V then begin
    F58 := V;
    if F58 < 1 then F58 := 1;
    if F58 > 4 then F58 := 4;
    F30.dep_004D12D8;
  end;
end;
end.
