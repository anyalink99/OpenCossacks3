unit GB004EEC40;
interface
type TD004EE908 = class(TObject) constructor dep_004EE908(P0: TObject); end; TD004EE908C = class of TD004EE908;
type
TV004EEC40 = class;
TW004EEC40_1 = class;
TW004EEC40_2 = class;
TV004EEC40 = class(TObject)
  F4: TW004EEC40_1;
  function sub_004EEC40: Integer;
end;
TW004EEC40_1 = class(TObject)
  procedure dep_0089DD90(P0: TObject);
end;
TW004EEC40_2 = class(TObject)

end;
var dep_004E8530: TD004EE908C;
implementation
constructor TD004EE908.dep_004EE908(P0: TObject);
begin end;
procedure TW004EEC40_1.dep_0089DD90(P0: TObject);
begin end;
function TV004EEC40.sub_004EEC40: Integer;
var L0: TD004EE908;
begin
  L0 := dep_004E8530.dep_004EE908(Self);
  F4.dep_0089DD90(L0);
  Result := Integer(L0);
end;
end.
