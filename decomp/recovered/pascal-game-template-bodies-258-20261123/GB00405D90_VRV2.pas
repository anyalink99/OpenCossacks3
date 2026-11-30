{$H+,I-,R-,O+,W-}
unit GB00405D90_VRV2;
interface
function dep_00405B20(CharLength: Longint): Pointer;
procedure dep_00405B38(var S: WideString; P: PWideChar);
procedure _WStrCat(var Dest: WideString; const Source: WideString);
implementation
function dep_00405B20(CharLength: Longint): Pointer; begin Result := nil; end;
procedure dep_00405B38(var S: WideString; P: PWideChar); begin end;
procedure _WStrCat(var Dest: WideString; const Source: WideString);
var
  DestLen, SourceLen: Integer;
  NewStr: PWideChar;
begin
  SourceLen := Length(Source);
  if SourceLen <> 0 then
  begin
    DestLen := Length(Dest);
    NewStr := dep_00405B20(DestLen + SourceLen);
    if DestLen > 0 then
      Move(Pointer(Dest)^, NewStr^, DestLen * sizeof(WideChar));
    Move(Pointer(Source)^, NewStr[DestLen], SourceLen * sizeof(WideChar));
    dep_00405B38(Dest, NewStr);
  end;
end;
end.
