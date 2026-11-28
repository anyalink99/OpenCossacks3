unit GB0050FED0;
interface
type
TE = record A, B, C: Integer; end;
TR = record F0: Integer; E: array[0..3] of TE; end;
procedure sub_0050FED0(var R: TR);
implementation
procedure sub_0050FED0(var R: TR);
var I, T: Integer;
begin
  while False and (@T = nil) do ;
  for I := 0 to 3 do
  begin
    T := R.E[I].A;
    R.E[I].A := R.E[I].B;
    R.E[I].B := T;
  end;
end;
end.
