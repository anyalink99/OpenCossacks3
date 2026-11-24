unit GB00599494;
interface
type TD00597A3C = class(TObject) constructor dep_00597A3C(P0: TObject); end; TD00597A3CC = class of TD00597A3C;
type
TV00599494 = class;
TW00599494_1 = class;
TW00599494_2 = class;
TV00599494 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW00599494_1;
  function sub_00599494: Integer;
end;
TW00599494_1 = class(TObject)
  procedure dep_00424BA4(P0: TObject);
end;
TW00599494_2 = class(TObject)

end;
var dep_00597700: TD00597A3CC;
implementation
constructor TD00597A3C.dep_00597A3C(P0: TObject);
begin end;
procedure TW00599494_1.dep_00424BA4(P0: TObject);
begin end;
function TV00599494.sub_00599494: Integer;
var L0: TD00597A3C;
begin
  L0 := dep_00597700.dep_00597A3C(Self);
  FC.dep_00424BA4(L0);
  Result := Integer(L0);
end;
end.
