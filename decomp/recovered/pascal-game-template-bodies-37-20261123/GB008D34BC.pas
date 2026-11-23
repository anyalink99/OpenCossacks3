unit GB008D34BC;
interface
type TD008D34FC = class(TObject) constructor dep_008D34FC(P0: Integer); end; TD008D34FCC = class of TD008D34FC;
type
TV008D34BC = class(TObject) function sub_008D34BC: Integer; end;
var dep_008D32E4: TD008D34FCC;
var dep_00905C68: Integer;
implementation
constructor TD008D34FC.dep_008D34FC(P0: Integer);
begin end;
function TV008D34BC.sub_008D34BC: Integer;
begin
  if dep_00905C68 = 0 then begin
dep_00905C68 := Integer(dep_008D32E4.dep_008D34FC(0));
end;
  Result := dep_00905C68;
end;
end.
