unit GB00753844;
interface
type
TW00753844_0 = class;
TV00753844 = class;
TW00753844_0 = class(TObject)
  Pad0: array[0..159] of Byte;
  FA4: Integer;
end;
TV00753844 = class(TObject)
  function dep_00753820: TW00753844_0;
  function sub_00753844: Integer;
end;
implementation
function TV00753844.dep_00753820: TW00753844_0;
begin Result := nil; end;
function TV00753844.sub_00753844: Integer;
begin
  Result := dep_00753820.FA4;
end;
end.
