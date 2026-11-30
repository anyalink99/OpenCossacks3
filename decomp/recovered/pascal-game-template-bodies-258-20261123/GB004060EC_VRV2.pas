{$H+,I-,R-,O+,W-}
unit GB004060EC_VRV2;
interface
procedure _WStrSetLength(var S: WideString; NewLength: Integer);
function dep_00405B20(CharLength: Longint): Pointer;
procedure dep_00405B38(var Dest: WideString; Source: PWideChar);
implementation
function dep_00405B20(CharLength: Longint): Pointer; begin Result := nil; end;
procedure dep_00405B38(var Dest: WideString; Source: PWideChar); begin end;
procedure _WStrSetLength(var S: WideString; NewLength: Integer);
var
  NewStr: PWideChar;
  Count: Integer;
begin
  NewStr := nil;
  if NewLength > 0 then
  begin
    NewStr := dep_00405B20(NewLength);
    Count := Length(S);
    if Count > 0 then
    begin
      if Count > NewLength then Count := NewLength;
      Move(Pointer(S)^, NewStr^, Count * 2);
    end;
  end;
  dep_00405B38(S, NewStr);
end;
end.
