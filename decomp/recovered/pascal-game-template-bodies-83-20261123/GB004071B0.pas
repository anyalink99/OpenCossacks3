unit GB004071B0;
interface
var dep_00407430: Char;
function dep_004013A0(hModule: LongWord; lpFilename: PChar; nSize: LongWord): LongWord; stdcall;
function dep_004013F8(hKey: LongWord; lpSubKey: PChar; ulOptions: LongWord; samDesired: LongWord; var phkResult: LongWord): Longint; stdcall;
function dep_00401400(hKey: LongWord; lpValueName: PChar; lpReserved: Pointer; lpType: PLongWord; lpData: PChar; lpcbData: PLongWord): Longint; stdcall;
function dep_004013F0(hKey: LongWord): Longint; stdcall;
function dep_004013D8(lpString1, lpString2: PChar; iMaxLength: Integer): PChar; stdcall;
function dep_00401398(Locale: LongWord; LCType: LongWord; lpLCData: PChar; cchData: Integer): Integer; stdcall;
function dep_004013C0: LongWord; stdcall;
function dep_004013E0(lpString: PChar): Integer; stdcall;
function dep_004013C8(lpLibFileName: PChar; hFile: LongWord; dwFlags: LongWord): LongWord; stdcall;
procedure dep_00406FD8(FileName: PChar; Len: Integer);
function sub_004071B0(ModuleName: PChar; CheckOwner: Boolean): LongWord;
implementation
function dep_004013A0(hModule: LongWord; lpFilename: PChar; nSize: LongWord): LongWord; stdcall; begin Result := 0; end;
function dep_004013F8(hKey: LongWord; lpSubKey: PChar; ulOptions: LongWord; samDesired: LongWord; var phkResult: LongWord): Longint; stdcall; begin Result := 0; end;
function dep_00401400(hKey: LongWord; lpValueName: PChar; lpReserved: Pointer; lpType: PLongWord; lpData: PChar; lpcbData: PLongWord): Longint; stdcall; begin Result := 0; end;
function dep_004013F0(hKey: LongWord): Longint; stdcall; begin Result := 0; end;
function dep_004013D8(lpString1, lpString2: PChar; iMaxLength: Integer): PChar; stdcall; begin Result := nil; end;
function dep_00401398(Locale: LongWord; LCType: LongWord; lpLCData: PChar; cchData: Integer): Integer; stdcall; begin Result := 0; end;
function dep_004013C0: LongWord; stdcall; begin Result := 0; end;
function dep_004013E0(lpString: PChar): Integer; stdcall; begin Result := 0; end;
function dep_004013C8(lpLibFileName: PChar; hFile: LongWord; dwFlags: LongWord): LongWord; stdcall; begin Result := 0; end;
procedure dep_00406FD8(FileName: PChar; Len: Integer); begin end;
function sub_004071B0(ModuleName: PChar; CheckOwner: Boolean): LongWord;
var
  MA: Pointer absolute ModuleName;
  FileName: array[0..260] of Char;
  Key: LongWord;
  LocaleName, LocaleOverride: array[0..4] of Char;
  Size: Integer;
  P: PChar;
  KA: LongWord absolute Key;
  LNA: Byte absolute LocaleName;
  LOA: Byte absolute LocaleOverride;
  SZA: Integer absolute Size;
  PA: Pointer absolute P;
begin
  dep_004013A0(0, FileName, SizeOf(FileName));
  LocaleOverride[0] := #0;
  if (dep_004013F8($80000001, 'Software\Unicorn\Locales', 0, $F0019, Key) = 0) or
   (dep_004013F8($80000002, 'Software\Unicorn\Locales', 0, $F0019, Key) = 0) or
   (dep_004013F8($80000001, 'Software\Unicorn\Unicor\Locales', 0, $F0019, Key) = 0) then
  try
    Size := sizeof(LocaleOverride);
    dep_00406FD8(FileName, sizeof(FileName));
    if dep_00401400(Key, FileName, nil, nil, LocaleOverride, @Size) <> 0 then
      if dep_00401400(Key, @dep_00407430, nil, nil, LocaleOverride, @Size) <> 0 then
        LocaleOverride[0] := #0;
    LocaleOverride[sizeof(LocaleOverride)-1] := #0;
  finally
    dep_004013F0(Key);
  end;
  dep_004013D8(FileName, ModuleName, sizeof(FileName));
  dep_00401398(dep_004013C0, 3, LocaleName, sizeof(LocaleName));
  Result := 0;
  if (FileName[0] <> #0) and ((LocaleName[0] <> #0) or (LocaleOverride[0] <> #0)) then
  begin
    P := PChar(@FileName) + dep_004013E0(FileName);
    while (P^ <> '.') and (P <> @FileName) do Dec(P);
    if P <> @FileName then
    begin
      Inc(P);
      if LocaleOverride[0] <> #0 then
      begin
        dep_004013D8(P, LocaleOverride, sizeof(FileName) - (P - FileName));
        Result := dep_004013C8(FileName, 0, 2);
      end;
      if (Result = 0) and (LocaleName[0] <> #0) then
      begin
        dep_004013D8(P, LocaleName, sizeof(FileName) - (P - FileName));
        Result := dep_004013C8(FileName, 0, 2);
        if Result = 0 then
        begin
          LocaleName[2] := #0;
          dep_004013D8(P, LocaleName, sizeof(FileName) - (P - FileName));
          Result := dep_004013C8(FileName, 0, 2);
        end;
      end;
    end;
  end;
end;
end.
