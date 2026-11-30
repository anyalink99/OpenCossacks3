{$H+,I-,R-,O+,W-}
unit GB0040743C_VRV1;
interface
var
  dep_008F203C: PLibModule = nil;
function dep_00406F1C(Module: PLibModule): LongWord;
procedure EnumResourceModules(Func: TEnumModuleFuncLW; Data: Pointer);
implementation
function dep_00406F1C(Module: PLibModule): LongWord;
begin
end;
procedure EnumResourceModules(Func: TEnumModuleFuncLW; Data: Pointer);
var
  CurModule: PLibModule;
begin
  CurModule := dep_008F203C;
  while CurModule <> nil do
  begin
    if not Func(dep_00406F1C(CurModule), Data) then Exit;
    CurModule := CurModule.Next;
  end;
end;
end.
