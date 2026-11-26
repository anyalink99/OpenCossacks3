unit GB00754E1C;
//SYM TX.sub_00754E1C
interface
type
TX = class(TObject)
  F4: Pointer;
  F8: Pointer;
  function sub_00754E1C: TObject;
end;
var dep_00754210: TClass;
procedure dep_0089DD90(O: Pointer; P: Pointer);
implementation
procedure dep_0089DD90(O: Pointer; P: Pointer); begin end;
function TX.sub_00754E1C: TObject;
begin
  Result := dep_00754210.Create;
  dep_0089DD90(F8, Result);
end;
end.
