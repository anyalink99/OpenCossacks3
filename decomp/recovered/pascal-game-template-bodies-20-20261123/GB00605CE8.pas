unit GB00605CE8;
interface
type
TW00605CE8_0 = class;
TV00605CE8 = class;
TW00605CE8_0 = class(TObject)
  function dep_00425DDC: Integer;
end;
TV00605CE8 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW00605CE8_0;
  Pad1: array[0..3] of Byte;
  F14: Integer;
  function sub_00605CE8: Integer;
end;
implementation
function TW00605CE8_0.dep_00425DDC: Integer;
begin Result := 0; end;
function TV00605CE8.sub_00605CE8: Integer;
begin
  if FC.dep_00425DDC > 0 then begin
F14 := (FC.dep_00425DDC - 1);
end;
  Result := F14;
end;
end.
