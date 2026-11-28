unit GB00607C50;
interface
var dep_00904458: Pointer;
function dep_004082B4(lpModuleName: PChar): Cardinal; stdcall;
function dep_004082BC(hModule: Cardinal; lpProcName: PChar): Pointer; stdcall;
procedure sub_00607C50;
implementation
function dep_004082B4(lpModuleName: PChar): Cardinal; stdcall; begin Result := 0; end;
function dep_004082BC(hModule: Cardinal; lpProcName: PChar): Pointer; stdcall; begin Result := nil; end;
procedure sub_00607C50;
begin end;
initialization
  dep_00904458 := dep_004082BC(dep_004082B4('kernel32.dll'), 'GlobalMemoryStatusEx');
end.
