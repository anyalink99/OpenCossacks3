unit GB0073EA20;
interface
type
TW0073EA20_0 = class;
TW0073EA20_1 = class;
TV0073EA20 = class;
TW0073EA20_0 = class(TObject)
  Pad0: array[0..215] of Byte;
  FDC: Integer;
end;
TW0073EA20_1 = class(TObject)
  function dep_007101F0: TW0073EA20_0;
end;
TV0073EA20 = class(TObject)
  F4: TW0073EA20_1;
  function sub_0073EA20: Integer;
end;
implementation
function TW0073EA20_1.dep_007101F0: TW0073EA20_0;
begin Result := nil; end;
function TV0073EA20.sub_0073EA20: Integer;
begin
  Result := F4.dep_007101F0.FDC;
end;
end.
