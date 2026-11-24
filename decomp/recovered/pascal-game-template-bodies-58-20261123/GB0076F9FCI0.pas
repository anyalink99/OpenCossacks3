unit GB0076F9FCI0;
interface
type
TV0076F9FC = class;
TV0076F9FC = class(TObject)
  Pad0: array[0..683] of Byte;
  F2B0: Integer;
  procedure dep_0076FA18(P0: Integer; P1: Integer; P2: Integer; P3: Integer);
  procedure sub_0076F9FC(A: Integer; B: Integer; S0: Integer);
end;
implementation
procedure TV0076F9FC.dep_0076FA18(P0: Integer; P1: Integer; P2: Integer; P3: Integer);
begin end;
procedure TV0076F9FC.sub_0076F9FC(A: Integer; B: Integer; S0: Integer);
begin
  dep_0076FA18(A, B, S0, (F2B0));
end;
end.
