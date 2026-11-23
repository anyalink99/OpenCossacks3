unit GB005FACE0;
interface
type TD005FA3E8 = class(TObject) constructor dep_005FA3E8(P0: Integer; P1: Integer); end; TD005FA3E8C = class of TD005FA3E8;
type
TV005FACE0 = class(TObject) function sub_005FACE0: Integer; end;
var dep_005FA268: TD005FA3E8C;
var dep_009043E4: Integer;
implementation
constructor TD005FA3E8.dep_005FA3E8(P0: Integer; P1: Integer);
begin end;
function TV005FACE0.sub_005FACE0: Integer;
begin
  if dep_009043E4 = 0 then begin
dep_009043E4 := Integer(dep_005FA268.dep_005FA3E8(0, 0));
end;
  Result := dep_009043E4;
end;
end.
