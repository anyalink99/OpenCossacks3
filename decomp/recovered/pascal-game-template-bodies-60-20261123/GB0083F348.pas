unit GB0083F348;
interface
type TD0083E648 = class(TObject) constructor dep_0083E648(P0: Integer); end; TD0083E648C = class of TD0083E648;
type
TV0083F348 = class;
TW0083F348_1 = class;
TW0083F348_2 = class;
TV0083F348 = class(TObject)
  F4: Integer;
  Pad0: array[0..3] of Byte;
  FC: TW0083F348_1;
  function sub_0083F348: Integer;
end;
TW0083F348_1 = class(TObject)
  procedure dep_0089DD90(P0: TObject);
end;
TW0083F348_2 = class(TObject)

end;
var dep_0083779C: TD0083E648C;
implementation
constructor TD0083E648.dep_0083E648(P0: Integer);
begin end;
procedure TW0083F348_1.dep_0089DD90(P0: TObject);
begin end;
function TV0083F348.sub_0083F348: Integer;
var L0: TD0083E648;
begin
  L0 := dep_0083779C.dep_0083E648(F4);
  FC.dep_0089DD90(L0);
  Result := Integer(L0);
end;
end.
