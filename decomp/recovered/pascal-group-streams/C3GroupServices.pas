unit C3GroupServices;
interface
type TGroupService=(gsMemberName,gsIndexOf,gsFindID,gsObjectLookup,gsFindName,gsRestoreGroup,gsComponent,gsSetRecordCount,gsOwner,gsClearMembers,gsCount,gsItem,gsAttach,gsSetActive,gsClearValues,gsAddValue,gsValueAt,gsMovementLoad,gsMovementSave,gsGroupMachineLoad,gsGroupMachineSave,gsBinaryFormationLoad,gsBinaryFormationSave,gsFormationLoad,gsFormationSave,gsValuesLoad,gsValuesSave);
 TGroupServiceHook=function(Operation:TGroupService;Instance,A,B,C:Pointer):Pointer;
var GroupFixtureMode:Boolean=False;GroupHook:TGroupServiceHook;GroupCalls:Integer;
function GroupService(Operation:TGroupService;Instance,A,B,C:Pointer):Pointer;
implementation
uses SysUtils;
function GroupService(Operation:TGroupService;Instance,A,B,C:Pointer):Pointer;
begin
 if not GroupFixtureMode or not Assigned(GroupHook)then
  raise Exception.Create('Retained native group service; fixture hook disabled');
 Inc(GroupCalls);Result:=GroupHook(Operation,Instance,A,B,C);
end;
end.
