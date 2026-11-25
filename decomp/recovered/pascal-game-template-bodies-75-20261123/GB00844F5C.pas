unit GB00844F5C;
interface
type
TW = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  F10: Integer;
  F14: AnsiString;
  F18: Boolean;
  F19: Boolean;
  F1A: Boolean;
  F1B: Boolean;
  F1C: Boolean;
  F1D: Boolean;
  F1E: Boolean;
  F1F: Boolean;
  F20: Boolean;
  F21: Boolean;
  F22: Boolean;
  Pad1: Byte;
  F24, F28, F2C: TObject;
  F30, F34: Integer;
  F38: Boolean;
  Pad2: array[0..2] of Byte;
  F3C, F40, F44, F48: AnsiString;
  F4C: Boolean;
  function dep_00895F6C(var S: AnsiString; const Name: AnsiString): Boolean;
  function dep_00895E58(var I: Integer; const Name: AnsiString): Boolean;
  function dep_00895DFC(var B: Boolean; const Name: AnsiString): Boolean;
  function dep_008960F4(O: TObject; const Name: AnsiString; P: Integer): Boolean;
  procedure dep_00897C50(const Name, V: AnsiString; B: Boolean);
  function dep_00895430(const Name: AnsiString): TW;
end;
TL = class(TObject)
  function dep_00849430: Integer;
  function dep_00425DDC: Integer;
  function dep_00849334(I: Integer): TW;
end;
TV = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TL;
  function dep_008394E8(A: TW): Boolean;
  function sub_00844F5C(A: TW): Boolean;
end;
implementation
function TW.dep_00895F6C(var S: AnsiString; const Name: AnsiString): Boolean; begin Result := False; end;
function TW.dep_00895E58(var I: Integer; const Name: AnsiString): Boolean; begin Result := False; end;
function TW.dep_00895DFC(var B: Boolean; const Name: AnsiString): Boolean; begin Result := False; end;
function TW.dep_008960F4(O: TObject; const Name: AnsiString; P: Integer): Boolean; begin Result := False; end;
procedure TW.dep_00897C50(const Name, V: AnsiString; B: Boolean); begin end;
function TW.dep_00895430(const Name: AnsiString): TW; begin Result := nil; end;
function TL.dep_00849430: Integer; begin Result := 0; end;
function TL.dep_00425DDC: Integer; begin Result := 0; end;
function TL.dep_00849334(I: Integer): TW; begin Result := nil; end;
function TV.dep_008394E8(A: TW): Boolean; begin Result := False; end;
function TV.sub_00844F5C(A: TW): Boolean;
var S: AnsiString; N: Integer; B: Boolean; J: Integer; L, W: TW;
begin
  Result := False;
  if dep_008394E8(A) then
  begin
    N := FC.dep_00849430;
    A.dep_00895E58(N, 'DefaultCmd');
    L := A.dep_00895430('Cmd');
    for J := 0 to FC.dep_00425DDC - 1 do
    begin
      W := L.dep_00895430('*');
      A := FC.dep_00849334(J);
      S := A.FC; W.dep_00895F6C(S, 'Name');
      N := A.F10; W.dep_00895E58(N, 'ID');
      S := A.F14; W.dep_00895F6C(S, 'ButtonName');
      B := A.F18; W.dep_00895DFC(B, 'Enable');
      B := A.F19; W.dep_00895DFC(B, 'Visible');
      B := A.F1A; W.dep_00895DFC(B, 'NeedTargetArrowLine');
      B := A.F1B; W.dep_00895DFC(B, 'NeedTargetStretchLine');
      B := A.F1C; W.dep_00895DFC(B, 'NeedTargetUnit');
      B := A.F1D; W.dep_00895DFC(B, 'NeedTargetPlayableUnit');
      B := A.F1E; W.dep_00895DFC(B, 'NeedTargetFriendUnit');
      B := A.F1F; W.dep_00895DFC(B, 'NeedTargetEnemyUnit');
      B := A.F20; W.dep_00895DFC(B, 'NeedTargetTerrain');
      B := A.F21; W.dep_00895DFC(B, 'NeedTargetWater');
      B := A.F22; W.dep_00895DFC(B, 'NeedTargetSky');
      L.dep_008960F4(A.F24, 'NeedTargetClassificationUnits', 0);
      L.dep_008960F4(A.F28, 'NeedTargetBaseNameUnits', 0);
      L.dep_008960F4(A.F2C, 'NeedChildrenBaseNameUnits', 0);
      N := A.F30; W.dep_00895E58(N, 'ParentIndex');
      N := A.F34; W.dep_00895E58(N, 'Priority');
      B := A.F38; W.dep_00895DFC(B, 'HasChildren');
      W.dep_00897C50('Hint', A.F3C, True);
      W.dep_00897C50('Description', A.F40, True);
      S := A.F44; W.dep_00895F6C(S, 'HotKey');
      S := A.F48; W.dep_00895F6C(S, 'StateName');
      B := A.F4C; W.dep_00895DFC(B, 'StateRun');
    end;
  end;
end;
end.
