library Carrier;

uses
  debug;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TfrmDebug;
    1: Result := @_Assert;
    2: Result := @DebugState;
    3: Assert(TObject(nil), 0, '');
  end;
end;

exports
  Keep;

begin
end.
