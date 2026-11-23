unit GB00605CCC;
interface
type
TW00605CCC_0 = class;
TV00605CCC = class;
TW00605CCC_0 = class(TObject)
  function dep_00425DDC: Integer;
end;
TV00605CCC = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW00605CCC_0;
  Pad1: array[0..3] of Byte;
  F14: Integer;
  function sub_00605CCC: Integer;
end;
implementation
function TW00605CCC_0.dep_00425DDC: Integer;
begin Result := 0; end;
function TV00605CCC.sub_00605CCC: Integer;
begin
  if FC.dep_00425DDC > 0 then begin
F14 := 0;
end;
  Result := F14;
end;
end.
