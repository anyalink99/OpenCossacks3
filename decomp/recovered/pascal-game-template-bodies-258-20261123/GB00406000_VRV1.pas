{$H+,I-,R-,O+,W-}
unit GB00406000_VRV1;
interface
function dep_00405B20(CharLength: Longint): Pointer;
procedure dep_00405B38(var S: WideString; P: PWideChar);
procedure _WStrInsert(const Source: WideString; var Dest: WideString; Index: Integer);
implementation
function dep_00405B20(CharLength: Longint): Pointer;
begin
end;
procedure dep_00405B38(var S: WideString; P: PWideChar);
begin
end;
procedure _WStrInsert(const Source: WideString; var Dest: WideString; Index: Integer);
var
  SourceLen, DestLen: Integer;
  NewStr: PWideChar;
begin
  SourceLen := Length(Source);
  if SourceLen > 0 then
  begin
    DestLen := Length(Dest);
    if Index < 1 then Index := 0 else
    begin
      Dec(Index);
      if Index > DestLen then Index := DestLen;
    end;
    NewStr := dep_00405B20(DestLen + SourceLen);
    if Index > 0 then
      Move(Pointer(Dest)^, NewStr^, Index * 2);
    Move(Pointer(Source)^, NewStr[Index], SourceLen * 2);
    if Index < DestLen then
      Move(PWideChar(Pointer(Dest))[Index], NewStr[Index + SourceLen],
        (DestLen - Index) * 2);
    dep_00405B38(Dest, NewStr);
  end;
end;
end.
