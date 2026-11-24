unit GB00844234;
interface
type TD00843C00 = class(TObject) constructor dep_00843C00(P0: Integer); end; TD00843C00C = class of TD00843C00;
type
TV00844234 = class;
TW00844234_1 = class;
TW00844234_2 = class;
TV00844234 = class(TObject)
  F4: Integer;
  Pad0: array[0..3] of Byte;
  FC: TW00844234_1;
  function sub_00844234: Integer;
end;
TW00844234_1 = class(TObject)
  procedure dep_0089DD90(P0: TObject);
end;
TW00844234_2 = class(TObject)

end;
var dep_008388C8: TD00843C00C;
implementation
constructor TD00843C00.dep_00843C00(P0: Integer);
begin end;
procedure TW00844234_1.dep_0089DD90(P0: TObject);
begin end;
function TV00844234.sub_00844234: Integer;
var L0: TD00843C00;
begin
  L0 := dep_008388C8.dep_00843C00(F4);
  FC.dep_0089DD90(L0);
  Result := Integer(L0);
end;
end.
