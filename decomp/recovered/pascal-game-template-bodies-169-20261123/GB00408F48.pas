unit GB00408F48;
interface
uses Windows;
function UnlockResource(hResData: THandle): BOOL;
implementation
function UnlockResource(hResData: THandle): BOOL;
begin
  Result := False;
end;
end.
