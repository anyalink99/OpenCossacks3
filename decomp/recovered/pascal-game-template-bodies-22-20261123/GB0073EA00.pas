unit GB0073EA00;
interface
type
TW0073EA00_0 = class;
TV0073EA00 = class;
TW0073EA00_0 = class(TObject)
  Pad0: array[0..175] of Byte;
  FB4: Integer;
end;
TV0073EA00 = class(TObject)
  function dep_0073EA48: TW0073EA00_0;
  function sub_0073EA00: Integer;
end;
implementation
function TV0073EA00.dep_0073EA48: TW0073EA00_0;
begin Result := nil; end;
function TV0073EA00.sub_0073EA00: Integer;
begin
  Result := dep_0073EA48.FB4;
end;
end.
