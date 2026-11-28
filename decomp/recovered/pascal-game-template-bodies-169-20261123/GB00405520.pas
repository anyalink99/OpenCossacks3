unit GB00405520;
interface
var
  dep_008FD5C0: Integer;
function dep_00401408(CodePage, Flags: Integer; WCStr: PWideChar; WCLen: Integer; MBStr: PChar; MBLen: Integer; DefChar: PChar; UsedDefChar: Pointer): Integer; stdcall;
function CharFromWChar(CharDest: PChar; DestBytes: Integer; const WCharSource: PWideChar; SrcChars: Integer): Integer;
implementation
function dep_00401408(CodePage, Flags: Integer; WCStr: PWideChar; WCLen: Integer; MBStr: PChar; MBLen: Integer; DefChar: PChar; UsedDefChar: Pointer): Integer; stdcall; begin Result := 0; end;
function CharFromWChar(CharDest: PChar; DestBytes: Integer; const WCharSource: PWideChar; SrcChars: Integer): Integer;
begin
  Result := dep_00401408(dep_008FD5C0, 0, WCharSource, SrcChars,
      CharDest, DestBytes, nil, nil);
end;
end.
