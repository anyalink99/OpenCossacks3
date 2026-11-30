unit GB0050FED0f3;
interface
type
TE = record X, Y, Z: Single; end;
TR = record F0: Integer; E: array[0..3] of TE; end;
procedure sub_0050FED0(var R: TR);
implementation
procedure sub_0050FED0(var R: TR);
var I: Integer; T: Single;
begin
  for I := 0 to 3 do
  begin
    T := R.E[I].X;
    R.E[I].X := R.E[I].Y;
    R.E[I].Y := T;
  end;
end;
end.
