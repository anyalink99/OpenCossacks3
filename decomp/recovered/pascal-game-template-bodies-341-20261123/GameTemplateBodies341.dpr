library GameTemplateBodies341;
uses
  GB004C36D8_CA,
  GB00704DB0_CA,
  GB008C7330_CA;
var Keep: array[0..2] of Pointer;
begin
  Keep[0] := @GB004C36D8_CA.GetFileList;
  Keep[1] := @GB00704DB0_CA.TSteamCallbacksManager.CheckSubscribedItem;
  Keep[2] := @GB008C7330_CA.TAIXEditor.ReplaceDialogReplaceAllStates;
end.
