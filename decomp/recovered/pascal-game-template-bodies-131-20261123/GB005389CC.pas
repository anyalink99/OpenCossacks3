unit GB005389CC;
interface
type
TW24 = class(TObject)
  F4: Integer;
  F8: Integer;
end;
TW3C = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  F24: TW24;
  function dep_00519134(B: Byte): Boolean;
  function dep_00517DB4(B: Byte): Boolean;
end;
TW38 = class(TObject)
  function dep_00534A04: Boolean;
  function dep_00534B78(I: Integer): Boolean;
  function dep_00534BD8(I: Integer): Boolean;
end;
TV005389CC = class(TObject)
  Pad0: array[0..$38-5] of Byte;
  F38: TW38;
  F3C: TW3C;
  procedure V0(const Msg: AnsiString; A: Pointer = nil; B: Integer = 0); virtual;
  function sub_005389CC: Boolean;
end;
implementation
const
  SUnk = 'Syntax error: Line: %d, Column: %d: Unknown loop name';
  SInv = 'Syntax error: Line: %d, Column: %d: Invalid loop declaration';
function TW3C.dep_00519134(B: Byte): Boolean; begin Result := False; end;
function TW3C.dep_00517DB4(B: Byte): Boolean; begin Result := False; end;
function TW38.dep_00534A04: Boolean; begin Result := False; end;
function TW38.dep_00534B78(I: Integer): Boolean; begin Result := False; end;
function TW38.dep_00534BD8(I: Integer): Boolean; begin Result := False; end;
procedure TV005389CC.V0(const Msg: AnsiString; A: Pointer; B: Integer); begin end;
function TV005389CC.sub_005389CC: Boolean;
begin
  Result := False;
  if F3C.dep_00519134(1) then
  begin
    if not F38.dep_00534A04 then
      Exit;
  end
  else if F3C.dep_00519134($C) then
  begin
    if F3C.dep_00517DB4($E) then
    begin
      if F3C.dep_00517DB4(5) then
      begin
        if not F38.dep_00534B78(F3C.F24.F8) then
        begin
          V0(SUnk, nil, 0);
          Exit;
        end;
      end
      else if not F38.dep_00534B78(0) then
      begin
        V0(SUnk);
        Exit;
      end;
      if not F3C.dep_00517DB4($F) then
        Exit;
    end
    else if not F38.dep_00534B78(0) then
    begin
      V0(SUnk);
      Exit;
    end;
  end
  else if F3C.dep_00519134($D) then
  begin
    if F3C.dep_00517DB4($E) then
    begin
      if F3C.dep_00517DB4(5) then
      begin
        if not F38.dep_00534BD8(F3C.F24.F8) then
        begin
          V0(SInv, nil, 0);
          Exit;
        end;
      end
      else if not F38.dep_00534BD8(0) then
      begin
        V0(SInv);
        Exit;
      end;
      if not F3C.dep_00517DB4($F) then
        Exit;
    end
    else if not F38.dep_00534BD8(0) then
    begin
      V0(SInv);
      Exit;
    end;
  end
  else
    Exit;
  Result := True;
end;
end.
