{$H+,I-,R-,O+,W-}
unit GB00406FAC_U71;
interface
type
  TWin32FindData = packed record
    dwFileAttributes: Integer;
    ftCreationTime: Int64;
    ftLastAccessTime: Int64;
    ftLastWriteTime: Int64;
    nFileSizeHigh: Integer;
    nFileSizeLow: Integer;
    dwReserved0: Integer;
    dwReserved1: Integer;
    cFileName: array[0..259] of Char;
    cAlternateFileName: array[0..13] of Char;
  end;
const
  kernel = 'kernel32.dll';
  MAX_PATH                 = 260;
function dep_00401348(lpsz: PChar): PChar; stdcall;
function dep_00401370(FindFile: Integer): LongBool; stdcall;
function dep_00401378(FileName: PChar; var FindFileData: TWIN32FindData): Integer; stdcall;
function dep_00401398(Locale: Longint; LCType: Longint; lpLCData: PChar; cchData: Integer): Integer; stdcall;
function dep_004013A0(Module: Integer; Filename: PChar;
  Size: Integer): Integer; stdcall;
function dep_004013A8(ModuleName: PChar): Integer; stdcall;
function dep_004013B0(Module: Integer; ProcName: PChar): Pointer; stdcall;
function dep_004013C0: Longint; stdcall;
function dep_004013C8(LibName: PChar; hFile: Longint; Flags: Longint): Longint; stdcall;
function dep_004013D8(lpString1, lpString2: PChar;
  iMaxLength: Integer): PChar; stdcall;
function dep_004013E0(lpString: PChar): Integer; stdcall;
function dep_004013F0(hKey: Integer): Longint; stdcall;
function dep_004013F8(hKey: LongWord; lpSubKey: PChar; ulOptions,
  samDesired: LongWord; var phkResult: LongWord): Longint; stdcall;
function dep_00401400(hKey: LongWord; lpValueName: PChar;
  lpReserved: Pointer; lpType: Pointer; lpData: PChar; lpcbData: Pointer): Integer; stdcall;
function LoadResourceModule(ModuleName: PChar; CheckOwner: Boolean = True): LongWord;
implementation
function dep_00401348(lpsz: PChar): PChar; stdcall;
begin
end;
function dep_00401370(FindFile: Integer): LongBool; stdcall;
begin
end;
function dep_00401378(FileName: PChar; var FindFileData: TWIN32FindData): Integer; stdcall;
begin
end;
function dep_00401398(Locale: Longint; LCType: Longint; lpLCData: PChar; cchData: Integer): Integer; stdcall;
begin
end;
function dep_004013A0(Module: Integer; Filename: PChar;
  Size: Integer): Integer; stdcall;
begin
end;
function dep_004013A8(ModuleName: PChar): Integer; stdcall;
begin
end;
function dep_004013B0(Module: Integer; ProcName: PChar): Pointer; stdcall;
begin
end;
function dep_004013C0: Longint; stdcall;
begin
end;
function dep_004013C8(LibName: PChar; hFile: Longint; Flags: Longint): Longint; stdcall;
begin
end;
function dep_004013D8(lpString1, lpString2: PChar;
  iMaxLength: Integer): PChar; stdcall;
begin
end;
function dep_004013E0(lpString: PChar): Integer; stdcall;
begin
end;
function dep_004013F0(hKey: Integer): Longint; stdcall;
begin
end;
function dep_004013F8(hKey: LongWord; lpSubKey: PChar; ulOptions,
  samDesired: LongWord; var phkResult: LongWord): Longint; stdcall;
begin
end;
function dep_00401400(hKey: LongWord; lpValueName: PChar;
  lpReserved: Pointer; lpType: Pointer; lpData: PChar; lpcbData: Pointer): Integer; stdcall;
begin
end;

const
  LOCALE_SABBREVLANGNAME = $00000003;   { abbreviated language name }
  LOAD_LIBRARY_AS_DATAFILE = 2;
  HKEY_CURRENT_USER = $80000001;
  KEY_ALL_ACCESS = $000F003F;
  KEY_READ = $000F0019;

  OldLocaleOverrideKey = 'Software\Borland\Delphi\Locales'; // do not localize
  NewLocaleOverrideKey = 'Software\Borland\Locales'; // do not localize

  HKEY_LOCAL_MACHINE = $80000002;

function LoadResourceModule(ModuleName: PChar; CheckOwner: Boolean): LongWord;
var
  FileName: array[0..MAX_PATH] of Char;
  Key: LongWord;
  LocaleName, LocaleOverride: array[0..4] of Char;
  Size: Integer;
  P: PChar;

  function FindBS(Current: PChar): PChar;
  begin
    Result := Current;
    while (Result^ <> #0) and (Result^ <> '\') do
      Result := dep_00401348(Result);
  end;

  function ToLongPath(AFileName: PChar; BufSize: Integer): PChar;
  var
    CurrBS, NextBS: PChar;
    Handle, L: Integer;
    FindData: TWin32FindData;
    Buffer: array[0..MAX_PATH] of Char;
    GetLongPathName: function (ShortPathName: PChar; LongPathName: PChar;
      cchBuffer: Integer): Integer stdcall;
  begin
    Result := AFileName;
    Handle := dep_004013A8(kernel);
    if Handle <> 0 then
    begin
      @GetLongPathName := dep_004013B0(Handle, 'GetLongPathNameA');
      if Assigned(GetLongPathName) and
        (GetLongPathName(AFileName, Buffer, SizeOf(Buffer)) <> 0) then
      begin
        dep_004013D8(AFileName, Buffer, BufSize);
        Exit;
      end;
    end;

    if AFileName[0] = '\' then
    begin
      if AFileName[1] <> '\' then Exit;
      CurrBS := FindBS(AFileName + 2);  // skip server name
      if CurrBS^ = #0 then Exit;
      CurrBS := FindBS(CurrBS + 1);     // skip share name
      if CurrBS^ = #0 then Exit;
    end else
      CurrBS := AFileName + 2;          // skip drive name

    L := CurrBS - AFileName;
    dep_004013D8(Buffer, AFileName, L + 1);
    while CurrBS^ <> #0 do
    begin
      NextBS := FindBS(CurrBS + 1);
      if L + (NextBS - CurrBS) + 1 > SizeOf(Buffer) then Exit;
      dep_004013D8(Buffer + L, CurrBS, (NextBS - CurrBS) + 1);

      Handle := dep_00401378(Buffer, FindData);
      if (Handle = -1) then Exit;
      dep_00401370(Handle);

      if L + 1 + dep_004013E0(FindData.cFileName) + 1 > SizeOf(Buffer) then Exit;
      Buffer[L] := '\';
      dep_004013D8(Buffer + L + 1, FindData.cFileName, Sizeof(Buffer) - L - 1);
      Inc(L, dep_004013E0(FindData.cFileName) + 1);
      CurrBS := NextBS;
    end;
    dep_004013D8(AFileName, Buffer, BufSize);
  end;
begin
  dep_004013A0(0, FileName, SizeOf(FileName)); // Get host application name
  LocaleOverride[0] := #0;
  if (dep_004013F8(HKEY_CURRENT_USER, NewLocaleOverrideKey, 0, KEY_READ, Key) = 0) or
   (dep_004013F8(HKEY_LOCAL_MACHINE, NewLocaleOverrideKey, 0, KEY_READ, Key) = 0) or
   (dep_004013F8(HKEY_CURRENT_USER, OldLocaleOverrideKey, 0, KEY_READ, Key) = 0) then
  try
    Size := sizeof(LocaleOverride);
    ToLongPath(FileName, sizeof(FileName));
    if dep_00401400(Key, FileName, nil, nil, LocaleOverride, @Size) <> 0 then
      if dep_00401400(Key, '', nil, nil, LocaleOverride, @Size) <> 0 then
        LocaleOverride[0] := #0;
    LocaleOverride[sizeof(LocaleOverride)-1] := #0;
  finally
    dep_004013F0(Key);
  end;
  dep_004013D8(FileName, ModuleName, sizeof(FileName));
  dep_00401398(dep_004013C0, LOCALE_SABBREVLANGNAME, LocaleName, sizeof(LocaleName));
  Result := 0;
  if (FileName[0] <> #0) and ((LocaleName[0] <> #0) or (LocaleOverride[0] <> #0)) then
  begin
    P := PChar(@FileName) + dep_004013E0(FileName);
    while (P^ <> '.') and (P <> @FileName) do Dec(P);
    if P <> @FileName then
    begin
      Inc(P);
      // First look for a locale registry override
      if LocaleOverride[0] <> #0 then
      begin
        dep_004013D8(P, LocaleOverride, sizeof(FileName) - (P - FileName));
        Result := dep_004013C8(FileName, 0, LOAD_LIBRARY_AS_DATAFILE);
      end;
      if (Result = 0) and (LocaleName[0] <> #0) then
      begin
        // Then look for a potential language/country translation
        dep_004013D8(P, LocaleName, sizeof(FileName) - (P - FileName));
        Result := dep_004013C8(FileName, 0, LOAD_LIBRARY_AS_DATAFILE);
        if Result = 0 then
        begin
          // Finally look for a language only translation
          LocaleName[2] := #0;
          dep_004013D8(P, LocaleName, sizeof(FileName) - (P - FileName));
          Result := dep_004013C8(FileName, 0, LOAD_LIBRARY_AS_DATAFILE);
        end;
      end;
    end;
  end;
end;
end.
