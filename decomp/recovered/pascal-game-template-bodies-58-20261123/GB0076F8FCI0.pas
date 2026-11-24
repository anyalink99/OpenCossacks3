unit GB0076F8FCI0;
interface
type
TV0076F8FC = class;
TV0076F8FC = class(TObject)
  Pad0: array[0..683] of Byte;
  F2B0: Integer;
  procedure dep_0076F918(P0: Integer; P1: Integer; P2: Integer; P3: Integer);
  procedure sub_0076F8FC(A: Integer; B: Integer; S0: Integer);
end;
implementation
procedure TV0076F8FC.dep_0076F918(P0: Integer; P1: Integer; P2: Integer; P3: Integer);
begin end;
procedure TV0076F8FC.sub_0076F8FC(A: Integer; B: Integer; S0: Integer);
begin
  dep_0076F918(A, B, S0, (F2B0));
end;
end.
