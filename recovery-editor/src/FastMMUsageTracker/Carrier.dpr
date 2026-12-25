library Carrier;

uses
  FastMMUsageTracker;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TfFastMMUsageTracker;
    1: Result := @ShowFastMMUsageTracker;
  end;
end;

exports
  Keep;

begin
end.
