unit GB0083F3AC;
interface
type
PStrArr = ^TStrArr;
TStrArr = array[0..255] of AnsiString;
TR = class(TObject)
  procedure dep_00896E90(const N: AnsiString; B: Boolean);
  procedure dep_008971C4(const N, V: AnsiString);
  procedure dep_008970B0(const N: AnsiString; V: Integer);
end;
TM = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: AnsiString;
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Boolean;
  Pad1: array[0..2] of Byte;
  F10: TM;
  F14: AnsiString;
  F18: AnsiString;
  F1C: AnsiString;
  F20: Byte;
  F21: Byte;
  Pad2: array[0..1] of Byte;
  F24: Integer;
  F28: AnsiString;
  F2C: Integer;
  F30: AnsiString;
  F34: Integer;
  F38: AnsiString;
  F3C: Integer;
  F40: AnsiString;
  function dep_008394E8(P: TR): Boolean;
  function sub_0083F3AC(P: TR): Boolean;
end;
var dep_008FC7AC: PStrArr;
  dep_008FC128: PStrArr;
implementation
procedure TR.dep_00896E90(const N: AnsiString; B: Boolean); begin end;
procedure TR.dep_008971C4(const N, V: AnsiString); begin end;
procedure TR.dep_008970B0(const N: AnsiString; V: Integer); begin end;
function TX.dep_008394E8(P: TR): Boolean; begin Result := False; end;
function TX.sub_0083F3AC(P: TR): Boolean;
begin
  Result := False;
  if dep_008394E8(P) then begin
    P.dep_00896E90('Active', FC);
    P.dep_008971C4('StateMachine.LoadFromFile', F10.F20);
    P.dep_008971C4('InitStateName', F14);
    P.dep_008971C4('DestroyStateName', F18);
    P.dep_008971C4('DesignInitStateName', F1C);
    P.dep_008971C4('AfterLoadStateName', F30);
    P.dep_008971C4('BeforeSaveStateName', F28);
    P.dep_008971C4('InLoadStateName', F38);
    P.dep_008971C4('TagChangedStateName', F40);
    P.dep_008971C4('ProgressOption', dep_008FC7AC^[F20]);
    P.dep_008971C4('ProgressChildOption', dep_008FC128^[F21]);
    P.dep_008970B0('Interval', F24);
    Result := True;
  end;
end;
end.
