unit steamwraptypes;

{ steamwrap types used by the callback manager. }

interface

type
  TSteamCallbacks = array[0..144] of Pointer;
{$MINENUMSIZE 4}
  EItemUpdateStatus = (k_EItemUpdateStatusInvalid, k_EItemUpdateStatusPreparingConfig,
    k_EItemUpdateStatusPreparingContent, k_EItemUpdateStatusUploadingContent,
    k_EItemUpdateStatusUploadingPreviewFile, k_EItemUpdateStatusCommittingChanges);
{$MINENUMSIZE 1}

implementation

end.
