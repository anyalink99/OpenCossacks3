{$H+,I-,R-,O+,W-}
unit GB00406F64_U71;
interface
type
  PLibModule = ^TLibModule;
  TLibModule = record
    Next: PLibModule;
    Instance: LongWord;
    CodeInstance: LongWord;
    DataInstance: LongWord;
    ResInstance: LongWord;
    Reserved: Integer;
  end;
var
  dep_008F203C: PLibModule = nil;
function dep_00406F1C(Module: PLibModule): LongWord;
function FindResourceHInstance(Instance: LongWord): LongWord;
implementation
function dep_00406F1C(Module: PLibModule): LongWord;
begin
end;
function FindResourceHInstance(Instance: LongWord): LongWord;
var
  CurModule: PLibModule;
begin
  CurModule := dep_008F203C;
  while CurModule <> nil do
  begin
    if (Instance = CurModule.Instance) or
       (Instance = CurModule.CodeInstance) or
       (Instance = CurModule.DataInstance) then
    begin
      Result := dep_00406F1C(CurModule);
      Exit;
    end;
    CurModule := CurModule.Next;
  end;
  Result := Instance;
end;
end.
