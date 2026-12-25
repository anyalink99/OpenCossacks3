library Carrier;

uses
  XTrackPoint;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXTrackPointPointInfo;
    1: Result := TXTrackPoint;
    2: Result := @TXTrackPoint.GetCurrentAnimation;
  end;
end;

exports
  Keep;

begin
end.
