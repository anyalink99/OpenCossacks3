unit GB00717ABC;
interface
type
TX = class(TObject)
  Pad0: array[0..$74-5] of Byte;
  F74: Boolean;
  Pad1: array[0..$1D1-$75-1] of Byte;
  F1D1: Boolean;
  F1D2: Boolean;
  procedure dep_00717A74(B: Boolean);
  procedure SetUseProgressPlayersThread(Value: Boolean);
end;
implementation
procedure TX.dep_00717A74(B: Boolean); begin end;
procedure TX.SetUseProgressPlayersThread(Value: Boolean);
begin
  F1D2 := Value;
  dep_00717A74(F1D1 and F1D2 and F74);
end;
end.
