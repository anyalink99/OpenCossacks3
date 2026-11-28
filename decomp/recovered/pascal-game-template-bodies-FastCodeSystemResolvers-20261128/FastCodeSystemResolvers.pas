unit FastCodeSystemResolvers;
interface
procedure KeepUnit;

var dep_008FFC44: Pointer;
var dep_008FFC48: Pointer;
var dep_008FFC4C: Pointer;

implementation
uses Windows;

procedure KeepUnit; begin end;

initialization
  dep_008FFC44 := GetProcAddress(GetModuleHandleA('kernel32.dll'), 'GetProcessDEPPolicy');
  dep_008FFC48 := GetProcAddress(GetModuleHandleA('kernel32.dll'), 'SetProcessDEPPolicy');
  dep_008FFC4C := GetProcAddress(GetModuleHandleA('kernel32.dll'), 'GetSystemDEPPolicy');
end.
