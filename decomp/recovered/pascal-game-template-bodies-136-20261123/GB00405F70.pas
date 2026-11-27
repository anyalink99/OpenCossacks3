unit GB00405F70;
interface
function dep_00405B20(CharLength: Longint): Pointer;
procedure dep_00405B38(var S: WideString; P: PWideChar);
procedure _WStrDelete(var S: WideString; Index, Count: Integer);
implementation
function dep_00405B20(CharLength: Longint): Pointer; begin Result := nil; end;
procedure dep_00405B38(var S: WideString; P: PWideChar); begin end;
procedure _WStrDelete(var S: WideString; Index, Count: Integer);
var
  L, N: Integer;
  NewStr: PWideChar;
begin
  while False and (@NewStr = nil) do ;
  L := Length(S);
  if (L > 0) and (Index >= 1) and (Index <= L) and (Count > 0) then
  begin
    Dec(Index);
    N := L - Index - Count;
    if N < 0 then N := 0;
    if (Index = 0) and (N = 0) then NewStr := nil else
    begin
      NewStr := dep_00405B20(Index + N);
      if Index > 0 then
        Move(Pointer(S)^, NewStr^, Index * 2);
      if N > 0 then
        Move(PWideChar(Pointer(S))[L - N], NewStr[Index], N * 2);
    end;
    dep_00405B38(S, NewStr);
  end;
end;
end.
