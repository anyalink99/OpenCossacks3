// =============================================================== //
// Bucket: _misc/_misc
// Functions: 507
// =============================================================== //
//
// Table of contents:
//   ASAPCadencerCount                                            @ 006b3d24  body=6, callers=0
//   Abs                                                          @ 0060e224  body=21, callers=0
//   AddObjectToDestroyList                                       @ 006b4660  body=28, callers=0
//   AddProcAddress                                               @ 00611844  body=114, callers=0
//   AmbientThreadListImportFile                                  @ 006bb36c  body=84, callers=0
//   ApplicationInvalidate                                        @ 006b4688  body=87, callers=0
//   ApplicationProcessMessages                                   @ 006b46e0  body=14, callers=0
//   ArcCos                                                       @ 0060e384  body=24, callers=0
//   ArcSin                                                       @ 0060e36c  body=24, callers=0
//   ArcTan                                                       @ 0060e39c  body=23, callers=0
//   ArgumentsToSerialTypes                                       @ 006c5710  body=40, callers=0
//   AssignTrackPointFromParent                                   @ 00651534  body=29, callers=0
//   Assigned                                                     @ 006c4650  body=14, callers=0
//   AttachGUIElementToElement                                    @ 006749f8  body=61, callers=0
//   AutoScanAIRegionEvadePortal                                  @ 006a9744  body=1405, callers=0
//   BeginPlayingCurrentScenario                                  @ 006acb8c  body=60, callers=0
//   BoolToStr                                                    @ 0060e154  body=20, callers=0
//   BreakConnectionsByTrackNodes                                 @ 0068a880  body=37, callers=0
//   BreakWallByGOHandle                                          @ 006b23ec  body=106, callers=0
//   CalcGroupUnitsMinMaxDistanceByHandle                         @ 006657a0  body=256, callers=0
//   CalcThrowBehaviourDirection                                  @ 006de8c0  body=75, callers=0
//   CanSupportOldDpiAwareness                                    @ 006116e4  body=15, callers=0
//   CanSupportPerMonitorDpi                                      @ 006116d4  body=15, callers=0
//   Ceil                                                         @ 0060e1fc  body=15, callers=0
//   Chr                                                          @ 0060e080  body=10, callers=0
//   Clamp                                                        @ 0060e3b4  body=30, callers=0
//   ClampInt                                                     @ 0060e3d4  body=21, callers=0
//   CleanRecordManager                                           @ 006aee68  body=17, callers=0
//   CleanSerialTypes                                             @ 006c5704  body=11, callers=0
//   ClearEditManagerPickedObjects                                @ 006a9204  body=34, callers=0
//   ClearFriendPlayersByHandle                                   @ 006982d0  body=29, callers=0
//   ClearVariables                                               @ 006c39b8  body=17, callers=0
//   CloseQuery                                                   @ 006ac310  body=16, callers=0
//   ConnectTrackNodesByHandle                                    @ 0068a7bc  body=82, callers=0
//   ConsoleClear                                                 @ 00705b68  body=92, callers=0
//   ConsoleRead                                                  @ 00705af8  body=36, callers=0
//   ConsoleReadln                                                @ 00705b1c  body=62, callers=0
//   ConsoleWrite                                                 @ 00705a24  body=78, callers=0
//   ConsoleWriteToFile                                           @ 00705bc4  body=67, callers=0
//   ConsoleWriteln                                               @ 00705a80  body=94, callers=0
//   ConstructorTypeBase                                          @ 006c54b8  body=23, callers=0
//   CopyFileStream                                               @ 0060faa0  body=144, callers=0
//   Cos                                                          @ 0060e33c  body=24, callers=0
//   CreateFunction                                               @ 006118c4  body=78, callers=0
//   CreateGroup                                                  @ 00660c88  body=80, callers=0
//   CreatePlayer                                                 @ 00694a88  body=87, callers=0
//   CreatePoolGameObjectHandle                                   @ 00654e0c  body=247, callers=0
//   CreateSnapShot                                               @ 0067afcc  body=514, callers=0
//   CreateSnapShotExt                                            @ 0067b298  body=573, callers=0
//   CreateTypeBase                                               @ 006c547c  body=32, callers=0
//   DScriptAssignDataTypeBase                                    @ 006c5638  body=35, callers=0
//   DScriptGetgDbgString0                                        @ 0060f2f8  body=23, callers=0
//   DScriptIsSameTypeBase                                        @ 006c561c  body=27, callers=0
//   DScriptSetgDbgString0                                        @ 0060f2b0  body=60, callers=0
//   DateTimeFormat                                               @ 0060eab8  body=33, callers=0
//   DateTimeNow                                                  @ 0060ea98  body=30, callers=0
//   Dec                                                          @ 0060e2c4  body=15, callers=0
//   DefaultSystemCodePage                                        @ 0060f24c  body=6, callers=0
//   DelFOWObjects                                                @ 006b8344  body=43, callers=0
//   DeleteVariableByIndex                                        @ 006c3364  body=26, callers=0
//   DestroyDecalByHandle                                         @ 006b382c  body=31, callers=0
//   DestroyEditManagerPickedObjects                              @ 006acc60  body=23, callers=0
//   DestroyGUIChildren                                           @ 0067498c  body=105, callers=0
//   DestroyGUIElement                                            @ 0067495c  body=48, callers=0
//   DestroyGameManagerPickedObjects                              @ 006acc78  body=23, callers=0
//   DestroyPFXManager                                            @ 006debb4  body=41, callers=0
//   DestroyTypeBase                                              @ 006c549c  body=25, callers=0
//   DestructorTypeBase                                           @ 006c54d0  body=23, callers=0
//   EmulateGUIShortcut                                           @ 00676904  body=28, callers=0
//   EndPlayingCurrentScenario                                    @ 006acbc8  body=60, callers=0
//   ErrorLog                                                     @ 0060dc58  body=52, callers=0
//   EvaluateCode                                                 @ 006c4a0c  body=20, callers=0
//   EvaluateCodeThread                                           @ 006c4a34  body=20, callers=0
//   EvaluateFile                                                 @ 006c4a20  body=20, callers=0
//   EvaluateFileThread                                           @ 006c4a48  body=20, callers=0
//   ExchangePlayerIndex                                          @ 00694b98  body=29, callers=0
//   ExecuteState                                                 @ 006c3174  body=23, callers=0
//   Exp                                                          @ 0060e464  body=24, callers=0
//   ExportCameras                                                @ 006afa1c  body=78, callers=0
//   ExportTextCameras                                            @ 006afabc  body=52, callers=0
//   ExprotSnapShotFromCurrentMap                                 @ 006aea38  body=110, callers=0
//   ExtractFileExt                                               @ 0060ea50  body=18, callers=0
//   ExtractFileName                                              @ 0060e9f4  body=90, callers=0
//   ExtractFilePath                                              @ 0060ea64  body=18, callers=0
//   FastClearPlayers                                             @ 00699f90  body=32, callers=0
//   FillMem                                                      @ 006c460c  body=58, callers=0
//   FindUniqIdByGameObject                                       @ 006b37ac  body=26, callers=0
//   FloatToStr                                                   @ 0060e168  body=25, callers=0
//   Floor                                                        @ 0060e1ec  body=15, callers=0
//   FormatColorTagCount                                          @ 0067d908  body=15, callers=0
//   FormatColorToHex3                                            @ 0067d9a8  body=42, callers=0
//   FormatColorToHex4                                            @ 0067d9d4  body=43, callers=0
//   FormatGetJustTextWithoutTags                                 @ 0067d918  body=61, callers=0
//   FormatHexToColor3                                            @ 0067da00  body=105, callers=0
//   FormatHexToColor4                                            @ 0067da7c  body=118, callers=0
//   FormatIsHexString                                            @ 0067d960  body=58, callers=0
//   FormatPosToTextPos                                           @ 0067d4c8  body=18, callers=0
//   FormatRefCount                                               @ 0067d5ec  body=15, callers=0
//   FormatRefData                                                @ 0067d5fc  body=29, callers=0
//   FormatStyleTagCount                                          @ 0067d8f8  body=15, callers=0
//   FormatTagCount                                               @ 0067d88c  body=61, callers=0
//   FormatTagCountData                                           @ 0067d8d8  body=29, callers=0
//   FormatTagData                                                @ 0067d740  body=33, callers=0
//   FrameCount                                                   @ 006b46f0  body=17, callers=0
//   FramesPerSecond                                              @ 006b3d48  body=44, callers=0
//   FramesPerSecondText                                          @ 006b3d74  body=53, callers=0
//   FreeLibrary                                                  @ 00401380  body=6, callers=1
//   FreeLibrary                                                  @ 00401380  body=6, callers=1
//   FreeLibrary                                                  @ 00401380  body=6, callers=1
//   FreeMem                                                      @ 006c4584  body=49, callers=0
//   FreeToPoolGameObjectHandle                                   @ 00654f24  body=257, callers=0
//   FreeToPoolGameObjectTimeoutHandle                            @ 00655058  body=52, callers=0
//   GObjDoProcFrndsStLog2                                        @ 006543d8  body=677, callers=0
//   GenerateMapNeeded                                            @ 006ab83c  body=476, callers=0
//   GenerateMapNeededExt                                         @ 006aba18  body=463, callers=0
//   GenerateMapNeededExtBorder                                   @ 006abbe8  body=468, callers=0
//   GenerateMapRandKey                                           @ 006ac244  body=31, callers=0
//   GetAbsSoundManagerListenerAsObject                           @ 006bbee0  body=43, callers=0
//   GetActiveTrackNodeListIndex                                  @ 0068b018  body=21, callers=0
//   GetAngleToPosition                                           @ 0060e924  body=189, callers=0
//   GetAngleViaDirectionByHandle                                 @ 0066223c  body=45, callers=0
//   GetAntiAliasing                                              @ 006afcd8  body=72, callers=0
//   GetAppParamCom                                               @ 006b8730  body=73, callers=0
//   GetAppParamDef                                               @ 006b87ac  body=74, callers=0
//   GetAppParamExist                                             @ 006b8728  body=6, callers=0
//   GetAppParamVal                                               @ 006b8788  body=35, callers=0
//   GetAppSaveDirectoryPath                                      @ 006b4734  body=15, callers=0
//   GetApplicationFileName                                       @ 0061121c  body=22, callers=0
//   GetArrowAngle                                                @ 006a9fc8  body=75, callers=0
//   GetAvailableResolutionsToActiveParser                        @ 006aeac0  body=595, callers=0
//   GetBehavioursCanAdd                                          @ 006dd5a0  body=74, callers=0
//   GetBlendToLightPattern                                       @ 00603a6c  body=56, callers=0
//   GetBlendToLightPatternInterval                               @ 00603a1c  body=35, callers=0
//   GetBoolValueByIndex                                          @ 006c3330  body=23, callers=0
//   GetBoolValueByName                                           @ 006c3254  body=23, callers=0
//   GetBuildVersion                                              @ 0060eadc  body=29, callers=0
//   GetCastlePlayerBounds                                        @ 00698b8c  body=600, callers=0
//   GetCastlePlayerOuterBarbakanHandle                           @ 00698de8  body=1199, callers=0
//   GetCirclesCountAroundCircle                                  @ 0060eb34  body=18, callers=0
//   GetClimaticZoneIndexByParams                                 @ 006b189c  body=48, callers=0
//   GetClipCursor                                                @ 006b881c  body=15, callers=0
//   GetCoreVersion                                               @ 0060eb1c  body=6, callers=0
//   GetDEPExcepted                                               @ 00611268  body=8, callers=0
//   GetDOFEnable                                                 @ 006afafc  body=34, callers=0
//   GetDateTimeManagerEnabled                                    @ 006af9b4  body=9, callers=0
//   GetDay                                                       @ 006a90d4  body=36, callers=0
//   GetDecalsInArea                                              @ 006b1b1c  body=202, callers=0
//   GetDelimiterStringByIndex                                    @ 0060f62c  body=29, callers=0
//   GetDelimiterStringCount                                      @ 0060f614  body=21, callers=0
//   GetDetectClassInstance                                       @ 0060fdc8  body=25, callers=0
//   GetDetectClassName                                           @ 0060fd7c  body=76, callers=0
//   GetDisplayMode                                               @ 006aee3c  body=42, callers=0
//   GetEffectsCanAdd                                             @ 006dd5ec  body=74, callers=0
//   GetFOWLOSData                                                @ 006b8524  body=54, callers=0
//   GetFXAAEnable                                                @ 006afb94  body=34, callers=0
//   GetFloatValueByIndex                                         @ 006c32c0  body=32, callers=0
//   GetFloatValueByName                                          @ 006c31c4  body=32, callers=0
//   GetFogEnable                                                 @ 006b4744  body=23, callers=0
//   GetFormatFontFamilyCount                                     @ 0067d220  body=53, callers=0
//   GetFormatFontFamilyIndexByStyle                              @ 0067d2e8  body=54, callers=0
//   GetFormatFontFamilyNameByIndex                               @ 0067d258  body=69, callers=0
//   GetFormatFontFamilyNameByStyle                               @ 0067d320  body=69, callers=0
//   GetFormatFontFamilyStyleByIndex                              @ 0067d2a0  body=69, callers=0
//   GetFormatMap                                                 @ 006b6438  body=15, callers=0
//   GetFriendPlayerHandleByIndex                                 @ 00694fd8  body=99, callers=0
//   GetGRHandleByIndex                                           @ 00660ee8  body=75, callers=0
//   GetGRHandleByPlayerHandleByIndex                             @ 00660f34  body=70, callers=0
//   GetGUPProgressBarFullScreen                                  @ 00676510  body=26, callers=0
//   GetGlobalMapGeneratorRandomKey                               @ 006ac2b4  body=44, callers=0
//   GetGroupsListCount                                           @ 00664cc8  body=12, callers=0
//   GetGroupsListGroupHandleByIndex                              @ 00664cd4  body=53, callers=0
//   GetGroupsListInArea                                          @ 00664c44  body=126, callers=0
//   GetHandleEditManagerPickedObjects                            @ 006b7d54  body=134, callers=0
//   GetHandleGameManagerPickedObjects                            @ 006b7df4  body=134, callers=0
//   GetHardwareCPUInfo                                           @ 006108d0  body=102, callers=0
//   GetHardwareRAMInfo                                           @ 00610938  body=122, callers=0
//   GetHeightData                                                @ 006b31c4  body=313, callers=0
//   GetHighlightRenderSettings                                   @ 006e055c  body=214, callers=0
//   GetHour                                                      @ 006a9120  body=36, callers=0
//   GetIndexByName                                               @ 006c3380  body=26, callers=0
//   GetIndexOfObjectByBaseName                                   @ 006aa814  body=48, callers=0
//   GetIntValueByIndex                                           @ 006c32fc  body=23, callers=0
//   GetIntValueByName                                            @ 006c3200  body=23, callers=0
//   GetInvertAngleViaDirectionByHandle                           @ 0066226c  body=47, callers=0
//   GetIsFriendPlayers                                           @ 00694cb8  body=82, callers=0
//   GetIsFriendPlayersByHandle                                   @ 00694d0c  body=72, callers=0
//   GetKeyCodeByName                                             @ 00675484  body=23, callers=1
//   GetKeyNameByCode                                             @ 0067549c  body=24, callers=0
//   GetLastCreateSnapShotFileName                                @ 0067b5a0  body=21, callers=0
//   GetLastOSError                                               @ 0061173c  body=6, callers=0
//   GetLayerTrackNodesCount                                      @ 0068a93c  body=37, callers=0
//   GetLensFlareAngle                                            @ 00603844  body=46, callers=0
//   GetLensFlareFileName                                         @ 00603928  body=45, callers=0
//   GetLensFlareZOffset                                          @ 0060389c  body=46, callers=0
//   GetLightPatternID                                            @ 00603acc  body=101, callers=0
//   GetLightPatternsCount                                        @ 00603aa4  body=37, callers=0
//   GetMem                                                       @ 006c450c  body=50, callers=0
//   GetMeshNameOfObjectByIndex                                   @ 006aa844  body=111, callers=0
//   GetMeshUseableOfObjectByIndex                                @ 006aa8b4  body=95, callers=0
//   GetMinMaxGridCols                                            @ 006637e4  body=45, callers=0
//   GetMiniMapFrustumVisible                                     @ 00674f38  body=26, callers=0
//   GetMinute                                                    @ 006a916c  body=36, callers=0
//   GetMonitorDPIFromPoint                                       @ 0061171c  body=32, callers=0
//   GetMonth                                                     @ 006a9088  body=36, callers=0
//   GetNameByIndex                                               @ 006c339c  body=26, callers=0
//   GetNearestTrackNodeHandle                                    @ 0068ad64  body=43, callers=0
//   GetOGLTextureLODBias                                         @ 006b4be4  body=16, callers=0
//   GetOSErrorMessage                                            @ 00611744  body=18, callers=0
//   GetObjectBasedVisibilityCulling                              @ 006b38d4  body=24, callers=0
//   GetObjectClassNameByHandle                                   @ 0060de5c  body=68, callers=0
//   GetOrAddPlayerProgressSectionByInterval                      @ 0069a4f8  body=40, callers=0
//   GetOrCreateBehaviourInertia                                  @ 006de934  body=33, callers=0
//   GetOrCreatePFXManager                                        @ 006deac8  body=84, callers=0
//   GetOrCreateTrackNodeList                                     @ 0068afac  body=62, callers=0
//   GetPerfLanRecv                                               @ 006b89b0  body=43, callers=0
//   GetPerfLanSend                                               @ 006b8984  body=43, callers=0
//   GetPerfProgress                                              @ 006b8958  body=43, callers=0
//   GetPerfRender                                                @ 006b892c  body=43, callers=0
//   GetPerfTotal                                                 @ 006b8900  body=43, callers=0
//   GetPerformanceView                                           @ 006b3dac  body=115, callers=0
//   GetPickPosition                                              @ 006ac65c  body=67, callers=0
//   GetPointDecalDistance                                        @ 006b22f0  body=248, callers=0
//   GetPosSoundManagerListenerAsObject                           @ 006bbe50  body=97, callers=0
//   GetPresetByParams                                            @ 006b1c8c  body=71, callers=0
//   GetPrimaryMonitorDPI                                         @ 006116fc  body=6, callers=0
//   GetProcAddress                                               @ 004013b0  body=6, callers=1
//   GetProcAddress                                               @ 004013b0  body=6, callers=1
//   GetProcAddress                                               @ 004013b0  body=6, callers=1
//   GetProcessDEPEnabled                                         @ 00611260  body=8, callers=0
//   GetProcessID                                                 @ 00611278  body=256, callers=0
//   GetProcessMemoryInfo                                         @ 006116c0  body=18, callers=0
//   GetProgressMaxDisabled                                       @ 0069a6c0  body=17, callers=0
//   GetProgressPlayersPerformance                                @ 0069a688  body=26, callers=0
//   GetProgressPlayersPriority                                   @ 0069a658  body=19, callers=0
//   GetProgressPlayersThread                                     @ 0069a62c  body=16, callers=0
//   GetProgressingPauseMode                                      @ 006acca8  body=14, callers=0
//   GetRaceNameByIndex                                           @ 006aa624  body=60, callers=0
//   GetRadiusBoxOfObjectByIndex                                  @ 006aa6cc  body=239, callers=0
//   GetRayCastIntersectGameObject                                @ 006aaed8  body=166, callers=0
//   GetRayCastIntersectGameObjectFromMouseRay                    @ 006aadd4  body=257, callers=0
//   GetRealTime                                                  @ 006ac864  body=15, callers=0
//   GetRegisterGUIShortcut                                       @ 0067682c  body=68, callers=0
//   GetRiverMapValue                                             @ 006b2284  body=105, callers=0
//   GetSSAOEnable                                                @ 006afb48  body=34, callers=0
//   GetSeasonType                                                @ 006ac874  body=39, callers=0
//   GetSecond                                                    @ 006a91b8  body=36, callers=0
//   GetSkyDomeActive                                             @ 0060355c  body=46, callers=0
//   GetSkyDomeVisible                                            @ 006034f8  body=46, callers=0
//   GetStreamSizeTypeBase                                        @ 006c5554  body=35, callers=0
//   GetSystemDEPPolicy                                           @ 00611258  body=8, callers=0
//   GetTagObjectByStateMachine                                   @ 006c545c  body=31, callers=0
//   GetTextureFilteringQuality                                   @ 006afc8c  body=75, callers=0
//   GetTileIndex                                                 @ 006b1d0c  body=66, callers=0
//   GetTileName                                                  @ 006b1d84  body=113, callers=0
//   GetTimeSpeedFactor                                           @ 006ac638  body=34, callers=0
//   GetTotalTime                                                 @ 006ac778  body=122, callers=0
//   GetTriangleArea                                              @ 0060fa4c  body=81, callers=0
//   GetTriangleCircleCenter                                      @ 0060f998  body=36, callers=0
//   GetTriangleCircleCenterTouchSides                            @ 0060f9bc  body=36, callers=0
//   GetTypeBaseByTypeName                                        @ 006c5510  body=65, callers=0
//   GetTypeNameByTypeBase                                        @ 006c54e8  body=40, callers=0
//   GetUseableMaterialNameOfObjectByIndex                        @ 006aa994  body=178, callers=0
//   GetVSyncMode                                                 @ 006afd58  body=76, callers=0
//   GetValidGameObjectHandle                                     @ 006c3234  body=30, callers=0
//   GetValueByIndex                                              @ 006c3288  body=26, callers=0
//   GetValueByName                                               @ 006c318c  body=26, callers=0
//   GetValueExistedByIndex                                       @ 006c39cc  body=23, callers=0
//   GetValueExistedByName                                        @ 006c39e4  body=23, callers=0
//   GetVarsCount                                                 @ 006c33ec  body=14, callers=0
//   GetViewerHeight                                              @ 006aa3cc  body=31, callers=0
//   GetViewerWidth                                               @ 006aa3ac  body=31, callers=0
//   GetVirtualProtectFails                                       @ 00611270  body=8, callers=0
//   GetVisibilityCulling                                         @ 006b3884  body=24, callers=0
//   GetVisibleAtDesignTimeOfObjectByIndex                        @ 006aaa48  body=95, callers=0
//   GetWallCollidedCount                                         @ 00655450  body=132, callers=0
//   GetWallCount                                                 @ 006b2484  body=36, callers=0
//   GetWallExtentsByIndex                                        @ 006b24a8  body=202, callers=0
//   GetWallMaxCollidedCount                                      @ 006554e4  body=150, callers=0
//   GetWallNearestPoint                                          @ 006b25e0  body=213, callers=0
//   GetWallNearestPointAndIndex                                  @ 006b26b8  body=231, callers=0
//   GetWin32VideoControllerInfo                                  @ 006109b4  body=972, callers=0
//   GetWindowMonitorDPI                                          @ 00611704  body=22, callers=0
//   GetYear                                                      @ 006a903c  body=36, callers=0
//   HTTPGetData                                                  @ 00686690  body=63, callers=0
//   HTTPGetPars                                                  @ 006866dc  body=135, callers=0
//   ImportCameras                                                @ 006af9c0  body=79, callers=0
//   ImportSnapShotToCurrentMap                                   @ 006ae9e4  body=72, callers=0
//   ImportTextCameras                                            @ 006afa78  body=55, callers=0
//   Inc                                                          @ 0060e2b4  body=15, callers=0
//   IndexOfLocaleTableList                                       @ 006ae81c  body=32, callers=0
//   IndexOfLocaleTableListByFile                                 @ 006ae83c  body=32, callers=0
//   InsertCameraTrackPoint                                       @ 005ff910  body=141, callers=0
//   Int64ToStr                                                   @ 0060e0e0  body=48, callers=0
//   IntToStr                                                     @ 0060e140  body=18, callers=0
//   IsAppInDEPExceptionList                                      @ 00611250  body=8, callers=0
//   IsChildInCircle                                              @ 006b1bec  body=88, callers=0
//   IsDelimiterCharExists                                        @ 0060f600  body=18, callers=0
//   IsElementByHandle                                            @ 0060de40  body=25, callers=0
//   IsEngine                                                     @ 006b4680  body=3, callers=0
//   IsExistsGameObjectProperty                                   @ 00699fb0  body=65, callers=0
//   IsFunctionExists                                             @ 00611920  body=173, callers=2
//   IsInRange                                                    @ 0060e3ec  body=35, callers=0
//   IsInRangeInt                                                 @ 0060e410  body=26, callers=0
//   IsKeyDown                                                    @ 00675438  body=21, callers=0
//   IsKeyDownByName                                              @ 00675468  body=28, callers=0
//   IsPlayingCurrentScenarioImmediately                          @ 006acc54  body=9, callers=0
//   IsPointInHex                                                 @ 0060f9e0  body=108, callers=0
//   IsPointInsideCastle                                          @ 006b27a0  body=67, callers=0
//   IsPositionInMapWorld                                         @ 006ac6a0  body=175, callers=0
//   IsProcessesExist                                             @ 006113a8  body=381, callers=0
//   IsSegmentWallsIntersect                                      @ 006b2574  body=106, callers=0
//   IsWindows81OrLater                                           @ 006116f4  body=6, callers=0
//   KeyPressed                                                   @ 00675450  body=24, callers=0
//   LastFrameTime                                                @ 006b4704  body=26, callers=0
//   LensFlareDataListClear                                       @ 00603b84  body=40, callers=0
//   Lerp                                                         @ 0060e2d4  body=30, callers=0
//   Ln                                                           @ 0060e448  body=25, callers=0
//   LoadImageToMaterial                                          @ 0067b66c  body=118, callers=0
//   LoadLibrary                                                  @ 00611758  body=55, callers=0
//   LoadPatterns                                                 @ 006b27e4  body=46, callers=0
//   LoadSerialFromParser                                         @ 006c5764  body=43, callers=0
//   LoadStreamTypeBase                                           @ 006c55a0  body=39, callers=0
//   LockThreadAcquire                                            @ 006c4a5c  body=30, callers=0
//   LockThreadRelease                                            @ 006c4a7c  body=31, callers=0
//   LowerTerrain                                                 @ 006b307c  body=53, callers=0
//   MathCeil                                                     @ 0060e20c  body=22, callers=0
//   Max                                                          @ 0060e23c  body=19, callers=0
//   MaxFloat                                                     @ 0060e264  body=37, callers=0
//   MergeStreamTypeBase                                          @ 006c55c8  body=47, callers=0
//   Min                                                          @ 0060e250  body=19, callers=0
//   MinFloat                                                     @ 0060e28c  body=37, callers=0
//   MoveMem                                                      @ 006c45c0  body=66, callers=0
//   NeedRestartGUI                                               @ 0067b730  body=19, callers=0
//   OctreeRayCastIntersect                                       @ 006550b8  body=151, callers=0
//   OctreeRayCastIntersectChildren                               @ 00655150  body=151, callers=0
//   OneSideConnectTrackNodesByHandle                             @ 0068a810  body=82, callers=0
//   OpenURL                                                      @ 006b882c  body=73, callers=0
//   Ord                                                          @ 0060e08c  body=29, callers=0
//   PaintTerrain                                                 @ 006b3158  body=107, callers=0
//   PlateauTerrain                                               @ 006b30b4  body=54, callers=0
//   PlayCurrentScenarioImmediately                               @ 006acc04  body=78, callers=0
//   PointInSector                                                @ 0060e850  body=95, callers=0
//   PointLineClosestPoint                                        @ 0060e8b4  body=109, callers=0
//   PointerToAddr                                                @ 006c4500  body=10, callers=0
//   Pow                                                          @ 0060e42c  body=27, callers=0
//   PreloadAmbientThread                                         @ 006bc9f8  body=154, callers=0
//   PrepareSpaceChildren                                         @ 006b2464  body=30, callers=0
//   ProcessesToParserStruct                                      @ 00611554  body=293, callers=0
//   PutDecalByName                                               @ 006b37e4  body=70, callers=0
//   RaiseTerrain                                                 @ 006b3044  body=53, callers=0
//   RayCastHeight                                                @ 006afda4  body=34, callers=0
//   RayCastTerrain                                               @ 006afdc8  body=180, callers=0
//   RayCastWater                                                 @ 006afe80  body=73, callers=0
//   ReadBoolean                                                  @ 006100c8  body=57, callers=0
//   ReadBuffer                                                   @ 006101cc  body=57, callers=0
//   ReadByte                                                     @ 00610188  body=57, callers=0
//   ReadFloat                                                    @ 00610084  body=57, callers=0
//   ReadInteger                                                  @ 00610040  body=57, callers=0
//   ReadString                                                   @ 0061010c  body=96, callers=0
//   ReallocMem                                                   @ 006c4548  body=48, callers=0
//   ReflectTrackNodeConnections                                  @ 0068a864  body=28, callers=0
//   RefreshFileList                                              @ 006c4a9c  body=20, callers=0
//   RegenerateMapNeeded                                          @ 006ac234  body=16, callers=0
//   RegisterGUIShortcut                                          @ 006767c0  body=58, callers=0
//   RegisterGUIShortcutIgnoreShift                               @ 0067689c  body=56, callers=0
//   ReloadGUILoadProgressBar                                     @ 0067652c  body=114, callers=0
//   ReloadGUISaveProgressBar                                     @ 006765a8  body=114, callers=0
//   ReloadGameObjectBaseName                                     @ 0064826c  body=321, callers=0
//   ReloadGameObjectLodActorByHandle                             @ 0064bc24  body=27, callers=0
//   ReloadGameObjectProperties                                   @ 00648194  body=214, callers=0
//   ReloadProjectNeeded                                          @ 006b8e6c  body=16, callers=0
//   RemoveFunction                                               @ 006119e0  body=209, callers=0
//   RemoveGUIChildren                                            @ 006748e4  body=119, callers=0
//   RemoveGUIElement                                             @ 006748a4  body=63, callers=0
//   RemoveGUIMiniMapPrimitive                                    @ 00676264  body=60, callers=0
//   RemoveGroupByHandle                                          @ 00660df4  body=31, callers=0
//   RenameFileStream                                             @ 0060fb70  body=18, callers=0
//   RequestAmbientThread                                         @ 006bca94  body=93, callers=0
//   ResetBlendToLightPattern                                     @ 00603b60  body=34, callers=0
//   ResetPerformanceMonitor                                      @ 006b4720  body=17, callers=0
//   RestartApplication                                           @ 006ac360  body=24, callers=0
//   RestartApplicationParam                                      @ 006ac378  body=43, callers=0
//   Round                                                        @ 0060e1cc  body=15, callers=0
//   SafeErrorLog                                                 @ 0060daa4  body=62, callers=0
//   SafeLog                                                      @ 0060da0c  body=62, callers=0
//   SafeLogClose                                                 @ 0060dbc0  body=16, callers=0
//   SafeLogEx                                                    @ 0060da58  body=62, callers=0
//   SafeLogOpen                                                  @ 0060db3c  body=85, callers=0
//   SafeTimeLog                                                  @ 0060daf0  body=62, callers=0
//   SafeTrace                                                    @ 0060da04  body=7, callers=0
//   SameText                                                     @ 0060dea0  body=18, callers=0
//   SaveClassToFile                                              @ 006c565c  body=100, callers=0
//   SavePresetStatsToBMP                                         @ 0060f7f8  body=415, callers=0
//   SaveSerialToParser                                           @ 006c5738  body=43, callers=0
//   SaveStreamTypeBase                                           @ 006c5578  body=39, callers=0
//   ScreenToWorldRayCast                                         @ 006aabd4  body=343, callers=0
//   SeekBoolean                                                  @ 00610298  body=55, callers=0
//   SeekBuffer                                                   @ 0061035c  body=59, callers=0
//   SeekByte                                                     @ 00610318  body=55, callers=0
//   SeekFloat                                                    @ 00610254  body=55, callers=0
//   SeekInteger                                                  @ 00610210  body=55, callers=0
//   SeekStreamTypeBase                                           @ 006c55f8  body=35, callers=0
//   SeekString                                                   @ 006102dc  body=49, callers=0
//   SerializedToSerialTypes                                      @ 006c56f0  body=20, callers=0
//   SetAbsSoundManagerListenerAsObject                           @ 006bbf0c  body=93, callers=0
//   SetActiveTrackNodeList                                       @ 0068afec  body=42, callers=0
//   SetAllFormationLogicsMaxWidth                                @ 00698924  body=159, callers=0
//   SetAntiAliasing                                              @ 006afc54  body=53, callers=0
//   SetBlendToLightPattern                                       @ 00603a40  body=43, callers=0
//   SetBlendToLightPatternInterval                               @ 006039f0  body=41, callers=0
//   SetBoolValueByIndex                                          @ 006c3348  body=26, callers=0
//   SetBoolValueByName                                           @ 006c326c  body=26, callers=0
//   SetClipCursor                                                @ 006b8804  body=23, callers=0
//   SetDOFEnable                                                 @ 006afb20  body=40, callers=0
//   SetDateTimeManagerEnabled                                    @ 006af9a0  body=18, callers=0
//   SetDay                                                       @ 006a90f8  body=40, callers=0
//   SetDisplayMode                                               @ 006aedfc  body=63, callers=0
//   SetFXAAEnable                                                @ 006afbb8  body=40, callers=0
//   SetFloatValueByIndex                                         @ 006c32e0  body=26, callers=0
//   SetFloatValueByName                                          @ 006c31e4  body=26, callers=0
//   SetFogEnable                                                 @ 006b475c  body=31, callers=0
//   SetFormatMap                                                 @ 006b6448  body=24, callers=0
//   SetFullAmbientSoundVolume                                    @ 006bcb54  body=107, callers=0
//   SetFullScreenMode                                            @ 006aedc4  body=29, callers=0
//   SetGUPProgressBarFullScreen                                  @ 006764ec  body=35, callers=0
//   SetGlobalMapGeneratorRandomKey                               @ 006ac2e0  body=46, callers=0
//   SetHeightData                                                @ 006b3300  body=296, callers=0
//   SetHighlightRenderSettings                                   @ 006e0634  body=186, callers=0
//   SetHour                                                      @ 006a9144  body=40, callers=0
//   SetIntValueByIndex                                           @ 006c3314  body=26, callers=0
//   SetIntValueByName                                            @ 006c3218  body=26, callers=0
//   SetLensFlareAngle                                            @ 0060381c  body=40, callers=0
//   SetLensFlareFileName                                         @ 006038cc  body=79, callers=0
//   SetLensFlareZOffset                                          @ 00603874  body=40, callers=0
//   SetLightPattern                                              @ 006039c4  body=43, callers=0
//   SetLightPatternByIndex                                       @ 00603b34  body=43, callers=0
//   SetMinMaxGridCols                                            @ 006637bc  body=39, callers=0
//   SetMiniMapFrustumVisible                                     @ 00674f54  body=35, callers=0
//   SetMinimapTextureToMaterial                                  @ 0067b6f4  body=32, callers=0
//   SetMinute                                                    @ 006a9190  body=40, callers=0
//   SetMonth                                                     @ 006a90ac  body=40, callers=0
//   SetNameByIndex                                               @ 006c33b8  body=26, callers=0
//   SetOGLTextureLODBias                                         @ 006b4bf4  body=17, callers=0
//   SetObjectBasedVisibilityCulling                              @ 006b389c  body=55, callers=0
//   SetPerformanceView                                           @ 006b3e20  body=38, callers=0
//   SetPickedObjectsTargetPosition                               @ 006ab7c8  body=69, callers=0
//   SetPosSoundManagerListenerAsObject                           @ 006bbeb4  body=43, callers=0
//   SetProgressMaxDisabled                                       @ 0069a6a4  body=26, callers=0
//   SetProgressPlayersPriority                                   @ 0069a66c  body=25, callers=0
//   SetProgressPlayersThread                                     @ 0069a63c  body=25, callers=0
//   SetProgressingPauseMode                                      @ 006acc90  body=23, callers=0
//   SetSSAOEnable                                                @ 006afb6c  body=40, callers=0
//   SetSeasonType                                                @ 006ac89c  body=103, callers=0
//   SetSecond                                                    @ 006a91dc  body=40, callers=0
//   SetSkyDomeActive                                             @ 00603528  body=51, callers=0
//   SetSkyDomeVisible                                            @ 006034c4  body=51, callers=0
//   SetTextureFilteringQuality                                   @ 006afbe0  body=116, callers=0
//   SetTileIndex                                                 @ 006b1d50  body=52, callers=0
//   SetTimeSpeedFactor                                           @ 006ac604  body=48, callers=0
//   SetVSyncMode                                                 @ 006afd20  body=56, callers=0
//   SetValueByIndex                                              @ 006c32a4  body=26, callers=0
//   SetValueByName                                               @ 006c31a8  body=26, callers=0
//   SetVarsCount                                                 @ 006c33d4  body=23, callers=0
//   SetVisibilityCulling                                         @ 006b384c  body=55, callers=0
//   SetYear                                                      @ 006a9060  body=40, callers=0
//   SetupThrowBehaviourSpeed                                     @ 006de920  body=19, callers=0
//   Sin                                                          @ 0060e324  body=24, callers=0
//   SizeFile                                                     @ 0060fe60  body=63, callers=0
//   SizeOfSerialTypes                                            @ 006c5790  body=60, callers=0
//   Sleep                                                        @ 0040842c  body=6, callers=6
//   Sleep                                                        @ 0040842c  body=6, callers=6
//   Sleep                                                        @ 0040842c  body=6, callers=6
//   SmoothTerrain                                                @ 006b30ec  body=50, callers=0
//   Sqr                                                          @ 0060e30c  body=22, callers=0
//   Sqrt                                                         @ 0060e2f4  body=21, callers=0
//   StandPattern                                                 @ 006b28d8  body=88, callers=0
//   StandPatternAdv                                              @ 006b2930  body=525, callers=0
//   StandPatternWithAngle                                        @ 006b2878  body=94, callers=0
//   StandPatternWithAngleAdv                                     @ 006b2b60  body=531, callers=0
//   SubStr                                                       @ 0060dff4  body=25, callers=0
//   SwitchApplication                                            @ 006ac320  body=56, callers=0
//   SwitchTo                                                     @ 006c315c  body=23, callers=0
//   Tan                                                          @ 0060e354  body=24, callers=0
//   TimeLog                                                      @ 0060dc98  body=52, callers=0
//   TimeLogReset                                                 @ 0060dd58  body=6, callers=0
//   Trace                                                        @ 0060dbd0  body=7, callers=0
//   TraceLineQuadTree                                            @ 006b7f88  body=133, callers=0
//   TraceLineQuadTreeExt                                         @ 006b8010  body=202, callers=0
//   Trunc                                                        @ 0060e1dc  body=15, callers=0
//   UInt64ToStr                                                  @ 0060e110  body=48, callers=0
//   UIntToStr                                                    @ 0060e0ac  body=49, callers=0
//   UnloadAmbientThread                                          @ 006bcaf4  body=96, callers=0
//   UnloadPatterns                                               @ 006b2814  body=46, callers=0
//   UnlockUpdating                                               @ 006b3d2c  body=25, callers=0
//   UnregisterGUIAllShortcuts                                    @ 006768f0  body=19, callers=0
//   UnregisterGUIShortcut                                        @ 006768d4  body=28, callers=0
//   ViewerBufferInvalidate                                       @ 006b3a68  body=62, callers=0
//   ViewerBufferRender                                           @ 006b3a10  body=64, callers=0
//   ViewerBufferUpdate                                           @ 006b3ac0  body=62, callers=0
//   WindowsRegistryReadString                                    @ 00611234  body=25, callers=0
//   WorldAddQuadTree                                             @ 006b7cb0  body=123, callers=0
//   WriteBoolean                                                 @ 0060ff34  body=57, callers=0
//   WriteBuffer                                                  @ 0060fffc  body=55, callers=0
//   WriteByte                                                    @ 0060ffb8  body=57, callers=0
//   WriteFloat                                                   @ 0060fef0  body=57, callers=0
//   WriteInteger                                                 @ 0060feac  body=57, callers=0
//   WriteString                                                  @ 0060ff78  body=52, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006b3d24
// name:      ASAPCadencerCount
// signature: DWS-native: function ASAPCadencerCount: Integer
// body_size: 6
// callers (0): (none)
// callees (1): FUN_0050a70c
// ====================================================================== //


/* DWS-native: function ASAPCadencerCount: Integer */

int __stdcall ASAPCadencerCount(void)

{
  int iVar1;
  
  iVar1 = FUN_0050a70c();
  return iVar1;
}


// ====================================================================== //
// addr:      0060e224
// name:      Abs
// signature: DWS-native: function Abs(const val: Float): Float
// body_size: 21
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function Abs(const val: Float): Float */

float __stdcall Abs(float val)

{
  float in_EAX;
  
  return in_EAX;
}


// ====================================================================== //
// addr:      006b4660
// name:      AddObjectToDestroyList
// signature: DWS-native: procedure AddObjectToDestroyList(handle: Integer)
// body_size: 28
// callers (0): (none)
// callees (3): FUN_00710238, FUN_00828728, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure AddObjectToDestroyList(handle: Integer) */

void __stdcall AddObjectToDestroyList(int handle)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710238(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00828728(uVar2,handle);
  return;
}


// ====================================================================== //
// addr:      00611844
// name:      AddProcAddress
// signature: DWS-native: function AddProcAddress(handle: integer; const funcname, funcargsdesc: string): boolean
// body_size: 114
// callers (0): (none)
// callees (4): FUN_004058c0, GetDMScriptRoot, GetProcAddress, IsFunctionExists
// ====================================================================== //


/* DWS-native: function AddProcAddress(handle: integer; const funcname, funcargsdesc: string):
   boolean */

bool __stdcall AddProcAddress(int handle,char *funcname,char *funcargsdesc)

{
  bool bVar1;
  FARPROC pFVar2;
  int *piVar3;
  int iVar4;
  undefined4 *in_FS_OFFSET;
  char *in_stack_ffffffe0;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_006118ad;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  if (handle == 0) {
    bVar1 = false;
  }
  else {
    in_stack_ffffffe0 = (char *)FUN_004058c0(funcname);
    pFVar2 = GetProcAddress((HMODULE)handle,in_stack_ffffffe0);
    if (pFVar2 == (FARPROC)0x0) {
      bVar1 = false;
    }
    else {
      in_stack_ffffffe0 = funcargsdesc;
      bVar1 = IsFunctionExists(funcargsdesc);
      if (bVar1) {
        bVar1 = true;
      }
      else {
        piVar3 = (int *)GetDMScriptRoot();
        iVar4 = (**(code **)(*piVar3 + 0x30))(piVar3,funcargsdesc,pFVar2);
        bVar1 = iVar4 != 0;
      }
    }
  }
  *in_FS_OFFSET = in_stack_ffffffe0;
  return bVar1;
}


// ====================================================================== //
// addr:      006bb36c
// name:      AmbientThreadListImportFile
// signature: DWS-native: procedure AmbientThreadListImportFile(const afromfile: String)
// body_size: 84
// callers (0): (none)
// callees (8): FUN_00404574, FUN_007102a4, FUN_008363f4, FUN_008986c0, FUN_0089909c, FUN_008990a4, FUN_008990cc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure AmbientThreadListImportFile(const afromfile: String) */

void __stdcall AmbientThreadListImportFile(char *afromfile)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 uVar4;
  undefined4 uVar5;
  
  uVar2 = FUN_008986c0(&PTR_FUN_00894eb4,1);
  cVar1 = FUN_008990cc(uVar2,afromfile);
  if (cVar1 != '\0') {
    iVar3 = FUN_0089909c(uVar2);
    if (0 < iVar3) {
      uVar4 = FUN_008990a4(uVar2,0);
      iVar3 = GetDMScriptRoot();
      uVar5 = FUN_007102a4(*(undefined4 *)(iVar3 + 0x4c));
      FUN_008363f4(uVar5,uVar4);
    }
  }
  FUN_00404574(uVar2);
  return;
}


// ====================================================================== //
// addr:      006b4688
// name:      ApplicationInvalidate
// signature: DWS-native: function ApplicationInvalidate(const framespersecond: Float): Boolean
// body_size: 87
// callers (0): (none)
// callees (5): FUN_0050b090, FUN_0057d060, FUN_0057d10c, FUN_0057d1ec, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function ApplicationInvalidate(const framespersecond: Float): Boolean */

bool __stdcall ApplicationInvalidate(float framespersecond)

{
  int iVar1;
  float10 in_ST0;
  
  iVar1 = GetDMScriptRoot();
  FUN_0057d10c(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x54));
  if ((float10)framespersecond <= in_ST0) {
    iVar1 = GetDMScriptRoot();
    FUN_0057d1ec(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x54),0);
  }
  else {
    iVar1 = GetDMScriptRoot();
    FUN_0050b090(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x70));
    iVar1 = GetDMScriptRoot();
    FUN_0057d060(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x54));
  }
  return (float10)framespersecond > in_ST0;
}


// ====================================================================== //
// addr:      006b46e0
// name:      ApplicationProcessMessages
// signature: DWS-native: procedure ApplicationProcessMessages
// body_size: 14
// callers (0): (none)
// callees (2): FUN_00718044, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ApplicationProcessMessages */

void __stdcall ApplicationProcessMessages(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00718044(*(undefined4 *)(iVar1 + 0x4c));
  return;
}


// ====================================================================== //
// addr:      0060e384
// name:      ArcCos
// signature: DWS-native: function ArcCos(const val: Float): Float
// body_size: 24
// callers (0): (none)
// callees (1): FUN_004a67b8
// ====================================================================== //


/* DWS-native: function ArcCos(const val: Float): Float */

float __stdcall ArcCos(float val)

{
  float fVar1;
  
  fVar1 = (float)FUN_004a67b8();
  return fVar1;
}


// ====================================================================== //
// addr:      0060e36c
// name:      ArcSin
// signature: DWS-native: function ArcSin(const val: Float): Float
// body_size: 24
// callers (0): (none)
// callees (1): FUN_004a6810
// ====================================================================== //


/* DWS-native: function ArcSin(const val: Float): Float */

float __stdcall ArcSin(float val)

{
  float fVar1;
  
  fVar1 = (float)FUN_004a6810();
  return fVar1;
}


// ====================================================================== //
// addr:      0060e39c
// name:      ArcTan
// signature: DWS-native: function ArcTan(const val: Float): Float
// body_size: 23
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function ArcTan(const val: Float): Float */

float __stdcall ArcTan(float val)

{
  float in_EAX;
  
  fpatan((float10)val,(float10)1);
  return in_EAX;
}


// ====================================================================== //
// addr:      006c5710
// name:      ArgumentsToSerialTypes
// signature: DWS-native: procedure ArgumentsToSerialTypes(const smhnd: Integer)
// body_size: 40
// callers (0): (none)
// callees (3): FUN_00706000, FUN_0070be60, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ArgumentsToSerialTypes(const smhnd: Integer) */

void __stdcall ArgumentsToSerialTypes(int smhnd)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706000(uVar1,smhnd);
  if (iVar2 != 0) {
    uVar1 = GetDMScriptRoot();
    FUN_0070be60(uVar1,iVar2);
  }
  return;
}


// ====================================================================== //
// addr:      00651534
// name:      AssignTrackPointFromParent
// signature: DWS-native: procedure AssignTrackPointFromParent(const gohandle: Integer)
// body_size: 29
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007cf89c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure AssignTrackPointFromParent(const gohandle: Integer) */

void __stdcall AssignTrackPointFromParent(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_007cf89c();
  }
  return;
}


// ====================================================================== //
// addr:      006c4650
// name:      Assigned
// signature: DWS-native: function Assigned(const p: Pointer): Boolean
// body_size: 14
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function Assigned(const p: Pointer): Boolean */

bool __stdcall Assigned(undefined *p)

{
  return p != (undefined *)0x0;
}


// ====================================================================== //
// addr:      006749f8
// name:      AttachGUIElementToElement
// signature: DWS-native: procedure AttachGUIElementToElement(aindex: Integer; aattachto: Integer)
// body_size: 61
// callers (0): (none)
// callees (2): FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure AttachGUIElementToElement(aindex: Integer; aattachto: Integer) */

void __stdcall AttachGUIElementToElement(int aindex,int aattachto)

{
  undefined4 uVar1;
  int *piVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  piVar2 = (int *)FUN_007061c8(uVar1,aindex);
  uVar1 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar1,aattachto);
  if ((piVar2 != (int *)0x0) && (iVar3 != 0)) {
    (**(code **)(*piVar2 + 0x84))(piVar2,iVar3);
  }
  return;
}


// ====================================================================== //
// addr:      006a9744
// name:      AutoScanAIRegionEvadePortal
// signature: DWS-native: function AutoScanAIRegionEvadePortal(const sonnotify: String): Integer
// body_size: 1405
// callers (0): (none)
// callees (12): FUN_00405454, FUN_00406d50, FUN_00406e7c, FUN_006a9360, FUN_006a94e0, FUN_006a9644, FUN_006a96bc, FUN_00705de0, ... +4 more
// ====================================================================== //


/* DWS-native: function AutoScanAIRegionEvadePortal(const sonnotify: String): Integer */

int __stdcall AutoScanAIRegionEvadePortal(char *sonnotify)

{
  bool bVar1;
  undefined1 *puVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_50;
  undefined1 *puStack_4c;
  undefined1 *puStack_48;
  undefined1 local_38 [12];
  int local_2c;
  int local_28;
  int local_24;
  uint local_20;
  int local_1c;
  int local_18;
  int local_14;
  int local_10;
  int local_c;
  undefined4 local_8;
  
  puStack_48 = &stack0xfffffffc;
  local_14 = 0;
  puStack_4c = &LAB_006a9cc1;
  uStack_50 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_50;
  local_18 = 0;
  puVar2 = &stack0xfffffffc;
  if (sonnotify != (char *)0x0) {
    iVar3 = GetDMScriptRoot();
    local_1c = *(int *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x5c) + 4);
    iVar3 = GetDMScriptRoot();
    local_8 = *(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x5c) + 4) + 0x54);
    local_10 = (int)*(uint *)(local_1c + 8) >> 1;
    if (local_10 < 0) {
      local_10 = local_10 + (uint)((*(uint *)(local_1c + 8) & 1) != 0);
    }
    local_c = (int)*(uint *)(local_1c + 4) >> 1;
    if (local_c < 0) {
      local_c = local_c + (uint)((*(uint *)(local_1c + 4) & 1) != 0);
    }
    FUN_00406d50(&local_14,&DAT_006a933c,2,local_c,local_10);
    FUN_006a94e0();
    FUN_006a9644();
    local_20 = FUN_006a96bc();
    local_20 = local_20 & 0xff;
    if (local_20 != 0) {
      iVar3 = *(int *)(local_1c + 4);
      local_24 = *(int *)(local_1c + 8);
      if (iVar3 < local_24) {
        local_24 = iVar3;
        if (iVar3 < 0) {
          local_24 = iVar3 + 3;
        }
      }
      else if (local_24 < 0) {
        local_24 = local_24 + 3;
      }
      local_24 = local_24 >> 2;
      bVar1 = false;
      iVar3 = 0;
      while ((iVar3 < local_24 && (iVar4 = iVar3, !bVar1))) {
        while ((iVar4 < local_24 && (!bVar1))) {
          if (*(byte *)(*(int *)(local_14 + iVar3 * 4) + iVar4) == local_20) {
            bVar1 = true;
            local_2c = iVar4;
            local_28 = iVar3;
          }
          else if (*(byte *)(*(int *)(local_14 + iVar4 * 4) + iVar3) == local_20) {
            bVar1 = true;
            local_2c = iVar3;
            local_28 = iVar4;
          }
          iVar4 = iVar4 + 1;
        }
        iVar3 = iVar3 + 1;
      }
      FUN_007d93cc(local_1c,local_28 * 2,local_2c * 2,local_38);
      if ((bVar1) && (iVar3 = FUN_006a9360(local_38), iVar3 == 0)) {
        local_18 = local_18 + 1;
        GetDMScriptRoot();
        iVar3 = FUN_00705de0();
        iVar3 = FUN_00768dec(*(undefined4 *)(iVar3 + 0x34));
        FUN_00405454(iVar3 + 0xc,"@EvadePortal.Left.Top");
        FUN_00405454(iVar3 + 0x60,sonnotify);
        FUN_00767ea4(iVar3);
        *(undefined1 *)(iVar3 + 0x44) = 0;
        *(undefined1 *)(iVar3 + 0x6d) = 1;
        *(undefined1 *)(iVar3 + 0x10) = 1;
      }
      bVar1 = false;
      iVar3 = 0;
      while ((iVar3 < local_24 && (iVar4 = iVar3, !bVar1))) {
        while ((iVar4 < local_24 && (!bVar1))) {
          iVar5 = (local_10 + -1) - iVar4;
          if (*(byte *)(*(int *)(local_14 + iVar3 * 4) + iVar5) == local_20) {
            bVar1 = true;
            local_2c = iVar5;
            local_28 = iVar3;
          }
          else {
            iVar5 = (local_10 + -1) - iVar3;
            if (*(byte *)(*(int *)(local_14 + iVar4 * 4) + iVar5) == local_20) {
              bVar1 = true;
              local_2c = iVar5;
              local_28 = iVar4;
            }
          }
          iVar4 = iVar4 + 1;
        }
        iVar3 = iVar3 + 1;
      }
      FUN_007d93cc(local_1c,local_28 * 2,local_2c * 2,local_38);
      if ((bVar1) && (iVar3 = FUN_006a9360(local_38), iVar3 == 0)) {
        local_18 = local_18 + 1;
        GetDMScriptRoot();
        iVar3 = FUN_00705de0();
        iVar3 = FUN_00768dec(*(undefined4 *)(iVar3 + 0x34));
        FUN_00405454(iVar3 + 0xc,"@EvadePortal.Right.Top");
        FUN_00405454(iVar3 + 0x60,sonnotify);
        FUN_00767ea4(iVar3);
        *(undefined1 *)(iVar3 + 0x44) = 0;
        *(undefined1 *)(iVar3 + 0x6d) = 1;
        *(undefined1 *)(iVar3 + 0x10) = 1;
      }
      bVar1 = false;
      iVar3 = 0;
      while ((iVar3 < local_24 && (iVar4 = iVar3, !bVar1))) {
        while ((iVar4 < local_24 && (!bVar1))) {
          iVar5 = (local_c + -1) - iVar3;
          if (*(byte *)(*(int *)(local_14 + iVar5 * 4) + iVar4) == local_20) {
            bVar1 = true;
            local_2c = iVar4;
            local_28 = iVar5;
          }
          else {
            iVar5 = (local_c + -1) - iVar4;
            if (*(byte *)(*(int *)(local_14 + iVar5 * 4) + iVar3) == local_20) {
              bVar1 = true;
              local_2c = iVar3;
              local_28 = iVar5;
            }
          }
          iVar4 = iVar4 + 1;
        }
        iVar3 = iVar3 + 1;
      }
      FUN_007d93cc(local_1c,local_28 * 2,local_2c * 2,local_38);
      if ((bVar1) && (iVar3 = FUN_006a9360(local_38), iVar3 == 0)) {
        local_18 = local_18 + 1;
        GetDMScriptRoot();
        iVar3 = FUN_00705de0();
        iVar3 = FUN_00768dec(*(undefined4 *)(iVar3 + 0x34));
        FUN_00405454(iVar3 + 0xc,"@EvadePortal.Left.Bottom");
        FUN_00405454(iVar3 + 0x60,sonnotify);
        FUN_00767ea4(iVar3);
        *(undefined1 *)(iVar3 + 0x44) = 0;
        *(undefined1 *)(iVar3 + 0x6d) = 1;
        *(undefined1 *)(iVar3 + 0x10) = 1;
      }
      bVar1 = false;
      iVar3 = 0;
      while ((iVar3 < local_24 && (iVar4 = iVar3, !bVar1))) {
        while ((iVar4 < local_24 && (!bVar1))) {
          if (*(byte *)(*(int *)(local_14 + ((local_c + -1) - iVar3) * 4) +
                       ((local_10 + -1) - iVar4)) == local_20) {
            bVar1 = true;
            local_28 = (int)*(uint *)(local_1c + 8) >> 1;
            if (local_28 < 0) {
              local_28 = local_28 + (uint)((*(uint *)(local_1c + 8) & 1) != 0);
            }
            local_28 = local_28 - iVar3;
            local_2c = (int)*(uint *)(local_1c + 4) >> 1;
            if (local_2c < 0) {
              local_2c = local_2c + (uint)((*(uint *)(local_1c + 4) & 1) != 0);
            }
            local_2c = local_2c - iVar4;
          }
          else if (*(byte *)(*(int *)(local_14 + ((local_c + -1) - iVar4) * 4) +
                            ((local_10 + -1) - iVar3)) == local_20) {
            bVar1 = true;
            local_28 = (local_c + -1) - iVar4;
            local_2c = (local_10 + -1) - iVar3;
          }
          iVar4 = iVar4 + 1;
        }
        iVar3 = iVar3 + 1;
      }
      FUN_007d93cc(local_1c,local_28 * 2,local_2c * 2,local_38);
      if ((bVar1) && (iVar3 = FUN_006a9360(local_38), iVar3 == 0)) {
        local_18 = local_18 + 1;
        FUN_007d93cc(local_1c,local_28 * 2,local_2c * 2,local_38);
        GetDMScriptRoot();
        iVar3 = FUN_00705de0();
        iVar3 = FUN_00768dec(*(undefined4 *)(iVar3 + 0x34));
        FUN_00405454(iVar3 + 0xc,"@EvadePortal.Right.Bottom");
        FUN_00405454(iVar3 + 0x60,sonnotify);
        FUN_00767ea4(iVar3);
        *(undefined1 *)(iVar3 + 0x44) = 0;
        *(undefined1 *)(iVar3 + 0x6d) = 1;
        *(undefined1 *)(iVar3 + 0x10) = 1;
      }
    }
    FUN_00406e7c(&local_14,&DAT_006a933c);
    puVar2 = puStack_48;
  }
  puStack_48 = puVar2;
  puVar2 = puStack_48;
  *in_FS_OFFSET = uStack_50;
  puStack_48 = &LAB_006a9cc8;
  puStack_4c = (undefined1 *)0x6a9cc0;
  iVar3 = FUN_00406e7c(&local_14,&DAT_006a933c,puVar2);
  return iVar3;
}


// ====================================================================== //
// addr:      006acb8c
// name:      BeginPlayingCurrentScenario
// signature: DWS-native: procedure BeginPlayingCurrentScenario()
// body_size: 60
// callers (0): (none)
// callees (4): FUN_007a4a74, FUN_007a4b94, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: procedure BeginPlayingCurrentScenario() */

void __stdcall BeginPlayingCurrentScenario(void)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    iVar1 = GetPlayersCollection();
    iVar1 = FUN_007a4b94(*(undefined4 *)(iVar1 + 0x44));
    if (iVar1 != 0) {
      GetDMScriptRoot();
      iVar1 = GetPlayersCollection();
      FUN_007a4b94(*(undefined4 *)(iVar1 + 0x44));
      FUN_007a4a74();
    }
  }
  return;
}


// ====================================================================== //
// addr:      0060e154
// name:      BoolToStr
// signature: DWS-native: function BoolToStr(val: Boolean): String
// body_size: 20
// callers (0): (none)
// callees (1): FUN_0040cbfc
// ====================================================================== //


/* DWS-native: function BoolToStr(val: Boolean): String */

char * __stdcall BoolToStr(bool val)

{
  char *pcVar1;
  undefined3 in_stack_00000005;
  undefined1 in_stack_00000008;
  
  pcVar1 = (char *)FUN_0040cbfc(in_stack_00000008,1,_val);
  return pcVar1;
}


// ====================================================================== //
// addr:      0068a880
// name:      BreakConnectionsByTrackNodes
// signature: DWS-native: procedure BreakConnectionsByTrackNodes(dist: Float)
// body_size: 37
// callers (0): (none)
// callees (3): FUN_007e4ff8, FUN_007e5fa8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure BreakConnectionsByTrackNodes(dist: Float) */

void __stdcall BreakConnectionsByTrackNodes(float dist)

{
  int iVar1;
  undefined4 extraout_ECX;
  undefined4 extraout_EDX;
  
  iVar1 = GetDMScriptRoot();
  FUN_007e5fa8(*(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x5c),
               extraout_EDX,extraout_ECX,dist);
  FUN_007e4ff8();
  return;
}


// ====================================================================== //
// addr:      006b23ec
// name:      BreakWallByGOHandle
// signature: DWS-native: procedure BreakWallByGOHandle(const gohandle: Integer)
// body_size: 106
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00706090, FUN_00747a50, FUN_007c7d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure BreakWallByGOHandle(const gohandle: Integer) */

void __stdcall BreakWallByGOHandle(int gohandle)

{
  undefined1 *puVar1;
  int iVar2;
  undefined4 uVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *puStack_10;
  undefined4 local_8;
  
  puStack_10 = &stack0xfffffffc;
  local_8 = 0;
  puStack_14 = &LAB_006b2456;
  uStack_18 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_18;
  iVar2 = GetDMScriptRoot();
  if (*(int *)(iVar2 + 0x4c) != 0) {
    uVar3 = GetDMScriptRoot();
    iVar2 = FUN_00706090(uVar3,gohandle);
    if (iVar2 != 0) {
      FUN_007c7d48(iVar2,&local_8);
      uVar3 = local_8;
      iVar2 = GetDMScriptRoot();
      FUN_00747a50(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x168),uVar3);
    }
  }
  puVar1 = puStack_10;
  *in_FS_OFFSET = uStack_18;
  puStack_10 = &LAB_006b245d;
  puStack_14 = (undefined1 *)0x6b2455;
  FUN_00405400(&local_8,uStack_18,puVar1);
  return;
}


// ====================================================================== //
// addr:      006657a0
// name:      CalcGroupUnitsMinMaxDistanceByHandle
// signature: DWS-native: procedure CalcGroupUnitsMinMaxDistanceByHandle(grhandle: Integer; var amin, amax: Float)
// body_size: 256
// callers (0): (none)
// callees (4): FUN_007060d8, FUN_007b1d58, FUN_007b1f4c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure CalcGroupUnitsMinMaxDistanceByHandle(grhandle: Integer; var amin, amax:
   Float) */

void __stdcall CalcGroupUnitsMinMaxDistanceByHandle(int grhandle,float *amin,float amax)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    *amin = 0.0;
    *(undefined4 *)amax = 0;
  }
  else {
    iVar3 = FUN_007b1f4c(iVar2);
    iVar3 = iVar3 + -1;
    if (-1 < iVar3) {
      do {
        iVar4 = FUN_007b1d58(iVar2,iVar3);
        iVar4 = *(int *)(iVar4 + 0xcc);
        if ((*(int *)(iVar2 + 0x188) == 0) ||
           (*(float *)(iVar4 + 0xf8) < *(float *)(*(int *)(*(int *)(iVar2 + 0x188) + 0xcc) + 0xf8)))
        {
          uVar1 = FUN_007b1d58(iVar2,iVar3);
          *(undefined4 *)(iVar2 + 0x188) = uVar1;
        }
        if ((*(int *)(iVar2 + 0x18c) == 0) ||
           (*(float *)(*(int *)(*(int *)(iVar2 + 0x18c) + 0xcc) + 0xf8) < *(float *)(iVar4 + 0xf8)))
        {
          uVar1 = FUN_007b1d58(iVar2,iVar3);
          *(undefined4 *)(iVar2 + 0x18c) = uVar1;
        }
        iVar3 = iVar3 + -1;
      } while (iVar3 != -1);
    }
    if (*(int *)(iVar2 + 0x188) == 0) {
      *amin = 0.0;
    }
    else {
      *amin = *(float *)(*(int *)(*(int *)(iVar2 + 0x188) + 0xcc) + 0xf8);
    }
    if (*(int *)(iVar2 + 0x18c) == 0) {
      *(undefined4 *)amax = 0;
    }
    else {
      *(undefined4 *)amax = *(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x18c) + 0xcc) + 0xf8);
    }
  }
  return;
}


// ====================================================================== //
// addr:      006de8c0
// name:      CalcThrowBehaviourDirection
// signature: DWS-native: procedure CalcThrowBehaviourDirection(behaviour: Integer; var x, y, z: Float)
// body_size: 75
// callers (0): (none)
// callees (1): FUN_0062404c
// ====================================================================== //


/* DWS-native: procedure CalcThrowBehaviourDirection(behaviour: Integer; var x, y, z: Float) */

void __stdcall CalcThrowBehaviourDirection(int behaviour,float *x,float y,float z)

{
  undefined1 local_8 [4];
  
  if (behaviour == 0) {
    *x = 0.0;
    *(undefined4 *)y = 0;
    *(undefined4 *)z = 0;
  }
  else {
    FUN_0062404c(behaviour);
    (**(code **)(*(int *)behaviour + 0x60))(behaviour,"Direction",x,local_8,z,y);
  }
  return;
}


// ====================================================================== //
// addr:      006116e4
// name:      CanSupportOldDpiAwareness
// signature: DWS-native: function CanSupportOldDpiAwareness(autoenable: boolean): boolean
// body_size: 15
// callers (0): (none)
// callees (1): FUN_00607e5c
// ====================================================================== //


/* DWS-native: function CanSupportOldDpiAwareness(autoenable: boolean): boolean */

bool __stdcall CanSupportOldDpiAwareness(bool autoenable)

{
  bool bVar1;
  
  bVar1 = (bool)FUN_00607e5c(autoenable);
  return bVar1;
}


// ====================================================================== //
// addr:      006116d4
// name:      CanSupportPerMonitorDpi
// signature: DWS-native: function CanSupportPerMonitorDpi(autoenable: boolean): boolean
// body_size: 15
// callers (0): (none)
// callees (1): FUN_00607e30
// ====================================================================== //


/* DWS-native: function CanSupportPerMonitorDpi(autoenable: boolean): boolean */

bool __stdcall CanSupportPerMonitorDpi(bool autoenable)

{
  bool bVar1;
  
  bVar1 = (bool)FUN_00607e30(autoenable);
  return bVar1;
}


// ====================================================================== //
// addr:      0060e1fc
// name:      Ceil
// signature: DWS-native: function Ceil(const val: Float): Integer
// body_size: 15
// callers (0): (none)
// callees (1): FUN_004a6a6c
// ====================================================================== //


/* DWS-native: function Ceil(const val: Float): Integer */

int __stdcall Ceil(float val)

{
  int iVar1;
  
  iVar1 = FUN_004a6a6c();
  return iVar1;
}


// ====================================================================== //
// addr:      0060e080
// name:      Chr
// signature: DWS-native: function Chr(const val: Byte): Char
// body_size: 10
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function Chr(const val: Byte): Char */

int __stdcall Chr(byte val)

{
  undefined4 in_EAX;
  
  return CONCAT31((int3)((uint)in_EAX >> 8),val);
}


// ====================================================================== //
// addr:      0060e3b4
// name:      Clamp
// signature: DWS-native: function Clamp(const val, min, max: Float): Float
// body_size: 30
// callers (0): (none)
// callees (1): FUN_004a6e64
// ====================================================================== //


/* DWS-native: function Clamp(const val, min, max: Float): Float */

float __stdcall Clamp(float val,float min,float max)

{
  float fVar1;
  
  fVar1 = (float)FUN_004a6e64();
  return fVar1;
}


// ====================================================================== //
// addr:      0060e3d4
// name:      ClampInt
// signature: DWS-native: function ClampInt(const val, min, max: Integer): Integer
// body_size: 21
// callers (0): (none)
// callees (1): FUN_004a6e54
// ====================================================================== //


/* DWS-native: function ClampInt(const val, min, max: Integer): Integer */

int __stdcall ClampInt(int val,int min,int max)

{
  int iVar1;
  
  iVar1 = FUN_004a6e54(val,min,max);
  return iVar1;
}


// ====================================================================== //
// addr:      006aee68
// name:      CleanRecordManager
// signature: DWS-native: procedure CleanRecordManager
// body_size: 17
// callers (0): (none)
// callees (2): FUN_00735bf0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure CleanRecordManager */

void __stdcall CleanRecordManager(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00735bf0(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c));
  return;
}


// ====================================================================== //
// addr:      006c5704
// name:      CleanSerialTypes
// signature: DWS-native: procedure CleanSerialTypes
// body_size: 11
// callers (0): (none)
// callees (2): FUN_0070aea0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure CleanSerialTypes */

void __stdcall CleanSerialTypes(void)

{
  GetDMScriptRoot();
  FUN_0070aea0();
  return;
}


// ====================================================================== //
// addr:      006a9204
// name:      ClearEditManagerPickedObjects
// signature: DWS-native: procedure ClearEditManagerPickedObjects()
// body_size: 34
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ClearEditManagerPickedObjects() */

void __stdcall ClearEditManagerPickedObjects(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    (**(code **)(**(int **)(*(int *)(*(int *)(iVar1 + 0x4c) + 100) + 0x164) + 0xc))();
  }
  return;
}


// ====================================================================== //
// addr:      006982d0
// name:      ClearFriendPlayersByHandle
// signature: DWS-native: procedure ClearFriendPlayersByHandle(plhandle: Integer)
// body_size: 29
// callers (0): (none)
// callees (3): FUN_00706180, FUN_0078eb38, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ClearFriendPlayersByHandle(plhandle: Integer) */

void __stdcall ClearFriendPlayersByHandle(int plhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 != 0) {
    FUN_0078eb38();
  }
  return;
}


// ====================================================================== //
// addr:      006c39b8
// name:      ClearVariables
// signature: DWS-native: procedure ClearVariables()
// body_size: 17
// callers (0): (none)
// callees (2): FUN_00865314, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ClearVariables() */

void __stdcall ClearVariables(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00865314(*(undefined4 *)(*(int *)(iVar1 + 0x50) + 0x18));
  return;
}


// ====================================================================== //
// addr:      006ac310
// name:      CloseQuery
// signature: DWS-native: procedure CloseQuery()
// body_size: 16
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure CloseQuery() */

void __stdcall CloseQuery(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  *(undefined1 *)(*(int *)(iVar1 + 0x4c) + 0xf0) = 1;
  return;
}


// ====================================================================== //
// addr:      0068a7bc
// name:      ConnectTrackNodesByHandle
// signature: DWS-native: procedure ConnectTrackNodesByHandle(const tnhandle1, tnhandle2 : Integer)
// body_size: 82
// callers (0): (none)
// callees (4): FUN_007063ac, FUN_007e5c58, FUN_007e5fa8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ConnectTrackNodesByHandle(const tnhandle1, tnhandle2 : Integer) */

void __stdcall ConnectTrackNodesByHandle(int tnhandle1,int tnhandle2)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  int iVar4;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_007e5fa8(*(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x5c)
                      );
  uVar3 = GetDMScriptRoot();
  iVar1 = FUN_007063ac(uVar3,tnhandle1);
  uVar3 = GetDMScriptRoot();
  iVar4 = FUN_007063ac(uVar3,tnhandle2);
  if ((iVar1 != 0) && (iVar4 != 0)) {
    FUN_007e5c58(uVar2,iVar1,iVar4);
  }
  return;
}


// ====================================================================== //
// addr:      00705b68
// name:      ConsoleClear
// signature: DWS-native: procedure ConsoleClear
// body_size: 92
// callers (0): (none)
// callees (6): FUN_00403e68, FUN_00405400, FUN_00405adc, GetConsoleScreenBufferInfo, GetStdHandle, SetConsoleCursorPosition
// ====================================================================== //


/* DWS-native: procedure ConsoleClear */

void __stdcall ConsoleClear(void)

{
  HANDLE hConsoleOutput;
  int iVar1;
  _CONSOLE_SCREEN_BUFFER_INFO local_20;
  
  hConsoleOutput = GetStdHandle(0xfffffff5);
  GetConsoleScreenBufferInfo(hConsoleOutput,&local_20);
  iVar1 = (int)local_20.dwSize.Y;
  if (0 < iVar1) {
    do {
      FUN_00405adc(PTR_DAT_008fbf68,0);
      FUN_00403e68();
      iVar1 = iVar1 + -1;
    } while (iVar1 != 0);
  }
  SetConsoleCursorPosition(hConsoleOutput,(COORD)0x0);
  FUN_00405400(&DAT_00905138);
  return;
}


// ====================================================================== //
// addr:      00705af8
// name:      ConsoleRead
// signature: DWS-native: function ConsoleRead: String
// body_size: 36
// callers (0): (none)
// callees (2): FUN_00403b84, FUN_004056c8
// ====================================================================== //


/* DWS-native: function ConsoleRead: String */

char * __stdcall ConsoleRead(void)

{
  char *pcVar1;
  undefined4 *in_stack_00000004;
  
  FUN_00403b84(PTR_DAT_008fc540,in_stack_00000004);
  pcVar1 = (char *)FUN_004056c8(&DAT_00905138,*in_stack_00000004);
  return pcVar1;
}


// ====================================================================== //
// addr:      00705b1c
// name:      ConsoleReadln
// signature: DWS-native: function ConsoleReadln: String
// body_size: 62
// callers (0): (none)
// callees (3): FUN_00403b84, FUN_00403bf0, FUN_00405780
// ====================================================================== //


/* DWS-native: function ConsoleReadln: String */

char * __stdcall ConsoleReadln(void)

{
  char *pcVar1;
  undefined4 extraout_ECX;
  undefined4 *in_stack_00000004;
  
  FUN_00403b84(PTR_DAT_008fc540,in_stack_00000004);
  FUN_00403bf0(PTR_DAT_008fc540);
  pcVar1 = (char *)FUN_00405780(&DAT_00905138,3,extraout_ECX,&DAT_00705b64,*in_stack_00000004,
                                DAT_00905138);
  return pcVar1;
}


// ====================================================================== //
// addr:      00705a24
// name:      ConsoleWrite
// signature: DWS-native: procedure ConsoleWrite(val: String)
// body_size: 78
// callers (0): (none)
// callees (5): FUN_0040383c, FUN_00405400, FUN_004056c8, FUN_004058b0, FUN_00405adc
// ====================================================================== //


/* DWS-native: procedure ConsoleWrite(val: String) */

void __stdcall ConsoleWrite(char *val)

{
  undefined1 *puVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_10;
  undefined1 *puStack_c;
  undefined1 *puStack_8;
  
  puStack_8 = (undefined1 *)0x705a2f;
  FUN_004058b0(val);
  puStack_c = &LAB_00705a72;
  uStack_10 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_10;
  puStack_8 = &stack0xfffffffc;
  FUN_00405adc(PTR_DAT_008fbf68,val);
  FUN_0040383c();
  FUN_004056c8(&DAT_00905138,val);
  puVar1 = puStack_8;
  *in_FS_OFFSET = uStack_10;
  puStack_8 = &LAB_00705a79;
  puStack_c = (undefined1 *)0x705a71;
  FUN_00405400(&val,uStack_10,puVar1);
  return;
}


// ====================================================================== //
// addr:      00705bc4
// name:      ConsoleWriteToFile
// signature: DWS-native: procedure ConsoleWriteToFile(filename: String)
// body_size: 67
// callers (0): (none)
// callees (3): FUN_00405400, FUN_004058b0, FUN_0089a704
// ====================================================================== //


/* DWS-native: procedure ConsoleWriteToFile(filename: String) */

void __stdcall ConsoleWriteToFile(char *filename)

{
  undefined1 *puVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_10;
  undefined1 *puStack_c;
  undefined1 *puStack_8;
  
  puStack_8 = (undefined1 *)0x705bcf;
  FUN_004058b0(filename);
  puStack_c = &LAB_00705c07;
  uStack_10 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_10;
  puStack_8 = &stack0xfffffffc;
  if (filename != (char *)0x0) {
    puStack_8 = &stack0xfffffffc;
    FUN_0089a704(filename,DAT_00905138);
  }
  puVar1 = puStack_8;
  *in_FS_OFFSET = uStack_10;
  puStack_8 = &LAB_00705c0e;
  puStack_c = (undefined1 *)0x705c06;
  FUN_00405400(&filename,uStack_10,puVar1);
  return;
}


// ====================================================================== //
// addr:      00705a80
// name:      ConsoleWriteln
// signature: DWS-native: procedure ConsoleWriteln(val: String)
// body_size: 94
// callers (0): (none)
// callees (5): FUN_00403e68, FUN_00405400, FUN_00405780, FUN_004058b0, FUN_00405adc
// ====================================================================== //


/* DWS-native: procedure ConsoleWriteln(val: String) */

void __stdcall ConsoleWriteln(char *val)

{
  undefined4 *in_FS_OFFSET;
  undefined4 uVar1;
  undefined4 uStack_10;
  undefined1 *puStack_c;
  undefined1 *puStack_8;
  
  puStack_8 = (undefined1 *)0x705a8b;
  FUN_004058b0(val);
  puStack_c = &LAB_00705ade;
  uStack_10 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_10;
  puStack_8 = &stack0xfffffffc;
  FUN_00405adc(PTR_DAT_008fbf68,val);
  FUN_00403e68();
  uVar1 = DAT_00905138;
  FUN_00405780(&DAT_00905138,3);
  *in_FS_OFFSET = &DAT_00705af4;
  FUN_00405400(&val,&DAT_00705af4,uVar1,&LAB_00705ae5);
  return;
}


// ====================================================================== //
// addr:      006c54b8
// name:      ConstructorTypeBase
// signature: DWS-native: procedure ConstructorTypeBase(const typ, addr: Pointer)
// body_size: 23
// callers (0): (none)
// callees (2): FUN_0070d704, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ConstructorTypeBase(const typ, addr: Pointer) */

void __stdcall ConstructorTypeBase(undefined *typ,undefined *addr)

{
  undefined4 uVar1;
  
  uVar1 = GetDMScriptRoot();
  FUN_0070d704(uVar1,typ,addr);
  return;
}


// ====================================================================== //
// addr:      0060faa0
// name:      CopyFileStream
// signature: DWS-native: procedure CopyFileStream(const srcfilename, dstfilename: String)
// body_size: 144
// callers (0): (none)
// callees (5): FUN_00404574, FUN_00405424, FUN_00427f00, FUN_0042817c, FUN_004a17e8
// ====================================================================== //


/* DWS-native: procedure CopyFileStream(const srcfilename, dstfilename: String) */

void __stdcall CopyFileStream(char *srcfilename,char *dstfilename)

{
  undefined1 *puVar1;
  undefined4 *puVar2;
  undefined4 uVar3;
  undefined4 in_ECX;
  undefined4 *in_FS_OFFSET;
  undefined4 uVar4;
  undefined1 *puStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  undefined4 local_c;
  undefined4 local_8;
  
  puStack_18 = &stack0xfffffffc;
  local_8 = 0;
  local_c = 0;
  puStack_1c = &LAB_0060fb30;
  puStack_20 = (undefined1 *)*in_FS_OFFSET;
  *in_FS_OFFSET = &puStack_20;
  uVar4 = 0;
  FUN_004a17e8(srcfilename,&local_8,in_ECX,0);
  puVar2 = (undefined4 *)FUN_0042817c(&PTR_LAB_00422c58,1,local_8,uVar4);
  uVar4 = 0xffff;
  FUN_004a17e8(dstfilename,&local_c);
  uVar4 = FUN_0042817c(&PTR_LAB_00422c58,1,local_c,uVar4);
  uVar3 = (**(code **)*puVar2)();
  FUN_00427f00(uVar4,puVar2);
  FUN_00404574(puVar2);
  FUN_00404574(uVar4);
  puVar1 = puStack_20;
  *in_FS_OFFSET = uVar3;
  puStack_20 = &LAB_0060fb37;
  FUN_00405424(&local_c,2,puVar1);
  return;
}


// ====================================================================== //
// addr:      0060e33c
// name:      Cos
// signature: DWS-native: function Cos(const val: Float): Float
// body_size: 24
// callers (0): (none)
// callees (1): FUN_00403404
// ====================================================================== //


/* DWS-native: function Cos(const val: Float): Float */

float __stdcall Cos(float val)

{
  float fVar1;
  
  fVar1 = (float)FUN_00403404();
  return fVar1;
}


// ====================================================================== //
// addr:      006118c4
// name:      CreateFunction
// signature: DWS-native: function CreateFunction(const funcargsdesc: string; const addr: pointer): boolean
// body_size: 78
// callers (0): (none)
// callees (2): GetDMScriptRoot, IsFunctionExists
// ====================================================================== //


/* DWS-native: function CreateFunction(const funcargsdesc: string; const addr: pointer): boolean */

bool __stdcall CreateFunction(char *funcargsdesc,undefined *addr)

{
  bool bVar1;
  int *piVar2;
  int iVar3;
  undefined4 *in_FS_OFFSET;
  char *pcVar4;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_00611909;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  pcVar4 = funcargsdesc;
  bVar1 = IsFunctionExists(funcargsdesc);
  if (bVar1) {
    bVar1 = true;
  }
  else {
    piVar2 = (int *)GetDMScriptRoot();
    iVar3 = (**(code **)(*piVar2 + 0x30))(piVar2,funcargsdesc,addr);
    bVar1 = iVar3 != 0;
  }
  *in_FS_OFFSET = pcVar4;
  return bVar1;
}


// ====================================================================== //
// addr:      00660c88
// name:      CreateGroup
// signature: DWS-native: function CreateGroup(const playername: String; const groupname: String): Integer
// body_size: 80
// callers (0): (none)
// callees (6): FUN_00405454, FUN_0078ee04, FUN_0078f90c, FUN_007b03c0, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function CreateGroup(const playername: String; const groupname: String): Integer */

int __stdcall CreateGroup(char *playername,char *groupname)

{
  int iVar1;
  undefined4 uVar2;
  int iVar3;
  
  iVar3 = 0;
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    GetDMScriptRoot();
    uVar2 = GetPlayersCollection();
    iVar1 = FUN_0078f90c(uVar2,playername);
  }
  if (iVar1 != 0) {
    iVar1 = FUN_0078ee04();
    FUN_00405454(iVar1 + 0xc,groupname);
    iVar3 = FUN_007b03c0(iVar1);
  }
  return iVar3;
}


// ====================================================================== //
// addr:      00694a88
// name:      CreatePlayer
// signature: DWS-native: function CreatePlayer(const playername, racename, controlmode: String): Integer
// body_size: 87
// callers (0): (none)
// callees (8): FUN_00405454, FUN_00572df0, FUN_00710068, FUN_0078e320, FUN_0078e444, FUN_0078fe38, FUN_00846de4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function CreatePlayer(const playername, racename, controlmode: String): Integer */

int __stdcall CreatePlayer(char *playername,char *racename,char *controlmode)

{
  int iVar1;
  int iVar2;
  undefined4 uVar3;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_0078fe38(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x60));
  iVar2 = GetDMScriptRoot();
  uVar3 = FUN_00710068(*(undefined4 *)(iVar2 + 0x4c));
  uVar3 = FUN_00572df0(uVar3,racename);
  FUN_0078e320(iVar1,uVar3);
  FUN_00405454(iVar1 + 0xc,playername);
  uVar3 = FUN_00846de4(controlmode);
  FUN_0078e444(iVar1,uVar3);
  return iVar1;
}


// ====================================================================== //
// addr:      00654e0c
// name:      CreatePoolGameObjectHandle
// signature: DWS-native: function CreatePoolGameObjectHandle(const racename: String; const basename: String; positionx: Float; positiony: Float; positionz: Float): Integer
// body_size: 247
// callers (0): (none)
// callees (15): FUN_00405454, FUN_00572df0, FUN_00710068, FUN_0078e320, FUN_0078e444, FUN_0078ec3c, FUN_0078f90c, FUN_0078fe38, ... +7 more
// ====================================================================== //


/* DWS-native: function CreatePoolGameObjectHandle(const racename: String; const basename: String;
   positionx: Float; positiony: Float; positionz: Float): Integer */

int __stdcall
CreatePoolGameObjectHandle
          (char *racename,char *basename,float positionx,float positiony,float positionz)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  float local_10;
  float local_c;
  float local_8;
  
  GetDMScriptRoot();
  uVar1 = GetPlayersCollection();
  iVar2 = FUN_0078f90c(uVar1,"@pool");
  if (iVar2 == 0) {
    iVar2 = GetDMScriptRoot();
    iVar2 = FUN_0078fe38(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x60));
    iVar3 = GetDMScriptRoot();
    uVar1 = FUN_00710068(*(undefined4 *)(iVar3 + 0x4c));
    uVar1 = FUN_00572df0(uVar1,&DAT_00654f1c);
    FUN_0078e320(iVar2,uVar1);
    FUN_00405454(iVar2 + 0xc,"@pool");
    FUN_0078e444(iVar2,2);
    *(undefined1 *)(iVar2 + 0x44) = 1;
    *(undefined1 *)(iVar2 + 0x7c) = 1;
  }
  iVar3 = FUN_007c0104(*(undefined4 *)(iVar2 + 0x30),basename);
  local_10 = positionx;
  local_c = positiony;
  local_8 = positionz;
  if ((iVar3 != 0) && (iVar4 = FUN_007b1f4c(iVar3), 0 < iVar4)) {
    iVar2 = FUN_007b1f4c(iVar3);
    iVar2 = FUN_007b1d58(iVar3,iVar2 + -1);
    FUN_007b1dd0(iVar3,iVar2);
    FUN_00890d00(*(undefined4 *)(iVar2 + 0x44),&local_10);
    return iVar2;
  }
  iVar2 = FUN_0078ec3c(iVar2,racename,basename,0,0,0,0,0,0,0,&local_10);
  return iVar2;
}


// ====================================================================== //
// addr:      0067afcc
// name:      CreateSnapShot
// signature: DWS-native: procedure CreateSnapShot(ashowgui: Boolean)
// body_size: 514
// callers (0): (none)
// callees (16): FUN_00404574, FUN_00405454, FUN_004055e8, FUN_0040570c, FUN_00405780, FUN_0040d0a4, FUN_0040f008, FUN_0040fc98, ... +8 more
// ====================================================================== //


/* DWS-native: procedure CreateSnapShot(ashowgui: Boolean) */

void __stdcall CreateSnapShot(bool ashowgui)

{
  undefined1 uVar1;
  undefined1 *puVar2;
  char cVar3;
  char cVar4;
  int iVar5;
  int *piVar6;
  undefined4 uVar7;
  undefined4 *in_FS_OFFSET;
  char *local_30;
  undefined4 local_2c;
  undefined1 *local_28;
  undefined1 *local_24;
  undefined4 local_20;
  char *local_1c;
  undefined1 *local_18;
  int local_10;
  undefined4 local_c;
  int *local_8;
  
  local_18 = &stack0xfffffffc;
  local_10 = 5;
  do {
    local_8 = (int *)0x0;
    local_10 = local_10 + -1;
  } while (local_10 != 0);
  local_1c = &LAB_0067b1fd;
  local_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &local_20;
  local_24 = (undefined1 *)0x67aff0;
  iVar5 = GetDMScriptRoot();
  local_24 = (undefined1 *)0x67aff8;
  iVar5 = FUN_00710248(*(undefined4 *)(iVar5 + 0x4c));
  uVar1 = *(undefined1 *)(iVar5 + 100);
  local_8 = (int *)0x0;
  local_28 = &LAB_0067b1ce;
  local_2c = *in_FS_OFFSET;
  *in_FS_OFFSET = &local_2c;
  local_30 = (char *)0x67b016;
  local_24 = &stack0xfffffffc;
  iVar5 = GetDMScriptRoot();
  local_30 = (char *)0x67b01e;
  piVar6 = (int *)FUN_00710248(*(undefined4 *)(iVar5 + 0x4c));
  local_30 = (char *)0x67b026;
  (**(code **)(*piVar6 + 0x38))(piVar6,ashowgui);
  local_30 = (char *)0x67b02b;
  iVar5 = GetDMScriptRoot();
  local_30 = (char *)0x67b036;
  uVar7 = FUN_0057c968(*(undefined4 *)(*(int *)(iVar5 + 0x4c) + 0x54));
  local_30 = (char *)0x67b03d;
  FUN_004d24d8(uVar7,0);
  local_30 = (char *)0x67b042;
  iVar5 = GetDMScriptRoot();
  local_30 = (char *)0x67b04d;
  FUN_0057c968(*(undefined4 *)(*(int *)(iVar5 + 0x4c) + 0x54));
  local_30 = (char *)0x67b052;
  local_8 = (int *)FUN_004d15b8();
  local_30 = (char *)0x67b05a;
  iVar5 = GetDMScriptRoot();
  if (*(char *)(*(int *)(iVar5 + 0x4c) + 0x1a5) == '\0') {
    local_30 = (char *)0x67b0a3;
    FUN_00891ee0(&local_1c);
    local_30 = local_1c;
    FUN_0040f008();
    FUN_0040fc98("dd.mm.yy",&local_20);
    FUN_00405780(&local_10,5);
  }
  else {
    local_30 = ".\\screenshots\\";
    FUN_0040f008();
    FUN_0040fc98("dd.mm.yy",&local_18);
    FUN_00405780(&local_10,3);
  }
  iVar5 = local_10;
  FUN_0040f008();
  FUN_0040fc98("hh.nn.ss",&local_24);
  puVar2 = local_24;
  FUN_00405780(&local_10,3);
  FUN_0040570c(&local_28,local_10,&DAT_0067b284);
  cVar3 = FUN_004c3618(local_28);
  if (cVar3 == '\0') {
    FUN_0040570c(&local_c,local_10,&DAT_0067b284);
  }
  else {
    cVar3 = 'a';
    do {
      FUN_004055e8(&local_2c,cVar3);
      FUN_00405780(&local_c,4);
      cVar4 = FUN_004c3618(local_c);
      if (cVar4 == '\0') break;
      cVar3 = cVar3 + '\x01';
    } while (cVar3 != '{');
  }
  FUN_0040d0a4(local_c,&local_30);
  FUN_004c322c(local_30);
  (**(code **)(*local_8 + 0x50))(local_8,local_c);
  FUN_00405454(&DAT_008fa3b0,local_c);
  *in_FS_OFFSET = puVar2;
  iVar5 = GetDMScriptRoot(0,puVar2,iVar5);
  piVar6 = (int *)FUN_00710248(*(undefined4 *)(iVar5 + 0x4c));
  (**(code **)(*piVar6 + 0x38))(piVar6,uVar1);
  FUN_00404574(local_8);
  return;
}


// ====================================================================== //
// addr:      0067b298
// name:      CreateSnapShotExt
// signature: DWS-native: procedure CreateSnapShotExt(const showgui: Boolean; const filename: String; const w, h: Integer)
// body_size: 573
// callers (0): (none)
// callees (17): FUN_00404574, FUN_00405454, FUN_00405498, FUN_004055e8, FUN_0040570c, FUN_00405780, FUN_0040d0a4, FUN_0040f008, ... +9 more
// ====================================================================== //


/* DWS-native: procedure CreateSnapShotExt(const showgui: Boolean; const filename: String; const w,
   h: Integer) */

void __stdcall CreateSnapShotExt(bool showgui,char *filename,int w,int h)

{
  undefined1 uVar1;
  undefined1 *puVar2;
  char cVar3;
  int iVar4;
  int *piVar5;
  undefined4 uVar6;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_34;
  undefined1 *local_30;
  undefined1 *local_2c;
  undefined4 local_28;
  undefined1 *local_24;
  undefined1 *local_20;
  int local_10;
  undefined4 local_c;
  int *local_8;
  
  local_20 = &stack0xfffffffc;
  local_10 = 5;
  do {
    local_8 = (int *)0x0;
    local_10 = local_10 + -1;
  } while (local_10 != 0);
  local_24 = &LAB_0067b504;
  local_28 = *in_FS_OFFSET;
  *in_FS_OFFSET = &local_28;
  local_2c = (undefined1 *)0x67b2c7;
  iVar4 = GetDMScriptRoot();
  local_2c = (undefined1 *)0x67b2cf;
  iVar4 = FUN_00710248(*(undefined4 *)(iVar4 + 0x4c));
  uVar1 = *(undefined1 *)(iVar4 + 100);
  local_8 = (int *)0x0;
  local_30 = &LAB_0067b4d5;
  uStack_34 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_34;
  local_2c = &stack0xfffffffc;
  iVar4 = GetDMScriptRoot();
  piVar5 = (int *)FUN_00710248(*(undefined4 *)(iVar4 + 0x4c));
  (**(code **)(*piVar5 + 0x38))(piVar5,showgui);
  iVar4 = GetDMScriptRoot();
  uVar6 = FUN_0057c968(*(undefined4 *)(*(int *)(iVar4 + 0x4c) + 0x54));
  FUN_004d24d8(uVar6,0);
  iVar4 = GetDMScriptRoot();
  FUN_0057c968(*(undefined4 *)(*(int *)(iVar4 + 0x4c) + 0x54));
  local_8 = (int *)FUN_004d15b8();
  if (filename == (char *)0x0) {
    iVar4 = GetDMScriptRoot();
    if (*(char *)(*(int *)(iVar4 + 0x4c) + 0x1a5) == '\0') {
      FUN_00891ee0(&stack0xffffffe4);
      FUN_0040f008();
      FUN_0040fc98("dd.mm.yy",&local_20);
      FUN_00405780(&local_10,5);
    }
    else {
      FUN_0040f008();
      FUN_0040fc98("dd.mm.yy",&stack0xffffffe8);
      FUN_00405780(&local_10,3);
    }
    FUN_0040f008();
    FUN_0040fc98("hh.nn.ss",&local_24);
    FUN_00405780(&local_10,3);
    FUN_0040570c(&local_28,local_10,&DAT_0067b58c);
    cVar3 = FUN_004c3618(local_28);
    if (cVar3 == '\0') {
      FUN_0040570c(&local_c,local_10,&DAT_0067b58c);
    }
    else {
      iVar4 = 0x61;
      do {
        FUN_004055e8(&local_2c,iVar4);
        FUN_00405780(&local_c,4);
        cVar3 = FUN_004c3618(local_c);
        if (cVar3 == '\0') break;
        iVar4 = iVar4 + 1;
      } while ((char)iVar4 != '{');
    }
  }
  else {
    FUN_00405498(&local_c,filename);
  }
  if ((0 < w) && (0 < h)) {
    (**(code **)(*local_8 + 0x40))(local_8,w);
    (**(code **)(*local_8 + 0x34))(local_8,h);
  }
  FUN_0040d0a4(local_c,&local_30);
  FUN_004c322c(local_30);
  (**(code **)(*local_8 + 0x50))(local_8,local_c);
  FUN_00405454(&DAT_008fa3b0,local_c);
  puVar2 = local_2c;
  *in_FS_OFFSET = uStack_34;
  local_2c = &LAB_0067b4dc;
  local_30 = (undefined1 *)0x67b4bc;
  iVar4 = GetDMScriptRoot(0,uStack_34,puVar2);
  local_30 = (undefined1 *)0x67b4c4;
  piVar5 = (int *)FUN_00710248(*(undefined4 *)(iVar4 + 0x4c));
  local_30 = (undefined1 *)0x67b4cc;
  (**(code **)(*piVar5 + 0x38))(piVar5,uVar1);
  local_30 = (undefined1 *)0x67b4d4;
  FUN_00404574(local_8);
  return;
}


// ====================================================================== //
// addr:      006c547c
// name:      CreateTypeBase
// signature: DWS-native: function CreateTypeBase(const typ: Pointer): Pointer
// body_size: 32
// callers (0): (none)
// callees (2): FUN_0070da80, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function CreateTypeBase(const typ: Pointer): Pointer */

undefined * __stdcall CreateTypeBase(undefined *typ)

{
  undefined4 uVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  undefined *local_8;
  
  uVar3 = 1;
  uVar2 = 1;
  uVar1 = GetDMScriptRoot();
  FUN_0070da80(uVar1,typ,&local_8,uVar2,uVar3);
  return local_8;
}


// ====================================================================== //
// addr:      006c5638
// name:      DScriptAssignDataTypeBase
// signature: DWS-native: procedure DScriptAssignDataTypeBase(const typsrc, typdst, addrsrc, addrdst: Pointer; const compared: Boolean)
// body_size: 35
// callers (0): (none)
// callees (2): FUN_0070d4d4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure DScriptAssignDataTypeBase(const typsrc, typdst, addrsrc, addrdst: Pointer;
   const compared: Boolean) */

void __stdcall
DScriptAssignDataTypeBase
          (undefined *typsrc,undefined *typdst,undefined *addrsrc,undefined *addrdst,bool compared)

{
  uint uVar1;
  undefined4 uVar2;
  
  uVar1 = (uint)compared;
  uVar2 = GetDMScriptRoot();
  FUN_0070d4d4(uVar2,typsrc,typdst,uVar1,addrdst,addrsrc);
  return;
}


// ====================================================================== //
// addr:      0060f2f8
// name:      DScriptGetgDbgString0
// signature: DWS-native: function DScriptGetgDbgString0: String
// body_size: 23
// callers (0): (none)
// callees (1): FUN_00405454
// ====================================================================== //


/* DWS-native: function DScriptGetgDbgString0: String */

char * __stdcall DScriptGetgDbgString0(void)

{
  char *pcVar1;
  undefined4 in_stack_00000004;
  
  pcVar1 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)PTR_DAT_008fc164);
  return pcVar1;
}


// ====================================================================== //
// addr:      006c561c
// name:      DScriptIsSameTypeBase
// signature: DWS-native: function DScriptIsSameTypeBase(const typ1, typ2: Pointer; const compared: Boolean): Boolean
// body_size: 27
// callers (0): (none)
// callees (2): FUN_0070d3c4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function DScriptIsSameTypeBase(const typ1, typ2: Pointer; const compared: Boolean):
   Boolean */

bool __stdcall DScriptIsSameTypeBase(undefined *typ1,undefined *typ2,bool compared)

{
  undefined1 uVar1;
  uint uVar2;
  undefined4 uVar3;
  
  uVar2 = (uint)compared;
  uVar3 = GetDMScriptRoot();
  uVar1 = FUN_0070d3c4(uVar3,typ1,typ2,uVar2);
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      0060f2b0
// name:      DScriptSetgDbgString0
// signature: DWS-native: procedure DScriptSetgDbgString0(arg: String)
// body_size: 60
// callers (0): (none)
// callees (3): FUN_00405400, FUN_00405454, FUN_004058b0
// ====================================================================== //


/* DWS-native: procedure DScriptSetgDbgString0(arg: String) */

void __stdcall DScriptSetgDbgString0(char *arg)

{
  undefined1 *puVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_10;
  undefined1 *puStack_c;
  undefined1 *puStack_8;
  
  puStack_8 = (undefined1 *)0x60f2bb;
  FUN_004058b0(arg);
  puStack_c = &LAB_0060f2ec;
  uStack_10 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_10;
  puStack_8 = &stack0xfffffffc;
  FUN_00405454(PTR_DAT_008fc164,arg);
  puVar1 = puStack_8;
  *in_FS_OFFSET = uStack_10;
  puStack_8 = &LAB_0060f2f3;
  puStack_c = (undefined1 *)0x60f2eb;
  FUN_00405400(&arg,uStack_10,puVar1);
  return;
}


// ====================================================================== //
// addr:      0060eab8
// name:      DateTimeFormat
// signature: DWS-native: function DateTimeFormat(const format: String; const datetime: Integer): String
// body_size: 33
// callers (0): (none)
// callees (2): FUN_0040d560, FUN_0040fc98
// ====================================================================== //


/* DWS-native: function DateTimeFormat(const format: String; const datetime: Integer): String */

char * __stdcall DateTimeFormat(char *format,int datetime)

{
  char *pcVar1;
  undefined4 extraout_ECX;
  float10 in_ST0;
  undefined4 in_stack_0000000c;
  
  FUN_0040d560(in_stack_0000000c);
  pcVar1 = (char *)FUN_0040fc98(datetime,format,extraout_ECX,(double)in_ST0);
  return pcVar1;
}


// ====================================================================== //
// addr:      0060ea98
// name:      DateTimeNow
// signature: DWS-native: function DateTimeNow(const format: String): String
// body_size: 30
// callers (0): (none)
// callees (2): FUN_0040f008, FUN_0040fc98
// ====================================================================== //


/* DWS-native: function DateTimeNow(const format: String): String */

char * __stdcall DateTimeNow(char *format)

{
  char *pcVar1;
  undefined4 extraout_ECX;
  float10 in_ST0;
  undefined4 in_stack_00000008;
  
  FUN_0040f008();
  pcVar1 = (char *)FUN_0040fc98(in_stack_00000008,format,extraout_ECX,(double)in_ST0);
  return pcVar1;
}


// ====================================================================== //
// addr:      0060e2c4
// name:      Dec
// signature: DWS-native: procedure Dec(var a: Integer; b: Integer)
// body_size: 15
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: procedure Dec(var a: Integer; b: Integer) */

void __stdcall Dec(int *a,int b)

{
  *a = *a - b;
  return;
}


// ====================================================================== //
// addr:      0060f24c
// name:      DefaultSystemCodePage
// signature: DWS-native: function DefaultSystemCodePage: Integer
// body_size: 6
// callers (0): (none)
// callees (1): FUN_0053df84
// ====================================================================== //


/* DWS-native: function DefaultSystemCodePage: Integer */

int __stdcall DefaultSystemCodePage(void)

{
  int iVar1;
  
  iVar1 = FUN_0053df84();
  return iVar1;
}


// ====================================================================== //
// addr:      006b8344
// name:      DelFOWObjects
// signature: DWS-native: procedure DelFOWObjects(hnd: Integer)
// body_size: 43
// callers (0): (none)
// callees (3): FUN_007101f0, FUN_0089e038, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure DelFOWObjects(hnd: Integer) */

void __stdcall DelFOWObjects(int hnd)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  FUN_0089e038(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x118) + 200) + 0x44),hnd);
  return;
}


// ====================================================================== //
// addr:      006c3364
// name:      DeleteVariableByIndex
// signature: DWS-native: procedure DeleteVariableByIndex(index: Integer)
// body_size: 26
// callers (0): (none)
// callees (2): FUN_0086581c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure DeleteVariableByIndex(index: Integer) */

void __stdcall DeleteVariableByIndex(int index)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_0086581c(*(undefined4 *)(*(int *)(iVar1 + 0x50) + 0x18),index);
  return;
}


// ====================================================================== //
// addr:      006b382c
// name:      DestroyDecalByHandle
// signature: DWS-native: procedure DestroyDecalByHandle(const dhandle: Integer)
// body_size: 31
// callers (0): (none)
// callees (2): FUN_00706364, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure DestroyDecalByHandle(const dhandle: Integer) */

void __stdcall DestroyDecalByHandle(int dhandle)

{
  undefined4 uVar1;
  int *piVar2;
  
  uVar1 = GetDMScriptRoot();
  piVar2 = (int *)FUN_00706364(uVar1,dhandle);
  if (piVar2 != (int *)0x0) {
    (**(code **)(*piVar2 + -4))(piVar2,1);
  }
  return;
}


// ====================================================================== //
// addr:      006acc60
// name:      DestroyEditManagerPickedObjects
// signature: DWS-native: procedure DestroyEditManagerPickedObjects()
// body_size: 23
// callers (0): (none)
// callees (2): FUN_0075e49c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure DestroyEditManagerPickedObjects() */

void __stdcall DestroyEditManagerPickedObjects(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_0075e49c(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 100) + 0x164));
  return;
}


// ====================================================================== //
// addr:      0067498c
// name:      DestroyGUIChildren
// signature: DWS-native: procedure DestroyGUIChildren(index: Integer)
// body_size: 105
// callers (0): (none)
// callees (5): FUN_0040470c, FUN_004c9d70, FUN_004c9d90, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure DestroyGUIChildren(index: Integer) */

void __stdcall DestroyGUIChildren(int index)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  int *piVar5;
  
  if ((0xfffe < index) || (index < -9)) {
    uVar2 = GetDMScriptRoot();
    iVar3 = FUN_007061c8(uVar2,index);
    if (iVar3 != 0) {
      iVar4 = FUN_004c9d90(iVar3);
      iVar4 = iVar4 + -1;
      if (-1 < iVar4) {
        do {
          piVar5 = (int *)FUN_004c9d70(iVar3,iVar4);
          cVar1 = FUN_0040470c(piVar5,&PTR_FUN_00867298);
          if (cVar1 != '\0') {
            (**(code **)(*piVar5 + -4))(piVar5,1);
          }
          iVar4 = iVar4 + -1;
        } while (iVar4 != -1);
      }
    }
  }
  return;
}


// ====================================================================== //
// addr:      0067495c
// name:      DestroyGUIElement
// signature: DWS-native: procedure DestroyGUIElement(index: Integer)
// body_size: 48
// callers (0): (none)
// callees (2): FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure DestroyGUIElement(index: Integer) */

void __stdcall DestroyGUIElement(int index)

{
  undefined4 uVar1;
  int *piVar2;
  
  if ((0xfffe < index) || (index < -9)) {
    uVar1 = GetDMScriptRoot();
    piVar2 = (int *)FUN_007061c8(uVar1,index);
    if (piVar2 != (int *)0x0) {
      (**(code **)(*piVar2 + -4))(piVar2,1);
    }
  }
  return;
}


// ====================================================================== //
// addr:      006acc78
// name:      DestroyGameManagerPickedObjects
// signature: DWS-native: procedure DestroyGameManagerPickedObjects()
// body_size: 23
// callers (0): (none)
// callees (2): FUN_0075e49c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure DestroyGameManagerPickedObjects() */

void __stdcall DestroyGameManagerPickedObjects(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_0075e49c(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0xf0));
  return;
}


// ====================================================================== //
// addr:      006debb4
// name:      DestroyPFXManager
// signature: DWS-native: procedure DestroyPFXManager(const managername: String)
// body_size: 41
// callers (0): (none)
// callees (3): FUN_00404574, FUN_0076046c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure DestroyPFXManager(const managername: String) */

void __stdcall DestroyPFXManager(char *managername)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x88),managername);
  if (iVar1 != 0) {
    FUN_00404574();
  }
  return;
}


// ====================================================================== //
// addr:      006c549c
// name:      DestroyTypeBase
// signature: DWS-native: procedure DestroyTypeBase(const typ: Pointer; var addr: Pointer)
// body_size: 25
// callers (0): (none)
// callees (2): FUN_0070dad0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure DestroyTypeBase(const typ: Pointer; var addr: Pointer) */

void __stdcall DestroyTypeBase(undefined *typ,undefined **addr)

{
  undefined4 uVar1;
  undefined4 uVar2;
  
  uVar2 = 1;
  uVar1 = GetDMScriptRoot();
  FUN_0070dad0(uVar1,typ,addr,uVar2);
  return;
}


// ====================================================================== //
// addr:      006c54d0
// name:      DestructorTypeBase
// signature: DWS-native: procedure DestructorTypeBase(const typ, addr: Pointer)
// body_size: 23
// callers (0): (none)
// callees (2): FUN_0070d8d4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure DestructorTypeBase(const typ, addr: Pointer) */

void __stdcall DestructorTypeBase(undefined *typ,undefined *addr)

{
  undefined4 uVar1;
  
  uVar1 = GetDMScriptRoot();
  FUN_0070d8d4(uVar1,typ,addr);
  return;
}


// ====================================================================== //
// addr:      00676904
// name:      EmulateGUIShortcut
// signature: DWS-native: procedure EmulateGUIShortcut(const name: String)
// body_size: 28
// callers (0): (none)
// callees (3): FUN_00710248, FUN_007703e8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure EmulateGUIShortcut(const name: String) */

void __stdcall EmulateGUIShortcut(char *name)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_007703e8(uVar2,name);
  return;
}


// ====================================================================== //
// addr:      006acbc8
// name:      EndPlayingCurrentScenario
// signature: DWS-native: procedure EndPlayingCurrentScenario()
// body_size: 60
// callers (0): (none)
// callees (4): FUN_007a4a88, FUN_007a4b94, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: procedure EndPlayingCurrentScenario() */

void __stdcall EndPlayingCurrentScenario(void)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    iVar1 = GetPlayersCollection();
    iVar1 = FUN_007a4b94(*(undefined4 *)(iVar1 + 0x44));
    if (iVar1 != 0) {
      GetDMScriptRoot();
      iVar1 = GetPlayersCollection();
      FUN_007a4b94(*(undefined4 *)(iVar1 + 0x44));
      FUN_007a4a88();
    }
  }
  return;
}


// ====================================================================== //
// addr:      0060dc58
// name:      ErrorLog
// signature: DWS-native: procedure ErrorLog(const msg: String)
// body_size: 52
// callers (0): (none)
// callees (2): FUN_00405400, FUN_008cea24
// ====================================================================== //


/* DWS-native: procedure ErrorLog(const msg: String) */

void __stdcall ErrorLog(char *msg)

{
  undefined1 *puVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  puStack_c = &stack0xfffffffc;
  local_8 = 0;
  puStack_10 = &LAB_0060dc8c;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  FUN_008cea24(msg,&local_8);
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_0060dc93;
  puStack_10 = (undefined1 *)0x60dc8b;
  FUN_00405400(&local_8,uStack_14,puVar1);
  return;
}


// ====================================================================== //
// addr:      006c4a0c
// name:      EvaluateCode
// signature: DWS-native: procedure EvaluateCode(const code: String)
// body_size: 20
// callers (0): (none)
// callees (2): FUN_0070ac7c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure EvaluateCode(const code: String) */

void __stdcall EvaluateCode(char *code)

{
  undefined4 uVar1;
  
  uVar1 = GetDMScriptRoot();
  FUN_0070ac7c(uVar1,code);
  return;
}


// ====================================================================== //
// addr:      006c4a34
// name:      EvaluateCodeThread
// signature: DWS-native: function EvaluateCodeThread(const code: String): Boolean
// body_size: 20
// callers (0): (none)
// callees (2): FUN_0070ad00, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function EvaluateCodeThread(const code: String): Boolean */

bool __stdcall EvaluateCodeThread(char *code)

{
  undefined1 uVar1;
  bool bVar2;
  
  uVar1 = GetDMScriptRoot();
  bVar2 = (bool)FUN_0070ad00(uVar1,code);
  return bVar2;
}


// ====================================================================== //
// addr:      006c4a20
// name:      EvaluateFile
// signature: DWS-native: function EvaluateFile(const filename: String): Boolean
// body_size: 20
// callers (0): (none)
// callees (2): FUN_0070aca0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function EvaluateFile(const filename: String): Boolean */

bool __stdcall EvaluateFile(char *filename)

{
  undefined1 uVar1;
  bool bVar2;
  
  uVar1 = GetDMScriptRoot();
  bVar2 = (bool)FUN_0070aca0(uVar1,filename);
  return bVar2;
}


// ====================================================================== //
// addr:      006c4a48
// name:      EvaluateFileThread
// signature: DWS-native: function EvaluateFileThread(const filename: String): Boolean
// body_size: 20
// callers (0): (none)
// callees (2): FUN_0070ad40, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function EvaluateFileThread(const filename: String): Boolean */

bool __stdcall EvaluateFileThread(char *filename)

{
  undefined1 uVar1;
  bool bVar2;
  
  uVar1 = GetDMScriptRoot();
  bVar2 = (bool)FUN_0070ad40(uVar1,filename);
  return bVar2;
}


// ====================================================================== //
// addr:      00694b98
// name:      ExchangePlayerIndex
// signature: DWS-native: procedure ExchangePlayerIndex(const index1, index2: Integer)
// body_size: 29
// callers (0): (none)
// callees (2): FUN_0078fe14, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ExchangePlayerIndex(const index1, index2: Integer) */

void __stdcall ExchangePlayerIndex(int index1,int index2)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_0078fe14(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x60),index1,index2);
  return;
}


// ====================================================================== //
// addr:      006c3174
// name:      ExecuteState
// signature: DWS-native: procedure ExecuteState(const state: String)
// body_size: 23
// callers (0): (none)
// callees (2): FUN_008638e0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ExecuteState(const state: String) */

void __stdcall ExecuteState(char *state)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_008638e0(*(undefined4 *)(iVar1 + 0x50),state);
  return;
}


// ====================================================================== //
// addr:      0060e464
// name:      Exp
// signature: DWS-native: function Exp(const val: Float): Float
// body_size: 24
// callers (0): (none)
// callees (1): FUN_00403414
// ====================================================================== //


/* DWS-native: function Exp(const val: Float): Float */

float __stdcall Exp(float val)

{
  float fVar1;
  
  fVar1 = (float)FUN_00403414();
  return fVar1;
}


// ====================================================================== //
// addr:      006afa1c
// name:      ExportCameras
// signature: DWS-native: procedure ExportCameras(const filename: String)
// body_size: 78
// callers (0): (none)
// callees (5): FUN_00404574, FUN_004c32fc, FUN_00710270, FUN_007aa644, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ExportCameras(const filename: String) */

void __stdcall ExportCameras(char *filename)

{
  undefined1 *puVar1;
  int iVar2;
  undefined4 uVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  puStack_c = (undefined1 *)0x6afa2e;
  local_8 = FUN_004c32fc(filename,0xffff,0);
  puStack_10 = &LAB_006afa6a;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  iVar2 = GetDMScriptRoot();
  uVar3 = FUN_00710270(*(undefined4 *)(iVar2 + 0x4c));
  FUN_007aa644(uVar3,local_8);
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006afa71;
  puStack_10 = (undefined1 *)0x6afa69;
  FUN_00404574(local_8,uStack_14,puVar1);
  return;
}


// ====================================================================== //
// addr:      006afabc
// name:      ExportTextCameras
// signature: DWS-native: procedure ExportTextCameras(const filename: String)
// body_size: 52
// callers (0): (none)
// callees (3): FUN_00710270, FUN_007aa988, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ExportTextCameras(const filename: String) */

void __stdcall ExportTextCameras(char *filename)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_10;
  undefined1 *puStack_c;
  undefined1 *puStack_8;
  
  puStack_8 = &stack0xfffffffc;
  puStack_c = &LAB_006afaf0;
  uStack_10 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_10;
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710270(*(undefined4 *)(iVar1 + 0x4c));
  FUN_007aa988(uVar2,filename);
  *in_FS_OFFSET = uStack_10;
  return;
}


// ====================================================================== //
// addr:      006aea38
// name:      ExprotSnapShotFromCurrentMap
// signature: DWS-native: procedure ExprotSnapShotFromCurrentMap(const sfile: String)
// body_size: 110
// callers (0): (none)
// callees (4): FUN_00405400, FUN_0040d0a4, FUN_004c322c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ExprotSnapShotFromCurrentMap(const sfile: String) */

void __stdcall ExprotSnapShotFromCurrentMap(char *sfile)

{
  int *piVar1;
  undefined1 *puVar2;
  int iVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_2c;
  undefined1 *puStack_28;
  undefined1 *puStack_24;
  undefined4 uStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  undefined4 local_8;
  
  puStack_18 = &stack0xfffffffc;
  puStack_24 = &stack0xfffffffc;
  local_8 = 0;
  puStack_1c = &LAB_006aeab0;
  uStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_20;
  puStack_28 = &LAB_006aea90;
  uStack_2c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_2c;
  FUN_0040d0a4(sfile,&local_8);
  FUN_004c322c(local_8);
  iVar3 = GetDMScriptRoot();
  piVar1 = *(int **)(*(int *)(iVar3 + 0x4c) + 0x194);
  (**(code **)(*piVar1 + 0x50))(piVar1,sfile);
  puVar2 = puStack_18;
  *in_FS_OFFSET = uStack_2c;
  *in_FS_OFFSET = uStack_20;
  puStack_18 = &LAB_006aeab7;
  puStack_1c = (undefined1 *)0x6aeaaf;
  FUN_00405400(&local_8,uStack_20,puVar2);
  return;
}


// ====================================================================== //
// addr:      0060ea50
// name:      ExtractFileExt
// signature: DWS-native: function ExtractFileExt(const afile: String): String
// body_size: 18
// callers (0): (none)
// callees (1): FUN_0040d1f8
// ====================================================================== //


/* DWS-native: function ExtractFileExt(const afile: String): String */

char * __stdcall ExtractFileExt(char *afile)

{
  char *pcVar1;
  undefined4 in_stack_00000008;
  
  pcVar1 = (char *)FUN_0040d1f8(in_stack_00000008,afile);
  return pcVar1;
}


// ====================================================================== //
// addr:      0060e9f4
// name:      ExtractFileName
// signature: DWS-native: function ExtractFileName(const afile: String): String
// body_size: 90
// callers (0): (none)
// callees (3): FUN_004056c0, FUN_00405960, FUN_00846810
// ====================================================================== //


/* DWS-native: function ExtractFileName(const afile: String): String */

char * __stdcall ExtractFileName(char *afile)

{
  char cVar1;
  char *pcVar2;
  undefined4 uVar3;
  char *pcVar4;
  undefined4 in_stack_00000008;
  
  FUN_00846810(in_stack_00000008,afile);
  pcVar2 = (char *)FUN_004056c0(*(undefined4 *)afile);
  pcVar4 = pcVar2;
  if (0 < (int)pcVar2) {
    do {
      cVar1 = pcVar4[*(int *)afile + -1];
      pcVar2 = (char *)CONCAT31((int3)((uint)*(int *)afile >> 8),cVar1);
      if (cVar1 == '/') {
        return pcVar2;
      }
      if (cVar1 == ':') {
        return pcVar2;
      }
      if (cVar1 == '\\') {
        return pcVar2;
      }
      if (cVar1 == '.') {
        uVar3 = FUN_004056c0(*(undefined4 *)afile);
        pcVar4 = (char *)FUN_00405960(afile,pcVar4,uVar3);
        return pcVar4;
      }
      pcVar4 = pcVar4 + -1;
    } while (pcVar4 != (char *)0x0);
  }
  return pcVar2;
}


// ====================================================================== //
// addr:      0060ea64
// name:      ExtractFilePath
// signature: DWS-native: function ExtractFilePath(const afile: String): String
// body_size: 18
// callers (0): (none)
// callees (1): FUN_0040d0a4
// ====================================================================== //


/* DWS-native: function ExtractFilePath(const afile: String): String */

char * __stdcall ExtractFilePath(char *afile)

{
  char *pcVar1;
  undefined4 in_stack_00000008;
  
  pcVar1 = (char *)FUN_0040d0a4(in_stack_00000008,afile);
  return pcVar1;
}


// ====================================================================== //
// addr:      00699f90
// name:      FastClearPlayers
// signature: DWS-native: procedure FastClearPlayers(const pathdatathreadsafeclean: Boolean)
// body_size: 32
// callers (0): (none)
// callees (2): FUN_007d75b8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure FastClearPlayers(const pathdatathreadsafeclean: Boolean) */

void __stdcall FastClearPlayers(bool pathdatathreadsafeclean)

{
  int iVar1;
  
  if (pathdatathreadsafeclean) {
    iVar1 = GetDMScriptRoot();
    FUN_007d75b8(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4));
  }
  return;
}


// ====================================================================== //
// addr:      006c460c
// name:      FillMem
// signature: DWS-native: procedure FillMem(var p: Pointer; size, val: Integer)
// body_size: 58
// callers (0): (none)
// callees (1): FUN_004039ec
// ====================================================================== //


/* DWS-native: procedure FillMem(var p: Pointer; size, val: Integer) */

void __stdcall FillMem(undefined **p,int size,int val)

{
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_006c463f;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  if (*p != (undefined *)0x0) {
    FUN_004039ec(*p,size,val);
  }
  *in_FS_OFFSET = uStack_1c;
  return;
}


// ====================================================================== //
// addr:      006b37ac
// name:      FindUniqIdByGameObject
// signature: DWS-native: function FindUniqIdByGameObject(const gohnd: Integer): Integer
// body_size: 26
// callers (0): (none)
// callees (2): FUN_0078fa0c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function FindUniqIdByGameObject(const gohnd: Integer): Integer */

int __stdcall FindUniqIdByGameObject(int gohnd)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_0078fa0c(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x60),gohnd);
  return iVar1;
}


// ====================================================================== //
// addr:      0060e168
// name:      FloatToStr
// signature: DWS-native: function FloatToStr(val: Float): String
// body_size: 25
// callers (0): (none)
// callees (1): FUN_0089a60c
// ====================================================================== //


/* DWS-native: function FloatToStr(val: Float): String */

char * __stdcall FloatToStr(float val)

{
  char *pcVar1;
  undefined4 in_ECX;
  undefined4 in_EDX;
  float in_stack_00000008;
  
  pcVar1 = (char *)FUN_0089a60c(val,in_EDX,in_ECX,(float10)in_stack_00000008);
  return pcVar1;
}


// ====================================================================== //
// addr:      0060e1ec
// name:      Floor
// signature: DWS-native: function Floor(const val: Float): Integer
// body_size: 15
// callers (0): (none)
// callees (1): FUN_004a6aa0
// ====================================================================== //


/* DWS-native: function Floor(const val: Float): Integer */

int __stdcall Floor(float val)

{
  int iVar1;
  
  iVar1 = FUN_004a6aa0();
  return iVar1;
}


// ====================================================================== //
// addr:      0067d908
// name:      FormatColorTagCount
// signature: DWS-native: function FormatColorTagCount(const val: String): Integer
// body_size: 15
// callers (0): (none)
// callees (1): FUN_0053bd60
// ====================================================================== //


/* DWS-native: function FormatColorTagCount(const val: String): Integer */

int __stdcall FormatColorTagCount(char *val)

{
  int iVar1;
  
  iVar1 = FUN_0053bd60(val);
  return iVar1;
}


// ====================================================================== //
// addr:      0067d9a8
// name:      FormatColorToHex3
// signature: DWS-native: function FormatColorToHex3(c0, c1, c2: Float): String
// body_size: 42
// callers (0): (none)
// callees (2): FUN_004a21e8, FUN_0089aa14
// ====================================================================== //


/* DWS-native: function FormatColorToHex3(c0, c1, c2: Float): String */

char * __stdcall FormatColorToHex3(float c0,float c1,float c2)

{
  char *pcVar1;
  undefined4 in_ECX;
  undefined4 in_EDX;
  undefined4 in_stack_00000010;
  undefined1 local_14 [16];
  
  FUN_004a21e8(local_14,in_EDX,in_ECX,0,in_stack_00000010,c2,c1);
  pcVar1 = (char *)FUN_0089aa14(local_14,c0);
  return pcVar1;
}


// ====================================================================== //
// addr:      0067d9d4
// name:      FormatColorToHex4
// signature: DWS-native: function FormatColorToHex4(c0, c1, c2, c3: Float): String
// body_size: 43
// callers (0): (none)
// callees (2): FUN_004a21e8, FUN_0089aa14
// ====================================================================== //


/* DWS-native: function FormatColorToHex4(c0, c1, c2, c3: Float): String */

char * __stdcall FormatColorToHex4(float c0,float c1,float c2,float c3)

{
  char *pcVar1;
  undefined4 in_ECX;
  undefined4 in_EDX;
  undefined4 in_stack_00000014;
  undefined1 local_14 [16];
  
  FUN_004a21e8(local_14,in_EDX,in_ECX,in_stack_00000014,c3,c2,c1);
  pcVar1 = (char *)FUN_0089aa14(local_14,c0);
  return pcVar1;
}


// ====================================================================== //
// addr:      0067d918
// name:      FormatGetJustTextWithoutTags
// signature: DWS-native: function FormatGetJustTextWithoutTags(const val: String; tag: String): String
// body_size: 61
// callers (0): (none)
// callees (3): FUN_00405400, FUN_004058b0, FUN_0053bd6c
// ====================================================================== //


/* DWS-native: function FormatGetJustTextWithoutTags(const val: String; tag: String): String */

char * __stdcall FormatGetJustTextWithoutTags(char *val,char *tag)

{
  undefined1 *puVar1;
  char *pcVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 in_stack_0000000c;
  undefined4 uStack_10;
  undefined1 *puStack_c;
  undefined1 *puStack_8;
  
  puStack_8 = (undefined1 *)0x67d923;
  FUN_004058b0(in_stack_0000000c);
  puStack_c = &LAB_0067d955;
  uStack_10 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_10;
  puStack_8 = &stack0xfffffffc;
  FUN_0053bd6c(tag,in_stack_0000000c,val);
  puVar1 = puStack_8;
  *in_FS_OFFSET = uStack_10;
  puStack_8 = &LAB_0067d95c;
  puStack_c = (undefined1 *)0x67d954;
  pcVar2 = (char *)FUN_00405400(&stack0x0000000c,uStack_10,puVar1);
  return pcVar2;
}


// ====================================================================== //
// addr:      0067da00
// name:      FormatHexToColor3
// signature: DWS-native: procedure FormatHexToColor3(hex: String; var c0, c1, c2: Float)
// body_size: 105
// callers (0): (none)
// callees (4): FUN_00405400, FUN_004058b0, FUN_004a2144, FUN_0089ab14
// ====================================================================== //


/* DWS-native: procedure FormatHexToColor3(hex: String; var c0, c1, c2: Float) */

void __stdcall FormatHexToColor3(char *hex,float *c0,float c1,float c2)

{
  float *pfVar1;
  float fVar2;
  float fVar3;
  undefined1 *puVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_34;
  undefined1 *puStack_30;
  undefined1 *puStack_2c;
  float local_1c;
  undefined4 local_18;
  undefined4 local_14;
  undefined1 local_10 [12];
  
  fVar3 = c2;
  fVar2 = c1;
  pfVar1 = c0;
  puStack_2c = (undefined1 *)0x67da1a;
  FUN_004058b0(hex);
  puStack_30 = &LAB_0067da69;
  uStack_34 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_34;
  puStack_2c = &stack0xfffffffc;
  FUN_004a2144(local_10);
  FUN_0089ab14(hex,local_10,&local_1c);
  puVar4 = puStack_2c;
  *pfVar1 = local_1c;
  *(undefined4 *)fVar2 = local_18;
  *(undefined4 *)fVar3 = local_14;
  *in_FS_OFFSET = uStack_34;
  puStack_2c = &LAB_0067da70;
  puStack_30 = (undefined1 *)0x67da68;
  FUN_00405400(&hex,uStack_34,puVar4);
  return;
}


// ====================================================================== //
// addr:      0067da7c
// name:      FormatHexToColor4
// signature: DWS-native: procedure FormatHexToColor4(hex: String; var c0, c1, c2, c3: Float)
// body_size: 118
// callers (0): (none)
// callees (4): FUN_00405400, FUN_004058b0, FUN_004a21e8, FUN_0089acb0
// ====================================================================== //


/* DWS-native: procedure FormatHexToColor4(hex: String; var c0, c1, c2, c3: Float) */

void __stdcall FormatHexToColor4(char *hex,float *c0,float c1,float c2,float c3)

{
  float *pfVar1;
  float fVar2;
  float fVar3;
  undefined1 *puVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_3c;
  undefined1 *puStack_38;
  undefined1 *puStack_34;
  float local_24;
  undefined4 local_20;
  undefined4 local_1c;
  undefined4 local_18;
  undefined1 local_14 [16];
  
  fVar3 = c2;
  fVar2 = c1;
  pfVar1 = c0;
  puStack_34 = (undefined1 *)0x67da96;
  FUN_004058b0(hex);
  puStack_38 = &LAB_0067daf2;
  uStack_3c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_3c;
  puStack_34 = &stack0xfffffffc;
  FUN_004a21e8(local_14);
  FUN_0089acb0(hex,local_14,&local_24);
  puVar4 = puStack_34;
  *pfVar1 = local_24;
  *(undefined4 *)fVar2 = local_20;
  *(undefined4 *)fVar3 = local_1c;
  *(undefined4 *)c3 = local_18;
  *in_FS_OFFSET = uStack_3c;
  puStack_34 = &LAB_0067daf9;
  puStack_38 = (undefined1 *)0x67daf1;
  FUN_00405400(&hex,uStack_3c,puVar4);
  return;
}


// ====================================================================== //
// addr:      0067d960
// name:      FormatIsHexString
// signature: DWS-native: function FormatIsHexString(hex: String): Boolean
// body_size: 58
// callers (0): (none)
// callees (3): FUN_00405400, FUN_004058b0, FUN_0089a8e8
// ====================================================================== //


/* DWS-native: function FormatIsHexString(hex: String): Boolean */

bool __stdcall FormatIsHexString(char *hex)

{
  undefined1 *puVar1;
  undefined1 uVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x67d96c;
  FUN_004058b0(hex);
  puStack_10 = &LAB_0067d99a;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  FUN_0089a8e8(hex);
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_0067d9a1;
  puStack_10 = (undefined1 *)0x67d999;
  uVar2 = FUN_00405400(&hex,uStack_14,puVar1);
  return (bool)uVar2;
}


// ====================================================================== //
// addr:      0067d4c8
// name:      FormatPosToTextPos
// signature: DWS-native: function FormatPosToTextPos(const val: String; const pos: Integer): Integer
// body_size: 18
// callers (0): (none)
// callees (1): FUN_0053b478
// ====================================================================== //


/* DWS-native: function FormatPosToTextPos(const val: String; const pos: Integer): Integer */

int __stdcall FormatPosToTextPos(char *val,int pos)

{
  int iVar1;
  
  iVar1 = FUN_0053b478(val,pos);
  return iVar1;
}


// ====================================================================== //
// addr:      0067d5ec
// name:      FormatRefCount
// signature: DWS-native: function FormatRefCount(const val: String): Integer
// body_size: 15
// callers (0): (none)
// callees (1): FUN_0053b598
// ====================================================================== //


/* DWS-native: function FormatRefCount(const val: String): Integer */

int __stdcall FormatRefCount(char *val)

{
  int iVar1;
  
  iVar1 = FUN_0053b598(val);
  return iVar1;
}


// ====================================================================== //
// addr:      0067d5fc
// name:      FormatRefData
// signature: DWS-native: function FormatRefData(const val: String; const refind: Integer; var refpos: Integer; var refarg, refval: String): Boolean
// body_size: 29
// callers (0): (none)
// callees (1): FUN_0053b674
// ====================================================================== //


/* DWS-native: function FormatRefData(const val: String; const refind: Integer; var refpos: Integer;
   var refarg, refval: String): Boolean */

bool __stdcall FormatRefData(char *val,int refind,int *refpos,char **refarg,char *refval)

{
  undefined1 uVar1;
  
  uVar1 = FUN_0053b674(val,refind,refpos,refval,refarg);
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      0067d8f8
// name:      FormatStyleTagCount
// signature: DWS-native: function FormatStyleTagCount(const val: String): Integer
// body_size: 15
// callers (0): (none)
// callees (1): FUN_0053bd54
// ====================================================================== //


/* DWS-native: function FormatStyleTagCount(const val: String): Integer */

int __stdcall FormatStyleTagCount(char *val)

{
  int iVar1;
  
  iVar1 = FUN_0053bd54(val);
  return iVar1;
}


// ====================================================================== //
// addr:      0067d88c
// name:      FormatTagCount
// signature: DWS-native: function FormatTagCount(const val: String; tag: String): Integer
// body_size: 61
// callers (0): (none)
// callees (3): FUN_00405400, FUN_004058b0, FUN_0053baac
// ====================================================================== //


/* DWS-native: function FormatTagCount(const val: String; tag: String): Integer */

int __stdcall FormatTagCount(char *val,char *tag)

{
  undefined1 *puVar1;
  int iVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x67d898;
  FUN_004058b0(tag);
  puStack_10 = &LAB_0067d8c9;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  FUN_0053baac(val,tag);
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_0067d8d0;
  puStack_10 = (undefined1 *)0x67d8c8;
  iVar2 = FUN_00405400(&tag,uStack_14,puVar1);
  return iVar2;
}


// ====================================================================== //
// addr:      0067d8d8
// name:      FormatTagCountData
// signature: DWS-native: function FormatTagCountData(const val: String; var color, style, refer: Integer; var justtext: String): Integer
// body_size: 29
// callers (0): (none)
// callees (1): FUN_0053bba4
// ====================================================================== //


/* DWS-native: function FormatTagCountData(const val: String; var color, style, refer: Integer; var
   justtext: String): Integer */

int __stdcall FormatTagCountData(char *val,int *color,int style,int refer,char **justtext)

{
  int iVar1;
  
  iVar1 = FUN_0053bba4(val,color,style,justtext,refer);
  return iVar1;
}


// ====================================================================== //
// addr:      0067d740
// name:      FormatTagData
// signature: DWS-native: function FormatTagData(const val: String; const tagind: Integer; var tag: String; var tagpos, taglen: Integer; var tagarg: String): Boolean
// body_size: 33
// callers (0): (none)
// callees (1): FUN_0053b874
// ====================================================================== //


/* DWS-native: function FormatTagData(const val: String; const tagind: Integer; var tag: String; var
   tagpos, taglen: Integer; var tagarg: String): Boolean */

bool __stdcall FormatTagData(char *val,int tagind,char **tag,int *tagpos,int taglen,char **tagarg)

{
  undefined1 uVar1;
  
  uVar1 = FUN_0053b874(val,tagind,tag,tagarg,taglen,tagpos);
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006b46f0
// name:      FrameCount
// signature: DWS-native: function FrameCount: Integer
// body_size: 17
// callers (0): (none)
// callees (2): FUN_0057d080, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function FrameCount: Integer */

int __stdcall FrameCount(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_0057d080(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x54));
  return iVar1;
}


// ====================================================================== //
// addr:      006b3d48
// name:      FramesPerSecond
// signature: DWS-native: function FramesPerSecond: Float
// body_size: 44
// callers (0): (none)
// callees (2): FUN_0057d10c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function FramesPerSecond: Float */

float __stdcall FramesPerSecond(void)

{
  int iVar1;
  float fVar2;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) == 0) {
    fVar2 = 0.0;
  }
  else {
    iVar1 = GetDMScriptRoot();
    fVar2 = (float)FUN_0057d10c(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x54));
  }
  return fVar2;
}


// ====================================================================== //
// addr:      006b3d74
// name:      FramesPerSecondText
// signature: DWS-native: function FramesPerSecondText(decimals: Integer): String
// body_size: 53
// callers (0): (none)
// callees (3): FUN_00405400, FUN_0057d15c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function FramesPerSecondText(decimals: Integer): String */

char * __stdcall FramesPerSecondText(int decimals)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000008;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) == 0) {
    pcVar2 = (char *)FUN_00405400(decimals);
  }
  else {
    iVar1 = GetDMScriptRoot();
    pcVar2 = (char *)FUN_0057d15c(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x54),in_stack_00000008,
                                  decimals);
  }
  return pcVar2;
}


// ====================================================================== //
// addr:      00401380
// name:      FreeLibrary
// signature: (none)
// body_size: 6
// callers (1): FUN_00405264
// callees (0): (none)
// ====================================================================== //


bool __stdcall FreeLibrary(int handle)

{
  bool bVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401380. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  bVar1 = FreeLibrary(handle);
  return bVar1;
}


// ====================================================================== //
// addr:      00401380
// name:      FreeLibrary
// signature: (none)
// body_size: 6
// callers (1): FUN_00405264
// callees (0): (none)
// ====================================================================== //


bool __stdcall FreeLibrary(int handle)

{
  bool bVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401380. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  bVar1 = FreeLibrary(handle);
  return bVar1;
}


// ====================================================================== //
// addr:      00401380
// name:      FreeLibrary
// signature: (none)
// body_size: 6
// callers (1): FUN_00405264
// callees (0): (none)
// ====================================================================== //


bool __stdcall FreeLibrary(int handle)

{
  bool bVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401380. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  bVar1 = FreeLibrary(handle);
  return bVar1;
}


// ====================================================================== //
// addr:      006c4584
// name:      FreeMem
// signature: DWS-native: procedure FreeMem(const p: Pointer)
// body_size: 49
// callers (0): (none)
// callees (1): FUN_00402eac
// ====================================================================== //


/* DWS-native: procedure FreeMem(const p: Pointer) */

void __stdcall FreeMem(undefined *p)

{
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_006c45ae;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  if (p != (undefined *)0x0) {
    FUN_00402eac();
  }
  *in_FS_OFFSET = uStack_1c;
  return;
}


// ====================================================================== //
// addr:      00654f24
// name:      FreeToPoolGameObjectHandle
// signature: DWS-native: procedure FreeToPoolGameObjectHandle(gohandle: Integer)
// body_size: 257
// callers (0): (none)
// callees (15): FUN_00405424, FUN_00405454, FUN_00572df0, FUN_00706090, FUN_00710068, FUN_0078e320, FUN_0078e444, FUN_0078ee04, ... +7 more
// ====================================================================== //


/* DWS-native: procedure FreeToPoolGameObjectHandle(gohandle: Integer) */

void __stdcall FreeToPoolGameObjectHandle(int gohandle)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_24;
  undefined1 *puStack_20;
  undefined1 *puStack_1c;
  undefined4 local_c;
  undefined4 local_8;
  
  puStack_1c = &stack0xfffffffc;
  local_8 = 0;
  local_c = 0;
  puStack_20 = &LAB_00655025;
  uStack_24 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_24;
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 != 0) {
    GetDMScriptRoot();
    uVar2 = GetPlayersCollection();
    iVar4 = FUN_0078f90c(uVar2,"@pool");
    if (iVar4 == 0) {
      iVar4 = GetDMScriptRoot();
      iVar4 = FUN_0078fe38(*(undefined4 *)(*(int *)(iVar4 + 0x4c) + 0x60));
      iVar5 = GetDMScriptRoot();
      uVar2 = FUN_00710068(*(undefined4 *)(iVar5 + 0x4c));
      uVar2 = FUN_00572df0(uVar2,&DAT_00655050);
      FUN_0078e320(iVar4,uVar2);
      FUN_00405454(iVar4 + 0xc,"@pool");
      FUN_0078e444(iVar4,2);
      *(undefined1 *)(iVar4 + 0x44) = 1;
      *(undefined1 *)(iVar4 + 0x7c) = 1;
    }
    FUN_007c7db8(iVar3,&local_8);
    iVar5 = FUN_007c0104(*(undefined4 *)(iVar4 + 0x30),local_8);
    if (iVar5 == 0) {
      iVar5 = FUN_0078ee04(iVar4);
      FUN_007c7db8(iVar3,&local_c);
      FUN_00405454(iVar5 + 0xc,local_c);
      *(undefined1 *)(iVar5 + 0x30) = 0;
      *(undefined1 *)(iVar5 + 0x1ac) = 1;
    }
    FUN_007b1d74(iVar5,iVar3);
  }
  puVar1 = puStack_1c;
  *in_FS_OFFSET = uStack_24;
  puStack_1c = &LAB_0065502c;
  puStack_20 = (undefined1 *)0x655024;
  FUN_00405424(&local_c,2,puVar1);
  return;
}


// ====================================================================== //
// addr:      00655058
// name:      FreeToPoolGameObjectTimeoutHandle
// signature: DWS-native: procedure FreeToPoolGameObjectTimeoutHandle(gohandle: Integer; Timeout: Float)
// body_size: 52
// callers (0): (none)
// callees (4): FUN_004c4a80, FUN_004cc3e4, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure FreeToPoolGameObjectTimeoutHandle(gohandle: Integer; Timeout: Float) */

void __stdcall FreeToPoolGameObjectTimeoutHandle(int gohandle,float Timeout)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    uVar1 = FUN_004cc3e4(iVar2);
    iVar2 = FUN_004c4a80(uVar1,&PTR_FUN_00611bfc);
    *(float *)(iVar2 + 0xc) = Timeout;
  }
  return;
}


// ====================================================================== //
// addr:      006543d8
// name:      GObjDoProcFrndsStLog2
// signature: DWS-native: procedure GObjDoProcFrndsStLog2(const gohandle: Integer; ffov, fcoltag_equal: Integer; fisendpind_equal: Boolean; fcountcolobjs_greater, frelquart_notequal, fgrstackindtodecv, fcoltagtoset: Integer; fexecstendpind_true, fexecstendpind_false: String)
// body_size: 677
// callers (0): (none)
// callees (20): FUN_00405424, FUN_004058b0, FUN_0040be30, FUN_006542cc, FUN_00706090, FUN_0078eb78, FUN_007c32ec, FUN_007c7eac, ... +12 more
// ====================================================================== //


/* DWS-native: procedure GObjDoProcFrndsStLog2(const gohandle: Integer; ffov, fcoltag_equal:
   Integer; fisendpind_equal: Boolean; fcountcolobjs_greater, frelquart_notequal, fgrstackindtodecv,
   fcoltagtoset: Integer; fexecstendpind_true, fexecstendpind_false: String) */

void __stdcall
GObjDoProcFrndsStLog2
          (int gohandle,int ffov,int fcoltag_equal,bool fisendpind_equal,int fcountcolobjs_greater,
          int frelquart_notequal,int fgrstackindtodecv,int fcoltagtoset,char *fexecstendpind_true,
          char *fexecstendpind_false)

{
  undefined1 *puVar1;
  char cVar2;
  char cVar3;
  undefined4 uVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_38;
  undefined1 *puStack_34;
  undefined1 *puStack_30;
  undefined4 local_20;
  undefined4 local_1c;
  int local_18;
  int local_14;
  int local_10;
  int local_c;
  int local_8;
  
  local_20 = 0;
  local_1c = 0;
  puStack_30 = (undefined1 *)0x6543f1;
  FUN_004058b0(fexecstendpind_true);
  puStack_30 = (undefined1 *)0x6543f9;
  FUN_004058b0(fexecstendpind_false);
  puStack_34 = &LAB_0065467d;
  uStack_38 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_38;
  puStack_30 = &stack0xfffffffc;
  uVar4 = GetDMScriptRoot();
  iVar5 = FUN_00706090(uVar4,gohandle);
  if (iVar5 != 0) {
    local_14 = -1;
    local_8 = *(int *)(iVar5 + 0xa8);
    cVar2 = FUN_007c7eac(iVar5);
    if ((cVar2 != '\0') && (*(int *)(iVar5 + 0x170) == fcoltag_equal)) {
      cVar2 = FUN_006542cc(iVar5,local_8,0);
      if (cVar2 != '\0') {
        iVar7 = *(int *)(iVar5 + 0xac);
        if (iVar7 != 0) {
          iVar6 = FUN_008642f8(*(undefined4 *)(iVar7 + 0x18),fgrstackindtodecv,&stack0xfffffffc);
          FUN_00864350(*(undefined4 *)(iVar7 + 0x18),fgrstackindtodecv,iVar6 + -1);
        }
        *(int *)(iVar5 + 0x170) = fcoltagtoset;
        local_10 = FUN_00863c3c(*(undefined4 *)(*(int *)(*(int *)(iVar5 + 200) + 0x28) + 0x10),
                                fexecstendpind_false);
        if (local_10 != -1) {
          uVar4 = FUN_007c32ec(iVar5);
          FUN_00863934(uVar4,local_10);
        }
      }
    }
    iVar7 = FUN_007ce3c0(iVar5);
    iVar7 = iVar7 + -1;
    if (-1 < iVar7) {
      do {
        iVar6 = FUN_007ce3cc(iVar5,iVar7);
        local_18 = *(int *)(iVar6 + 0xa8);
        cVar2 = FUN_007c7eac(iVar6);
        if ((cVar2 != '\0') && (*(int *)(iVar6 + 0x170) == fcoltag_equal)) {
          if (local_8 != local_18) {
            cVar2 = FUN_0078eb78(local_8,local_18);
            if (cVar2 == '\0') goto LAB_0065464b;
          }
          cVar2 = FUN_007cc808(iVar6,iVar5);
          cVar3 = FUN_007d5d0c(*(undefined4 *)(iVar6 + 0xcc));
          if (cVar2 == cVar3) {
            cVar2 = FUN_006542cc(iVar6,local_18,iVar5);
            if (cVar2 != '\0') {
              local_c = *(int *)(iVar6 + 0xac);
              if (local_c != 0) {
                iVar8 = FUN_008642f8(*(undefined4 *)(local_c + 0x18),fgrstackindtodecv,
                                     &stack0xfffffffc);
                FUN_00864350(*(undefined4 *)(local_c + 0x18),fgrstackindtodecv,iVar8 + -1);
              }
              *(int *)(iVar6 + 0x170) = fcoltagtoset;
              cVar2 = FUN_007d1824(*(undefined4 *)(iVar6 + 0xcc));
              if (cVar2 == '\0') {
                FUN_00863e74(*(undefined4 *)(*(int *)(*(int *)(iVar6 + 200) + 0x28) + 0x10),local_10
                             ,&local_20);
                cVar2 = FUN_0040be30(local_20,fexecstendpind_false);
                if (cVar2 == '\0') {
                  local_10 = FUN_00863c3c(*(undefined4 *)
                                           (*(int *)(*(int *)(iVar6 + 200) + 0x28) + 0x10),
                                          fexecstendpind_false);
                  if (local_10 != -1) {
                    FUN_007ca4f8(iVar6,local_10);
                  }
                }
                else {
                  FUN_007ca4f8(iVar6,local_10);
                }
              }
              else {
                FUN_00863e74(*(undefined4 *)(*(int *)(*(int *)(iVar6 + 200) + 0x28) + 0x10),local_14
                             ,&local_1c);
                cVar2 = FUN_0040be30(local_1c,fexecstendpind_true);
                if (cVar2 == '\0') {
                  local_14 = FUN_00863c3c(*(undefined4 *)
                                           (*(int *)(*(int *)(iVar6 + 200) + 0x28) + 0x10),
                                          fexecstendpind_true);
                  if (local_14 != -1) {
                    FUN_007ca4f8(iVar6,local_14);
                  }
                }
                else {
                  FUN_007ca4f8(iVar6,local_14);
                }
              }
            }
          }
        }
LAB_0065464b:
        iVar7 = iVar7 + -1;
      } while (iVar7 != -1);
    }
  }
  puVar1 = puStack_30;
  *in_FS_OFFSET = uStack_38;
  puStack_30 = &LAB_00654684;
  puStack_34 = (undefined1 *)0x65466f;
  FUN_00405424(&local_20,2,puVar1);
  puStack_34 = (undefined1 *)0x65467c;
  FUN_00405424(&fexecstendpind_true,2);
  return;
}


// ====================================================================== //
// addr:      006ab83c
// name:      GenerateMapNeeded
// signature: DWS-native: procedure GenerateMapNeeded(const filename, zonename, presetname: String; const w, h, c, k0, k1, seasind, watind: Integer; const mapinffile, trigfile, sndvolfile, ambsndfile, inimachfile, inimachstate, guifile, guistate, lightname: String)
// body_size: 476
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, GetDMScriptRoot, _System_PackInt64
// ====================================================================== //


/* DWS-native: procedure GenerateMapNeeded(const filename, zonename, presetname: String; const w, h,
   c, k0, k1, seasind, watind: Integer; const mapinffile, trigfile, sndvolfile, ambsndfile,
   inimachfile, inimachstate, guifile, guistate, lightname: String) */

void __stdcall
GenerateMapNeeded(char *filename,char *zonename,char *presetname,int w,int h,int c,int k0,int k1,
                 int seasind,int watind,char *mapinffile,char *trigfile,char *sndvolfile,
                 char *ambsndfile,char *inimachfile,char *inimachstate,char *guifile,char *guistate,
                 char *lightname)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 extraout_EDX;
  
  iVar1 = GetDMScriptRoot();
  *(undefined1 *)(*(int *)(iVar1 + 0x4c) + 0xf1) = 1;
  iVar1 = GetDMScriptRoot();
  FUN_00405454(*(int *)(iVar1 + 0x4c) + 0xf4,filename);
  iVar1 = GetDMScriptRoot();
  FUN_00405454(*(int *)(iVar1 + 0x4c) + 0xf8,zonename);
  iVar1 = GetDMScriptRoot();
  FUN_00405454(*(int *)(iVar1 + 0x4c) + 0xfc,presetname);
  iVar1 = GetDMScriptRoot();
  *(int *)(*(int *)(iVar1 + 0x4c) + 0x100) = w;
  iVar1 = GetDMScriptRoot();
  *(int *)(*(int *)(iVar1 + 0x4c) + 0x104) = h;
  iVar1 = GetDMScriptRoot();
  *(int *)(*(int *)(iVar1 + 0x4c) + 0x108) = c;
  uVar2 = _System_PackInt64(k0,k1);
  iVar1 = GetDMScriptRoot();
  iVar1 = *(int *)(iVar1 + 0x4c);
  *(undefined4 *)(iVar1 + 0x110) = uVar2;
  *(undefined4 *)(iVar1 + 0x114) = extraout_EDX;
  iVar1 = GetDMScriptRoot();
  uVar2 = *(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x50) + 0x10);
  iVar1 = GetDMScriptRoot();
  *(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x118) = uVar2;
  iVar1 = GetDMScriptRoot();
  *(int *)(*(int *)(iVar1 + 0x4c) + 0x11c) = seasind;
  iVar1 = GetDMScriptRoot();
  *(int *)(*(int *)(iVar1 + 0x4c) + 0x120) = watind;
  iVar1 = GetDMScriptRoot();
  FUN_00405454(*(int *)(iVar1 + 0x4c) + 0x124,mapinffile);
  iVar1 = GetDMScriptRoot();
  FUN_00405454(*(int *)(iVar1 + 0x4c) + 0x128,trigfile);
  iVar1 = GetDMScriptRoot();
  FUN_00405454(*(int *)(iVar1 + 0x4c) + 300,sndvolfile);
  iVar1 = GetDMScriptRoot();
  FUN_00405454(*(int *)(iVar1 + 0x4c) + 0x130,ambsndfile);
  iVar1 = GetDMScriptRoot();
  FUN_00405454(*(int *)(iVar1 + 0x4c) + 0x134,inimachfile);
  iVar1 = GetDMScriptRoot();
  FUN_00405454(*(int *)(iVar1 + 0x4c) + 0x138,inimachstate);
  iVar1 = GetDMScriptRoot();
  FUN_00405454(*(int *)(iVar1 + 0x4c) + 0x13c,guifile);
  iVar1 = GetDMScriptRoot();
  FUN_00405454(*(int *)(iVar1 + 0x4c) + 0x140,guistate);
  iVar1 = GetDMScriptRoot();
  FUN_00405454(*(int *)(iVar1 + 0x4c) + 0x144,lightname);
  iVar1 = GetDMScriptRoot();
  FUN_00405400(*(int *)(iVar1 + 0x4c) + 0x148);
  iVar1 = GetDMScriptRoot();
  *(undefined1 *)(*(int *)(iVar1 + 0x4c) + 0x14c) = 1;
  iVar1 = GetDMScriptRoot();
  FUN_00405400(*(int *)(iVar1 + 0x4c) + 0x150);
  return;
}


// ====================================================================== //
// addr:      006aba18
// name:      GenerateMapNeededExt
// signature: DWS-native: procedure GenerateMapNeededExt(const filename, zonename, presetname: String; const w,h,c,k0,k1,setind,seasind,watind: Integer; const mapinffile, trigfile, sndvolfile, ambsndfile, inimachfile, inimachstate, guifile, guistate, lightname, casttype: String)
// body_size: 463
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, GetDMScriptRoot, _System_PackInt64
// ====================================================================== //


/* DWS-native: procedure GenerateMapNeededExt(const filename, zonename, presetname: String; const
   w,h,c,k0,k1,setind,seasind,watind: Integer; const mapinffile, trigfile, sndvolfile, ambsndfile,
   inimachfile, inimachstate, guifile, guistate, lightname, casttype: String) */

void __stdcall
GenerateMapNeededExt
          (char *filename,char *zonename,char *presetname,int w,int h,int c,int k0,int k1,int setind
          ,int seasind,int watind,char *mapinffile,char *trigfile,char *sndvolfile,char *ambsndfile,
          char *inimachfile,char *inimachstate,char *guifile,char *guistate,char *lightname,
          char *casttype)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 extraout_EDX;
  
  iVar1 = GetDMScriptRoot();
  *(undefined1 *)(*(int *)(iVar1 + 0x4c) + 0xf1) = 1;
  iVar1 = GetDMScriptRoot();
  FUN_00405454(*(int *)(iVar1 + 0x4c) + 0xf4,filename);
  iVar1 = GetDMScriptRoot();
  FUN_00405454(*(int *)(iVar1 + 0x4c) + 0xf8,zonename);
  iVar1 = GetDMScriptRoot();
  FUN_00405454(*(int *)(iVar1 + 0x4c) + 0xfc,presetname);
  iVar1 = GetDMScriptRoot();
  *(int *)(*(int *)(iVar1 + 0x4c) + 0x100) = w;
  iVar1 = GetDMScriptRoot();
  *(int *)(*(int *)(iVar1 + 0x4c) + 0x104) = h;
  iVar1 = GetDMScriptRoot();
  *(int *)(*(int *)(iVar1 + 0x4c) + 0x108) = c;
  uVar2 = _System_PackInt64(k0,k1);
  iVar1 = GetDMScriptRoot();
  iVar1 = *(int *)(iVar1 + 0x4c);
  *(undefined4 *)(iVar1 + 0x110) = uVar2;
  *(undefined4 *)(iVar1 + 0x114) = extraout_EDX;
  iVar1 = GetDMScriptRoot();
  *(int *)(*(int *)(iVar1 + 0x4c) + 0x118) = setind;
  iVar1 = GetDMScriptRoot();
  *(int *)(*(int *)(iVar1 + 0x4c) + 0x11c) = seasind;
  iVar1 = GetDMScriptRoot();
  *(int *)(*(int *)(iVar1 + 0x4c) + 0x120) = watind;
  iVar1 = GetDMScriptRoot();
  FUN_00405454(*(int *)(iVar1 + 0x4c) + 0x124,mapinffile);
  iVar1 = GetDMScriptRoot();
  FUN_00405454(*(int *)(iVar1 + 0x4c) + 0x128,trigfile);
  iVar1 = GetDMScriptRoot();
  FUN_00405454(*(int *)(iVar1 + 0x4c) + 300,sndvolfile);
  iVar1 = GetDMScriptRoot();
  FUN_00405454(*(int *)(iVar1 + 0x4c) + 0x130,ambsndfile);
  iVar1 = GetDMScriptRoot();
  FUN_00405454(*(int *)(iVar1 + 0x4c) + 0x134,inimachfile);
  iVar1 = GetDMScriptRoot();
  FUN_00405454(*(int *)(iVar1 + 0x4c) + 0x138,inimachstate);
  iVar1 = GetDMScriptRoot();
  FUN_00405454(*(int *)(iVar1 + 0x4c) + 0x13c,guifile);
  iVar1 = GetDMScriptRoot();
  FUN_00405454(*(int *)(iVar1 + 0x4c) + 0x140,guistate);
  iVar1 = GetDMScriptRoot();
  FUN_00405454(*(int *)(iVar1 + 0x4c) + 0x144,lightname);
  iVar1 = GetDMScriptRoot();
  FUN_00405454(*(int *)(iVar1 + 0x4c) + 0x148,casttype);
  iVar1 = GetDMScriptRoot();
  *(undefined1 *)(*(int *)(iVar1 + 0x4c) + 0x14c) = 1;
  iVar1 = GetDMScriptRoot();
  FUN_00405400(*(int *)(iVar1 + 0x4c) + 0x150);
  return;
}


// ====================================================================== //
// addr:      006abbe8
// name:      GenerateMapNeededExtBorder
// signature: DWS-native: procedure GenerateMapNeededExtBorder(filename,zonename,presetname:String;w,h,c,k0,k1,setind,seasind,watind:Integer;mapinffile,trigfile,sndvolfile,ambsndfile,inimachfile,inimachstate,guifile,guistate,lightname,casttype,poststate:String; border: Boolean)
// body_size: 468
// callers (0): (none)
// callees (3): FUN_00405454, GetDMScriptRoot, _System_PackInt64
// ====================================================================== //


/* DWS-native: procedure
   GenerateMapNeededExtBorder(filename,zonename,presetname:String;w,h,c,k0,k1,setind,seasind,watind:Integer;mapinffile,trigfile,sndvolfile,ambsndfile,inimachfile,inimachstate,guifile,guistate,lightname,casttype,poststate:String;
   border: Boolean) */

void __stdcall
GenerateMapNeededExtBorder
          (char *filename,char *zonename,char *presetname,int w,int h,int c,int k0,int k1,int setind
          ,int seasind,int watind,char *mapinffile,char *trigfile,char *sndvolfile,char *ambsndfile,
          char *inimachfile,char *inimachstate,char *guifile,char *guistate,char *lightname,
          char *casttype,char *poststate,bool border)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 extraout_EDX;
  
  iVar1 = GetDMScriptRoot();
  *(undefined1 *)(*(int *)(iVar1 + 0x4c) + 0xf1) = 1;
  iVar1 = GetDMScriptRoot();
  FUN_00405454(*(int *)(iVar1 + 0x4c) + 0xf4,filename);
  iVar1 = GetDMScriptRoot();
  FUN_00405454(*(int *)(iVar1 + 0x4c) + 0xf8,zonename);
  iVar1 = GetDMScriptRoot();
  FUN_00405454(*(int *)(iVar1 + 0x4c) + 0xfc,presetname);
  iVar1 = GetDMScriptRoot();
  *(int *)(*(int *)(iVar1 + 0x4c) + 0x100) = w;
  iVar1 = GetDMScriptRoot();
  *(int *)(*(int *)(iVar1 + 0x4c) + 0x104) = h;
  iVar1 = GetDMScriptRoot();
  *(int *)(*(int *)(iVar1 + 0x4c) + 0x108) = c;
  uVar2 = _System_PackInt64(k0,k1);
  iVar1 = GetDMScriptRoot();
  iVar1 = *(int *)(iVar1 + 0x4c);
  *(undefined4 *)(iVar1 + 0x110) = uVar2;
  *(undefined4 *)(iVar1 + 0x114) = extraout_EDX;
  iVar1 = GetDMScriptRoot();
  *(int *)(*(int *)(iVar1 + 0x4c) + 0x118) = setind;
  iVar1 = GetDMScriptRoot();
  *(int *)(*(int *)(iVar1 + 0x4c) + 0x11c) = seasind;
  iVar1 = GetDMScriptRoot();
  *(int *)(*(int *)(iVar1 + 0x4c) + 0x120) = watind;
  iVar1 = GetDMScriptRoot();
  FUN_00405454(*(int *)(iVar1 + 0x4c) + 0x124,mapinffile);
  iVar1 = GetDMScriptRoot();
  FUN_00405454(*(int *)(iVar1 + 0x4c) + 0x128,trigfile);
  iVar1 = GetDMScriptRoot();
  FUN_00405454(*(int *)(iVar1 + 0x4c) + 300,sndvolfile);
  iVar1 = GetDMScriptRoot();
  FUN_00405454(*(int *)(iVar1 + 0x4c) + 0x130,ambsndfile);
  iVar1 = GetDMScriptRoot();
  FUN_00405454(*(int *)(iVar1 + 0x4c) + 0x134,inimachfile);
  iVar1 = GetDMScriptRoot();
  FUN_00405454(*(int *)(iVar1 + 0x4c) + 0x138,inimachstate);
  iVar1 = GetDMScriptRoot();
  FUN_00405454(*(int *)(iVar1 + 0x4c) + 0x13c,guifile);
  iVar1 = GetDMScriptRoot();
  FUN_00405454(*(int *)(iVar1 + 0x4c) + 0x140,guistate);
  iVar1 = GetDMScriptRoot();
  FUN_00405454(*(int *)(iVar1 + 0x4c) + 0x144,lightname);
  iVar1 = GetDMScriptRoot();
  FUN_00405454(*(int *)(iVar1 + 0x4c) + 0x148,casttype);
  iVar1 = GetDMScriptRoot();
  *(bool *)(*(int *)(iVar1 + 0x4c) + 0x14c) = border;
  iVar1 = GetDMScriptRoot();
  FUN_00405454(*(int *)(iVar1 + 0x4c) + 0x150,poststate);
  return;
}


// ====================================================================== //
// addr:      006ac244
// name:      GenerateMapRandKey
// signature: DWS-native: procedure GenerateMapRandKey(var randkey0: Integer; var randkey1: Integer)
// body_size: 31
// callers (0): (none)
// callees (2): FUN_00403a0c, _System_UnpackInt64
// ====================================================================== //


/* DWS-native: procedure GenerateMapRandKey(var randkey0: Integer; var randkey1: Integer) */

void __stdcall GenerateMapRandKey(int *randkey0,int *randkey1)

{
  int in_lo;
  int _unused_ecx;
  
  in_lo = FUN_00403a0c(0x7fffffff);
  _System_UnpackInt64(randkey0,randkey1,_unused_ecx,in_lo,in_lo >> 0x1f);
  return;
}


// ====================================================================== //
// addr:      006bbee0
// name:      GetAbsSoundManagerListenerAsObject
// signature: DWS-native: function GetAbsSoundManagerListenerAsObject : Boolean
// body_size: 43
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetAbsSoundManagerListenerAsObject : Boolean */

bool __stdcall GetAbsSoundManagerListenerAsObject(void)

{
  int iVar1;
  int iVar2;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = *(int *)(*(int *)(iVar1 + 0xc0) + 0x58);
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_007101f0(*(undefined4 *)(iVar2 + 0x4c));
  return iVar1 == iVar2;
}


// ====================================================================== //
// addr:      0068b018
// name:      GetActiveTrackNodeListIndex
// signature: DWS-native: function GetActiveTrackNodeListIndex : Integer
// body_size: 21
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetActiveTrackNodeListIndex : Integer */

int __stdcall GetActiveTrackNodeListIndex(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return *(int *)(*(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x5c) + 0x1c);
}


// ====================================================================== //
// addr:      0060e924
// name:      GetAngleToPosition
// signature: DWS-native: function GetAngleToPosition(const x, y, z, tx, ty, tz, nulldirx, nulldiry, nulldirz: Float): Float
// body_size: 189
// callers (0): (none)
// callees (7): FUN_004a2144, FUN_004a2504, FUN_004a2a60, FUN_004a3308, FUN_004a3528, FUN_004a6520, FUN_004a67b8
// ====================================================================== //


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* DWS-native: function GetAngleToPosition(const x, y, z, tx, ty, tz, nulldirx, nulldiry, nulldirz:
   Float): Float */

float __stdcall
GetAngleToPosition(float x,float y,float z,float tx,float ty,float tz,float nulldirx,float nulldiry,
                  float nulldirz)

{
  float fVar1;
  undefined4 in_ECX;
  undefined4 in_EDX;
  float10 in_ST1;
  undefined4 local_44;
  float local_40;
  undefined4 local_3c;
  undefined1 local_38 [12];
  undefined4 local_2c;
  float local_28;
  undefined4 local_24;
  undefined1 local_20 [12];
  undefined1 local_14 [12];
  float local_8;
  
  FUN_004a2144(local_38,in_EDX,in_ECX,nulldirz,nulldiry,nulldirx);
  FUN_004a2144(local_14);
  FUN_004a2144(local_20);
  FUN_004a2504(local_20,local_14,&local_2c);
  FUN_004a3308(&local_2c,&local_44);
  local_2c = local_44;
  local_28 = local_40;
  local_24 = local_3c;
  FUN_004a3528(local_38,&local_2c);
  FUN_004a67b8();
  local_8 = (float)in_ST1;
  FUN_004a2a60(local_38,&local_2c,&local_44);
  if (local_40 < 0.0) {
    local_8 = (float)(_DAT_0060e9e8 - (float10)local_8);
  }
  fVar1 = (float)FUN_004a6520();
  return fVar1;
}


// ====================================================================== //
// addr:      0066223c
// name:      GetAngleViaDirectionByHandle
// signature: DWS-native: function GetAngleViaDirectionByHandle(grhandle: Integer): Float
// body_size: 45
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b45d0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetAngleViaDirectionByHandle(grhandle: Integer): Float */

float __stdcall GetAngleViaDirectionByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = (float)FUN_007b45d0();
  }
  return fVar3;
}


// ====================================================================== //
// addr:      006afcd8
// name:      GetAntiAliasing
// signature: DWS-native: function GetAntiAliasing: String
// body_size: 72
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00717998, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetAntiAliasing: String */

char * __stdcall GetAntiAliasing(void)

{
  int iVar1;
  uint uVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) == 0) {
    pcVar3 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)PTR_PTR_008fbbdc);
  }
  else {
    iVar1 = GetDMScriptRoot();
    uVar2 = FUN_00717998(*(undefined4 *)(iVar1 + 0x4c));
    pcVar3 = (char *)FUN_00405454(in_stack_00000004,
                                  *(undefined4 *)(PTR_PTR_008fbbdc + (uVar2 & 0x7f) * 4));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006b8730
// name:      GetAppParamCom
// signature: DWS-native: function GetAppParamCom(cmd: String; first: Integer): Integer
// body_size: 73
// callers (0): (none)
// callees (3): FUN_00405400, FUN_004058b0, FUN_0089b520
// ====================================================================== //


/* DWS-native: function GetAppParamCom(cmd: String; first: Integer): Integer */

int __stdcall GetAppParamCom(char *cmd,int first)

{
  undefined1 *puVar1;
  int iVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  iVar2 = first;
  puStack_c = (undefined1 *)0x6b873f;
  FUN_004058b0(cmd);
  puStack_10 = &LAB_006b8779;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  if (iVar2 < 1) {
    iVar2 = 1;
  }
  puStack_c = &stack0xfffffffc;
  FUN_0089b520(cmd,iVar2);
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006b8780;
  puStack_10 = (undefined1 *)0x6b8778;
  iVar2 = FUN_00405400(&cmd,uStack_14,puVar1);
  return iVar2;
}


// ====================================================================== //
// addr:      006b87ac
// name:      GetAppParamDef
// signature: DWS-native: function GetAppParamDef(cmd, def: String): String
// body_size: 74
// callers (0): (none)
// callees (3): FUN_00405424, FUN_004058b0, FUN_0089b5fc
// ====================================================================== //


/* DWS-native: function GetAppParamDef(cmd, def: String): String */

char * __stdcall GetAppParamDef(char *cmd,char *def)

{
  undefined1 *puVar1;
  char *pcVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 in_stack_0000000c;
  undefined4 uStack_10;
  undefined1 *puStack_c;
  undefined1 *puStack_8;
  
  puStack_8 = (undefined1 *)0x6b87b7;
  FUN_004058b0(def);
  puStack_8 = (undefined1 *)0x6b87bf;
  FUN_004058b0(in_stack_0000000c);
  puStack_c = &LAB_006b87f6;
  uStack_10 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_10;
  puStack_8 = &stack0xfffffffc;
  FUN_0089b5fc(def,in_stack_0000000c,cmd);
  puVar1 = puStack_8;
  *in_FS_OFFSET = uStack_10;
  puStack_8 = &LAB_006b87fd;
  puStack_c = (undefined1 *)0x6b87f5;
  pcVar2 = (char *)FUN_00405424(&def,2,puVar1);
  return pcVar2;
}


// ====================================================================== //
// addr:      006b8728
// name:      GetAppParamExist
// signature: DWS-native: function GetAppParamExist: Boolean
// body_size: 6
// callers (0): (none)
// callees (1): FUN_0089b514
// ====================================================================== //


/* DWS-native: function GetAppParamExist: Boolean */

bool __stdcall GetAppParamExist(void)

{
  bool bVar1;
  
  bVar1 = (bool)FUN_0089b514();
  return bVar1;
}


// ====================================================================== //
// addr:      006b8788
// name:      GetAppParamVal
// signature: DWS-native: function GetAppParamVal(ind: Integer; offset: Integer): String
// body_size: 35
// callers (0): (none)
// callees (1): FUN_0089b5e4
// ====================================================================== //


/* DWS-native: function GetAppParamVal(ind: Integer; offset: Integer): String */

char * __stdcall GetAppParamVal(int ind,int offset)

{
  char *pcVar1;
  int in_stack_0000000c;
  
  if (in_stack_0000000c < 1) {
    in_stack_0000000c = 1;
  }
  pcVar1 = (char *)FUN_0089b5e4(offset,in_stack_0000000c,ind);
  return pcVar1;
}


// ====================================================================== //
// addr:      006b4734
// name:      GetAppSaveDirectoryPath
// signature: DWS-native: function GetAppSaveDirectoryPath: String
// body_size: 15
// callers (0): (none)
// callees (1): FUN_00891ee0
// ====================================================================== //


/* DWS-native: function GetAppSaveDirectoryPath: String */

char * __stdcall GetAppSaveDirectoryPath(void)

{
  char *pcVar1;
  undefined4 in_stack_00000004;
  
  pcVar1 = (char *)FUN_00891ee0(in_stack_00000004);
  return pcVar1;
}


// ====================================================================== //
// addr:      0061121c
// name:      GetApplicationFileName
// signature: DWS-native: function GetApplicationFileName: string
// body_size: 22
// callers (0): (none)
// callees (1): FUN_0047cf44
// ====================================================================== //


/* DWS-native: function GetApplicationFileName: string */

char * __stdcall GetApplicationFileName(void)

{
  char *pcVar1;
  undefined4 in_stack_00000004;
  
  pcVar1 = (char *)FUN_0047cf44(*(undefined4 *)PTR_DAT_008fc6ac,in_stack_00000004);
  return pcVar1;
}


// ====================================================================== //
// addr:      006a9fc8
// name:      GetArrowAngle
// signature: DWS-native: function GetArrowAngle(startpositionx: Float; startpositiony: Float; startpositionz: Float; targetcoordsx: Float; targetcoordsy: Float; targetcoordsz: Float; speed: Float): Float
// body_size: 75
// callers (0): (none)
// callees (1): FUN_00847314
// ====================================================================== //


/* DWS-native: function GetArrowAngle(startpositionx: Float; startpositiony: Float; startpositionz:
   Float; targetcoordsx: Float; targetcoordsy: Float; targetcoordsz: Float; speed: Float): Float */

float __stdcall
GetArrowAngle(float startpositionx,float startpositiony,float startpositionz,float targetcoordsx,
             float targetcoordsy,float targetcoordsz,float speed)

{
  undefined4 in_ECX;
  float10 in_ST0;
  float local_24;
  float local_20;
  float local_1c;
  float local_18;
  float local_14;
  float local_10;
  
  local_18 = startpositionx;
  local_14 = startpositiony;
  local_10 = startpositionz;
  local_24 = targetcoordsx;
  local_20 = targetcoordsy;
  local_1c = targetcoordsz;
  FUN_00847314(&local_18,&local_24,in_ECX,speed);
  return (float)in_ST0;
}


// ====================================================================== //
// addr:      006aeac0
// name:      GetAvailableResolutionsToActiveParser
// signature: DWS-native: function GetAvailableResolutionsToActiveParser(awide: Boolean; aminwidth, aminheight: Integer): Boolean
// body_size: 595
// callers (0): (none)
// callees (9): FUN_0047a1c4, FUN_0047a1d0, FUN_0057a700, FUN_00895430, FUN_00895878, FUN_00896e90, FUN_008970b0, FUN_008971c4, ... +1 more
// ====================================================================== //


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* DWS-native: function GetAvailableResolutionsToActiveParser(awide: Boolean; aminwidth, aminheight:
   Integer): Boolean */

bool __stdcall GetAvailableResolutionsToActiveParser(bool awide,int aminwidth,int aminheight)

{
  undefined *puVar1;
  int iVar2;
  int iVar3;
  undefined4 uVar4;
  uint uVar5;
  bool bVar6;
  int local_8;
  
  puVar1 = PTR_DAT_008fba08;
  bVar6 = false;
  iVar2 = GetDMScriptRoot();
  if (*(int *)(iVar2 + 0x74) != 0) {
    iVar2 = GetDMScriptRoot();
    FUN_00895878(*(undefined4 *)(iVar2 + 0x74));
    FUN_0057a700();
    local_8 = *(int *)PTR_DAT_008fbbfc + -1;
    if (0 < local_8) {
      iVar2 = 1;
      do {
        if (((*(char *)(*(int *)puVar1 + 4 + iVar2 * 10) == ' ') &&
            (aminwidth <= (int)(uint)*(ushort *)(*(int *)puVar1 + iVar2 * 10))) &&
           (aminheight <= (int)(uint)*(ushort *)(*(int *)puVar1 + 2 + iVar2 * 10))) {
          if (awide) {
            if ((ABS((float10)*(ushort *)(*(int *)puVar1 + iVar2 * 10) /
                     (float10)*(ushort *)(*(int *)puVar1 + 2 + iVar2 * 10) - _DAT_006aed14) <=
                 _DAT_006aed20) ||
               (ABS((float10)*(ushort *)(*(int *)puVar1 + iVar2 * 10) /
                    (float10)*(ushort *)(*(int *)puVar1 + 2 + iVar2 * 10) - _DAT_006aed2c) <=
                _DAT_006aed20)) {
LAB_006aec2b:
              iVar3 = GetDMScriptRoot();
              uVar4 = FUN_00895430(*(undefined4 *)(iVar3 + 0x74),&DAT_006aed40);
              FUN_008970b0(uVar4,"index",iVar2);
              FUN_008970b0(uVar4,"Width",*(undefined2 *)(*(int *)puVar1 + iVar2 * 10));
              FUN_008970b0(uVar4,"Height",*(undefined2 *)(*(int *)puVar1 + 2 + iVar2 * 10));
              FUN_008970b0(uVar4,"ColorDepth",*(undefined1 *)(*(int *)puVar1 + 4 + iVar2 * 10));
              FUN_008970b0(uVar4,"MaxFrequency",*(undefined1 *)(*(int *)puVar1 + 5 + iVar2 * 10));
              FUN_008971c4(uVar4,"Description",*(undefined4 *)(*(int *)puVar1 + 6 + iVar2 * 10));
              uVar5 = FUN_0047a1d0(*(undefined4 *)PTR_DAT_008fcd5c);
              if (uVar5 == *(ushort *)(*(int *)puVar1 + iVar2 * 10)) {
                uVar5 = FUN_0047a1c4(*(undefined4 *)PTR_DAT_008fcd5c);
                if (uVar5 == *(ushort *)(*(int *)puVar1 + 2 + iVar2 * 10)) {
                  FUN_00896e90(uVar4,"Default",CONCAT31((int3)((uint)*(int *)puVar1 >> 8),1));
                }
              }
            }
          }
          else if ((_DAT_006aed20 <=
                    ABS((float10)*(ushort *)(*(int *)puVar1 + iVar2 * 10) /
                        (float10)*(ushort *)(*(int *)puVar1 + 2 + iVar2 * 10) - _DAT_006aed14)) &&
                  (_DAT_006aed20 <=
                   ABS((float10)*(ushort *)(*(int *)puVar1 + iVar2 * 10) /
                       (float10)*(ushort *)(*(int *)puVar1 + 2 + iVar2 * 10) - _DAT_006aed2c)))
          goto LAB_006aec2b;
        }
        iVar2 = iVar2 + 1;
        local_8 = local_8 + -1;
      } while (local_8 != 0);
    }
    bVar6 = true;
  }
  return bVar6;
}


// ====================================================================== //
// addr:      006dd5a0
// name:      GetBehavioursCanAdd
// signature: DWS-native: function GetBehavioursCanAdd(objhnd: Integer; const classname: String): Boolean
// body_size: 74
// callers (0): (none)
// callees (4): FUN_004c4254, FUN_004cc3e4, FUN_006d890c, thunk_FUN_004047b0
// ====================================================================== //


/* DWS-native: function GetBehavioursCanAdd(objhnd: Integer; const classname: String): Boolean */

bool __stdcall GetBehavioursCanAdd(int objhnd,char *classname)

{
  char cVar1;
  undefined1 uVar2;
  int iVar3;
  int iVar4;
  int *piVar5;
  
  iVar3 = FUN_004c4254(classname);
  iVar4 = FUN_006d890c(objhnd);
  if (((iVar4 != 0) && (iVar3 != 0)) &&
     (cVar1 = thunk_FUN_004047b0(iVar3,&PTR_FUN_004c66f8), cVar1 != '\0')) {
    piVar5 = (int *)FUN_004cc3e4(iVar4);
    uVar2 = (**(code **)(*piVar5 + 0x18))(piVar5,iVar3);
    return (bool)uVar2;
  }
  return false;
}


// ====================================================================== //
// addr:      00603a6c
// name:      GetBlendToLightPattern
// signature: DWS-native: function GetBlendToLightPattern : String
// body_size: 56
// callers (0): (none)
// callees (3): FUN_00405400, FUN_007eb6a4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetBlendToLightPattern : String */

char * __stdcall GetBlendToLightPattern(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) == 0) {
    pcVar2 = (char *)FUN_00405400(in_stack_00000004);
  }
  else {
    iVar1 = GetDMScriptRoot();
    pcVar2 = (char *)FUN_007eb6a4(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x188),
                                  in_stack_00000004);
  }
  return pcVar2;
}


// ====================================================================== //
// addr:      00603a1c
// name:      GetBlendToLightPatternInterval
// signature: DWS-native: function GetBlendToLightPatternInterval : Integer
// body_size: 35
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetBlendToLightPatternInterval : Integer */

int __stdcall GetBlendToLightPatternInterval(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    return *(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x188) + 0x24);
  }
  return 0;
}


// ====================================================================== //
// addr:      006c3330
// name:      GetBoolValueByIndex
// signature: DWS-native: function GetBoolValueByIndex(index: Integer): Boolean
// body_size: 23
// callers (0): (none)
// callees (2): FUN_008643a8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetBoolValueByIndex(index: Integer): Boolean */

bool __stdcall GetBoolValueByIndex(int index)

{
  undefined1 uVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  uVar1 = FUN_008643a8(*(undefined4 *)(iVar2 + 0x50),index);
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006c3254
// name:      GetBoolValueByName
// signature: DWS-native: function GetBoolValueByName(const name: String): Boolean
// body_size: 23
// callers (0): (none)
// callees (2): FUN_0086414c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetBoolValueByName(const name: String): Boolean */

bool __stdcall GetBoolValueByName(char *name)

{
  undefined1 uVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  uVar1 = FUN_0086414c(*(undefined4 *)(iVar2 + 0x50),name);
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      0060eadc
// name:      GetBuildVersion
// signature: DWS-native: function GetBuildVersion: String
// body_size: 29
// callers (0): (none)
// callees (2): FUN_00405454, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetBuildVersion: String */

char * __stdcall GetBuildVersion(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x19c));
  return pcVar2;
}


// ====================================================================== //
// addr:      00698b8c
// name:      GetCastlePlayerBounds
// signature: DWS-native: procedure GetCastlePlayerBounds(plhandle: Integer; var minx, maxx, miny, maxy: Float)
// body_size: 600
// callers (0): (none)
// callees (8): FUN_0040580c, FUN_00425ddc, FUN_004ca7dc, FUN_00706180, FUN_00749cec, FUN_0074a2b8, FUN_0078e3f4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetCastlePlayerBounds(plhandle: Integer; var minx, maxx, miny, maxy: Float)
    */

void __stdcall GetCastlePlayerBounds(int plhandle,float *minx,float maxx,float miny,float maxy)

{
  bool bVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  undefined1 uVar7;
  float10 in_ST0;
  float10 in_ST1;
  float10 in_ST2;
  float10 in_ST3;
  float10 in_ST4;
  float10 in_ST5;
  float10 in_ST6;
  float10 in_ST7;
  undefined4 local_14;
  undefined4 local_10;
  undefined4 local_c;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706180(uVar2,plhandle);
  bVar1 = false;
  if (iVar3 != 0) {
    *minx = 3.4e+38;
    *(undefined4 *)maxx = 0xff7fc99e;
    *(undefined4 *)miny = 0x7f7fc99e;
    *(undefined4 *)maxy = 0xff7fc99e;
    iVar4 = GetDMScriptRoot();
    local_14 = FUN_00425ddc(*(undefined4 *)(*(int *)(*(int *)(iVar4 + 0x4c) + 0x168) + 0x30));
    if (-1 < local_14 + -1) {
      uVar7 = local_14 == 0;
      local_c = 0;
      do {
        iVar4 = GetDMScriptRoot();
        iVar4 = FUN_0074a2b8(*(undefined4 *)(*(int *)(*(int *)(iVar4 + 0x4c) + 0x168) + 0x30),
                             local_c);
        FUN_0040580c(*(undefined4 *)(iVar4 + 0x14),*(undefined4 *)(iVar3 + 0xc));
        if ((bool)uVar7) {
          iVar4 = GetDMScriptRoot();
          iVar4 = FUN_0074a2b8(*(undefined4 *)(*(int *)(*(int *)(iVar4 + 0x4c) + 0x168) + 0x30),
                               local_c);
          uVar2 = *(undefined4 *)(iVar4 + 0x1c);
          iVar4 = FUN_00425ddc(uVar2);
          if (iVar4 < 1) {
            local_10 = 0.0;
          }
          else {
            iVar4 = FUN_00749cec(uVar2,0);
            FUN_0078e3f4(iVar3,*(undefined4 *)(iVar4 + 0x2c));
            FUN_004ca7dc();
            local_10 = (float)in_ST0;
            in_ST0 = in_ST1;
            in_ST1 = in_ST2;
            in_ST2 = in_ST3;
            in_ST3 = in_ST4;
            in_ST4 = in_ST5;
            in_ST5 = in_ST6;
            in_ST6 = in_ST7;
          }
          iVar4 = FUN_00425ddc(uVar2);
          if (-1 < iVar4 + -1) {
            iVar6 = 0;
            do {
              iVar5 = FUN_00749cec(uVar2,iVar6);
              if (*(float *)(iVar5 + 0x54) < *minx) {
                iVar5 = FUN_00749cec(uVar2,iVar6);
                *minx = *(float *)(iVar5 + 0x54);
              }
              iVar5 = FUN_00749cec(uVar2,iVar6);
              if (*(float *)maxx < *(float *)(iVar5 + 0x54)) {
                iVar5 = FUN_00749cec(uVar2,iVar6);
                *(undefined4 *)maxx = *(undefined4 *)(iVar5 + 0x54);
              }
              iVar5 = FUN_00749cec(uVar2,iVar6);
              if (*(float *)(iVar5 + 0x5c) < *(float *)miny) {
                iVar5 = FUN_00749cec(uVar2,iVar6);
                *(undefined4 *)miny = *(undefined4 *)(iVar5 + 0x5c);
              }
              iVar5 = FUN_00749cec(uVar2,iVar6);
              if (*(float *)maxy < *(float *)(iVar5 + 0x5c)) {
                iVar5 = FUN_00749cec(uVar2,iVar6);
                *(undefined4 *)maxy = *(undefined4 *)(iVar5 + 0x5c);
              }
              iVar6 = iVar6 + 1;
              iVar4 = iVar4 + -1;
            } while (iVar4 != 0);
          }
          *minx = *minx - local_10;
          *(float *)maxx = *(float *)maxx + local_10;
          *(float *)miny = *(float *)miny - local_10;
          *(float *)maxy = *(float *)maxy + local_10;
          bVar1 = true;
          in_ST7 = in_ST6;
        }
        local_c = local_c + 1;
        local_14 = local_14 + -1;
        uVar7 = local_14 == 0;
      } while (!(bool)uVar7);
    }
  }
  if (!bVar1) {
    iVar3 = GetDMScriptRoot();
    iVar3 = *(int *)(*(int *)(iVar3 + 0x4c) + 0x5c);
    iVar4 = *(int *)(iVar3 + 8);
    *minx = (float)-iVar4 / 2.0;
    *(float *)maxx = (float)iVar4 / 2.0;
    iVar3 = *(int *)(iVar3 + 0xc);
    *(float *)miny = (float)-iVar3 / 2.0;
    *(float *)maxy = (float)iVar3 / 2.0;
  }
  return;
}


// ====================================================================== //
// addr:      00698de8
// name:      GetCastlePlayerOuterBarbakanHandle
// signature: DWS-native: function GetCastlePlayerOuterBarbakanHandle(plhandle: Integer): Integer
// body_size: 1199
// callers (0): (none)
// callees (20): FUN_0040580c, FUN_00425ddc, FUN_004a215c, FUN_004a2188, FUN_004a2338, FUN_004a2504, FUN_004a328c, FUN_004a359c, ... +12 more
// ====================================================================== //


/* DWS-native: function GetCastlePlayerOuterBarbakanHandle(plhandle: Integer): Integer */

int __stdcall GetCastlePlayerOuterBarbakanHandle(int plhandle)

{
  bool bVar1;
  float10 fVar2;
  char cVar3;
  undefined4 uVar4;
  int iVar5;
  int iVar6;
  uint uVar7;
  undefined4 *puVar8;
  int iVar9;
  undefined1 uVar10;
  float10 in_ST0;
  float10 fVar11;
  float10 in_ST1;
  float10 in_ST2;
  float10 in_ST3;
  float10 in_ST4;
  float10 in_ST5;
  float10 in_ST6;
  float10 fVar12;
  undefined1 local_c8 [16];
  undefined1 local_b8 [12];
  float local_ac;
  float local_a8;
  undefined4 local_a4 [3];
  undefined1 local_98 [12];
  undefined1 local_8c [12];
  undefined1 local_80 [12];
  undefined1 local_74 [12];
  float local_68 [2];
  float local_60;
  undefined4 local_5c;
  undefined4 local_58;
  undefined4 local_54;
  undefined4 local_50;
  undefined4 local_4c;
  undefined4 local_48;
  undefined1 local_44 [4];
  undefined4 local_40;
  int local_38;
  int local_34;
  undefined4 local_30;
  int local_2c;
  char local_25;
  float local_24;
  float local_20;
  float local_1c;
  float local_18;
  int local_14;
  int local_10;
  int local_c;
  int local_8;
  
  uVar4 = GetDMScriptRoot();
  local_c = FUN_00706180(uVar4,plhandle);
  local_8 = 0;
  if (local_c != 0) {
    iVar5 = GetDMScriptRoot();
    iVar5 = *(int *)(*(int *)(iVar5 + 0x4c) + 0x5c);
    local_a8 = (float)-*(int *)(iVar5 + 8);
    local_ac = (float)-*(int *)(iVar5 + 0xc);
    FUN_004a2188(local_a4);
    local_a8 = (float)-*(int *)(iVar5 + 8);
    FUN_004a2188(local_98);
    FUN_004a2188(local_8c);
    local_a8 = (float)-*(int *)(iVar5 + 0xc);
    fVar12 = in_ST6;
    FUN_004a2188(local_80);
    local_24 = -1.0;
    iVar5 = GetDMScriptRoot();
    local_2c = FUN_00425ddc(*(undefined4 *)(*(int *)(*(int *)(iVar5 + 0x4c) + 0x168) + 0x30));
    if (-1 < local_2c + -1) {
      uVar10 = local_2c == 0;
      local_10 = 0;
      do {
        iVar5 = GetDMScriptRoot();
        iVar5 = FUN_0074a2b8(*(undefined4 *)(*(int *)(*(int *)(iVar5 + 0x4c) + 0x168) + 0x30),
                             local_10);
        FUN_0040580c(*(undefined4 *)(iVar5 + 0x14),*(undefined4 *)(local_c + 0xc));
        if ((bool)uVar10) {
          iVar5 = GetDMScriptRoot();
          iVar5 = FUN_0074a2b8(*(undefined4 *)(*(int *)(*(int *)(iVar5 + 0x4c) + 0x168) + 0x30),
                               local_10);
          local_30 = *(undefined4 *)(iVar5 + 0x1c);
          iVar5 = FUN_00425ddc(local_30);
          if (-1 < iVar5 + -1) {
            local_14 = 0;
            local_34 = iVar5;
            do {
              iVar5 = FUN_00749cec(local_30,local_14);
              if (*(char *)(iVar5 + 0x30) == '\x02') {
                local_25 = '\0';
                iVar5 = FUN_00749cec(local_30,local_14);
                iVar6 = FUN_0078e3f4(local_c,*(undefined4 *)(iVar5 + 0x2c));
                iVar5 = GetDMScriptRoot();
                iVar5 = *(int *)(*(int *)(*(int *)(*(int *)(iVar5 + 0x4c) + 0x168) + 0x7c) + 0xc);
                if (-1 < iVar5 + -1) {
                  iVar9 = 0;
                  fVar11 = in_ST3;
                  fVar2 = in_ST5;
                  local_38 = iVar5;
                  do {
                    in_ST5 = fVar12;
                    in_ST3 = fVar2;
                    iVar5 = GetDMScriptRoot();
                    iVar5 = FUN_0089df30(*(undefined4 *)
                                          (*(int *)(*(int *)(iVar5 + 0x4c) + 0x168) + 0x7c),iVar9);
                    FUN_00890d28(*(undefined4 *)(iVar6 + 0x44),local_b8);
                    FUN_005103e0(iVar5 + 0x14,local_b8);
                    local_a8 = (float)in_ST0;
                    in_ST0 = in_ST2;
                    in_ST2 = in_ST4;
                    in_ST4 = in_ST6;
                    in_ST6 = in_ST5;
                    FUN_004ca7dc(iVar6);
                    bVar1 = in_ST1 <= (float10)local_a8;
                    in_ST1 = fVar11;
                    fVar12 = in_ST6;
                    if (bVar1) {
                      FUN_00890d28(*(undefined4 *)(iVar6 + 0x44),local_b8);
                      in_ST1 = in_ST3;
                      in_ST3 = in_ST5;
                      in_ST5 = fVar12;
                      FUN_005103e0(iVar5 + 0x20,local_b8);
                      local_ac = (float)in_ST0;
                      in_ST0 = in_ST2;
                      in_ST2 = in_ST4;
                      in_ST4 = in_ST6;
                      in_ST6 = in_ST5;
                      FUN_004ca7dc(iVar6);
                      fVar12 = in_ST6;
                      if (fVar11 <= (float10)local_ac) {
                        FUN_004a2504(iVar5 + 0x14,iVar5 + 0x20,local_44);
                        local_40 = 0;
                        FUN_004a328c(local_44);
                        in_ST0 = in_ST2;
                        in_ST1 = in_ST3;
                        in_ST2 = in_ST4;
                        in_ST3 = in_ST5;
                        in_ST4 = in_ST6;
                        in_ST5 = fVar12;
                        FUN_004ca7dc(iVar6);
                        in_ST6 = in_ST5;
                        FUN_004a368c(local_44,local_b8);
                        FUN_004a2338(iVar5 + 0x14,local_b8,&local_50);
                        FUN_004ca7dc(iVar6);
                        FUN_004a368c(local_44,local_b8);
                        FUN_004a2338(iVar5 + 0x20,local_b8,&local_5c);
                        FUN_00890d28(*(undefined4 *)(iVar6 + 0x44),local_68);
                        FUN_004ca3b8(iVar6,local_c8);
                        FUN_004a215c(local_c8,local_44);
                        FUN_004a359c(local_44);
                        local_40 = 0;
                        FUN_004a328c(local_44);
                        iVar5 = GetDMScriptRoot();
                        iVar5 = *(int *)(*(int *)(iVar5 + 0x4c) + 0x5c);
                        local_a8 = (float)(*(int *)(iVar5 + 8) + *(int *)(iVar5 + 0xc));
                        fVar12 = in_ST6;
                        FUN_004a368c(local_44,local_b8);
                        FUN_004a2338(local_68,local_b8,local_74);
                        cVar3 = FUN_0050dff8(&local_18,&local_1c);
                        if (cVar3 != '\0') {
                          local_25 = '\x01';
                          break;
                        }
                      }
                    }
                    iVar9 = iVar9 + 1;
                    local_38 = local_38 + -1;
                    fVar11 = in_ST3;
                    fVar2 = in_ST5;
                  } while (local_38 != 0);
                }
                if (local_25 == '\0') {
                  local_20 = 0.0;
                  iVar5 = 0;
                  puVar8 = local_a4;
                  do {
                    local_50 = *puVar8;
                    local_4c = puVar8[1];
                    local_48 = puVar8[2];
                    uVar7 = iVar5 + 1U & 0x80000003;
                    if ((int)uVar7 < 0) {
                      uVar7 = (uVar7 - 1 | 0xfffffffc) + 1;
                    }
                    local_5c = local_a4[uVar7 * 3];
                    local_58 = local_a4[uVar7 * 3 + 1];
                    local_54 = local_a4[uVar7 * 3 + 2];
                    cVar3 = FUN_0050dff8(&local_18,&local_1c);
                    if (cVar3 != '\0') {
                      local_20 = SQRT((local_18 - local_68[0]) * (local_18 - local_68[0]) +
                                      (local_1c - local_60) * (local_1c - local_60));
                      in_ST6 = in_ST5;
                      break;
                    }
                    iVar5 = iVar5 + 1;
                    puVar8 = puVar8 + 3;
                  } while (iVar5 != 4);
                  fVar12 = in_ST6;
                  if (local_24 < local_20) {
                    local_24 = local_20;
                    local_8 = iVar6;
                  }
                }
              }
              local_14 = local_14 + 1;
              local_34 = local_34 + -1;
            } while (local_34 != 0);
          }
        }
        local_10 = local_10 + 1;
        local_2c = local_2c + -1;
        uVar10 = local_2c == 0;
      } while (!(bool)uVar10);
    }
  }
  return local_8;
}


// ====================================================================== //
// addr:      0060eb34
// name:      GetCirclesCountAroundCircle
// signature: DWS-native: function GetCirclesCountAroundCircle(const insideradius, outsideradius: Float): Integer
// body_size: 18
// callers (0): (none)
// callees (1): FUN_005106b4
// ====================================================================== //


/* DWS-native: function GetCirclesCountAroundCircle(const insideradius, outsideradius: Float):
   Integer */

int __stdcall GetCirclesCountAroundCircle(float insideradius,float outsideradius)

{
  int iVar1;
  
  iVar1 = FUN_005106b4();
  return iVar1;
}


// ====================================================================== //
// addr:      006b189c
// name:      GetClimaticZoneIndexByParams
// signature: DWS-native: function GetClimaticZoneIndexByParams(const tile: Integer): Integer
// body_size: 48
// callers (0): (none)
// callees (2): FUN_00731c38, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetClimaticZoneIndexByParams(const tile: Integer): Integer */

int __stdcall GetClimaticZoneIndexByParams(int tile)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) == 0) {
    iVar1 = -1;
  }
  else {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_00731c38(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x1a8) + 0x4c),tile);
  }
  return iVar1;
}


// ====================================================================== //
// addr:      006b881c
// name:      GetClipCursor
// signature: DWS-native: function GetClipCursor: boolean
// body_size: 15
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetClipCursor: boolean */

bool __stdcall GetClipCursor(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return (bool)*(undefined1 *)(*(int *)(iVar1 + 0x4c) + 0x1d0);
}


// ====================================================================== //
// addr:      0060eb1c
// name:      GetCoreVersion
// signature: DWS-native: function GetCoreVersion: Integer
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function GetCoreVersion: Integer */

int __stdcall GetCoreVersion(void)

{
  return 1;
}


// ====================================================================== //
// addr:      00611268
// name:      GetDEPExcepted
// signature: DWS-native: function GetDEPExcepted: boolean
// body_size: 8
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function GetDEPExcepted: boolean */

bool __stdcall GetDEPExcepted(void)

{
  return (bool)*PTR_DAT_008fbadc;
}


// ====================================================================== //
// addr:      006afafc
// name:      GetDOFEnable
// signature: DWS-native: function GetDOFEnable(): Boolean
// body_size: 34
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetDOFEnable(): Boolean */

bool __stdcall GetDOFEnable(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
    return (bool)*(undefined1 *)(iVar1 + 0x160);
  }
  return false;
}


// ====================================================================== //
// addr:      006af9b4
// name:      GetDateTimeManagerEnabled
// signature: DWS-native: function GetDateTimeManagerEnabled: Boolean
// body_size: 9
// callers (0): (none)
// callees (1): FUN_00872ce4
// ====================================================================== //


/* DWS-native: function GetDateTimeManagerEnabled: Boolean */

bool __stdcall GetDateTimeManagerEnabled(void)

{
  int iVar1;
  
  iVar1 = FUN_00872ce4();
  return (bool)*(undefined1 *)(iVar1 + 0x1c);
}


// ====================================================================== //
// addr:      006a90d4
// name:      GetDay
// signature: DWS-native: function GetDay(): Integer
// body_size: 36
// callers (0): (none)
// callees (3): FUN_00705db4, FUN_00872ed4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetDay(): Integer */

int __stdcall GetDay(void)

{
  int iVar1;
  uint uVar2;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705db4();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    FUN_00705db4();
    uVar2 = FUN_00872ed4();
    return uVar2 & 0xffff;
  }
  return 0;
}


// ====================================================================== //
// addr:      006b1b1c
// name:      GetDecalsInArea
// signature: DWS-native: procedure GetDecalsInArea(const x, y: Integer; const rad: Float)
// body_size: 202
// callers (0): (none)
// callees (6): FUN_0040470c, FUN_00710238, FUN_008231c0, FUN_0089de54, FUN_0089df30, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetDecalsInArea(const x, y: Integer; const rad: Float) */

void __stdcall GetDecalsInArea(int x,int y,float rad)

{
  char cVar1;
  int iVar2;
  undefined4 uVar3;
  int iVar4;
  undefined4 extraout_ECX;
  float fVar5;
  float fVar6;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(iVar2 + 0x4c) == 0) {
    iVar2 = GetDMScriptRoot();
    (**(code **)(**(int **)(iVar2 + 0x54) + 0x48))();
  }
  else {
    iVar2 = GetDMScriptRoot();
    (**(code **)(**(int **)(iVar2 + 0x54) + 0x48))();
    fVar6 = (float)x + 0.5;
    fVar5 = (float)y + 0.5;
    iVar2 = GetDMScriptRoot();
    uVar3 = FUN_00710238(*(undefined4 *)(iVar2 + 0x4c));
    iVar2 = GetDMScriptRoot();
    FUN_008231c0(uVar3,*(undefined4 *)(iVar2 + 0x54),extraout_ECX,rad,fVar5,fVar6);
    iVar2 = GetDMScriptRoot();
    iVar2 = *(int *)(*(int *)(iVar2 + 0x54) + 0xc) + -1;
    if (-1 < iVar2) {
      do {
        iVar4 = GetDMScriptRoot();
        iVar4 = FUN_0089df30(*(undefined4 *)(iVar4 + 0x54),iVar2);
        if (iVar4 == 0) {
LAB_006b1bbd:
          iVar4 = GetDMScriptRoot();
          FUN_0089de54(*(undefined4 *)(iVar4 + 0x54),iVar2);
        }
        else {
          iVar4 = GetDMScriptRoot();
          uVar3 = FUN_0089df30(*(undefined4 *)(iVar4 + 0x54),iVar2);
          cVar1 = FUN_0040470c(uVar3,&PTR_FUN_00809788);
          if (cVar1 == '\0') goto LAB_006b1bbd;
        }
        iVar2 = iVar2 + -1;
      } while (iVar2 != -1);
    }
  }
  return;
}


// ====================================================================== //
// addr:      0060f62c
// name:      GetDelimiterStringByIndex
// signature: DWS-native: function GetDelimiterStringByIndex(const value: String; const delimiter, quotechar: Char; index: Integer): String
// body_size: 29
// callers (0): (none)
// callees (1): FUN_0089b0b8
// ====================================================================== //


/* DWS-native: function GetDelimiterStringByIndex(const value: String; const delimiter, quotechar:
   Char; index: Integer): String */

char * __stdcall GetDelimiterStringByIndex(char *value,int delimiter,int quotechar,int index)

{
  char *pcVar1;
  
  pcVar1 = (char *)FUN_0089b0b8(delimiter,(undefined1)quotechar,(undefined1)index,value);
  return pcVar1;
}


// ====================================================================== //
// addr:      0060f614
// name:      GetDelimiterStringCount
// signature: DWS-native: function GetDelimiterStringCount(const value: String; const delimiter, quotechar: Char): Integer
// body_size: 21
// callers (0): (none)
// callees (1): FUN_0089afc0
// ====================================================================== //


/* DWS-native: function GetDelimiterStringCount(const value: String; const delimiter, quotechar:
   Char): Integer */

int __stdcall GetDelimiterStringCount(char *value,int delimiter,int quotechar)

{
  int iVar1;
  
  iVar1 = FUN_0089afc0(value,(undefined1)delimiter,(undefined1)quotechar);
  return iVar1;
}


// ====================================================================== //
// addr:      0060fdc8
// name:      GetDetectClassInstance
// signature: DWS-native: function GetDetectClassInstance(const hnd: Integer): Boolean
// body_size: 25
// callers (0): (none)
// callees (2): FUN_007064cc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetDetectClassInstance(const hnd: Integer): Boolean */

bool __stdcall GetDetectClassInstance(int hnd)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007064cc(uVar1,hnd);
  return iVar2 != 0;
}


// ====================================================================== //
// addr:      0060fd7c
// name:      GetDetectClassName
// signature: DWS-native: function GetDetectClassName(const hnd: Integer): String
// body_size: 76
// callers (0): (none)
// callees (5): FUN_004044c4, FUN_00405400, FUN_00405664, FUN_007064cc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetDetectClassName(const hnd: Integer): String */

char * __stdcall GetDetectClassName(int hnd)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  undefined1 local_104 [256];
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007064cc(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(hnd);
  }
  else {
    FUN_004044c4(iVar2,local_104);
    pcVar3 = (char *)FUN_00405664(hnd,local_104);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006aee3c
// name:      GetDisplayMode
// signature: DWS-native: function GetDisplayMode: String
// body_size: 42
// callers (0): (none)
// callees (2): FUN_00405454, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetDisplayMode: String */

char * __stdcall GetDisplayMode(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,
                                *(undefined4 *)
                                 (PTR_PTR_008fc354 +
                                 (uint)*(byte *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x19c) *
                                 4));
  return pcVar2;
}


// ====================================================================== //
// addr:      006dd5ec
// name:      GetEffectsCanAdd
// signature: DWS-native: function GetEffectsCanAdd(objhnd: Integer; const classname: String): Boolean
// body_size: 74
// callers (0): (none)
// callees (4): FUN_004c4254, FUN_004cc430, FUN_006d890c, thunk_FUN_004047b0
// ====================================================================== //


/* DWS-native: function GetEffectsCanAdd(objhnd: Integer; const classname: String): Boolean */

bool __stdcall GetEffectsCanAdd(int objhnd,char *classname)

{
  char cVar1;
  undefined1 uVar2;
  int iVar3;
  int iVar4;
  int *piVar5;
  
  iVar3 = FUN_004c4254(classname);
  iVar4 = FUN_006d890c(objhnd);
  if (((iVar4 != 0) && (iVar3 != 0)) &&
     (cVar1 = thunk_FUN_004047b0(iVar3,&PTR_FUN_004c66f8), cVar1 != '\0')) {
    piVar5 = (int *)FUN_004cc430(iVar4);
    uVar2 = (**(code **)(*piVar5 + 0x18))(piVar5,iVar3);
    return (bool)uVar2;
  }
  return false;
}


// ====================================================================== //
// addr:      006b8524
// name:      GetFOWLOSData
// signature: DWS-native: function GetFOWLOSData(x, z: Float): Integer
// body_size: 54
// callers (0): (none)
// callees (3): FUN_007101f0, FUN_00762324, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetFOWLOSData(x, z: Float): Integer */

int __stdcall GetFOWLOSData(float x,float z)

{
  int iVar1;
  undefined4 extraout_ECX;
  undefined4 extraout_ECX_00;
  undefined4 extraout_EDX;
  undefined4 extraout_EDX_00;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c),extraout_EDX,extraout_ECX,z,x);
  iVar1 = FUN_00762324(*(undefined4 *)(*(int *)(iVar1 + 0x118) + 200),extraout_EDX_00,
                       extraout_ECX_00,z,x);
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = *(int *)(iVar1 + 0x18);
  }
  return iVar1;
}


// ====================================================================== //
// addr:      006afb94
// name:      GetFXAAEnable
// signature: DWS-native: function GetFXAAEnable(): Boolean
// body_size: 34
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetFXAAEnable(): Boolean */

bool __stdcall GetFXAAEnable(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
    return (bool)*(undefined1 *)(iVar1 + 0x162);
  }
  return false;
}


// ====================================================================== //
// addr:      006c32c0
// name:      GetFloatValueByIndex
// signature: DWS-native: function GetFloatValueByIndex(index: Integer): Float
// body_size: 32
// callers (0): (none)
// callees (2): FUN_00864238, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetFloatValueByIndex(index: Integer): Float */

float __stdcall GetFloatValueByIndex(int index)

{
  int iVar1;
  float fVar2;
  
  iVar1 = GetDMScriptRoot();
  fVar2 = (float)FUN_00864238(*(undefined4 *)(iVar1 + 0x50),index);
  return fVar2;
}


// ====================================================================== //
// addr:      006c31c4
// name:      GetFloatValueByName
// signature: DWS-native: function GetFloatValueByName(const name: String): Float
// body_size: 32
// callers (0): (none)
// callees (2): FUN_00863fdc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetFloatValueByName(const name: String): Float */

float __stdcall GetFloatValueByName(char *name)

{
  int iVar1;
  float fVar2;
  
  iVar1 = GetDMScriptRoot();
  fVar2 = (float)FUN_00863fdc(*(undefined4 *)(iVar1 + 0x50),name);
  return fVar2;
}


// ====================================================================== //
// addr:      006b4744
// name:      GetFogEnable
// signature: DWS-native: function GetFogEnable: Boolean
// body_size: 23
// callers (0): (none)
// callees (2): FUN_0057c968, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetFogEnable: Boolean */

bool __stdcall GetFogEnable(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_0057c968(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x54));
  return (bool)*(undefined1 *)(iVar1 + 0x111);
}


// ====================================================================== //
// addr:      0067d220
// name:      GetFormatFontFamilyCount
// signature: DWS-native: function GetFormatFontFamilyCount(const fontname: String): Integer
// body_size: 53
// callers (0): (none)
// callees (4): FUN_0053c20c, FUN_005a4734, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetFormatFontFamilyCount(const fontname: String): Integer */

int __stdcall GetFormatFontFamilyCount(char *fontname)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_005a4734(*(undefined4 *)(iVar1 + 0x26c),fontname);
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = FUN_0053c20c(*(undefined4 *)(*(int *)(iVar1 + 0xc) + 0x4c));
  }
  return iVar1;
}


// ====================================================================== //
// addr:      0067d2e8
// name:      GetFormatFontFamilyIndexByStyle
// signature: DWS-native: function GetFormatFontFamilyIndexByStyle(const fontname: String; const style: String): Integer
// body_size: 54
// callers (0): (none)
// callees (4): FUN_0053d0f0, FUN_005a4734, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetFormatFontFamilyIndexByStyle(const fontname: String; const style:
   String): Integer */

int __stdcall GetFormatFontFamilyIndexByStyle(char *fontname,char *style)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_005a4734(*(undefined4 *)(iVar1 + 0x26c),fontname);
  if (iVar1 == 0) {
    iVar1 = -1;
  }
  else {
    iVar1 = FUN_0053d0f0(*(undefined4 *)(iVar1 + 0xc),style);
  }
  return iVar1;
}


// ====================================================================== //
// addr:      0067d258
// name:      GetFormatFontFamilyNameByIndex
// signature: DWS-native: function GetFormatFontFamilyNameByIndex(const fontname: String; const idx: Integer): String
// body_size: 69
// callers (0): (none)
// callees (5): FUN_00405400, FUN_0053cff8, FUN_005a4734, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetFormatFontFamilyNameByIndex(const fontname: String; const idx: Integer):
   String */

char * __stdcall GetFormatFontFamilyNameByIndex(char *fontname,int idx)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_0000000c;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_005a4734(*(undefined4 *)(iVar1 + 0x26c),idx);
  if (iVar1 == 0) {
    pcVar2 = (char *)FUN_00405400(fontname);
  }
  else {
    pcVar2 = (char *)FUN_0053cff8(*(undefined4 *)(iVar1 + 0xc),in_stack_0000000c,fontname);
  }
  return pcVar2;
}


// ====================================================================== //
// addr:      0067d320
// name:      GetFormatFontFamilyNameByStyle
// signature: DWS-native: function GetFormatFontFamilyNameByStyle(const fontname: String; const style: String): String
// body_size: 69
// callers (0): (none)
// callees (5): FUN_00405400, FUN_0053d13c, FUN_005a4734, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetFormatFontFamilyNameByStyle(const fontname: String; const style: String):
   String */

char * __stdcall GetFormatFontFamilyNameByStyle(char *fontname,char *style)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_0000000c;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_005a4734(*(undefined4 *)(iVar1 + 0x26c),style);
  if (iVar1 == 0) {
    pcVar2 = (char *)FUN_00405400(fontname);
  }
  else {
    pcVar2 = (char *)FUN_0053d13c(*(undefined4 *)(iVar1 + 0xc),in_stack_0000000c,fontname);
  }
  return pcVar2;
}


// ====================================================================== //
// addr:      0067d2a0
// name:      GetFormatFontFamilyStyleByIndex
// signature: DWS-native: function GetFormatFontFamilyStyleByIndex(const fontname: String; const idx: Integer): String
// body_size: 69
// callers (0): (none)
// callees (5): FUN_00405400, FUN_0053d040, FUN_005a4734, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetFormatFontFamilyStyleByIndex(const fontname: String; const idx: Integer):
   String */

char * __stdcall GetFormatFontFamilyStyleByIndex(char *fontname,int idx)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_0000000c;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_005a4734(*(undefined4 *)(iVar1 + 0x26c),idx);
  if (iVar1 == 0) {
    pcVar2 = (char *)FUN_00405400(fontname);
  }
  else {
    pcVar2 = (char *)FUN_0053d040(*(undefined4 *)(iVar1 + 0xc),in_stack_0000000c,fontname);
  }
  return pcVar2;
}


// ====================================================================== //
// addr:      006b6438
// name:      GetFormatMap
// signature: DWS-native: function GetFormatMap: Integer
// body_size: 15
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetFormatMap: Integer */

int __stdcall GetFormatMap(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return *(int *)(*(int *)(iVar1 + 0x4c) + 0x1bc);
}


// ====================================================================== //
// addr:      00694fd8
// name:      GetFriendPlayerHandleByIndex
// signature: DWS-native: function GetFriendPlayerHandleByIndex(playerhandle: Integer; index: Integer): Integer
// body_size: 99
// callers (0): (none)
// callees (6): FUN_00706180, FUN_0078e380, FUN_0078eb70, FUN_0078f90c, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function GetFriendPlayerHandleByIndex(playerhandle: Integer; index: Integer): Integer
    */

int __stdcall GetFriendPlayerHandleByIndex(int playerhandle,int index)

{
  int iVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 uVar4;
  int iVar5;
  
  iVar5 = 0;
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 != 0) {
    uVar2 = GetDMScriptRoot();
    iVar1 = FUN_00706180(uVar2,playerhandle);
    if ((iVar1 != 0) && (-1 < index)) {
      iVar3 = FUN_0078eb70(iVar1);
      if (index < iVar3) {
        iVar1 = FUN_0078e380(iVar1,index);
        uVar2 = *(undefined4 *)(iVar1 + 0xc);
        GetDMScriptRoot();
        uVar4 = GetPlayersCollection();
        iVar5 = FUN_0078f90c(uVar4,uVar2);
      }
    }
  }
  return iVar5;
}


// ====================================================================== //
// addr:      00660ee8
// name:      GetGRHandleByIndex
// signature: DWS-native: function GetGRHandleByIndex(const playername: String; groupindex: Integer): Integer
// body_size: 75
// callers (0): (none)
// callees (5): FUN_0078f90c, FUN_007b03c0, FUN_007c00f0, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function GetGRHandleByIndex(const playername: String; groupindex: Integer): Integer
    */

int __stdcall GetGRHandleByIndex(char *playername,int groupindex)

{
  int iVar1;
  undefined4 uVar2;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    GetDMScriptRoot();
    uVar2 = GetPlayersCollection();
    iVar1 = FUN_0078f90c(uVar2,playername);
  }
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = FUN_007c00f0(*(undefined4 *)(iVar1 + 0x30),groupindex);
  }
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = FUN_007b03c0();
  }
  return iVar1;
}


// ====================================================================== //
// addr:      00660f34
// name:      GetGRHandleByPlayerHandleByIndex
// signature: DWS-native: function GetGRHandleByPlayerHandleByIndex(playerhandle: Integer; groupindex: Integer): Integer
// body_size: 70
// callers (0): (none)
// callees (5): FUN_00706180, FUN_007b03c0, FUN_007c00f0, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function GetGRHandleByPlayerHandleByIndex(playerhandle: Integer; groupindex:
   Integer): Integer */

int __stdcall GetGRHandleByPlayerHandleByIndex(int playerhandle,int groupindex)

{
  int iVar1;
  undefined4 uVar2;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    uVar2 = GetDMScriptRoot();
    iVar1 = FUN_00706180(uVar2,playerhandle);
  }
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = FUN_007c00f0(*(undefined4 *)(iVar1 + 0x30),groupindex);
  }
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = FUN_007b03c0();
  }
  return iVar1;
}


// ====================================================================== //
// addr:      00676510
// name:      GetGUPProgressBarFullScreen
// signature: DWS-native: function GetGUPProgressBarFullScreen(): Boolean
// body_size: 26
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUPProgressBarFullScreen(): Boolean */

bool __stdcall GetGUPProgressBarFullScreen(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  return (bool)*(undefined1 *)(*(int *)(iVar1 + 0x13c) + 0x28c);
}


// ====================================================================== //
// addr:      006ac2b4
// name:      GetGlobalMapGeneratorRandomKey
// signature: DWS-native: procedure GetGlobalMapGeneratorRandomKey(var randkey0: Integer; var randkey1: Integer)
// body_size: 44
// callers (0): (none)
// callees (2): GetDMScriptRoot, _System_UnpackInt64
// ====================================================================== //


/* DWS-native: procedure GetGlobalMapGeneratorRandomKey(var randkey0: Integer; var randkey1:
   Integer) */

void __stdcall GetGlobalMapGeneratorRandomKey(int *randkey0,int *randkey1)

{
  int iVar1;
  int _unused_ecx;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = *(int *)(*(int *)(iVar1 + 0x4c) + 0x1b0);
  _System_UnpackInt64(randkey0,randkey1,_unused_ecx,*(int *)(iVar1 + 0x108),*(int *)(iVar1 + 0x10c))
  ;
  return;
}


// ====================================================================== //
// addr:      00664cc8
// name:      GetGroupsListCount
// signature: DWS-native: function GetGroupsListCount: Integer
// body_size: 12
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupsListCount: Integer */

int __stdcall GetGroupsListCount(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return *(int *)(*(int *)(iVar1 + 0x60) + 0xc);
}


// ====================================================================== //
// addr:      00664cd4
// name:      GetGroupsListGroupHandleByIndex
// signature: DWS-native: function GetGroupsListGroupHandleByIndex(aindex: Integer): Integer
// body_size: 53
// callers (0): (none)
// callees (3): FUN_007b03c0, FUN_0089df30, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupsListGroupHandleByIndex(aindex: Integer): Integer */

int __stdcall GetGroupsListGroupHandleByIndex(int aindex)

{
  int iVar1;
  
  if ((-1 < aindex) && (iVar1 = GetDMScriptRoot(), aindex < *(int *)(*(int *)(iVar1 + 0x60) + 0xc)))
  {
    iVar1 = GetDMScriptRoot();
    FUN_0089df30(*(undefined4 *)(iVar1 + 0x60),aindex);
    iVar1 = FUN_007b03c0();
    return iVar1;
  }
  return 0;
}


// ====================================================================== //
// addr:      00664c44
// name:      GetGroupsListInArea
// signature: DWS-native: procedure GetGroupsListInArea(x: Float; y: Float; width: Float; height: Float)
// body_size: 126
// callers (0): (none)
// callees (3): FUN_00710238, FUN_00823ca4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetGroupsListInArea(x: Float; y: Float; width: Float; height: Float) */

void __stdcall GetGroupsListInArea(float x,float y,float width,float height)

{
  int iVar1;
  undefined4 uVar2;
  float fVar3;
  float fVar4;
  float fVar5;
  float fVar6;
  
  iVar1 = GetDMScriptRoot();
  (**(code **)(**(int **)(iVar1 + 0x60) + 0x48))();
  fVar6 = x - width / 2.0;
  fVar5 = y - height / 2.0;
  fVar4 = width / 2.0 + x;
  fVar3 = height / 2.0 + y;
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710238(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = GetDMScriptRoot();
  FUN_00823ca4(uVar2,*(undefined4 *)(iVar1 + 0x60),0,fVar3,fVar4,fVar5,fVar6);
  return;
}


// ====================================================================== //
// addr:      006b7d54
// name:      GetHandleEditManagerPickedObjects
// signature: DWS-native: function GetHandleEditManagerPickedObjects(const index: Integer): Integer
// body_size: 134
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_0075df14, FUN_007b03c0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetHandleEditManagerPickedObjects(const index: Integer): Integer */

int __stdcall GetHandleEditManagerPickedObjects(int index)

{
  char cVar1;
  int iVar2;
  undefined4 uVar3;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_0075df14(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 100) + 0x164),index);
  if (iVar2 != 0) {
    iVar2 = GetDMScriptRoot();
    uVar3 = FUN_0075df14(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 100) + 0x164),index);
    cVar1 = FUN_0040470c(uVar3,&PTR_FUN_007af634);
    if (cVar1 != '\0') {
      iVar2 = GetDMScriptRoot();
      FUN_0075df14(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 100) + 0x164),index);
      iVar2 = FUN_007b03c0();
      return iVar2;
    }
  }
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_0075df14(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 100) + 0x164),index);
  return iVar2;
}


// ====================================================================== //
// addr:      006b7df4
// name:      GetHandleGameManagerPickedObjects
// signature: DWS-native: function GetHandleGameManagerPickedObjects(const index: Integer): Integer
// body_size: 134
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_0075df14, FUN_007b03c0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetHandleGameManagerPickedObjects(const index: Integer): Integer */

int __stdcall GetHandleGameManagerPickedObjects(int index)

{
  char cVar1;
  int iVar2;
  undefined4 uVar3;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_0075df14(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x68) + 0xf0),index);
  if (iVar2 != 0) {
    iVar2 = GetDMScriptRoot();
    uVar3 = FUN_0075df14(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x68) + 0xf0),index);
    cVar1 = FUN_0040470c(uVar3,&PTR_FUN_007af634);
    if (cVar1 != '\0') {
      iVar2 = GetDMScriptRoot();
      FUN_0075df14(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x68) + 0xf0),index);
      iVar2 = FUN_007b03c0();
      return iVar2;
    }
  }
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_0075df14(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x68) + 0xf0),index);
  return iVar2;
}


// ====================================================================== //
// addr:      006108d0
// name:      GetHardwareCPUInfo
// signature: DWS-native: procedure GetHardwareCPUInfo(var cpuvendor: string; var mmx, sse, sse2, sse3, sse4, htt, amdmmx, _3dnow, _3dnow2: boolean; var numlogproc, numcores, maxmhz, curmhz: integer)
// body_size: 102
// callers (0): (none)
// callees (1): FUN_00607a04
// ====================================================================== //


/* DWS-native: procedure GetHardwareCPUInfo(var cpuvendor: string; var mmx, sse, sse2, sse3, sse4,
   htt, amdmmx, _3dnow, _3dnow2: boolean; var numlogproc, numcores, maxmhz, curmhz: integer) */

void __stdcall
GetHardwareCPUInfo(char **cpuvendor,bool *mmx,bool sse,bool sse2,bool sse3,bool sse4,bool htt,
                  bool amdmmx,bool _3dnow,bool _3dnow2,int *numlogproc,int numcores,int maxmhz,
                  int curmhz)

{
  undefined3 in_stack_0000000d;
  undefined3 in_stack_00000011;
  undefined3 in_stack_00000015;
  undefined3 in_stack_00000019;
  undefined3 in_stack_0000001d;
  undefined3 in_stack_00000021;
  undefined3 in_stack_00000025;
  undefined3 in_stack_00000029;
  undefined4 local_14;
  undefined4 local_10;
  undefined4 local_c;
  int local_8;
  
  FUN_00607a04(cpuvendor,mmx,_sse,&local_14,&local_10,&local_c,&local_8,__3dnow2,__3dnow,_amdmmx,
               _htt,_sse4,_sse3,_sse2);
  *numlogproc = local_8;
  *(undefined4 *)numcores = local_c;
  *(undefined4 *)maxmhz = local_10;
  *(undefined4 *)curmhz = local_14;
  return;
}


// ====================================================================== //
// addr:      00610938
// name:      GetHardwareRAMInfo
// signature: DWS-native: procedure GetHardwareRAMInfo(var totalphys, availphys, totalvirt, availvirt: integer)
// body_size: 122
// callers (0): (none)
// callees (2): FUN_0040673c, FUN_00607b60
// ====================================================================== //


/* DWS-native: procedure GetHardwareRAMInfo(var totalphys, availphys, totalvirt, availvirt: integer)
    */

void __stdcall GetHardwareRAMInfo(int *totalphys,int availphys,int totalvirt,int availvirt)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 local_24;
  undefined4 local_20;
  undefined4 local_1c;
  undefined4 local_18;
  undefined4 local_14;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  FUN_00607b60(&local_c,&local_14,&local_1c,&local_24);
  iVar1 = FUN_0040673c(local_c,local_8);
  *totalphys = iVar1;
  uVar2 = FUN_0040673c(local_14,local_10);
  *(undefined4 *)availphys = uVar2;
  uVar2 = FUN_0040673c(local_1c,local_18);
  *(undefined4 *)totalvirt = uVar2;
  uVar2 = FUN_0040673c(local_24,local_20);
  *(undefined4 *)availvirt = uVar2;
  return;
}


// ====================================================================== //
// addr:      006b31c4
// name:      GetHeightData
// signature: DWS-native: function GetHeightData(const x, y: Integer): Float
// body_size: 313
// callers (0): (none)
// callees (4): FUN_004a6b30, FUN_007101f8, FUN_0082edcc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetHeightData(const x, y: Integer): Float */

float __stdcall GetHeightData(int x,int y)

{
  uint uVar1;
  char cVar2;
  float fVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  
  fVar3 = (float)GetDMScriptRoot();
  if (*(int *)((int)fVar3 + 0x4c) != 0) {
    GetDMScriptRoot();
    GetDMScriptRoot();
    cVar2 = FUN_004a6b30();
    if (cVar2 != '\0') {
      GetDMScriptRoot();
      GetDMScriptRoot();
      cVar2 = FUN_004a6b30();
      if (cVar2 != '\0') {
        iVar4 = GetDMScriptRoot();
        uVar1 = *(uint *)(*(int *)(*(int *)(iVar4 + 0x4c) + 0x5c) + 8);
        iVar4 = (int)uVar1 >> 1;
        if (iVar4 < 0) {
          iVar4 = iVar4 + (uint)((uVar1 & 1) != 0);
        }
        iVar5 = GetDMScriptRoot();
        uVar1 = *(uint *)(*(int *)(*(int *)(iVar5 + 0x4c) + 0x5c) + 0xc);
        iVar5 = (int)uVar1 >> 1;
        if (iVar5 < 0) {
          iVar5 = iVar5 + (uint)((uVar1 & 1) != 0);
        }
        iVar6 = GetDMScriptRoot();
        iVar6 = FUN_007101f8(*(undefined4 *)(iVar6 + 0x4c));
        fVar3 = (float)FUN_0082edcc(*(undefined4 *)(iVar6 + 200),x + iVar4,iVar5 - y);
        return fVar3;
      }
    }
    fVar3 = 0.0;
  }
  return fVar3;
}


// ====================================================================== //
// addr:      006e055c
// name:      GetHighlightRenderSettings
// signature: DWS-native: procedure GetHighlightRenderSettings(var size, dirx, diry, dirz: Float; var texs: Integer; var scaling, visible: Boolean)
// body_size: 214
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetHighlightRenderSettings(var size, dirx, diry, dirz: Float; var texs:
   Integer; var scaling, visible: Boolean) */

void __stdcall
GetHighlightRenderSettings
          (float *size,float dirx,float diry,float dirz,int *texs,bool *scaling,bool visible)

{
  int iVar1;
  undefined3 in_stack_0000001d;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *size = *(float *)(*(int *)(iVar1 + 0xec) + 0xa0);
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *(undefined4 *)dirx = *(undefined4 *)(*(int *)(iVar1 + 0xec) + 0xa4);
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *(undefined4 *)diry = *(undefined4 *)(*(int *)(iVar1 + 0xec) + 0xa8);
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *(undefined4 *)dirz = *(undefined4 *)(*(int *)(iVar1 + 0xec) + 0xac);
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *texs = *(int *)(*(int *)(iVar1 + 0xec) + 0xb4);
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *scaling = *(bool *)(*(int *)(iVar1 + 0xec) + 0xb0);
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *_visible = *(undefined1 *)(*(int *)(iVar1 + 0xec) + 100);
  return;
}


// ====================================================================== //
// addr:      006a9120
// name:      GetHour
// signature: DWS-native: function GetHour(): Integer
// body_size: 36
// callers (0): (none)
// callees (3): FUN_00705db4, FUN_00872ee0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetHour(): Integer */

int __stdcall GetHour(void)

{
  int iVar1;
  uint uVar2;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705db4();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    FUN_00705db4();
    uVar2 = FUN_00872ee0();
    return uVar2 & 0xffff;
  }
  return 0;
}


// ====================================================================== //
// addr:      006c3380
// name:      GetIndexByName
// signature: DWS-native: function GetIndexByName(const name: String): Integer
// body_size: 26
// callers (0): (none)
// callees (2): FUN_00865338, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetIndexByName(const name: String): Integer */

int __stdcall GetIndexByName(char *name)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00865338(*(undefined4 *)(*(int *)(iVar1 + 0x50) + 0x18),name);
  return iVar1;
}


// ====================================================================== //
// addr:      006aa814
// name:      GetIndexOfObjectByBaseName
// signature: DWS-native: function GetIndexOfObjectByBaseName(const racename: String; const basename: String): Integer
// body_size: 48
// callers (0): (none)
// callees (4): FUN_00572df0, FUN_00573f18, FUN_00710068, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetIndexOfObjectByBaseName(const racename: String; const basename: String):
   Integer */

int __stdcall GetIndexOfObjectByBaseName(char *racename,char *basename)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710068(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_00572df0(uVar2,racename);
  if (iVar1 == 0) {
    iVar1 = -1;
  }
  else {
    iVar1 = FUN_00573f18(*(undefined4 *)(iVar1 + 0x34),basename);
  }
  return iVar1;
}


// ====================================================================== //
// addr:      006c32fc
// name:      GetIntValueByIndex
// signature: DWS-native: function GetIntValueByIndex(index: Integer): Integer
// body_size: 23
// callers (0): (none)
// callees (2): FUN_008642f8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetIntValueByIndex(index: Integer): Integer */

int __stdcall GetIntValueByIndex(int index)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_008642f8(*(undefined4 *)(iVar1 + 0x50),index);
  return iVar1;
}


// ====================================================================== //
// addr:      006c3200
// name:      GetIntValueByName
// signature: DWS-native: function GetIntValueByName(const name: String): Integer
// body_size: 23
// callers (0): (none)
// callees (2): FUN_0086409c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetIntValueByName(const name: String): Integer */

int __stdcall GetIntValueByName(char *name)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_0086409c(*(undefined4 *)(iVar1 + 0x50),name);
  return iVar1;
}


// ====================================================================== //
// addr:      0066226c
// name:      GetInvertAngleViaDirectionByHandle
// signature: DWS-native: function GetInvertAngleViaDirectionByHandle(grhandle: Integer): Float
// body_size: 47
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b4644, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetInvertAngleViaDirectionByHandle(grhandle: Integer): Float */

float __stdcall GetInvertAngleViaDirectionByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = (float)FUN_007b4644();
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00694cb8
// name:      GetIsFriendPlayers
// signature: DWS-native: function GetIsFriendPlayers(const playername1: String; const playername2: String): Boolean
// body_size: 82
// callers (0): (none)
// callees (4): FUN_0078eb78, FUN_0078f90c, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function GetIsFriendPlayers(const playername1: String; const playername2: String):
   Boolean */

bool __stdcall GetIsFriendPlayers(char *playername1,char *playername2)

{
  undefined1 uVar1;
  int iVar2;
  undefined4 uVar3;
  
  uVar1 = 0;
  GetDMScriptRoot();
  iVar2 = GetPlayersCollection();
  if (iVar2 != 0) {
    GetDMScriptRoot();
    uVar3 = GetPlayersCollection();
    iVar2 = FUN_0078f90c(uVar3,playername1);
    GetDMScriptRoot();
    uVar3 = GetPlayersCollection();
    uVar3 = FUN_0078f90c(uVar3,playername2);
    if (iVar2 != 0) {
      uVar1 = FUN_0078eb78(iVar2,uVar3);
    }
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00694d0c
// name:      GetIsFriendPlayersByHandle
// signature: DWS-native: function GetIsFriendPlayersByHandle(playerhandle1: Integer; playerhandle2: Integer): Boolean
// body_size: 72
// callers (0): (none)
// callees (4): FUN_00706180, FUN_0078eb78, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function GetIsFriendPlayersByHandle(playerhandle1: Integer; playerhandle2: Integer):
   Boolean */

bool __stdcall GetIsFriendPlayersByHandle(int playerhandle1,int playerhandle2)

{
  undefined1 uVar1;
  int iVar2;
  undefined4 uVar3;
  
  uVar1 = 0;
  GetDMScriptRoot();
  iVar2 = GetPlayersCollection();
  if (iVar2 != 0) {
    uVar3 = GetDMScriptRoot();
    iVar2 = FUN_00706180(uVar3,playerhandle1);
    uVar3 = GetDMScriptRoot();
    uVar3 = FUN_00706180(uVar3,playerhandle2);
    if (iVar2 != 0) {
      uVar1 = FUN_0078eb78(iVar2,uVar3);
    }
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00675484
// name:      GetKeyCodeByName
// signature: DWS-native: function GetKeyCodeByName(const sname: String): Integer
// body_size: 23
// callers (1): IsKeyDownByName
// callees (1): FUN_005a2340
// ====================================================================== //


/* DWS-native: function GetKeyCodeByName(const sname: String): Integer */

int __stdcall GetKeyCodeByName(char *sname)

{
  uint uVar1;
  
  uVar1 = FUN_005a2340(&PTR_LAB_005a21d0,sname);
  return uVar1 & 0xffff;
}


// ====================================================================== //
// addr:      0067549c
// name:      GetKeyNameByCode
// signature: DWS-native: function GetKeyNameByCode(code: Integer): String
// body_size: 24
// callers (0): (none)
// callees (1): FUN_005a2544
// ====================================================================== //


/* DWS-native: function GetKeyNameByCode(code: Integer): String */

char * __stdcall GetKeyNameByCode(int code)

{
  char *pcVar1;
  undefined2 in_stack_00000008;
  
  pcVar1 = (char *)FUN_005a2544(&PTR_LAB_005a21d0,in_stack_00000008,code);
  return pcVar1;
}


// ====================================================================== //
// addr:      0067b5a0
// name:      GetLastCreateSnapShotFileName
// signature: DWS-native: function GetLastCreateSnapShotFileName: String
// body_size: 21
// callers (0): (none)
// callees (1): FUN_00405454
// ====================================================================== //


/* DWS-native: function GetLastCreateSnapShotFileName: String */

char * __stdcall GetLastCreateSnapShotFileName(void)

{
  char *pcVar1;
  undefined4 in_stack_00000004;
  
  pcVar1 = (char *)FUN_00405454(in_stack_00000004,DAT_008fa3b0);
  return pcVar1;
}


// ====================================================================== //
// addr:      0061173c
// name:      GetLastOSError
// signature: DWS-native: function GetLastOSError: integer
// body_size: 6
// callers (0): (none)
// callees (1): GetLastError
// ====================================================================== //


/* DWS-native: function GetLastOSError: integer */

int __stdcall GetLastOSError(void)

{
  DWORD DVar1;
  
  DVar1 = GetLastError();
  return DVar1;
}


// ====================================================================== //
// addr:      0068a93c
// name:      GetLayerTrackNodesCount
// signature: DWS-native: function GetLayerTrackNodesCount(const layer : Integer) : Integer
// body_size: 37
// callers (0): (none)
// callees (3): FUN_007e5ce4, FUN_007e5fa8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetLayerTrackNodesCount(const layer : Integer) : Integer */

int __stdcall GetLayerTrackNodesCount(int layer)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_007e5fa8(*(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x5c)
                      );
  iVar1 = FUN_007e5ce4(uVar2,layer);
  return iVar1;
}


// ====================================================================== //
// addr:      00603844
// name:      GetLensFlareAngle
// signature: DWS-native: function GetLensFlareAngle : Float
// body_size: 46
// callers (0): (none)
// callees (2): FUN_00705e08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetLensFlareAngle : Float */

float __stdcall GetLensFlareAngle(void)

{
  int iVar1;
  float fVar2;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e08();
  if (iVar1 == 0) {
    fVar2 = 0.0;
  }
  else {
    GetDMScriptRoot();
    iVar1 = FUN_00705e08();
    fVar2 = *(float *)(iVar1 + 0xdc);
  }
  return fVar2;
}


// ====================================================================== //
// addr:      00603928
// name:      GetLensFlareFileName
// signature: DWS-native: function GetLensFlareFileName : String
// body_size: 45
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705e08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetLensFlareFileName : String */

char * __stdcall GetLensFlareFileName(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e08();
  pcVar2 = (char *)0x0;
  if (iVar1 != 0) {
    GetDMScriptRoot();
    iVar1 = FUN_00705e08();
    pcVar2 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(iVar1 + 0xf4));
  }
  return pcVar2;
}


// ====================================================================== //
// addr:      0060389c
// name:      GetLensFlareZOffset
// signature: DWS-native: function GetLensFlareZOffset : Float
// body_size: 46
// callers (0): (none)
// callees (2): FUN_00705e08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetLensFlareZOffset : Float */

float __stdcall GetLensFlareZOffset(void)

{
  int iVar1;
  float fVar2;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e08();
  if (iVar1 == 0) {
    fVar2 = 0.0;
  }
  else {
    GetDMScriptRoot();
    iVar1 = FUN_00705e08();
    fVar2 = *(float *)(iVar1 + 0xd8);
  }
  return fVar2;
}


// ====================================================================== //
// addr:      00603acc
// name:      GetLightPatternID
// signature: DWS-native: function GetLightPatternID(index : Integer) : String
// body_size: 101
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00405454, FUN_00425ddc, FUN_007e9e34, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetLightPatternID(index : Integer) : String */

char * __stdcall GetLightPatternID(int index)

{
  int iVar1;
  char *pcVar2;
  int in_stack_00000008;
  
  iVar1 = GetDMScriptRoot();
  if ((*(int *)(iVar1 + 0x4c) != 0) && (-1 < in_stack_00000008)) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_00425ddc(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x188));
    if (in_stack_00000008 < iVar1) {
      iVar1 = GetDMScriptRoot();
      iVar1 = FUN_007e9e34(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x188),
                           in_stack_00000008);
      pcVar2 = (char *)FUN_00405454(index,*(undefined4 *)(iVar1 + 0xc));
      return pcVar2;
    }
  }
  pcVar2 = (char *)FUN_00405400(index);
  return pcVar2;
}


// ====================================================================== //
// addr:      00603aa4
// name:      GetLightPatternsCount
// signature: DWS-native: function GetLightPatternsCount : Integer
// body_size: 37
// callers (0): (none)
// callees (2): FUN_00425ddc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetLightPatternsCount : Integer */

int __stdcall GetLightPatternsCount(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_00425ddc(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x188));
    return iVar1;
  }
  return 0;
}


// ====================================================================== //
// addr:      006c450c
// name:      GetMem
// signature: DWS-native: procedure GetMem(var p: Pointer; size: Integer)
// body_size: 50
// callers (0): (none)
// callees (1): FUN_00402e7c
// ====================================================================== //


/* DWS-native: procedure GetMem(var p: Pointer; size: Integer) */

void __stdcall GetMem(undefined **p,int size)

{
  undefined *puVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_006c4537;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  puVar1 = (undefined *)FUN_00402e7c(size);
  *p = puVar1;
  *in_FS_OFFSET = uStack_1c;
  return;
}


// ====================================================================== //
// addr:      006aa844
// name:      GetMeshNameOfObjectByIndex
// signature: DWS-native: function GetMeshNameOfObjectByIndex(const racename: String; index: Integer; indexmesh: Integer): String
// body_size: 111
// callers (0): (none)
// callees (8): FUN_00405400, FUN_00405454, FUN_005658f4, FUN_00572adc, FUN_00572df0, FUN_00573a00, FUN_00710068, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetMeshNameOfObjectByIndex(const racename: String; index: Integer;
   indexmesh: Integer): String */

char * __stdcall GetMeshNameOfObjectByIndex(char *racename,int index,int indexmesh)

{
  int iVar1;
  undefined4 uVar2;
  char *pcVar3;
  int iVar4;
  undefined4 in_stack_00000010;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710068(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_00572df0(uVar2,index);
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = FUN_00572adc(iVar1,indexmesh);
  }
  pcVar3 = (char *)FUN_00405400(racename);
  if (iVar1 != 0) {
    uVar2 = FUN_00573a00(iVar1);
    iVar4 = FUN_005658f4(uVar2,in_stack_00000010);
    pcVar3 = (char *)0x0;
    if (iVar4 != 0) {
      uVar2 = FUN_00573a00(iVar1);
      iVar1 = FUN_005658f4(uVar2,in_stack_00000010);
      pcVar3 = (char *)FUN_00405454(racename,*(undefined4 *)(iVar1 + 8));
    }
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006aa8b4
// name:      GetMeshUseableOfObjectByIndex
// signature: DWS-native: function GetMeshUseableOfObjectByIndex(const racename: String; index: Integer; indexmesh: Integer): Boolean
// body_size: 95
// callers (0): (none)
// callees (6): FUN_00572adc, FUN_00572df0, FUN_00573ad8, FUN_00710068, FUN_0083e290, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetMeshUseableOfObjectByIndex(const racename: String; index: Integer;
   indexmesh: Integer): Boolean */

bool __stdcall GetMeshUseableOfObjectByIndex(char *racename,int index,int indexmesh)

{
  undefined1 uVar1;
  int iVar2;
  undefined4 uVar3;
  int iVar4;
  
  iVar2 = GetDMScriptRoot();
  uVar3 = FUN_00710068(*(undefined4 *)(iVar2 + 0x4c));
  iVar2 = FUN_00572df0(uVar3,racename);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_00572adc(iVar2,index);
  }
  uVar1 = 0;
  if (iVar2 != 0) {
    iVar4 = FUN_00573ad8(iVar2);
    if (*(int *)(iVar4 + 0x20) != 0) {
      iVar2 = FUN_00573ad8(iVar2);
      uVar1 = FUN_0083e290(*(undefined4 *)(iVar2 + 0x20),indexmesh);
    }
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006637e4
// name:      GetMinMaxGridCols
// signature: DWS-native: procedure GetMinMaxGridCols(grhandle: Integer; var mincol: Integer; var maxcol: Integer)
// body_size: 45
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetMinMaxGridCols(grhandle: Integer; var mincol: Integer; var maxcol:
   Integer) */

void __stdcall GetMinMaxGridCols(int grhandle,int *mincol,int *maxcol)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    iVar2 = *(int *)(iVar2 + 0x14);
    *mincol = *(int *)(iVar2 + 0x30);
    *maxcol = *(int *)(iVar2 + 0x34);
  }
  return;
}


// ====================================================================== //
// addr:      00674f38
// name:      GetMiniMapFrustumVisible
// signature: DWS-native: function GetMiniMapFrustumVisible(): Boolean
// body_size: 26
// callers (0): (none)
// callees (2): FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetMiniMapFrustumVisible(): Boolean */

bool __stdcall GetMiniMapFrustumVisible(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  return (bool)*(undefined1 *)(*(int *)(iVar1 + 700) + 0x1fc);
}


// ====================================================================== //
// addr:      006a916c
// name:      GetMinute
// signature: DWS-native: function GetMinute(): Integer
// body_size: 36
// callers (0): (none)
// callees (3): FUN_00705db4, FUN_00872eec, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetMinute(): Integer */

int __stdcall GetMinute(void)

{
  int iVar1;
  uint uVar2;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705db4();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    FUN_00705db4();
    uVar2 = FUN_00872eec();
    return uVar2 & 0xffff;
  }
  return 0;
}


// ====================================================================== //
// addr:      0061171c
// name:      GetMonitorDPIFromPoint
// signature: DWS-native: function GetMonitorDPIFromPoint(screenx, screeny: integer): integer
// body_size: 32
// callers (0): (none)
// callees (1): FUN_00608080
// ====================================================================== //


/* DWS-native: function GetMonitorDPIFromPoint(screenx, screeny: integer): integer */

int __stdcall GetMonitorDPIFromPoint(int screenx,int screeny)

{
  int iVar1;
  int local_c;
  int local_8;
  
  local_c = screenx;
  local_8 = screeny;
  iVar1 = FUN_00608080(&local_c);
  return iVar1;
}


// ====================================================================== //
// addr:      006a9088
// name:      GetMonth
// signature: DWS-native: function GetMonth(): Integer
// body_size: 36
// callers (0): (none)
// callees (3): FUN_00705db4, FUN_00872ec8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetMonth(): Integer */

int __stdcall GetMonth(void)

{
  int iVar1;
  uint uVar2;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705db4();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    FUN_00705db4();
    uVar2 = FUN_00872ec8();
    return uVar2 & 0xffff;
  }
  return 0;
}


// ====================================================================== //
// addr:      006c339c
// name:      GetNameByIndex
// signature: DWS-native: function GetNameByIndex(index: Integer): String
// body_size: 26
// callers (0): (none)
// callees (2): FUN_00864484, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetNameByIndex(index: Integer): String */

char * __stdcall GetNameByIndex(int index)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000008;
  
  iVar1 = GetDMScriptRoot();
  pcVar2 = (char *)FUN_00864484(*(undefined4 *)(iVar1 + 0x50),in_stack_00000008,index);
  return pcVar2;
}


// ====================================================================== //
// addr:      0068ad64
// name:      GetNearestTrackNodeHandle
// signature: DWS-native: function GetNearestTrackNodeHandle(const x, y : Float; layer : Integer) : Integer
// body_size: 43
// callers (0): (none)
// callees (3): FUN_007e5890, FUN_007e5fa8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetNearestTrackNodeHandle(const x, y : Float; layer : Integer) : Integer */

int __stdcall GetNearestTrackNodeHandle(float x,float y,int layer)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 extraout_ECX;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_007e5fa8(*(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x5c)
                      );
  iVar1 = FUN_007e5890(uVar2,layer,extraout_ECX,y,x);
  return iVar1;
}


// ====================================================================== //
// addr:      006b4be4
// name:      GetOGLTextureLODBias
// signature: DWS-native: function GetOGLTextureLODBias: Float
// body_size: 16
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function GetOGLTextureLODBias: Float */

float __stdcall GetOGLTextureLODBias(void)

{
  return *(float *)PTR_DAT_008fcce8;
}


// ====================================================================== //
// addr:      00611744
// name:      GetOSErrorMessage
// signature: DWS-native: function GetOSErrorMessage(code: integer): string
// body_size: 18
// callers (0): (none)
// callees (1): FUN_00410598
// ====================================================================== //


/* DWS-native: function GetOSErrorMessage(code: integer): string */

char * __stdcall GetOSErrorMessage(int code)

{
  char *pcVar1;
  undefined4 in_stack_00000008;
  
  pcVar1 = (char *)FUN_00410598(in_stack_00000008,code);
  return pcVar1;
}


// ====================================================================== //
// addr:      006b38d4
// name:      GetObjectBasedVisibilityCulling
// signature: DWS-native: function GetObjectBasedVisibilityCulling: Boolean
// body_size: 24
// callers (0): (none)
// callees (2): FUN_00710238, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetObjectBasedVisibilityCulling: Boolean */

bool __stdcall GetObjectBasedVisibilityCulling(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710238(*(undefined4 *)(iVar1 + 0x4c));
  return *(char *)(iVar1 + 0x149) == '\x02';
}


// ====================================================================== //
// addr:      0060de5c
// name:      GetObjectClassNameByHandle
// signature: DWS-native: function GetObjectClassNameByHandle(ahandle: Integer): String
// body_size: 68
// callers (0): (none)
// callees (3): FUN_004044c4, FUN_00405400, FUN_00405664
// ====================================================================== //


/* DWS-native: function GetObjectClassNameByHandle(ahandle: Integer): String */

char * __stdcall GetObjectClassNameByHandle(int ahandle)

{
  char *pcVar1;
  undefined4 *in_stack_00000008;
  undefined1 local_104 [256];
  
  if (((int)in_stack_00000008 < 1) || (in_stack_00000008 == (undefined4 *)0x0)) {
    pcVar1 = (char *)FUN_00405400(ahandle);
  }
  else {
    FUN_004044c4(*in_stack_00000008,local_104);
    pcVar1 = (char *)FUN_00405664(ahandle,local_104);
  }
  return pcVar1;
}


// ====================================================================== //
// addr:      0069a4f8
// name:      GetOrAddPlayerProgressSectionByInterval
// signature: DWS-native: function GetOrAddPlayerProgressSectionByInterval(plhnd, psinterval: Integer): Integer
// body_size: 40
// callers (0): (none)
// callees (3): FUN_00706180, FUN_0078dd40, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetOrAddPlayerProgressSectionByInterval(plhnd, psinterval: Integer): Integer
    */

int __stdcall GetOrAddPlayerProgressSectionByInterval(int plhnd,int psinterval)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhnd);
  if (iVar2 == 0) {
    iVar2 = -1;
  }
  else {
    iVar2 = FUN_0078dd40(*(undefined4 *)(iVar2 + 0x18),psinterval);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006de934
// name:      GetOrCreateBehaviourInertia
// signature: DWS-native: function GetOrCreateBehaviourInertia(gohnd: Integer): Integer
// body_size: 33
// callers (0): (none)
// callees (3): FUN_005f1648, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetOrCreateBehaviourInertia(gohnd: Integer): Integer */

int __stdcall GetOrCreateBehaviourInertia(int gohnd)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_005f1648();
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006deac8
// name:      GetOrCreatePFXManager
// signature: DWS-native: function GetOrCreatePFXManager(const managername: String): Integer
// body_size: 84
// callers (0): (none)
// callees (5): FUN_00425a7c, FUN_00760338, FUN_0076046c, FUN_0076088c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetOrCreatePFXManager(const managername: String): Integer */

int __stdcall GetOrCreatePFXManager(char *managername)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x88),managername);
  if (iVar1 == 0) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_0076088c(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x88));
    FUN_00760338(iVar1,managername);
  }
  iVar1 = FUN_00425a7c(iVar1);
  return iVar1;
}


// ====================================================================== //
// addr:      0068afac
// name:      GetOrCreateTrackNodeList
// signature: DWS-native: function GetOrCreateTrackNodeList(index : Integer) : Integer
// body_size: 62
// callers (0): (none)
// callees (3): FUN_007e5f5c, FUN_007e5f80, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetOrCreateTrackNodeList(index : Integer) : Integer */

int __stdcall GetOrCreateTrackNodeList(int index)

{
  int iVar1;
  int iVar2;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = *(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x5c);
  if ((index < 0) || (*(int *)(iVar1 + 0xc) <= index)) {
    iVar2 = FUN_007e5f80(iVar1);
  }
  else {
    iVar2 = FUN_007e5f5c(iVar1,index);
    *(int *)(iVar1 + 0x1c) = index;
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006b89b0
// name:      GetPerfLanRecv
// signature: DWS-native: function GetPerfLanRecv(index: integer): Float
// body_size: 43
// callers (0): (none)
// callees (3): FUN_005bbcc0, FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPerfLanRecv(index: integer): Float */

float __stdcall GetPerfLanRecv(int index)

{
  int iVar1;
  float fVar2;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  fVar2 = (float)FUN_005bbcc0(*(undefined4 *)(iVar1 + 0x134),index);
  return fVar2;
}


// ====================================================================== //
// addr:      006b8984
// name:      GetPerfLanSend
// signature: DWS-native: function GetPerfLanSend(index: integer): Float
// body_size: 43
// callers (0): (none)
// callees (3): FUN_005bbcc0, FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPerfLanSend(index: integer): Float */

float __stdcall GetPerfLanSend(int index)

{
  int iVar1;
  float fVar2;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  fVar2 = (float)FUN_005bbcc0(*(undefined4 *)(iVar1 + 0x130),index);
  return fVar2;
}


// ====================================================================== //
// addr:      006b8958
// name:      GetPerfProgress
// signature: DWS-native: function GetPerfProgress(index: integer): Float
// body_size: 43
// callers (0): (none)
// callees (3): FUN_005bbcc0, FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPerfProgress(index: integer): Float */

float __stdcall GetPerfProgress(int index)

{
  int iVar1;
  float fVar2;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  fVar2 = (float)FUN_005bbcc0(*(undefined4 *)(iVar1 + 300),index);
  return fVar2;
}


// ====================================================================== //
// addr:      006b892c
// name:      GetPerfRender
// signature: DWS-native: function GetPerfRender(index: integer): Float
// body_size: 43
// callers (0): (none)
// callees (3): FUN_005bbcc0, FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPerfRender(index: integer): Float */

float __stdcall GetPerfRender(int index)

{
  int iVar1;
  float fVar2;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  fVar2 = (float)FUN_005bbcc0(*(undefined4 *)(iVar1 + 0x128),index);
  return fVar2;
}


// ====================================================================== //
// addr:      006b8900
// name:      GetPerfTotal
// signature: DWS-native: function GetPerfTotal(index: integer): Float
// body_size: 43
// callers (0): (none)
// callees (3): FUN_005bbcc0, FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPerfTotal(index: integer): Float */

float __stdcall GetPerfTotal(int index)

{
  int iVar1;
  float fVar2;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  fVar2 = (float)FUN_005bbcc0(*(undefined4 *)(iVar1 + 0x124),index);
  return fVar2;
}


// ====================================================================== //
// addr:      006b3dac
// name:      GetPerformanceView
// signature: DWS-native: procedure GetPerformanceView(var atotal, arender, aprogress, alansend, alanrecv: Boolean)
// body_size: 115
// callers (0): (none)
// callees (2): FUN_007101ec, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetPerformanceView(var atotal, arender, aprogress, alansend, alanrecv:
   Boolean) */

void __stdcall
GetPerformanceView(bool *atotal,bool arender,bool aprogress,bool alansend,bool alanrecv)

{
  int iVar1;
  undefined3 in_stack_00000009;
  undefined3 in_stack_0000000d;
  undefined3 in_stack_00000011;
  undefined3 in_stack_00000015;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101ec(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = *(int *)(iVar1 + 0x34);
  *atotal = *(bool *)(*(int *)(iVar1 + 0x124) + 100);
  *_arender = *(undefined1 *)(*(int *)(iVar1 + 0x128) + 100);
  *_aprogress = *(undefined1 *)(*(int *)(iVar1 + 300) + 100);
  if (*(int *)(iVar1 + 0x130) == 0) {
    *_alansend = 0;
  }
  else {
    *_alansend = *(undefined1 *)(*(int *)(iVar1 + 0x130) + 100);
  }
  if (*(int *)(iVar1 + 0x134) == 0) {
    *_alanrecv = 0;
  }
  else {
    *_alanrecv = *(undefined1 *)(*(int *)(iVar1 + 0x134) + 100);
  }
  return;
}


// ====================================================================== //
// addr:      006ac65c
// name:      GetPickPosition
// signature: DWS-native: procedure GetPickPosition(var x: Float; var y: Float; var z: Float)
// body_size: 67
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetPickPosition(var x: Float; var y: Float; var z: Float) */

void __stdcall GetPickPosition(float *x,float *y,float *z)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  *x = *(float *)(*(int *)(iVar1 + 0x4c) + 0xc4);
  iVar1 = GetDMScriptRoot();
  *y = *(float *)(*(int *)(iVar1 + 0x4c) + 0xcc);
  iVar1 = GetDMScriptRoot();
  *z = -*(float *)(*(int *)(iVar1 + 0x4c) + 200);
  return;
}


// ====================================================================== //
// addr:      006b22f0
// name:      GetPointDecalDistance
// signature: DWS-native: function GetPointDecalDistance(const dhandle: Integer; const x, y: Float): Float
// body_size: 248
// callers (0): (none)
// callees (11): FUN_004a2144, FUN_004a2338, FUN_004a2504, FUN_004a368c, FUN_004a3c30, FUN_004a5ad4, FUN_004a64e4, FUN_00706364, ... +3 more
// ====================================================================== //


/* DWS-native: function GetPointDecalDistance(const dhandle: Integer; const x, y: Float): Float */

float __stdcall GetPointDecalDistance(int dhandle,float x,float y)

{
  float fVar1;
  undefined4 uVar2;
  int iVar3;
  undefined1 local_50 [12];
  undefined1 local_44 [12];
  undefined1 local_38 [12];
  undefined1 local_2c [12];
  undefined1 local_20 [12];
  undefined1 local_14 [16];
  
  fVar1 = (float)GetDMScriptRoot();
  if (*(int *)((int)fVar1 + 0x4c) != 0) {
    uVar2 = GetDMScriptRoot();
    iVar3 = FUN_00706364(uVar2,dhandle);
    fVar1 = 0.0;
    if (iVar3 != 0) {
      FUN_00890d28(*(undefined4 *)(iVar3 + 0x44),local_14);
      FUN_0080a2d4(iVar3);
      FUN_004a64e4();
      FUN_00890d28(*(undefined4 *)(iVar3 + 0x48),local_50);
      FUN_004a3c30(local_50,local_38);
      FUN_004a368c(local_38,local_50);
      FUN_004a2338(local_14,local_50,local_20);
      FUN_004a368c(local_38,local_50);
      FUN_004a2504(local_14,local_50,local_2c);
      FUN_004a2144(local_44);
      fVar1 = (float)FUN_004a5ad4(local_44,local_20,local_2c);
    }
  }
  return fVar1;
}


// ====================================================================== //
// addr:      006bbe50
// name:      GetPosSoundManagerListenerAsObject
// signature: DWS-native: procedure GetPosSoundManagerListenerAsObject(var x : Float; var y : Float; var z : Float)
// body_size: 97
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetPosSoundManagerListenerAsObject(var x : Float; var y : Float; var z :
   Float) */

void __stdcall GetPosSoundManagerListenerAsObject(float *x,float *y,float *z)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *x = *(float *)(*(int *)(*(int *)(iVar1 + 0xc0) + 0x44) + 0x1c);
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *y = *(float *)(*(int *)(*(int *)(iVar1 + 0xc0) + 0x44) + 0x20);
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *z = *(float *)(*(int *)(*(int *)(iVar1 + 0xc0) + 0x44) + 0x24);
  return;
}


// ====================================================================== //
// addr:      006b1c8c
// name:      GetPresetByParams
// signature: DWS-native: function GetPresetByParams(const zoneindex: Integer; const minheight, maxheight, angle: Float): Integer
// body_size: 71
// callers (0): (none)
// callees (3): FUN_007319c0, FUN_00731b48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPresetByParams(const zoneindex: Integer; const minheight, maxheight,
   angle: Float): Integer */

int __stdcall GetPresetByParams(int zoneindex,float minheight,float maxheight,float angle)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) == 0) {
    iVar1 = -1;
  }
  else {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_00731b48(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x1a8) + 0x4c),zoneindex)
    ;
    if (iVar1 == 0) {
      iVar1 = -1;
    }
    else {
      iVar1 = FUN_007319c0();
    }
  }
  return iVar1;
}


// ====================================================================== //
// addr:      006116fc
// name:      GetPrimaryMonitorDPI
// signature: DWS-native: function GetPrimaryMonitorDPI: integer
// body_size: 6
// callers (0): (none)
// callees (1): FUN_00607ec4
// ====================================================================== //


/* DWS-native: function GetPrimaryMonitorDPI: integer */

int __stdcall GetPrimaryMonitorDPI(void)

{
  int iVar1;
  
  iVar1 = FUN_00607ec4();
  return iVar1;
}


// ====================================================================== //
// addr:      004013b0
// name:      GetProcAddress
// signature: (none)
// body_size: 6
// callers (1): FUN_00406fd8
// callees (0): (none)
// ====================================================================== //


bool __stdcall GetProcAddress(int handle,char *funcname,undefined **addr)

{
  bool bVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004013b0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  bVar1 = GetProcAddress(handle,funcname,addr);
  return bVar1;
}


// ====================================================================== //
// addr:      004013b0
// name:      GetProcAddress
// signature: (none)
// body_size: 6
// callers (1): FUN_00406fd8
// callees (0): (none)
// ====================================================================== //


bool __stdcall GetProcAddress(int handle,char *funcname,undefined **addr)

{
  bool bVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004013b0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  bVar1 = GetProcAddress(handle,funcname,addr);
  return bVar1;
}


// ====================================================================== //
// addr:      004013b0
// name:      GetProcAddress
// signature: (none)
// body_size: 6
// callers (1): FUN_00406fd8
// callees (0): (none)
// ====================================================================== //


bool __stdcall GetProcAddress(int handle,char *funcname,undefined **addr)

{
  bool bVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004013b0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  bVar1 = GetProcAddress(handle,funcname,addr);
  return bVar1;
}


// ====================================================================== //
// addr:      00611260
// name:      GetProcessDEPEnabled
// signature: DWS-native: function GetProcessDEPEnabled: boolean
// body_size: 8
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function GetProcessDEPEnabled: boolean */

bool __stdcall GetProcessDEPEnabled(void)

{
  return (bool)*PTR_DAT_008fc68c;
}


// ====================================================================== //
// addr:      00611278
// name:      GetProcessID
// signature: DWS-native: function GetProcessID(const processname: string; var processid: integer): boolean
// body_size: 256
// callers (0): (none)
// callees (8): CloseHandle, FUN_00404e00, FUN_00405400, FUN_00405670, FUN_0040bf2c, FUN_0060624c, FUN_0060626c, FUN_0060628c
// ====================================================================== //


/* DWS-native: function GetProcessID(const processname: string; var processid: integer): boolean */

bool __stdcall GetProcessID(char *processname,int *processid)

{
  undefined1 *puVar1;
  char cVar2;
  undefined1 uVar3;
  int iVar4;
  BOOL BVar5;
  undefined4 *in_FS_OFFSET;
  undefined4 uStackY_168;
  undefined4 uStack_15c;
  undefined1 *puStack_158;
  undefined1 *puStack_154;
  undefined4 local_150;
  undefined1 *puStack_14c;
  undefined1 *puStack_148;
  undefined4 local_138;
  undefined4 local_134 [2];
  int local_12c;
  undefined1 local_110 [260];
  HANDLE local_c;
  undefined1 local_5;
  
  puStack_148 = &stack0xfffffffc;
  puStack_154 = &stack0xfffffffc;
  local_138 = 0;
  puStack_14c = &LAB_00611393;
  local_150 = *in_FS_OFFSET;
  *in_FS_OFFSET = &local_150;
  local_5 = 0;
  puStack_158 = &LAB_00611370;
  uStack_15c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_15c;
  local_c = (HANDLE)FUN_0060624c(2,0);
  if (local_c == (HANDLE)0x0) {
    *in_FS_OFFSET = uStack_15c;
  }
  else {
    uStackY_168 = *in_FS_OFFSET;
    *in_FS_OFFSET = &uStackY_168;
    local_134[0] = 0x128;
    iVar4 = FUN_0060626c(local_c,local_134);
    if (iVar4 != 0) {
      do {
        FUN_00405670(&local_138,local_110,0x104);
        cVar2 = FUN_0040bf2c(local_138,processname);
        if (cVar2 != '\0') {
          *processid = local_12c;
          local_5 = 1;
          break;
        }
        iVar4 = FUN_0060628c(local_c,local_134);
      } while (iVar4 != 0);
      *in_FS_OFFSET = uStackY_168;
      uStackY_168 = 0x61135e;
      BVar5 = CloseHandle(local_c);
      return SUB41(BVar5,0);
    }
    FUN_00404e00();
    *in_FS_OFFSET = uStack_15c;
  }
  puVar1 = puStack_148;
  *in_FS_OFFSET = local_150;
  puStack_148 = &LAB_0061139a;
  puStack_14c = (undefined1 *)0x611392;
  uVar3 = FUN_00405400(&local_138,local_150,puVar1);
  return (bool)uVar3;
}


// ====================================================================== //
// addr:      006116c0
// name:      GetProcessMemoryInfo
// signature: DWS-native: function GetProcessMemoryInfo: integer
// body_size: 18
// callers (0): (none)
// callees (1): FUN_008921b4
// ====================================================================== //


/* DWS-native: function GetProcessMemoryInfo: integer */

int __stdcall GetProcessMemoryInfo(void)

{
  int iVar1;
  
  iVar1 = FUN_008921b4();
  if (iVar1 < 0) {
    iVar1 = iVar1 + 0x3ff;
  }
  return iVar1 >> 10;
}


// ====================================================================== //
// addr:      0069a6c0
// name:      GetProgressMaxDisabled
// signature: DWS-native: function GetProgressMaxDisabled: Boolean
// body_size: 17
// callers (0): (none)
// callees (2): GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function GetProgressMaxDisabled: Boolean */

bool __stdcall GetProgressMaxDisabled(void)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  return (bool)*(undefined1 *)(iVar1 + 0xac);
}


// ====================================================================== //
// addr:      0069a688
// name:      GetProgressPlayersPerformance
// signature: DWS-native: function GetProgressPlayersPerformance: Float
// body_size: 26
// callers (0): (none)
// callees (2): GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function GetProgressPlayersPerformance: Float */

float __stdcall GetProgressPlayersPerformance(void)

{
  float fVar1;
  
  GetDMScriptRoot();
  fVar1 = (float)GetPlayersCollection();
  return fVar1;
}


// ====================================================================== //
// addr:      0069a658
// name:      GetProgressPlayersPriority
// signature: DWS-native: function GetProgressPlayersPriority: Integer
// body_size: 19
// callers (0): (none)
// callees (3): FUN_0078fad4, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function GetProgressPlayersPriority: Integer */

int __stdcall GetProgressPlayersPriority(void)

{
  uint uVar1;
  
  GetDMScriptRoot();
  GetPlayersCollection();
  uVar1 = FUN_0078fad4();
  return uVar1 & 0x7f;
}


// ====================================================================== //
// addr:      0069a62c
// name:      GetProgressPlayersThread
// signature: DWS-native: function GetProgressPlayersThread: Boolean
// body_size: 16
// callers (0): (none)
// callees (3): FUN_0078fac8, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function GetProgressPlayersThread: Boolean */

bool __stdcall GetProgressPlayersThread(void)

{
  bool bVar1;
  
  GetDMScriptRoot();
  GetPlayersCollection();
  bVar1 = (bool)FUN_0078fac8();
  return bVar1;
}


// ====================================================================== //
// addr:      006acca8
// name:      GetProgressingPauseMode
// signature: DWS-native: function GetProgressingPauseMode:Boolean
// body_size: 14
// callers (0): (none)
// callees (2): FUN_007175c0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetProgressingPauseMode:Boolean */

bool __stdcall GetProgressingPauseMode(void)

{
  undefined1 uVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  uVar1 = FUN_007175c0(*(undefined4 *)(iVar2 + 0x4c));
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006aa624
// name:      GetRaceNameByIndex
// signature: DWS-native: function GetRaceNameByIndex(index: Integer): String
// body_size: 60
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00405454, FUN_00572ddc, FUN_00710068, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetRaceNameByIndex(index: Integer): String */

char * __stdcall GetRaceNameByIndex(int index)

{
  int iVar1;
  undefined4 uVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710068(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_00572ddc(uVar2,in_stack_00000008);
  if (iVar1 == 0) {
    pcVar3 = (char *)FUN_00405400(index);
  }
  else {
    pcVar3 = (char *)FUN_00405454(index,*(undefined4 *)(iVar1 + 0x10));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006aa6cc
// name:      GetRadiusBoxOfObjectByIndex
// signature: DWS-native: function GetRadiusBoxOfObjectByIndex(const racename: String; index: Integer): Float
// body_size: 239
// callers (0): (none)
// callees (7): FUN_004a6d7c, FUN_00572adc, FUN_00572df0, FUN_00573a00, FUN_00573ad8, FUN_00710068, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetRadiusBoxOfObjectByIndex(const racename: String; index: Integer): Float
    */

float __stdcall GetRadiusBoxOfObjectByIndex(char *racename,int index)

{
  int iVar1;
  undefined4 uVar2;
  int *piVar3;
  int iVar4;
  float fVar5;
  float local_18;
  float local_14;
  float local_10;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710068(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_00572df0(uVar2,racename);
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = FUN_00572adc(iVar1,index);
  }
  if (iVar1 == 0) {
    fVar5 = 0.0;
  }
  else {
    piVar3 = (int *)FUN_00573a00(iVar1);
    (**(code **)(*piVar3 + 0x54))(piVar3,&local_18);
    iVar4 = FUN_00573ad8(iVar1);
    if (*(int *)(iVar4 + 0x40) != 0) {
      iVar4 = FUN_00573ad8(iVar1);
      fVar5 = *(float *)(*(int *)(iVar4 + 0x40) + 0xc);
      iVar4 = FUN_00573ad8(iVar1);
      local_18 = fVar5 * local_18 * *(float *)(*(int *)(iVar4 + 0x40) + 0x24);
      iVar4 = FUN_00573ad8(iVar1);
      fVar5 = *(float *)(*(int *)(iVar4 + 0x40) + 0x10);
      iVar4 = FUN_00573ad8(iVar1);
      local_14 = fVar5 * local_14 * *(float *)(*(int *)(iVar4 + 0x40) + 0x24);
      iVar4 = FUN_00573ad8(iVar1);
      fVar5 = *(float *)(*(int *)(iVar4 + 0x40) + 0x14);
      iVar1 = FUN_00573ad8(iVar1);
      local_10 = fVar5 * local_10 * *(float *)(*(int *)(iVar1 + 0x40) + 0x24);
    }
    fVar5 = (float)FUN_004a6d7c(&local_18);
  }
  return fVar5;
}


// ====================================================================== //
// addr:      006aaed8
// name:      GetRayCastIntersectGameObject
// signature: DWS-native: function GetRayCastIntersectGameObject(start_x, start_y, start_z: Float; end_x, end_y, end_z: Float; var int_x, int_y, int_z: Float): Integer
// body_size: 166
// callers (0): (none)
// callees (2): FUN_0073fa38, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetRayCastIntersectGameObject(start_x, start_y, start_z: Float; end_x,
   end_y, end_z: Float; var int_x, int_y, int_z: Float): Integer */

int __stdcall
GetRayCastIntersectGameObject
          (float start_x,float start_y,float start_z,float end_x,float end_y,float end_z,
          float *int_x,float int_y,float int_z)

{
  undefined4 uVar1;
  int iVar2;
  float *pfVar3;
  int *piVar4;
  float *pfVar5;
  float local_2c;
  float local_28;
  float local_24;
  float local_20;
  float local_1c;
  float local_18;
  float local_14;
  float local_10;
  float local_c;
  int local_8;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(iVar2 + 0x4c) + 0x68) == 0) {
    local_8 = 0;
  }
  else {
    local_14 = start_x;
    local_10 = start_y;
    local_c = start_z;
    local_20 = end_x;
    local_1c = end_y;
    local_18 = end_z;
    local_2c = end_x;
    local_28 = end_y;
    local_24 = end_z;
    pfVar5 = &local_20;
    piVar4 = &local_8;
    pfVar3 = &local_2c;
    iVar2 = GetDMScriptRoot();
    uVar1 = *(undefined4 *)(iVar2 + 0x5c);
    iVar2 = GetDMScriptRoot();
    FUN_0073fa38(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x68),uVar1,&local_14,pfVar3,piVar4,pfVar5
                );
    *int_x = local_2c;
    *(float *)int_y = local_28;
    *(float *)int_z = local_24;
    if (local_8 == 0) {
      local_8 = 0;
    }
  }
  return local_8;
}


// ====================================================================== //
// addr:      006aadd4
// name:      GetRayCastIntersectGameObjectFromMouseRay
// signature: DWS-native: function GetRayCastIntersectGameObjectFromMouseRay(): Integer
// body_size: 257
// callers (0): (none)
// callees (9): FUN_004a215c, FUN_004a27a4, FUN_004ca428, FUN_004d1b94, FUN_00510528, FUN_0057c968, FUN_00710280, FUN_0073fa38, ... +1 more
// ====================================================================== //


/* DWS-native: function GetRayCastIntersectGameObjectFromMouseRay(): Integer */

int __stdcall GetRayCastIntersectGameObjectFromMouseRay(void)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  undefined1 *puVar4;
  int *piVar5;
  undefined4 *puVar6;
  int local_50;
  undefined1 local_4c [12];
  undefined4 local_40;
  undefined4 local_3c;
  undefined4 local_38;
  undefined1 local_34 [12];
  undefined1 local_28 [16];
  undefined4 local_18;
  undefined4 local_14;
  undefined4 local_10;
  undefined1 local_c [12];
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) == 0) {
    local_50 = 0;
  }
  else {
    iVar1 = GetDMScriptRoot();
    uVar2 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
    FUN_004ca428(uVar2,local_28);
    FUN_004a215c(local_28,local_4c);
    puVar6 = &local_40;
    iVar1 = GetDMScriptRoot();
    uVar3 = FUN_0057c968(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x54));
    iVar1 = GetDMScriptRoot();
    uVar2 = *(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x98);
    iVar1 = GetDMScriptRoot();
    FUN_004d1b94(uVar3,*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x94),uVar2,puVar6);
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
    uVar2 = *(undefined4 *)(iVar1 + 0xa4);
    FUN_00510528(local_4c,&local_40,local_c,uVar2);
    FUN_004a27a4(local_4c,local_c,&local_18,uVar2);
    piVar5 = &local_50;
    local_40 = local_18;
    local_3c = local_14;
    local_38 = local_10;
    puVar6 = &local_40;
    puVar4 = local_34;
    iVar1 = GetDMScriptRoot();
    uVar2 = *(undefined4 *)(iVar1 + 0x5c);
    iVar1 = GetDMScriptRoot();
    FUN_0073fa38(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x68),uVar2,local_4c,puVar4,piVar5,puVar6)
    ;
    if (local_50 == 0) {
      local_50 = 0;
    }
  }
  return local_50;
}


// ====================================================================== //
// addr:      006ac864
// name:      GetRealTime
// signature: DWS-native: function GetRealTime(): Float
// body_size: 15
// callers (0): (none)
// callees (1): FUN_0040eff4
// ====================================================================== //


/* DWS-native: function GetRealTime(): Float */

float __stdcall GetRealTime(void)

{
  float fVar1;
  
  fVar1 = (float)FUN_0040eff4();
  return fVar1;
}


// ====================================================================== //
// addr:      0067682c
// name:      GetRegisterGUIShortcut
// signature: DWS-native: function GetRegisterGUIShortcut(const name: String): String
// body_size: 68
// callers (0): (none)
// callees (4): FUN_00405454, FUN_00710248, FUN_00770440, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetRegisterGUIShortcut(const name: String): String */

char * __stdcall GetRegisterGUIShortcut(char *name)

{
  int iVar1;
  undefined4 uVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_00770440(uVar2,in_stack_00000008);
  if (iVar1 == 0) {
    pcVar3 = (char *)FUN_00405454(name,*(undefined4 *)PTR_DAT_008fc930);
  }
  else {
    pcVar3 = (char *)FUN_00405454(name,*(undefined4 *)(iVar1 + 8));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006b2284
// name:      GetRiverMapValue
// signature: DWS-native: function GetRiverMapValue(const i, j: Integer): Boolean
// body_size: 105
// callers (0): (none)
// callees (2): FUN_0071b8dc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetRiverMapValue(const i, j: Integer): Boolean */

bool __stdcall GetRiverMapValue(int i,int j)

{
  int iVar1;
  uint uVar2;
  
  iVar1 = GetDMScriptRoot();
  if ((((*(int *)(iVar1 + 0x4c) != 0) && (-1 < i)) &&
      (iVar1 = GetDMScriptRoot(), i < *(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 8))) &&
     ((-1 < j &&
      (iVar1 = GetDMScriptRoot(), j < *(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0xc))))) {
    iVar1 = GetDMScriptRoot();
    uVar2 = FUN_0071b8dc(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x1b0),i,j);
    return uVar2 < 0x80000000;
  }
  return true;
}


// ====================================================================== //
// addr:      006afb48
// name:      GetSSAOEnable
// signature: DWS-native: function GetSSAOEnable(): Boolean
// body_size: 34
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetSSAOEnable(): Boolean */

bool __stdcall GetSSAOEnable(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
    return (bool)*(undefined1 *)(iVar1 + 0x161);
  }
  return false;
}


// ====================================================================== //
// addr:      006ac874
// name:      GetSeasonType
// signature: DWS-native: function GetSeasonType(): Integer
// body_size: 39
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetSeasonType(): Integer */

int __stdcall GetSeasonType(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x18) != 0) {
    iVar1 = GetDMScriptRoot();
    return (uint)*(byte *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x18) + 0x18);
  }
  return 0;
}


// ====================================================================== //
// addr:      006a91b8
// name:      GetSecond
// signature: DWS-native: function GetSecond(): Integer
// body_size: 36
// callers (0): (none)
// callees (3): FUN_00705db4, FUN_00872ef8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetSecond(): Integer */

int __stdcall GetSecond(void)

{
  int iVar1;
  uint uVar2;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705db4();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    FUN_00705db4();
    uVar2 = FUN_00872ef8();
    return uVar2 & 0xffff;
  }
  return 0;
}


// ====================================================================== //
// addr:      0060355c
// name:      GetSkyDomeActive
// signature: DWS-native: function GetSkyDomeActive(): Boolean
// body_size: 46
// callers (0): (none)
// callees (2): FUN_00705e08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetSkyDomeActive(): Boolean */

bool __stdcall GetSkyDomeActive(void)

{
  int iVar1;
  undefined1 unaff_BL;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e08();
  if (*(int *)(iVar1 + 0xb4) != 0) {
    GetDMScriptRoot();
    iVar1 = FUN_00705e08();
    unaff_BL = *(undefined1 *)(*(int *)(iVar1 + 0xac) + 0xb1);
  }
  return (bool)unaff_BL;
}


// ====================================================================== //
// addr:      006034f8
// name:      GetSkyDomeVisible
// signature: DWS-native: function GetSkyDomeVisible(): Boolean
// body_size: 46
// callers (0): (none)
// callees (2): FUN_00705e08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetSkyDomeVisible(): Boolean */

bool __stdcall GetSkyDomeVisible(void)

{
  int iVar1;
  undefined1 unaff_BL;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e08();
  if (*(int *)(iVar1 + 0xac) != 0) {
    GetDMScriptRoot();
    iVar1 = FUN_00705e08();
    unaff_BL = *(undefined1 *)(*(int *)(iVar1 + 0xac) + 0xb0);
  }
  return (bool)unaff_BL;
}


// ====================================================================== //
// addr:      006c5554
// name:      GetStreamSizeTypeBase
// signature: DWS-native: function GetStreamSizeTypeBase(const typ, addr: Pointer; const nam: String; const sm: Integer; useproc: boolean): Integer
// body_size: 35
// callers (0): (none)
// callees (2): FUN_0070b220, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetStreamSizeTypeBase(const typ, addr: Pointer; const nam: String; const sm:
   Integer; useproc: boolean): Integer */

int __stdcall GetStreamSizeTypeBase(undefined *typ,undefined *addr,char *nam,int sm,bool useproc)

{
  uint uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar1 = (uint)useproc;
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_0070b220(uVar2,typ,addr,uVar1,sm,nam);
  return iVar3;
}


// ====================================================================== //
// addr:      00611258
// name:      GetSystemDEPPolicy
// signature: DWS-native: function GetSystemDEPPolicy: integer
// body_size: 8
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function GetSystemDEPPolicy: integer */

int __stdcall GetSystemDEPPolicy(void)

{
  return *(int *)PTR_DAT_008fc778;
}


// ====================================================================== //
// addr:      006c545c
// name:      GetTagObjectByStateMachine
// signature: DWS-native: function GetTagObjectByStateMachine(const smhnd: Integer): Integer
// body_size: 31
// callers (0): (none)
// callees (2): FUN_00706000, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetTagObjectByStateMachine(const smhnd: Integer): Integer */

int __stdcall GetTagObjectByStateMachine(int smhnd)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706000(uVar1,smhnd);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0x10);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006afc8c
// name:      GetTextureFilteringQuality
// signature: DWS-native: function GetTextureFilteringQuality: String
// body_size: 75
// callers (0): (none)
// callees (3): FUN_00405454, FUN_0057d3a0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetTextureFilteringQuality: String */

char * __stdcall GetTextureFilteringQuality(void)

{
  int iVar1;
  uint uVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) == 0) {
    pcVar3 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)PTR_PTR_008fc2a4);
  }
  else {
    iVar1 = GetDMScriptRoot();
    uVar2 = FUN_0057d3a0(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x54));
    pcVar3 = (char *)FUN_00405454(in_stack_00000004,
                                  *(undefined4 *)(PTR_PTR_008fc2a4 + (uVar2 & 0x7f) * 4));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006b1d0c
// name:      GetTileIndex
// signature: DWS-native: function GetTileIndex(const i, j: Integer): Integer
// body_size: 66
// callers (0): (none)
// callees (3): FUN_007101f8, FUN_0082ec5c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetTileIndex(const i, j: Integer): Integer */

int __stdcall GetTileIndex(int i,int j)

{
  int iVar1;
  uint uVar2;
  byte *pbVar3;
  byte local_1c [24];
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) == 0) {
    uVar2 = 0;
  }
  else {
    pbVar3 = local_1c;
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_007101f8(*(undefined4 *)(iVar1 + 0x4c));
    FUN_0082ec5c(*(undefined4 *)(iVar1 + 200),i,j,pbVar3);
    uVar2 = (uint)local_1c[0];
  }
  return uVar2;
}


// ====================================================================== //
// addr:      006b1d84
// name:      GetTileName
// signature: DWS-native: function GetTileName(const i, j: Integer): String
// body_size: 113
// callers (0): (none)
// callees (7): FUN_00405400, FUN_00405454, FUN_00576e34, FUN_007101f8, FUN_0082e2f4, FUN_0082ec5c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetTileName(const i, j: Integer): String */

char * __stdcall GetTileName(int i,int j)

{
  int iVar1;
  undefined4 uVar2;
  char *pcVar3;
  undefined4 in_stack_0000000c;
  undefined1 *puVar4;
  undefined1 local_1c [24];
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) == 0) {
    pcVar3 = (char *)FUN_00405400(i);
  }
  else {
    puVar4 = local_1c;
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_007101f8(*(undefined4 *)(iVar1 + 0x4c));
    FUN_0082ec5c(*(undefined4 *)(iVar1 + 200),j,in_stack_0000000c,puVar4);
    iVar1 = GetDMScriptRoot();
    uVar2 = FUN_00576e34(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x18));
    iVar1 = FUN_0082e2f4(uVar2,local_1c[0]);
    pcVar3 = (char *)FUN_00405454(i,*(undefined4 *)(iVar1 + 0x18));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006ac638
// name:      GetTimeSpeedFactor
// signature: DWS-native: function GetTimeSpeedFactor(): Float
// body_size: 34
// callers (0): (none)
// callees (3): FUN_00710228, FUN_00872e90, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetTimeSpeedFactor(): Float */

float __stdcall GetTimeSpeedFactor(void)

{
  int iVar1;
  float fVar2;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710228(*(undefined4 *)(iVar1 + 0x4c));
  fVar2 = (float)FUN_00872e90(*(undefined4 *)(iVar1 + 0xa4));
  return fVar2;
}


// ====================================================================== //
// addr:      006ac778
// name:      GetTotalTime
// signature: DWS-native: function GetTotalTime(): Float
// body_size: 122
// callers (0): (none)
// callees (3): FUN_00872ce4, FUN_00872e1c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetTotalTime(): Float */

float __stdcall GetTotalTime(void)

{
  float fVar1;
  int iVar2;
  
  fVar1 = (float)GetDMScriptRoot();
  if (*(int *)((int)fVar1 + 0x4c) != 0) {
    iVar2 = GetDMScriptRoot();
    if (*(char *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0xf1) == '\x01') {
      FUN_00872ce4();
      FUN_00872e1c();
      iVar2 = GetDMScriptRoot();
      fVar1 = *(float *)(*(int *)(iVar2 + 0x4c) + 0x6c);
    }
    else {
      FUN_00872ce4();
      FUN_00872e1c();
      iVar2 = GetDMScriptRoot();
      fVar1 = *(float *)(*(int *)(iVar2 + 0x4c) + 0x6c);
    }
  }
  return fVar1;
}


// ====================================================================== //
// addr:      0060fa4c
// name:      GetTriangleArea
// signature: DWS-native: function GetTriangleArea(const x0, y0, x1, y1, x2, y2: Float): Float
// body_size: 81
// callers (0): (none)
// callees (2): FUN_004a2144, FUN_004a6d20
// ====================================================================== //


/* DWS-native: function GetTriangleArea(const x0, y0, x1, y1, x2, y2: Float): Float */

float __stdcall GetTriangleArea(float x0,float y0,float x1,float y1,float x2,float y2)

{
  float fVar1;
  undefined4 in_ECX;
  undefined4 in_EDX;
  undefined1 local_2c [12];
  undefined1 local_20 [12];
  undefined1 local_14 [16];
  
  FUN_004a2144(local_14,in_EDX,in_ECX,y0,0,x0);
  FUN_004a2144(local_20);
  FUN_004a2144(local_2c);
  fVar1 = (float)FUN_004a6d20(local_14,local_20,local_2c);
  return fVar1;
}


// ====================================================================== //
// addr:      0060f998
// name:      GetTriangleCircleCenter
// signature: DWS-native: function GetTriangleCircleCenter(const x1, y1, x2, y2, x3, y3: Float; var xc, yc: Float): Boolean
// body_size: 36
// callers (0): (none)
// callees (1): FUN_00510c60
// ====================================================================== //


/* DWS-native: function GetTriangleCircleCenter(const x1, y1, x2, y2, x3, y3: Float; var xc, yc:
   Float): Boolean */

bool __stdcall
GetTriangleCircleCenter(float x1,float y1,float x2,float y2,float x3,float y3,float *xc,float yc)

{
  undefined1 uVar1;
  undefined4 in_ECX;
  
  uVar1 = FUN_00510c60(xc,yc,in_ECX,y3,x3,y2,x2,y1,x1);
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      0060f9bc
// name:      GetTriangleCircleCenterTouchSides
// signature: DWS-native: function GetTriangleCircleCenterTouchSides(const x1, y1, x2, y2, x3, y3: Float; var xc, yc: Float): Boolean
// body_size: 36
// callers (0): (none)
// callees (1): FUN_00510d6c
// ====================================================================== //


/* DWS-native: function GetTriangleCircleCenterTouchSides(const x1, y1, x2, y2, x3, y3: Float; var
   xc, yc: Float): Boolean */

bool __stdcall
GetTriangleCircleCenterTouchSides
          (float x1,float y1,float x2,float y2,float x3,float y3,float *xc,float yc)

{
  undefined1 uVar1;
  undefined4 in_ECX;
  
  uVar1 = FUN_00510d6c(xc,yc,in_ECX,y3,x3,y2,x2,y1,x1);
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006c5510
// name:      GetTypeBaseByTypeName
// signature: DWS-native: function GetTypeBaseByTypeName(const typnam: String; const findinserialtypes: Boolean): Pointer
// body_size: 65
// callers (0): (none)
// callees (2): FUN_0051fcb0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetTypeBaseByTypeName(const typnam: String; const findinserialtypes:
   Boolean): Pointer */

undefined * __stdcall GetTypeBaseByTypeName(char *typnam,bool findinserialtypes)

{
  undefined4 uVar1;
  undefined *puVar2;
  int iVar3;
  
  if (findinserialtypes) {
    iVar3 = GetDMScriptRoot();
    if (*(int *)(iVar3 + 0xb4) == 0) {
      puVar2 = (undefined *)0x0;
    }
    else {
      iVar3 = GetDMScriptRoot();
      puVar2 = (undefined *)FUN_0051fcb0(*(undefined4 *)(iVar3 + 0xb4),typnam);
    }
  }
  else {
    uVar1 = GetDMScriptRoot();
    puVar2 = (undefined *)FUN_0051fcb0(uVar1,typnam);
  }
  return puVar2;
}


// ====================================================================== //
// addr:      006c54e8
// name:      GetTypeNameByTypeBase
// signature: DWS-native: function GetTypeNameByTypeBase(const typ: Pointer): String
// body_size: 40
// callers (0): (none)
// callees (2): FUN_00405400, FUN_00405454
// ====================================================================== //


/* DWS-native: function GetTypeNameByTypeBase(const typ: Pointer): String */

char * __stdcall GetTypeNameByTypeBase(undefined *typ)

{
  char *pcVar1;
  int in_stack_00000008;
  
  if (in_stack_00000008 == 0) {
    pcVar1 = (char *)FUN_00405400(typ);
  }
  else {
    pcVar1 = (char *)FUN_00405454(typ,*(undefined4 *)(in_stack_00000008 + 4));
  }
  return pcVar1;
}


// ====================================================================== //
// addr:      006aa994
// name:      GetUseableMaterialNameOfObjectByIndex
// signature: DWS-native: function GetUseableMaterialNameOfObjectByIndex(const racename: String; index: Integer; indexmesh: Integer; indexmaterial: Integer): String
// body_size: 178
// callers (0): (none)
// callees (8): FUN_00405400, FUN_00572adc, FUN_00572df0, FUN_00573ad8, FUN_00710068, FUN_0083e724, FUN_0083f060, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetUseableMaterialNameOfObjectByIndex(const racename: String; index:
   Integer; indexmesh: Integer; indexmaterial: Integer): String */

char * __stdcall
GetUseableMaterialNameOfObjectByIndex(char *racename,int index,int indexmesh,int indexmaterial)

{
  int iVar1;
  undefined4 uVar2;
  char *pcVar3;
  int iVar4;
  int *piVar5;
  int in_stack_00000014;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710068(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_00572df0(uVar2,index);
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = FUN_00572adc(iVar1,indexmesh);
  }
  pcVar3 = (char *)FUN_00405400(racename);
  if (iVar1 != 0) {
    pcVar3 = (char *)FUN_00573ad8(iVar1);
    if (*(int *)(pcVar3 + 0x24) != 0) {
      iVar4 = FUN_00573ad8(iVar1);
      pcVar3 = (char *)FUN_0083f060(*(undefined4 *)(iVar4 + 0x24),indexmaterial);
      if ((pcVar3 != (char *)0x0) && (-1 < in_stack_00000014)) {
        iVar4 = FUN_00573ad8(iVar1);
        FUN_0083f060(*(undefined4 *)(iVar4 + 0x24),indexmaterial);
        piVar5 = (int *)FUN_0083e724();
        pcVar3 = (char *)(**(code **)(*piVar5 + 0x14))();
        if (in_stack_00000014 < (int)pcVar3) {
          iVar1 = FUN_00573ad8(iVar1);
          FUN_0083f060(*(undefined4 *)(iVar1 + 0x24),indexmaterial);
          piVar5 = (int *)FUN_0083e724();
          pcVar3 = (char *)(**(code **)(*piVar5 + 0xc))(piVar5,in_stack_00000014,racename);
        }
      }
    }
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006afd58
// name:      GetVSyncMode
// signature: DWS-native: function GetVSyncMode: String
// body_size: 76
// callers (0): (none)
// callees (3): FUN_00405454, FUN_0057c9ec, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetVSyncMode: String */

char * __stdcall GetVSyncMode(void)

{
  int iVar1;
  uint uVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) == 0) {
    pcVar3 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(PTR_PTR_008fc400 + 4));
  }
  else {
    iVar1 = GetDMScriptRoot();
    uVar2 = FUN_0057c9ec(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x54));
    pcVar3 = (char *)FUN_00405454(in_stack_00000004,
                                  *(undefined4 *)(PTR_PTR_008fc400 + (uVar2 & 0x7f) * 4));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006c3234
// name:      GetValidGameObjectHandle
// signature: DWS-native: function GetValidGameObjectHandle(gohandle: Integer): Boolean
// body_size: 30
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetValidGameObjectHandle(gohandle: Integer): Boolean */

bool __stdcall GetValidGameObjectHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  return iVar2 != 0;
}


// ====================================================================== //
// addr:      006c3288
// name:      GetValueByIndex
// signature: DWS-native: function GetValueByIndex(index: Integer): String
// body_size: 26
// callers (0): (none)
// callees (2): FUN_00864210, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetValueByIndex(index: Integer): String */

char * __stdcall GetValueByIndex(int index)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000008;
  
  iVar1 = GetDMScriptRoot();
  pcVar2 = (char *)FUN_00864210(*(undefined4 *)(iVar1 + 0x50),in_stack_00000008,index);
  return pcVar2;
}


// ====================================================================== //
// addr:      006c318c
// name:      GetValueByName
// signature: DWS-native: function GetValueByName(const name: String): String
// body_size: 26
// callers (0): (none)
// callees (2): FUN_00863fb4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetValueByName(const name: String): String */

char * __stdcall GetValueByName(char *name)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000008;
  
  iVar1 = GetDMScriptRoot();
  pcVar2 = (char *)FUN_00863fb4(*(undefined4 *)(iVar1 + 0x50),in_stack_00000008,name);
  return pcVar2;
}


// ====================================================================== //
// addr:      006c39cc
// name:      GetValueExistedByIndex
// signature: DWS-native: function GetValueExistedByIndex(index: Integer): Boolean
// body_size: 23
// callers (0): (none)
// callees (2): FUN_00864524, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetValueExistedByIndex(index: Integer): Boolean */

bool __stdcall GetValueExistedByIndex(int index)

{
  undefined1 uVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  uVar1 = FUN_00864524(*(undefined4 *)(iVar2 + 0x50),index);
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006c39e4
// name:      GetValueExistedByName
// signature: DWS-native: function GetValueExistedByName(const name: String): Boolean
// body_size: 23
// callers (0): (none)
// callees (2): FUN_0086450c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetValueExistedByName(const name: String): Boolean */

bool __stdcall GetValueExistedByName(char *name)

{
  undefined1 uVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  uVar1 = FUN_0086450c(*(undefined4 *)(iVar2 + 0x50),name);
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006c33ec
// name:      GetVarsCount
// signature: DWS-native: function GetVarsCount(): Integer
// body_size: 14
// callers (0): (none)
// callees (2): FUN_008644ac, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetVarsCount(): Integer */

int __stdcall GetVarsCount(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_008644ac(*(undefined4 *)(iVar1 + 0x50));
  return iVar1;
}


// ====================================================================== //
// addr:      006aa3cc
// name:      GetViewerHeight
// signature: DWS-native: function GetViewerHeight(): Integer
// body_size: 31
// callers (0): (none)
// callees (2): FUN_0057cdf4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetViewerHeight(): Integer */

int __stdcall GetViewerHeight(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_0057cdf4(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x54));
    return iVar1;
  }
  return 0;
}


// ====================================================================== //
// addr:      006aa3ac
// name:      GetViewerWidth
// signature: DWS-native: function GetViewerWidth(): Integer
// body_size: 31
// callers (0): (none)
// callees (2): FUN_0057cd90, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetViewerWidth(): Integer */

int __stdcall GetViewerWidth(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_0057cd90(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x54));
    return iVar1;
  }
  return 0;
}


// ====================================================================== //
// addr:      00611270
// name:      GetVirtualProtectFails
// signature: DWS-native: function GetVirtualProtectFails: integer
// body_size: 8
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function GetVirtualProtectFails: integer */

int __stdcall GetVirtualProtectFails(void)

{
  return *(int *)PTR_DAT_008fc744;
}


// ====================================================================== //
// addr:      006b3884
// name:      GetVisibilityCulling
// signature: DWS-native: function GetVisibilityCulling: Boolean
// body_size: 24
// callers (0): (none)
// callees (2): FUN_00710238, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetVisibilityCulling: Boolean */

bool __stdcall GetVisibilityCulling(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710238(*(undefined4 *)(iVar1 + 0x4c));
  return *(char *)(iVar1 + 0x149) == '\x01';
}


// ====================================================================== //
// addr:      006aaa48
// name:      GetVisibleAtDesignTimeOfObjectByIndex
// signature: DWS-native: function GetVisibleAtDesignTimeOfObjectByIndex(const racename: String; index: Integer): Boolean
// body_size: 95
// callers (0): (none)
// callees (5): FUN_00572adc, FUN_00572df0, FUN_00573ad8, FUN_00710068, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetVisibleAtDesignTimeOfObjectByIndex(const racename: String; index:
   Integer): Boolean */

bool __stdcall GetVisibleAtDesignTimeOfObjectByIndex(char *racename,int index)

{
  int iVar1;
  undefined4 uVar2;
  int iVar3;
  undefined1 uVar4;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710068(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_00572df0(uVar2,racename);
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = FUN_00572adc(iVar1,index);
  }
  uVar4 = 0;
  if (iVar1 != 0) {
    iVar3 = FUN_00573ad8(iVar1);
    if (iVar3 != 0) {
      iVar3 = FUN_00573ad8(iVar1);
      if (*(int *)(iVar3 + 0x10) != 0) {
        iVar1 = FUN_00573ad8(iVar1);
        uVar4 = *(undefined1 *)(*(int *)(iVar1 + 0x10) + 0xc);
      }
    }
  }
  return (bool)uVar4;
}


// ====================================================================== //
// addr:      00655450
// name:      GetWallCollidedCount
// signature: DWS-native: function GetWallCollidedCount(gohandle: Integer): Integer
// body_size: 132
// callers (0): (none)
// callees (6): FUN_00405400, FUN_00706090, FUN_00747558, FUN_007481e0, FUN_007c7d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetWallCollidedCount(gohandle: Integer): Integer */

int __stdcall GetWallCollidedCount(int gohandle)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  undefined4 local_8;
  
  puStack_14 = &stack0xfffffffc;
  local_8 = 0;
  puStack_18 = &LAB_006554d4;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 != 0) {
    FUN_007c7d48(iVar3,&local_8);
    uVar2 = local_8;
    iVar3 = GetDMScriptRoot();
    iVar3 = FUN_00747558(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 0x168),uVar2);
    if (iVar3 != 0) {
      iVar4 = GetDMScriptRoot();
      FUN_007481e0(*(undefined4 *)(*(int *)(iVar4 + 0x4c) + 0x168),iVar3);
    }
  }
  puVar1 = puStack_14;
  *in_FS_OFFSET = uStack_1c;
  puStack_14 = &LAB_006554db;
  puStack_18 = (undefined1 *)0x6554d3;
  iVar3 = FUN_00405400(&local_8,uStack_1c,puVar1);
  return iVar3;
}


// ====================================================================== //
// addr:      006b2484
// name:      GetWallCount
// signature: DWS-native: function GetWallCount: Integer
// body_size: 36
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetWallCount: Integer */

int __stdcall GetWallCount(void)

{
  int iVar1;
  int unaff_EBX;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    unaff_EBX = *(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x168) + 0x7c) + 0xc);
  }
  return unaff_EBX;
}


// ====================================================================== //
// addr:      006b24a8
// name:      GetWallExtentsByIndex
// signature: DWS-native: function GetWallExtentsByIndex(wallindex: Integer; var leftx, leftz, rightx, rightz: Float): Boolean
// body_size: 202
// callers (0): (none)
// callees (3): FUN_004a6b30, FUN_0089df30, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetWallExtentsByIndex(wallindex: Integer; var leftx, leftz, rightx, rightz:
   Float): Boolean */

bool __stdcall
GetWallExtentsByIndex(int wallindex,float *leftx,float leftz,float rightx,float rightz)

{
  char cVar1;
  int iVar2;
  int iVar3;
  undefined1 local_5;
  
  local_5 = false;
  *leftx = 0.0;
  *(undefined4 *)leftz = 0;
  *(undefined4 *)rightx = 0;
  *(undefined4 *)rightz = 0;
  iVar2 = GetDMScriptRoot();
  if (*(int *)(iVar2 + 0x4c) != 0) {
    iVar2 = GetDMScriptRoot();
    iVar2 = *(int *)(*(int *)(iVar2 + 0x4c) + 0x168);
    cVar1 = FUN_004a6b30();
    if (cVar1 != '\0') {
      local_5 = true;
      iVar3 = FUN_0089df30(*(undefined4 *)(iVar2 + 0x7c),wallindex);
      *leftx = *(float *)(iVar3 + 0x14);
      iVar3 = FUN_0089df30(*(undefined4 *)(iVar2 + 0x7c),wallindex);
      *(undefined4 *)leftz = *(undefined4 *)(iVar3 + 0x1c);
      iVar3 = FUN_0089df30(*(undefined4 *)(iVar2 + 0x7c),wallindex);
      *(undefined4 *)rightx = *(undefined4 *)(iVar3 + 0x20);
      iVar2 = FUN_0089df30(*(undefined4 *)(iVar2 + 0x7c),wallindex);
      *(undefined4 *)rightz = *(undefined4 *)(iVar2 + 0x28);
    }
  }
  return local_5;
}


// ====================================================================== //
// addr:      006554e4
// name:      GetWallMaxCollidedCount
// signature: DWS-native: function GetWallMaxCollidedCount(gohandle: Integer): Integer
// body_size: 150
// callers (0): (none)
// callees (8): FUN_00405400, FUN_00706090, FUN_00747558, FUN_007481e0, FUN_0074b05c, FUN_0074b068, FUN_007c7d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetWallMaxCollidedCount(gohandle: Integer): Integer */

int __stdcall GetWallMaxCollidedCount(int gohandle)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  undefined4 local_8;
  
  puStack_14 = &stack0xfffffffc;
  local_8 = 0;
  puStack_18 = &LAB_0065557a;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 != 0) {
    FUN_007c7d48(iVar3,&local_8);
    uVar2 = local_8;
    iVar3 = GetDMScriptRoot();
    iVar3 = FUN_00747558(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 0x168),uVar2);
    if (iVar3 != 0) {
      iVar4 = GetDMScriptRoot();
      iVar3 = FUN_007481e0(*(undefined4 *)(*(int *)(iVar4 + 0x4c) + 0x168),iVar3);
      if (iVar3 != 0) {
        FUN_0074b068(iVar3);
        FUN_0074b05c(iVar3);
      }
    }
  }
  puVar1 = puStack_14;
  *in_FS_OFFSET = uStack_1c;
  puStack_14 = &LAB_00655581;
  puStack_18 = (undefined1 *)0x655579;
  iVar3 = FUN_00405400(&local_8,uStack_1c,puVar1);
  return iVar3;
}


// ====================================================================== //
// addr:      006b25e0
// name:      GetWallNearestPoint
// signature: DWS-native: procedure GetWallNearestPoint(const posx, posy: Float; var resx, resy: Float)
// body_size: 213
// callers (0): (none)
// callees (5): FUN_004a2144, FUN_004a3910, FUN_004a5a20, FUN_0089df30, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetWallNearestPoint(const posx, posy: Float; var resx, resy: Float) */

void __stdcall GetWallNearestPoint(float posx,float posy,float *resx,float resy)

{
  int iVar1;
  int iVar2;
  undefined4 in_ECX;
  int iVar3;
  int iVar4;
  float10 in_ST0;
  float10 in_ST1;
  float10 in_ST2;
  float10 in_ST3;
  float10 in_ST4;
  float10 in_ST5;
  float10 in_ST6;
  float10 in_ST7;
  float local_3c [2];
  undefined4 local_34;
  undefined1 local_30 [12];
  undefined4 local_24;
  undefined4 local_20;
  undefined4 local_1c;
  undefined4 local_18;
  undefined4 local_14;
  undefined4 local_10;
  float local_c;
  float local_8;
  
  *resx = 0.0;
  *(undefined4 *)resy = 0;
  local_8 = 3.4e+38;
  FUN_004a2144(local_30,0,in_ECX,posy,0,posx);
  iVar1 = GetDMScriptRoot();
  iVar1 = *(int *)(*(int *)(iVar1 + 0x4c) + 0x168);
  iVar4 = *(int *)(*(int *)(iVar1 + 0x7c) + 0xc);
  if (-1 < iVar4 + -1) {
    iVar3 = 0;
    do {
      iVar2 = FUN_0089df30(*(undefined4 *)(iVar1 + 0x7c),iVar3);
      local_18 = *(undefined4 *)(iVar2 + 0x14);
      local_14 = *(undefined4 *)(iVar2 + 0x18);
      local_10 = *(undefined4 *)(iVar2 + 0x1c);
      iVar2 = FUN_0089df30(*(undefined4 *)(iVar1 + 0x7c),iVar3);
      local_24 = *(undefined4 *)(iVar2 + 0x20);
      local_20 = *(undefined4 *)(iVar2 + 0x24);
      local_1c = *(undefined4 *)(iVar2 + 0x28);
      FUN_004a5a20(local_30,&local_18,&local_24,local_3c);
      FUN_004a3910(local_30,local_3c);
      local_c = (float)in_ST0;
      if (local_c < local_8) {
        *resx = local_3c[0];
        *(undefined4 *)resy = local_34;
        local_8 = local_c;
      }
      iVar3 = iVar3 + 1;
      iVar4 = iVar4 + -1;
      in_ST0 = in_ST1;
      in_ST1 = in_ST2;
      in_ST2 = in_ST3;
      in_ST3 = in_ST4;
      in_ST4 = in_ST5;
      in_ST5 = in_ST6;
      in_ST6 = in_ST7;
    } while (iVar4 != 0);
  }
  return;
}


// ====================================================================== //
// addr:      006b26b8
// name:      GetWallNearestPointAndIndex
// signature: DWS-native: procedure GetWallNearestPointAndIndex(const posx, posy: Float; var resx, resy: Float; var index: Integer)
// body_size: 231
// callers (0): (none)
// callees (5): FUN_004a2144, FUN_004a3910, FUN_004a5a20, FUN_0089df30, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetWallNearestPointAndIndex(const posx, posy: Float; var resx, resy: Float;
   var index: Integer) */

void __stdcall GetWallNearestPointAndIndex(float posx,float posy,float *resx,float resy,int *index)

{
  int iVar1;
  int iVar2;
  undefined4 in_ECX;
  int iVar3;
  int iVar4;
  float10 in_ST0;
  float10 in_ST1;
  float10 in_ST2;
  float10 in_ST3;
  float10 in_ST4;
  float10 in_ST5;
  float10 in_ST6;
  float10 in_ST7;
  float local_3c [2];
  undefined4 local_34;
  undefined1 local_30 [12];
  undefined4 local_24;
  undefined4 local_20;
  undefined4 local_1c;
  undefined4 local_18;
  undefined4 local_14;
  undefined4 local_10;
  float local_c;
  float local_8;
  
  *resx = 0.0;
  *(undefined4 *)resy = 0;
  *index = -1;
  local_8 = 3.4e+38;
  FUN_004a2144(local_30,0,in_ECX,posy,0,posx);
  iVar1 = GetDMScriptRoot();
  iVar1 = *(int *)(*(int *)(iVar1 + 0x4c) + 0x168);
  iVar4 = *(int *)(*(int *)(iVar1 + 0x7c) + 0xc);
  if (-1 < iVar4 + -1) {
    iVar3 = 0;
    do {
      iVar2 = FUN_0089df30(*(undefined4 *)(iVar1 + 0x7c),iVar3);
      local_18 = *(undefined4 *)(iVar2 + 0x14);
      local_14 = *(undefined4 *)(iVar2 + 0x18);
      local_10 = *(undefined4 *)(iVar2 + 0x1c);
      iVar2 = FUN_0089df30(*(undefined4 *)(iVar1 + 0x7c),iVar3);
      local_24 = *(undefined4 *)(iVar2 + 0x20);
      local_20 = *(undefined4 *)(iVar2 + 0x24);
      local_1c = *(undefined4 *)(iVar2 + 0x28);
      FUN_004a5a20(local_30,&local_18,&local_24,local_3c);
      FUN_004a3910(local_30,local_3c);
      local_c = (float)in_ST0;
      if (local_c < local_8) {
        *index = iVar3;
        *resx = local_3c[0];
        *(undefined4 *)resy = local_34;
        local_8 = local_c;
      }
      iVar3 = iVar3 + 1;
      iVar4 = iVar4 + -1;
      in_ST0 = in_ST1;
      in_ST1 = in_ST2;
      in_ST2 = in_ST3;
      in_ST3 = in_ST4;
      in_ST4 = in_ST5;
      in_ST5 = in_ST6;
      in_ST6 = in_ST7;
    } while (iVar4 != 0);
  }
  return;
}


// ====================================================================== //
// addr:      006109b4
// name:      GetWin32VideoControllerInfo
// signature: DWS-native: procedure GetWin32VideoControllerInfo(const parser: integer)
// body_size: 972
// callers (0): (none)
// callees (12): CoInitialize, CoUninitialize, FUN_00407660, FUN_00419b08, FUN_0041d16c, FUN_0041de58, FUN_0041e294, FUN_0041e37c, ... +4 more
// ====================================================================== //


/* DWS-native: procedure GetWin32VideoControllerInfo(const parser: integer) */

void __stdcall GetWin32VideoControllerInfo(int parser)

{
  undefined4 uVar1;
  int iVar2;
  undefined4 *in_FS_OFFSET;
  undefined1 local_170 [16];
  char local_160 [16];
  undefined4 local_150;
  char local_14c [16];
  undefined4 local_13c;
  char local_138 [16];
  undefined4 local_128;
  char local_124 [16];
  undefined4 local_114;
  char local_110 [16];
  undefined4 local_100;
  char local_fc [16];
  undefined4 local_ec;
  char local_e8 [16];
  undefined4 local_d8;
  char local_d4 [16];
  undefined4 local_c4;
  char local_c0 [16];
  undefined4 local_b0;
  char local_ac [16];
  undefined4 local_9c;
  char local_98 [16];
  undefined4 local_88;
  char local_84 [16];
  undefined4 local_74;
  undefined1 local_70 [16];
  undefined4 local_60;
  undefined4 *puStackY_5c;
  undefined1 *puStackY_58;
  undefined1 **ppuStackY_54;
  int *local_50;
  char *local_4c;
  char **ppcStackY_48;
  undefined *puStackY_44;
  undefined4 uStackY_40;
  undefined1 *local_3c;
  undefined4 uStack_34;
  undefined1 *puStack_30;
  undefined1 *local_2c;
  undefined4 uStack_28;
  undefined1 *puStack_24;
  undefined1 *puStack_20;
  undefined1 local_c [4];
  int *local_8;
  
  puStack_20 = &stack0xfffffffc;
  local_2c = &stack0xfffffffc;
  iVar2 = 0x2d;
  do {
    local_8 = (int *)0x0;
    iVar2 = iVar2 + -1;
  } while (iVar2 != 0);
  puStack_24 = &LAB_00610eec;
  uStack_28 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_28;
  puStack_30 = &LAB_00610d91;
  uStack_34 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_34;
  local_3c = (undefined1 *)0x6109ea;
  CoInitialize((LPVOID)0x0);
  local_3c = &LAB_00610d80;
  uStackY_40 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStackY_40;
  puStackY_44 = (undefined *)0x610a08;
  FUN_006068ec("WbemScripting.SWbemLocator",&local_50);
  puStackY_44 = (undefined *)0x610a13;
  FUN_0041e294(&stack0xffffffe4,local_50);
  puStackY_44 = (undefined *)0x0;
  ppcStackY_48 = (char **)0x0;
  local_4c = "root\\CIMV2";
  local_50 = (int *)0x610f40;
  ppuStackY_54 = (undefined1 **)&DAT_00610f4c;
  puStackY_58 = &stack0xffffffe4;
  puStackY_5c = &local_60;
  local_60 = 0x610a33;
  FUN_00419b08();
  puStackY_44 = (undefined *)0x610a41;
  FUN_0041e37c(&local_2c,&local_60);
  puStackY_44 = (undefined *)0x20;
  ppcStackY_48 = (char **)&DAT_00610f6c;
  local_4c = 
  "SELECT Name,DeviceID,PNPDeviceID,AdapterRAM,Availability,Status,ConfigManagerErrorCode,DriverDate,DriverVersion,InstalledDisplayDrivers,VideoProcessor FROM Win32_VideoController"
  ;
  local_50 = (int *)&DAT_0061102c;
  ppuStackY_54 = &local_2c;
  puStackY_58 = local_70;
  puStackY_5c = (undefined4 *)0x610a5f;
  FUN_00419b08();
  puStackY_44 = (undefined *)0x610a6d;
  FUN_0041e37c(&local_3c,local_70);
  puStackY_44 = &DAT_0061103c;
  ppcStackY_48 = &local_3c;
  local_4c = local_84;
  local_50 = (int *)0x610a7f;
  FUN_00419b08();
  puStackY_44 = (undefined *)0x610a8d;
  FUN_0041de58(&local_74,local_84);
  puStackY_44 = (undefined *)0x610a9d;
  FUN_00407660(&local_8,local_74,&DAT_00611048);
  while( true ) {
    puStackY_44 = local_c;
    ppcStackY_48 = &local_4c;
    local_4c = (char *)0x1;
    local_50 = local_8;
    ppuStackY_54 = (undefined1 **)0x610d65;
    iVar2 = (**(code **)(*local_8 + 0xc))();
    if (iVar2 != 0) break;
    puStackY_44 = (undefined *)0x610aae;
    uVar1 = FUN_00895430(parser,&DAT_00611060);
    puStackY_44 = &DAT_00611064;
    ppcStackY_48 = &local_4c;
    local_4c = local_98;
    local_50 = (int *)0x610ac5;
    FUN_00419b08();
    puStackY_44 = (undefined *)0x610ad9;
    FUN_0041d16c(&local_88,local_98);
    puStackY_44 = (undefined *)0x610aeb;
    FUN_008971c4(uVar1,&DAT_00611074,local_88);
    puStackY_44 = &DAT_0061107c;
    ppcStackY_48 = &local_4c;
    local_4c = local_ac;
    local_50 = (int *)0x610b00;
    FUN_00419b08();
    puStackY_44 = (undefined *)0x610b14;
    FUN_0041d16c(&local_9c,local_ac);
    puStackY_44 = (undefined *)0x610b26;
    FUN_008971c4(uVar1,"DeviceID",local_9c);
    puStackY_44 = &DAT_0061109c;
    ppcStackY_48 = &local_4c;
    local_4c = local_c0;
    local_50 = (int *)0x610b3b;
    FUN_00419b08();
    puStackY_44 = (undefined *)0x610b4f;
    FUN_0041d16c(&local_b0,local_c0);
    puStackY_44 = (undefined *)0x610b61;
    FUN_008971c4(uVar1,"PNPDeviceID",local_b0);
    puStackY_44 = &DAT_006110c0;
    ppcStackY_48 = &local_4c;
    local_4c = local_d4;
    local_50 = (int *)0x610b76;
    FUN_00419b08();
    puStackY_44 = (undefined *)0x610b8a;
    FUN_0041d16c(&local_c4,local_d4);
    puStackY_44 = (undefined *)0x610b9c;
    FUN_008971c4(uVar1,"AdapterRAM",local_c4);
    puStackY_44 = &DAT_006110e4;
    ppcStackY_48 = &local_4c;
    local_4c = local_e8;
    local_50 = (int *)0x610bb1;
    FUN_00419b08();
    puStackY_44 = (undefined *)0x610bc5;
    FUN_0041d16c(&local_d8,local_e8);
    puStackY_44 = (undefined *)0x610bd7;
    FUN_008971c4(uVar1,"Availability",local_d8);
    puStackY_44 = &DAT_0061110c;
    ppcStackY_48 = &local_4c;
    local_4c = local_fc;
    local_50 = (int *)0x610bec;
    FUN_00419b08();
    puStackY_44 = (undefined *)0x610c00;
    FUN_0041d16c(&local_ec,local_fc);
    puStackY_44 = (undefined *)0x610c12;
    FUN_008971c4(uVar1,"Status",local_ec);
    puStackY_44 = &DAT_00611128;
    ppcStackY_48 = &local_4c;
    local_4c = local_110;
    local_50 = (int *)0x610c27;
    FUN_00419b08();
    puStackY_44 = (undefined *)0x610c3b;
    FUN_0041d16c(&local_100,local_110);
    puStackY_44 = (undefined *)0x610c4d;
    FUN_008971c4(uVar1,"ConfigManagerErrorCode",local_100);
    puStackY_44 = &DAT_00611164;
    ppcStackY_48 = &local_4c;
    local_4c = local_124;
    local_50 = (int *)0x610c62;
    FUN_00419b08();
    puStackY_44 = (undefined *)0x610c76;
    FUN_0041d16c(&local_114,local_124);
    puStackY_44 = (undefined *)0x610c88;
    FUN_008971c4(uVar1,"DriverDate",local_114);
    puStackY_44 = &DAT_00611188;
    ppcStackY_48 = &local_4c;
    local_4c = local_138;
    local_50 = (int *)0x610c9d;
    FUN_00419b08();
    puStackY_44 = (undefined *)0x610cb1;
    FUN_0041d16c(&local_128,local_138);
    puStackY_44 = (undefined *)0x610cc3;
    FUN_008971c4(uVar1,"DriverVersion",local_128);
    puStackY_44 = &DAT_006111b4;
    ppcStackY_48 = &local_4c;
    local_4c = local_14c;
    local_50 = (int *)0x610cd8;
    FUN_00419b08();
    puStackY_44 = (undefined *)0x610cec;
    FUN_0041d16c(&local_13c,local_14c);
    puStackY_44 = (undefined *)0x610cfe;
    FUN_008971c4(uVar1,"InstalledDisplayDrivers",local_13c);
    puStackY_44 = &DAT_006111f0;
    ppcStackY_48 = &local_4c;
    local_4c = local_160;
    local_50 = (int *)0x610d13;
    FUN_00419b08();
    puStackY_44 = (undefined *)0x610d27;
    FUN_0041d16c(&local_150,local_160);
    puStackY_44 = (undefined *)0x610d39;
    FUN_008971c4(uVar1,"VideoProcessor",local_150);
    puStackY_44 = (undefined *)0x610d44;
    FUN_00420964(local_170);
    puStackY_44 = (undefined *)0x610d52;
    FUN_0041e37c(&local_4c,local_170);
  }
  *in_FS_OFFSET = uStackY_40;
  local_3c = (undefined1 *)0x610d7f;
  CoUninitialize();
  return;
}


// ====================================================================== //
// addr:      00611704
// name:      GetWindowMonitorDPI
// signature: DWS-native: function GetWindowMonitorDPI: integer
// body_size: 22
// callers (0): (none)
// callees (3): FUN_0057c5b4, FUN_00607f10, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetWindowMonitorDPI: integer */

int __stdcall GetWindowMonitorDPI(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_0057c5b4(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x54));
  iVar1 = FUN_00607f10();
  return iVar1;
}


// ====================================================================== //
// addr:      006a903c
// name:      GetYear
// signature: DWS-native: function GetYear(): Integer
// body_size: 36
// callers (0): (none)
// callees (3): FUN_00705db4, FUN_00872ebc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetYear(): Integer */

int __stdcall GetYear(void)

{
  int iVar1;
  uint uVar2;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705db4();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    FUN_00705db4();
    uVar2 = FUN_00872ebc();
    return uVar2 & 0xffff;
  }
  return 0;
}


// ====================================================================== //
// addr:      00686690
// name:      HTTPGetData
// signature: DWS-native: function HTTPGetData(const url: string; const conntimeout, recvtimeout, sendtimeout, maxfilesize: integer): string
// body_size: 63
// callers (0): (none)
// callees (1): FUN_0067e180
// ====================================================================== //


/* DWS-native: function HTTPGetData(const url: string; const conntimeout, recvtimeout, sendtimeout,
   maxfilesize: integer): string */

char * __stdcall
HTTPGetData(char *url,int conntimeout,int recvtimeout,int sendtimeout,int maxfilesize)

{
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_006866c8;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  FUN_0067e180(conntimeout,recvtimeout,sendtimeout);
  *in_FS_OFFSET = url;
  return (char *)0x0;
}


// ====================================================================== //
// addr:      006866dc
// name:      HTTPGetPars
// signature: DWS-native: procedure HTTPGetPars(parser: Integer; const url: string; const conntimeout, recvtimeout, sendtimeout, maxfilesize: integer)
// body_size: 135
// callers (0): (none)
// callees (4): FUN_00404574, FUN_0042861c, FUN_0067e180, FUN_008983a4
// ====================================================================== //


/* DWS-native: procedure HTTPGetPars(parser: Integer; const url: string; const conntimeout,
   recvtimeout, sendtimeout, maxfilesize: integer) */

void __stdcall
HTTPGetPars(int parser,char *url,int conntimeout,int recvtimeout,int sendtimeout,int maxfilesize)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_48;
  undefined1 *puStack_44;
  undefined1 *puStack_40;
  undefined4 *puStack_3c;
  int iStack_38;
  int iStack_34;
  undefined4 uStack_30;
  undefined1 *puStack_2c;
  undefined1 *puStack_28;
  undefined4 uStack_24;
  undefined1 *puStack_20;
  undefined1 *puStack_1c;
  undefined4 local_8;
  
  puStack_1c = &stack0xfffffffc;
  puStack_28 = &stack0xfffffffc;
  local_8 = 0;
  puStack_20 = &LAB_00686794;
  uStack_24 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_24;
  puStack_2c = &LAB_00686774;
  uStack_30 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_30;
  iStack_34 = sendtimeout;
  iStack_38 = maxfilesize;
  puStack_3c = &local_8;
  puStack_40 = (undefined1 *)0x686720;
  FUN_0067e180(url,conntimeout,recvtimeout);
  puStack_44 = &LAB_00686763;
  uStack_48 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_48;
  puStack_40 = &stack0xfffffffc;
  uVar2 = FUN_0042861c(&PTR_LAB_00422dc4,1,local_8);
  FUN_008983a4(parser,uVar2);
  puVar1 = puStack_40;
  *in_FS_OFFSET = uStack_48;
  puStack_40 = &LAB_0068676a;
  puStack_44 = (undefined1 *)0x686762;
  FUN_00404574(uVar2,uStack_48,puVar1);
  return;
}


// ====================================================================== //
// addr:      006af9c0
// name:      ImportCameras
// signature: DWS-native: procedure ImportCameras(const filename: String; clear: Boolean)
// body_size: 79
// callers (0): (none)
// callees (5): FUN_00404574, FUN_004c32fc, FUN_00710270, FUN_007aa8ac, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ImportCameras(const filename: String; clear: Boolean) */

void __stdcall ImportCameras(char *filename,bool clear)

{
  undefined1 *puVar1;
  int iVar2;
  undefined4 uVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  puStack_c = (undefined1 *)0x6af9d0;
  local_8 = FUN_004c32fc(filename,0,0);
  puStack_10 = &LAB_006afa0f;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  iVar2 = GetDMScriptRoot();
  uVar3 = FUN_00710270(*(undefined4 *)(iVar2 + 0x4c));
  FUN_007aa8ac(uVar3,local_8,clear);
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006afa16;
  puStack_10 = (undefined1 *)0x6afa0e;
  FUN_00404574(local_8,uStack_14,puVar1);
  return;
}


// ====================================================================== //
// addr:      006ae9e4
// name:      ImportSnapShotToCurrentMap
// signature: DWS-native: procedure ImportSnapShotToCurrentMap(const sfile: String)
// body_size: 72
// callers (0): (none)
// callees (2): FUN_004c3618, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ImportSnapShotToCurrentMap(const sfile: String) */

void __stdcall ImportSnapShotToCurrentMap(char *sfile)

{
  int *piVar1;
  char cVar2;
  int iVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_006aea25;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  cVar2 = FUN_004c3618(sfile);
  if (cVar2 != '\0') {
    iVar3 = GetDMScriptRoot();
    piVar1 = *(int **)(*(int *)(iVar3 + 0x4c) + 0x194);
    (**(code **)(*piVar1 + 0x4c))(piVar1,sfile);
  }
  *in_FS_OFFSET = uStack_1c;
  return;
}


// ====================================================================== //
// addr:      006afa78
// name:      ImportTextCameras
// signature: DWS-native: procedure ImportTextCameras(const filename: String; clear: Boolean)
// body_size: 55
// callers (0): (none)
// callees (3): FUN_00710270, FUN_007aa9d0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ImportTextCameras(const filename: String; clear: Boolean) */

void __stdcall ImportTextCameras(char *filename,bool clear)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_10;
  undefined1 *puStack_c;
  undefined1 *puStack_8;
  
  puStack_8 = &stack0xfffffffc;
  puStack_c = &LAB_006afaaf;
  uStack_10 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_10;
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710270(*(undefined4 *)(iVar1 + 0x4c));
  FUN_007aa9d0(uVar2,filename,clear);
  *in_FS_OFFSET = uStack_10;
  return;
}


// ====================================================================== //
// addr:      0060e2b4
// name:      Inc
// signature: DWS-native: procedure Inc(var a: Integer; b: Integer)
// body_size: 15
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: procedure Inc(var a: Integer; b: Integer) */

void __stdcall Inc(int *a,int b)

{
  *a = *a + b;
  return;
}


// ====================================================================== //
// addr:      006ae81c
// name:      IndexOfLocaleTableList
// signature: DWS-native: function IndexOfLocaleTableList(const id: String): Integer
// body_size: 32
// callers (0): (none)
// callees (2): FUN_005de0d0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function IndexOfLocaleTableList(const id: String): Integer */

int __stdcall IndexOfLocaleTableList(char *id)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_005de0d0(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x13c),id);
  return iVar1;
}


// ====================================================================== //
// addr:      006ae83c
// name:      IndexOfLocaleTableListByFile
// signature: DWS-native: function IndexOfLocaleTableListByFile(const filename: String): Integer
// body_size: 32
// callers (0): (none)
// callees (2): FUN_005de124, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function IndexOfLocaleTableListByFile(const filename: String): Integer */

int __stdcall IndexOfLocaleTableListByFile(char *filename)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_005de124(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x13c),filename);
  return iVar1;
}


// ====================================================================== //
// addr:      005ff910
// name:      InsertCameraTrackPoint
// signature: DWS-native: procedure InsertCameraTrackPoint(const name: String; index: Integer; targetx: Float; targety: Float; targetz: Float; eyex: Float; eyey: Float; eyez: Float)
// body_size: 141
// callers (0): (none)
// callees (5): FUN_0059954c, FUN_005999b0, FUN_00705df4, FUN_00890d34, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure InsertCameraTrackPoint(const name: String; index: Integer; targetx: Float;
   targety: Float; targetz: Float; eyex: Float; eyey: Float; eyez: Float) */

void __stdcall
InsertCameraTrackPoint
          (char *name,int index,float targetx,float targety,float targetz,float eyex,float eyey,
          float eyez)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 extraout_ECX;
  undefined4 extraout_ECX_00;
  undefined4 extraout_ECX_01;
  undefined4 extraout_ECX_02;
  undefined4 extraout_ECX_03;
  undefined4 extraout_ECX_04;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705df4();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    uVar2 = FUN_00705df4();
    uVar2 = FUN_005999b0(uVar2,name);
    iVar1 = FUN_0059954c(uVar2,index);
    FUN_00890d34(*(undefined4 *)(iVar1 + 0x14),0,extraout_ECX,eyex);
    FUN_00890d34(*(undefined4 *)(iVar1 + 0x14),1,extraout_ECX_00,eyey);
    FUN_00890d34(*(undefined4 *)(iVar1 + 0x14),2,extraout_ECX_01,eyez);
    FUN_00890d34(*(undefined4 *)(iVar1 + 0x10),0,extraout_ECX_02,targetx);
    FUN_00890d34(*(undefined4 *)(iVar1 + 0x10),1,extraout_ECX_03,targety);
    FUN_00890d34(*(undefined4 *)(iVar1 + 0x10),2,extraout_ECX_04,targetz);
  }
  return;
}


// ====================================================================== //
// addr:      0060e0e0
// name:      Int64ToStr
// signature: DWS-native: function Int64ToStr(const n: pointer): string
// body_size: 48
// callers (0): (none)
// callees (2): FUN_00405664, FUN_00406934
// ====================================================================== //


/* DWS-native: function Int64ToStr(const n: pointer): string */

char * __stdcall Int64ToStr(undefined *n)

{
  char *pcVar1;
  undefined4 in_ECX;
  undefined4 in_EDX;
  undefined4 *in_stack_00000008;
  undefined1 local_104 [256];
  
  FUN_00406934(local_104,in_EDX,in_ECX,*in_stack_00000008,in_stack_00000008[1]);
  pcVar1 = (char *)FUN_00405664(n,local_104);
  return pcVar1;
}


// ====================================================================== //
// addr:      0060e140
// name:      IntToStr
// signature: DWS-native: function IntToStr(val: Integer): String
// body_size: 18
// callers (0): (none)
// callees (1): FUN_0040c758
// ====================================================================== //


/* DWS-native: function IntToStr(val: Integer): String */

char * __stdcall IntToStr(int val)

{
  char *pcVar1;
  undefined4 in_stack_00000008;
  
  pcVar1 = (char *)FUN_0040c758(in_stack_00000008,val);
  return pcVar1;
}


// ====================================================================== //
// addr:      00611250
// name:      IsAppInDEPExceptionList
// signature: DWS-native: function IsAppInDEPExceptionList: boolean
// body_size: 8
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function IsAppInDEPExceptionList: boolean */

bool __stdcall IsAppInDEPExceptionList(void)

{
  return (bool)*PTR_DAT_008fcd0c;
}


// ====================================================================== //
// addr:      006b1bec
// name:      IsChildInCircle
// signature: DWS-native: function IsChildInCircle(const centerx, centery, radius: Float; const playername, basename: String): Boolean
// body_size: 88
// callers (0): (none)
// callees (4): FUN_00710238, FUN_0078f90c, FUN_00824da0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function IsChildInCircle(const centerx, centery, radius: Float; const playername,
   basename: String): Boolean */

bool __stdcall
IsChildInCircle(float centerx,float centery,float radius,char *playername,char *basename)

{
  undefined1 uVar1;
  int iVar2;
  undefined4 uVar3;
  undefined4 uVar4;
  float fVar5;
  float fVar6;
  
  iVar2 = GetDMScriptRoot();
  uVar3 = FUN_0078f90c(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x60),playername);
  fVar6 = centerx + 0.5;
  fVar5 = centery + 0.5;
  iVar2 = GetDMScriptRoot();
  uVar4 = FUN_00710238(*(undefined4 *)(iVar2 + 0x4c));
  uVar1 = FUN_00824da0(uVar4,uVar3,basename,radius,fVar5,fVar6);
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      0060f600
// name:      IsDelimiterCharExists
// signature: DWS-native: function IsDelimiterCharExists(const value: String; const delimiter: Char): Boolean
// body_size: 18
// callers (0): (none)
// callees (1): FUN_0089af80
// ====================================================================== //


/* DWS-native: function IsDelimiterCharExists(const value: String; const delimiter: Char): Boolean
    */

bool __stdcall IsDelimiterCharExists(char *value,int delimiter)

{
  undefined1 uVar1;
  
  uVar1 = FUN_0089af80(value,(undefined1)delimiter);
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      0060de40
// name:      IsElementByHandle
// signature: DWS-native: function IsElementByHandle(index: Integer): Boolean
// body_size: 25
// callers (0): (none)
// callees (2): FUN_00706270, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function IsElementByHandle(index: Integer): Boolean */

bool __stdcall IsElementByHandle(int index)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706270(uVar1,index);
  return iVar2 != 0;
}


// ====================================================================== //
// addr:      006b4680
// name:      IsEngine
// signature: DWS-native: function IsEngine: Boolean
// body_size: 3
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function IsEngine: Boolean */

bool __stdcall IsEngine(void)

{
  return true;
}


// ====================================================================== //
// addr:      00699fb0
// name:      IsExistsGameObjectProperty
// signature: DWS-native: function IsExistsGameObjectProperty(const racename: String; const basename: String): Boolean
// body_size: 65
// callers (0): (none)
// callees (4): FUN_00572df0, FUN_00573f58, FUN_00710068, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function IsExistsGameObjectProperty(const racename: String; const basename: String):
   Boolean */

bool __stdcall IsExistsGameObjectProperty(char *racename,char *basename)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710068(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_00572df0(uVar2,racename);
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = *(int *)(iVar1 + 0x34);
  }
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = FUN_00573f58(iVar1,basename);
  }
  return iVar1 != 0;
}


// ====================================================================== //
// addr:      00611920
// name:      IsFunctionExists
// signature: DWS-native: function IsFunctionExists(const funcargsdesc: string): boolean
// body_size: 173
// callers (2): AddProcAddress, CreateFunction
// callees (10): FUN_00404574, FUN_00405400, FUN_00405498, FUN_00517364, FUN_00517400, FUN_00517c98, FUN_00517db4, FUN_00519134, ... +2 more
// ====================================================================== //


/* DWS-native: function IsFunctionExists(const funcargsdesc: string): boolean */

bool __stdcall IsFunctionExists(char *funcargsdesc)

{
  undefined1 *puVar1;
  char cVar2;
  undefined1 uVar3;
  int iVar4;
  undefined4 uVar5;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  int local_8;
  
  puStack_14 = &stack0xfffffffc;
  local_8 = 0;
  puStack_18 = &LAB_006119cd;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  iVar4 = FUN_00517364(&PTR_LAB_005187e8,1);
  FUN_00517400(iVar4,funcargsdesc);
  FUN_00517c98(iVar4);
  cVar2 = FUN_00519134(iVar4,4);
  if (((cVar2 == '\0') && (cVar2 = FUN_00519134(iVar4,5), cVar2 == '\0')) ||
     (cVar2 = FUN_00517db4(iVar4,5), cVar2 == '\0')) {
    FUN_00405400(&local_8);
  }
  else {
    FUN_00405498(&local_8,*(undefined4 *)(*(int *)(iVar4 + 0x24) + 8));
  }
  if (local_8 != 0) {
    uVar5 = GetDMScriptRoot();
    FUN_0070e9fc(uVar5,local_8);
  }
  FUN_00404574(iVar4);
  puVar1 = puStack_14;
  *in_FS_OFFSET = uStack_1c;
  puStack_14 = &LAB_006119d4;
  puStack_18 = (undefined1 *)0x6119cc;
  uVar3 = FUN_00405400(&local_8,uStack_1c,puVar1);
  return (bool)uVar3;
}


// ====================================================================== //
// addr:      0060e3ec
// name:      IsInRange
// signature: DWS-native: function IsInRange(const val, min, max: Float): Boolean
// body_size: 35
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function IsInRange(const val, min, max: Float): Boolean */

bool __stdcall IsInRange(float val,float min,float max)

{
  bool bVar1;
  
  if ((val < min) || (max <= val)) {
    bVar1 = false;
  }
  else {
    bVar1 = true;
  }
  return bVar1;
}


// ====================================================================== //
// addr:      0060e410
// name:      IsInRangeInt
// signature: DWS-native: function IsInRangeInt(const val, min, max: Integer): Boolean
// body_size: 26
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function IsInRangeInt(const val, min, max: Integer): Boolean */

bool __stdcall IsInRangeInt(int val,int min,int max)

{
  bool bVar1;
  
  if ((val < min) || (max < val)) {
    bVar1 = false;
  }
  else {
    bVar1 = true;
  }
  return bVar1;
}


// ====================================================================== //
// addr:      00675438
// name:      IsKeyDown
// signature: DWS-native: function IsKeyDown(vk: Integer): Boolean
// body_size: 21
// callers (0): (none)
// callees (1): FUN_005a22a4
// ====================================================================== //


/* DWS-native: function IsKeyDown(vk: Integer): Boolean */

bool __stdcall IsKeyDown(int vk)

{
  undefined1 uVar1;
  
  uVar1 = FUN_005a22a4(&PTR_LAB_005a21d0,(undefined2)vk);
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00675468
// name:      IsKeyDownByName
// signature: DWS-native: function IsKeyDownByName(const sname: String): Boolean
// body_size: 28
// callers (0): (none)
// callees (2): FUN_005a22a4, GetKeyCodeByName
// ====================================================================== //


/* DWS-native: function IsKeyDownByName(const sname: String): Boolean */

bool __stdcall IsKeyDownByName(char *sname)

{
  undefined1 uVar1;
  int iVar2;
  
  iVar2 = GetKeyCodeByName(sname);
  uVar1 = FUN_005a22a4(&PTR_LAB_005a21d0,iVar2);
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006acc54
// name:      IsPlayingCurrentScenarioImmediately
// signature: DWS-native: function IsPlayingCurrentScenarioImmediately(): Boolean
// body_size: 9
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function IsPlayingCurrentScenarioImmediately(): Boolean */

bool __stdcall IsPlayingCurrentScenarioImmediately(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return (bool)*(undefined1 *)(iVar1 + 0x6c);
}


// ====================================================================== //
// addr:      0060f9e0
// name:      IsPointInHex
// signature: DWS-native: function IsPointInHex(const px, py, x0, y0, x1, y1, x2, y2, x3, y3, x4, y4, x5, y5: Float): Boolean
// body_size: 108
// callers (0): (none)
// callees (1): FUN_004a6ef0
// ====================================================================== //


/* DWS-native: function IsPointInHex(const px, py, x0, y0, x1, y1, x2, y2, x3, y3, x4, y4, x5, y5:
   Float): Boolean */

bool __stdcall
IsPointInHex(float px,float py,float x0,float y0,float x1,float y1,float x2,float y2,float x3,
            float y3,float x4,float y4,float x5,float y5)

{
  undefined1 uVar1;
  float local_34;
  float local_30;
  float local_2c;
  float local_28;
  float local_24;
  float local_20;
  float local_1c;
  float local_18;
  float local_14;
  float local_10;
  float local_c;
  float local_8;
  
  local_1c = x0;
  local_34 = y0;
  local_18 = x1;
  local_30 = y1;
  local_14 = x2;
  local_2c = y2;
  local_10 = x3;
  local_28 = y3;
  local_c = x4;
  local_24 = y4;
  local_8 = x5;
  local_20 = y5;
  uVar1 = FUN_004a6ef0(&local_1c,5,&local_34,py,px,5);
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006b27a0
// name:      IsPointInsideCastle
// signature: DWS-native: function IsPointInsideCastle(const posx, posy: Float): Boolean
// body_size: 67
// callers (0): (none)
// callees (3): FUN_004a2144, FUN_0074797c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function IsPointInsideCastle(const posx, posy: Float): Boolean */

bool __stdcall IsPointInsideCastle(float posx,float posy)

{
  int iVar1;
  undefined4 in_ECX;
  undefined4 in_EDX;
  undefined1 unaff_BL;
  undefined1 local_10 [12];
  
  FUN_004a2144(local_10,in_EDX,in_ECX,posy,0,posx);
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    unaff_BL = FUN_0074797c(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x168),local_10);
  }
  return (bool)unaff_BL;
}


// ====================================================================== //
// addr:      006ac6a0
// name:      IsPositionInMapWorld
// signature: DWS-native: function IsPositionInMapWorld(x: Float; y: Float; z: Float): Boolean
// body_size: 175
// callers (0): (none)
// callees (2): FUN_007101f8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function IsPositionInMapWorld(x: Float; y: Float; z: Float): Boolean */

bool __stdcall IsPositionInMapWorld(float x,float y,float z)

{
  int iVar1;
  int iVar2;
  int iVar3;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f8(*(undefined4 *)(iVar1 + 0x4c));
  iVar2 = (int)*(uint *)(iVar1 + 0xd4) >> 1;
  if (iVar2 < 0) {
    iVar2 = iVar2 + (uint)((*(uint *)(iVar1 + 0xd4) & 1) != 0);
  }
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f8(*(undefined4 *)(iVar1 + 0x4c));
  iVar3 = (int)*(uint *)(iVar1 + 0xd8) >> 1;
  if (iVar3 < 0) {
    iVar3 = iVar3 + (uint)((*(uint *)(iVar1 + 0xd8) & 1) != 0);
  }
  if (0.0 <= (float)iVar2 + x) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_007101f8(*(undefined4 *)(iVar1 + 0x4c));
    if (((float)iVar2 + x <= (float)*(int *)(iVar1 + 0xd4)) && (0.0 <= (float)iVar3 + z)) {
      iVar1 = GetDMScriptRoot();
      iVar1 = FUN_007101f8(*(undefined4 *)(iVar1 + 0x4c));
      if ((float)iVar3 + z <= (float)*(int *)(iVar1 + 0xd8)) {
        return true;
      }
    }
  }
  return false;
}


// ====================================================================== //
// addr:      006113a8
// name:      IsProcessesExist
// signature: DWS-native: function IsProcessesExist(const processes, delimiter: string; usage: integer): boolean
// body_size: 381
// callers (0): (none)
// callees (11): CloseHandle, FUN_00404e00, FUN_00405400, FUN_00405498, FUN_00405670, FUN_0040bf2c, FUN_0060624c, FUN_0060626c, ... +3 more
// ====================================================================== //


/* DWS-native: function IsProcessesExist(const processes, delimiter: string; usage: integer):
   boolean */

bool __stdcall IsProcessesExist(char *processes,char *delimiter,int usage)

{
  undefined1 *puVar1;
  char cVar2;
  undefined1 uVar3;
  int iVar4;
  int iVar5;
  BOOL BVar6;
  int *in_FS_OFFSET;
  undefined4 *puVar7;
  int iStack_170;
  undefined1 *puStack_16c;
  undefined1 *puStack_168;
  int iStack_164;
  undefined1 *puStack_160;
  undefined1 *puStack_15c;
  int local_158;
  undefined1 *puStack_154;
  undefined1 *puStack_150;
  undefined4 local_140;
  undefined4 local_13c;
  uint local_138;
  undefined1 local_118 [260];
  int local_14;
  HANDLE local_10;
  undefined4 local_c;
  undefined1 local_5;
  
  puStack_150 = &stack0xfffffffc;
  puStack_15c = &stack0xfffffffc;
  local_140 = 0;
  local_c = 0;
  puStack_154 = &LAB_00611540;
  local_158 = *in_FS_OFFSET;
  *in_FS_OFFSET = (int)&local_158;
  local_5 = 0;
  puStack_160 = &LAB_00611515;
  iStack_164 = *in_FS_OFFSET;
  *in_FS_OFFSET = (int)&iStack_164;
  puStack_168 = (undefined1 *)0x6113f4;
  local_10 = (HANDLE)FUN_0060624c(2,0);
  if (local_10 == (HANDLE)0x0) {
    *in_FS_OFFSET = iStack_164;
  }
  else {
    puStack_16c = &LAB_00611504;
    iStack_170 = *in_FS_OFFSET;
    *in_FS_OFFSET = (int)&iStack_170;
    local_13c = 0x128;
    puStack_168 = &stack0xfffffffc;
    iVar4 = FUN_0060626c(local_10,&local_13c);
    if (iVar4 != 0) {
      iVar4 = 0;
      local_14 = FUN_0089afc0(processes,*delimiter,0x22);
      if (local_14 < 1) {
        FUN_00405498(&local_c,processes);
      }
      else {
        FUN_0089b0b8(processes,*delimiter,0x22,&local_c,0);
      }
LAB_00611479:
      do {
        FUN_00405670(&local_140,local_118,0x104);
        cVar2 = FUN_0040bf2c(local_140,local_c);
        if (cVar2 != '\0') goto LAB_006114bf;
        if (usage < 1) {
LAB_006114c5:
          iVar5 = FUN_0060628c(local_10,&local_13c);
          if (iVar5 != 0) goto LAB_00611479;
        }
        else {
          if (usage < 0) {
            if (-1 < usage >> 0x1f) goto LAB_006114c5;
          }
          else if (local_138 <= (uint)usage) goto LAB_006114c5;
LAB_006114bf:
          local_5 = 1;
        }
        iVar4 = iVar4 + 1;
        puVar7 = &local_c;
        FUN_0089b0b8(processes,*delimiter,0x22);
        if (local_14 <= iVar4) {
          *in_FS_OFFSET = (int)puVar7;
          BVar6 = CloseHandle(local_10);
          return SUB41(BVar6,0);
        }
      } while( true );
    }
    FUN_00404e00();
    *in_FS_OFFSET = iStack_164;
  }
  puVar1 = puStack_150;
  *in_FS_OFFSET = local_158;
  puStack_150 = &LAB_00611547;
  puStack_154 = (undefined1 *)0x611537;
  FUN_00405400(&local_140,local_158,puVar1);
  puStack_154 = (undefined1 *)0x61153f;
  uVar3 = FUN_00405400(&local_c);
  return (bool)uVar3;
}


// ====================================================================== //
// addr:      006b2574
// name:      IsSegmentWallsIntersect
// signature: DWS-native: function IsSegmentWallsIntersect(const x0, y0, x1, y1: Float; var xres, yres: Float): Boolean
// body_size: 106
// callers (0): (none)
// callees (3): FUN_004a2144, FUN_00747610, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function IsSegmentWallsIntersect(const x0, y0, x1, y1: Float; var xres, yres: Float):
   Boolean */

bool __stdcall IsSegmentWallsIntersect(float x0,float y0,float x1,float y1,float *xres,float yres)

{
  int iVar1;
  undefined1 unaff_BL;
  float *pfVar2;
  float local_28 [2];
  undefined4 local_20;
  undefined1 local_1c [12];
  undefined1 local_10 [12];
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    FUN_004a2144(local_10);
    FUN_004a2144(local_1c);
    pfVar2 = local_28;
    iVar1 = GetDMScriptRoot();
    unaff_BL = FUN_00747610(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x168),local_10,local_1c,pfVar2
                           );
    *xres = local_28[0];
    *(undefined4 *)yres = local_20;
  }
  return (bool)unaff_BL;
}


// ====================================================================== //
// addr:      006116f4
// name:      IsWindows81OrLater
// signature: DWS-native: function IsWindows81OrLater: boolean
// body_size: 6
// callers (0): (none)
// callees (1): FUN_00607e84
// ====================================================================== //


/* DWS-native: function IsWindows81OrLater: boolean */

bool __stdcall IsWindows81OrLater(void)

{
  bool bVar1;
  
  bVar1 = (bool)FUN_00607e84();
  return bVar1;
}


// ====================================================================== //
// addr:      00675450
// name:      KeyPressed
// signature: DWS-native: function KeyPressed(minvkcode: Integer): Integer
// body_size: 24
// callers (0): (none)
// callees (1): FUN_005a2374
// ====================================================================== //


/* DWS-native: function KeyPressed(minvkcode: Integer): Integer */

int __stdcall KeyPressed(int minvkcode)

{
  uint uVar1;
  
  uVar1 = FUN_005a2374(&PTR_LAB_005a21d0,(undefined2)minvkcode);
  return uVar1 & 0xffff;
}


// ====================================================================== //
// addr:      006b4704
// name:      LastFrameTime
// signature: DWS-native: function LastFrameTime: Float
// body_size: 26
// callers (0): (none)
// callees (2): FUN_0057d0bc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function LastFrameTime: Float */

float __stdcall LastFrameTime(void)

{
  int iVar1;
  float fVar2;
  
  iVar1 = GetDMScriptRoot();
  fVar2 = (float)FUN_0057d0bc(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x54));
  return fVar2;
}


// ====================================================================== //
// addr:      00603b84
// name:      LensFlareDataListClear
// signature: DWS-native: procedure LensFlareDataListClear
// body_size: 40
// callers (0): (none)
// callees (2): FUN_007e89f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LensFlareDataListClear */

void __stdcall LensFlareDataListClear(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    FUN_007e89f0(*(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x188) + 0x13c))
    ;
  }
  return;
}


// ====================================================================== //
// addr:      0060e2d4
// name:      Lerp
// signature: DWS-native: function Lerp(const a, b, t: Float): Float
// body_size: 30
// callers (0): (none)
// callees (1): FUN_004a2b6c
// ====================================================================== //


/* DWS-native: function Lerp(const a, b, t: Float): Float */

float __stdcall Lerp(float a,float b,float t)

{
  float fVar1;
  
  fVar1 = (float)FUN_004a2b6c();
  return fVar1;
}


// ====================================================================== //
// addr:      0060e448
// name:      Ln
// signature: DWS-native: function Ln(const val: Float): Float
// body_size: 25
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function Ln(const val: Float): Float */

float __stdcall Ln(float val)

{
  float in_EAX;
  
  return in_EAX;
}


// ====================================================================== //
// addr:      0067b66c
// name:      LoadImageToMaterial
// signature: DWS-native: function LoadImageToMaterial(const simagefile: String; const smaterial: String): Boolean
// body_size: 118
// callers (0): (none)
// callees (6): FUN_00404574, FUN_00434d58, FUN_004e659c, FUN_00710248, FUN_00770a50, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function LoadImageToMaterial(const simagefile: String; const smaterial: String):
   Boolean */

bool __stdcall LoadImageToMaterial(char *simagefile,char *smaterial)

{
  undefined1 *puVar1;
  char cVar2;
  undefined1 uVar3;
  int iVar4;
  undefined4 uVar5;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *puStack_10;
  int local_c;
  undefined1 local_5;
  
  puStack_10 = &stack0xfffffffc;
  local_5 = 0;
  local_c = 0;
  puStack_14 = &LAB_0067b6e2;
  uStack_18 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_18;
  local_c = FUN_00434d58(&PTR_LAB_0043061c,1);
  cVar2 = FUN_004e659c(&PTR_FUN_004e62f4,simagefile,local_c);
  if (cVar2 != '\0') {
    iVar4 = GetDMScriptRoot();
    uVar5 = FUN_00710248(*(undefined4 *)(iVar4 + 0x4c));
    local_5 = FUN_00770a50(uVar5,smaterial,*(undefined4 *)(local_c + 0xc));
  }
  puVar1 = puStack_14;
  *in_FS_OFFSET = 0;
  puStack_14 = &LAB_0067b6e9;
  uStack_18 = 0x67b6e1;
  uVar3 = FUN_00404574(local_c,0,puVar1);
  return (bool)uVar3;
}


// ====================================================================== //
// addr:      00611758
// name:      LoadLibrary
// signature: DWS-native: function LoadLibrary(const libname: string): integer
// body_size: 55
// callers (0): (none)
// callees (2): FUN_004058c0, LoadLibraryA
// ====================================================================== //


/* DWS-native: function LoadLibrary(const libname: string): integer */

int __stdcall LoadLibrary(char *libname)

{
  LPCSTR lpLibFileName;
  HMODULE pHVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_00611786;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  lpLibFileName = (LPCSTR)FUN_004058c0(libname);
  pHVar1 = LoadLibraryA(lpLibFileName);
  *in_FS_OFFSET = uStack_1c;
  return (int)pHVar1;
}


// ====================================================================== //
// addr:      006b27e4
// name:      LoadPatterns
// signature: DWS-native: procedure LoadPatterns(const binload, objload: Boolean)
// body_size: 46
// callers (0): (none)
// callees (2): FUN_0075d81c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LoadPatterns(const binload, objload: Boolean) */

void __stdcall LoadPatterns(bool binload,bool objload)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    FUN_0075d81c(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x168),binload,objload);
  }
  return;
}


// ====================================================================== //
// addr:      006c5764
// name:      LoadSerialFromParser
// signature: DWS-native: procedure LoadSerialFromParser(const parserhnd: Integer; clean: Boolean)
// body_size: 43
// callers (0): (none)
// callees (3): FUN_0070643c, FUN_0070c4b4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LoadSerialFromParser(const parserhnd: Integer; clean: Boolean) */

void __stdcall LoadSerialFromParser(int parserhnd,bool clean)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070643c(uVar1,parserhnd);
  if (iVar2 != 0) {
    uVar1 = GetDMScriptRoot();
    FUN_0070c4b4(uVar1,parserhnd,clean);
  }
  return;
}


// ====================================================================== //
// addr:      006c55a0
// name:      LoadStreamTypeBase
// signature: DWS-native: procedure LoadStreamTypeBase(const fs: Integer; const typ, addr: Pointer; const nam: String; const sm: Integer; useproc: boolean)
// body_size: 39
// callers (0): (none)
// callees (2): FUN_0070bb04, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LoadStreamTypeBase(const fs: Integer; const typ, addr: Pointer; const nam:
   String; const sm: Integer; useproc: boolean) */

void __stdcall
LoadStreamTypeBase(int fs,undefined *typ,undefined *addr,char *nam,int sm,bool useproc)

{
  uint uVar1;
  undefined4 uVar2;
  
  uVar1 = (uint)useproc;
  uVar2 = GetDMScriptRoot();
  FUN_0070bb04(uVar2,fs,typ,uVar1,sm,nam,addr);
  return;
}


// ====================================================================== //
// addr:      006c4a5c
// name:      LockThreadAcquire
// signature: DWS-native: procedure LockThreadAcquire
// body_size: 30
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LockThreadAcquire */

void __stdcall LockThreadAcquire(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0xfc) != 0) {
    iVar1 = GetDMScriptRoot();
    (**(code **)**(undefined4 **)(iVar1 + 0xfc))();
  }
  return;
}


// ====================================================================== //
// addr:      006c4a7c
// name:      LockThreadRelease
// signature: DWS-native: procedure LockThreadRelease
// body_size: 31
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LockThreadRelease */

void __stdcall LockThreadRelease(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0xfc) != 0) {
    iVar1 = GetDMScriptRoot();
    (**(code **)(**(int **)(iVar1 + 0xfc) + 4))();
  }
  return;
}


// ====================================================================== //
// addr:      006b307c
// name:      LowerTerrain
// signature: DWS-native: procedure LowerTerrain(const x, y: Integer; const round: Boolean; const mb: Integer; const delta: Float)
// body_size: 53
// callers (0): (none)
// callees (3): FUN_007101f8, FUN_0080f5dc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LowerTerrain(const x, y: Integer; const round: Boolean; const mb: Integer;
   const delta: Float) */

void __stdcall LowerTerrain(int x,int y,bool round,int mb,float delta)

{
  int iVar1;
  uint uVar2;
  uint uVar3;
  undefined4 uVar4;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    uVar2 = (uint)round;
    uVar3 = mb & 0xff;
    iVar1 = GetDMScriptRoot();
    uVar4 = FUN_007101f8(*(undefined4 *)(iVar1 + 0x4c));
    FUN_0080f5dc(uVar4,x,y,delta,uVar3,uVar2);
  }
  return;
}


// ====================================================================== //
// addr:      0060e20c
// name:      MathCeil
// signature: DWS-native: function MathCeil(const val: Float): Integer
// body_size: 22
// callers (0): (none)
// callees (1): FUN_00439fbc
// ====================================================================== //


/* DWS-native: function MathCeil(const val: Float): Integer */

int __stdcall MathCeil(float val)

{
  int iVar1;
  
  iVar1 = FUN_00439fbc();
  return iVar1;
}


// ====================================================================== //
// addr:      0060e23c
// name:      Max
// signature: DWS-native: function Max(const a, b: Integer): Integer
// body_size: 19
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function Max(const a, b: Integer): Integer */

int __stdcall Max(int a,int b)

{
  if (a <= b) {
    a = b;
  }
  return a;
}


// ====================================================================== //
// addr:      0060e264
// name:      MaxFloat
// signature: DWS-native: function MaxFloat(const a, b: Float): Float
// body_size: 37
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function MaxFloat(const a, b: Float): Float */

float __stdcall MaxFloat(float a,float b)

{
  if (b < a) {
    b = a;
  }
  return b;
}


// ====================================================================== //
// addr:      006c55c8
// name:      MergeStreamTypeBase
// signature: DWS-native: procedure MergeStreamTypeBase(const fs: Integer; const typdst, addr: Pointer; const nam: String; const sm: Integer; useproc: boolean; const typsrc: Pointer; const compared: boolean)
// body_size: 47
// callers (0): (none)
// callees (2): FUN_0070b54c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure MergeStreamTypeBase(const fs: Integer; const typdst, addr: Pointer; const
   nam: String; const sm: Integer; useproc: boolean; const typsrc: Pointer; const compared: boolean)
    */

void __stdcall
MergeStreamTypeBase(int fs,undefined *typdst,undefined *addr,char *nam,int sm,bool useproc,
                   undefined *typsrc,bool compared)

{
  uint uVar1;
  uint uVar2;
  undefined4 uVar3;
  
  uVar1 = (uint)useproc;
  uVar2 = (uint)compared;
  uVar3 = GetDMScriptRoot();
  FUN_0070b54c(uVar3,fs,typsrc,uVar2,uVar1,sm,nam,addr,typdst);
  return;
}


// ====================================================================== //
// addr:      0060e250
// name:      Min
// signature: DWS-native: function Min(const a, b: Integer): Integer
// body_size: 19
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function Min(const a, b: Integer): Integer */

int __stdcall Min(int a,int b)

{
  if (b <= a) {
    a = b;
  }
  return a;
}


// ====================================================================== //
// addr:      0060e28c
// name:      MinFloat
// signature: DWS-native: function MinFloat(const a, b: Float): Float
// body_size: 37
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function MinFloat(const a, b: Float): Float */

float __stdcall MinFloat(float a,float b)

{
  if (a < b) {
    b = a;
  }
  return b;
}


// ====================================================================== //
// addr:      006c45c0
// name:      MoveMem
// signature: DWS-native: procedure MoveMem(const source: Pointer; var dest: Pointer; count: Integer)
// body_size: 66
// callers (0): (none)
// callees (1): FUN_00403104
// ====================================================================== //


/* DWS-native: procedure MoveMem(const source: Pointer; var dest: Pointer; count: Integer) */

void __stdcall MoveMem(undefined *source,undefined **dest,int count)

{
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_006c45fb;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  if (((source != (undefined *)0x0) && (*dest != (undefined *)0x0)) && (0 < count)) {
    FUN_00403104(source,*dest);
  }
  *in_FS_OFFSET = uStack_1c;
  return;
}


// ====================================================================== //
// addr:      0067b730
// name:      NeedRestartGUI
// signature: DWS-native: procedure NeedRestartGUI
// body_size: 19
// callers (0): (none)
// callees (3): FUN_00710248, FUN_0076c710, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure NeedRestartGUI */

void __stdcall NeedRestartGUI(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_0076c710();
  return;
}


// ====================================================================== //
// addr:      006550b8
// name:      OctreeRayCastIntersect
// signature: DWS-native: function OctreeRayCastIntersect(gohandle: Integer; rs_x, rs_y, rs_z: Float; dir_x, dir_y, dir_z: Float; var p_x, p_y, p_z: Float; var n_x, n_y, n_z: Float): Boolean
// body_size: 151
// callers (0): (none)
// callees (4): FUN_004a21e8, FUN_00706090, FUN_007cd1e0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function OctreeRayCastIntersect(gohandle: Integer; rs_x, rs_y, rs_z: Float; dir_x,
   dir_y, dir_z: Float; var p_x, p_y, p_z: Float; var n_x, n_y, n_z: Float): Boolean */

bool __stdcall
OctreeRayCastIntersect
          (int gohandle,float rs_x,float rs_y,float rs_z,float dir_x,float dir_y,float dir_z,
          float *p_x,float p_y,float p_z,float *n_x,float n_y,float n_z)

{
  undefined4 uVar1;
  int iVar2;
  undefined1 unaff_BL;
  float *pfVar3;
  float *pfVar4;
  undefined1 local_44 [16];
  undefined1 local_34 [16];
  float local_24;
  undefined4 local_20;
  undefined4 local_1c;
  float local_14;
  undefined4 local_10;
  undefined4 local_c;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    pfVar4 = &local_14;
    pfVar3 = &local_24;
    FUN_004a21e8(local_34);
    FUN_004a21e8(local_44);
    unaff_BL = FUN_007cd1e0(iVar2,local_44,local_34,pfVar3,pfVar4);
    *p_x = local_14;
    *(undefined4 *)p_y = local_10;
    *(undefined4 *)p_z = local_c;
    *n_x = local_24;
    *(undefined4 *)n_y = local_20;
    *(undefined4 *)n_z = local_1c;
  }
  return (bool)unaff_BL;
}


// ====================================================================== //
// addr:      00655150
// name:      OctreeRayCastIntersectChildren
// signature: DWS-native: function OctreeRayCastIntersectChildren(gohandle: Integer; rs_x, rs_y, rs_z: Float; dir_x, dir_y, dir_z: Float; var p_x, p_y, p_z: Float; var n_x, n_y, n_z: Float): Boolean
// body_size: 151
// callers (0): (none)
// callees (4): FUN_004a21e8, FUN_00706090, FUN_007cd1fc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function OctreeRayCastIntersectChildren(gohandle: Integer; rs_x, rs_y, rs_z: Float;
   dir_x, dir_y, dir_z: Float; var p_x, p_y, p_z: Float; var n_x, n_y, n_z: Float): Boolean */

bool __stdcall
OctreeRayCastIntersectChildren
          (int gohandle,float rs_x,float rs_y,float rs_z,float dir_x,float dir_y,float dir_z,
          float *p_x,float p_y,float p_z,float *n_x,float n_y,float n_z)

{
  undefined4 uVar1;
  int iVar2;
  undefined1 unaff_BL;
  float *pfVar3;
  float *pfVar4;
  undefined1 local_44 [16];
  undefined1 local_34 [16];
  float local_24;
  undefined4 local_20;
  undefined4 local_1c;
  float local_14;
  undefined4 local_10;
  undefined4 local_c;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    pfVar4 = &local_14;
    pfVar3 = &local_24;
    FUN_004a21e8(local_34);
    FUN_004a21e8(local_44);
    unaff_BL = FUN_007cd1fc(iVar2,local_44,local_34,pfVar3,pfVar4);
    *p_x = local_14;
    *(undefined4 *)p_y = local_10;
    *(undefined4 *)p_z = local_c;
    *n_x = local_24;
    *(undefined4 *)n_y = local_20;
    *(undefined4 *)n_z = local_1c;
  }
  return (bool)unaff_BL;
}


// ====================================================================== //
// addr:      0068a810
// name:      OneSideConnectTrackNodesByHandle
// signature: DWS-native: procedure OneSideConnectTrackNodesByHandle(const tnhandle1, tnhandle2 : Integer)
// body_size: 82
// callers (0): (none)
// callees (4): FUN_007063ac, FUN_007e5cb0, FUN_007e5fa8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure OneSideConnectTrackNodesByHandle(const tnhandle1, tnhandle2 : Integer) */

void __stdcall OneSideConnectTrackNodesByHandle(int tnhandle1,int tnhandle2)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  int iVar4;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_007e5fa8(*(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x5c)
                      );
  uVar3 = GetDMScriptRoot();
  iVar1 = FUN_007063ac(uVar3,tnhandle1);
  uVar3 = GetDMScriptRoot();
  iVar4 = FUN_007063ac(uVar3,tnhandle2);
  if ((iVar1 != 0) && (iVar4 != 0)) {
    FUN_007e5cb0(uVar2,iVar1,iVar4);
  }
  return;
}


// ====================================================================== //
// addr:      006b882c
// name:      OpenURL
// signature: DWS-native: procedure OpenURL(const url: string)
// body_size: 73
// callers (0): (none)
// callees (2): FUN_004058c0, ShellExecuteA
// ====================================================================== //


/* DWS-native: procedure OpenURL(const url: string) */

void __stdcall OpenURL(char *url)

{
  LPCSTR lpFile;
  undefined4 *in_FS_OFFSET;
  LPCSTR lpParameters;
  LPCSTR lpDirectory;
  INT nShowCmd;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_006b886e;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  nShowCmd = 1;
  lpDirectory = (LPCSTR)0x0;
  lpParameters = (LPCSTR)0x0;
  lpFile = (LPCSTR)FUN_004058c0(url);
  ShellExecuteA(*(HWND *)(*(int *)PTR_DAT_008fc6ac + 0x30),"open",lpFile,lpParameters,lpDirectory,
                nShowCmd);
  *in_FS_OFFSET = uStack_1c;
  return;
}


// ====================================================================== //
// addr:      0060e08c
// name:      Ord
// signature: DWS-native: function Ord(const val: String): Byte
// body_size: 29
// callers (0): (none)
// callees (1): FUN_004056c0
// ====================================================================== //


/* DWS-native: function Ord(const val: String): Byte */

byte __stdcall Ord(char *val)

{
  byte bVar1;
  int iVar2;
  
  iVar2 = FUN_004056c0(val);
  if (iVar2 < 1) {
    bVar1 = 0;
  }
  else {
    bVar1 = *val;
  }
  return bVar1;
}


// ====================================================================== //
// addr:      006b3158
// name:      PaintTerrain
// signature: DWS-native: procedure PaintTerrain(const x, y: Float; const tilebrush, cliffbrush, waterbrush: Integer; const ramp: Boolean; const cliffapply, level, size: Integer; const round, reproduce: Boolean)
// body_size: 107
// callers (0): (none)
// callees (3): FUN_007101f8, FUN_0080ef04, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure PaintTerrain(const x, y: Float; const tilebrush, cliffbrush, waterbrush:
   Integer; const ramp: Boolean; const cliffapply, level, size: Integer; const round, reproduce:
   Boolean) */

void __stdcall
PaintTerrain(float x,float y,int tilebrush,int cliffbrush,int waterbrush,bool ramp,int cliffapply,
            int level,int size,bool round,bool reproduce)

{
  int iVar1;
  undefined4 uVar2;
  undefined2 local_18;
  undefined2 local_16;
  undefined2 local_14;
  bool local_12;
  undefined1 local_11;
  undefined1 local_10;
  undefined1 local_f;
  bool local_e;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    local_18 = (undefined2)tilebrush;
    local_16 = (undefined2)cliffbrush;
    local_14 = (undefined2)waterbrush;
    local_12 = ramp;
    local_11 = (undefined1)cliffapply;
    local_10 = (undefined1)level;
    local_f = (undefined1)size;
    local_e = round;
    iVar1 = GetDMScriptRoot();
    uVar2 = FUN_007101f8(*(undefined4 *)(iVar1 + 0x4c));
    FUN_0080ef04(uVar2,&local_18,reproduce,y,x);
  }
  return;
}


// ====================================================================== //
// addr:      006b30b4
// name:      PlateauTerrain
// signature: DWS-native: procedure PlateauTerrain(const x, y: Integer; const round: Boolean; const mb: Integer; const reproduce: Boolean)
// body_size: 54
// callers (0): (none)
// callees (3): FUN_007101f8, FUN_0080f710, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure PlateauTerrain(const x, y: Integer; const round: Boolean; const mb:
   Integer; const reproduce: Boolean) */

void __stdcall PlateauTerrain(int x,int y,bool round,int mb,bool reproduce)

{
  int iVar1;
  uint uVar2;
  uint uVar3;
  uint uVar4;
  undefined4 uVar5;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    uVar2 = (uint)round;
    uVar3 = mb & 0xff;
    uVar4 = (uint)reproduce;
    iVar1 = GetDMScriptRoot();
    uVar5 = FUN_007101f8(*(undefined4 *)(iVar1 + 0x4c));
    FUN_0080f710(uVar5,x,y,uVar4,uVar3,uVar2);
  }
  return;
}


// ====================================================================== //
// addr:      006acc04
// name:      PlayCurrentScenarioImmediately
// signature: DWS-native: procedure PlayCurrentScenarioImmediately()
// body_size: 78
// callers (0): (none)
// callees (4): FUN_007a4a90, FUN_007a4b94, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: procedure PlayCurrentScenarioImmediately() */

void __stdcall PlayCurrentScenarioImmediately(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  *(undefined1 *)(iVar1 + 0x6c) = 1;
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    iVar1 = GetPlayersCollection();
    iVar1 = FUN_007a4b94(*(undefined4 *)(iVar1 + 0x44));
    if (iVar1 != 0) {
      GetDMScriptRoot();
      iVar1 = GetPlayersCollection();
      FUN_007a4b94(*(undefined4 *)(iVar1 + 0x44));
      FUN_007a4a90();
    }
  }
  iVar1 = GetDMScriptRoot();
  *(undefined1 *)(iVar1 + 0x6c) = 0;
  return;
}


// ====================================================================== //
// addr:      0060e850
// name:      PointInSector
// signature: DWS-native: function PointInSector(cx, cy: Float; sx1, sy1: Float; sx2, sy2: Float; px, py: Float): Boolean
// body_size: 95
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function PointInSector(cx, cy: Float; sx1, sy1: Float; sx2, sy2: Float; px, py:
   Float): Boolean */

bool __stdcall
PointInSector(float cx,float cy,float sx1,float sy1,float sx2,float sy2,float px,float py)

{
  bool bVar1;
  
  if ((0.0 <= (cx - sx1) * (py - cy) + (sy1 - cy) * (px - cx)) ||
     ((cx - sx2) * (py - cy) + (sy2 - cy) * (px - cx) < 0.0)) {
    bVar1 = false;
  }
  else {
    bVar1 = true;
  }
  return bVar1;
}


// ====================================================================== //
// addr:      0060e8b4
// name:      PointLineClosestPoint
// signature: DWS-native: procedure PointLineClosestPoint(const px, py, pz, lpx, ply, lpz, ldx, ldy, ldz: Float; var x, y, z: Float)
// body_size: 109
// callers (0): (none)
// callees (2): FUN_004a2144, FUN_004a597c
// ====================================================================== //


/* DWS-native: procedure PointLineClosestPoint(const px, py, pz, lpx, ply, lpz, ldx, ldy, ldz:
   Float; var x, y, z: Float) */

void __stdcall
PointLineClosestPoint
          (float px,float py,float pz,float lpx,float ply,float lpz,float ldx,float ldy,float ldz,
          float *x,float y,float z)

{
  undefined4 in_ECX;
  undefined4 in_EDX;
  undefined1 *puVar1;
  undefined1 *puVar2;
  float *pfVar3;
  undefined1 local_34 [12];
  undefined1 local_28 [12];
  undefined1 local_1c [12];
  float local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  pfVar3 = &local_10;
  FUN_004a2144(local_1c,in_EDX,in_ECX,ldz,ldy,ldx);
  puVar2 = local_1c;
  FUN_004a2144(local_28);
  puVar1 = local_28;
  FUN_004a2144(local_34);
  FUN_004a597c(local_34,puVar1,puVar2,pfVar3);
  *x = local_10;
  *(undefined4 *)y = local_c;
  *(undefined4 *)z = local_8;
  return;
}


// ====================================================================== //
// addr:      006c4500
// name:      PointerToAddr
// signature: DWS-native: function PointerToAddr(const p: Pointer): Integer
// body_size: 10
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function PointerToAddr(const p: Pointer): Integer */

int __stdcall PointerToAddr(undefined *p)

{
  return (int)p;
}


// ====================================================================== //
// addr:      0060e42c
// name:      Pow
// signature: DWS-native: function Pow(const base, exponent: Float): Float
// body_size: 27
// callers (0): (none)
// callees (1): FUN_004a6410
// ====================================================================== //


/* DWS-native: function Pow(const base, exponent: Float): Float */

float __stdcall Pow(float base,float exponent)

{
  float fVar1;
  
  fVar1 = (float)FUN_004a6410();
  return fVar1;
}


// ====================================================================== //
// addr:      006bc9f8
// name:      PreloadAmbientThread
// signature: DWS-native: function PreloadAmbientThread(thread: Integer): Boolean
// body_size: 154
// callers (0): (none)
// callees (6): FUN_00425ddc, FUN_00514d0c, FUN_007102a4, FUN_00834e0c, FUN_008351cc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function PreloadAmbientThread(thread: Integer): Boolean */

bool __stdcall PreloadAmbientThread(int thread)

{
  undefined4 uVar1;
  char cVar2;
  bool bVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int *piVar7;
  
  if (thread == 0) {
    bVar3 = false;
  }
  else {
    iVar4 = FUN_00425ddc(*(undefined4 *)(thread + 8));
    iVar4 = iVar4 + -1;
    if (-1 < iVar4) {
      do {
        iVar5 = FUN_00834e0c(*(undefined4 *)(thread + 8),iVar4);
        uVar1 = *(undefined4 *)(iVar5 + 0x10);
        iVar5 = GetDMScriptRoot();
        iVar5 = FUN_007102a4(*(undefined4 *)(iVar5 + 0x4c));
        iVar5 = FUN_00514d0c(*(undefined4 *)(*(int *)(iVar5 + 0x10) + 0x30),uVar1);
        if (iVar5 != 0) {
          iVar6 = GetDMScriptRoot();
          piVar7 = (int *)FUN_008351cc(*(undefined4 *)(*(int *)(iVar6 + 0x4c) + 0x88));
          cVar2 = (**(code **)(*piVar7 + 0x44))(piVar7,*(undefined4 *)(iVar5 + 0x14));
          if (cVar2 == '\0') {
            iVar6 = GetDMScriptRoot();
            piVar7 = (int *)FUN_008351cc(*(undefined4 *)(*(int *)(iVar6 + 0x4c) + 0x88));
            (**(code **)(*piVar7 + 0x48))(piVar7,iVar5);
          }
        }
        iVar4 = iVar4 + -1;
      } while (iVar4 != -1);
    }
    bVar3 = true;
  }
  return bVar3;
}


// ====================================================================== //
// addr:      006b2464
// name:      PrepareSpaceChildren
// signature: DWS-native: procedure PrepareSpaceChildren
// body_size: 30
// callers (0): (none)
// callees (3): FUN_00710238, FUN_00828254, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure PrepareSpaceChildren */

void __stdcall PrepareSpaceChildren(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    FUN_00710238(*(undefined4 *)(iVar1 + 0x4c));
    FUN_00828254();
  }
  return;
}


// ====================================================================== //
// addr:      00611554
// name:      ProcessesToParserStruct
// signature: DWS-native: procedure ProcessesToParserStruct(const parser: integer)
// body_size: 293
// callers (0): (none)
// callees (9): CloseHandle, FUN_00404e00, FUN_00405400, FUN_00405454, FUN_0040ddf8, FUN_0060624c, FUN_0060626c, FUN_0060628c, ... +1 more
// ====================================================================== //


/* DWS-native: procedure ProcessesToParserStruct(const parser: integer) */

void __stdcall ProcessesToParserStruct(int parser)

{
  undefined1 *puVar1;
  int iVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_174;
  undefined4 uStack_168;
  undefined1 *puStack_164;
  undefined1 *puStack_160;
  undefined4 local_15c;
  undefined1 *puStack_158;
  undefined1 *puStack_154;
  undefined1 *local_144;
  undefined1 local_140;
  undefined4 local_13c;
  undefined1 local_138;
  undefined4 local_134;
  undefined4 local_130;
  undefined4 local_12c;
  undefined1 local_10c [260];
  HANDLE local_8;
  
  puStack_154 = &stack0xfffffffc;
  puStack_160 = &stack0xfffffffc;
  local_134 = 0;
  puStack_158 = &LAB_00611694;
  local_15c = *in_FS_OFFSET;
  *in_FS_OFFSET = &local_15c;
  puStack_164 = &LAB_00611671;
  uStack_168 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_168;
  local_8 = (HANDLE)FUN_0060624c(2,0);
  if (local_8 == (HANDLE)0x0) {
    *in_FS_OFFSET = uStack_168;
  }
  else {
    uStack_174 = *in_FS_OFFSET;
    *in_FS_OFFSET = &uStack_174;
    local_130 = 0x128;
    iVar2 = FUN_0060626c(local_8,&local_130);
    if (iVar2 != 0) {
      do {
        iVar2 = FUN_00895430(parser,&DAT_006116ac);
        local_144 = local_10c;
        local_140 = 6;
        local_13c = local_12c;
        local_138 = 0;
        FUN_0040ddf8("%s %d",&local_144,1,&local_134);
        FUN_00405454(iVar2 + 0x10,local_134);
        iVar2 = FUN_0060628c(local_8,&local_130);
      } while (iVar2 != 0);
      *in_FS_OFFSET = uStack_174;
      uStack_174 = 0x61165f;
      CloseHandle(local_8);
      return;
    }
    FUN_00404e00();
    *in_FS_OFFSET = uStack_168;
  }
  puVar1 = puStack_154;
  *in_FS_OFFSET = local_15c;
  puStack_154 = &LAB_0061169b;
  puStack_158 = (undefined1 *)0x611693;
  FUN_00405400(&local_134,local_15c,puVar1);
  return;
}


// ====================================================================== //
// addr:      006b37e4
// name:      PutDecalByName
// signature: DWS-native: function PutDecalByName(const x, y: Float; const decalname: String): Integer
// body_size: 70
// callers (0): (none)
// callees (5): FUN_004a2144, FUN_00710220, FUN_0080c680, FUN_00890d00, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function PutDecalByName(const x, y: Float; const decalname: String): Integer */

int __stdcall PutDecalByName(float x,float y,char *decalname)

{
  int iVar1;
  undefined4 uVar2;
  undefined1 local_10 [12];
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710220(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_0080c680(uVar2,decalname);
  if (iVar1 != 0) {
    FUN_004a2144(local_10);
    FUN_00890d00(*(undefined4 *)(iVar1 + 0x44),local_10);
  }
  return iVar1;
}


// ====================================================================== //
// addr:      006b3044
// name:      RaiseTerrain
// signature: DWS-native: procedure RaiseTerrain(const x, y: Integer; const round: Boolean; const mb: Integer; const delta: Float)
// body_size: 53
// callers (0): (none)
// callees (3): FUN_007101f8, FUN_0080f4a8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure RaiseTerrain(const x, y: Integer; const round: Boolean; const mb: Integer;
   const delta: Float) */

void __stdcall RaiseTerrain(int x,int y,bool round,int mb,float delta)

{
  int iVar1;
  uint uVar2;
  uint uVar3;
  undefined4 uVar4;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    uVar2 = (uint)round;
    uVar3 = mb & 0xff;
    iVar1 = GetDMScriptRoot();
    uVar4 = FUN_007101f8(*(undefined4 *)(iVar1 + 0x4c));
    FUN_0080f4a8(uVar4,x,y,delta,uVar3,uVar2);
  }
  return;
}


// ====================================================================== //
// addr:      006afda4
// name:      RayCastHeight
// signature: DWS-native: function RayCastHeight(x, y: Float): Float
// body_size: 34
// callers (0): (none)
// callees (2): FUN_007175f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function RayCastHeight(x, y: Float): Float */

float __stdcall RayCastHeight(float x,float y)

{
  int iVar1;
  float fVar2;
  undefined1 local_8 [4];
  
  iVar1 = GetDMScriptRoot();
  fVar2 = (float)FUN_007175f0(*(undefined4 *)(iVar1 + 0x4c),local_8);
  return fVar2;
}


// ====================================================================== //
// addr:      006afdc8
// name:      RayCastTerrain
// signature: DWS-native: function RayCastTerrain(x1, y1, z1, x2, y2, z2: Float; var xres, yres, zres: Float): Boolean
// body_size: 180
// callers (0): (none)
// callees (5): FUN_004a21e8, FUN_004a257c, FUN_004a3224, FUN_007101f8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function RayCastTerrain(x1, y1, z1, x2, y2, z2: Float; var xres, yres, zres: Float):
   Boolean */

bool __stdcall
RayCastTerrain(float x1,float y1,float z1,float x2,float y2,float z2,float *xres,float yres,
              float zres)

{
  undefined1 uVar1;
  int iVar2;
  int *piVar3;
  undefined4 in_ECX;
  undefined4 in_EDX;
  float10 in_ST0;
  undefined4 uVar4;
  float *pfVar5;
  float local_44;
  undefined4 local_40;
  undefined4 local_3c;
  undefined1 local_34 [16];
  undefined1 local_24 [16];
  undefined1 local_14 [16];
  
  FUN_004a21e8(local_14,in_EDX,in_ECX,0,-z1,y1,x1);
  FUN_004a21e8(local_24);
  FUN_004a257c(local_24,local_14,local_34);
  FUN_004a3224(local_34);
  if (in_ST0 <= (float10)0.0) {
    uVar1 = 0;
    *xres = 0.0;
    *(undefined4 *)yres = 0;
    *(undefined4 *)zres = 0;
  }
  else {
    pfVar5 = &local_44;
    uVar4 = 0;
    iVar2 = GetDMScriptRoot();
    piVar3 = (int *)FUN_007101f8(*(undefined4 *)(iVar2 + 0x4c));
    uVar1 = (**(code **)(*piVar3 + 100))(piVar3,local_14,local_34,uVar4,pfVar5);
    *xres = local_44;
    *(undefined4 *)yres = local_40;
    *(undefined4 *)zres = local_3c;
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006afe80
// name:      RayCastWater
// signature: DWS-native: function RayCastWater(x, y: Float; var h: Float): Boolean
// body_size: 73
// callers (0): (none)
// callees (3): FUN_007101f8, FUN_00811f68, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function RayCastWater(x, y: Float; var h: Float): Boolean */

bool __stdcall RayCastWater(float x,float y,float *h)

{
  float fVar1;
  int iVar2;
  float10 in_ST0;
  
  iVar2 = GetDMScriptRoot();
  FUN_007101f8(*(undefined4 *)(iVar2 + 0x4c));
  FUN_00811f68();
  *h = (float)in_ST0;
  fVar1 = *h;
  if (fVar1 <= -3.4e+38) {
    *h = 0.0;
  }
  return -3.4e+38 < fVar1;
}


// ====================================================================== //
// addr:      006100c8
// name:      ReadBoolean
// signature: DWS-native: procedure ReadBoolean(const fs: Integer; var val: Boolean)
// body_size: 57
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: procedure ReadBoolean(const fs: Integer; var val: Boolean) */

void __stdcall ReadBoolean(int fs,bool *val)

{
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_006100fa;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  if (fs != 0) {
    (**(code **)(*(int *)fs + 0xc))(fs,val,1);
  }
  *in_FS_OFFSET = uStack_1c;
  return;
}


// ====================================================================== //
// addr:      006101cc
// name:      ReadBuffer
// signature: DWS-native: procedure ReadBuffer(const fs: Integer; var val: Pointer; const size: Integer)
// body_size: 57
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: procedure ReadBuffer(const fs: Integer; var val: Pointer; const size: Integer) */

void __stdcall ReadBuffer(int fs,undefined **val,int size)

{
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_006101fe;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  if (fs != 0) {
    (**(code **)(*(int *)fs + 0xc))(fs,*val,size);
  }
  *in_FS_OFFSET = uStack_1c;
  return;
}


// ====================================================================== //
// addr:      00610188
// name:      ReadByte
// signature: DWS-native: procedure ReadByte(const fs: Integer; var val: Byte)
// body_size: 57
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: procedure ReadByte(const fs: Integer; var val: Byte) */

void __stdcall ReadByte(int fs,byte *val)

{
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_006101ba;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  if (fs != 0) {
    (**(code **)(*(int *)fs + 0xc))(fs,val,1);
  }
  *in_FS_OFFSET = uStack_1c;
  return;
}


// ====================================================================== //
// addr:      00610084
// name:      ReadFloat
// signature: DWS-native: procedure ReadFloat(const fs: Integer; var val: Float)
// body_size: 57
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: procedure ReadFloat(const fs: Integer; var val: Float) */

void __stdcall ReadFloat(int fs,float *val)

{
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_006100b6;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  if (fs != 0) {
    (**(code **)(*(int *)fs + 0xc))(fs,val,4);
  }
  *in_FS_OFFSET = uStack_1c;
  return;
}


// ====================================================================== //
// addr:      00610040
// name:      ReadInteger
// signature: DWS-native: procedure ReadInteger(const fs: Integer; var val: Integer)
// body_size: 57
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: procedure ReadInteger(const fs: Integer; var val: Integer) */

void __stdcall ReadInteger(int fs,int *val)

{
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_00610072;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  if (fs != 0) {
    (**(code **)(*(int *)fs + 0xc))(fs,val,4);
  }
  *in_FS_OFFSET = uStack_1c;
  return;
}


// ====================================================================== //
// addr:      0061010c
// name:      ReadString
// signature: DWS-native: procedure ReadString(const fs: Integer; var val: String)
// body_size: 96
// callers (0): (none)
// callees (3): FUN_00405400, FUN_00405454, FUN_00846a44
// ====================================================================== //


/* DWS-native: procedure ReadString(const fs: Integer; var val: String) */

void __stdcall ReadString(int fs,char **val)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_2c;
  undefined1 *puStack_28;
  undefined1 *puStack_24;
  undefined4 local_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  undefined4 local_8;
  
  puStack_18 = &stack0xfffffffc;
  puStack_24 = &stack0xfffffffc;
  local_8 = 0;
  puStack_1c = &LAB_00610176;
  local_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &local_20;
  puStack_28 = &LAB_00610156;
  uStack_2c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_2c;
  puVar1 = &stack0xfffffffc;
  puVar2 = &stack0xfffffffc;
  if (fs != 0) {
    FUN_00846a44(fs,&local_8);
    FUN_00405454(val,local_8);
    puVar1 = puStack_24;
    puVar2 = puStack_18;
  }
  puStack_18 = puVar2;
  puStack_24 = puVar1;
  puVar1 = puStack_18;
  *in_FS_OFFSET = uStack_2c;
  *in_FS_OFFSET = local_20;
  puStack_18 = &LAB_0061017d;
  puStack_1c = (undefined1 *)0x610175;
  FUN_00405400(&local_8,local_20,puVar1);
  return;
}


// ====================================================================== //
// addr:      006c4548
// name:      ReallocMem
// signature: DWS-native: procedure ReallocMem(var p: Pointer; size: Integer)
// body_size: 48
// callers (0): (none)
// callees (1): FUN_00402ecc
// ====================================================================== //


/* DWS-native: procedure ReallocMem(var p: Pointer; size: Integer) */

void __stdcall ReallocMem(undefined **p,int size)

{
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_006c4571;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  FUN_00402ecc(p,size);
  *in_FS_OFFSET = uStack_1c;
  return;
}


// ====================================================================== //
// addr:      0068a864
// name:      ReflectTrackNodeConnections
// signature: DWS-native: procedure ReflectTrackNodeConnections
// body_size: 28
// callers (0): (none)
// callees (3): FUN_007e4f34, FUN_007e5fa8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ReflectTrackNodeConnections */

void __stdcall ReflectTrackNodeConnections(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_007e5fa8(*(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x5c));
  FUN_007e4f34();
  return;
}


// ====================================================================== //
// addr:      006c4a9c
// name:      RefreshFileList
// signature: DWS-native: function RefreshFileList(const path: String): Integer
// body_size: 20
// callers (0): (none)
// callees (2): FUN_0070ada0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function RefreshFileList(const path: String): Integer */

int __stdcall RefreshFileList(char *path)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070ada0(uVar1,path);
  return iVar2;
}


// ====================================================================== //
// addr:      006ac234
// name:      RegenerateMapNeeded
// signature: DWS-native: procedure RegenerateMapNeeded()
// body_size: 16
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure RegenerateMapNeeded() */

void __stdcall RegenerateMapNeeded(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  *(undefined1 *)(*(int *)(iVar1 + 0x4c) + 0xf1) = 1;
  return;
}


// ====================================================================== //
// addr:      006767c0
// name:      RegisterGUIShortcut
// signature: DWS-native: procedure RegisterGUIShortcut(bignorefocus: Boolean; const name: String; const shortcut: String; const presstype: String; const executestate: String; tag: Integer)
// body_size: 58
// callers (0): (none)
// callees (4): FUN_00710248, FUN_0076b750, FUN_007701f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure RegisterGUIShortcut(bignorefocus: Boolean; const name: String; const
   shortcut: String; const presstype: String; const executestate: String; tag: Integer) */

void __stdcall
RegisterGUIShortcut(bool bignorefocus,char *name,char *shortcut,char *presstype,char *executestate,
                   int tag)

{
  undefined4 uVar1;
  uint uVar2;
  int iVar3;
  undefined4 uVar4;
  
  uVar1 = FUN_0076b750(presstype);
  uVar2 = (uint)bignorefocus;
  iVar3 = GetDMScriptRoot();
  uVar4 = FUN_00710248(*(undefined4 *)(iVar3 + 0x4c));
  FUN_007701f0(uVar4,shortcut,"SHIFT+CTRL+ALT+LBUTTON+RBUTTON+MBUTTON",uVar2,tag,executestate,name,
               uVar1);
  return;
}


// ====================================================================== //
// addr:      0067689c
// name:      RegisterGUIShortcutIgnoreShift
// signature: DWS-native: procedure RegisterGUIShortcutIgnoreShift(bignorefocus: Boolean; const name: String; const shortcut: String; const signoreshift: String; const presstype: String; const executestate: String; tag: Integer)
// body_size: 56
// callers (0): (none)
// callees (4): FUN_00710248, FUN_0076b750, FUN_007701f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure RegisterGUIShortcutIgnoreShift(bignorefocus: Boolean; const name: String;
   const shortcut: String; const signoreshift: String; const presstype: String; const executestate:
   String; tag: Integer) */

void __stdcall
RegisterGUIShortcutIgnoreShift
          (bool bignorefocus,char *name,char *shortcut,char *signoreshift,char *presstype,
          char *executestate,int tag)

{
  undefined4 uVar1;
  uint uVar2;
  int iVar3;
  undefined4 uVar4;
  
  uVar1 = FUN_0076b750(presstype);
  uVar2 = (uint)bignorefocus;
  iVar3 = GetDMScriptRoot();
  uVar4 = FUN_00710248(*(undefined4 *)(iVar3 + 0x4c));
  FUN_007701f0(uVar4,shortcut,signoreshift,uVar2,tag,executestate,name,uVar1);
  return;
}


// ====================================================================== //
// addr:      0067652c
// name:      ReloadGUILoadProgressBar
// signature: DWS-native: procedure ReloadGUILoadProgressBar()
// body_size: 114
// callers (0): (none)
// callees (4): FUN_00405400, FUN_005dcbec, FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ReloadGUILoadProgressBar() */

void __stdcall ReloadGUILoadProgressBar(void)

{
  undefined4 uVar1;
  undefined1 *puVar2;
  int iVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  puStack_c = &stack0xfffffffc;
  local_8 = 0;
  puStack_10 = &LAB_0067659e;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  iVar3 = GetDMScriptRoot();
  uVar1 = *(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x5c) + 0x5c);
  iVar3 = GetDMScriptRoot();
  FUN_005dcbec(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x50) + 0x108),uVar1,&local_8);
  uVar1 = local_8;
  iVar3 = GetDMScriptRoot();
  iVar3 = FUN_007101f0(*(undefined4 *)(iVar3 + 0x4c));
  (**(code **)(**(int **)(iVar3 + 0x13c) + 0x170))(*(int **)(iVar3 + 0x13c),uVar1);
  puVar2 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006765a5;
  puStack_10 = (undefined1 *)0x67659d;
  FUN_00405400(&local_8,uStack_14,puVar2);
  return;
}


// ====================================================================== //
// addr:      006765a8
// name:      ReloadGUISaveProgressBar
// signature: DWS-native: procedure ReloadGUISaveProgressBar()
// body_size: 114
// callers (0): (none)
// callees (4): FUN_00405400, FUN_005dcbec, FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ReloadGUISaveProgressBar() */

void __stdcall ReloadGUISaveProgressBar(void)

{
  undefined4 uVar1;
  undefined1 *puVar2;
  int iVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  puStack_c = &stack0xfffffffc;
  local_8 = 0;
  puStack_10 = &LAB_0067661a;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  iVar3 = GetDMScriptRoot();
  uVar1 = *(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x5c) + 0x60);
  iVar3 = GetDMScriptRoot();
  FUN_005dcbec(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x50) + 0x108),uVar1,&local_8);
  uVar1 = local_8;
  iVar3 = GetDMScriptRoot();
  iVar3 = FUN_007101f0(*(undefined4 *)(iVar3 + 0x4c));
  (**(code **)(**(int **)(iVar3 + 0x13c) + 0x170))(*(int **)(iVar3 + 0x13c),uVar1);
  puVar2 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_00676621;
  puStack_10 = (undefined1 *)0x676619;
  FUN_00405400(&local_8,uStack_14,puVar2);
  return;
}


// ====================================================================== //
// addr:      0064826c
// name:      ReloadGameObjectBaseName
// signature: DWS-native: procedure ReloadGameObjectBaseName(gohandle: Integer; const aracename, anewbase: String)
// body_size: 321
// callers (0): (none)
// callees (19): FUN_004c4b00, FUN_004cc3e4, FUN_004cc40c, FUN_004cc430, FUN_004cc458, FUN_00572df0, FUN_00573a00, FUN_00573ad8, ... +11 more
// ====================================================================== //


/* DWS-native: procedure ReloadGameObjectBaseName(gohandle: Integer; const aracename, anewbase:
   String) */

void __stdcall ReloadGameObjectBaseName(int gohandle,char *aracename,char *anewbase)

{
  char cVar1;
  undefined4 uVar2;
  int *piVar3;
  int iVar4;
  undefined4 uVar5;
  undefined4 uVar6;
  undefined4 uVar7;
  undefined4 uVar8;
  undefined4 uVar9;
  undefined4 uVar10;
  undefined4 uVar11;
  undefined1 local_38 [12];
  undefined4 local_2c;
  undefined4 local_28;
  undefined4 local_24;
  undefined4 local_20;
  undefined1 local_1c [12];
  undefined1 local_10 [12];
  
  uVar2 = GetDMScriptRoot();
  piVar3 = (int *)FUN_00706090(uVar2,gohandle);
  if (piVar3 != (int *)0x0) {
    if (aracename == (char *)0x0) {
      iVar4 = FUN_007c73fc(piVar3);
    }
    else {
      iVar4 = GetDMScriptRoot();
      uVar2 = FUN_00710068(*(undefined4 *)(iVar4 + 0x4c));
      iVar4 = FUN_00572df0(uVar2,aracename);
    }
    if (iVar4 == 0) {
      iVar4 = 0;
    }
    else {
      iVar4 = *(int *)(iVar4 + 0x34);
    }
    if (iVar4 == 0) {
      iVar4 = 0;
    }
    else {
      iVar4 = FUN_00573f58(iVar4,anewbase);
    }
    if (iVar4 != 0) {
      cVar1 = FUN_004cc40c(piVar3);
      if (cVar1 != '\0') {
        FUN_004cc3e4(piVar3);
        FUN_004c4b00();
      }
      cVar1 = FUN_004cc458(piVar3);
      if (cVar1 != '\0') {
        FUN_004cc430(piVar3);
        FUN_004c4b00();
      }
      uVar2 = FUN_00573a00(iVar4);
      FUN_007c76b8(piVar3,uVar2);
      FUN_00890d28(piVar3[0x12],local_10);
      FUN_00890d28(piVar3[0x13],local_1c);
      uVar11 = 0;
      uVar10 = 0;
      uVar9 = 0;
      uVar8 = 0;
      uVar7 = 0;
      uVar6 = 0;
      uVar5 = 0;
      FUN_00890d28(piVar3[0x11],local_38);
      uVar2 = FUN_00573ad8(iVar4);
      FUN_007c6e28(piVar3,uVar2,local_38,uVar5,uVar6,uVar7,uVar8,uVar9,uVar10,uVar11);
      FUN_007c8170(piVar3);
      FUN_00890c7c(piVar3[0x12],local_10);
      FUN_00890d00(piVar3[0x13],local_1c);
      iVar4 = GetDMScriptRoot();
      local_24 = *(undefined4 *)(*(int *)(iVar4 + 0x4c) + 0xe0);
      local_20 = *(undefined4 *)(*(int *)(iVar4 + 0x4c) + 0xe4);
      local_2c = 0xd2f1a9fc;
      local_28 = 0x3f50624d;
      (**(code **)(*piVar3 + 0x30))(piVar3,&local_2c);
    }
  }
  return;
}


// ====================================================================== //
// addr:      0064bc24
// name:      ReloadGameObjectLodActorByHandle
// signature: DWS-native: procedure ReloadGameObjectLodActorByHandle(gohandle: Integer; const asubfrom, asubnew: String)
// body_size: 27
// callers (0): (none)
// callees (3): FUN_0064bb60, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ReloadGameObjectLodActorByHandle(gohandle: Integer; const asubfrom,
   asubnew: String) */

void __stdcall ReloadGameObjectLodActorByHandle(int gohandle,char *asubfrom,char *asubnew)

{
  undefined4 uVar1;
  
  uVar1 = GetDMScriptRoot();
  FUN_00706090(uVar1,gohandle);
  FUN_0064bb60();
  return;
}


// ====================================================================== //
// addr:      00648194
// name:      ReloadGameObjectProperties
// signature: DWS-native: procedure ReloadGameObjectProperties(gohandle: Integer; const aracename, anewbase: String)
// body_size: 214
// callers (0): (none)
// callees (14): FUN_004c4b00, FUN_004cc3e4, FUN_004cc40c, FUN_004cc430, FUN_004cc458, FUN_00572df0, FUN_00573ad8, FUN_00573f58, ... +6 more
// ====================================================================== //


/* DWS-native: procedure ReloadGameObjectProperties(gohandle: Integer; const aracename, anewbase:
   String) */

void __stdcall ReloadGameObjectProperties(int gohandle,char *aracename,char *anewbase)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 != 0) {
    if (aracename == (char *)0x0) {
      iVar4 = FUN_007c73fc(iVar3);
    }
    else {
      iVar4 = GetDMScriptRoot();
      uVar2 = FUN_00710068(*(undefined4 *)(iVar4 + 0x4c));
      iVar4 = FUN_00572df0(uVar2,aracename);
    }
    if (iVar4 == 0) {
      iVar4 = 0;
    }
    else {
      iVar4 = *(int *)(iVar4 + 0x34);
    }
    if (iVar4 == 0) {
      iVar4 = 0;
    }
    else {
      iVar4 = FUN_00573f58(iVar4,anewbase);
    }
    if (iVar4 != 0) {
      cVar1 = FUN_004cc40c(iVar3);
      if (cVar1 != '\0') {
        FUN_004cc3e4(iVar3);
        FUN_004c4b00();
      }
      cVar1 = FUN_004cc458(iVar3);
      if (cVar1 != '\0') {
        FUN_004cc430(iVar3);
        FUN_004c4b00();
      }
      iVar5 = FUN_00573ad8(iVar4);
      FUN_007c65a4(iVar3,*(undefined4 *)(iVar5 + 0x20));
      iVar5 = FUN_00573ad8(iVar4);
      FUN_007c65a4(iVar3,*(undefined4 *)(iVar5 + 0x50));
      iVar4 = FUN_00573ad8(iVar4);
      FUN_007c65a4(iVar3,*(undefined4 *)(iVar4 + 0x40));
      *(undefined1 *)(iVar3 + 0x1a8) = 1;
      FUN_007c8170(iVar3);
    }
  }
  return;
}


// ====================================================================== //
// addr:      006b8e6c
// name:      ReloadProjectNeeded
// signature: DWS-native: procedure ReloadProjectNeeded()
// body_size: 16
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ReloadProjectNeeded() */

void __stdcall ReloadProjectNeeded(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  *(undefined1 *)(*(int *)(iVar1 + 0x4c) + 0x164) = 1;
  return;
}


// ====================================================================== //
// addr:      006119e0
// name:      RemoveFunction
// signature: DWS-native: function RemoveFunction(const funcargsdesc: string): boolean
// body_size: 209
// callers (0): (none)
// callees (11): FUN_00404574, FUN_00405400, FUN_00405498, FUN_00517364, FUN_00517400, FUN_00517c98, FUN_00517db4, FUN_00519134, ... +3 more
// ====================================================================== //


/* DWS-native: function RemoveFunction(const funcargsdesc: string): boolean */

bool __stdcall RemoveFunction(char *funcargsdesc)

{
  undefined1 *puVar1;
  char cVar2;
  undefined1 uVar3;
  int iVar4;
  undefined4 uVar5;
  int iVar6;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_2c;
  undefined1 *puStack_28;
  undefined1 *puStack_24;
  undefined4 local_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  undefined4 local_8;
  
  puStack_18 = &stack0xfffffffc;
  puStack_24 = &stack0xfffffffc;
  local_8 = 0;
  puStack_1c = &LAB_00611abd;
  local_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &local_20;
  puStack_28 = &LAB_00611a9b;
  uStack_2c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_2c;
  iVar4 = FUN_00517364(&PTR_LAB_005187e8,1);
  FUN_00517400(iVar4,funcargsdesc);
  FUN_00517c98(iVar4);
  cVar2 = FUN_00519134(iVar4,4);
  if (((cVar2 == '\0') && (cVar2 = FUN_00519134(iVar4,5), cVar2 == '\0')) ||
     (cVar2 = FUN_00517db4(iVar4,5), cVar2 == '\0')) {
    FUN_00405400(&local_8);
  }
  else {
    FUN_00405498(&local_8,*(undefined4 *)(*(int *)(iVar4 + 0x24) + 8));
  }
  uVar5 = GetDMScriptRoot();
  iVar6 = FUN_0070e9fc(uVar5,local_8);
  if (iVar6 != 0) {
    uVar5 = GetDMScriptRoot();
    FUN_00520430(uVar5,iVar6);
  }
  FUN_00404574(iVar4);
  puVar1 = puStack_18;
  *in_FS_OFFSET = uStack_2c;
  *in_FS_OFFSET = local_20;
  puStack_18 = &LAB_00611ac4;
  puStack_1c = (undefined1 *)0x611abc;
  uVar3 = FUN_00405400(&local_8,local_20,puVar1);
  return (bool)uVar3;
}


// ====================================================================== //
// addr:      006748e4
// name:      RemoveGUIChildren
// signature: DWS-native: procedure RemoveGUIChildren(index: Integer)
// body_size: 119
// callers (0): (none)
// callees (7): FUN_0040470c, FUN_004c9d70, FUN_004c9d90, FUN_007061c8, FUN_00710248, FUN_00770bb8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure RemoveGUIChildren(index: Integer) */

void __stdcall RemoveGUIChildren(int index)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  undefined4 uVar6;
  
  if ((0xfffe < index) || (index < -9)) {
    uVar2 = GetDMScriptRoot();
    iVar3 = FUN_007061c8(uVar2,index);
    if (iVar3 != 0) {
      iVar4 = FUN_004c9d90(iVar3);
      iVar4 = iVar4 + -1;
      if (-1 < iVar4) {
        do {
          uVar2 = FUN_004c9d70(iVar3,iVar4);
          cVar1 = FUN_0040470c(uVar2,&PTR_FUN_00867298);
          if (cVar1 != '\0') {
            uVar2 = FUN_004c9d70(iVar3,iVar4);
            iVar5 = GetDMScriptRoot();
            uVar6 = FUN_00710248(*(undefined4 *)(iVar5 + 0x4c));
            FUN_00770bb8(uVar6,uVar2);
          }
          iVar4 = iVar4 + -1;
        } while (iVar4 != -1);
      }
    }
  }
  return;
}


// ====================================================================== //
// addr:      006748a4
// name:      RemoveGUIElement
// signature: DWS-native: procedure RemoveGUIElement(index: Integer)
// body_size: 63
// callers (0): (none)
// callees (4): FUN_007061c8, FUN_00710248, FUN_00770bb8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure RemoveGUIElement(index: Integer) */

void __stdcall RemoveGUIElement(int index)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  if ((0xfffe < index) || (index < -9)) {
    uVar1 = GetDMScriptRoot();
    iVar2 = FUN_007061c8(uVar1,index);
    if (iVar2 != 0) {
      iVar3 = GetDMScriptRoot();
      uVar1 = FUN_00710248(*(undefined4 *)(iVar3 + 0x4c));
      FUN_00770bb8(uVar1,iVar2);
    }
  }
  return;
}


// ====================================================================== //
// addr:      00676264
// name:      RemoveGUIMiniMapPrimitive
// signature: DWS-native: procedure RemoveGUIMiniMapPrimitive(index: Integer)
// body_size: 60
// callers (0): (none)
// callees (4): FUN_00710248, FUN_007745b0, FUN_007745dc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure RemoveGUIMiniMapPrimitive(index: Integer) */

void __stdcall RemoveGUIMiniMapPrimitive(int index)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  uVar2 = FUN_007745b0(*(undefined4 *)(iVar1 + 700),index);
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_007745dc(*(undefined4 *)(iVar1 + 700),uVar2);
  return;
}


// ====================================================================== //
// addr:      00660df4
// name:      RemoveGroupByHandle
// signature: DWS-native: procedure RemoveGroupByHandle(grhandle: Integer)
// body_size: 31
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure RemoveGroupByHandle(grhandle: Integer) */

void __stdcall RemoveGroupByHandle(int grhandle)

{
  undefined4 uVar1;
  int *piVar2;
  
  uVar1 = GetDMScriptRoot();
  piVar2 = (int *)FUN_007060d8(uVar1,grhandle);
  if (piVar2 != (int *)0x0) {
    (**(code **)(*piVar2 + -4))(piVar2,1);
  }
  return;
}


// ====================================================================== //
// addr:      0060fb70
// name:      RenameFileStream
// signature: DWS-native: procedure RenameFileStream(const oldfilename, newfilename: String)
// body_size: 18
// callers (0): (none)
// callees (1): FUN_0040cff8
// ====================================================================== //


/* DWS-native: procedure RenameFileStream(const oldfilename, newfilename: String) */

void __stdcall RenameFileStream(char *oldfilename,char *newfilename)

{
  FUN_0040cff8(oldfilename,newfilename);
  return;
}


// ====================================================================== //
// addr:      006bca94
// name:      RequestAmbientThread
// signature: DWS-native: function RequestAmbientThread(thread: Integer): Boolean
// body_size: 93
// callers (0): (none)
// callees (5): FUN_00425ddc, FUN_00514d0c, FUN_007102a4, FUN_00834e0c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function RequestAmbientThread(thread: Integer): Boolean */

bool __stdcall RequestAmbientThread(int thread)

{
  undefined4 uVar1;
  bool bVar2;
  int iVar3;
  int iVar4;
  
  if (thread == 0) {
    bVar2 = false;
  }
  else {
    iVar3 = FUN_00425ddc(*(undefined4 *)(thread + 8));
    iVar3 = iVar3 + -1;
    if (-1 < iVar3) {
      do {
        iVar4 = FUN_00834e0c(*(undefined4 *)(thread + 8),iVar3);
        uVar1 = *(undefined4 *)(iVar4 + 0x10);
        iVar4 = GetDMScriptRoot();
        iVar4 = FUN_007102a4(*(undefined4 *)(iVar4 + 0x4c));
        iVar4 = FUN_00514d0c(*(undefined4 *)(*(int *)(iVar4 + 0x10) + 0x30),uVar1);
        if (iVar4 != 0) {
          *(undefined1 *)(iVar4 + 0x45) = 1;
        }
        iVar3 = iVar3 + -1;
      } while (iVar3 != -1);
    }
    bVar2 = true;
  }
  return bVar2;
}


// ====================================================================== //
// addr:      00603b60
// name:      ResetBlendToLightPattern
// signature: DWS-native: procedure ResetBlendToLightPattern
// body_size: 34
// callers (0): (none)
// callees (2): FUN_007eb658, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ResetBlendToLightPattern */

void __stdcall ResetBlendToLightPattern(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    FUN_007eb658(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x188));
  }
  return;
}


// ====================================================================== //
// addr:      006b4720
// name:      ResetPerformanceMonitor
// signature: DWS-native: procedure ResetPerformanceMonitor
// body_size: 17
// callers (0): (none)
// callees (2): FUN_0057d1b8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ResetPerformanceMonitor */

void __stdcall ResetPerformanceMonitor(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_0057d1b8(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x54));
  return;
}


// ====================================================================== //
// addr:      006ac360
// name:      RestartApplication
// signature: DWS-native: procedure RestartApplication
// body_size: 24
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure RestartApplication */

void __stdcall RestartApplication(void)

{
  int iVar1;
  
  *PTR_DAT_008fc9d8 = 1;
  iVar1 = GetDMScriptRoot();
  *(undefined1 *)(*(int *)(iVar1 + 0x4c) + 0xf0) = 1;
  return;
}


// ====================================================================== //
// addr:      006ac378
// name:      RestartApplicationParam
// signature: DWS-native: procedure RestartApplicationParam(const param: string)
// body_size: 43
// callers (0): (none)
// callees (2): FUN_00405454, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure RestartApplicationParam(const param: string) */

void __stdcall RestartApplicationParam(char *param)

{
  int iVar1;
  
  *PTR_DAT_008fc9d8 = 1;
  FUN_00405454(PTR_DAT_008fcdf4,param);
  iVar1 = GetDMScriptRoot();
  *(undefined1 *)(*(int *)(iVar1 + 0x4c) + 0xf0) = 1;
  return;
}


// ====================================================================== //
// addr:      0060e1cc
// name:      Round
// signature: DWS-native: function Round(const val: Float): Integer
// body_size: 15
// callers (0): (none)
// callees (1): FUN_004a6a5c
// ====================================================================== //


/* DWS-native: function Round(const val: Float): Integer */

int __stdcall Round(float val)

{
  int iVar1;
  
  iVar1 = FUN_004a6a5c();
  return iVar1;
}


// ====================================================================== //
// addr:      0060daa4
// name:      SafeErrorLog
// signature: DWS-native: procedure SafeErrorLog(const msg: String)
// body_size: 62
// callers (0): (none)
// callees (3): FUN_00405400, FUN_00891628, FUN_008cea24
// ====================================================================== //


/* DWS-native: procedure SafeErrorLog(const msg: String) */

void __stdcall SafeErrorLog(char *msg)

{
  undefined1 *puVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  puStack_c = &stack0xfffffffc;
  local_8 = 0;
  puStack_10 = &LAB_0060dae2;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  FUN_008cea24(msg,&local_8);
  FUN_00891628(DAT_008fa30c);
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_0060dae9;
  puStack_10 = (undefined1 *)0x60dae1;
  FUN_00405400(&local_8,uStack_14,puVar1);
  return;
}


// ====================================================================== //
// addr:      0060da0c
// name:      SafeLog
// signature: DWS-native: procedure SafeLog(const msg: String)
// body_size: 62
// callers (0): (none)
// callees (3): FUN_00405400, FUN_00891628, FUN_008ce9bc
// ====================================================================== //


/* DWS-native: procedure SafeLog(const msg: String) */

void __stdcall SafeLog(char *msg)

{
  undefined1 *puVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  puStack_c = &stack0xfffffffc;
  local_8 = 0;
  puStack_10 = &LAB_0060da4a;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  FUN_008ce9bc(msg,&local_8);
  FUN_00891628(DAT_008fa30c);
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_0060da51;
  puStack_10 = (undefined1 *)0x60da49;
  FUN_00405400(&local_8,uStack_14,puVar1);
  return;
}


// ====================================================================== //
// addr:      0060dbc0
// name:      SafeLogClose
// signature: DWS-native: procedure SafeLogClose()
// body_size: 16
// callers (0): (none)
// callees (2): FUN_00891628, FUN_008ce6cc
// ====================================================================== //


/* DWS-native: procedure SafeLogClose() */

void __stdcall SafeLogClose(void)

{
  FUN_008ce6cc();
  FUN_00891628(DAT_008fa30c);
  return;
}


// ====================================================================== //
// addr:      0060da58
// name:      SafeLogEx
// signature: DWS-native: procedure SafeLogEx(const msg: String)
// body_size: 62
// callers (0): (none)
// callees (3): FUN_00405400, FUN_00891628, FUN_008ce9a4
// ====================================================================== //


/* DWS-native: procedure SafeLogEx(const msg: String) */

void __stdcall SafeLogEx(char *msg)

{
  undefined1 *puVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  puStack_c = &stack0xfffffffc;
  local_8 = 0;
  puStack_10 = &LAB_0060da96;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  FUN_008ce9a4(msg,&local_8);
  FUN_00891628(DAT_008fa30c);
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_0060da9d;
  puStack_10 = (undefined1 *)0x60da95;
  FUN_00405400(&local_8,uStack_14,puVar1);
  return;
}


// ====================================================================== //
// addr:      0060db3c
// name:      SafeLogOpen
// signature: DWS-native: procedure SafeLogOpen(const msg: String)
// body_size: 85
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405780, FUN_00891628, FUN_008ce5ec
// ====================================================================== //


/* DWS-native: procedure SafeLogOpen(const msg: String) */

void __stdcall SafeLogOpen(char *msg)

{
  undefined4 in_ECX;
  undefined4 *in_FS_OFFSET;
  char *pcVar1;
  char *pcVar2;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  puStack_c = &stack0xfffffffc;
  local_8 = 0;
  puStack_10 = &LAB_0060db91;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  pcVar2 = "----- ";
  pcVar1 = " -----";
  FUN_00405780(&local_8,3,in_ECX," -----",msg);
  FUN_008ce5ec(local_8);
  FUN_00891628(DAT_008fa30c);
  *in_FS_OFFSET = pcVar1;
  FUN_00405400(&local_8,pcVar1,pcVar2,&LAB_0060db98);
  return;
}


// ====================================================================== //
// addr:      0060daf0
// name:      SafeTimeLog
// signature: DWS-native: procedure SafeTimeLog(const msg: String)
// body_size: 62
// callers (0): (none)
// callees (3): FUN_00405400, FUN_00891628, FUN_008cea8c
// ====================================================================== //


/* DWS-native: procedure SafeTimeLog(const msg: String) */

void __stdcall SafeTimeLog(char *msg)

{
  undefined1 *puVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  puStack_c = &stack0xfffffffc;
  local_8 = 0;
  puStack_10 = &LAB_0060db2e;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  FUN_008cea8c(msg,&local_8);
  FUN_00891628(DAT_008fa30c);
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_0060db35;
  puStack_10 = (undefined1 *)0x60db2d;
  FUN_00405400(&local_8,uStack_14,puVar1);
  return;
}


// ====================================================================== //
// addr:      0060da04
// name:      SafeTrace
// signature: DWS-native: procedure SafeTrace(const msg: String)
// body_size: 7
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: procedure SafeTrace(const msg: String) */

void __stdcall SafeTrace(char *msg)

{
  return;
}


// ====================================================================== //
// addr:      0060dea0
// name:      SameText
// signature: DWS-native: function SameText(const s1: String; const s2: String): Boolean
// body_size: 18
// callers (0): (none)
// callees (1): FUN_0040be30
// ====================================================================== //


/* DWS-native: function SameText(const s1: String; const s2: String): Boolean */

bool __stdcall SameText(char *s1,char *s2)

{
  undefined1 uVar1;
  
  uVar1 = FUN_0040be30(s1,s2);
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006c565c
// name:      SaveClassToFile
// signature: DWS-native: procedure SaveClassToFile(const filename, classname: String)
// body_size: 100
// callers (0): (none)
// callees (7): FUN_00404574, FUN_0051fcb0, FUN_0070c2b4, FUN_008986c0, FUN_0089940c, FUN_00899dbc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SaveClassToFile(const filename, classname: String) */

void __stdcall SaveClassToFile(char *filename,char *classname)

{
  undefined4 uVar1;
  int iVar2;
  undefined4 uVar3;
  undefined4 uVar4;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_0051fcb0(uVar1,classname);
  if ((iVar2 != 0) && (*(char *)(iVar2 + 0x2c) == '\a')) {
    uVar1 = FUN_008986c0(&PTR_FUN_00894eb4,1);
    uVar3 = FUN_00899dbc(uVar1,0,0,0,0);
    uVar4 = GetDMScriptRoot();
    FUN_0070c2b4(uVar4,iVar2,uVar3);
    FUN_0089940c(uVar1,filename);
    FUN_00404574(uVar1);
  }
  return;
}


// ====================================================================== //
// addr:      0060f7f8
// name:      SavePresetStatsToBMP
// signature: DWS-native: procedure SavePresetStatsToBMP(const amapfilename, abmpfilename: String)
// body_size: 415
// callers (0): (none)
// callees (9): FUN_00404574, FUN_00432be8, FUN_00437030, FUN_00437600, FUN_004c32fc, FUN_004c3618, FUN_00730d6c, FUN_00731360, ... +1 more
// ====================================================================== //


/* DWS-native: procedure SavePresetStatsToBMP(const amapfilename, abmpfilename: String) */

void __stdcall SavePresetStatsToBMP(char *amapfilename,char *abmpfilename)

{
  char cVar1;
  int *piVar2;
  int *piVar3;
  int iVar4;
  undefined4 uVar5;
  undefined2 extraout_var;
  int iVar6;
  undefined4 uVar7;
  int local_24;
  int local_1c;
  int local_18;
  int local_14;
  int local_10;
  int local_c;
  int local_8;
  
  cVar1 = FUN_004c3618(amapfilename);
  if (cVar1 != '\0') {
    piVar2 = (int *)FUN_004c32fc(amapfilename,CONCAT22(extraout_var,0x20),0);
    piVar3 = (int *)FUN_00437030(&PTR_FUN_004308c8,1);
    (**(code **)(*piVar2 + 0xc))(piVar2,&local_10,4);
    (**(code **)(*piVar2 + 0xc))(piVar2,&local_14,4);
    (**(code **)(*piVar3 + 0x40))(piVar3,local_10);
    (**(code **)(*piVar3 + 0x34))(piVar3,local_14);
    if (-1 < local_10 + -1) {
      local_24 = local_10;
      local_18 = 0;
      do {
        if (-1 < local_14 + -1) {
          local_1c = 0;
          iVar6 = local_14;
          do {
            (**(code **)(*piVar2 + 0xc))(piVar2,&local_8,4);
            (**(code **)(*piVar2 + 0xc))(piVar2,&local_c,4);
            if ((local_8 < 0) || (local_c < 0)) {
              uVar7 = 0;
              uVar5 = FUN_00437600(piVar3);
              FUN_00432be8(uVar5,local_18,local_1c,uVar7);
            }
            else {
              iVar4 = GetDMScriptRoot();
              iVar4 = FUN_00731360(*(undefined4 *)(*(int *)(*(int *)(iVar4 + 0x4c) + 0x1a8) + 0x48),
                                   local_8);
              if (iVar4 == 0) {
                uVar7 = 0;
                uVar5 = FUN_00437600(piVar3);
                FUN_00432be8(uVar5,local_18,local_1c,uVar7);
              }
              else {
                iVar4 = FUN_00730d6c(*(undefined4 *)(iVar4 + 0x1c),local_c);
                if (iVar4 == 0) {
                  uVar7 = 0;
                  uVar5 = FUN_00437600(piVar3);
                  FUN_00432be8(uVar5,local_18,local_1c,uVar7);
                }
                else {
                  iVar4 = *(int *)(iVar4 + 0x20) + *(int *)(iVar4 + 0x24) * 0x100 +
                          *(int *)(iVar4 + 0x28) * 0x10000;
                  uVar5 = FUN_00437600(piVar3);
                  FUN_00432be8(uVar5,local_18,local_1c,iVar4);
                }
              }
            }
            local_1c = local_1c + 1;
            iVar6 = iVar6 + -1;
          } while (iVar6 != 0);
        }
        local_18 = local_18 + 1;
        local_24 = local_24 + -1;
      } while (local_24 != 0);
    }
    (**(code **)(*piVar3 + 0x50))(piVar3,abmpfilename);
    (**(code **)(*piVar3 + -4))(piVar3,1);
    FUN_00404574(piVar2);
  }
  return;
}


// ====================================================================== //
// addr:      006c5738
// name:      SaveSerialToParser
// signature: DWS-native: procedure SaveSerialToParser(const parserhnd: Integer; clean: Boolean)
// body_size: 43
// callers (0): (none)
// callees (3): FUN_0070643c, FUN_0070c6b4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SaveSerialToParser(const parserhnd: Integer; clean: Boolean) */

void __stdcall SaveSerialToParser(int parserhnd,bool clean)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070643c(uVar1,parserhnd);
  if (iVar2 != 0) {
    uVar1 = GetDMScriptRoot();
    FUN_0070c6b4(uVar1,parserhnd,clean);
  }
  return;
}


// ====================================================================== //
// addr:      006c5578
// name:      SaveStreamTypeBase
// signature: DWS-native: procedure SaveStreamTypeBase(const fs: Integer; const typ, addr: Pointer; const nam: String; const sm: Integer; useproc: boolean)
// body_size: 39
// callers (0): (none)
// callees (2): FUN_0070b3b4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SaveStreamTypeBase(const fs: Integer; const typ, addr: Pointer; const nam:
   String; const sm: Integer; useproc: boolean) */

void __stdcall
SaveStreamTypeBase(int fs,undefined *typ,undefined *addr,char *nam,int sm,bool useproc)

{
  uint uVar1;
  undefined4 uVar2;
  
  uVar1 = (uint)useproc;
  uVar2 = GetDMScriptRoot();
  FUN_0070b3b4(uVar2,fs,typ,uVar1,sm,nam,addr);
  return;
}


// ====================================================================== //
// addr:      006aabd4
// name:      ScreenToWorldRayCast
// signature: DWS-native: procedure ScreenToWorldRayCast(ascreenx, ascreeny: Integer; var arayx, arayy, arayz: Float)
// body_size: 343
// callers (0): (none)
// callees (13): FUN_004a215c, FUN_004a21c8, FUN_004a238c, FUN_004a257c, FUN_004a29e8, FUN_004a3418, FUN_004a36cc, FUN_004ca428, ... +5 more
// ====================================================================== //


/* DWS-native: procedure ScreenToWorldRayCast(ascreenx, ascreeny: Integer; var arayx, arayy, arayz:
   Float) */

void __stdcall ScreenToWorldRayCast(int ascreenx,int ascreeny,float *arayx,float arayy,float arayz)

{
  char cVar1;
  int iVar2;
  undefined4 uVar3;
  int *piVar4;
  float10 in_ST0;
  float10 in_ST1;
  undefined4 uVar5;
  undefined1 *puVar6;
  float *pfVar7;
  undefined1 local_8c [16];
  undefined1 local_7c [12];
  undefined1 local_70 [12];
  undefined1 local_64 [16];
  float local_54;
  undefined4 local_50;
  float local_4c;
  undefined1 local_44 [12];
  undefined1 local_38 [4];
  undefined4 local_34;
  undefined1 local_28 [8];
  float local_20;
  undefined1 local_18 [16];
  float local_8;
  
  iVar2 = GetDMScriptRoot();
  uVar3 = FUN_00710280(*(undefined4 *)(iVar2 + 0x4c));
  puVar6 = local_44;
  iVar2 = GetDMScriptRoot();
  FUN_00716420(*(undefined4 *)(iVar2 + 0x4c),ascreenx,ascreeny,puVar6);
  FUN_004ca428(uVar3,local_28);
  local_20 = -local_20;
  FUN_004a21c8(local_44,local_64);
  FUN_004a257c(local_64,local_28,local_18);
  FUN_004a3418(local_18);
  pfVar7 = &local_54;
  uVar5 = 0;
  iVar2 = GetDMScriptRoot();
  piVar4 = (int *)FUN_007101f8(*(undefined4 *)(iVar2 + 0x4c));
  cVar1 = (**(code **)(*piVar4 + 100))(piVar4,local_28,local_18,uVar5,pfVar7);
  if (cVar1 == '\0') {
    local_4c = -local_4c;
    FUN_004ca428(uVar3,local_64);
    FUN_004a257c(&local_54,local_64,local_38);
    local_34 = 0;
    FUN_004a3418(local_38);
    FUN_004a215c(&local_54,local_70);
    FUN_004ca428(uVar3,local_64);
    FUN_004a215c(local_64,local_7c);
    FUN_005103e0(local_7c,local_70);
    local_8 = (float)in_ST0;
    FUN_004a29e8(local_18,local_38);
    local_8 = (float)((float10)local_8 / in_ST1);
    FUN_004a36cc(local_18,local_64);
    FUN_004ca428(uVar3,local_8c);
    FUN_004a238c(local_8c,local_64,&local_54);
  }
  else {
    local_4c = -local_4c;
  }
  *arayx = local_54;
  *(undefined4 *)arayy = local_50;
  *(float *)arayz = local_4c;
  return;
}


// ====================================================================== //
// addr:      00610298
// name:      SeekBoolean
// signature: DWS-native: procedure SeekBoolean(const fs: Integer)
// body_size: 55
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: procedure SeekBoolean(const fs: Integer) */

void __stdcall SeekBoolean(int fs)

{
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_006102c8;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  if (fs != 0) {
    (**(code **)(*(int *)fs + 0x18))(fs,1,*(int *)fs,1,0);
  }
  *in_FS_OFFSET = uStack_1c;
  return;
}


// ====================================================================== //
// addr:      0061035c
// name:      SeekBuffer
// signature: DWS-native: procedure SeekBuffer(const fs, size: Integer)
// body_size: 59
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: procedure SeekBuffer(const fs, size: Integer) */

void __stdcall SeekBuffer(int fs,int size)

{
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_00610390;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  if (fs != 0) {
    (**(code **)(*(int *)fs + 0x18))
              (fs,CONCAT31((int3)(size >> 0x1f),1),*(int *)fs,size,size >> 0x1f);
  }
  *in_FS_OFFSET = uStack_1c;
  return;
}


// ====================================================================== //
// addr:      00610318
// name:      SeekByte
// signature: DWS-native: procedure SeekByte(const fs: Integer)
// body_size: 55
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: procedure SeekByte(const fs: Integer) */

void __stdcall SeekByte(int fs)

{
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_00610348;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  if (fs != 0) {
    (**(code **)(*(int *)fs + 0x18))(fs,1,*(int *)fs,1,0);
  }
  *in_FS_OFFSET = uStack_1c;
  return;
}


// ====================================================================== //
// addr:      00610254
// name:      SeekFloat
// signature: DWS-native: procedure SeekFloat(const fs: Integer)
// body_size: 55
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: procedure SeekFloat(const fs: Integer) */

void __stdcall SeekFloat(int fs)

{
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_00610284;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  if (fs != 0) {
    (**(code **)(*(int *)fs + 0x18))(fs,1,*(int *)fs,4,0);
  }
  *in_FS_OFFSET = uStack_1c;
  return;
}


// ====================================================================== //
// addr:      00610210
// name:      SeekInteger
// signature: DWS-native: procedure SeekInteger(const fs: Integer)
// body_size: 55
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: procedure SeekInteger(const fs: Integer) */

void __stdcall SeekInteger(int fs)

{
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_00610240;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  if (fs != 0) {
    (**(code **)(*(int *)fs + 0x18))(fs,1,*(int *)fs,4,0);
  }
  *in_FS_OFFSET = uStack_1c;
  return;
}


// ====================================================================== //
// addr:      006c55f8
// name:      SeekStreamTypeBase
// signature: DWS-native: procedure SeekStreamTypeBase(const fs: Integer; const typ: Pointer; const nam: String; const sm: Integer; useproc: boolean)
// body_size: 35
// callers (0): (none)
// callees (2): FUN_0070b52c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SeekStreamTypeBase(const fs: Integer; const typ: Pointer; const nam:
   String; const sm: Integer; useproc: boolean) */

void __stdcall SeekStreamTypeBase(int fs,undefined *typ,char *nam,int sm,bool useproc)

{
  uint uVar1;
  undefined4 uVar2;
  
  uVar1 = (uint)useproc;
  uVar2 = GetDMScriptRoot();
  FUN_0070b52c(uVar2,fs,typ,uVar1,sm,nam);
  return;
}


// ====================================================================== //
// addr:      006102dc
// name:      SeekString
// signature: DWS-native: procedure SeekString(const fs: Integer)
// body_size: 49
// callers (0): (none)
// callees (1): FUN_008469a8
// ====================================================================== //


/* DWS-native: procedure SeekString(const fs: Integer) */

void __stdcall SeekString(int fs)

{
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_00610306;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  if (fs != 0) {
    FUN_008469a8();
  }
  *in_FS_OFFSET = uStack_1c;
  return;
}


// ====================================================================== //
// addr:      006c56f0
// name:      SerializedToSerialTypes
// signature: DWS-native: procedure SerializedToSerialTypes(const clean: Boolean)
// body_size: 20
// callers (0): (none)
// callees (2): FUN_0070bf48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SerializedToSerialTypes(const clean: Boolean) */

void __stdcall SerializedToSerialTypes(bool clean)

{
  undefined4 uVar1;
  
  uVar1 = GetDMScriptRoot();
  FUN_0070bf48(uVar1,clean);
  return;
}


// ====================================================================== //
// addr:      006bbf0c
// name:      SetAbsSoundManagerListenerAsObject
// signature: DWS-native: procedure SetAbsSoundManagerListenerAsObject(const val : Boolean)
// body_size: 93
// callers (0): (none)
// callees (4): FUN_004cb720, FUN_007101f0, FUN_00710280, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetAbsSoundManagerListenerAsObject(const val : Boolean) */

void __stdcall SetAbsSoundManagerListenerAsObject(bool val)

{
  int iVar1;
  undefined4 uVar2;
  
  if (val) {
    iVar1 = GetDMScriptRoot();
    uVar2 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
    FUN_004cb720(*(undefined4 *)(iVar1 + 0xc0),uVar2);
  }
  else {
    iVar1 = GetDMScriptRoot();
    uVar2 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
    FUN_004cb720(*(undefined4 *)(iVar1 + 0xc0),uVar2);
  }
  return;
}


// ====================================================================== //
// addr:      0068afec
// name:      SetActiveTrackNodeList
// signature: DWS-native: procedure SetActiveTrackNodeList(index : Integer)
// body_size: 42
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetActiveTrackNodeList(index : Integer) */

void __stdcall SetActiveTrackNodeList(int index)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = *(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x5c);
  if ((-1 < index) && (index < *(int *)(iVar1 + 0xc))) {
    *(int *)(iVar1 + 0x1c) = index;
  }
  return;
}


// ====================================================================== //
// addr:      00698924
// name:      SetAllFormationLogicsMaxWidth
// signature: DWS-native: procedure SetAllFormationLogicsMaxWidth(cmaxwidth: Float)
// body_size: 159
// callers (0): (none)
// callees (2): GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: procedure SetAllFormationLogicsMaxWidth(cmaxwidth: Float) */

void __stdcall SetAllFormationLogicsMaxWidth(float cmaxwidth)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  *(float *)(*(int *)(iVar1 + 0x4c) + 0x3c) = cmaxwidth;
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  *(float *)(*(int *)(iVar1 + 0x50) + 0x3c) = cmaxwidth;
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  *(float *)(*(int *)(iVar1 + 0x54) + 0x3c) = cmaxwidth;
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  *(float *)(*(int *)(iVar1 + 0x58) + 0x3c) = cmaxwidth;
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  *(float *)(*(int *)(iVar1 + 0x5c) + 0x3c) = cmaxwidth;
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  *(float *)(*(int *)(iVar1 + 0x60) + 0x3c) = cmaxwidth;
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  *(float *)(*(int *)(iVar1 + 100) + 0x3c) = cmaxwidth;
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  *(float *)(*(int *)(iVar1 + 0x68) + 0x3c) = cmaxwidth;
  return;
}


// ====================================================================== //
// addr:      006afc54
// name:      SetAntiAliasing
// signature: DWS-native: procedure SetAntiAliasing(const val: String)
// body_size: 53
// callers (0): (none)
// callees (3): FUN_00717968, FUN_00895358, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetAntiAliasing(const val: String) */

void __stdcall SetAntiAliasing(char *val)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    uVar2 = FUN_00895358(PTR_PTR_008fbbdc,5,val,0);
    iVar1 = GetDMScriptRoot();
    FUN_00717968(*(undefined4 *)(iVar1 + 0x4c),uVar2);
  }
  return;
}


// ====================================================================== //
// addr:      00603a40
// name:      SetBlendToLightPattern
// signature: DWS-native: procedure SetBlendToLightPattern(const id : String)
// body_size: 43
// callers (0): (none)
// callees (2): FUN_007ea618, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetBlendToLightPattern(const id : String) */

void __stdcall SetBlendToLightPattern(char *id)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    FUN_007ea618(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x188),id);
  }
  return;
}


// ====================================================================== //
// addr:      006039f0
// name:      SetBlendToLightPatternInterval
// signature: DWS-native: procedure SetBlendToLightPatternInterval(interval : Integer)
// body_size: 41
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetBlendToLightPatternInterval(interval : Integer) */

void __stdcall SetBlendToLightPatternInterval(int interval)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    *(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x188) + 0x24) = interval;
  }
  return;
}


// ====================================================================== //
// addr:      006c3348
// name:      SetBoolValueByIndex
// signature: DWS-native: procedure SetBoolValueByIndex(index: Integer; value: Boolean)
// body_size: 26
// callers (0): (none)
// callees (2): FUN_0086444c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetBoolValueByIndex(index: Integer; value: Boolean) */

void __stdcall SetBoolValueByIndex(int index,bool value)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_0086444c(*(undefined4 *)(iVar1 + 0x50),index,value);
  return;
}


// ====================================================================== //
// addr:      006c326c
// name:      SetBoolValueByName
// signature: DWS-native: procedure SetBoolValueByName(const name: String; value: Boolean)
// body_size: 26
// callers (0): (none)
// callees (2): FUN_008641d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetBoolValueByName(const name: String; value: Boolean) */

void __stdcall SetBoolValueByName(char *name,bool value)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_008641d8(*(undefined4 *)(iVar1 + 0x50),name,value);
  return;
}


// ====================================================================== //
// addr:      006b8804
// name:      SetClipCursor
// signature: DWS-native: procedure SetClipCursor(const val: boolean)
// body_size: 23
// callers (0): (none)
// callees (2): FUN_00717a64, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetClipCursor(const val: boolean) */

void __stdcall SetClipCursor(bool val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00717a64(*(undefined4 *)(iVar1 + 0x4c),val);
  return;
}


// ====================================================================== //
// addr:      006afb20
// name:      SetDOFEnable
// signature: DWS-native: procedure SetDOFEnable(const val: Boolean)
// body_size: 40
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetDOFEnable(const val: Boolean) */

void __stdcall SetDOFEnable(bool val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
    *(bool *)(iVar1 + 0x160) = val;
  }
  return;
}


// ====================================================================== //
// addr:      006af9a0
// name:      SetDateTimeManagerEnabled
// signature: DWS-native: procedure SetDateTimeManagerEnabled(enabled: Boolean)
// body_size: 18
// callers (0): (none)
// callees (1): FUN_00872ce4
// ====================================================================== //


/* DWS-native: procedure SetDateTimeManagerEnabled(enabled: Boolean) */

void __stdcall SetDateTimeManagerEnabled(bool enabled)

{
  int iVar1;
  
  iVar1 = FUN_00872ce4();
  *(bool *)(iVar1 + 0x1c) = enabled;
  return;
}


// ====================================================================== //
// addr:      006a90f8
// name:      SetDay
// signature: DWS-native: procedure SetDay(day: Integer)
// body_size: 40
// callers (0): (none)
// callees (3): FUN_00705db4, FUN_0087302c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetDay(day: Integer) */

void __stdcall SetDay(int day)

{
  int iVar1;
  undefined4 uVar2;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705db4();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    uVar2 = FUN_00705db4();
    FUN_0087302c(uVar2,(undefined2)day);
  }
  return;
}


// ====================================================================== //
// addr:      006aedfc
// name:      SetDisplayMode
// signature: DWS-native: procedure SetDisplayMode(const mode: String)
// body_size: 63
// callers (0): (none)
// callees (3): FUN_00717b9c, FUN_00895358, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetDisplayMode(const mode: String) */

void __stdcall SetDisplayMode(char *mode)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00895358(PTR_PTR_008fc354,3,mode,
                       *(undefined1 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x19c));
  iVar1 = GetDMScriptRoot();
  FUN_00717b9c(*(undefined4 *)(iVar1 + 0x4c),uVar2);
  return;
}


// ====================================================================== //
// addr:      006afbb8
// name:      SetFXAAEnable
// signature: DWS-native: procedure SetFXAAEnable(const val: Boolean)
// body_size: 40
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetFXAAEnable(const val: Boolean) */

void __stdcall SetFXAAEnable(bool val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
    *(bool *)(iVar1 + 0x162) = val;
  }
  return;
}


// ====================================================================== //
// addr:      006c32e0
// name:      SetFloatValueByIndex
// signature: DWS-native: procedure SetFloatValueByIndex(index: Integer; value: Float)
// body_size: 26
// callers (0): (none)
// callees (2): FUN_0086429c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetFloatValueByIndex(index: Integer; value: Float) */

void __stdcall SetFloatValueByIndex(int index,float value)

{
  int iVar1;
  undefined4 extraout_ECX;
  
  iVar1 = GetDMScriptRoot();
  FUN_0086429c(*(undefined4 *)(iVar1 + 0x50),index,extraout_ECX,value);
  return;
}


// ====================================================================== //
// addr:      006c31e4
// name:      SetFloatValueByName
// signature: DWS-native: procedure SetFloatValueByName(const name: String; value: Float)
// body_size: 26
// callers (0): (none)
// callees (2): FUN_00864040, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetFloatValueByName(const name: String; value: Float) */

void __stdcall SetFloatValueByName(char *name,float value)

{
  int iVar1;
  undefined4 extraout_ECX;
  
  iVar1 = GetDMScriptRoot();
  FUN_00864040(*(undefined4 *)(iVar1 + 0x50),name,extraout_ECX,value);
  return;
}


// ====================================================================== //
// addr:      006b475c
// name:      SetFogEnable
// signature: DWS-native: procedure SetFogEnable(const val: Boolean)
// body_size: 31
// callers (0): (none)
// callees (3): FUN_004d286c, FUN_0057c968, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetFogEnable(const val: Boolean) */

void __stdcall SetFogEnable(bool val)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_0057c968(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x54));
  FUN_004d286c(uVar2,val);
  return;
}


// ====================================================================== //
// addr:      006b6448
// name:      SetFormatMap
// signature: DWS-native: procedure SetFormatMap(val: Integer)
// body_size: 24
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetFormatMap(val: Integer) */

void __stdcall SetFormatMap(int val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  *(int *)(*(int *)(iVar1 + 0x4c) + 0x1bc) = val;
  return;
}


// ====================================================================== //
// addr:      006bcb54
// name:      SetFullAmbientSoundVolume
// signature: DWS-native: procedure SetFullAmbientSoundVolume(value: Float)
// body_size: 107
// callers (0): (none)
// callees (7): FUN_00425ddc, FUN_007102a4, FUN_00834bfc, FUN_00834e0c, FUN_00836280, FUN_008364a4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetFullAmbientSoundVolume(value: Float) */

void __stdcall SetFullAmbientSoundVolume(float value)

{
  int iVar1;
  int iVar2;
  undefined4 uVar3;
  int iVar4;
  undefined4 extraout_ECX;
  undefined4 extraout_ECX_00;
  
  iVar1 = GetDMScriptRoot();
  FUN_007102a4(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_008364a4();
  iVar1 = iVar1 + -1;
  if (-1 < iVar1) {
    do {
      iVar2 = GetDMScriptRoot();
      uVar3 = FUN_007102a4(*(undefined4 *)(iVar2 + 0x4c));
      iVar2 = FUN_00836280(uVar3,iVar1);
      iVar4 = FUN_00425ddc(*(undefined4 *)(iVar2 + 8));
      iVar4 = iVar4 + -1;
      uVar3 = extraout_ECX;
      if (-1 < iVar4) {
        do {
          FUN_00834e0c(*(undefined4 *)(iVar2 + 8),iVar4,uVar3,value);
          FUN_00834bfc();
          iVar4 = iVar4 + -1;
          uVar3 = extraout_ECX_00;
        } while (iVar4 != -1);
      }
      iVar1 = iVar1 + -1;
    } while (iVar1 != -1);
  }
  return;
}


// ====================================================================== //
// addr:      006aedc4
// name:      SetFullScreenMode
// signature: DWS-native: procedure SetFullScreenMode(const amode: integer);
// body_size: 29
// callers (0): (none)
// callees (2): FUN_0057b1c4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetFullScreenMode(const amode: integer); */

void __stdcall SetFullScreenMode(int amode)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_0057b1c4(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x54) + 0x30),amode);
  return;
}


// ====================================================================== //
// addr:      006764ec
// name:      SetGUPProgressBarFullScreen
// signature: DWS-native: procedure SetGUPProgressBarFullScreen(value: Boolean)
// body_size: 35
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUPProgressBarFullScreen(value: Boolean) */

void __stdcall SetGUPProgressBarFullScreen(bool value)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *(bool *)(*(int *)(iVar1 + 0x13c) + 0x28c) = value;
  return;
}


// ====================================================================== //
// addr:      006ac2e0
// name:      SetGlobalMapGeneratorRandomKey
// signature: DWS-native: procedure SetGlobalMapGeneratorRandomKey(const randkey0, randkey1: Integer)
// body_size: 46
// callers (0): (none)
// callees (2): GetDMScriptRoot, _System_PackInt64
// ====================================================================== //


/* DWS-native: procedure SetGlobalMapGeneratorRandomKey(const randkey0, randkey1: Integer) */

void __stdcall SetGlobalMapGeneratorRandomKey(int randkey0,int randkey1)

{
  undefined4 uVar1;
  int iVar2;
  undefined4 extraout_EDX;
  
  uVar1 = _System_PackInt64(randkey0,randkey1);
  iVar2 = GetDMScriptRoot();
  iVar2 = *(int *)(*(int *)(iVar2 + 0x4c) + 0x1b0);
  *(undefined4 *)(iVar2 + 0x108) = uVar1;
  *(undefined4 *)(iVar2 + 0x10c) = extraout_EDX;
  return;
}


// ====================================================================== //
// addr:      006b3300
// name:      SetHeightData
// signature: DWS-native: procedure SetHeightData(const x, y: Integer; const cheightvalue: Float)
// body_size: 296
// callers (0): (none)
// callees (4): FUN_004a6b30, FUN_007101f8, FUN_0082ee04, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetHeightData(const x, y: Integer; const cheightvalue: Float) */

void __stdcall SetHeightData(int x,int y,float cheightvalue)

{
  uint uVar1;
  char cVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  
  iVar3 = GetDMScriptRoot();
  if (*(int *)(iVar3 + 0x4c) != 0) {
    GetDMScriptRoot();
    GetDMScriptRoot();
    cVar2 = FUN_004a6b30();
    if (cVar2 != '\0') {
      GetDMScriptRoot();
      GetDMScriptRoot();
      cVar2 = FUN_004a6b30();
      if (cVar2 != '\0') {
        iVar3 = GetDMScriptRoot();
        uVar1 = *(uint *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x5c) + 8);
        iVar3 = (int)uVar1 >> 1;
        if (iVar3 < 0) {
          iVar3 = iVar3 + (uint)((uVar1 & 1) != 0);
        }
        iVar4 = GetDMScriptRoot();
        uVar1 = *(uint *)(*(int *)(*(int *)(iVar4 + 0x4c) + 0x5c) + 0xc);
        iVar4 = (int)uVar1 >> 1;
        if (iVar4 < 0) {
          iVar4 = iVar4 + (uint)((uVar1 & 1) != 0);
        }
        iVar5 = GetDMScriptRoot();
        iVar5 = FUN_007101f8(*(undefined4 *)(iVar5 + 0x4c));
        FUN_0082ee04(*(undefined4 *)(iVar5 + 200),iVar3 + x,iVar4 - y,cheightvalue);
      }
    }
  }
  return;
}


// ====================================================================== //
// addr:      006e0634
// name:      SetHighlightRenderSettings
// signature: DWS-native: procedure SetHighlightRenderSettings(const size, dirx, diry, dirz: Float; texs: Integer; scaling, visible: Boolean)
// body_size: 186
// callers (0): (none)
// callees (3): FUN_004a2144, FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetHighlightRenderSettings(const size, dirx, diry, dirz: Float; texs:
   Integer; scaling, visible: Boolean) */

void __stdcall
SetHighlightRenderSettings
          (float size,float dirx,float diry,float dirz,int texs,bool scaling,bool visible)

{
  int iVar1;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *(float *)(*(int *)(iVar1 + 0xec) + 0xa0) = size;
  FUN_004a2144(&local_10);
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = *(int *)(iVar1 + 0xec);
  *(undefined4 *)(iVar1 + 0xa4) = local_10;
  *(undefined4 *)(iVar1 + 0xa8) = local_c;
  *(undefined4 *)(iVar1 + 0xac) = local_8;
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *(int *)(*(int *)(iVar1 + 0xec) + 0xb4) = texs;
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *(bool *)(*(int *)(iVar1 + 0xec) + 0xb0) = scaling;
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  (**(code **)(**(int **)(iVar1 + 0xec) + 0x38))(*(int **)(iVar1 + 0xec),visible);
  return;
}


// ====================================================================== //
// addr:      006a9144
// name:      SetHour
// signature: DWS-native: procedure SetHour(hour: Integer)
// body_size: 40
// callers (0): (none)
// callees (3): FUN_00705db4, FUN_008730c0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetHour(hour: Integer) */

void __stdcall SetHour(int hour)

{
  int iVar1;
  undefined4 uVar2;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705db4();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    uVar2 = FUN_00705db4();
    FUN_008730c0(uVar2,(undefined2)hour);
  }
  return;
}


// ====================================================================== //
// addr:      006c3314
// name:      SetIntValueByIndex
// signature: DWS-native: procedure SetIntValueByIndex(index: Integer; value: Integer)
// body_size: 26
// callers (0): (none)
// callees (2): FUN_00864350, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetIntValueByIndex(index: Integer; value: Integer) */

void __stdcall SetIntValueByIndex(int index,int value)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00864350(*(undefined4 *)(iVar1 + 0x50),index,value);
  return;
}


// ====================================================================== //
// addr:      006c3218
// name:      SetIntValueByName
// signature: DWS-native: procedure SetIntValueByName(const name: String; value: Integer)
// body_size: 26
// callers (0): (none)
// callees (2): FUN_008640f4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetIntValueByName(const name: String; value: Integer) */

void __stdcall SetIntValueByName(char *name,int value)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_008640f4(*(undefined4 *)(iVar1 + 0x50),name,value);
  return;
}


// ====================================================================== //
// addr:      0060381c
// name:      SetLensFlareAngle
// signature: DWS-native: procedure SetLensFlareAngle(angle : Float)
// body_size: 40
// callers (0): (none)
// callees (2): FUN_00705e08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetLensFlareAngle(angle : Float) */

void __stdcall SetLensFlareAngle(float angle)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e08();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    iVar1 = FUN_00705e08();
    *(float *)(iVar1 + 0xdc) = angle;
  }
  return;
}


// ====================================================================== //
// addr:      006038cc
// name:      SetLensFlareFileName
// signature: DWS-native: procedure SetLensFlareFileName(filename : String)
// body_size: 79
// callers (0): (none)
// callees (5): FUN_00405400, FUN_004058b0, FUN_0059ea68, FUN_00705e08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetLensFlareFileName(filename : String) */

void __stdcall SetLensFlareFileName(char *filename)

{
  undefined1 *puVar1;
  int iVar2;
  undefined4 uVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_10;
  undefined1 *puStack_c;
  undefined1 *puStack_8;
  
  puStack_8 = (undefined1 *)0x6038d7;
  FUN_004058b0(filename);
  puStack_c = &LAB_0060391b;
  uStack_10 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_10;
  puStack_8 = &stack0xfffffffc;
  GetDMScriptRoot();
  iVar2 = FUN_00705e08();
  if (iVar2 != 0) {
    GetDMScriptRoot();
    uVar3 = FUN_00705e08();
    FUN_0059ea68(uVar3,filename);
  }
  puVar1 = puStack_8;
  *in_FS_OFFSET = uStack_10;
  puStack_8 = &LAB_00603922;
  puStack_c = (undefined1 *)0x60391a;
  FUN_00405400(&filename,uStack_10,puVar1);
  return;
}


// ====================================================================== //
// addr:      00603874
// name:      SetLensFlareZOffset
// signature: DWS-native: procedure SetLensFlareZOffset(zoffset : Float)
// body_size: 40
// callers (0): (none)
// callees (2): FUN_00705e08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetLensFlareZOffset(zoffset : Float) */

void __stdcall SetLensFlareZOffset(float zoffset)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e08();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    iVar1 = FUN_00705e08();
    *(float *)(iVar1 + 0xd8) = zoffset;
  }
  return;
}


// ====================================================================== //
// addr:      006039c4
// name:      SetLightPattern
// signature: DWS-native: procedure SetLightPattern(const id : String)
// body_size: 43
// callers (0): (none)
// callees (2): FUN_007e9f78, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetLightPattern(const id : String) */

void __stdcall SetLightPattern(char *id)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    FUN_007e9f78(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x188),id);
  }
  return;
}


// ====================================================================== //
// addr:      00603b34
// name:      SetLightPatternByIndex
// signature: DWS-native: procedure SetLightPatternByIndex(index : Integer)
// body_size: 43
// callers (0): (none)
// callees (2): FUN_007e9f94, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetLightPatternByIndex(index : Integer) */

void __stdcall SetLightPatternByIndex(int index)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    FUN_007e9f94(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x188),index);
  }
  return;
}


// ====================================================================== //
// addr:      006637bc
// name:      SetMinMaxGridCols
// signature: DWS-native: procedure SetMinMaxGridCols(grhandle: Integer; mincol: Integer; maxcol: Integer)
// body_size: 39
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetMinMaxGridCols(grhandle: Integer; mincol: Integer; maxcol: Integer) */

void __stdcall SetMinMaxGridCols(int grhandle,int mincol,int maxcol)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    iVar2 = *(int *)(iVar2 + 0x14);
    *(int *)(iVar2 + 0x30) = mincol;
    *(int *)(iVar2 + 0x34) = maxcol;
  }
  return;
}


// ====================================================================== //
// addr:      00674f54
// name:      SetMiniMapFrustumVisible
// signature: DWS-native: procedure SetMiniMapFrustumVisible(frustumvisible: Boolean)
// body_size: 35
// callers (0): (none)
// callees (2): FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetMiniMapFrustumVisible(frustumvisible: Boolean) */

void __stdcall SetMiniMapFrustumVisible(bool frustumvisible)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  *(bool *)(*(int *)(iVar1 + 700) + 0x1fc) = frustumvisible;
  return;
}


// ====================================================================== //
// addr:      0067b6f4
// name:      SetMinimapTextureToMaterial
// signature: DWS-native: function SetMinimapTextureToMaterial(const material: String): Boolean
// body_size: 32
// callers (0): (none)
// callees (3): FUN_00710248, FUN_00770af0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function SetMinimapTextureToMaterial(const material: String): Boolean */

bool __stdcall SetMinimapTextureToMaterial(char *material)

{
  int iVar1;
  undefined4 uVar2;
  undefined1 unaff_BL;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00770af0(uVar2,material);
  return (bool)unaff_BL;
}


// ====================================================================== //
// addr:      006a9190
// name:      SetMinute
// signature: DWS-native: procedure SetMinute(minute: Integer)
// body_size: 40
// callers (0): (none)
// callees (3): FUN_00705db4, FUN_00873150, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetMinute(minute: Integer) */

void __stdcall SetMinute(int minute)

{
  int iVar1;
  undefined4 uVar2;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705db4();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    uVar2 = FUN_00705db4();
    FUN_00873150(uVar2,(undefined2)minute);
  }
  return;
}


// ====================================================================== //
// addr:      006a90ac
// name:      SetMonth
// signature: DWS-native: procedure SetMonth(month: Integer)
// body_size: 40
// callers (0): (none)
// callees (3): FUN_00705db4, FUN_00872f98, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetMonth(month: Integer) */

void __stdcall SetMonth(int month)

{
  int iVar1;
  undefined4 uVar2;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705db4();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    uVar2 = FUN_00705db4();
    FUN_00872f98(uVar2,(undefined2)month);
  }
  return;
}


// ====================================================================== //
// addr:      006c33b8
// name:      SetNameByIndex
// signature: DWS-native: procedure SetNameByIndex(index: Integer; const name: String)
// body_size: 26
// callers (0): (none)
// callees (2): FUN_008644a0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetNameByIndex(index: Integer; const name: String) */

void __stdcall SetNameByIndex(int index,char *name)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_008644a0(*(undefined4 *)(iVar1 + 0x50),index,name);
  return;
}


// ====================================================================== //
// addr:      006b4bf4
// name:      SetOGLTextureLODBias
// signature: DWS-native: procedure SetOGLTextureLODBias(bias: Float)
// body_size: 17
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: procedure SetOGLTextureLODBias(bias: Float) */

void __stdcall SetOGLTextureLODBias(float bias)

{
  *(float *)PTR_DAT_008fcce8 = bias;
  return;
}


// ====================================================================== //
// addr:      006b389c
// name:      SetObjectBasedVisibilityCulling
// signature: DWS-native: procedure SetObjectBasedVisibilityCulling(const val: Boolean)
// body_size: 55
// callers (0): (none)
// callees (3): FUN_00710238, FUN_00822024, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetObjectBasedVisibilityCulling(const val: Boolean) */

void __stdcall SetObjectBasedVisibilityCulling(bool val)

{
  int iVar1;
  undefined4 uVar2;
  
  if (val) {
    iVar1 = GetDMScriptRoot();
    uVar2 = FUN_00710238(*(undefined4 *)(iVar1 + 0x4c));
    FUN_00822024(uVar2,2);
  }
  else {
    iVar1 = GetDMScriptRoot();
    uVar2 = FUN_00710238(*(undefined4 *)(iVar1 + 0x4c));
    FUN_00822024(uVar2,1);
  }
  return;
}


// ====================================================================== //
// addr:      006b3e20
// name:      SetPerformanceView
// signature: DWS-native: procedure SetPerformanceView(atotal, arender, aprogress, alansend, alanrecv: Boolean)
// body_size: 38
// callers (0): (none)
// callees (2): FUN_00717d8c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPerformanceView(atotal, arender, aprogress, alansend, alanrecv: Boolean)
    */

void __stdcall
SetPerformanceView(bool atotal,bool arender,bool aprogress,bool alansend,bool alanrecv)

{
  uint uVar1;
  uint uVar2;
  uint uVar3;
  int iVar4;
  
  uVar1 = (uint)aprogress;
  uVar2 = (uint)alansend;
  uVar3 = (uint)alanrecv;
  iVar4 = GetDMScriptRoot();
  FUN_00717d8c(*(undefined4 *)(iVar4 + 0x4c),atotal,arender,uVar3,uVar2,uVar1);
  return;
}


// ====================================================================== //
// addr:      006ab7c8
// name:      SetPickedObjectsTargetPosition
// signature: DWS-native: procedure SetPickedObjectsTargetPosition(x: Float; y: Float; z: Float)
// body_size: 69
// callers (0): (none)
// callees (2): FUN_005f2a70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPickedObjectsTargetPosition(x: Float; y: Float; z: Float) */

void __stdcall SetPickedObjectsTargetPosition(float x,float y,float z)

{
  int iVar1;
  float local_10;
  float local_c;
  float local_8;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    local_10 = x;
    local_c = y;
    local_8 = z;
    iVar1 = GetDMScriptRoot();
    FUN_005f2a70(*(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0xf0) + 8),
                 &local_10);
  }
  return;
}


// ====================================================================== //
// addr:      006bbeb4
// name:      SetPosSoundManagerListenerAsObject
// signature: DWS-native: procedure SetPosSoundManagerListenerAsObject(const x, y, z : Float)
// body_size: 43
// callers (0): (none)
// callees (3): FUN_007101f0, FUN_00890ca4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPosSoundManagerListenerAsObject(const x, y, z : Float) */

void __stdcall SetPosSoundManagerListenerAsObject(float x,float y,float z)

{
  int iVar1;
  undefined4 extraout_ECX;
  undefined4 extraout_ECX_00;
  undefined4 extraout_EDX;
  undefined4 extraout_EDX_00;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c),extraout_EDX,extraout_ECX,z,y,x);
  FUN_00890ca4(*(undefined4 *)(*(int *)(iVar1 + 0xc0) + 0x44),extraout_EDX_00,extraout_ECX_00,z,y,x)
  ;
  return;
}


// ====================================================================== //
// addr:      0069a6a4
// name:      SetProgressMaxDisabled
// signature: DWS-native: procedure SetProgressMaxDisabled(const v: Boolean)
// body_size: 26
// callers (0): (none)
// callees (2): GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: procedure SetProgressMaxDisabled(const v: Boolean) */

void __stdcall SetProgressMaxDisabled(bool v)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  *(bool *)(iVar1 + 0xac) = v;
  return;
}


// ====================================================================== //
// addr:      0069a66c
// name:      SetProgressPlayersPriority
// signature: DWS-native: procedure SetProgressPlayersPriority(const v: Integer)
// body_size: 25
// callers (0): (none)
// callees (3): FUN_0078faec, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: procedure SetProgressPlayersPriority(const v: Integer) */

void __stdcall SetProgressPlayersPriority(int v)

{
  undefined4 uVar1;
  
  GetDMScriptRoot();
  uVar1 = GetPlayersCollection();
  FUN_0078faec(uVar1,(undefined1)v);
  return;
}


// ====================================================================== //
// addr:      0069a63c
// name:      SetProgressPlayersThread
// signature: DWS-native: procedure SetProgressPlayersThread(const v: Boolean)
// body_size: 25
// callers (0): (none)
// callees (3): FUN_0078fab8, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: procedure SetProgressPlayersThread(const v: Boolean) */

void __stdcall SetProgressPlayersThread(bool v)

{
  undefined4 uVar1;
  
  GetDMScriptRoot();
  uVar1 = GetPlayersCollection();
  FUN_0078fab8(uVar1,v);
  return;
}


// ====================================================================== //
// addr:      006acc90
// name:      SetProgressingPauseMode
// signature: DWS-native: procedure SetProgressingPauseMode(value: Boolean)
// body_size: 23
// callers (0): (none)
// callees (2): FUN_007175d0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetProgressingPauseMode(value: Boolean) */

void __stdcall SetProgressingPauseMode(bool value)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_007175d0(*(undefined4 *)(iVar1 + 0x4c),value);
  return;
}


// ====================================================================== //
// addr:      006afb6c
// name:      SetSSAOEnable
// signature: DWS-native: procedure SetSSAOEnable(const val: Boolean)
// body_size: 40
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetSSAOEnable(const val: Boolean) */

void __stdcall SetSSAOEnable(bool val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
    *(bool *)(iVar1 + 0x161) = val;
  }
  return;
}


// ====================================================================== //
// addr:      006ac89c
// name:      SetSeasonType
// signature: DWS-native: procedure SetSeasonType(index: integer)
// body_size: 103
// callers (0): (none)
// callees (3): FUN_00576e08, FUN_00739268, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetSeasonType(index: integer) */

void __stdcall SetSeasonType(int index)

{
  undefined4 uVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 0x18) != 0) {
    iVar2 = GetDMScriptRoot();
    if (*(char *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 0x18) + 0x18) != (char)index) {
      iVar2 = GetDMScriptRoot();
      FUN_00576e08(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 0x18),index & 0xff);
      iVar2 = GetDMScriptRoot();
      uVar1 = *(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 0x18);
      iVar2 = GetDMScriptRoot();
      FUN_00739268(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x5c),uVar1);
    }
  }
  return;
}


// ====================================================================== //
// addr:      006a91dc
// name:      SetSecond
// signature: DWS-native: procedure SetSecond(second: Integer)
// body_size: 40
// callers (0): (none)
// callees (3): FUN_00705db4, FUN_008731e0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetSecond(second: Integer) */

void __stdcall SetSecond(int second)

{
  int iVar1;
  undefined4 uVar2;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705db4();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    uVar2 = FUN_00705db4();
    FUN_008731e0(uVar2,(undefined2)second);
  }
  return;
}


// ====================================================================== //
// addr:      00603528
// name:      SetSkyDomeActive
// signature: DWS-native: procedure SetSkyDomeActive(active: boolean)
// body_size: 51
// callers (0): (none)
// callees (2): FUN_00705e08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetSkyDomeActive(active: boolean) */

void __stdcall SetSkyDomeActive(bool active)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e08();
  if (*(int *)(iVar1 + 0xac) != 0) {
    GetDMScriptRoot();
    iVar1 = FUN_00705e08();
    *(bool *)(*(int *)(iVar1 + 0xac) + 0xb1) = active;
  }
  return;
}


// ====================================================================== //
// addr:      006034c4
// name:      SetSkyDomeVisible
// signature: DWS-native: procedure SetSkyDomeVisible(visible: boolean)
// body_size: 51
// callers (0): (none)
// callees (2): FUN_00705e08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetSkyDomeVisible(visible: boolean) */

void __stdcall SetSkyDomeVisible(bool visible)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e08();
  if (*(int *)(iVar1 + 0xac) != 0) {
    GetDMScriptRoot();
    iVar1 = FUN_00705e08();
    *(bool *)(*(int *)(iVar1 + 0xac) + 0xb0) = visible;
  }
  return;
}


// ====================================================================== //
// addr:      006afbe0
// name:      SetTextureFilteringQuality
// signature: DWS-native: procedure SetTextureFilteringQuality(const val: String)
// body_size: 116
// callers (0): (none)
// callees (5): FUN_0057d328, FUN_0057d3a0, FUN_00754088, FUN_00895358, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetTextureFilteringQuality(const val: String) */

void __stdcall SetTextureFilteringQuality(char *val)

{
  char cVar1;
  int iVar2;
  uint uVar3;
  undefined4 uVar4;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(iVar2 + 0x4c) != 0) {
    iVar2 = GetDMScriptRoot();
    uVar3 = FUN_0057d3a0(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x54));
    uVar4 = FUN_00895358(PTR_PTR_008fc2a4,5,val,uVar3 & 0x7f);
    iVar2 = GetDMScriptRoot();
    cVar1 = FUN_0057d3a0(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x54));
    if ((char)uVar4 != cVar1) {
      iVar2 = GetDMScriptRoot();
      FUN_0057d328(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x54),uVar4);
      iVar2 = GetDMScriptRoot();
      FUN_00754088(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x50),1);
    }
  }
  return;
}


// ====================================================================== //
// addr:      006b1d50
// name:      SetTileIndex
// signature: DWS-native: procedure SetTileIndex(const i, j, tile: Integer)
// body_size: 52
// callers (0): (none)
// callees (3): FUN_007101f8, FUN_008326b8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetTileIndex(const i, j, tile: Integer) */

void __stdcall SetTileIndex(int i,int j,int tile)

{
  int iVar1;
  uint uVar2;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    uVar2 = tile & 0xff;
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_007101f8(*(undefined4 *)(iVar1 + 0x4c));
    FUN_008326b8(*(undefined4 *)(iVar1 + 200),i,j,uVar2);
  }
  return;
}


// ====================================================================== //
// addr:      006ac604
// name:      SetTimeSpeedFactor
// signature: DWS-native: procedure SetTimeSpeedFactor(factor: Float)
// body_size: 48
// callers (0): (none)
// callees (3): FUN_00710228, FUN_00872e6c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetTimeSpeedFactor(factor: Float) */

void __stdcall SetTimeSpeedFactor(float factor)

{
  int iVar1;
  undefined4 extraout_ECX;
  undefined4 extraout_ECX_00;
  undefined4 extraout_EDX;
  undefined4 extraout_EDX_00;
  
  if (0.0 < factor) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_00710228(*(undefined4 *)(iVar1 + 0x4c),extraout_EDX,extraout_ECX,factor);
    FUN_00872e6c(*(undefined4 *)(iVar1 + 0xa4),extraout_EDX_00,extraout_ECX_00,factor);
  }
  return;
}


// ====================================================================== //
// addr:      006afd20
// name:      SetVSyncMode
// signature: DWS-native: procedure SetVSyncMode(const val: String)
// body_size: 56
// callers (0): (none)
// callees (3): FUN_0057c9f4, FUN_00895358, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetVSyncMode(const val: String) */

void __stdcall SetVSyncMode(char *val)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    uVar2 = FUN_00895358(PTR_PTR_008fc400,1,val,1);
    iVar1 = GetDMScriptRoot();
    FUN_0057c9f4(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x54),uVar2);
  }
  return;
}


// ====================================================================== //
// addr:      006c32a4
// name:      SetValueByIndex
// signature: DWS-native: procedure SetValueByIndex(index: Integer; const value: String)
// body_size: 26
// callers (0): (none)
// callees (2): FUN_0086422c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetValueByIndex(index: Integer; const value: String) */

void __stdcall SetValueByIndex(int index,char *value)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_0086422c(*(undefined4 *)(iVar1 + 0x50),index,value);
  return;
}


// ====================================================================== //
// addr:      006c31a8
// name:      SetValueByName
// signature: DWS-native: procedure SetValueByName(const name: String; const value: String)
// body_size: 26
// callers (0): (none)
// callees (2): FUN_00863fd0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetValueByName(const name: String; const value: String) */

void __stdcall SetValueByName(char *name,char *value)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00863fd0(*(undefined4 *)(iVar1 + 0x50),name,value);
  return;
}


// ====================================================================== //
// addr:      006c33d4
// name:      SetVarsCount
// signature: DWS-native: procedure SetVarsCount(count: Integer)
// body_size: 23
// callers (0): (none)
// callees (2): FUN_008644b8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetVarsCount(count: Integer) */

void __stdcall SetVarsCount(int count)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_008644b8(*(undefined4 *)(iVar1 + 0x50),count);
  return;
}


// ====================================================================== //
// addr:      006b384c
// name:      SetVisibilityCulling
// signature: DWS-native: procedure SetVisibilityCulling(const val: Boolean)
// body_size: 55
// callers (0): (none)
// callees (3): FUN_00710238, FUN_00822024, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetVisibilityCulling(const val: Boolean) */

void __stdcall SetVisibilityCulling(bool val)

{
  int iVar1;
  undefined4 uVar2;
  
  if (val) {
    iVar1 = GetDMScriptRoot();
    uVar2 = FUN_00710238(*(undefined4 *)(iVar1 + 0x4c));
    FUN_00822024(uVar2,1);
  }
  else {
    iVar1 = GetDMScriptRoot();
    uVar2 = FUN_00710238(*(undefined4 *)(iVar1 + 0x4c));
    FUN_00822024(uVar2,0);
  }
  return;
}


// ====================================================================== //
// addr:      006a9060
// name:      SetYear
// signature: DWS-native: procedure SetYear(year: Integer)
// body_size: 40
// callers (0): (none)
// callees (3): FUN_00705db4, FUN_00872f04, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetYear(year: Integer) */

void __stdcall SetYear(int year)

{
  int iVar1;
  undefined4 uVar2;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705db4();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    uVar2 = FUN_00705db4();
    FUN_00872f04(uVar2,(undefined2)year);
  }
  return;
}


// ====================================================================== //
// addr:      006de920
// name:      SetupThrowBehaviourSpeed
// signature: DWS-native: procedure SetupThrowBehaviourSpeed(behaviour: Integer)
// body_size: 19
// callers (0): (none)
// callees (1): FUN_0062415c
// ====================================================================== //


/* DWS-native: procedure SetupThrowBehaviourSpeed(behaviour: Integer) */

void __stdcall SetupThrowBehaviourSpeed(int behaviour)

{
  if (behaviour != 0) {
    FUN_0062415c();
  }
  return;
}


// ====================================================================== //
// addr:      0060e324
// name:      Sin
// signature: DWS-native: function Sin(const val: Float): Float
// body_size: 24
// callers (0): (none)
// callees (1): FUN_0040342c
// ====================================================================== //


/* DWS-native: function Sin(const val: Float): Float */

float __stdcall Sin(float val)

{
  float fVar1;
  
  fVar1 = (float)FUN_0040342c();
  return fVar1;
}


// ====================================================================== //
// addr:      0060fe60
// name:      SizeFile
// signature: DWS-native: function SizeFile(const fs: Integer): Integer
// body_size: 63
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function SizeFile(const fs: Integer): Integer */

int __stdcall SizeFile(int fs)

{
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  int local_8;
  
  puStack_18 = &stack0xfffffffc;
  local_8 = 0;
  puStack_1c = &LAB_0060fe94;
  uStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_20;
  if (fs != 0) {
    local_8 = (*(code *)**(undefined4 **)fs)();
  }
  *in_FS_OFFSET = uStack_20;
  return local_8;
}


// ====================================================================== //
// addr:      006c5790
// name:      SizeOfSerialTypes
// signature: DWS-native: function SizeOfSerialTypes: Integer
// body_size: 60
// callers (0): (none)
// callees (3): FUN_0052012c, FUN_0070afa0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function SizeOfSerialTypes: Integer */

int __stdcall SizeOfSerialTypes(void)

{
  int iVar1;
  undefined4 uVar2;
  int *piVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  
  iVar6 = 0;
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_0052012c(*(undefined4 *)(iVar1 + 0xb4));
  if (-1 < iVar1 + -1) {
    iVar5 = 0;
    do {
      uVar2 = GetDMScriptRoot();
      piVar3 = (int *)FUN_0070afa0(uVar2,iVar5);
      iVar4 = (**(code **)(*piVar3 + 8))();
      iVar6 = iVar6 + iVar4;
      iVar5 = iVar5 + 1;
      iVar1 = iVar1 + -1;
    } while (iVar1 != 0);
  }
  return iVar6;
}


// ====================================================================== //
// addr:      0040842c
// name:      Sleep
// signature: (none)
// body_size: 6
// callers (6): FUN_004095f4, FUN_004097b0, FUN_00409a38, FUN_00409d48, FUN_0046eed4, FUN_00891628
// callees (0): (none)
// ====================================================================== //


void __stdcall Sleep(int milisecvalue)

{
                    /* WARNING: Could not recover jumptable at 0x0040842c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  Sleep(milisecvalue);
  return;
}


// ====================================================================== //
// addr:      0040842c
// name:      Sleep
// signature: (none)
// body_size: 6
// callers (6): FUN_004095f4, FUN_004097b0, FUN_00409a38, FUN_00409d48, FUN_0046eed4, FUN_00891628
// callees (0): (none)
// ====================================================================== //


void __stdcall Sleep(int milisecvalue)

{
                    /* WARNING: Could not recover jumptable at 0x0040842c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  Sleep(milisecvalue);
  return;
}


// ====================================================================== //
// addr:      0040842c
// name:      Sleep
// signature: (none)
// body_size: 6
// callers (6): FUN_004095f4, FUN_004097b0, FUN_00409a38, FUN_00409d48, FUN_0046eed4, FUN_00891628
// callees (0): (none)
// ====================================================================== //


void __stdcall Sleep(int milisecvalue)

{
                    /* WARNING: Could not recover jumptable at 0x0040842c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  Sleep(milisecvalue);
  return;
}


// ====================================================================== //
// addr:      006b30ec
// name:      SmoothTerrain
// signature: DWS-native: procedure SmoothTerrain(const x, y: Integer; const round: Boolean; const mb: Integer)
// body_size: 50
// callers (0): (none)
// callees (3): FUN_007101f8, FUN_0080f848, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SmoothTerrain(const x, y: Integer; const round: Boolean; const mb: Integer)
    */

void __stdcall SmoothTerrain(int x,int y,bool round,int mb)

{
  int iVar1;
  uint uVar2;
  uint uVar3;
  undefined4 uVar4;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    uVar2 = (uint)round;
    uVar3 = mb & 0xff;
    iVar1 = GetDMScriptRoot();
    uVar4 = FUN_007101f8(*(undefined4 *)(iVar1 + 0x4c));
    FUN_0080f848(uVar4,x,y,uVar3,uVar2);
  }
  return;
}


// ====================================================================== //
// addr:      0060e30c
// name:      Sqr
// signature: DWS-native: function Sqr(const val: Float): Float
// body_size: 22
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function Sqr(const val: Float): Float */

float __stdcall Sqr(float val)

{
  float in_EAX;
  
  return in_EAX;
}


// ====================================================================== //
// addr:      0060e2f4
// name:      Sqrt
// signature: DWS-native: function Sqrt(const val: Float): Float
// body_size: 21
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function Sqrt(const val: Float): Float */

float __stdcall Sqrt(float val)

{
  float in_EAX;
  
  return in_EAX;
}


// ====================================================================== //
// addr:      006b28d8
// name:      StandPattern
// signature: DWS-native: procedure StandPattern(const plhandle: Integer; const patternname: String; const standx, standz, rotangle: Float)
// body_size: 88
// callers (0): (none)
// callees (4): FUN_00706180, FUN_0075c228, FUN_0075d11c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure StandPattern(const plhandle: Integer; const patternname: String; const
   standx, standz, rotangle: Float) */

void __stdcall StandPattern(int plhandle,char *patternname,float standx,float standz,float rotangle)

{
  int iVar1;
  undefined4 uVar2;
  int iVar3;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_0075d11c(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x168),
                         patternname);
    uVar2 = GetDMScriptRoot();
    iVar3 = FUN_00706180(uVar2,plhandle);
    if ((iVar1 != 0) && (iVar3 != 0)) {
      FUN_0075c228(iVar1,iVar3,0,rotangle,standz,standx);
    }
  }
  return;
}


// ====================================================================== //
// addr:      006b2930
// name:      StandPatternAdv
// signature: DWS-native: function StandPatternAdv(const plhandle: Integer; const patternname: String; const standx, standz, rotangle: Float; makegr, movetopar: Boolean; grname, parbase: String; parind: Integer): Integer
// body_size: 525
// callers (0): (none)
// callees (19): FUN_00405400, FUN_00405424, FUN_00405454, FUN_00405498, FUN_0040570c, FUN_004058b0, FUN_0040be30, FUN_0040c758, ... +11 more
// ====================================================================== //


/* DWS-native: function StandPatternAdv(const plhandle: Integer; const patternname: String; const
   standx, standz, rotangle: Float; makegr, movetopar: Boolean; grname, parbase: String; parind:
   Integer): Integer */

int __stdcall
StandPatternAdv(int plhandle,char *patternname,float standx,float standz,float rotangle,bool makegr,
               bool movetopar,char *grname,char *parbase,int parind)

{
  undefined1 *puVar1;
  char cVar2;
  int iVar3;
  undefined4 uVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_34;
  undefined1 *puStack_30;
  undefined1 *puStack_2c;
  undefined4 local_1c;
  undefined4 local_18;
  int local_14;
  undefined4 local_10;
  int local_c;
  int local_8;
  
  local_1c = 0;
  local_18 = 0;
  local_10 = 0;
  puStack_2c = (undefined1 *)0x6b294c;
  FUN_004058b0(grname);
  puStack_2c = (undefined1 *)0x6b2954;
  FUN_004058b0(parbase);
  puStack_30 = &LAB_006b2b3d;
  uStack_34 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_34;
  puStack_2c = &stack0xfffffffc;
  iVar3 = GetDMScriptRoot();
  if (*(int *)(iVar3 + 0x4c) != 0) {
    iVar3 = GetDMScriptRoot();
    iVar3 = FUN_0075d11c(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x50) + 0x168),
                         patternname);
    uVar4 = GetDMScriptRoot();
    iVar5 = FUN_00706180(uVar4,plhandle);
    if ((iVar3 != 0) && (iVar5 != 0)) {
      local_8 = FUN_0078edec(iVar5);
      FUN_0075c228(iVar3,iVar5,0,rotangle,standz,standx);
      if (makegr) {
        if (grname == (char *)0x0) {
          uVar4 = FUN_00425ddc(*(undefined4 *)(iVar5 + 0x30));
          FUN_0040c758(uVar4,&local_18);
          FUN_0040570c(&local_10,"group.",local_18);
        }
        else {
          FUN_00405498(&local_10,grname);
        }
        local_c = FUN_0078ee04(iVar5);
        FUN_00405454(local_c + 0xc,local_10);
        iVar3 = FUN_0078edec(iVar5);
        iVar3 = iVar3 + -1;
        if (local_8 - iVar3 == 0 || local_8 < iVar3) {
          iVar7 = (local_8 - iVar3) + -1;
          do {
            uVar4 = FUN_0078e3e8(iVar5,iVar3);
            FUN_007b1d74(local_c,uVar4);
            iVar3 = iVar3 + -1;
            iVar7 = iVar7 + 1;
          } while (iVar7 != 0);
        }
      }
      if (movetopar) {
        local_14 = 0;
        if (parbase != (char *)0x0) {
          iVar3 = FUN_0078edec(iVar5);
          iVar3 = iVar3 + -1;
          if (local_8 - iVar3 == 0 || local_8 < iVar3) {
            iVar7 = (local_8 - iVar3) + -1;
            do {
              uVar4 = FUN_0078e3e8(iVar5,iVar3);
              FUN_007c7db8(uVar4,&local_1c);
              cVar2 = FUN_0040be30(local_1c,parbase);
              if (cVar2 != '\0') {
                local_14 = FUN_0078e3e8(iVar5,iVar3);
                break;
              }
              iVar3 = iVar3 + -1;
              iVar7 = iVar7 + 1;
            } while (iVar7 != 0);
          }
        }
        if (local_14 == 0) {
          iVar3 = parind + local_8;
          if ((iVar3 < local_8) || (iVar7 = FUN_0078edec(iVar5), iVar7 <= iVar3)) {
            local_14 = FUN_0078e3e8(iVar5,local_8);
          }
          else {
            local_14 = FUN_0078e3e8(iVar5,iVar3);
          }
        }
        if (local_14 != 0) {
          iVar3 = FUN_0078edec(iVar5);
          iVar3 = iVar3 + -1;
          if (local_8 - iVar3 == 0 || local_8 < iVar3) {
            iVar7 = (local_8 - iVar3) + -1;
            do {
              iVar6 = FUN_0078e3e8(iVar5,iVar3);
              if (iVar6 != local_14) {
                FUN_007cfed0(iVar6,local_14);
              }
              iVar3 = iVar3 + -1;
              iVar7 = iVar7 + 1;
            } while (iVar7 != 0);
          }
        }
      }
    }
  }
  puVar1 = puStack_2c;
  *in_FS_OFFSET = uStack_34;
  puStack_2c = &LAB_006b2b44;
  puStack_30 = (undefined1 *)0x6b2b27;
  FUN_00405424(&local_1c,2,puVar1);
  puStack_30 = (undefined1 *)0x6b2b2f;
  FUN_00405400(&local_10);
  puStack_30 = (undefined1 *)0x6b2b3c;
  iVar3 = FUN_00405424(&grname,2);
  return iVar3;
}


// ====================================================================== //
// addr:      006b2878
// name:      StandPatternWithAngle
// signature: DWS-native: procedure StandPatternWithAngle(const plhandle: Integer; const patternname: String; const standx, standz, rotangle, minangle, maxangle: Float)
// body_size: 94
// callers (0): (none)
// callees (4): FUN_00706180, FUN_00755f30, FUN_0075d11c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure StandPatternWithAngle(const plhandle: Integer; const patternname: String;
   const standx, standz, rotangle, minangle, maxangle: Float) */

void __stdcall
StandPatternWithAngle
          (int plhandle,char *patternname,float standx,float standz,float rotangle,float minangle,
          float maxangle)

{
  int iVar1;
  undefined4 uVar2;
  int iVar3;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_0075d11c(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x168),
                         patternname);
    uVar2 = GetDMScriptRoot();
    iVar3 = FUN_00706180(uVar2,plhandle);
    if ((iVar1 != 0) && (iVar3 != 0)) {
      FUN_00755f30(iVar1,iVar3,0,maxangle,minangle,rotangle,standz,standx);
    }
  }
  return;
}


// ====================================================================== //
// addr:      006b2b60
// name:      StandPatternWithAngleAdv
// signature: DWS-native: function StandPatternWithAngleAdv(const plhandle: Integer; const patternname: String; const standx, standz, rotangle, minangle, maxangle: Float; makegr, movetopar: Boolean; grname, parbase: String; parind: Integer): Integer
// body_size: 531
// callers (0): (none)
// callees (19): FUN_00405400, FUN_00405424, FUN_00405454, FUN_00405498, FUN_0040570c, FUN_004058b0, FUN_0040be30, FUN_0040c758, ... +11 more
// ====================================================================== //


/* DWS-native: function StandPatternWithAngleAdv(const plhandle: Integer; const patternname: String;
   const standx, standz, rotangle, minangle, maxangle: Float; makegr, movetopar: Boolean; grname,
   parbase: String; parind: Integer): Integer */

int __stdcall
StandPatternWithAngleAdv
          (int plhandle,char *patternname,float standx,float standz,float rotangle,float minangle,
          float maxangle,bool makegr,bool movetopar,char *grname,char *parbase,int parind)

{
  undefined1 *puVar1;
  char cVar2;
  int iVar3;
  undefined4 uVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_34;
  undefined1 *puStack_30;
  undefined1 *puStack_2c;
  undefined4 local_1c;
  undefined4 local_18;
  int local_14;
  undefined4 local_10;
  int local_c;
  int local_8;
  
  local_1c = 0;
  local_18 = 0;
  local_10 = 0;
  puStack_2c = (undefined1 *)0x6b2b7c;
  FUN_004058b0(grname);
  puStack_2c = (undefined1 *)0x6b2b84;
  FUN_004058b0(parbase);
  puStack_30 = &LAB_006b2d73;
  uStack_34 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_34;
  puStack_2c = &stack0xfffffffc;
  iVar3 = GetDMScriptRoot();
  if (*(int *)(iVar3 + 0x4c) != 0) {
    iVar3 = GetDMScriptRoot();
    iVar3 = FUN_0075d11c(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x50) + 0x168),
                         patternname);
    uVar4 = GetDMScriptRoot();
    iVar5 = FUN_00706180(uVar4,plhandle);
    if ((iVar3 != 0) && (iVar5 != 0)) {
      local_8 = FUN_0078edec(iVar5);
      FUN_00755f30(iVar3,iVar5,0,maxangle,minangle,rotangle,standz,standx);
      if (makegr) {
        if (grname == (char *)0x0) {
          uVar4 = FUN_00425ddc(*(undefined4 *)(iVar5 + 0x30));
          FUN_0040c758(uVar4,&local_18);
          FUN_0040570c(&local_10,"group.",local_18);
        }
        else {
          FUN_00405498(&local_10,grname);
        }
        local_c = FUN_0078ee04(iVar5);
        FUN_00405454(local_c + 0xc,local_10);
        iVar3 = FUN_0078edec(iVar5);
        iVar3 = iVar3 + -1;
        if (local_8 - iVar3 == 0 || local_8 < iVar3) {
          iVar7 = (local_8 - iVar3) + -1;
          do {
            uVar4 = FUN_0078e3e8(iVar5,iVar3);
            FUN_007b1d74(local_c,uVar4);
            iVar3 = iVar3 + -1;
            iVar7 = iVar7 + 1;
          } while (iVar7 != 0);
        }
      }
      if (movetopar) {
        local_14 = 0;
        if (parbase != (char *)0x0) {
          iVar3 = FUN_0078edec(iVar5);
          iVar3 = iVar3 + -1;
          if (local_8 - iVar3 == 0 || local_8 < iVar3) {
            iVar7 = (local_8 - iVar3) + -1;
            do {
              uVar4 = FUN_0078e3e8(iVar5,iVar3);
              FUN_007c7db8(uVar4,&local_1c);
              cVar2 = FUN_0040be30(local_1c,parbase);
              if (cVar2 != '\0') {
                local_14 = FUN_0078e3e8(iVar5,iVar3);
                break;
              }
              iVar3 = iVar3 + -1;
              iVar7 = iVar7 + 1;
            } while (iVar7 != 0);
          }
        }
        if (local_14 == 0) {
          iVar3 = parind + local_8;
          if ((iVar3 < local_8) || (iVar7 = FUN_0078edec(iVar5), iVar7 <= iVar3)) {
            local_14 = FUN_0078e3e8(iVar5,local_8);
          }
          else {
            local_14 = FUN_0078e3e8(iVar5,iVar3);
          }
        }
        if (local_14 != 0) {
          iVar3 = FUN_0078edec(iVar5);
          iVar3 = iVar3 + -1;
          if (local_8 - iVar3 == 0 || local_8 < iVar3) {
            iVar7 = (local_8 - iVar3) + -1;
            do {
              iVar6 = FUN_0078e3e8(iVar5,iVar3);
              if (iVar6 != local_14) {
                FUN_007cfed0(iVar6,local_14);
              }
              iVar3 = iVar3 + -1;
              iVar7 = iVar7 + 1;
            } while (iVar7 != 0);
          }
        }
      }
    }
  }
  puVar1 = puStack_2c;
  *in_FS_OFFSET = uStack_34;
  puStack_2c = &LAB_006b2d7a;
  puStack_30 = (undefined1 *)0x6b2d5d;
  FUN_00405424(&local_1c,2,puVar1);
  puStack_30 = (undefined1 *)0x6b2d65;
  FUN_00405400(&local_10);
  puStack_30 = (undefined1 *)0x6b2d72;
  iVar3 = FUN_00405424(&grname,2);
  return iVar3;
}


// ====================================================================== //
// addr:      0060dff4
// name:      SubStr
// signature: DWS-native: function SubStr(const source: String; aindex, acount: Integer): String
// body_size: 25
// callers (0): (none)
// callees (1): FUN_00405920
// ====================================================================== //


/* DWS-native: function SubStr(const source: String; aindex, acount: Integer): String */

char * __stdcall SubStr(char *source,int aindex,int acount)

{
  char *pcVar1;
  undefined4 in_stack_00000010;
  
  pcVar1 = (char *)FUN_00405920(aindex,acount,in_stack_00000010,source);
  return pcVar1;
}


// ====================================================================== //
// addr:      006ac320
// name:      SwitchApplication
// signature: DWS-native: procedure SwitchApplication(const app: String; const params: String)
// body_size: 56
// callers (0): (none)
// callees (3): FUN_004058c0, GetDMScriptRoot, ShellExecuteA
// ====================================================================== //


/* DWS-native: procedure SwitchApplication(const app: String; const params: String) */

void __stdcall SwitchApplication(char *app,char *params)

{
  LPCSTR lpParameters;
  LPCSTR lpFile;
  int iVar1;
  LPCSTR lpDirectory;
  INT nShowCmd;
  
  nShowCmd = 1;
  lpDirectory = (LPCSTR)0x0;
  lpParameters = (LPCSTR)FUN_004058c0(params);
  lpFile = (LPCSTR)FUN_004058c0(app);
  ShellExecuteA((HWND)0x0,"open",lpFile,lpParameters,lpDirectory,nShowCmd);
  iVar1 = GetDMScriptRoot();
  *(undefined1 *)(*(int *)(iVar1 + 0x4c) + 0xf0) = 1;
  return;
}


// ====================================================================== //
// addr:      006c315c
// name:      SwitchTo
// signature: DWS-native: procedure SwitchTo(const state: String)
// body_size: 23
// callers (0): (none)
// callees (2): FUN_00863a38, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SwitchTo(const state: String) */

void __stdcall SwitchTo(char *state)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00863a38(*(undefined4 *)(iVar1 + 0x50),state);
  return;
}


// ====================================================================== //
// addr:      0060e354
// name:      Tan
// signature: DWS-native: function Tan(const val: Float): Float
// body_size: 24
// callers (0): (none)
// callees (1): FUN_004a6924
// ====================================================================== //


/* DWS-native: function Tan(const val: Float): Float */

float __stdcall Tan(float val)

{
  float fVar1;
  
  fVar1 = (float)FUN_004a6924();
  return fVar1;
}


// ====================================================================== //
// addr:      0060dc98
// name:      TimeLog
// signature: DWS-native: procedure TimeLog(const msg: String)
// body_size: 52
// callers (0): (none)
// callees (2): FUN_00405400, FUN_008cea8c
// ====================================================================== //


/* DWS-native: procedure TimeLog(const msg: String) */

void __stdcall TimeLog(char *msg)

{
  undefined1 *puVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  puStack_c = &stack0xfffffffc;
  local_8 = 0;
  puStack_10 = &LAB_0060dccc;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  FUN_008cea8c(msg,&local_8);
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_0060dcd3;
  puStack_10 = (undefined1 *)0x60dccb;
  FUN_00405400(&local_8,uStack_14,puVar1);
  return;
}


// ====================================================================== //
// addr:      0060dd58
// name:      TimeLogReset
// signature: DWS-native: procedure TimeLogReset()
// body_size: 6
// callers (0): (none)
// callees (1): FUN_008ce448
// ====================================================================== //


/* DWS-native: procedure TimeLogReset() */

void __stdcall TimeLogReset(void)

{
  FUN_008ce448();
  return;
}


// ====================================================================== //
// addr:      0060dbd0
// name:      Trace
// signature: DWS-native: procedure Trace(const msg: String)
// body_size: 7
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: procedure Trace(const msg: String) */

void __stdcall Trace(char *msg)

{
  return;
}


// ====================================================================== //
// addr:      006b7f88
// name:      TraceLineQuadTree
// signature: DWS-native: function TraceLineQuadTree(stx, stz, endx, endz: Float; prior, quadtree: Integer): Boolean
// body_size: 133
// callers (0): (none)
// callees (5): FUN_00406b7c, FUN_004a2144, FUN_0050fba0, FUN_0084d05c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function TraceLineQuadTree(stx, stz, endx, endz: Float; prior, quadtree: Integer):
   Boolean */

bool __stdcall TraceLineQuadTree(float stx,float stz,float endx,float endz,int prior,int quadtree)

{
  char cVar1;
  undefined1 uVar2;
  int iVar3;
  undefined4 uVar4;
  undefined1 local_20 [12];
  undefined1 local_14 [12];
  undefined4 local_8;
  
  iVar3 = GetDMScriptRoot();
  iVar3 = *(int *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x5c) + 4);
  uVar4 = FUN_00406b7c(*(undefined4 *)(iVar3 + 0x68));
  cVar1 = FUN_0050fba0(quadtree,0,uVar4);
  if (cVar1 == '\0') {
    uVar2 = 0;
  }
  else {
    local_8 = *(undefined4 *)(*(int *)(iVar3 + 0x54) + 0x14);
    *(int *)(*(int *)(iVar3 + 0x54) + 0x14) = prior;
    FUN_004a2144(local_14);
    FUN_004a2144(local_20);
    uVar2 = FUN_0084d05c(*(undefined4 *)(iVar3 + 0x54),quadtree,local_14,local_20);
    *(undefined4 *)(*(int *)(iVar3 + 0x54) + 0x14) = local_8;
  }
  return (bool)uVar2;
}


// ====================================================================== //
// addr:      006b8010
// name:      TraceLineQuadTreeExt
// signature: DWS-native: function TraceLineQuadTreeExt(stx, stz, endx, endz: Float; prior, quadtree: Integer; var resnearx, resnearz, resfarx, resfarz: Float): Boolean
// body_size: 202
// callers (0): (none)
// callees (5): FUN_00406b7c, FUN_004a2144, FUN_0050fba0, FUN_0084c63c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function TraceLineQuadTreeExt(stx, stz, endx, endz: Float; prior, quadtree: Integer;
   var resnearx, resnearz, resfarx, resfarz: Float): Boolean */

bool __stdcall
TraceLineQuadTreeExt
          (float stx,float stz,float endx,float endz,int prior,int quadtree,float *resnearx,
          float resnearz,float resfarx,float resfarz)

{
  char cVar1;
  undefined1 uVar2;
  int iVar3;
  undefined4 uVar4;
  undefined4 local_38 [2];
  undefined4 local_30;
  float local_2c [2];
  undefined4 local_24;
  undefined1 local_20 [12];
  undefined1 local_14 [12];
  undefined4 local_8;
  
  iVar3 = GetDMScriptRoot();
  iVar3 = *(int *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x5c) + 4);
  uVar4 = FUN_00406b7c(*(undefined4 *)(iVar3 + 0x68));
  cVar1 = FUN_0050fba0(quadtree,0,uVar4);
  if (cVar1 == '\0') {
    uVar2 = 0;
    *resnearx = 0.0;
    *(undefined4 *)resnearz = 0;
    *(undefined4 *)resfarx = 0;
    *(undefined4 *)resfarz = 0;
  }
  else {
    local_8 = *(undefined4 *)(*(int *)(iVar3 + 0x54) + 0x14);
    *(int *)(*(int *)(iVar3 + 0x54) + 0x14) = prior;
    FUN_004a2144(local_14);
    FUN_004a2144(local_20);
    uVar2 = FUN_0084c63c(*(undefined4 *)(iVar3 + 0x54),quadtree,local_14,local_38,local_2c,1,
                         local_20);
    *resnearx = local_2c[0];
    *(undefined4 *)resnearz = local_24;
    *(undefined4 *)resfarx = local_38[0];
    *(undefined4 *)resfarz = local_30;
    *(undefined4 *)(*(int *)(iVar3 + 0x54) + 0x14) = local_8;
  }
  return (bool)uVar2;
}


// ====================================================================== //
// addr:      0060e1dc
// name:      Trunc
// signature: DWS-native: function Trunc(const val: Float): Integer
// body_size: 15
// callers (0): (none)
// callees (1): FUN_004a698c
// ====================================================================== //


/* DWS-native: function Trunc(const val: Float): Integer */

int __stdcall Trunc(float val)

{
  int iVar1;
  
  iVar1 = FUN_004a698c();
  return iVar1;
}


// ====================================================================== //
// addr:      0060e110
// name:      UInt64ToStr
// signature: DWS-native: function UInt64ToStr(const n: pointer): string
// body_size: 48
// callers (0): (none)
// callees (2): FUN_00405664, FUN_00406934
// ====================================================================== //


/* DWS-native: function UInt64ToStr(const n: pointer): string */

char * __stdcall UInt64ToStr(undefined *n)

{
  char *pcVar1;
  undefined4 in_ECX;
  undefined4 in_EDX;
  undefined4 *in_stack_00000008;
  undefined1 local_104 [256];
  
  FUN_00406934(local_104,in_EDX,in_ECX,*in_stack_00000008,in_stack_00000008[1]);
  pcVar1 = (char *)FUN_00405664(n,local_104);
  return pcVar1;
}


// ====================================================================== //
// addr:      0060e0ac
// name:      UIntToStr
// signature: DWS-native: function UIntToStr(const n: pointer): string
// body_size: 49
// callers (0): (none)
// callees (2): FUN_00405664, FUN_00406934
// ====================================================================== //


/* DWS-native: function UIntToStr(const n: pointer): string */

char * __stdcall UIntToStr(undefined *n)

{
  char *pcVar1;
  undefined4 in_ECX;
  undefined4 *in_stack_00000008;
  undefined1 local_104 [256];
  
  FUN_00406934(local_104,0,in_ECX,*in_stack_00000008,0);
  pcVar1 = (char *)FUN_00405664(n,local_104);
  return pcVar1;
}


// ====================================================================== //
// addr:      006bcaf4
// name:      UnloadAmbientThread
// signature: DWS-native: function UnloadAmbientThread(thread: Integer): Boolean
// body_size: 96
// callers (0): (none)
// callees (6): FUN_00425ddc, FUN_00514c80, FUN_00514d0c, FUN_007102a4, FUN_00834e0c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function UnloadAmbientThread(thread: Integer): Boolean */

bool __stdcall UnloadAmbientThread(int thread)

{
  undefined4 uVar1;
  bool bVar2;
  int iVar3;
  int iVar4;
  
  if (thread == 0) {
    bVar2 = false;
  }
  else {
    iVar3 = FUN_00425ddc(*(undefined4 *)(thread + 8));
    iVar3 = iVar3 + -1;
    if (-1 < iVar3) {
      do {
        iVar4 = FUN_00834e0c(*(undefined4 *)(thread + 8),iVar3);
        uVar1 = *(undefined4 *)(iVar4 + 0x10);
        iVar4 = GetDMScriptRoot();
        iVar4 = FUN_007102a4(*(undefined4 *)(iVar4 + 0x4c));
        iVar4 = FUN_00514d0c(*(undefined4 *)(*(int *)(iVar4 + 0x10) + 0x30),uVar1);
        if (iVar4 != 0) {
          FUN_00514c80(iVar4,0);
        }
        iVar3 = iVar3 + -1;
      } while (iVar3 != -1);
    }
    bVar2 = true;
  }
  return bVar2;
}


// ====================================================================== //
// addr:      006b2814
// name:      UnloadPatterns
// signature: DWS-native: procedure UnloadPatterns(const binunload, objunload: Boolean)
// body_size: 46
// callers (0): (none)
// callees (2): FUN_0075dbc4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure UnloadPatterns(const binunload, objunload: Boolean) */

void __stdcall UnloadPatterns(bool binunload,bool objunload)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    FUN_0075dbc4(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x168),binunload,
                 objunload);
  }
  return;
}


// ====================================================================== //
// addr:      006b3d2c
// name:      UnlockUpdating
// signature: DWS-native: procedure UnlockUpdating
// body_size: 25
// callers (0): (none)
// callees (2): FUN_0071749c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure UnlockUpdating */

void __stdcall UnlockUpdating(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    FUN_0071749c(*(undefined4 *)(iVar1 + 0x4c));
  }
  return;
}


// ====================================================================== //
// addr:      006768f0
// name:      UnregisterGUIAllShortcuts
// signature: DWS-native: procedure UnregisterGUIAllShortcuts()
// body_size: 19
// callers (0): (none)
// callees (3): FUN_00710248, FUN_007703d4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure UnregisterGUIAllShortcuts() */

void __stdcall UnregisterGUIAllShortcuts(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_007703d4();
  return;
}


// ====================================================================== //
// addr:      006768d4
// name:      UnregisterGUIShortcut
// signature: DWS-native: procedure UnregisterGUIShortcut(const name: String)
// body_size: 28
// callers (0): (none)
// callees (3): FUN_00710248, FUN_00770330, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure UnregisterGUIShortcut(const name: String) */

void __stdcall UnregisterGUIShortcut(char *name)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00770330(uVar2,name);
  return;
}


// ====================================================================== //
// addr:      006b3a68
// name:      ViewerBufferInvalidate
// signature: DWS-native: procedure ViewerBufferInvalidate
// body_size: 62
// callers (0): (none)
// callees (2): FUN_0057d060, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ViewerBufferInvalidate */

void __stdcall ViewerBufferInvalidate(void)

{
  int iVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_006b3aa1;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    FUN_0057d060(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x54));
  }
  *in_FS_OFFSET = uStack_1c;
  return;
}


// ====================================================================== //
// addr:      006b3a10
// name:      ViewerBufferRender
// signature: DWS-native: procedure ViewerBufferRender
// body_size: 64
// callers (0): (none)
// callees (2): FUN_0057d3b0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ViewerBufferRender */

void __stdcall ViewerBufferRender(void)

{
  int iVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_006b3a4b;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    FUN_0057d3b0(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x54),0);
  }
  *in_FS_OFFSET = uStack_1c;
  return;
}


// ====================================================================== //
// addr:      006b3ac0
// name:      ViewerBufferUpdate
// signature: DWS-native: procedure ViewerBufferUpdate
// body_size: 62
// callers (0): (none)
// callees (2): FUN_0057d2f4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ViewerBufferUpdate */

void __stdcall ViewerBufferUpdate(void)

{
  int iVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_006b3af9;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    FUN_0057d2f4(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x54));
  }
  *in_FS_OFFSET = uStack_1c;
  return;
}


// ====================================================================== //
// addr:      00611234
// name:      WindowsRegistryReadString
// signature: DWS-native: function WindowsRegistryReadString(root: integer; const key, name: string): string
// body_size: 25
// callers (0): (none)
// callees (1): FUN_006078e8
// ====================================================================== //


/* DWS-native: function WindowsRegistryReadString(root: integer; const key, name: string): string */

char * __stdcall WindowsRegistryReadString(int root,char *key,char *name)

{
  char *pcVar1;
  undefined4 in_stack_00000010;
  
  pcVar1 = (char *)FUN_006078e8(key,name,in_stack_00000010,root);
  return pcVar1;
}


// ====================================================================== //
// addr:      006b7cb0
// name:      WorldAddQuadTree
// signature: DWS-native: procedure WorldAddQuadTree(prior : Integer; testoption : String)
// body_size: 123
// callers (0): (none)
// callees (6): FUN_00405400, FUN_004058b0, FUN_00406224, FUN_007d9c20, FUN_008472fc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure WorldAddQuadTree(prior : Integer; testoption : String) */

void __stdcall WorldAddQuadTree(int prior,char *testoption)

{
  undefined1 *puVar1;
  int iVar2;
  undefined4 uVar3;
  int *in_FS_OFFSET;
  undefined4 *puStack_24;
  int iStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  undefined4 local_10;
  undefined4 uStack_c;
  undefined4 uStack_8;
  
  uStack_8 = 0;
  uStack_c = 0;
  local_10 = 0;
  puStack_18 = (undefined1 *)0x6b7cc2;
  FUN_004058b0(testoption);
  puStack_1c = &LAB_006b7d2b;
  iStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = (int)&iStack_20;
  puStack_24 = (undefined4 *)0x6b7cd5;
  puStack_18 = &stack0xfffffffc;
  iVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) != 0) {
    uVar3 = FUN_008472fc(testoption);
    puStack_24 = &local_10;
    iVar2 = GetDMScriptRoot();
    FUN_007d9c20(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4),prior,uVar3);
  }
  puVar1 = puStack_1c;
  *in_FS_OFFSET = (int)puStack_24;
  puStack_1c = &LAB_006b7d32;
  iStack_20 = 0x6b7d22;
  FUN_00406224(&local_10,&DAT_007d7078,puVar1);
  iStack_20 = 0x6b7d2a;
  FUN_00405400(&testoption);
  return;
}


// ====================================================================== //
// addr:      0060ff34
// name:      WriteBoolean
// signature: DWS-native: procedure WriteBoolean(const fs: Integer; const val: Boolean)
// body_size: 57
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: procedure WriteBoolean(const fs: Integer; const val: Boolean) */

void __stdcall WriteBoolean(int fs,bool val)

{
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_0060ff66;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  if (fs != 0) {
    (**(code **)(*(int *)fs + 0x10))(fs,&val,1);
  }
  *in_FS_OFFSET = uStack_1c;
  return;
}


// ====================================================================== //
// addr:      0060fffc
// name:      WriteBuffer
// signature: DWS-native: procedure WriteBuffer(const fs: Integer; const val: Pointer; const size: Integer)
// body_size: 55
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: procedure WriteBuffer(const fs: Integer; const val: Pointer; const size: Integer) */

void __stdcall WriteBuffer(int fs,undefined *val,int size)

{
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_0061002c;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  if (fs != 0) {
    (**(code **)(*(int *)fs + 0x10))(fs,val,size);
  }
  *in_FS_OFFSET = uStack_1c;
  return;
}


// ====================================================================== //
// addr:      0060ffb8
// name:      WriteByte
// signature: DWS-native: procedure WriteByte(const fs: Integer; const val: Byte)
// body_size: 57
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: procedure WriteByte(const fs: Integer; const val: Byte) */

void __stdcall WriteByte(int fs,byte val)

{
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_0060ffea;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  if (fs != 0) {
    (**(code **)(*(int *)fs + 0x10))(fs,&val,1);
  }
  *in_FS_OFFSET = uStack_1c;
  return;
}


// ====================================================================== //
// addr:      0060fef0
// name:      WriteFloat
// signature: DWS-native: procedure WriteFloat(const fs: Integer; const val: Float)
// body_size: 57
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: procedure WriteFloat(const fs: Integer; const val: Float) */

void __stdcall WriteFloat(int fs,float val)

{
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_0060ff22;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  if (fs != 0) {
    (**(code **)(*(int *)fs + 0x10))(fs,&val,4);
  }
  *in_FS_OFFSET = uStack_1c;
  return;
}


// ====================================================================== //
// addr:      0060feac
// name:      WriteInteger
// signature: DWS-native: procedure WriteInteger(const fs: Integer; const val: Integer)
// body_size: 57
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: procedure WriteInteger(const fs: Integer; const val: Integer) */

void __stdcall WriteInteger(int fs,int val)

{
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_0060fede;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  if (fs != 0) {
    (**(code **)(*(int *)fs + 0x10))(fs,&val,4);
  }
  *in_FS_OFFSET = uStack_1c;
  return;
}


// ====================================================================== //
// addr:      0060ff78
// name:      WriteString
// signature: DWS-native: procedure WriteString(const fs: Integer; const val: String)
// body_size: 52
// callers (0): (none)
// callees (1): FUN_00846a88
// ====================================================================== //


/* DWS-native: procedure WriteString(const fs: Integer; const val: String) */

void __stdcall WriteString(int fs,char *val)

{
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_0060ffa5;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  if (fs != 0) {
    FUN_00846a88(fs,val);
  }
  *in_FS_OFFSET = uStack_1c;
  return;
}


