library RTLResourceLookupProbe;

uses
  SysUtils in '..\pascal-fast-rtl-123\SysUtils.pas';

function KeepLoadStr(Ident: Integer): string;
begin
  Result := SysUtils.LoadStr(Ident);
end;

exports KeepLoadStr;

begin
end.
