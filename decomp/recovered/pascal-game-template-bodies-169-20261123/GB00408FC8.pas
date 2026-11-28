unit GB00408FC8;
interface
uses Windows;
function GetGValue(rgb: DWORD): Byte;
implementation
function GetGValue(rgb: DWORD): Byte;
begin
  Result := Byte(rgb shr 8);
end;
end.
