unit GB008C9798;
interface
type TD00474E04 = class(TObject) constructor dep_00474E04(P0: Integer); end; TD00474E04C = class of TD00474E04;
type
TV008C9798 = class(TObject) function sub_008C9798: Integer; end;
var dep_008C92E4: TD00474E04C;
var dep_009059C4: Integer;
implementation
constructor TD00474E04.dep_00474E04(P0: Integer);
begin end;
function TV008C9798.sub_008C9798: Integer;
begin
  if dep_009059C4 = 0 then begin
dep_009059C4 := Integer(dep_008C92E4.dep_00474E04(0));
end;
  Result := dep_009059C4;
end;
end.
