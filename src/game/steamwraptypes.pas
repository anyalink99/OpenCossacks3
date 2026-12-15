unit steamwraptypes;

interface

const
  k_cubSaltSize: Cardinal = 8;
  tGIDNil: UInt64 = $FFFFFFFF;
  k_TxnIDUnknown: UInt64 = 0;
  k_uPackageIdFreeSub: Cardinal = 0;
  k_uPackageIdInvalid: Cardinal = $FFFFFFFF;
  k_uAppIdInvalid: Cardinal = 0;
  k_ulAssetClassIdInvalid: UInt64 = 0;
  k_uPhysicalItemIdInvalid: Cardinal = 0;
  k_uDepotIdInvalid: Cardinal = 0;
  k_uCellIDInvalid: Cardinal = $FFFFFFFF;
  k_uAPICallInvalid: UInt64 = 0;
  k_uPartnerIdInvalid: Cardinal = 0;
  k_uManifestIdInvalid: UInt64 = 0;
  k_HAuthTicketInvalid: Cardinal = 0;
  k_unSteamAccountIDMask: Cardinal = $FFFFFFFF;
  k_unSteamAccountInstanceMask: Cardinal = $FFFFF;
  k_unSteamUserDesktopInstance: Cardinal = 1;
  k_unSteamUserConsoleInstance: Cardinal = 2;
  k_unSteamUserWebInstance: Cardinal = 4;
  kNumUGCResultsPerPage: Cardinal = 50;
  k_cchDeveloperMetadataMax: Cardinal = 5000;
  k_unMaxCloudFileChunkSize: Cardinal = 100 * 1024 * 1024;
  k_PublishedFileIdInvalid: UInt64 = 0;
  k_cchFileNameMax: Cardinal = 260;

type
  pInt8 = ^ShortInt;
  pInt16 = ^SmallInt;
  pInt32 = ^Integer;
  pUInt8 = ^Byte;
  pUInt16 = ^Word;
  pUInt32 = ^Cardinal;
  puint64 = ^UInt64;
  TUniverse = (k_EUniverseInvalid, k_EUniversePublic, k_EUniverseBeta, k_EUniverseInternal,
    k_EUniverseDev, k_EUniverseMax); // @size $01
  TSteamAPICallFailure = (k_ESteamAPICallFailureNone = -1, k_ESteamAPICallFailureSteamGone,
    k_ESteamAPICallFailureNetworkFailure, k_ESteamAPICallFailureInvalidHandle,
    k_ESteamAPICallFailureMismatchedCallback); // @size $01
  TGamepadTextInputMode = (k_EGamepadTextInputModeNormal, k_EGamepadTextInputModePassword); // @size $01
  TGamepadTextInputLineMode = (k_EGamepadTextInputLineModeSingleLine,
    k_EGamepadTextInputLineModeMultipleLines); // @size $01
  TResult = (
    k_EResultOK = 1, k_EResultFail, k_EResultNoConnection, k_EResultInvalidPassword = 5,
    k_EResultLoggedInElsewhere, k_EResultInvalidProtocolVer, k_EResultInvalidParam,
    k_EResultFileNotFound, k_EResultBusy, k_EResultInvalidState, k_EResultInvalidName,
    k_EResultInvalidEmail, k_EResultDuplicateName, k_EResultAccessDenied, k_EResultTimeout,
    k_EResultBanned, k_EResultAccountNotFound, k_EResultInvalidSteamID,
    k_EResultServiceUnavailable, k_EResultNotLoggedOn, k_EResultPending,
    k_EResultEncryptionFailure, k_EResultInsufficientPrivilege, k_EResultLimitExceeded,
    k_EResultRevoked, k_EResultExpired, k_EResultAlreadyRedeemed, k_EResultDuplicateRequest,
    k_EResultAlreadyOwned, k_EResultIPNotFound, k_EResultPersistFailed, k_EResultLockingFailed,
    k_EResultLogonSessionReplaced, k_EResultConnectFailed, k_EResultHandshakeFailed,
    k_EResultIOFailure, k_EResultRemoteDisconnect, k_EResultShoppingCartNotFound, k_EResultBlocked,
    k_EResultIgnored, k_EResultNoMatch, k_EResultAccountDisabled, k_EResultServiceReadOnly,
    k_EResultAccountNotFeatured, k_EResultAdministratorOK, k_EResultContentVersion,
    k_EResultTryAnotherCM, k_EResultPasswordRequiredToKickSession,
    k_EResultAlreadyLoggedInElsewhere, k_EResultSuspended, k_EResultCancelled,
    k_EResultDataCorruption, k_EResultDiskFull, k_EResultRemoteCallFailed, k_EResultPasswordUnset,
    k_EResultExternalAccountUnlinked, k_EResultPSNTicketInvalid,
    k_EResultExternalAccountAlreadyLinked, k_EResultRemoteFileConflict, k_EResultIllegalPassword,
    k_EResultSameAsPreviousValue, k_EResultAccountLogonDenied, k_EResultCannotUseOldPassword,
    k_EResultInvalidLoginAuthCode, k_EResultAccountLogonDeniedNoMail,
    k_EResultHardwareNotCapableOfIPT, k_EResultIPTInitError, k_EResultParentalControlRestricted,
    k_EResultFacebookQueryError, k_EResultExpiredLoginAuthCode, k_EResultIPLoginRestrictionFailed,
    k_EResultAccountLockedDown, k_EResultAccountLogonDeniedVerifiedEmailRequired,
    k_EResultNoMatchingURL, k_EResultBadResponse, k_EResultRequirePasswordReEntry,
    k_EResultValueOutOfRange, k_EResultUnexpectedError, k_EResultDisabled,
    k_EResultInvalidCEGSubmission, k_EResultRestrictedDevice, k_EResultRegionLocked,
    k_EResultRateLimitExceeded, k_EResultAccountLoginDeniedNeedTwoFactor, k_EResultItemDeleted,
    k_EResultAccountLoginDeniedThrottle, k_EResultTwoFactorCodeMismatch,
    k_EResultTwoFactorActivationCodeMismatch); // @size $01
  pResult = ^TResult;
  TVoiceResult = (k_EVoiceResultOK, k_EVoiceResultNotInitialized, k_EVoiceResultNotRecording,
    k_EVoiceResultNoData, k_EVoiceResultBufferTooSmall, k_EVoiceResultDataCorrupted,
    k_EVoiceResultRestricted, k_EVoiceResultUnsupportedCodec); // @size $01
  TDenyReason = (k_EDenyInvalid, k_EDenyInvalidVersion, k_EDenyGeneric, k_EDenyNotLoggedOn,
    k_EDenyNoLicense, k_EDenyCheater, k_EDenyLoggedInElseWhere, k_EDenyUnknownText,
    k_EDenyIncompatibleAnticheat, k_EDenyMemoryCorruption, k_EDenyIncompatibleSoftware,
    k_EDenySteamConnectionLost, k_EDenySteamConnectionError, k_EDenySteamResponseTimedOut,
    k_EDenySteamValidationStalled, k_EDenySteamOwnerLeftGuestUser); // @size $01
  TBeginAuthSessionResult = (k_EBeginAuthSessionResultOK, k_EBeginAuthSessionResultInvalidTicket,
    k_EBeginAuthSessionResultDuplicateRequest, k_EBeginAuthSessionResultInvalidVersion,
    k_EBeginAuthSessionResultGameMismatch, k_EBeginAuthSessionResultExpiredTicket); // @size $01
  TAuthSessionResponse = (k_EAuthSessionResponseOK, k_EAuthSessionResponseUserNotConnectedToSteam,
    k_EAuthSessionResponseNoLicenseOrExpired, k_EAuthSessionResponseVACBanned,
    k_EAuthSessionResponseLoggedInElseWhere, k_EAuthSessionResponseVACCheckTimedOut,
    k_EAuthSessionResponseAuthTicketCanceled, k_EAuthSessionResponseAuthTicketInvalidAlreadyUsed,
    k_EAuthSessionResponseAuthTicketInvalid, k_EAuthSessionResponsePublisherIssuedBan); // @size $01
  TUserHasLicenseForAppResult = (k_EUserHasLicenseResultHasLicense,
    k_EUserHasLicenseResultDoesNotHaveLicense, k_EUserHasLicenseResultNoAuth); // @size $01
  TAccountType = (k_EAccountTypeInvalid, k_EAccountTypeIndividual, k_EAccountTypeMultiseat,
    k_EAccountTypeGameServer, k_EAccountTypeAnonGameServer, k_EAccountTypePending,
    k_EAccountTypeContentServer, k_EAccountTypeClan, k_EAccountTypeChat, k_EAccountTypeConsoleUser,
    k_EAccountTypeAnonUser, k_EAccountTypeMax); // @size $01
  TAppReleaseState = (k_EAppReleaseState_Unknown, k_EAppReleaseState_Unavailable,
    k_EAppReleaseState_Prerelease, k_EAppReleaseState_PreloadOnly, k_EAppReleaseState_Released); // @size $01
  TAppOwnershipFlags = (k_EAppOwnershipFlags_None, k_EAppOwnershipFlags_OwnsLicense,
    k_EAppOwnershipFlags_FreeLicense, k_EAppOwnershipFlags_RegionRestricted = 4,
    k_EAppOwnershipFlags_LowViolence = 8, k_EAppOwnershipFlags_InvalidPlatform = 16,
    k_EAppOwnershipFlags_SharedLicense = 32, k_EAppOwnershipFlags_FreeWeekend = 64,
    k_EAppOwnershipFlags_RetailLicense = 128, k_EAppOwnershipFlags_LicenseLocked = 256,
    k_EAppOwnershipFlags_LicensePending = 512, k_EAppOwnershipFlags_LicenseExpired = 1024,
    k_EAppOwnershipFlags_LicensePermanent = 2048, k_EAppOwnershipFlags_LicenseRecurring = 0,
    k_EAppOwnershipFlags_LicenseCanceled = 8192); // @size $02
  TAppType = (k_EAppType_Invalid, k_EAppType_Game, k_EAppType_Application, k_EAppType_Tool = 4,
    k_EAppType_Demo = 8, k_EAppType_Media_DEPRECATED = 16, k_EAppType_DLC = 32, k_EAppType_Guide = 64,
    k_EAppType_Driver = 128, k_EAppType_Config = 0, k_EAppType_Film = 512, k_EAppType_TVSeries = 1024,
    k_EAppType_Video = 2048, k_EAppType_Plugin = 0, k_EAppType_Music = 8192, k_EAppType_Shortcut =
    $40000000, k_EAppType_DepotOnly = $80000000); // @size $04
  TSteamUserStatType = (k_ESteamUserStatTypeINVALID, k_ESteamUserStatTypeINT,
    k_ESteamUserStatTypeFLOAT, k_ESteamUserStatTypeAVGRATE, k_ESteamUserStatTypeACHIEVEMENTS,
    k_ESteamUserStatTypeGROUPACHIEVEMENTS, k_ESteamUserStatTypeMAX); // @size $01
  TChatEntryType = (k_EChatEntryTypeInvalid, k_EChatEntryTypeChatMsg, k_EChatEntryTypeTyping,
    k_EChatEntryTypeInviteGame, k_EChatEntryTypeEmote, k_EChatEntryTypeLeftConversation = 6,
    k_EChatEntryTypeEntered, k_EChatEntryTypeWasKicked, k_EChatEntryTypeWasBanned,
    k_EChatEntryTypeDisconnected, k_EChatEntryTypeHistoricalChat, k_EChatEntryTypeReserved1,
    k_EChatEntryTypeReserved2); // @size $01
  TChatRoomEnterResponse = (k_EChatRoomEnterResponseSuccess = 1, k_EChatRoomEnterResponseDoesntExist,
    k_EChatRoomEnterResponseNotAllowed, k_EChatRoomEnterResponseFull, k_EChatRoomEnterResponseError,
    k_EChatRoomEnterResponseBanned, k_EChatRoomEnterResponseLimited,
    k_EChatRoomEnterResponseClanDisabled, k_EChatRoomEnterResponseCommunityBan,
    k_EChatRoomEnterResponseMemberBlockedYou, k_EChatRoomEnterResponseYouBlockedMember); // @size $01
  TLegacyKeyRegistration = procedure(CDKey: PChar; InstallPath: PChar);
  TLegacyKeyInstalled = procedure;
  TChatSteamIDInstanceFlags = (k_EChatAccountInstanceMask = 4095, k_EChatInstanceFlagClan = 80000,
    k_EChatInstanceFlagLobby = 40000, k_EChatInstanceFlagMMSLobby = 20000); // @size $04
  TMarketingMessageFlags = (k_EMarketingMessageFlagsNone, k_EMarketingMessageFlagsHighPriority,
    k_EMarketingMessageFlagsPlatformWindows, k_EMarketingMessageFlagsPlatformMac = 4,
    k_EMarketingMessageFlagsPlatformLinux = 8); // @size $01
  TNotificationPosition = (k_EPositionTopLeft, k_EPositionTopRight, k_EPositionBottomLeft,
    k_EPositionBottomRight); // @size $01
  TSteamAPIWarningMessageHook = procedure(a: Integer; b: PChar); cdecl;
  TSteamAPI_PostAPIResultInProcess = procedure(callHandle: UInt64; b: Pointer; CallbackSize: Cardinal; CallbackNum: Integer); cdecl;
  TSteamAPI_CheckCallbackRegistered = procedure(CallbackNum: Integer); cdecl;
  TValvePackingSentinel = record // @size $20
    Value32: Cardinal; // @offset $00
    Value64: UInt64; // @offset $08
    Value16: Word; // @offset $10
    DoubleValue: Double; // @offset $18
  end;

  THmdMatrix34 = array[0..2, 0..3] of Single;
  pHmdMatrix34 = ^THmdMatrix34;
  THmdMatrix44 = array[0..3, 0..3] of Single;
  pHmdMatrix44 = ^THmdMatrix44;
  TDistortionCoordinates = record // @size $18
    Red: array[0..1] of Single; // @offset $00
    Green: array[0..1] of Single; // @offset $08
    Blue: array[0..1] of Single; // @offset $10
  end;

  THmdEye = (Eye_Left, Eye_Right); // @size $01
  TGraphicsAPIConvention = (API_DirectX, API_OpenGL); // @size $01
  THmdTrackingResult = (TrackingResult_Uninitialized = 1, TrackingResult_Calibrating_InProgress = 100,
    TrackingResult_Calibrating_OutOfRange, TrackingResult_Running_OK = 200,
    TrackingResult_Running_OutOfRange); // @size $01
  pHmdTrackingResult = ^THmdTrackingResult;
  THmdError = (HmdError_None, HmdError_Init_InstallationNotFound = 100,
    HmdError_Init_InstallationCorrupt, HmdError_Init_VRClientDLLNotFound, HmdError_Init_FileNotFound,
    HmdError_Init_FactoryNotFound, HmdError_Init_InterfaceNotFound, HmdError_Init_InvalidInterface,
    HmdError_Init_UserConfigDirectoryInvalid, HmdError_Init_HmdNotFound, HmdError_Init_NotInitialized,
    HmdError_Driver_Failed = 200, HmdError_Driver_Unknown, HmdError_Driver_HmdUnknown,
    HmdError_Driver_NotLoaded, HmdError_IPC_ServerInitFailed = 300, HmdError_IPC_ConnectFailed,
    HmdError_IPC_SharedStateInitFailed, HmdError_VendorSpecific_UnableToConnectToOculusRuntime = 1000); // @size $02
  pHmdError = ^THmdError;
  TGameID = packed record // @size $08
    AppIDLow: SmallInt; // @offset $00
    AppIDHigh: Byte; // @offset $02
    GameType: Byte; // @offset $03
    ModID: Integer; // @offset $04
  end;

  TSteamID = packed record // @size $08
    Account: Integer; // @offset $00
    InstanceLow: SmallInt; // @offset $04
    InstanceAndType: Byte; // @offset $06
    Universe: Byte; // @offset $07
  end;

  pSteamID = ^TSteamID;
  TMouseCursor = (dc_user, dc_none, dc_arrow, dc_ibeam, dc_hourglass, dc_waitarrow,
    dc_crosshair, dc_up, dc_sizenw, dc_sizese, dc_sizene, dc_sizesw, dc_sizew, dc_sizee,
    dc_sizen, dc_sizes, dc_sizewe, dc_sizens, dc_sizeall, dc_no, dc_hand, dc_blank,
    dc_middle_pan, dc_north_pan, dc_north_east_pan, dc_east_pan, dc_south_east_pan,
    dc_south_pan, dc_south_west_pan, dc_west_pan, dc_north_west_pan, dc_alias, dc_cell,
    dc_colresize, dc_copycur, dc_verticaltext, dc_rowresize, dc_zoomin, dc_zoomout, dc_help,
    dc_custom, dc_last); // @size $01
  THTMLKeyModifiers = (eHTMLKeyModifier_None, eHTMLKeyModifier_AltDown,
    eHTMLKeyModifier_CrtlDown, eHTMLKeyModifier_ShiftDown = 4); // @size $01
  THTMLMouseButton = (eHTMLMouseButton_Left, eHTMLMouseButton_Right, eHTMLMouseButton_Middle); // @size $01
  TText64 = array[0..63] of Char;
  TText128 = array[0..127] of Char;
  TText256 = array[0..255] of Char;
  TAchievementName = array[0..127] of Char;
  TProofOfPurchaseKey = array[0..63] of Char;
  TFileName = array[0..259] of Char;
  TPublishedFileId = array[0..49] of UInt64;
  TRTimeData = array[0..49] of LongWord;
  TTitle = array[0..128] of Char;
  TDescription = array[0..7999] of Char;
  TTags = array[0..1024] of Char;
  TURL = array[0..255] of Char;
  TScore = array[0..49] of Single;
  TConnectData = array[0..255] of Char;
  TFollowers = array[0..49] of TSteamID;
  TGameDir = array[0..31] of Char;
  TServerMapName = array[0..31] of Char;
  TGameTags = array[0..127] of Char;
  TGameDescription = array[0..63] of Char;
  EUGCMatchingUGCType = (k_EUGCMatchingUGCType_Items, k_EUGCMatchingUGCType_Items_Mtx,
    k_EUGCMatchingUGCType_Items_ReadyToUse, k_EUGCMatchingUGCType_Collections,
    k_EUGCMatchingUGCType_Artwork, k_EUGCMatchingUGCType_Videos, k_EUGCMatchingUGCType_Screenshots,
    k_EUGCMatchingUGCType_AllGuides, k_EUGCMatchingUGCType_WebGuides,
    k_EUGCMatchingUGCType_IntegratedGuides, k_EUGCMatchingUGCType_UsableInGame,
    k_EUGCMatchingUGCType_ControllerBindings, k_EUGCMatchingUGCType_GameManagedItems,
    k_EUGCMatchingUGCType_All = 0); // @size $01
  EUserUGCList = (k_EUserUGCList_Published, k_EUserUGCList_VotedOn, k_EUserUGCList_VotedUp,
    k_EUserUGCList_VotedDown, k_EUserUGCList_WillVoteLater, k_EUserUGCList_Favorited,
    k_EUserUGCList_Subscribed, k_EUserUGCList_UsedOrPlayed, k_EUserUGCList_Followed); // @size $01
  EUserUGCListSortOrder = (k_EUserUGCListSortOrder_CreationOrderDesc,
    k_EUserUGCListSortOrder_CreationOrderAsc, k_EUserUGCListSortOrder_TitleAsc,
    k_EUserUGCListSortOrder_LastUpdatedDesc, k_EUserUGCListSortOrder_SubscriptionDateDesc,
    k_EUserUGCListSortOrder_VoteScoreDesc, k_EUserUGCListSortOrder_ForModeration); // @size $01
  EUGCQuery = (k_EUGCQuery_RankedByVote, k_EUGCQuery_RankedByPublicationDate,
    k_EUGCQuery_AcceptedForGameRankedByAcceptanceDate, k_EUGCQuery_RankedByTrend,
    k_EUGCQuery_FavoritedByFriendsRankedByPublicationDate,
    k_EUGCQuery_CreatedByFriendsRankedByPublicationDate, k_EUGCQuery_RankedByNumTimesReported,
    k_EUGCQuery_CreatedByFollowedUsersRankedByPublicationDate, k_EUGCQuery_NotYetRated,
    k_EUGCQuery_RankedByTotalVotesAsc, k_EUGCQuery_RankedByVotesUp,
    k_EUGCQuery_RankedByTextSearch, k_EUGCQuery_RankedByTotalUniqueSubscriptions); // @size $01
  EItemUpdateStatus = (
    k_EItemUpdateStatusInvalid, k_EItemUpdateStatusPreparingConfig,
    k_EItemUpdateStatusPreparingContent, k_EItemUpdateStatusUploadingContent,
    k_EItemUpdateStatusUploadingPreviewFile, k_EItemUpdateStatusCommittingChanges); // @size 1
  EItemState = (k_EItemStateNone = 0, k_EItemStateSubscribed = 1, k_EItemStateLegacyItem = 2,
    k_EItemStateInstalled = 4, k_EItemStateNeedsUpdate = 8, k_EItemStateDownloading = 16,
    k_EItemStateDownloadPending = 32); // @size $01
  EItemStatistic = (k_EItemStatistic_NumSubscriptions, k_EItemStatistic_NumFavorites,
    k_EItemStatistic_NumFollowers, k_EItemStatistic_NumUniqueSubscriptions,
    k_EItemStatistic_NumUniqueFavorites, k_EItemStatistic_NumUniqueFollowers,
    k_EItemStatistic_NumUniqueWebsiteViews, k_EItemStatistic_ReportScore); // @size $01
  EItemPreviewType = (k_EItemPreviewType_Image, k_EItemPreviewType_YouTubeVideo,
    k_EItemPreviewType_Sketchfab, k_EItemPreviewType_EnvironmentMap_HorizontalCross,
    k_EItemPreviewType_EnvironmentMap_LatLong, k_EItemPreviewType_ReservedMax = 255); // @size $01
  TSteamUGCDetails = record // @size $2630
    PublishedID: UInt64; // @offset $00
    ResultCode: Integer; // @offset $08
    FileType: Integer; // @offset $0C
    CreatorAppID: Cardinal; // @offset $10
    ConsumerAppID: Cardinal; // @offset $14
    Title: array[0..128] of Char; // @offset $18
    Description: array[0..7999] of Char; // @offset $99
    OwnerID: UInt64; // @offset $1FE0
    TimeCreated: Cardinal; // @offset $1FE8
    TimeUpdated: Cardinal; // @offset $1FEC
    TimeAdded: Cardinal; // @offset $1FF0
    Visibility: Integer; // @offset $1FF4
    Banned: Boolean; // @offset $1FF8
    Accepted: Boolean; // @offset $1FF9
    TagsTruncated: Boolean; // @offset $1FFA
    Tags: array[0..1024] of Char; // @offset $1FFB
    FileHandle: UInt64; // @offset $2400
    PreviewHandle: UInt64; // @offset $2408
    FileName: array[0..259] of Char; // @offset $2410
    FileSize: Integer; // @offset $2514
    PreviewFileSize: Integer; // @offset $2518
    URL: array[0..255] of Char; // @offset $251C
    VotesUp: Cardinal; // @offset $261C
    VotesDown: Cardinal; // @offset $2620
    Score: Single; // @offset $2624
    ChildCount: Cardinal; // @offset $2628
  end;

  pSteamUGCDetails = ^TSteamUGCDetails;
  EResolveConflict = (k_EResolveConflictKeepClient = 1, k_EResolveConflictKeepServer); // @size $01
  ERemoteStoragePlatform = (k_ERemoteStoragePlatformNone,
    k_ERemoteStoragePlatformWindows, k_ERemoteStoragePlatformOSX,
    k_ERemoteStoragePlatformPS3 = 4, k_ERemoteStoragePlatformLinux = 8,
    k_ERemoteStoragePlatformReserved2 = 16, k_ERemoteStoragePlatformAll = -1); // @size $01
  ERemoteStoragePublishedFileVisibility = (k_ERemoteStoragePublishedFileVisibilityPublic,
    k_ERemoteStoragePublishedFileVisibilityFriendsOnly,
    k_ERemoteStoragePublishedFileVisibilityPrivate); // @size $01
  EWorkshopFileType = (k_EWorkshopFileTypeFirst, k_EWorkshopFileTypeCommunity = 0,
    k_EWorkshopFileTypeMicrotransaction, k_EWorkshopFileTypeCollection, k_EWorkshopFileTypeArt,
    k_EWorkshopFileTypeVideo, k_EWorkshopFileTypeScreenshot, k_EWorkshopFileTypeGame,
    k_EWorkshopFileTypeSoftware, k_EWorkshopFileTypeConcept, k_EWorkshopFileTypeWebGuide,
    k_EWorkshopFileTypeIntegratedGuide, k_EWorkshopFileTypeMerch,
    k_EWorkshopFileTypeControllerBinding, k_EWorkshopFileTypeSteamworksAccessInvite,
    k_EWorkshopFileTypeSteamVideo, k_EWorkshopFileTypeGameManagedItem, k_EWorkshopFileTypeMax); // @size $01
  EWorkshopVote = (k_EWorkshopVoteUnvoted, k_EWorkshopVoteFor, k_EWorkshopVoteAgainst,
    k_EWorkshopVoteLater); // @size $01
  EWorkshopFileAction = (k_EWorkshopFileActionPlayed, k_EWorkshopFileActionCompleted); // @size $01
  EWorkshopEnumerationType = (k_EWorkshopEnumerationTypeRankedByVote,
    k_EWorkshopEnumerationTypeRecent, k_EWorkshopEnumerationTypeTrending,
    k_EWorkshopEnumerationTypeFavoritesOfFriends, k_EWorkshopEnumerationTypeVotedByFriends,
    k_EWorkshopEnumerationTypeContentByFriends,
    k_EWorkshopEnumerationTypeRecentFromFollowedUsers); // @size $01
  EWorkshopVideoProvider = (k_EWorkshopVideoProviderNone, k_EWorkshopVideoProviderYoutube); // @size $01
  EUGCReadAction = (k_EUGCRead_ContinueReadingUntilFinished, k_EUGCRead_ContinueReading,
    k_EUGCRead_Close); // @size $01
  TLeaderboardDataRequest = (k_ELeaderboardDataRequestGlobal,
    k_ELeaderboardDataRequestGlobalAroundUser, k_ELeaderboardDataRequestFriends,
    k_ELeaderboardDataRequestUsers); // @size $01
  TLeaderboardSortMethod = (
    k_ELeaderboardSortMethodNone, k_ELeaderboardSortMethodAscending,
    k_ELeaderboardSortMethodDescending); // @size 1
  TLeaderboardDisplayType = (
    k_ELeaderboardDisplayTypeNone, k_ELeaderboardDisplayTypeNumeric,
    k_ELeaderboardDisplayTypeTimeSeconds, k_ELeaderboardDisplayTypeTimeMilliSeconds); // @size 1
  TLeaderboardUploadScoreMethod = (k_ELeaderboardUploadScoreMethodNone,
    k_ELeaderboardUploadScoreMethodKeepBest, k_ELeaderboardUploadScoreMethodForceUpdate); // @size $01
  TLeaderboardEntry = record // @size $20
    SteamIDUser: TSteamID; // @offset $00
    GlobalRank: Integer; // @offset $08
    Score: Integer; // @offset $0C
    Details: Integer; // @offset $10
    UGC: UInt64; // @offset $18
  end;

  pLeaderboardEntry = ^TLeaderboardEntry;
  TP2PSessionState = record // @size $14
    ConnectionActive: Byte; // @offset $00
    Connecting: Byte; // @offset $01
    P2PSessionError: Byte; // @offset $02
    UsingRelay: Byte; // @offset $03
    BytesQueuedForSend: Integer; // @offset $04
    PacketsQueuedForSend: Integer; // @offset $08
    RemoteIP: Integer; // @offset $0C
    RemotePort: SmallInt; // @offset $10
  end;

  pP2PSessionState = ^TP2PSessionState;
  TSteamParamStringArray = record // @size $08
    Strings: PPChar; // @offset $00
    Count: Integer; // @offset $04
  end;

  pSteamParamStringArray = ^TSteamParamStringArray;
  TFriendGameInfo = record // @size $18
    GameID: TGameID; // @offset $00
    GameIP: Cardinal; // @offset $08
    GamePort: Word; // @offset $0C
    QueryPort: Word; // @offset $0E
    SteamIDLobby: TSteamID; // @offset $10
  end;

  pFriendGameInfo = ^TFriendGameInfo;
  TSteamControllerState = record // @size $18
    PacketNum: Cardinal; // @offset $00
    Buttons: UInt64; // @offset $08
    LeftPadX: ShortInt; // @offset $10
    LeftPadY: ShortInt; // @offset $11
    RightPadX: ShortInt; // @offset $12
    RightPadY: ShortInt; // @offset $13
  end;

  pSteamControllerState = ^TSteamControllerState;
  TMatchMakingKeyValuePair = record // @size $200
    Key: array[0..255] of Char; // @offset $00
    Value: array[0..255] of Char; // @offset $100
  end;

  pMatchMakingKeyValuePair = ^TMatchMakingKeyValuePair;
  ppMatchMakingKeyValuePair = ^PMatchMakingKeyValuePair;
  TMatchMakingServerResponse = (eServerResponded, eServerFailedToRespond,
    eNoServersListedOnMasterServer); // @size $01
  TOnServerResponded = procedure(Req: Pointer; Server: LongInt); cdecl;
  TOnServerFailedToRespond = procedure(Req: Pointer; Server: LongInt); cdecl;
  TOnServerRefreshComplete = procedure(Req: Pointer; Response: TMatchMakingServerResponse); cdecl;
  TServerDetails = record // @size $130
    ServerName: PChar; // @offset $00
    QueryPort: Word; // @offset $04
    ConnectionPort: Word; // @offset $06
    IP: Cardinal; // @offset $08
    Ping: Integer; // @offset $0C
    HadSuccessfulResponse: Boolean; // @offset $10
    DoNotRefresh: Boolean; // @offset $11
    GameDir: array[0..31] of Char; // @offset $12
    Map: array[0..31] of Char; // @offset $32
    GameDescription: array[0..63] of Char; // @offset $52
    AppID: Cardinal; // @offset $94
    Players: Integer; // @offset $98
    MaxPlayers: Integer; // @offset $9C
    BotPlayers: Integer; // @offset $A0
    Password: Boolean; // @offset $A4
    Secure: Boolean; // @offset $A5
    TimeLastPlayed: Cardinal; // @offset $A8
    ServerVersion: Integer; // @offset $AC
    GameTags: array[0..127] of Char; // @offset $B0
  end;

  TOnAddPlayerToList = procedure(Name: PChar; Score: Integer; TimePlayed: Single); cdecl;
  TSimpleEvent = procedure; cdecl;
  TRulesResponded = procedure(Rule: PChar; Value: PChar); cdecl;
  TServerMode = (eServerModeInvalid, eServerModeNoAuthentication, eServerModeAuthentication,
    eServerModeAuthenticationAndSecure); // @size $01
  TLobbyType = (k_ELobbyTypePrivate, k_ELobbyTypeFriendsOnly, k_ELobbyTypePublic,
    k_ELobbyTypeInvisible); // @size $01
  TLobbyComparison = (k_ELobbyComparisonEqualToOrLessThan = -2, k_ELobbyComparisonLessThan,
    k_ELobbyComparisonEqual, k_ELobbyComparisonGreaterThan,
    k_ELobbyComparisonEqualToOrGreaterThan, k_ELobbyComparisonNotEqual); // @size $01
  TLobbyDistanceFilter = (k_ELobbyDistanceFilterClose, k_ELobbyDistanceFilterDefault,
    k_ELobbyDistanceFilterFar, k_ELobbyDistanceFilterWorldwide); // @size $01
  TOnComputeNewPlayerCompatibilityResult = procedure(eResult: Integer; PlayersThatDontLikeCandidate: Integer;
    PlayersThatCandidateDoesntLike: Integer; ClanPlayersThatDontLikeCandidate: Integer;
    CandidateSteamID: TSteamID); cdecl;
  TOnAssociateWithClanResult = procedure(eResult: Integer); cdecl;
  TOnGameServerReputation = procedure(eResult: TResult; ReputationScore: LongWord; bBanned: Boolean;
    BannedIP: LongWord; usBannedPort: Word; BannedGameID: UInt64; BanExpires: LongWord); cdecl;
  TOnGameServerClientGroupStatus = procedure(UserSteamID: TSteamID; GroupSteamID: TSteamID; Member: Boolean;
    Officer: Boolean); cdecl;
  TOnGameServerGameplayStats = procedure(eResult: TResult; Rank: Integer; TotalConnects: LongWord;
    TotalMinutesPlayed: LongWord); cdecl;
  TOnGameServerPolicyResponse = procedure(Secure: Byte); cdecl;
  TOnGameServerClientAchievementStatus = procedure(SteamID: UInt64; Achievement: TText128; blocked: Boolean); cdecl;
  TOnGameServerClientKick = procedure(SteamID: TSteamID; DenyReason: Integer); cdecl;
  TOnGameServerClientDeny = procedure(SteamID: TSteamID; DenyReason: Integer; OptionalText: TText128); cdecl;
  TOnGameServerClientApprove = procedure(SteamID: TSteamID; OwnerSteamID: TSteamID); cdecl;
  TOnGameServerStatsReceived = procedure(eResult: TResult; UserSteamID: TSteamID); cdecl;
  TOnGameServerStatsStored = procedure(eResult: TResult; UserSteamID: TSteamID); cdecl;
  TOnGameServerStatsUnloaded = procedure(UserSteamID: TSteamID); cdecl;
  TOnSteamServersConnected = procedure; cdecl;
  TOnSteamServerConnectFailure = procedure(eResult: TResult); cdecl;
  TOnSteamServersDisconnected = procedure(eResult: TResult); cdecl;
  TOnClientGameServerDeny = procedure(uAppID: LongWord; GameServerIP: LongWord; GameServerPort: Word;
    Secure: Boolean; Reason: LongWord); cdecl;
  TOnIPCFailure = procedure(FailureType: Byte); cdecl;
  TOnValidateAuthTicketResponse = procedure(SteamID: TSteamID; AuthSessionResponse: Integer;
    OwnerSteamID: TSteamID); cdecl;
  TOnMicroTxnAuthorizationResponse = procedure(AppID: LongWord; OrderID: UInt64; Authorized: Byte); cdecl;
  TOnEncryptedAppTicketResponse = procedure(eResult: Integer); cdecl;
  TOnGetAuthSessionTicketResponse = procedure(AuthTicket: LongWord; eResult: Integer); cdecl;
  TOnGameWebCallback = procedure(URL: TText256); cdecl;
  TOnFavoritesListChanged = procedure(IP: LongWord; QueryPort: LongWord; ConnPort: LongWord; AppID: LongWord;
    Flags: LongWord; bAdd: Boolean; AccotId: LongWord); cdecl;
  TOnLobbyInvite = procedure(UserSteamID: TSteamID; LobbySteamID: TSteamID; GameID: TSteamID); cdecl;
  TOnLobbyEnter = procedure(LobbySteamID: TSteamID; ChatPermissions: LongWord; blocked: Boolean;
    ChatRoomEnterResponse: LongWord); cdecl;
  TOnLobbyDataUpdate = procedure(LobbySteamID: UInt64; MemberSteamID: UInt64; Success: Byte); cdecl;
  TOnLobbyChatUpdate = procedure(LobbySteamID: UInt64; UserChangedSteamID: UInt64;
    MakingChangeSteamID: UInt64; ChatMemberStateChange: LongWord); cdecl;
  TOnLobbyChatMsg = procedure(LobbySteamID: UInt64; UserSteamID: UInt64; ChatEntryType: Byte;
    iChatID: LongWord); cdecl;
  TOnLobbyGameCreated = procedure(LobbySteamID: UInt64; GameServerSteamID: UInt64; IP: LongWord;
    usPort: Word); cdecl;
  TOnLobbyMatchList = procedure(LobbiesMatching: LongWord); cdecl;
  TOnLobbyKicked = procedure(LobbySteamID: UInt64; AdminSteamID: UInt64; KickedDueToDisconnect: Byte); cdecl;
  TOnLobbyCreated = procedure(eResult: TResult; SteamIDLobby: TSteamID); cdecl;
  TOnPSNGameBootInviteResult = procedure(eResult: TResult; LobbySteamID: UInt64); cdecl;
  TOnPSNGameBootInvitinteger = procedure(GameBootInviteExists: Boolean; LobbySteamID: TSteamID); cdecl;
  TOnFavoritesListAccountsUpdated = procedure(eResult: Integer); cdecl;
  TOnUserStatsReceived = procedure(GameID: UInt64; eResult: TResult; UserSteamID: TSteamID); cdecl;
  TOnUserStatsStored = procedure(GameID: UInt64; eResult: Integer); cdecl;
  TOnUserAchievementStored = procedure(GameID: UInt64; bGroupAchievement: Boolean;
    AchievementName: TAchievementName; CurProgress: LongWord; MaxProgress: LongWord); cdecl;
  TOnLeaderboardFindResult = procedure(SteamLeaderboard: UInt64; LeaderboardFod: Byte); cdecl;
  TOnLeaderboardScoresDownloaded = procedure(SteamLeaderboard: UInt64; SteamLeaderboardEntries: UInt64;
    EntryCount: Integer); cdecl;
  TOnLeaderboardScoreUploaded = procedure(Success: Byte; SteamLeaderboard: UInt64; Score: Integer;
    ScoreChanged: Byte; GlobalRankNew: Integer; GlobalRankPrevious: Integer); cdecl;
  TOnNumberOfCurrentPlayers = procedure(Success: Byte; cPlayers: Integer); cdecl;
  TOnUserStatsUnloaded = procedure(steamIDUser: TSteamID); cdecl;
  TOnUserAchievementIconFetched = procedure(GameID: TGameID; AchievementName: TAchievementName;
    Achieved: Boolean; IconHandle: Integer); cdecl;
  TOnGlobalAchievementPercentagesReady = procedure(GameID: UInt64; eResult: Integer); cdecl;
  TOnLeaderboardUGCSet = procedure(eResult: TResult; SteamLeaderboard: UInt64); cdecl;
  TOnGlobalStatsReceived = procedure(GameID: UInt64; eResult: Integer); cdecl;
  TOnDlcInstalled = procedure(AppID: LongWord); cdecl;
  TOnRegisterActivationCodeResponse = procedure(RegisterActivationCodeResult: TResult;
    PackageRegistered: LongWord); cdecl;
  TOnAppProofOfPurchaseKeyResponse = procedure(eResult: TResult; AppID: LongWord; Key: TProofOfPurchaseKey); cdecl;
  TOnNewLaunchQueryParameters = procedure; cdecl;
  TOnP2PSessionRequest = procedure(RemoteSteamID: TSteamID); cdecl;
  TOnP2PSessionConnectFail = procedure(RemoteSteamID: TSteamID; P2PSessionError: Byte); cdecl;
  TOnSocketStatusCallback = procedure(Socket: LongWord; ListenSocket: LongWord; RemoteSteamID: TSteamID;
    SNetSocketState: Integer); cdecl;
  TOnRemoteStorageAppSyncedClient = procedure(AppID: LongWord; eResult: Integer; NumDownloads: Integer); cdecl;
  TOnRemoteStorageAppSyncedServer = procedure(AppID: LongWord; eResult: Integer; NumUploads: Integer); cdecl;
  TOnRemoteStorageAppSyncProgress = procedure(CurrentFile: TFileName; AppID: LongWord;
    uBytesTransferredThisChk: LongWord; AppPercentComplete: Double; Uploading: Boolean); cdecl;
  TOnRemoteStorageAppSyncStatusCheck = procedure(AppID: LongWord; eResult: Integer); cdecl;
  TOnRemoteStorageConflictResolution = procedure(AppID: LongWord; eResult: Integer); cdecl;
  TOnRemoteStorageFileShareResult = procedure(eResult: TResult; hFile: UInt64;
    Filename: TFileName); cdecl;
  TOnRemoteStoragePublishFileResult = procedure(eResult: TResult; PublishedFileId: UInt64;
    UserNeedsToAcceptWorkshopLegalAgreement: Boolean); cdecl;
  TOnRemoteStorageDeletePublishedFileResult = procedure(eResult: TResult; PublishedFileId: UInt64); cdecl;
  TOnRemoteStorageEnumerateUserPublishedFilesResult = procedure(eResult: TResult; ResultsReturned: Integer;
    TotalResultCnt: Integer; PublishedFileId: TPublishedFileId); cdecl;
  TOnRemoteStorageSubscribePublishedFilinteger = procedure(eResult: TResult; PublishedFileId: UInt64); cdecl;
  TOnRemoteStorageEnumerateUserSubscribedFilesResult = procedure(eResult: TResult; ResultsReturned: Integer;
    TotalResultCnt: Integer; PublishedFileId: TPublishedFileId; RTimeSubscribed: TRTimeData); cdecl;
  TOnRemoteStorageSubscribePublishedFileResult = procedure(eResult: TResult; PublishedFileId: UInt64); cdecl;
  TOnRemoteStorageUnsubscribePublishedFileResult = procedure(eResult: TResult; PublishedFileId: UInt64); cdecl;
  TOnRemoteStorageUpdatePublishedFileResult = procedure(eResult: TResult; PublishedFileId: UInt64;
    UserNeedsToAcceptWorkshopLegalAgreement: Boolean); cdecl;
  TOnRemoteStorageDownloadUGCResult = procedure(eResult: TResult; hFile: UInt64; AppID: LongWord;
    SizeInBytes: Integer; Filename: TFileName; OwnerSteamID: UInt64); cdecl;
  TOnRemoteStorageGetPublishedFileDetailsResult = procedure(eResult: TResult; PublishedFileId: UInt64;
    CreatorAppID: LongWord; ConsumerAppID: LongWord; Title: TTitle; Description: TDescription; hFile: UInt64;
    PreviewFile: UInt64; OwnerSteamID: UInt64; rtimeCreated: LongWord; rtimeUpdated: LongWord;
    eVisibility: Integer; Banned: Boolean; Tags: TTags; TagsTrcated: Boolean; Filename: TFileName;
    FileSize: Integer; PreviewFileSize: Integer; URL: TURL; FileType: Integer; AcceptedForUse: Boolean); cdecl;
  TOnRemoteStorageEnumerateWorkshopFilesResult = procedure(eResult: TResult; ResultsReturned: Integer;
    TotalResultCnt: Integer; PublishedFileId: TPublishedFileId; Score: TScore; AppID: LongWord;
    StartIndex: LongWord); cdecl;
  TOnRemoteStorageGetPublishedItemVoteDetailsResult = procedure(eResult: TResult; PublishedFileId: UInt64;
    VotesFor: Integer; VotesAgainst: Integer; Reports: Integer; Score: Single); cdecl;
  TOnRemoteStoragePublishedFileSubscribed = procedure(PublishedFileId: UInt64; AppID: LongWord); cdecl;
  TOnRemoteStoragePublishedFileUnsubscribed = procedure(PublishedFileId: UInt64; AppID: LongWord); cdecl;
  TOnRemoteStoragePublishedFileDeleted = procedure(PublishedFileId: UInt64; AppID: LongWord); cdecl;
  TOnRemoteStorageUpdateUserPublishedItemVoteResult = procedure(eResult: TResult; PublishedFileId: UInt64); cdecl;
  TOnRemoteStorageUserVoteDetails = procedure(eResult: TResult; PublishedFileId: UInt64; eVote: Integer); cdecl;
  TOnRemoteStorageEnumerateUserSharedWorkshopFilesResult = procedure(eResult: TResult;
    ResultsReturned: Integer; TotalResultCount: Integer; PublishedFileId: TPublishedFileId); cdecl;
  TOnRemoteStorageSetUserPublishedFileActionResult = procedure(eResult: TResult; PublishedFileId: UInt64;
    eAction: Integer); cdecl;
  TOnRemoteStorageEnumeratePublishedFilesByUserActionResult = procedure(eResult: TResult; eAction: Integer;
    ResultsReturned: Integer; TotalResultCnt: Integer; PublishedFileId: TPublishedFileId;
    rtimeUpdated: TRTimeData); cdecl;
  TOnRemoteStoragePublishFileProgress = procedure(PercentFile: Double; Preview: Boolean); cdecl;
  TOnRemoteStoragePublishedFileUpdated = procedure(PublishedFileId: UInt64; AppID: LongWord; hFile: UInt64); cdecl;
  TOnScreenshotReady = procedure(LocalHandle: LongWord; eResult: TResult); cdecl;
  TOnScreenshotRequested = procedure; cdecl;
  TOnHTTPRequestCompleted = procedure(Request: LongWord; ContextValue: UInt64; RequestSuccessful: Boolean;
    eStatusCode: Integer); cdecl;
  TOnHTTPRequestHeadersReceived = procedure(Request: LongWord; ContextValue: UInt64); cdecl;
  TOnHTTPRequestDataReceived = procedure(Request: LongWord; ContextValue: UInt64; Offset: LongWord;
    BytesReceived: LongWord); cdecl;
  TOnSteamUnifiedMessagesSendMethodResult = procedure(Handle: UInt64; Context: UInt64; eResult: TResult;
    ResponseSize: LongWord); cdecl;
  TOnSteamUGCQueryCompleted = procedure(Handle: UInt64; eResult: TResult; NumResultsReturned: LongWord;
    TotalMatchingResults: LongWord; CachedData: Boolean); cdecl;
  TOnSteamUGCRequestUGCDetailsResult = procedure(Details: TSteamUGCDetails; CachedData: Boolean); cdecl;
  TOnCreateItemResult = procedure(eResult: TResult; PublishedFileId: UInt64;
    bUserNeedsToAcceptWorkshopLegalAgreement: Boolean); cdecl;
  TOnSubmitItemUpdateResult = procedure(eResult: TResult; bUserNeedsToAcceptWorkshopLegalAgreement: Boolean); cdecl;
  TOnItemInstalled = procedure(AppID: LongWord; PublishedFileId: UInt64); cdecl;
  TOnSteamAppInstalled = procedure(AppID: LongWord); cdecl;
  TOnSteamAppUninstalled = procedure(AppID: LongWord); cdecl;
  TOnPlaybackStatusHasChanged = procedure; cdecl;
  TOnVolumeHasChanged = procedure(NewVolume: Single); cdecl;
  TOnMusicPlayerRemoteWillActivate = procedure; cdecl;
  TOnMusicPlayerRemoteWillDeactivate = procedure; cdecl;
  TOnMusicPlayerRemoteToFront = procedure; cdecl;
  TOnMusicPlayerWillQuit = procedure; cdecl;
  TOnMusicPlayerWantsPlay = procedure; cdecl;
  TOnMusicPlayerWantsPause = procedure; cdecl;
  TOnMusicPlayerWantsPlayPrevious = procedure; cdecl;
  TOnMusicPlayerWantsPlayNext = procedure; cdecl;
  TOnMusicPlayerWantsShuffled = procedure(Shuffled: Boolean); cdecl;
  TOnMusicPlayerWantsLooped = procedure(Looped: Boolean); cdecl;
  TOnMusicPlayerWantsVolume = procedure(NewVolume: Single); cdecl;
  TOnMusicPlayerSelectsQueueEntry = procedure(ID: Integer); cdecl;
  TOnMusicPlayerSelectsPlaylistEntry = procedure(ID: Integer); cdecl;
  TOnCloseBrowser = procedure; cdecl;
  TOnNeedsPaint = procedure(pBGRA: PChar;
    Wide, Tall, UpdateX, UpdateY, UpdateWide, UpdateTall, ScrollX, ScrollY: LongWord;
    PageScale: Single; PageSerial: LongWord); cdecl;
  TOnStartRequest = procedure(URL, Target, PostData: PChar; IsRedirect: Boolean); cdecl;
  TOnFinishedRequest = procedure(URL, PageTitle: PChar); cdecl;
  TOnURLChanged = procedure(URL, PostData: PChar; IsRedirect: Boolean; PageTitle: PChar;
    NewNavigation: Boolean); cdecl;
  TOnOpenLinkInNewTab = procedure(URL: PChar); cdecl;
  TOnChangedTitle = procedure(Title: PChar); cdecl;
  TOnSearchResults = procedure(Results, CurrentMatch: LongWord); cdecl;
  TOnCanGoBackAndForward = procedure(CanGoBack, CanGoForward: Boolean); cdecl;
  TOnHorizontalScroll = procedure(ScrollMax, ScrollCurrent: LongWord; PageScale: Single;
    Visible: Boolean; PageSize: LongWord); cdecl;
  TOnVerticalScroll = procedure(ScrollMax, ScrollCurrent: LongWord; PageScale: Single;
    Visible: Boolean; PageSize: LongWord); cdecl;
  TOnLinkAtPosition = procedure(X, Y: LongWord; URL: PChar; Input, LiveLink: Boolean); cdecl;
  TOnJSAlert = procedure(Msg: PChar); cdecl;
  TOnJSConfirm = procedure(Msg: PChar); cdecl;
  TOnFileOpenDialog = procedure(Title, InitialFile: PChar); cdecl;
  TOnComboNeedsPaint = procedure(pBGRA: PChar; Width, Height: LongWord); cdecl;
  TOnShowPopup = procedure; cdecl;
  TOnHidePopup = procedure; cdecl;
  TOnSizePopup = procedure(X, Y, Width, Height: LongWord); cdecl;
  TOnNewWindow = procedure(URL: PChar; X, Y, Wide, Tall: LongWord); cdecl;
  TOnSetCursor = procedure(MouseCursor: TMouseCursor); cdecl;
  TOnStatusText = procedure(Msg: PChar); cdecl;
  TOnShowToolTip = procedure(Msg: PChar); cdecl;
  TOnUpdateToolTip = procedure(Msg: PChar); cdecl;
  TOnHideToolTip = procedure; cdecl;
  TOnBrowserReady = procedure(IOFailure: Boolean); cdecl;
  TOnIPCountry = procedure; cdecl;
  TOnLowBatteryPower = procedure(MinutesBatteryLeft: Byte); cdecl;
  TOnSteamAPICallCompleted = procedure(AsyncCall: UInt64); cdecl;
  TOnSteamShutdown = procedure; cdecl;
  TOnCheckFileSignature = procedure(CheckFileSignature: Integer); cdecl;
  TOnGamepadTextInputDismissed = procedure(Submitted: Boolean; SubmittedText: LongWord); cdecl;
  TOnPersonaStateChange = procedure(SteamID: UInt64; ChangeFlags: Integer); cdecl;
  TOnGameOverlayActivated = procedure(Active: Byte); cdecl;
  TOnGameServerChangeRequested = procedure(Server: TText64; Password: TText64); cdecl;
  TOnGameLobbyJoinRequested = procedure(LobbySteamID: TSteamID; FriendSteamID: TSteamID); cdecl;
  TOnAvatarImageLoaded = procedure(SteamID: TSteamID; iImage: Integer; iWide: Integer; iTall: Integer); cdecl;
  TOnClanOfficerListResponse = procedure(ClanSteamID: TSteamID; OfficersCount: Integer; Success: Byte); cdecl;
  TOnFriendRichPresenceUpdate = procedure(FriendSteamID: TSteamID; AppID: LongWord); cdecl;
  TOnGameRichPresenceJoinRequested = procedure(FriendSteamID: TSteamID; Connect: TConnectData); cdecl;
  TOnGameConnectedClanChatMsg = procedure(ClanChatSteamID: TSteamID; UserSteamID: TSteamID;
    MessageID: Integer); cdecl;
  TOnGameConnectedChatJoin = procedure(ClanChatSteamID: TSteamID; SUserteamID: TSteamID); cdecl;
  TOnGameConnectedChatLeave = procedure(ClanChatSteamID: TSteamID; UserSteamID: TSteamID; Kicked: Boolean;
    Dropped: Boolean); cdecl;
  TOnDownloadClanActivityCountsResult = procedure(Success: Boolean); cdecl;
  TOnJoinClanChatRoomCompletionResult = procedure(ClanChatSteamID: TSteamID; ChatRoomEnterResponse: Integer); cdecl;
  TOnGameConnectedFriendChatMsg = procedure(UserSteamID: TSteamID; iMessageID: Integer); cdecl;
  TOnFriendsGetFollowerCount = procedure(eResult: TResult; SteamID: TSteamID; Count: Integer); cdecl;
  TOnFriendsIsFollowing = procedure(eResult: TResult; SteamID: TSteamID; IsFollowing: Boolean); cdecl;
  TOnFriendsEnumerateFollowingList = procedure(eResult: TResult; Followers: TFollowers;
    ResultsReturned: Integer; TotalResultCnt: Integer); cdecl;
  TOnSetPersonaNameResponse = procedure(Success: Boolean; LocalSuccess: Boolean; result: Integer); cdecl;
  THTMLSurfaceCallbacks = record // @size $68
    OnCloseBrowser: TOnCloseBrowser; // @offset $00
    OnNeedsPaint: TOnNeedsPaint; // @offset $04
    OnStartRequest: TOnStartRequest; // @offset $08
    OnFinishedRequest: TOnFinishedRequest; // @offset $0C
    OnURLChanged: TOnURLChanged; // @offset $10
    OnOpenLinkInNewTab: TOnOpenLinkInNewTab; // @offset $14
    OnChangedTitle: TOnChangedTitle; // @offset $18
    OnSearchResults: TOnSearchResults; // @offset $1C
    OnCanGoBackAndForward: TOnCanGoBackAndForward; // @offset $20
    OnHorizontalScroll: TOnHorizontalScroll; // @offset $24
    OnVerticalScroll: TOnVerticalScroll; // @offset $28
    OnLinkAtPosition: TOnLinkAtPosition; // @offset $2C
    OnJSAlert: TOnJSAlert; // @offset $30
    OnJSConfirm: TOnJSConfirm; // @offset $34
    OnFileOpenDialog: TOnFileOpenDialog; // @offset $38
    OnComboNeedsPaint: TOnComboNeedsPaint; // @offset $3C
    OnShowPopup: TOnShowPopup; // @offset $40
    OnHidePopup: TOnHidePopup; // @offset $44
    OnSizePopup: TOnSizePopup; // @offset $48
    OnNewWindow: TOnNewWindow; // @offset $4C
    OnSetCursor: TOnSetCursor; // @offset $50
    OnStatusText: TOnStatusText; // @offset $54
    OnShowToolTip: TOnShowToolTip; // @offset $58
    OnUpdateToolTip: TOnUpdateToolTip; // @offset $5C
    OnHideToolTip: TOnHideToolTip; // @offset $60
    OnBrowserReady: TOnBrowserReady; // @offset $64
  end;

  TSteamCallbacks = record // @size $244
    OnComputeNewPlayerCompatibilityResult: TOnComputeNewPlayerCompatibilityResult; // @offset $00
    OnAssociateWithClanResult: TOnAssociateWithClanResult; // @offset $04
    OnGameServerReputation: TOnGameServerReputation; // @offset $08
    OnGameServerClientGroupStatus: TOnGameServerClientGroupStatus; // @offset $0C
    OnGameServerGameplayStats: TOnGameServerGameplayStats; // @offset $10
    OnGameServerPolicyResponse: TOnGameServerPolicyResponse; // @offset $14
    OnGameServerClientAchievementStatus: TOnGameServerClientAchievementStatus; // @offset $18
    OnGameServerClientKick: TOnGameServerClientKick; // @offset $1C
    OnGameServerClientDeny: TOnGameServerClientDeny; // @offset $20
    OnGameServerClientApprove: TOnGameServerClientApprove; // @offset $24
    OnGameServerStatsReceived: TOnGameServerStatsReceived; // @offset $28
    OnGameServerStatsStored: TOnGameServerStatsStored; // @offset $2C
    OnGameServerStatsUnloaded: TOnGameServerStatsUnloaded; // @offset $30
    OnSteamServersConnected: TOnSteamServersConnected; // @offset $34
    OnSteamServerConnectFailure: TOnSteamServerConnectFailure; // @offset $38
    OnSteamServersDisconnected: TOnSteamServersDisconnected; // @offset $3C
    OnClientGameServerDeny: TOnClientGameServerDeny; // @offset $40
    OnIPCFailure: TOnIPCFailure; // @offset $44
    OnValidateAuthTicketResponse: TOnValidateAuthTicketResponse; // @offset $48
    OnMicroTxnAuthorizationResponse: TOnMicroTxnAuthorizationResponse; // @offset $4C
    OnEncryptedAppTicketResponse: TOnEncryptedAppTicketResponse; // @offset $50
    OnGetAuthSessionTicketResponse: TOnGetAuthSessionTicketResponse; // @offset $54
    OnGameWebCallback: TOnGameWebCallback; // @offset $58
    OnFavoritesListChanged: TOnFavoritesListChanged; // @offset $5C
    OnLobbyInvite: TOnLobbyInvite; // @offset $60
    OnLobbyEnter: TOnLobbyEnter; // @offset $64
    OnLobbyDataUpdate: TOnLobbyDataUpdate; // @offset $68
    OnLobbyChatUpdate: TOnLobbyChatUpdate; // @offset $6C
    OnLobbyChatMsg: TOnLobbyChatMsg; // @offset $70
    OnLobbyGameCreated: TOnLobbyGameCreated; // @offset $74
    OnLobbyMatchList: TOnLobbyMatchList; // @offset $78
    OnLobbyKicked: TOnLobbyKicked; // @offset $7C
    OnLobbyCreated: TOnLobbyCreated; // @offset $80
    OnPSNGameBootInviteResult: TOnPSNGameBootInviteResult; // @offset $84
    OnFavoritesListAccountsUpdated: TOnFavoritesListAccountsUpdated; // @offset $88
    OnFavoritesListChanged_MS: TOnFavoritesListChanged; // @offset $8C
    OnLobbyInvite_MS: TOnLobbyInvite; // @offset $90
    OnLobbyEnter_MS: TOnLobbyEnter; // @offset $94
    OnLobbyDataUpdate_MS: TOnLobbyDataUpdate; // @offset $98
    OnLobbyChatUpdate_MS: TOnLobbyChatUpdate; // @offset $9C
    OnLobbyChatMsg_MS: TOnLobbyChatMsg; // @offset $A0
    OnLobbyGameCreated_MS: TOnLobbyGameCreated; // @offset $A4
    OnLobbyMatchList_MS: TOnLobbyMatchList; // @offset $A8
    OnLobbyKicked_MS: TOnLobbyKicked; // @offset $AC
    OnLobbyCreated_MS: TOnLobbyCreated; // @offset $B0
    OnPSNGameBootInviteResult_MS: TOnPSNGameBootInviteResult; // @offset $B4
    OnFavoritesListAccountsUpdated_MS: TOnFavoritesListAccountsUpdated; // @offset $B8
    OnUserStatsReceived: TOnUserStatsReceived; // @offset $BC
    OnUserStatsStored: TOnUserStatsStored; // @offset $C0
    OnUserAchievementStored: TOnUserAchievementStored; // @offset $C4
    OnLeaderboardFindResult: TOnLeaderboardFindResult; // @offset $C8
    OnLeaderboardScoresDownloaded: TOnLeaderboardScoresDownloaded; // @offset $CC
    OnLeaderboardScoreUploaded: TOnLeaderboardScoreUploaded; // @offset $D0
    OnNumberOfCurrentPlayers: TOnNumberOfCurrentPlayers; // @offset $D4
    OnUserStatsUnloaded: TOnUserStatsUnloaded; // @offset $D8
    OnUserAchievementIconFetched: TOnUserAchievementIconFetched; // @offset $DC
    OnGlobalAchievementPercentagesReady: TOnGlobalAchievementPercentagesReady; // @offset $E0
    OnLeaderboardUGCSet: TOnLeaderboardUGCSet; // @offset $E4
    OnGlobalStatsReceived: TOnGlobalStatsReceived; // @offset $E8
    OnDlcInstalled: TOnDlcInstalled; // @offset $EC
    OnRegisterActivationCodeResponse: TOnRegisterActivationCodeResponse; // @offset $F0
    OnAppProofOfPurchaseKeyResponse: TOnAppProofOfPurchaseKeyResponse; // @offset $F4
    OnNewLaunchQueryParameters: TOnNewLaunchQueryParameters; // @offset $F8
    OnP2PSessionRequest: TOnP2PSessionRequest; // @offset $FC
    OnP2PSessionConnectFail: TOnP2PSessionConnectFail; // @offset $100
    OnSocketStatusCallback: TOnSocketStatusCallback; // @offset $104
    OnRemoteStorageAppSyncedClient: TOnRemoteStorageAppSyncedClient; // @offset $108
    OnRemoteStorageAppSyncedServer: TOnRemoteStorageAppSyncedServer; // @offset $10C
    OnRemoteStorageAppSyncProgress: TOnRemoteStorageAppSyncProgress; // @offset $110
    OnRemoteStorageAppSyncStatusCheck: TOnRemoteStorageAppSyncStatusCheck; // @offset $114
    OnRemoteStorageConflictResolution: TOnRemoteStorageConflictResolution; // @offset $118
    OnRemoteStorageFileShareResult: TOnRemoteStorageFileShareResult; // @offset $11C
    OnRemoteStoragePublishFileResult: TOnRemoteStoragePublishFileResult; // @offset $120
    OnRemoteStorageDeletePublishedFileResult: TOnRemoteStorageDeletePublishedFileResult; // @offset $124
    OnRemoteStorageEnumerateUserPublishedFilesResult: TOnRemoteStorageEnumerateUserPublishedFilesResult; // @offset $128
    OnRemoteStorageSubscribePublishedFileResult: TOnRemoteStorageSubscribePublishedFileResult; // @offset $12C
    OnRemoteStorageEnumerateUserSubscribedFilesResult: TOnRemoteStorageEnumerateUserSubscribedFilesResult; // @offset $130
    OnRemoteStorageUnsubscribePublishedFileResult: TOnRemoteStorageUnsubscribePublishedFileResult; // @offset $134
    OnRemoteStorageUpdatePublishedFileResult: TOnRemoteStorageUpdatePublishedFileResult; // @offset $138
    OnRemoteStorageDownloadUGCResult: TOnRemoteStorageDownloadUGCResult; // @offset $13C
    OnRemoteStorageGetPublishedFileDetailsResult: TOnRemoteStorageGetPublishedFileDetailsResult; // @offset $140
    OnRemoteStorageEnumerateWorkshopFilesResult: TOnRemoteStorageEnumerateWorkshopFilesResult; // @offset $144
    OnRemoteStorageGetPublishedItemVoteDetailsResult: TOnRemoteStorageGetPublishedItemVoteDetailsResult; // @offset $148
    OnRemoteStoragePublishedFileSubscribed: TOnRemoteStoragePublishedFileSubscribed; // @offset $14C
    OnRemoteStoragePublishedFileUnsubscribed: TOnRemoteStoragePublishedFileUnsubscribed; // @offset $150
    OnRemoteStoragePublishedFileDeleted: TOnRemoteStoragePublishedFileDeleted; // @offset $154
    OnRemoteStorageUpdateUserPublishedItemVoteResult: TOnRemoteStorageUpdateUserPublishedItemVoteResult; // @offset $158
    OnRemoteStorageUserVoteDetails: TOnRemoteStorageUserVoteDetails; // @offset $15C
    OnRemoteStorageEnumerateUserSharedWorkshopFilesResult: TOnRemoteStorageEnumerateUserSharedWorkshopFilesResult; // @offset $160
    OnRemoteStorageSetUserPublishedFileActionResult: TOnRemoteStorageSetUserPublishedFileActionResult; // @offset $164
    OnRemoteStorageEnumeratePublishedFilesByUserActionResult: TOnRemoteStorageEnumeratePublishedFilesByUserActionResult; // @offset $168
    OnRemoteStoragePublishFileProgress: TOnRemoteStoragePublishFileProgress; // @offset $16C
    OnRemoteStoragePublishedFileUpdated: TOnRemoteStoragePublishedFileUpdated; // @offset $170
    OnScreenshotReady: TOnScreenshotReady; // @offset $174
    OnScreenshotRequested: TOnScreenshotRequested; // @offset $178
    OnHTTPRequestCompleted: TOnHTTPRequestCompleted; // @offset $17C
    OnHTTPRequestHeadersReceived: TOnHTTPRequestHeadersReceived; // @offset $180
    OnHTTPRequestDataReceived: TOnHTTPRequestDataReceived; // @offset $184
    OnSteamUnifiedMessagesSendMethodResult: TOnSteamUnifiedMessagesSendMethodResult; // @offset $188
    OnSteamUGCQueryCompleted: TOnSteamUGCQueryCompleted; // @offset $18C
    OnSteamUGCRequestUGCDetailsResult: TOnSteamUGCRequestUGCDetailsResult; // @offset $190
    OnCreateItemResult: TOnCreateItemResult; // @offset $194
    OnSubmitItemUpdateResult: TOnSubmitItemUpdateResult; // @offset $198
    OnItemInstalled: TOnItemInstalled; // @offset $19C
    OnSteamAppInstalled: TOnSteamAppInstalled; // @offset $1A0
    OnSteamAppUninstalled: TOnSteamAppUninstalled; // @offset $1A4
    OnPlaybackStatusHasChanged: TOnPlaybackStatusHasChanged; // @offset $1A8
    OnVolumeHasChanged: TOnVolumeHasChanged; // @offset $1AC
    OnMusicPlayerRemoteWillActivate: TOnMusicPlayerRemoteWillActivate; // @offset $1B0
    OnMusicPlayerRemoteWillDeactivate: TOnMusicPlayerRemoteWillDeactivate; // @offset $1B4
    OnMusicPlayerRemoteToFront: TOnMusicPlayerRemoteToFront; // @offset $1B8
    OnMusicPlayerWillQuit: TOnMusicPlayerWillQuit; // @offset $1BC
    OnMusicPlayerWantsPlay: TOnMusicPlayerWantsPlay; // @offset $1C0
    OnMusicPlayerWantsPause: TOnMusicPlayerWantsPause; // @offset $1C4
    OnMusicPlayerWantsPlayPrevious: TOnMusicPlayerWantsPlayPrevious; // @offset $1C8
    OnMusicPlayerWantsPlayNext: TOnMusicPlayerWantsPlayNext; // @offset $1CC
    OnMusicPlayerWantsShuffled: TOnMusicPlayerWantsShuffled; // @offset $1D0
    OnMusicPlayerWantsLooped: TOnMusicPlayerWantsLooped; // @offset $1D4
    OnMusicPlayerWantsVolume: TOnMusicPlayerWantsVolume; // @offset $1D8
    OnMusicPlayerSelectsQueueEntry: TOnMusicPlayerSelectsQueueEntry; // @offset $1DC
    OnMusicPlayerSelectsPlaylistEntry: TOnMusicPlayerSelectsPlaylistEntry; // @offset $1E0
    OnIPCountry: TOnIPCountry; // @offset $1E4
    OnLowBatteryPower: TOnLowBatteryPower; // @offset $1E8
    OnSteamAPICallCompleted: TOnSteamAPICallCompleted; // @offset $1EC
    OnSteamShutdown: TOnSteamShutdown; // @offset $1F0
    OnCheckFileSignature: TOnCheckFileSignature; // @offset $1F4
    OnGamepadTextInputDismissed: TOnGamepadTextInputDismissed; // @offset $1F8
    OnPersonaStateChange: TOnPersonaStateChange; // @offset $1FC
    OnGameOverlayActivated: TOnGameOverlayActivated; // @offset $200
    OnGameServerChangeRequested: TOnGameServerChangeRequested; // @offset $204
    OnGameLobbyJoinRequested: TOnGameLobbyJoinRequested; // @offset $208
    OnAvatarImageLoaded: TOnAvatarImageLoaded; // @offset $20C
    OnClanOfficerListResponse: TOnClanOfficerListResponse; // @offset $210
    OnFriendRichPresenceUpdate: TOnFriendRichPresenceUpdate; // @offset $214
    OnGameRichPresenceJoinRequested: TOnGameRichPresenceJoinRequested; // @offset $218
    OnGameConnectedClanChatMsg: TOnGameConnectedClanChatMsg; // @offset $21C
    OnGameConnectedChatJoin: TOnGameConnectedChatJoin; // @offset $220
    OnGameConnectedChatLeave: TOnGameConnectedChatLeave; // @offset $224
    OnDownloadClanActivityCountsResult: TOnDownloadClanActivityCountsResult; // @offset $228
    OnJoinClanChatRoomCompletionResult: TOnJoinClanChatRoomCompletionResult; // @offset $22C
    OnGameConnectedFriendChatMsg: TOnGameConnectedFriendChatMsg; // @offset $230
    OnFriendsGetFollowerCount: TOnFriendsGetFollowerCount; // @offset $234
    OnFriendsIsFollowing: TOnFriendsIsFollowing; // @offset $238
    OnFriendsEnumerateFollowingList: TOnFriendsEnumerateFollowingList; // @offset $23C
    OnSetPersonaNameResponse: TOnSetPersonaNameResponse; // @offset $240
  end;


function SteamwrapGetAppID(const Value: TGameID): Integer; // @unbound
function SteamwrapGetType(const Value: TGameID): Integer; // @unbound
function SteamwrapGetModID(const Value: TGameID): Integer; // @unbound
function SteamwrapGetAccountID(const Value: TSteamID): Cardinal; // @addr $6ECBE8
function SteamwrapGetAccountInstance(const Value: TSteamID): Cardinal; // @addr $6ECBEC
function SteamwrapGetAccountType(const Value: TSteamID): TAccountType; // @addr $6ECC04
function SteamwrapGetUniverse(const Value: TSteamID): TUniverse; // @addr $6ECC0C

implementation

uses SysUtils;

{ @routine $6ECBE8 SteamwrapGetAccountID }
function SteamwrapGetAccountID(const Value: TSteamID): Cardinal;
begin
  Result := Value.Account;
end;
{ @end $6ECBE8 }

{ @routine $6ECBEC SteamwrapGetAccountInstance }
function SteamwrapGetAccountInstance(const Value: TSteamID): Cardinal;
begin
  Result := ((Value.InstanceAndType and $0F) shl 16) + Word(Value.InstanceLow);
end;
{ @end $6ECBEC }

{ @routine $6ECC04 SteamwrapGetAccountType }
function SteamwrapGetAccountType(const Value: TSteamID): TAccountType;
begin
  Result := TAccountType(Value.InstanceAndType shr 4);
end;
{ @end $6ECC04 }

{ @routine $6ECC0C SteamwrapGetUniverse }
function SteamwrapGetUniverse(const Value: TSteamID): TUniverse;
begin
  Result := TUniverse(Value.Universe);
end;
{ @end $6ECC0C }

function SteamwrapGetAppID(const Value: TGameID): Integer;
begin
  Result := ((SmallInt(Int64Rec(Value).Words[1]) and $0F) shl 16) + Word(Value.AppIDLow);
end;

function SteamwrapGetType(const Value: TGameID): Integer;
begin
  Result := Value.GameType;
end;

function SteamwrapGetModID(const Value: TGameID): Integer;
begin
  Result := Value.ModID;
end;

// @unit-initialization $6ECC40
// @unit-finalization $6ECC10
initialization
finalization
end.
