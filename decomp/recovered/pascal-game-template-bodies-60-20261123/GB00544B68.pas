unit GB00544B68;
interface
type TD00410DD4 = class(TObject) constructor dep_00410DD4(P0: Integer); end; TD00410DD4C = class of TD00410DD4;
var dep_00544B04: TD00410DD4C;
procedure dep_00404D54(P0: TObject);
procedure sub_00544B68(A: Boolean; B: Integer);
implementation
constructor TD00410DD4.dep_00410DD4(P0: Integer);
begin end;
procedure dep_00404D54(P0: TObject);
begin end;
procedure sub_00544B68(A: Boolean; B: Integer);
begin
  if A then Exit;
  dep_00404D54(dep_00544B04.dep_00410DD4(B));
end;
end.
