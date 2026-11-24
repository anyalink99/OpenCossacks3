unit GB00617E38;
interface
type TD00616188 = class(TObject) constructor dep_00616188(P0: TObject); end; TD00616188C = class of TD00616188;
type
TV00617E38 = class;
TW00617E38_1 = class;
TW00617E38_2 = class;
TV00617E38 = class(TObject)
  F4: TW00617E38_1;
  function sub_00617E38: Integer;
end;
TW00617E38_1 = class(TObject)
  procedure dep_0089DD90(P0: TObject);
end;
TW00617E38_2 = class(TObject)

end;
var dep_00611FD4: TD00616188C;
implementation
constructor TD00616188.dep_00616188(P0: TObject);
begin end;
procedure TW00617E38_1.dep_0089DD90(P0: TObject);
begin end;
function TV00617E38.sub_00617E38: Integer;
var L0: TD00616188;
begin
  L0 := dep_00611FD4.dep_00616188(Self);
  F4.dep_0089DD90(L0);
  Result := Integer(L0);
end;
end.
