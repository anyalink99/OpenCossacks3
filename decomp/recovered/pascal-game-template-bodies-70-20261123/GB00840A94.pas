unit GB00840A94;
interface
type
TW1 = class(TObject)
  function dep_008959B0: Integer;
end;
TW2 = class(TObject)
  procedure dep_00898270(O: TW1; B: Boolean);
end;
TW0 = class(TObject)
  procedure dep_00895E58(var X; const S: AnsiString);
  procedure dep_00895F6C(var X; const S: AnsiString);
  procedure dep_00895DFC(var X; const S: AnsiString);
  procedure dep_0089630C(var X; const S: AnsiString; B: Boolean);
  function dep_00895430(const S: AnsiString): TW2;
end;
TV00840A94 = class(TObject)
  Pad0: array[0..7] of Byte;
  F0C: Integer;
  F10: AnsiString;
  F14: AnsiString;
  F18: AnsiString;
  F1C: TW1;
  F20: AnsiString;
  F24: TW1;
  F28: Boolean;
  F29: Boolean;
  F2C: TW1;
  F30: TW1;
  F34: Integer;
  F38: AnsiString;
  function dep_008394E8(A: TW0): Boolean;
  function sub_00840A94(A: TW0): Boolean;
end;
implementation
function TW1.dep_008959B0: Integer; begin Result := 0; end;
procedure TW2.dep_00898270(O: TW1; B: Boolean); begin end;
procedure TW0.dep_00895E58(var X; const S: AnsiString); begin end;
procedure TW0.dep_00895F6C(var X; const S: AnsiString); begin end;
procedure TW0.dep_00895DFC(var X; const S: AnsiString); begin end;
procedure TW0.dep_0089630C(var X; const S: AnsiString; B: Boolean); begin end;
function TW0.dep_00895430(const S: AnsiString): TW2; begin Result := nil; end;
function TV00840A94.dep_008394E8(A: TW0): Boolean; begin Result := False; end;
function TV00840A94.sub_00840A94(A: TW0): Boolean;
begin
  Result := False;
  if dep_008394E8(A) then begin
    A.dep_00895E58(F0C, 'LibSourceID');
    A.dep_00895F6C(F10, 'LibSourceName');
    A.dep_00895F6C(F14, 'LibManagerName');
    A.dep_00895F6C(F18, 'BehaviourClass');
    A.dep_00895430('BehaviourStruct').dep_00898270(F1C, True);
    A.dep_00895F6C(F20, 'EffectClass');
    A.dep_00895430('EffectStruct').dep_00898270(F24, True);
    A.dep_00895DFC(F28, 'BehavioursStored');
    A.dep_00895DFC(F29, 'EffectsStored');
    if (F2C <> nil) and (F2C.dep_008959B0 > 0) then
      A.dep_00895430('Effects').dep_00898270(F2C, True);
    if (F30 <> nil) and (F30.dep_008959B0 > 0) then
      A.dep_00895430('Behaviours').dep_00898270(F30, True);
    if F38 <> '' then
      A.dep_0089630C(F38, 'RunCode', True);
    Result := True;
  end;
end;
end.
