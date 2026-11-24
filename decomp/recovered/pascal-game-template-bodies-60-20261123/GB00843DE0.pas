unit GB00843DE0;
interface
type TD008435C4 = class(TObject) constructor dep_008435C4(P0: Integer); end; TD008435C4C = class of TD008435C4;
type
TV00843DE0 = class;
TW00843DE0_1 = class;
TW00843DE0_2 = class;
TV00843DE0 = class(TObject)
  F4: Integer;
  Pad0: array[0..3] of Byte;
  FC: TW00843DE0_1;
  function sub_00843DE0: Integer;
end;
TW00843DE0_1 = class(TObject)
  procedure dep_0089DD90(P0: TObject);
end;
TW00843DE0_2 = class(TObject)

end;
var dep_00838818: TD008435C4C;
implementation
constructor TD008435C4.dep_008435C4(P0: Integer);
begin end;
procedure TW00843DE0_1.dep_0089DD90(P0: TObject);
begin end;
function TV00843DE0.sub_00843DE0: Integer;
var L0: TD008435C4;
begin
  L0 := dep_00838818.dep_008435C4(F4);
  FC.dep_0089DD90(L0);
  Result := Integer(L0);
end;
end.
