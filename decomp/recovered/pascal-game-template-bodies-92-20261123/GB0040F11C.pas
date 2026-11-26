// symbol=GB0040F11C.sub_0040F11C keep=@Outer
unit GB0040F11C;
interface
procedure Outer;
implementation
procedure Outer;
var P: PChar; C: Char; X: Integer; N: Integer;
  procedure sub_0040F11C;
  var S: PChar; SA: Pointer absolute S;
  begin
    S := P;
    while P^ = C do Inc(P);
    N := P - S + 1;
  end;
begin
  sub_0040F11C;
end;
end.
