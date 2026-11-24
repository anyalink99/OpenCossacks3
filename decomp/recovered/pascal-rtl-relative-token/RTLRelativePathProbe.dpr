library RTLRelativePathProbe;

uses
  SysUtils in 'SysUtils.pas';

function KeepRelativePath(const BaseName, DestName: string): string;
begin
  Result := ExtractRelativePath(BaseName, DestName);
end;

exports KeepRelativePath;

begin
end.
