{$H+,I-,R-,O+,W-}
unit GB0040555C_Q3;
interface
procedure dep_00405400(var S);
function dep_00405520(CharDest: PChar; DestBytes: Integer; const WCharSource: PWideChar; SrcChars: Integer): Integer;
procedure dep_004054F0(var Dest: AnsiString; Source: PAnsiChar; Length: Integer);
procedure _LStrFromPWCharLen(var Dest: AnsiString; Source: PWideChar; Length: Integer);
implementation
procedure dep_00405400(var S);
begin
end;
function dep_00405520(CharDest: PChar; DestBytes: Integer; const WCharSource: PWideChar; SrcChars: Integer): Integer;
begin
end;
procedure dep_004054F0(var Dest: AnsiString; Source: PAnsiChar; Length: Integer);
begin
end;
procedure _LStrFromPWCharLen(var Dest: AnsiString; Source: PWideChar; Length: Integer);
var
  DestLen: Integer;
  Buffer: array[0..4095] of Char;
begin
  if Length <= 0 then
  begin
    dep_00405400(Dest);
    Exit;
  end;
  if Length+1 < (High(Buffer) div sizeof(WideChar)) then
  begin
    DestLen := dep_00405520(Buffer, High(Buffer), Source, Length);
    if DestLen >= 0 then
    begin
      dep_004054F0(Dest, Buffer, DestLen);
      Exit;
    end;
  end;

  DestLen := (Length + 1) * sizeof(WideChar);
  SetLength(Dest, DestLen);  // overallocate, trim later
  DestLen := dep_00405520(Pointer(Dest), DestLen, Source, Length);
  if DestLen < 0 then DestLen := 0;
  SetLength(Dest, DestLen);
end;
end.
