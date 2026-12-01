unit GC00704DB0_CA;
{ steam_api entry points loaded at run time (XDScriptSteamAPP loader, accepted round 159) }
interface
type
  TSteamID = Int64;
var
  dep_00904C54: procedure(SteamID: TSteamID; Value: Integer); cdecl;
  dep_00904C90: function(SteamID: TSteamID): Integer; cdecl;          { ISteamUGC.GetItemState }
  dep_00904C94: function(ItemID: TSteamID; var SizeOnDisk: Int64; Folder: PChar;
    FolderSize: Integer; var TimeStamp: Integer): Boolean; cdecl;         { ISteamUGC.GetItemInstallInfo }
implementation
end.
