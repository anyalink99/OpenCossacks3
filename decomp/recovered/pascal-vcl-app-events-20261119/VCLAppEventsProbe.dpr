library VCLAppEventsProbe;

uses
  AppEvnts, SysUtils;

function KeepApplicationEvents(out AbortClass: TClass): TClass;
begin
  AbortClass := EAbort;
  Result := TCustomApplicationEvents;
end;

exports
  KeepApplicationEvents;

begin
end.
