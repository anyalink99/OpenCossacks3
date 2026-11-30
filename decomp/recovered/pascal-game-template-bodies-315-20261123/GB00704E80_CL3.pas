unit GB00704E80_CL3;

{ XDScriptSteamAPP: refreshes the subscribed Workshop items: reads up to 1024 subscribed item IDs, counts
  those already installed (0x704DB0), drops from the mod library the items Steam no longer reports as
  subscribed (except mods inside the library folder) and saves the library when it changed or items are
  subscribed; returns the subscribed item count. }

interface

uses Classes, GC00704E80_CL3;

type
  { ---- XDScriptSteamAPP.TSteamCallbacksManager: reconstructed declaration (CL3, wave 5; fields 30-28C as CL2) ----
    Evidence: VMT 0x6F4224, size 0x2E4, parent TOSWCadenceAbleComponent (TComponent, DoProgress at slot 12);
    overrides Notification 0x703D28, Create 0x703D54 (slot 11), Destroy 0x7043C8, DoProgress 0x70440C (slot 12).
    ctor 0x703D54: F30 := False, FCallbacks (145 steamwrap callback cells 38..27B), FDefaultCallbacks 27C,
    FScriptCallbacks 280 (TPtrList), 284..28C nil, FUpdateHandle 290 (two dwords), F298 False, FOnModEvent 2A0/2A4
    nil, F2C0 False, 2C4/2C8/2CC zero, the five strings 2D0..2E0 cleared (RTTI managed fields 720..736).
    Initialize 0x7047DC registers callbacks 0x64..0x66, stores the event (stack method parameter) at 2A0 and sets
    FInitialized (298, read by 0x7047AC). 0x704A24: FUpdateStatus (2A8, 4-byte enum result of
    GetItemUpdateProgress(FUpdateHandle, @FBytesProcessed 2B0, @FBytesTotal 2B8)); FCheckSubscriptions (2C0) set by
    the subscribe/unsubscribe actions (0x6FAEB4, 0x6FB060, 0x7052F0) and polled in 0x704A24; FInstalledCount (2C4)
    counts the subscribed items 0x704DB0 accepts, FSubscribedCount (2C8) = Min(GetNumSubscribedItems, 1024),
    0x7047B4 = FSubscribedCount <> FInstalledCount. FScript (2CC) = the script object 0x6FAF78 stores; the five
    strings are its handler names, called by DoModEvent 0x704920 (case event 0..5 -> nested 0x70486C). }

  TProgressTimes = record
    deltaTime, newTime: Double;
  end;

  { OSWCadencer / OSWMisc }
  TOSWCadencer = class(TComponent)
  end;
  TOSWCadenceAbleComponent = class(TComponent)
  public
    procedure DoProgress(const progressTime: TProgressTimes); virtual;
  end;

  { OSWVectorLists.TPtrList (VMT 0x4A90B4): type of the callback lists }
  TPtrList = class(TPersistentObject)
  end;

  { dsBase.TDSBaseObject (size 0x18): a named object of a compiled DScript program (CL2) }
  TDSBaseObject = class(TObject)
  private
    FName: AnsiString;
    FOwner: TDSBaseObject;
    FTag: Integer;
    FFlags: Integer;
    FAddress: Pointer;
  end;

  { steamwraptypes }
  TSteamCallbacks = array[0..144] of Pointer;
{$MINENUMSIZE 4}
  { isteamugc.h EItemUpdateStatus (C enum: the 4-byte result is stored whole at 2A8) }
  EItemUpdateStatus = (k_EItemUpdateStatusInvalid, k_EItemUpdateStatusPreparingConfig,
    k_EItemUpdateStatusPreparingContent, k_EItemUpdateStatusUploadingContent,
    k_EItemUpdateStatusUploadingPreviewFile, k_EItemUpdateStatusCommittingChanges);
{$MINENUMSIZE 1}
  { the mod event code passed in dl to DoModEvent 0x704920 and on to FOnModEvent (edx, Data in eax);
    codes 1..5 select the script handlers 2D0..2E0, 0 has none }
  TModEventProc = procedure(Event: Byte) of object;

  TSteamCallbacksManager = class(TOSWCadenceAbleComponent)
  private
    FCallbacksChanged: Boolean;          { 030 }
    FCadencer: TOSWCadencer;             { 034 }
    FCallbacks: TSteamCallbacks;         { 038 }
    FDefaultCallbacks: TPtrList;         { 27C }
    FScriptCallbacks: TPtrList;          { 280 }
    FProgressFunc: TDSBaseObject;        { 284 }
    FPendingMod: TOSWModLib;             { 288 }
    FUpdatingMod: TOSWModLib;            { 28C }
    FUpdateHandle: UInt64;               { 290 }
    FInitialized: Boolean;               { 298 }
    FOnModEvent: TModEventProc;          { 2A0 }
    FUpdateStatus: EItemUpdateStatus;    { 2A8 }
    FBytesProcessed: UInt64;             { 2B0 }
    FBytesTotal: UInt64;                 { 2B8 }
    FCheckSubscriptions: Boolean;        { 2C0 }
    FInstalledCount: Integer;            { 2C4 }
    FSubscribedCount: Integer;           { 2C8 }
    FScript: TObject;                    { 2CC }
    FModEventFunc1: AnsiString;          { 2D0  script handler of mod event 1 }
    FModEventFunc2: AnsiString;          { 2D4  ... event 2 }
    FModEventFunc3: AnsiString;          { 2D8  ... event 3 }
    FModEventFunc4: AnsiString;          { 2DC  ... event 4 }
    FModEventFunc5: AnsiString;          { 2E0  ... event 5 }
  protected
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure DoProgress(const progressTime: TProgressTimes); override;
    function dep_00704DB0(PublishedFileID: UInt64): Boolean;  { item installed }
    function sub_00704E80: Integer;
  end;

function dep_004A6D10(const v1, v2: Integer): Integer;  { MinInteger }
function dep_00703BE8: Boolean;                         { Steam API available }

implementation

procedure TOSWCadenceAbleComponent.DoProgress(const progressTime: TProgressTimes); begin end;
procedure TSteamCallbacksManager.Notification(AComponent: TComponent; Operation: TOperation); begin end;
constructor TSteamCallbacksManager.Create(AOwner: TComponent); begin end;
destructor TSteamCallbacksManager.Destroy; begin end;
procedure TSteamCallbacksManager.DoProgress(const progressTime: TProgressTimes); begin end;
function dep_00703BE8: Boolean; begin Result := False; end;
function TSteamCallbacksManager.dep_00704DB0(PublishedFileID: UInt64): Boolean; begin Result := False; end;
function dep_004A6D10(const v1, v2: Integer): Integer; begin Result := 0; end;

function TSteamCallbacksManager.sub_00704E80: Integer;
var
  Items: array[0..1023] of UInt64;
  Found: Boolean;
  I, J: Integer;
  AMod: TOSWModLib;
  ItemID: UInt64;
begin
  if dep_00703BE8 then
  begin
    FInstalledCount := 0;
    FSubscribedCount := dep_004A6D10(dep_00904C88, $400);
    if FSubscribedCount > 0 then
    begin
      dep_00904C8C(@Items, FSubscribedCount);
      for J := 0 to FSubscribedCount - 1 do
      begin
        ItemID := Items[J];
        if dep_00704DB0(ItemID) then
          Inc(FInstalledCount);
      end;
    end;
    for J := dep_008F4D44.ModLibrary.Count - 1 downto 0 do
    begin
      AMod := dep_008F4D44.ModLibrary[J];
      if (AMod.PublishedFileID > 0) and not AMod.dep_00893154 then
      begin
        Found := False;
        for I := 0 to FSubscribedCount - 1 do
          if AMod.PublishedFileID = Items[I] then
          begin
            Found := True;
            Break;
          end;
        if not Found then
          dep_008F4D44.ModLibrary.dep_008937E4(AMod);
      end;
    end;
    if dep_008F4D44.ModLibrary.Modified or (FSubscribedCount > 0) then
      dep_008F4D44.ModLibrary.dep_00893DC4(dep_008F4D44.ModLibrary.FileName);
  end
  else
    FSubscribedCount := 0;
  Result := FSubscribedCount;
end;

end.
