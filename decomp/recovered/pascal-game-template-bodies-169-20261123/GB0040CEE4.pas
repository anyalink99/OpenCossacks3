unit GB0040CEE4;
interface
type
  TFileTime = record dwLowDateTime, dwHighDateTime: LongWord; end;
  TWin32FindData = record
    dwFileAttributes: LongWord;
    ftCreationTime: TFileTime;
    ftLastAccessTime: TFileTime;
    ftLastWriteTime: TFileTime;
    nFileSizeHigh: LongWord;
    nFileSizeLow: LongWord;
    dwReserved0: LongWord;
    dwReserved1: LongWord;
    cFileName: array[0..259] of Char;
    cAlternateFileName: array[0..13] of Char;
  end;
  TSearchRec = record
    Time: Integer;
    Size: Integer;
    Attr: Integer;
    Name: string;
    ExcludeAttr: Integer;
    FindHandle: LongWord;
    FindData: TWin32FindData;
  end;
  LongRec = packed record Lo, Hi: Word; end;
function dep_004081BC(hFindFile: LongWord; var lpFindFileData: TWin32FindData): LongBool; stdcall;
function dep_0040828C: LongWord; stdcall;
function dep_004081A4(const lpFileTime: TFileTime; var lpLocalFileTime: TFileTime): LongBool; stdcall;
function dep_0040819C(const lpFileTime: TFileTime; var lpFatDate, lpFatTime: Word): LongBool; stdcall;
function FindMatchingFile(var F: TSearchRec): Integer;
implementation
function dep_004081BC(hFindFile: LongWord; var lpFindFileData: TWin32FindData): LongBool; stdcall; begin Result := False; end;
function dep_0040828C: LongWord; stdcall; begin Result := 0; end;
function dep_004081A4(const lpFileTime: TFileTime; var lpLocalFileTime: TFileTime): LongBool; stdcall; begin Result := False; end;
function dep_0040819C(const lpFileTime: TFileTime; var lpFatDate, lpFatTime: Word): LongBool; stdcall; begin Result := False; end;
function FindMatchingFile(var F: TSearchRec): Integer;
var
  LocalFileTime: TFileTime;
  D: Integer;
begin
  with F do
  begin
    while FindData.dwFileAttributes and ExcludeAttr <> 0 do
      begin D := Result; if not dep_004081BC(FindHandle, FindData) then
      begin
        Result := Integer(Cardinal(dep_0040828C));
        Exit;
      end; end;
    dep_004081A4(FindData.ftLastWriteTime, LocalFileTime);
    dep_0040819C(LocalFileTime, LongRec(Time).Hi, LongRec(Time).Lo);
    Size := FindData.nFileSizeLow;
    Attr := FindData.dwFileAttributes;
    Name := FindData.cFileName;
  end;
  Result := 0;
end;
end.
