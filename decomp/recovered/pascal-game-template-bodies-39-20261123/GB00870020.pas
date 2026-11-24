unit GB00870020;
interface
type TD0086E860 = class(TObject) constructor dep_0086E860; end; TD0086E860C = class of TD0086E860;
type
TW00870020_0 = class;
TV00870020 = class;
TW00870020_2 = class;
TW00870020_0 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: AnsiString;
  F18: TV00870020;
end;
TV00870020 = class(TObject)
  F4: TW00870020_2;
  function sub_00870020(const A: AnsiString): Integer;
end;
TW00870020_2 = class(TObject)
  procedure dep_0089DD90(P0: TObject);
end;
var dep_0086DCD8: TD0086E860C;
implementation
constructor TD0086E860.dep_0086E860;
begin end;
procedure TW00870020_2.dep_0089DD90(P0: TObject);
begin end;
function TV00870020.sub_00870020(const A: AnsiString): Integer;
var L0: TW00870020_0;
begin
  L0 := TW00870020_0(dep_0086DCD8.dep_0086E860);
  L0.F18 := Self;
  L0.F14 := A;
  F4.dep_0089DD90(L0);
  Result := Integer(L0);
end;
end.
