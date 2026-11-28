unit GC004C3198;
interface
type
TFileTime = record Lo, Hi: Cardinal; end;
TWin32FindData = record
  dwFileAttributes: Cardinal;
  ftCreationTime: TFileTime;
  ftLastAccessTime: TFileTime;
  ftLastWriteTime: TFileTime;
  nFileSizeHigh: Cardinal;
  nFileSizeLow: Cardinal;
  dwReserved0: Cardinal;
  dwReserved1: Cardinal;
  cFileName: array[0..259] of Char;
  cAlternateFileName: array[0..13] of Char;
end;
TFileName = type AnsiString;
TSearchRec = record
  Time: Integer;
  Size: Integer;
  Attr: Integer;
  Name: TFileName;
  ExcludeAttr: Integer;
  FindHandle: Cardinal;
  FindData: TWin32FindData;
end;
function dep_0040CF50(const Path: string; Attr: Integer; var F: TSearchRec): Integer;
implementation
function dep_0040CF50(const Path: string; Attr: Integer; var F: TSearchRec): Integer; begin Result := 0; end;
end.
