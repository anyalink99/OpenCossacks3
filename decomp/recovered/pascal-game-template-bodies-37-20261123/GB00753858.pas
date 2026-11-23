unit GB00753858;
interface
type
TW00753858_0 = class;
TV00753858 = class;
TW00753858_0 = class(TObject)
  Pad0: array[0..163] of Byte;
  FA8: Integer;
end;
TV00753858 = class(TObject)
  function dep_00753820: TW00753858_0;
  function sub_00753858: Integer;
end;
implementation
function TV00753858.dep_00753820: TW00753858_0;
begin Result := nil; end;
function TV00753858.sub_00753858: Integer;
begin
  Result := dep_00753820.FA8;
end;
end.
