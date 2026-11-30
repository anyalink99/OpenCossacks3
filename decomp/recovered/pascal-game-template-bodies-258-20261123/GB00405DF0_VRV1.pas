{$H+,I-,R-,O+,W-}
unit GB00405DF0_VRV1;
interface
function dep_00405B20(CharLength: Longint): Pointer;
procedure dep_00405B38(var S: WideString; P: PWideChar);
procedure _WStrCat3(var Dest: WideString; const Source1, Source2: WideString);
implementation
function dep_00405B20(CharLength: Longint): Pointer;
begin
end;
procedure dep_00405B38(var S: WideString; P: PWideChar);
begin
end;
procedure _WStrCat3(var Dest: WideString; const Source1, Source2: WideString);
var
  Source1Len, Source2Len: Integer;
  NewStr: PWideChar;
begin
  Source1Len := Length(Source1);
  Source2Len := Length(Source2);
  if (Source1Len <> 0) or (Source2Len <> 0) then
  begin
    NewStr := dep_00405B20(Source1Len + Source2Len);
    Move(Pointer(Source1)^, Pointer(NewStr)^, Source1Len * sizeof(WideChar));
    Move(Pointer(Source2)^, NewStr[Source1Len], Source2Len * sizeof(WideChar));
    dep_00405B38(Dest, NewStr);
  end;
end;
end.
