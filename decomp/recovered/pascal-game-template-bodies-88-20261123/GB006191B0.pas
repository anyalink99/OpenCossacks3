unit GB006191B0;
//sym TX.slot23
interface
type
TF = class(TObject)
  Pad: array[0..$20-5] of Byte;
  F20: AnsiString;
end;
TX = class(TObject)
  Pad: array[0..$C-5] of Byte;
  FC: TF;
  function dep_00618C64: AnsiString;
  function slot23(const Name: AnsiString): AnsiString;
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
implementation
function dep_0040BE30(const S1, S2: AnsiString): Boolean; begin Result := False; end;
function TX.dep_00618C64: AnsiString; begin end;
function TX.slot23(const Name: AnsiString): AnsiString;
begin
  if dep_0040BE30(Name, 'StateName') then
    Result := dep_00618C64
  else if (dep_0040BE30(Name, 'StateMachineAsStatic') or dep_0040BE30(Name, 'StateMachineAsDynamic')
    or dep_0040BE30(Name, 'StateMachine')) and (FC <> nil) then
    Result := FC.F20
  else
    Result := '';
end;
end.
