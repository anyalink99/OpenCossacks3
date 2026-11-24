unit GB0078DEB0;
interface
type TD0078D968 = class(TObject) constructor dep_0078D968(P0: TObject; P1: Integer); end; TD0078D968C = class of TD0078D968;
type
TV0078DEB0 = class;
TW0078DEB0_1 = class;
TW0078DEB0_2 = class;
TV0078DEB0 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW0078DEB0_1;
  function sub_0078DEB0(A: Integer): Integer;
end;
TW0078DEB0_1 = class(TObject)
  procedure dep_0089DD90(P0: TObject);
end;
TW0078DEB0_2 = class(TObject)

end;
var dep_00789A2C: TD0078D968C;
implementation
constructor TD0078D968.dep_0078D968(P0: TObject; P1: Integer);
begin end;
procedure TW0078DEB0_1.dep_0089DD90(P0: TObject);
begin end;
function TV0078DEB0.sub_0078DEB0(A: Integer): Integer;
var L0: TD0078D968;
begin
  L0 := dep_00789A2C.dep_0078D968(Self, A);
  F18.dep_0089DD90(L0);
  Result := Integer(L0);
end;
end.
