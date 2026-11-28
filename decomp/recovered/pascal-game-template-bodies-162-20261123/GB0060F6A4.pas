unit GB0060F6A4;
interface
var
  dep_009048D4: Integer;
  dep_009048D8: Integer;
  G: Int64 absolute dep_009048D4;
procedure sub_0060F6A4(A: Integer); stdcall;
implementation
procedure sub_0060F6A4(A: Integer); stdcall;
begin
  G := A;
end;
initialization
  dep_009048D8 := 0;
end.
