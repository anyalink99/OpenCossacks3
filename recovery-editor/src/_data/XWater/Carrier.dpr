library Carrier;

uses
  XWater;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := @ctXWaterReflectionMode;
    1: Result := TXWaterManager;
    2: Result := TXWaterItem;
    3: Result := TXWaterCollection;
    4: Result := TypeInfo(TXWaterManager);
    5: Result := TypeInfo(TXWaterItem);
  end;
end;

exports
  Keep;

begin
end.
