unit GB00880354;
interface
type
TC = record R, G, B, A: Single; end;
TY = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TC;
  procedure dep_004E9A90(const C: TC);
end;
TX = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: TY;
  procedure SetC(V: TY);
end;
implementation
procedure TY.dep_004E9A90(const C: TC); begin end;
procedure TX.SetC(V: TY);
begin
  if V <> F34 then F34.dep_004E9A90(V.F18);
end;
end.
