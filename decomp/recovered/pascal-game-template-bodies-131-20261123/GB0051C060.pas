unit GB0051C060;
interface
type
  TF = class(TObject)
    Pad0: array[0..$14-5] of Byte;
    F14: Integer;
    F18: TObject;
  end;
  TT = class(TObject)
    Pad0: array[0..$34-5] of Byte;
    F34: Integer;
    F38: Integer;
    F3C: TT;
    procedure V00; virtual;
    procedure V04; virtual;
    function V08: Integer; virtual;
    function dep_0051F2C8: Boolean;
    function dep_0051F1E8: Boolean;
    function dep_0051F34C: Boolean;
    function dep_0051F32C: Boolean;
    function dep_0051F30C: Boolean;
    function dep_0051F2A8: Boolean;
    function dep_0051F36C: Boolean;
    function dep_0051F980: Integer;
    function dep_0051F958(I: Integer): TF;
  end;
  TX = class(TObject)
    function sub_0051C060(P: Pointer; var T: TT; var V: Variant): Boolean;
  end;
function dep_00517E6C(X: Integer): Byte;
implementation
procedure TT.V00; begin end;
procedure TT.V04; begin end;
function TT.V08: Integer; begin Result := 0; end;
function TT.dep_0051F2C8: Boolean; begin Result := False; end;
function TT.dep_0051F1E8: Boolean; begin Result := False; end;
function TT.dep_0051F34C: Boolean; begin Result := False; end;
function TT.dep_0051F32C: Boolean; begin Result := False; end;
function TT.dep_0051F30C: Boolean; begin Result := False; end;
function TT.dep_0051F2A8: Boolean; begin Result := False; end;
function TT.dep_0051F36C: Boolean; begin Result := False; end;
function TT.dep_0051F980: Integer; begin Result := 0; end;
function TT.dep_0051F958(I: Integer): TF; begin Result := nil; end;
function dep_00517E6C(X: Integer): Byte; begin Result := 0; end;
function TX.sub_0051C060(P: Pointer; var T: TT; var V: Variant): Boolean;
var A: Pointer; C: TT; S10, S14, S18: AnsiString; I: Integer; V30, V40: Variant;
begin
  Result := False;
  if T.dep_0051F2C8 then
  begin
    if T.dep_0051F1E8 then
      case dep_00517E6C(T.V08) of
        1: V := PShortInt(P)^;
        2: V := PSmallInt(P)^;
        3: V := PInteger(P)^;
        4: V := PInt64(P)^;
      else
        Exit;
      end
    else
      case dep_00517E6C(T.V08) of
        1: V := PByte(P)^;
        2: V := PWord(P)^;
        3: V := PLongWord(P)^;
        4: V := PInt64(P)^;
      else
        Exit;
      end;
  end
  else if T.dep_0051F34C then
    case dep_00517E6C(T.V08) of
      3: V := PSingle(P)^;
      4: V := PDouble(P)^;
      5: V := PExtended(P)^;
    else
      Exit;
    end
  else if T.dep_0051F32C then
    V := PAnsiString(P)^
  else if T.dep_0051F30C then
    V := PBoolean(P)^
  else if T.dep_0051F2A8 then
  begin
    A := P;
    S10 := V;
    for I := 0 to T.dep_0051F980 - 1 do
    begin
      C := TT(T.dep_0051F958(I).F18);
      Inc(Integer(A), T.dep_0051F958(I).F14);
      if not sub_0051C060(A, C, V30) then Break;
      S14 := V30;
      S18 := S18 + S14;
      V30 := '';
      if I < T.dep_0051F980 - 1 then
        S18 := S18 + ';';
    end;
    V := S10 + '{' + S18 + '}';
  end
  else if T.dep_0051F36C then
  begin
    C := T.F3C;
    if not sub_0051C060(P, C, V30) then Exit;
    A := Pointer(Integer(P) + C.V08 * (T.F38 - T.F34));
    if not sub_0051C060(A, C, V40) then Exit;
    S10 := V;
    S14 := V30;
    S18 := V40;
    if C.dep_0051F36C then
      S10 := S10 + S14 + S18
    else
      S10 := S10 + '{' + S14 + '..' + S18 + '}';
    V := S10;
  end
  else
    Exit;
  Result := True;
end;
end.
