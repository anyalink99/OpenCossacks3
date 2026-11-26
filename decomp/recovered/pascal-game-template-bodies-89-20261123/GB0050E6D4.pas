unit GB0050E6D4;
//SYM sub_0050E6D4
interface
type
TE = record A, B, C: Integer; end;
TR = array[0..3] of TE;
procedure sub_0050E6D4(const S: TR; var D: TR);
implementation
procedure sub_0050E6D4(const S: TR; var D: TR);
var I: Integer;
begin
  D := S;
  for I := 0 to 3 do D[I].B := 0;
end;
end.
