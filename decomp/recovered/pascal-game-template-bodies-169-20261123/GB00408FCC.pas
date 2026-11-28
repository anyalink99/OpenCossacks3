unit GB00408FCC;
interface
uses Windows;
function GetBValue(rgb: DWORD): Byte;
implementation
function GetBValue(rgb: DWORD): Byte;
begin
  Result := Byte(rgb shr 16);
end;
end.
