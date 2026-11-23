unit GB0073EA34;
interface
type
TW0073EA34_0 = class;
TV0073EA34 = class;
TW0073EA34_0 = class(TObject)
  Pad0: array[0..195] of Byte;
  FC8: Integer;
end;
TV0073EA34 = class(TObject)
  function dep_0073EA48: TW0073EA34_0;
  function sub_0073EA34: Integer;
end;
implementation
function TV0073EA34.dep_0073EA48: TW0073EA34_0;
begin Result := nil; end;
function TV0073EA34.sub_0073EA34: Integer;
begin
  Result := dep_0073EA48.FC8;
end;
end.
