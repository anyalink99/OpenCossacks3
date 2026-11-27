unit GB0052F6A4;
interface
type
TN = class;
TT = class(TObject)
  Pad0: array[0..$3C-5] of Byte;
  F3C: TT;
  procedure V0; virtual;
  procedure V4; virtual;
  function V8: Integer; virtual;
  function dep_005202EC: Integer;
  function dep_005202F8: Integer;
  function dep_0051F2A8: Boolean;
  function dep_0051F36C: Boolean;
  function dep_0051F980: Integer;
  function dep_0051F958(I: Integer): TN;
end;
TN = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TT;
  function dep_0051F3F4: Boolean;
  function dep_0051F3C8: Boolean;
end;
T20 = class(TObject)
  function dep_00529FD4(A: Integer; N: TN): Boolean;
  function dep_0052A074(A: Integer; N: TN): Boolean;
  function dep_0052A34C(A: Integer; N: TN): Boolean;
  function dep_0052A3E4(A: Integer; N: TN; T: TT): Boolean;
end;
TX = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: T20;
  F24: Integer;
  F28: TN;
  function dep_005304F8(A: Integer; N: TN): Boolean;
  function dep_0053066C: Boolean;
  function dep_0052F560: Integer;
  function dep_00530D0C(T: TT; N: TN): Boolean;
  function sub_0052F6A4(N: TN; var Ok: Boolean): Boolean;
end;
implementation
procedure TT.V0; begin end;
procedure TT.V4; begin end;
function TT.V8: Integer; begin Result := 0; end;
function TT.dep_005202EC: Integer; begin Result := 0; end;
function TT.dep_005202F8: Integer; begin Result := 0; end;
function TT.dep_0051F2A8: Boolean; begin Result := False; end;
function TT.dep_0051F36C: Boolean; begin Result := False; end;
function TT.dep_0051F980: Integer; begin Result := 0; end;
function TT.dep_0051F958(I: Integer): TN; begin Result := nil; end;
function TN.dep_0051F3F4: Boolean; begin Result := False; end;
function TN.dep_0051F3C8: Boolean; begin Result := False; end;
function T20.dep_00529FD4(A: Integer; N: TN): Boolean; begin Result := False; end;
function T20.dep_0052A074(A: Integer; N: TN): Boolean; begin Result := False; end;
function T20.dep_0052A34C(A: Integer; N: TN): Boolean; begin Result := False; end;
function T20.dep_0052A3E4(A: Integer; N: TN; T: TT): Boolean; begin Result := False; end;
function TX.dep_005304F8(A: Integer; N: TN): Boolean; begin Result := False; end;
function TX.dep_0053066C: Boolean; begin Result := False; end;
function TX.dep_0052F560: Integer; begin Result := 0; end;
function TX.dep_00530D0C(T: TT; N: TN): Boolean; begin Result := False; end;
function TX.sub_0052F6A4(N: TN; var Ok: Boolean): Boolean;
var
  I, Cnt: Integer;
  E: TN;
  T: TT;
begin
  Result := False;
  if (N.F18.dep_005202EC <> 0) or N.dep_0051F3F4 then
  begin
    if N.F18.dep_005202EC <> 0 then
    begin
      if not dep_005304F8(N.F18.dep_005202EC, N) then Exit;
      if not dep_0053066C then Exit;
    end;
    if N.dep_0051F3F4 then
      for I := N.F18.dep_0051F980 - 1 downto 0 do
      begin
        E := N.F18.dep_0051F958(I);
        T := E.F18;
        if T.dep_0051F2A8 or T.dep_0051F36C or (T.dep_005202EC <> 0) then
        begin
          if not F20.dep_00529FD4(dep_0052F560, N) then Exit;
          if not F20.dep_0052A074(dep_0052F560, E) then Exit;
          if not dep_00530D0C(T, E) then Exit;
          E := F28;
          if not F20.dep_0052A34C(dep_0052F560, E) then Exit;
          if not sub_0052F6A4(E, Ok) then Exit;
        end;
        Ok := Ok or (T.dep_005202F8 <> 0);
      end;
    Ok := Ok or (N.F18.dep_005202F8 <> 0);
  end
  else if N.dep_0051F3C8 then
  begin
    T := N.F18;
    while T.dep_0051F36C do T := T.F3C;
    if (T.dep_005202EC <> 0) or T.dep_0051F2A8 then
    begin
      Cnt := N.F18.V8 div T.V8;
      if not F20.dep_00529FD4(dep_0052F560, N) then Exit;
      if not dep_00530D0C(T, N) then Exit;
      E := F28;
      if not F20.dep_0052A34C(dep_0052F560, E) then Exit;
      for I := 0 to Cnt - 1 do
      begin
        if not sub_0052F6A4(E, Ok) then Exit;
        if Cnt - 1 > I then
          if not F20.dep_0052A3E4(dep_0052F560, E, T) then Exit;
      end;
    end;
    Ok := Ok or (T.dep_005202F8 <> 0);
  end
  else
    Ok := Ok or (N.F18.dep_005202F8 <> 0);
  Result := True;
end;
end.
