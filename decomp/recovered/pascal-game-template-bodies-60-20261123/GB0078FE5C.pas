unit GB0078FE5C;
interface
type TD0078E4C0 = class(TObject) constructor dep_0078E4C0(P0: TObject); end; TD0078E4C0C = class of TD0078E4C0;
type
TV0078FE5C = class;
TW0078FE5C_1 = class;
TW0078FE5C_2 = class;
TV0078FE5C = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: TW0078FE5C_1;
  function sub_0078FE5C: Integer;
end;
TW0078FE5C_1 = class(TObject)
  procedure dep_0089DF80(P0: Integer; P1: TObject);
end;
TW0078FE5C_2 = class(TObject)

end;
var dep_00789980: TD0078E4C0C;
implementation
constructor TD0078E4C0.dep_0078E4C0(P0: TObject);
begin end;
procedure TW0078FE5C_1.dep_0089DF80(P0: Integer; P1: TObject);
begin end;
function TV0078FE5C.sub_0078FE5C: Integer;
var L0: TD0078E4C0;
begin
  L0 := dep_00789980.dep_0078E4C0(Self);
  F30.dep_0089DF80(0, L0);
  Result := Integer(L0);
end;
end.
