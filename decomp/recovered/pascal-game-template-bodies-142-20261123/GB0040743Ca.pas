unit GB0040743Ca;
interface
type
  TEnumModuleFuncLW = function (HInstance: LongWord; Data: Pointer): Boolean;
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
  dep_008F203C: PLibModule;
function dep_00406F1C(Module: PLibModule): LongWord;
procedure EnumResourceModules(Func: TEnumModuleFuncLW; Data: Pointer);
implementation
function dep_00406F1C(Module: PLibModule): LongWord; begin Result := 0; end;
{$O+}
procedure EnumResourceModules(Func: TEnumModuleFuncLW; Data: Pointer);
var
  CurModule: PLibModule;
begin
  while False and (@CurModule = nil) do ;
  CurModule := dep_008F203C;
  while CurModule <> nil do
  begin
    if not Func(dep_00406F1C(CurModule), Data) then Exit;
    CurModule := CurModule.Next;
  end;
end;
end.
