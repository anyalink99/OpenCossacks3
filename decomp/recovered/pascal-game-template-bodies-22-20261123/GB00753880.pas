unit GB00753880;
interface
type
TW00753880_0 = class;
TV00753880 = class;
TW00753880_0 = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: Integer;
end;
TV00753880 = class(TObject)
  function dep_00753814: TW00753880_0;
  function sub_00753880: Integer;
end;
implementation
function TV00753880.dep_00753814: TW00753880_0;
begin Result := nil; end;
function TV00753880.sub_00753880: Integer;
begin
  Result := dep_00753814.F30;
end;
end.
