unit GB00600A54;
interface
type
TW00600A54_0 = class;
TW00600A54_1 = class;
TW00600A54_2 = class;
TW00600A54_0 = class(TObject)
  Pad0: array[0..951] of Byte;
  F3BC: Byte;
end;
TW00600A54_1 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW00600A54_2;
end;
TW00600A54_2 = class(TObject)
  function dep_00710280: TW00600A54_0;
end;
TV00600A54 = class(TObject) function sub_00600A54: Byte; end;
function dep_00705944: TW00600A54_1;
implementation
function TW00600A54_2.dep_00710280: TW00600A54_0;
begin Result := nil; end;
function dep_00705944: TW00600A54_1;
begin Result := nil; end;
function TV00600A54.sub_00600A54: Byte;
begin
  Result := dep_00705944.F4C.dep_00710280.F3BC;
end;
end.
