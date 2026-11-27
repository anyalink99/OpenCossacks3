unit GB005341A4;
interface
type
TY = class(TObject)
  function dep_0052D598(A: Pointer; B, C, D: TObject): Boolean;
end;
TX = class(TObject)
  Pad: array[4..$1F] of Byte;
  F20: TY;
  function dep_0052F5A8: Boolean;
  function dep_0052F560: Pointer;
  function sub_005341A4(P1, P2, P3: TObject): Boolean;
end;
function dep_0051F420(O: TObject): Boolean;
function dep_0051F4A8(O: TObject): Boolean;
implementation
function TY.dep_0052D598(A: Pointer; B, C, D: TObject): Boolean; begin Result := False; end;
function TX.dep_0052F5A8: Boolean; begin Result := False; end;
function TX.dep_0052F560: Pointer; begin Result := nil; end;
function dep_0051F420(O: TObject): Boolean; begin Result := False; end;
function dep_0051F4A8(O: TObject): Boolean; begin Result := False; end;
function TX.sub_005341A4(P1, P2, P3: TObject): Boolean;
begin
  Result := False;
  if dep_0052F5A8 and dep_0051F420(P1) and dep_0051F4A8(P2) and dep_0051F4A8(P3) and F20.dep_0052D598(dep_0052F560, P1, P2, P3) then
    Result := True;
end;
end.
