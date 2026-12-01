unit GB00704DB0_CA;
{ XDScriptSteamAPP: TSteamCallbacksManager checks one subscribed workshop item (called by the subscription poll
  0x704A24, which counts the accepted items in FInstalledCount): an installed item's folder is read with
  ISteamUGC.GetItemInstallInfo and handed to 0x704C98; on success 0x904C54 is called for the item with 60.
  The legacy-item flag is still tested, but its branch is empty (native 0x704E26..0x704E2B: the test without
  a jump). }
{$G+}
interface
uses Classes, GC00704DB0_CA;
type
  TSteamCallbacksManager = class(TComponent)
  public
    function dep_00704C98(S: AnsiString; D: Int64): Boolean;
    function CheckSubscribedItem(ItemID: TSteamID): Boolean;
  end;
implementation
function TSteamCallbacksManager.dep_00704C98(S: AnsiString; D: Int64): Boolean;
begin
  Result := False;
end;
function TSteamCallbacksManager.CheckSubscribedItem(ItemID: TSteamID): Boolean;
var
  SizeOnDisk: Int64;
  Folder: AnsiString;
  TimeStamp: Integer;
  State: Integer;
begin
  Result := False;
  State := dep_00904C90(ItemID);
  if Boolean(State and 4) then                          { k_EItemStateInstalled }
  begin
    SetLength(Folder, $400);
    if dep_00904C94(ItemID, SizeOnDisk, @Folder[1], $400, TimeStamp) then
    begin
      if Boolean(State and 2) then                      { k_EItemStateLegacyItem }
      begin
        { empty branch kept for byte identity }
      end;
      Result := dep_00704C98(Folder, ItemID);
      if Result then
        dep_00904C54(ItemID, $3C);
    end;
  end;
end;
end.
