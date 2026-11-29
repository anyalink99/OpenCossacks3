{$H+,I-,R-,O+,W-}
unit GB00405F24_Q3;
interface
procedure dep_00405C3C(var Dest: WideString; Source: PWideChar; CharLength: Integer);
function _WStrCopy(const S: WideString; Index, Count: Integer): WideString;
implementation
procedure dep_00405C3C(var Dest: WideString; Source: PWideChar; CharLength: Integer);
begin
end;
function _WStrCopy(const S: WideString; Index, Count: Integer): WideString;
var
  L, N: Integer;
begin
  L := Length(S);
  if Index < 1 then Index := 0 else
  begin
    Dec(Index);
    if Index > L then Index := L;
  end;
  if Count < 0 then N := 0 else
  begin
    N := L - Index;
    if N > Count then N := Count;
  end;
  dep_00405C3C(Result, PWideChar(Pointer(S)) + Index, N);
end;
end.
