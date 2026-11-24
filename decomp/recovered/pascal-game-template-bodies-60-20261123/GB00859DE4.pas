unit GB00859DE4;
interface
type TD008591D0 = class(TObject) constructor dep_008591D0(P0: TObject); end; TD008591D0C = class of TD008591D0;
type
TV00859DE4 = class;
TW00859DE4_1 = class;
TW00859DE4_2 = class;
TV00859DE4 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TW00859DE4_1;
  function sub_00859DE4: Integer;
end;
TW00859DE4_1 = class(TObject)
  procedure dep_0089DD90(P0: TObject);
end;
TW00859DE4_2 = class(TObject)

end;
var dep_00857D90: TD008591D0C;
implementation
constructor TD008591D0.dep_008591D0(P0: TObject);
begin end;
procedure TW00859DE4_1.dep_0089DD90(P0: TObject);
begin end;
function TV00859DE4.sub_00859DE4: Integer;
var L0: TD008591D0;
begin
  L0 := dep_00857D90.dep_008591D0(Self);
  F14.dep_0089DD90(L0);
  Result := Integer(L0);
end;
end.
