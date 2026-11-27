unit GB004043E0;
interface
type
  HKEY = LongWord;
var
  dep_008F2024: Word;
function dep_004013F8(hKey: HKEY; lpSubKey: PChar; ulOptions, samDesired: LongWord; var phkResult: HKEY): Longint; stdcall;
function dep_00401400(hKey: HKEY; lpValueName: PChar; lpReserved: Pointer; lpType: Pointer; lpData: PByte; lpcbData: PLongint): Integer; stdcall;
function dep_004013F0(hKey: HKEY): Longint; stdcall;
procedure _FpuMaskInit;
implementation
function dep_004013F8(hKey: HKEY; lpSubKey: PChar; ulOptions, samDesired: LongWord; var phkResult: HKEY): Longint; stdcall; begin Result := 0; end;
function dep_00401400(hKey: HKEY; lpValueName: PChar; lpReserved: Pointer; lpType: Pointer; lpData: PByte; lpcbData: PLongint): Integer; stdcall; begin Result := 0; end;
function dep_004013F0(hKey: HKEY): Longint; stdcall; begin Result := 0; end;
procedure _FpuMaskInit;
const
  HKEY_LOCAL_MACHINE = HKEY($80000002);
  KEY_QUERY_VALUE    = $00000001;
  REG_DWORD          = 4;
  FPUMASKKEY  = 'SOFTWARE\Unicorn\Unicor\RTL';
  FPUMASKNAME = 'FPUMaskValue';
var
  phkResult: LongWord;
  lpData, DataSize: Longint;
begin
  lpData := dep_008F2024;

  if dep_004013F8(HKEY_LOCAL_MACHINE, FPUMASKKEY, 0, KEY_QUERY_VALUE, phkResult) = 0 then
  try
    DataSize := Sizeof(lpData);
    dep_00401400(phkResult, FPUMASKNAME, nil,  nil, @lpData, @DataSize);
  finally
    dep_004013F0(phkResult);
  end;
  dep_008F2024 := (dep_008F2024 and $ffc0) or (lpData and $3f);
end;
end.
