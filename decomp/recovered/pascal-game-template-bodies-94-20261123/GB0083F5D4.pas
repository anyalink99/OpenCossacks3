unit GB0083F5D4;
interface
type
TA4 = array[0..3] of AnsiString;
TP = class(TObject)
  function dep_00895F6C(var S: AnsiString; const N: AnsiString): Boolean;
end;
TM = class(TObject) function dep_0056A838(const S: AnsiString): Pointer; end;
TF = class(TObject) function dep_008460AC: TM; end;
TX = class(TObject)
  F4: TF;
  F8: Integer;
  FC: Boolean;
  F10: Integer;
  F14: AnsiString;
  F18: AnsiString;
  F1C: AnsiString;
  F20: Byte;
  F21: Byte;
  F24: Integer;
  F28: AnsiString;
  F2C: Integer;
  F30: AnsiString;
  F34: Integer;
  F38: AnsiString;
  F3C: Integer;
  F40: AnsiString;
  function dep_0083959C(P: TP): Boolean;
  procedure dep_0083FBE4(P: Pointer);
  procedure dep_0083FB88(const S: AnsiString);
  function sub_0083F5D4(P: TP): Boolean;
end;
var
  dep_008FC7AC: ^TA4;
  dep_008FC128: ^TA4;
function dep_008967B4(O: TObject; const N: AnsiString; D: Boolean): Boolean;
function dep_0089847C(O: TObject; const N: AnsiString): Boolean;
function dep_00896BAC(O: TObject; const N, D: AnsiString): AnsiString;
function dep_00896A8C(O: TObject; const N: AnsiString; D: Integer): Integer;
function dep_00895358(const A: array of AnsiString; const S: AnsiString; D: Integer): Byte;
implementation
function TP.dep_00895F6C(var S: AnsiString; const N: AnsiString): Boolean; begin Result := False; end;
function TM.dep_0056A838(const S: AnsiString): Pointer; begin Result := nil; end;
function TF.dep_008460AC: TM; begin Result := nil; end;
function TX.dep_0083959C(P: TP): Boolean; begin Result := False; end;
procedure TX.dep_0083FBE4(P: Pointer); begin end;
procedure TX.dep_0083FB88(const S: AnsiString); begin end;
function dep_008967B4(O: TObject; const N: AnsiString; D: Boolean): Boolean; begin Result := False; end;
function dep_0089847C(O: TObject; const N: AnsiString): Boolean; begin Result := False; end;
function dep_00896BAC(O: TObject; const N, D: AnsiString): AnsiString; begin end;
function dep_00896A8C(O: TObject; const N: AnsiString; D: Integer): Integer; begin Result := 0; end;
function dep_00895358(const A: array of AnsiString; const S: AnsiString; D: Integer): Byte; begin Result := 0; end;
function TX.sub_0083F5D4(P: TP): Boolean;
var S: AnsiString;
begin
  Result := False;
  if dep_0083959C(P) then begin
    FC := dep_008967B4(P, 'Active', FC);
    if P.dep_00895F6C(S, 'StateMachine.LoadFromFile') then
      dep_0083FBE4(F4.dep_008460AC.dep_0056A838(S));
    if dep_0089847C(P, 'DefaultInitStateName') then
      F14 := dep_00896BAC(P, 'DefaultInitStateName', F14)
    else
      F14 := dep_00896BAC(P, 'InitStateName', F14);
    F18 := dep_00896BAC(P, 'DestroyStateName', F18);
    if dep_0089847C(P, 'DesignTimeInitStateName') then
      F1C := dep_00896BAC(P, 'DesignTimeInitStateName', F1C)
    else
      F1C := dep_00896BAC(P, 'DesignInitStateName', F1C);
    F30 := dep_00896BAC(P, 'AfterLoadStateName', F30);
    F28 := dep_00896BAC(P, 'BeforeSaveStateName', F28);
    F38 := dep_00896BAC(P, 'InLoadStateName', F38);
    if dep_0089847C(P, 'TagStatesChangedStateName') then
      dep_0083FB88(dep_00896BAC(P, 'TagStatesChangedStateName', F40))
    else
      dep_0083FB88(dep_00896BAC(P, 'TagChangedStateName', F40));
    if dep_0089847C(P, 'StateMachineProgressOption') then
      S := dep_00896BAC(P, 'StateMachineProgressOption', dep_008FC7AC^[F20])
    else
      S := dep_00896BAC(P, 'ProgressOption', dep_008FC7AC^[F20]);
    F20 := dep_00895358(dep_008FC7AC^, S, F20);
    if dep_0089847C(P, 'StateMachineProgressChildrenOption') then
      S := dep_00896BAC(P, 'StateMachineProgressChildrenOption', dep_008FC128^[F21])
    else
      S := dep_00896BAC(P, 'ProgressChildOption', dep_008FC128^[F21]);
    F21 := dep_00895358(dep_008FC128^, S, F21);
    if dep_0089847C(P, 'StateMachineInterval') then
      F24 := dep_00896A8C(P, 'StateMachineInterval', F24)
    else
      F24 := dep_00896A8C(P, 'Interval', F24);
    Result := True;
  end;
end;
end.
