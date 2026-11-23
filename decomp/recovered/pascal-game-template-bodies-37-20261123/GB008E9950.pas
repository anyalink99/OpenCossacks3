unit GB008E9950;
interface
type TD008E998C = class(TObject) constructor dep_008E998C(P0: Integer); end; TD008E998CC = class of TD008E998C;
type
TV008E9950 = class(TObject) procedure sub_008E9950; end;
var dep_00906060: Integer;
var dep_008E940C: TD008E998CC;
implementation
constructor TD008E998C.dep_008E998C(P0: Integer);
begin end;
procedure TV008E9950.sub_008E9950;
begin
  if dep_00906060 <> 0 then Exit;
  dep_00906060 := Integer(dep_008E940C.dep_008E998C(0));
end;
end.
