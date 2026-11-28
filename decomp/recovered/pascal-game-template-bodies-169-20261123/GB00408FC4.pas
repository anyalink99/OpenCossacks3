unit GB00408FC4;
interface
uses Windows;
function GetRValue(rgb: DWORD): Byte;
implementation
function GetRValue(rgb: DWORD): Byte;
begin
  Result := Byte(rgb);
end;
end.
