unit XStateMachine;
{ Source revision of GB00865458 (game-template-bodies-133-20261123): the real unit XStateMachine and its class
  TXStateMachineStack (VMT 0x862360, size 0x0C, parent TObject, InitTable: one dynamic array at 4). The record
  TXStateMachineStackItem (TypeInfo 0x8622B4, size 0x0C, managed strings at 0 and 4) and the field at 4 are the
  source of the unit's anonymous dynamic-array TypeInfo `.2` (0x8622EC, array of TXStateMachineStackItem). The
  field at 8 is the stack's parser object (Create clears it, Destroy frees it through 0x866140); its class is not
  declared in this revision, so it is typed as the nearest declarable ancestor TObject (owner decision B2). }

interface

type
  TXStateMachineStackItemFlags = set of 0..7;
  TXStateMachineStackItem = record
    Name: AnsiString;                         { 00 }
    Value: AnsiString;                        { 04 }
    Flags: TXStateMachineStackItemFlags;      { 08 }
  end;

  TXStateMachineStack = class(TObject)
    F4: array of TXStateMachineStackItem;     { 04 }
    F8: TObject;                              { 08 }
    function dep_00865338(const Name: AnsiString): Integer;
    procedure sub_00865458(const Name, Value: AnsiString);
  end;

implementation

function TXStateMachineStack.dep_00865338(const Name: AnsiString): Integer; begin Result := 0; end;

procedure TXStateMachineStack.sub_00865458(const Name, Value: AnsiString);
var
  I: Integer;
begin
  I := dep_00865338(Name);
  if I >= 0 then
  begin
    F4[I].Value := Value;
    F4[I].Flags := [0, 1];
  end
  else
  begin
    SetLength(F4, High(F4) + 2);
    F4[High(F4)].Name := Name;
    F4[High(F4)].Value := Value;
    F4[High(F4)].Flags := [0, 1];
  end;
end;

end.
