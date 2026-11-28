unit GB00407434;
interface
type
  TEnumModuleFunc = function (HInstance: Integer; Data: Pointer): Boolean;
  TEnumModuleFuncLW = function (HInstance: LongWord; Data: Pointer): Boolean;
procedure dep_0040743C(Func: TEnumModuleFuncLW; Data: Pointer);
procedure EnumResourceModules(Func: TEnumModuleFunc; Data: Pointer);
implementation
procedure dep_0040743C(Func: TEnumModuleFuncLW; Data: Pointer); begin end;
procedure EnumResourceModules(Func: TEnumModuleFunc; Data: Pointer);
begin
  dep_0040743C(TEnumModuleFuncLW(Func), Data);
end;
end.
