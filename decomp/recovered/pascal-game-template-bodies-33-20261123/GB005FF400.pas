unit GB005FF400;
interface
type
TW005FF400_0 = class;
TW005FF400_1 = class;
TW005FF400_2 = class;
TW005FF400_0 = class(TObject)
  Pad0: array[0..271] of Byte;
  F114: Byte;
end;
TW005FF400_1 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW005FF400_2;
end;
TW005FF400_2 = class(TObject)
  function dep_00710280: TW005FF400_0;
end;
TV005FF400 = class(TObject) function sub_005FF400: Byte; end;
function dep_00705944: TW005FF400_1;
implementation
function TW005FF400_2.dep_00710280: TW005FF400_0;
begin Result := nil; end;
function dep_00705944: TW005FF400_1;
begin Result := nil; end;
function TV005FF400.sub_005FF400: Byte;
begin
  Result := dep_00705944.F4C.dep_00710280.F114;
end;
end.
