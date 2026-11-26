unit GB0067E180;
interface
type
TD0042861C = class(TObject)
  F4: AnsiString;
  constructor dep_0042861C(const S: AnsiString);
  procedure dep_00427EC8(const Buffer; Count: Integer);
end;
TD0042861CC = class of TD0042861C;
var dep_00422D78: TD0042861CC;
function dep_0043DCDC(H: Pointer; Opt: Integer; Buf: Pointer; Len: Integer): LongBool; stdcall;
function dep_0043DCC4(Agent: PChar; Access: Integer; Proxy, Bypass: PChar; Flags: Integer): Pointer; stdcall;
function dep_0043DCCC(H: Pointer; Url: PChar; Headers: PChar; HLen: Integer; Flags: Cardinal; Context: Integer): Pointer; stdcall;
function dep_0043DCB4(H: Pointer; Level: Integer; Buf: Pointer; var Len: Cardinal; var Index: Cardinal): LongBool; stdcall;
function dep_0043DCD4(H: Pointer; Buf: Pointer; ToRead: Cardinal; var Read: Cardinal): LongBool; stdcall;
function dep_0043DCBC(H: Pointer): LongBool; stdcall;
function dep_0040C9B4(const S: AnsiString; Default: Integer): Integer;
procedure sub_0067E180(const URL: AnsiString; A, B, C, MaxSize: Integer; var S: AnsiString);
implementation
constructor TD0042861C.dep_0042861C(const S: AnsiString); begin end;
procedure TD0042861C.dep_00427EC8(const Buffer; Count: Integer); begin end;
function dep_0043DCDC(H: Pointer; Opt: Integer; Buf: Pointer; Len: Integer): LongBool; stdcall; begin Result := False; end;
function dep_0043DCC4(Agent: PChar; Access: Integer; Proxy, Bypass: PChar; Flags: Integer): Pointer; stdcall; begin Result := nil; end;
function dep_0043DCCC(H: Pointer; Url: PChar; Headers: PChar; HLen: Integer; Flags: Cardinal; Context: Integer): Pointer; stdcall; begin Result := nil; end;
function dep_0043DCB4(H: Pointer; Level: Integer; Buf: Pointer; var Len: Cardinal; var Index: Cardinal): LongBool; stdcall; begin Result := False; end;
function dep_0043DCD4(H: Pointer; Buf: Pointer; ToRead: Cardinal; var Read: Cardinal): LongBool; stdcall; begin Result := False; end;
function dep_0043DCBC(H: Pointer): LongBool; stdcall; begin Result := False; end;
function dep_0040C9B4(const S: AnsiString; Default: Integer): Integer; begin Result := 0; end;
procedure sub_0067E180(const URL: AnsiString; A, B, C, MaxSize: Integer; var S: AnsiString);
var
  UA: Pointer absolute URL;
  AA: Pointer absolute A;
  BA: Pointer absolute B;
  hSession, hUrl: Pointer;
  BytesRead, Index: Cardinal;
  T1, T2, T3: Integer;
  Stream: TD0042861C;
  Agent: AnsiString;
  Failed: Boolean;
  Buf: array[0..1024] of Char;
  Size: Integer;
begin
  S := '';
  Failed := False;
  Size := 0;
  hSession := nil;
  hUrl := nil;
  Agent := 'WinHTTPGet';
  try
    Stream := dep_00422D78.dep_0042861C('');
    T1 := A;
    T2 := C;
    T3 := B;
    dep_0043DCDC(nil, 2, @T1, 4);
    dep_0043DCDC(nil, 5, @T2, 4);
    dep_0043DCDC(nil, 6, @T3, 4);
    hSession := dep_0043DCC4(PChar(Agent), 0, nil, nil, 0);
    hUrl := dep_0043DCCC(hSession, PChar(URL), nil, 0, $80000000, 0);
    if hUrl = nil then begin
      Failed := True;
      Exit;
    end;
    BytesRead := 1023;
    Index := 0;
    if dep_0043DCB4(hUrl, 5, @Buf, BytesRead, Index) then
      Size := dep_0040C9B4(PChar(@Buf), 0);
    if (Size < 1) or ((MaxSize <> 0) and (Size > MaxSize)) then begin
      Failed := True;
      Exit;
    end;
    dep_0043DCDC(hSession, 2, @T1, 4);
    dep_0043DCDC(hSession, 5, @T2, 4);
    dep_0043DCDC(hSession, 6, @T3, 4);
    while BytesRead > 0 do begin
      if not dep_0043DCD4(hUrl, @Buf, 1023, BytesRead) then begin
        Failed := True;
        Break;
      end;
      Stream.dep_00427EC8(Buf, BytesRead);
    end;
  finally
    if hSession <> nil then dep_0043DCBC(hSession);
    if hUrl <> nil then dep_0043DCBC(hUrl);
    if not Failed then S := Stream.F4;
    Stream.Free;
  end;
end;
end.
