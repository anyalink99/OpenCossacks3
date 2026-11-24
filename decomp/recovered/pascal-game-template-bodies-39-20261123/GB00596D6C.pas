unit GB00596D6C;
interface
type TD00595790 = class(TObject) constructor dep_00595790(P0: Integer); end; TD00595790C = class of TD00595790;
type
TW00596D6C_0 = class;
TV00596D6C = class;
TW00596D6C_2 = class;
TW00596D6C_0 = class(TObject)
  Pad0: array[0..183] of Byte;
  FBC: TV00596D6C;
end;
TV00596D6C = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TW00596D6C_2;
  function sub_00596D6C: Integer;
end;
TW00596D6C_2 = class(TObject)
  procedure dep_0089DD90(P0: TObject);
end;
var dep_005949A8: TD00595790C;
procedure dep_00595830(P0: TObject);
implementation
constructor TD00595790.dep_00595790(P0: Integer);
begin end;
procedure TW00596D6C_2.dep_0089DD90(P0: TObject);
begin end;
procedure dep_00595830(P0: TObject);
begin end;
function TV00596D6C.sub_00596D6C: Integer;
var L0: TW00596D6C_0;
begin
  L0 := TW00596D6C_0(dep_005949A8.dep_00595790(0));
  dep_00595830(L0);
  L0.FBC := Self;
  F14.dep_0089DD90(L0);
  Result := Integer(L0);
end;
end.
