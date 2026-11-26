unit GB007CFE74;
interface
type
TD007D2B88 = class(TObject)
  constructor dep_007D2B88(O: TObject);
end;
TD007D2B88C = class of TD007D2B88;
TX = class(TObject)
  Pad0: array[0..$CC-5] of Byte;
  FCC: TObject;
  function sub_007CFE74: TObject;
end;
var dep_007D07F0: TD007D2B88C;
    dep_008FA5D8: TObject;
implementation
constructor TD007D2B88.dep_007D2B88(O: TObject); begin end;
function TX.sub_007CFE74: TObject;
begin
  if FCC = dep_008FA5D8 then FCC := dep_007D07F0.dep_007D2B88(Self);
  Result := FCC;
end;
end.
