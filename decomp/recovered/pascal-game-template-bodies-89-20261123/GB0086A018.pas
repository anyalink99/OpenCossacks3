unit GB0086A018;
interface
type
TEv = procedure(Sender: TObject; X: Integer; B: Byte; A1, A2: Integer) of object;
TX = class(TObject)
  Pad0: array[0..$128-5] of Byte;
  F128: TEv;
  procedure sub_0086A018(B: Byte; X: Integer; A1, A2: Integer);
end;
implementation
procedure TX.sub_0086A018(B: Byte; X: Integer; A1, A2: Integer);
var BA: Byte absolute B;
begin
  if Assigned(F128) then F128(Self, X, B, A1, A2);
end;
end.
