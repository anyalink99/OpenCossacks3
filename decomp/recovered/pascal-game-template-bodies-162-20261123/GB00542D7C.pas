unit GB00542D7C;
interface
type
TOw = class(TObject)
  procedure Outer;
end;
procedure dep_00437770(A: Pointer; B: Integer);
implementation
procedure dep_00437770(A: Pointer; B: Integer); begin end;
procedure TOw.Outer;
var L: Pointer;
  procedure sub_00542D7C(P: Integer);
  begin
    repeat dep_00437770(L, P); until True;
  end;
begin
  L := nil;
  sub_00542D7C(0);
end;
end.
