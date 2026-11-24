unit GB00599930;
interface
type TD00597D34 = class(TObject) constructor dep_00597D34(P0: TObject); end; TD00597D34C = class of TD00597D34;
type
TV00599930 = class;
TW00599930_1 = class;
TW00599930_2 = class;
TV00599930 = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: TW00599930_1;
  function sub_00599930: Integer;
end;
TW00599930_1 = class(TObject)
  procedure dep_00424BA4(P0: TObject);
end;
TW00599930_2 = class(TObject)

end;
var dep_00597800: TD00597D34C;
implementation
constructor TD00597D34.dep_00597D34(P0: TObject);
begin end;
procedure TW00599930_1.dep_00424BA4(P0: TObject);
begin end;
function TV00599930.sub_00599930: Integer;
var L0: TD00597D34;
begin
  L0 := dep_00597800.dep_00597D34(Self);
  F30.dep_00424BA4(L0);
  Result := Integer(L0);
end;
end.
