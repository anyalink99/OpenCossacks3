unit GB008E9374;
interface
type TD00474E04 = class(TObject) constructor dep_00474E04(P0: Integer); end; TD00474E04C = class of TD00474E04;
type
TV008E9374 = class(TObject) function sub_008E9374: Integer; end;
var dep_008E91BC: TD00474E04C;
var dep_00906058: Integer;
implementation
constructor TD00474E04.dep_00474E04(P0: Integer);
begin end;
function TV008E9374.sub_008E9374: Integer;
begin
  if dep_00906058 = 0 then begin
dep_00906058 := Integer(dep_008E91BC.dep_00474E04(0));
end;
  Result := dep_00906058;
end;
end.
