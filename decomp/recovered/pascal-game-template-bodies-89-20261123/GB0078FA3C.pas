unit GB0078FA3C;
interface
type
TD007910C0 = class(TObject)
  constructor dep_007910C0(O: TObject);
end;
TD007910C0C = class of TD007910C0;
TX = class(TObject)
  Pad0: array[0..$A8-5] of Byte;
  FA8: TD007910C0;
  function sub_0078FA3C: TD007910C0;
end;
var dep_00789AEC: TD007910C0C;
implementation
constructor TD007910C0.dep_007910C0(O: TObject); begin end;
function TX.sub_0078FA3C: TD007910C0;
begin
  if FA8 = nil then FA8 := dep_00789AEC.dep_007910C0(Self);
  Result := FA8;
end;
end.
