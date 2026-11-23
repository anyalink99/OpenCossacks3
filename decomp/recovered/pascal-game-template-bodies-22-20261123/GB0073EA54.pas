unit GB0073EA54;
interface
type
TW0073EA54_0 = class;
TV0073EA54 = class;
TW0073EA54_0 = class(TObject)
  Pad0: array[0..183] of Byte;
  FBC: Integer;
end;
TV0073EA54 = class(TObject)
  function dep_0073EA48: TW0073EA54_0;
  function sub_0073EA54: Integer;
end;
implementation
function TV0073EA54.dep_0073EA48: TW0073EA54_0;
begin Result := nil; end;
function TV0073EA54.sub_0073EA54: Integer;
begin
  Result := dep_0073EA48.FBC;
end;
end.
