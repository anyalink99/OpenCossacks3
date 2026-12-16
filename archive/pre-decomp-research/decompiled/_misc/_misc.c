// =============================================================== //
// Bucket: _misc/_misc
// Functions: 507
// =============================================================== //
//
// Table of contents:
//   ASAPCadencerCount                                            @ 006b3d24  body=6, c=0/1
//   Abs                                                          @ 0060e224  body=21, c=0/0
//   AddObjectToDestroyList                                       @ 006b4660  body=28, c=0/3
//   AddProcAddress                                               @ 00611844  body=114, c=0/4
//   AmbientThreadListImportFile                                  @ 006bb36c  body=84, c=0/8
//   ApplicationInvalidate                                        @ 006b4688  body=87, c=0/5
//   ApplicationProcessMessages                                   @ 006b46e0  body=14, c=0/2
//   ArcCos                                                       @ 0060e384  body=24, c=0/1
//   ArcSin                                                       @ 0060e36c  body=24, c=0/1
//   ArcTan                                                       @ 0060e39c  body=23, c=0/0
//   ArgumentsToSerialTypes                                       @ 006c5710  body=40, c=0/3
//   AssignTrackPointFromParent                                   @ 00651534  body=29, c=0/3
//   Assigned                                                     @ 006c4650  body=14, c=0/0
//   AttachGUIElementToElement                                    @ 006749f8  body=61, c=0/2
//   AutoScanAIRegionEvadePortal                                  @ 006a9744  body=1405, c=0/12
//   BeginPlayingCurrentScenario                                  @ 006acb8c  body=60, c=0/4
//   BoolToStr                                                    @ 0060e154  body=20, c=0/1
//   BreakConnectionsByTrackNodes                                 @ 0068a880  body=37, c=0/3
//   BreakWallByGOHandle                                          @ 006b23ec  body=106, c=0/5
//   CalcGroupUnitsMinMaxDistanceByHandle                         @ 006657a0  body=256, c=0/4
//   CalcThrowBehaviourDirection                                  @ 006de8c0  body=75, c=0/1
//   CanSupportOldDpiAwareness                                    @ 006116e4  body=15, c=0/1
//   CanSupportPerMonitorDpi                                      @ 006116d4  body=15, c=0/1
//   Ceil                                                         @ 0060e1fc  body=15, c=0/1
//   Chr                                                          @ 0060e080  body=10, c=0/0
//   Clamp                                                        @ 0060e3b4  body=30, c=0/1
//   ClampInt                                                     @ 0060e3d4  body=21, c=0/1
//   CleanRecordManager                                           @ 006aee68  body=17, c=0/2
//   CleanSerialTypes                                             @ 006c5704  body=11, c=0/2
//   ClearEditManagerPickedObjects                                @ 006a9204  body=34, c=0/1
//   ClearFriendPlayersByHandle                                   @ 006982d0  body=29, c=0/3
//   ClearVariables                                               @ 006c39b8  body=17, c=0/2
//   CloseQuery                                                   @ 006ac310  body=16, c=0/1
//   ConnectTrackNodesByHandle                                    @ 0068a7bc  body=82, c=0/4
//   ConsoleClear                                                 @ 00705b68  body=92, c=0/6
//   ConsoleRead                                                  @ 00705af8  body=36, c=0/2
//   ConsoleReadln                                                @ 00705b1c  body=62, c=0/3
//   ConsoleWrite                                                 @ 00705a24  body=78, c=0/5
//   ConsoleWriteToFile                                           @ 00705bc4  body=67, c=0/3
//   ConsoleWriteln                                               @ 00705a80  body=94, c=0/5
//   ConstructorTypeBase                                          @ 006c54b8  body=23, c=0/2
//   CopyFileStream                                               @ 0060faa0  body=144, c=0/5
//   Cos                                                          @ 0060e33c  body=24, c=0/1
//   CreateFunction                                               @ 006118c4  body=78, c=0/2
//   CreateGroup                                                  @ 00660c88  body=80, c=0/6
//   CreatePlayer                                                 @ 00694a88  body=87, c=0/8
//   CreatePoolGameObjectHandle                                   @ 00654e0c  body=247, c=0/15
//   CreateSnapShot                                               @ 0067afcc  body=514, c=0/16
//   CreateSnapShotExt                                            @ 0067b298  body=573, c=0/17
//   CreateTypeBase                                               @ 006c547c  body=32, c=0/2
//   DScriptAssignDataTypeBase                                    @ 006c5638  body=35, c=0/2
//   DScriptGetgDbgString0                                        @ 0060f2f8  body=23, c=0/1
//   DScriptIsSameTypeBase                                        @ 006c561c  body=27, c=0/2
//   DScriptSetgDbgString0                                        @ 0060f2b0  body=60, c=0/3
//   DateTimeFormat                                               @ 0060eab8  body=33, c=0/2
//   DateTimeNow                                                  @ 0060ea98  body=30, c=0/2
//   Dec                                                          @ 0060e2c4  body=15, c=0/0
//   DefaultSystemCodePage                                        @ 0060f24c  body=6, c=0/1
//   DelFOWObjects                                                @ 006b8344  body=43, c=0/3
//   DeleteVariableByIndex                                        @ 006c3364  body=26, c=0/2
//   DestroyDecalByHandle                                         @ 006b382c  body=31, c=0/2
//   DestroyEditManagerPickedObjects                              @ 006acc60  body=23, c=0/2
//   DestroyGUIChildren                                           @ 0067498c  body=105, c=0/5
//   DestroyGUIElement                                            @ 0067495c  body=48, c=0/2
//   DestroyGameManagerPickedObjects                              @ 006acc78  body=23, c=0/2
//   DestroyPFXManager                                            @ 006debb4  body=41, c=0/3
//   DestroyTypeBase                                              @ 006c549c  body=25, c=0/2
//   DestructorTypeBase                                           @ 006c54d0  body=23, c=0/2
//   EmulateGUIShortcut                                           @ 00676904  body=28, c=0/3
//   EndPlayingCurrentScenario                                    @ 006acbc8  body=60, c=0/4
//   ErrorLog                                                     @ 0060dc58  body=52, c=0/2
//   EvaluateCode                                                 @ 006c4a0c  body=20, c=0/2
//   EvaluateCodeThread                                           @ 006c4a34  body=20, c=0/2
//   EvaluateFile                                                 @ 006c4a20  body=20, c=0/2
//   EvaluateFileThread                                           @ 006c4a48  body=20, c=0/2
//   ExchangePlayerIndex                                          @ 00694b98  body=29, c=0/2
//   ExecuteState                                                 @ 006c3174  body=23, c=0/2
//   Exp                                                          @ 0060e464  body=24, c=0/1
//   ExportCameras                                                @ 006afa1c  body=78, c=0/5
//   ExportTextCameras                                            @ 006afabc  body=52, c=0/3
//   ExprotSnapShotFromCurrentMap                                 @ 006aea38  body=110, c=0/4
//   ExtractFileExt                                               @ 0060ea50  body=18, c=0/1
//   ExtractFileName                                              @ 0060e9f4  body=90, c=0/3
//   ExtractFilePath                                              @ 0060ea64  body=18, c=0/1
//   FastClearPlayers                                             @ 00699f90  body=32, c=0/2
//   FillMem                                                      @ 006c460c  body=58, c=0/1
//   FindUniqIdByGameObject                                       @ 006b37ac  body=26, c=0/2
//   FloatToStr                                                   @ 0060e168  body=25, c=0/1
//   Floor                                                        @ 0060e1ec  body=15, c=0/1
//   FormatColorTagCount                                          @ 0067d908  body=15, c=0/1
//   FormatColorToHex3                                            @ 0067d9a8  body=42, c=0/2
//   FormatColorToHex4                                            @ 0067d9d4  body=43, c=0/2
//   FormatGetJustTextWithoutTags                                 @ 0067d918  body=61, c=0/3
//   FormatHexToColor3                                            @ 0067da00  body=105, c=0/4
//   FormatHexToColor4                                            @ 0067da7c  body=118, c=0/4
//   FormatIsHexString                                            @ 0067d960  body=58, c=0/3
//   FormatPosToTextPos                                           @ 0067d4c8  body=18, c=0/1
//   FormatRefCount                                               @ 0067d5ec  body=15, c=0/1
//   FormatRefData                                                @ 0067d5fc  body=29, c=0/1
//   FormatStyleTagCount                                          @ 0067d8f8  body=15, c=0/1
//   FormatTagCount                                               @ 0067d88c  body=61, c=0/3
//   FormatTagCountData                                           @ 0067d8d8  body=29, c=0/1
//   FormatTagData                                                @ 0067d740  body=33, c=0/1
//   FrameCount                                                   @ 006b46f0  body=17, c=0/2
//   FramesPerSecond                                              @ 006b3d48  body=44, c=0/2
//   FramesPerSecondText                                          @ 006b3d74  body=53, c=0/3
//   FreeLibrary                                                  @ 00401380  body=6, c=1/0
//   FreeLibrary                                                  @ 00401380  body=6, c=1/0
//   FreeLibrary                                                  @ 00401380  body=6, c=1/0
//   FreeMem                                                      @ 006c4584  body=49, c=0/1
//   FreeToPoolGameObjectHandle                                   @ 00654f24  body=257, c=0/15
//   FreeToPoolGameObjectTimeoutHandle                            @ 00655058  body=52, c=0/4
//   GObjDoProcFrndsStLog2                                        @ 006543d8  body=677, c=0/20
//   GenerateMapNeeded                                            @ 006ab83c  body=476, c=0/4
//   GenerateMapNeededExt                                         @ 006aba18  body=463, c=0/4
//   GenerateMapNeededExtBorder                                   @ 006abbe8  body=468, c=0/3
//   GenerateMapRandKey                                           @ 006ac244  body=31, c=0/2
//   GetAbsSoundManagerListenerAsObject                           @ 006bbee0  body=43, c=0/2
//   GetActiveTrackNodeListIndex                                  @ 0068b018  body=21, c=0/1
//   GetAngleToPosition                                           @ 0060e924  body=189, c=0/7
//   GetAngleViaDirectionByHandle                                 @ 0066223c  body=45, c=0/3
//   GetAntiAliasing                                              @ 006afcd8  body=72, c=0/3
//   GetAppParamCom                                               @ 006b8730  body=73, c=0/3
//   GetAppParamDef                                               @ 006b87ac  body=74, c=0/3
//   GetAppParamExist                                             @ 006b8728  body=6, c=0/1
//   GetAppParamVal                                               @ 006b8788  body=35, c=0/1
//   GetAppSaveDirectoryPath                                      @ 006b4734  body=15, c=0/1
//   GetApplicationFileName                                       @ 0061121c  body=22, c=0/1
//   GetArrowAngle                                                @ 006a9fc8  body=75, c=0/1
//   GetAvailableResolutionsToActiveParser                        @ 006aeac0  body=595, c=0/9
//   GetBehavioursCanAdd                                          @ 006dd5a0  body=74, c=0/4
//   GetBlendToLightPattern                                       @ 00603a6c  body=56, c=0/3
//   GetBlendToLightPatternInterval                               @ 00603a1c  body=35, c=0/1
//   GetBoolValueByIndex                                          @ 006c3330  body=23, c=0/2
//   GetBoolValueByName                                           @ 006c3254  body=23, c=0/2
//   GetBuildVersion                                              @ 0060eadc  body=29, c=0/2
//   GetCastlePlayerBounds                                        @ 00698b8c  body=600, c=0/8
//   GetCastlePlayerOuterBarbakanHandle                           @ 00698de8  body=1199, c=0/20
//   GetCirclesCountAroundCircle                                  @ 0060eb34  body=18, c=0/1
//   GetClimaticZoneIndexByParams                                 @ 006b189c  body=48, c=0/2
//   GetClipCursor                                                @ 006b881c  body=15, c=0/1
//   GetCoreVersion                                               @ 0060eb1c  body=6, c=0/0
//   GetDEPExcepted                                               @ 00611268  body=8, c=0/0
//   GetDOFEnable                                                 @ 006afafc  body=34, c=0/2
//   GetDateTimeManagerEnabled                                    @ 006af9b4  body=9, c=0/1
//   GetDay                                                       @ 006a90d4  body=36, c=0/3
//   GetDecalsInArea                                              @ 006b1b1c  body=202, c=0/6
//   GetDelimiterStringByIndex                                    @ 0060f62c  body=29, c=0/1
//   GetDelimiterStringCount                                      @ 0060f614  body=21, c=0/1
//   GetDetectClassInstance                                       @ 0060fdc8  body=25, c=0/2
//   GetDetectClassName                                           @ 0060fd7c  body=76, c=0/5
//   GetDisplayMode                                               @ 006aee3c  body=42, c=0/2
//   GetEffectsCanAdd                                             @ 006dd5ec  body=74, c=0/4
//   GetFOWLOSData                                                @ 006b8524  body=54, c=0/3
//   GetFXAAEnable                                                @ 006afb94  body=34, c=0/2
//   GetFloatValueByIndex                                         @ 006c32c0  body=32, c=0/2
//   GetFloatValueByName                                          @ 006c31c4  body=32, c=0/2
//   GetFogEnable                                                 @ 006b4744  body=23, c=0/2
//   GetFormatFontFamilyCount                                     @ 0067d220  body=53, c=0/4
//   GetFormatFontFamilyIndexByStyle                              @ 0067d2e8  body=54, c=0/4
//   GetFormatFontFamilyNameByIndex                               @ 0067d258  body=69, c=0/5
//   GetFormatFontFamilyNameByStyle                               @ 0067d320  body=69, c=0/5
//   GetFormatFontFamilyStyleByIndex                              @ 0067d2a0  body=69, c=0/5
//   GetFormatMap                                                 @ 006b6438  body=15, c=0/1
//   GetFriendPlayerHandleByIndex                                 @ 00694fd8  body=99, c=0/6
//   GetGRHandleByIndex                                           @ 00660ee8  body=75, c=0/5
//   GetGRHandleByPlayerHandleByIndex                             @ 00660f34  body=70, c=0/5
//   GetGUPProgressBarFullScreen                                  @ 00676510  body=26, c=0/2
//   GetGlobalMapGeneratorRandomKey                               @ 006ac2b4  body=44, c=0/2
//   GetGroupsListCount                                           @ 00664cc8  body=12, c=0/1
//   GetGroupsListGroupHandleByIndex                              @ 00664cd4  body=53, c=0/3
//   GetGroupsListInArea                                          @ 00664c44  body=126, c=0/3
//   GetHandleEditManagerPickedObjects                            @ 006b7d54  body=134, c=0/4
//   GetHandleGameManagerPickedObjects                            @ 006b7df4  body=134, c=0/4
//   GetHardwareCPUInfo                                           @ 006108d0  body=102, c=0/1
//   GetHardwareRAMInfo                                           @ 00610938  body=122, c=0/2
//   GetHeightData                                                @ 006b31c4  body=313, c=0/4
//   GetHighlightRenderSettings                                   @ 006e055c  body=214, c=0/2
//   GetHour                                                      @ 006a9120  body=36, c=0/3
//   GetIndexByName                                               @ 006c3380  body=26, c=0/2
//   GetIndexOfObjectByBaseName                                   @ 006aa814  body=48, c=0/4
//   GetIntValueByIndex                                           @ 006c32fc  body=23, c=0/2
//   GetIntValueByName                                            @ 006c3200  body=23, c=0/2
//   GetInvertAngleViaDirectionByHandle                           @ 0066226c  body=47, c=0/3
//   GetIsFriendPlayers                                           @ 00694cb8  body=82, c=0/4
//   GetIsFriendPlayersByHandle                                   @ 00694d0c  body=72, c=0/4
//   GetKeyCodeByName                                             @ 00675484  body=23, c=1/1
//   GetKeyNameByCode                                             @ 0067549c  body=24, c=0/1
//   GetLastCreateSnapShotFileName                                @ 0067b5a0  body=21, c=0/1
//   GetLastOSError                                               @ 0061173c  body=6, c=0/1
//   GetLayerTrackNodesCount                                      @ 0068a93c  body=37, c=0/3
//   GetLensFlareAngle                                            @ 00603844  body=46, c=0/2
//   GetLensFlareFileName                                         @ 00603928  body=45, c=0/3
//   GetLensFlareZOffset                                          @ 0060389c  body=46, c=0/2
//   GetLightPatternID                                            @ 00603acc  body=101, c=0/5
//   GetLightPatternsCount                                        @ 00603aa4  body=37, c=0/2
//   GetMem                                                       @ 006c450c  body=50, c=0/1
//   GetMeshNameOfObjectByIndex                                   @ 006aa844  body=111, c=0/8
//   GetMeshUseableOfObjectByIndex                                @ 006aa8b4  body=95, c=0/6
//   GetMinMaxGridCols                                            @ 006637e4  body=45, c=0/2
//   GetMiniMapFrustumVisible                                     @ 00674f38  body=26, c=0/2
//   GetMinute                                                    @ 006a916c  body=36, c=0/3
//   GetMonitorDPIFromPoint                                       @ 0061171c  body=32, c=0/1
//   GetMonth                                                     @ 006a9088  body=36, c=0/3
//   GetNameByIndex                                               @ 006c339c  body=26, c=0/2
//   GetNearestTrackNodeHandle                                    @ 0068ad64  body=43, c=0/3
//   GetOGLTextureLODBias                                         @ 006b4be4  body=16, c=0/0
//   GetOSErrorMessage                                            @ 00611744  body=18, c=0/1
//   GetObjectBasedVisibilityCulling                              @ 006b38d4  body=24, c=0/2
//   GetObjectClassNameByHandle                                   @ 0060de5c  body=68, c=0/3
//   GetOrAddPlayerProgressSectionByInterval                      @ 0069a4f8  body=40, c=0/3
//   GetOrCreateBehaviourInertia                                  @ 006de934  body=33, c=0/3
//   GetOrCreatePFXManager                                        @ 006deac8  body=84, c=0/5
//   GetOrCreateTrackNodeList                                     @ 0068afac  body=62, c=0/3
//   GetPerfLanRecv                                               @ 006b89b0  body=43, c=0/3
//   GetPerfLanSend                                               @ 006b8984  body=43, c=0/3
//   GetPerfProgress                                              @ 006b8958  body=43, c=0/3
//   GetPerfRender                                                @ 006b892c  body=43, c=0/3
//   GetPerfTotal                                                 @ 006b8900  body=43, c=0/3
//   GetPerformanceView                                           @ 006b3dac  body=115, c=0/2
//   GetPickPosition                                              @ 006ac65c  body=67, c=0/1
//   GetPointDecalDistance                                        @ 006b22f0  body=248, c=0/11
//   GetPosSoundManagerListenerAsObject                           @ 006bbe50  body=97, c=0/2
//   GetPresetByParams                                            @ 006b1c8c  body=71, c=0/3
//   GetPrimaryMonitorDPI                                         @ 006116fc  body=6, c=0/1
//   GetProcAddress                                               @ 004013b0  body=6, c=1/0
//   GetProcAddress                                               @ 004013b0  body=6, c=1/0
//   GetProcAddress                                               @ 004013b0  body=6, c=1/0
//   GetProcessDEPEnabled                                         @ 00611260  body=8, c=0/0
//   GetProcessID                                                 @ 00611278  body=256, c=0/8
//   GetProcessMemoryInfo                                         @ 006116c0  body=18, c=0/1
//   GetProgressMaxDisabled                                       @ 0069a6c0  body=17, c=0/2
//   GetProgressPlayersPerformance                                @ 0069a688  body=26, c=0/2
//   GetProgressPlayersPriority                                   @ 0069a658  body=19, c=0/3
//   GetProgressPlayersThread                                     @ 0069a62c  body=16, c=0/3
//   GetProgressingPauseMode                                      @ 006acca8  body=14, c=0/2
//   GetRaceNameByIndex                                           @ 006aa624  body=60, c=0/5
//   GetRadiusBoxOfObjectByIndex                                  @ 006aa6cc  body=239, c=0/7
//   GetRayCastIntersectGameObject                                @ 006aaed8  body=166, c=0/2
//   GetRayCastIntersectGameObjectFromMouseRay                    @ 006aadd4  body=257, c=0/9
//   GetRealTime                                                  @ 006ac864  body=15, c=0/1
//   GetRegisterGUIShortcut                                       @ 0067682c  body=68, c=0/4
//   GetRiverMapValue                                             @ 006b2284  body=105, c=0/2
//   GetSSAOEnable                                                @ 006afb48  body=34, c=0/2
//   GetSeasonType                                                @ 006ac874  body=39, c=0/1
//   GetSecond                                                    @ 006a91b8  body=36, c=0/3
//   GetSkyDomeActive                                             @ 0060355c  body=46, c=0/2
//   GetSkyDomeVisible                                            @ 006034f8  body=46, c=0/2
//   GetStreamSizeTypeBase                                        @ 006c5554  body=35, c=0/2
//   GetSystemDEPPolicy                                           @ 00611258  body=8, c=0/0
//   GetTagObjectByStateMachine                                   @ 006c545c  body=31, c=0/2
//   GetTextureFilteringQuality                                   @ 006afc8c  body=75, c=0/3
//   GetTileIndex                                                 @ 006b1d0c  body=66, c=0/3
//   GetTileName                                                  @ 006b1d84  body=113, c=0/7
//   GetTimeSpeedFactor                                           @ 006ac638  body=34, c=0/3
//   GetTotalTime                                                 @ 006ac778  body=122, c=0/3
//   GetTriangleArea                                              @ 0060fa4c  body=81, c=0/2
//   GetTriangleCircleCenter                                      @ 0060f998  body=36, c=0/1
//   GetTriangleCircleCenterTouchSides                            @ 0060f9bc  body=36, c=0/1
//   GetTypeBaseByTypeName                                        @ 006c5510  body=65, c=0/2
//   GetTypeNameByTypeBase                                        @ 006c54e8  body=40, c=0/2
//   GetUseableMaterialNameOfObjectByIndex                        @ 006aa994  body=178, c=0/8
//   GetVSyncMode                                                 @ 006afd58  body=76, c=0/3
//   GetValidGameObjectHandle                                     @ 006c3234  body=30, c=0/2
//   GetValueByIndex                                              @ 006c3288  body=26, c=0/2
//   GetValueByName                                               @ 006c318c  body=26, c=0/2
//   GetValueExistedByIndex                                       @ 006c39cc  body=23, c=0/2
//   GetValueExistedByName                                        @ 006c39e4  body=23, c=0/2
//   GetVarsCount                                                 @ 006c33ec  body=14, c=0/2
//   GetViewerHeight                                              @ 006aa3cc  body=31, c=0/2
//   GetViewerWidth                                               @ 006aa3ac  body=31, c=0/2
//   GetVirtualProtectFails                                       @ 00611270  body=8, c=0/0
//   GetVisibilityCulling                                         @ 006b3884  body=24, c=0/2
//   GetVisibleAtDesignTimeOfObjectByIndex                        @ 006aaa48  body=95, c=0/5
//   GetWallCollidedCount                                         @ 00655450  body=132, c=0/6
//   GetWallCount                                                 @ 006b2484  body=36, c=0/1
//   GetWallExtentsByIndex                                        @ 006b24a8  body=202, c=0/3
//   GetWallMaxCollidedCount                                      @ 006554e4  body=150, c=0/8
//   GetWallNearestPoint                                          @ 006b25e0  body=213, c=0/5
//   GetWallNearestPointAndIndex                                  @ 006b26b8  body=231, c=0/5
//   GetWin32VideoControllerInfo                                  @ 006109b4  body=972, c=0/12
//   GetWindowMonitorDPI                                          @ 00611704  body=22, c=0/3
//   GetYear                                                      @ 006a903c  body=36, c=0/3
//   HTTPGetData                                                  @ 00686690  body=63, c=0/1
//   HTTPGetPars                                                  @ 006866dc  body=135, c=0/4
//   ImportCameras                                                @ 006af9c0  body=79, c=0/5
//   ImportSnapShotToCurrentMap                                   @ 006ae9e4  body=72, c=0/2
//   ImportTextCameras                                            @ 006afa78  body=55, c=0/3
//   Inc                                                          @ 0060e2b4  body=15, c=0/0
//   IndexOfLocaleTableList                                       @ 006ae81c  body=32, c=0/2
//   IndexOfLocaleTableListByFile                                 @ 006ae83c  body=32, c=0/2
//   InsertCameraTrackPoint                                       @ 005ff910  body=141, c=0/5
//   Int64ToStr                                                   @ 0060e0e0  body=48, c=0/2
//   IntToStr                                                     @ 0060e140  body=18, c=0/1
//   IsAppInDEPExceptionList                                      @ 00611250  body=8, c=0/0
//   IsChildInCircle                                              @ 006b1bec  body=88, c=0/4
//   IsDelimiterCharExists                                        @ 0060f600  body=18, c=0/1
//   IsElementByHandle                                            @ 0060de40  body=25, c=0/2
//   IsEngine                                                     @ 006b4680  body=3, c=0/0
//   IsExistsGameObjectProperty                                   @ 00699fb0  body=65, c=0/4
//   IsFunctionExists                                             @ 00611920  body=173, c=2/10
//   IsInRange                                                    @ 0060e3ec  body=35, c=0/0
//   IsInRangeInt                                                 @ 0060e410  body=26, c=0/0
//   IsKeyDown                                                    @ 00675438  body=21, c=0/1
//   IsKeyDownByName                                              @ 00675468  body=28, c=0/2
//   IsPlayingCurrentScenarioImmediately                          @ 006acc54  body=9, c=0/1
//   IsPointInHex                                                 @ 0060f9e0  body=108, c=0/1
//   IsPointInsideCastle                                          @ 006b27a0  body=67, c=0/3
//   IsPositionInMapWorld                                         @ 006ac6a0  body=175, c=0/2
//   IsProcessesExist                                             @ 006113a8  body=381, c=0/11
//   IsSegmentWallsIntersect                                      @ 006b2574  body=106, c=0/3
//   IsWindows81OrLater                                           @ 006116f4  body=6, c=0/1
//   KeyPressed                                                   @ 00675450  body=24, c=0/1
//   LastFrameTime                                                @ 006b4704  body=26, c=0/2
//   LensFlareDataListClear                                       @ 00603b84  body=40, c=0/2
//   Lerp                                                         @ 0060e2d4  body=30, c=0/1
//   Ln                                                           @ 0060e448  body=25, c=0/0
//   LoadImageToMaterial                                          @ 0067b66c  body=118, c=0/6
//   LoadLibrary                                                  @ 00611758  body=55, c=0/2
//   LoadPatterns                                                 @ 006b27e4  body=46, c=0/2
//   LoadSerialFromParser                                         @ 006c5764  body=43, c=0/3
//   LoadStreamTypeBase                                           @ 006c55a0  body=39, c=0/2
//   LockThreadAcquire                                            @ 006c4a5c  body=30, c=0/1
//   LockThreadRelease                                            @ 006c4a7c  body=31, c=0/1
//   LowerTerrain                                                 @ 006b307c  body=53, c=0/3
//   MathCeil                                                     @ 0060e20c  body=22, c=0/1
//   Max                                                          @ 0060e23c  body=19, c=0/0
//   MaxFloat                                                     @ 0060e264  body=37, c=0/0
//   MergeStreamTypeBase                                          @ 006c55c8  body=47, c=0/2
//   Min                                                          @ 0060e250  body=19, c=0/0
//   MinFloat                                                     @ 0060e28c  body=37, c=0/0
//   MoveMem                                                      @ 006c45c0  body=66, c=0/1
//   NeedRestartGUI                                               @ 0067b730  body=19, c=0/3
//   OctreeRayCastIntersect                                       @ 006550b8  body=151, c=0/4
//   OctreeRayCastIntersectChildren                               @ 00655150  body=151, c=0/4
//   OneSideConnectTrackNodesByHandle                             @ 0068a810  body=82, c=0/4
//   OpenURL                                                      @ 006b882c  body=73, c=0/2
//   Ord                                                          @ 0060e08c  body=29, c=0/1
//   PaintTerrain                                                 @ 006b3158  body=107, c=0/3
//   PlateauTerrain                                               @ 006b30b4  body=54, c=0/3
//   PlayCurrentScenarioImmediately                               @ 006acc04  body=78, c=0/4
//   PointInSector                                                @ 0060e850  body=95, c=0/0
//   PointLineClosestPoint                                        @ 0060e8b4  body=109, c=0/2
//   PointerToAddr                                                @ 006c4500  body=10, c=0/0
//   Pow                                                          @ 0060e42c  body=27, c=0/1
//   PreloadAmbientThread                                         @ 006bc9f8  body=154, c=0/6
//   PrepareSpaceChildren                                         @ 006b2464  body=30, c=0/3
//   ProcessesToParserStruct                                      @ 00611554  body=293, c=0/9
//   PutDecalByName                                               @ 006b37e4  body=70, c=0/5
//   RaiseTerrain                                                 @ 006b3044  body=53, c=0/3
//   RayCastHeight                                                @ 006afda4  body=34, c=0/2
//   RayCastTerrain                                               @ 006afdc8  body=180, c=0/5
//   RayCastWater                                                 @ 006afe80  body=73, c=0/3
//   ReadBoolean                                                  @ 006100c8  body=57, c=0/0
//   ReadBuffer                                                   @ 006101cc  body=57, c=0/0
//   ReadByte                                                     @ 00610188  body=57, c=0/0
//   ReadFloat                                                    @ 00610084  body=57, c=0/0
//   ReadInteger                                                  @ 00610040  body=57, c=0/0
//   ReadString                                                   @ 0061010c  body=96, c=0/3
//   ReallocMem                                                   @ 006c4548  body=48, c=0/1
//   ReflectTrackNodeConnections                                  @ 0068a864  body=28, c=0/3
//   RefreshFileList                                              @ 006c4a9c  body=20, c=0/2
//   RegenerateMapNeeded                                          @ 006ac234  body=16, c=0/1
//   RegisterGUIShortcut                                          @ 006767c0  body=58, c=0/4
//   RegisterGUIShortcutIgnoreShift                               @ 0067689c  body=56, c=0/4
//   ReloadGUILoadProgressBar                                     @ 0067652c  body=114, c=0/4
//   ReloadGUISaveProgressBar                                     @ 006765a8  body=114, c=0/4
//   ReloadGameObjectBaseName                                     @ 0064826c  body=321, c=0/19
//   ReloadGameObjectLodActorByHandle                             @ 0064bc24  body=27, c=0/3
//   ReloadGameObjectProperties                                   @ 00648194  body=214, c=0/14
//   ReloadProjectNeeded                                          @ 006b8e6c  body=16, c=0/1
//   RemoveFunction                                               @ 006119e0  body=209, c=0/11
//   RemoveGUIChildren                                            @ 006748e4  body=119, c=0/7
//   RemoveGUIElement                                             @ 006748a4  body=63, c=0/4
//   RemoveGUIMiniMapPrimitive                                    @ 00676264  body=60, c=0/4
//   RemoveGroupByHandle                                          @ 00660df4  body=31, c=0/2
//   RenameFileStream                                             @ 0060fb70  body=18, c=0/1
//   RequestAmbientThread                                         @ 006bca94  body=93, c=0/5
//   ResetBlendToLightPattern                                     @ 00603b60  body=34, c=0/2
//   ResetPerformanceMonitor                                      @ 006b4720  body=17, c=0/2
//   RestartApplication                                           @ 006ac360  body=24, c=0/1
//   RestartApplicationParam                                      @ 006ac378  body=43, c=0/2
//   Round                                                        @ 0060e1cc  body=15, c=0/1
//   SafeErrorLog                                                 @ 0060daa4  body=62, c=0/3
//   SafeLog                                                      @ 0060da0c  body=62, c=0/3
//   SafeLogClose                                                 @ 0060dbc0  body=16, c=0/2
//   SafeLogEx                                                    @ 0060da58  body=62, c=0/3
//   SafeLogOpen                                                  @ 0060db3c  body=85, c=0/4
//   SafeTimeLog                                                  @ 0060daf0  body=62, c=0/3
//   SafeTrace                                                    @ 0060da04  body=7, c=0/0
//   SameText                                                     @ 0060dea0  body=18, c=0/1
//   SaveClassToFile                                              @ 006c565c  body=100, c=0/7
//   SavePresetStatsToBMP                                         @ 0060f7f8  body=415, c=0/9
//   SaveSerialToParser                                           @ 006c5738  body=43, c=0/3
//   SaveStreamTypeBase                                           @ 006c5578  body=39, c=0/2
//   ScreenToWorldRayCast                                         @ 006aabd4  body=343, c=0/13
//   SeekBoolean                                                  @ 00610298  body=55, c=0/0
//   SeekBuffer                                                   @ 0061035c  body=59, c=0/0
//   SeekByte                                                     @ 00610318  body=55, c=0/0
//   SeekFloat                                                    @ 00610254  body=55, c=0/0
//   SeekInteger                                                  @ 00610210  body=55, c=0/0
//   SeekStreamTypeBase                                           @ 006c55f8  body=35, c=0/2
//   SeekString                                                   @ 006102dc  body=49, c=0/1
//   SerializedToSerialTypes                                      @ 006c56f0  body=20, c=0/2
//   SetAbsSoundManagerListenerAsObject                           @ 006bbf0c  body=93, c=0/4
//   SetActiveTrackNodeList                                       @ 0068afec  body=42, c=0/1
//   SetAllFormationLogicsMaxWidth                                @ 00698924  body=159, c=0/2
//   SetAntiAliasing                                              @ 006afc54  body=53, c=0/3
//   SetBlendToLightPattern                                       @ 00603a40  body=43, c=0/2
//   SetBlendToLightPatternInterval                               @ 006039f0  body=41, c=0/1
//   SetBoolValueByIndex                                          @ 006c3348  body=26, c=0/2
//   SetBoolValueByName                                           @ 006c326c  body=26, c=0/2
//   SetClipCursor                                                @ 006b8804  body=23, c=0/2
//   SetDOFEnable                                                 @ 006afb20  body=40, c=0/2
//   SetDateTimeManagerEnabled                                    @ 006af9a0  body=18, c=0/1
//   SetDay                                                       @ 006a90f8  body=40, c=0/3
//   SetDisplayMode                                               @ 006aedfc  body=63, c=0/3
//   SetFXAAEnable                                                @ 006afbb8  body=40, c=0/2
//   SetFloatValueByIndex                                         @ 006c32e0  body=26, c=0/2
//   SetFloatValueByName                                          @ 006c31e4  body=26, c=0/2
//   SetFogEnable                                                 @ 006b475c  body=31, c=0/3
//   SetFormatMap                                                 @ 006b6448  body=24, c=0/1
//   SetFullAmbientSoundVolume                                    @ 006bcb54  body=107, c=0/7
//   SetFullScreenMode                                            @ 006aedc4  body=29, c=0/2
//   SetGUPProgressBarFullScreen                                  @ 006764ec  body=35, c=0/2
//   SetGlobalMapGeneratorRandomKey                               @ 006ac2e0  body=46, c=0/2
//   SetHeightData                                                @ 006b3300  body=296, c=0/4
//   SetHighlightRenderSettings                                   @ 006e0634  body=186, c=0/3
//   SetHour                                                      @ 006a9144  body=40, c=0/3
//   SetIntValueByIndex                                           @ 006c3314  body=26, c=0/2
//   SetIntValueByName                                            @ 006c3218  body=26, c=0/2
//   SetLensFlareAngle                                            @ 0060381c  body=40, c=0/2
//   SetLensFlareFileName                                         @ 006038cc  body=79, c=0/5
//   SetLensFlareZOffset                                          @ 00603874  body=40, c=0/2
//   SetLightPattern                                              @ 006039c4  body=43, c=0/2
//   SetLightPatternByIndex                                       @ 00603b34  body=43, c=0/2
//   SetMinMaxGridCols                                            @ 006637bc  body=39, c=0/2
//   SetMiniMapFrustumVisible                                     @ 00674f54  body=35, c=0/2
//   SetMinimapTextureToMaterial                                  @ 0067b6f4  body=32, c=0/3
//   SetMinute                                                    @ 006a9190  body=40, c=0/3
//   SetMonth                                                     @ 006a90ac  body=40, c=0/3
//   SetNameByIndex                                               @ 006c33b8  body=26, c=0/2
//   SetOGLTextureLODBias                                         @ 006b4bf4  body=17, c=0/0
//   SetObjectBasedVisibilityCulling                              @ 006b389c  body=55, c=0/3
//   SetPerformanceView                                           @ 006b3e20  body=38, c=0/2
//   SetPickedObjectsTargetPosition                               @ 006ab7c8  body=69, c=0/2
//   SetPosSoundManagerListenerAsObject                           @ 006bbeb4  body=43, c=0/3
//   SetProgressMaxDisabled                                       @ 0069a6a4  body=26, c=0/2
//   SetProgressPlayersPriority                                   @ 0069a66c  body=25, c=0/3
//   SetProgressPlayersThread                                     @ 0069a63c  body=25, c=0/3
//   SetProgressingPauseMode                                      @ 006acc90  body=23, c=0/2
//   SetSSAOEnable                                                @ 006afb6c  body=40, c=0/2
//   SetSeasonType                                                @ 006ac89c  body=103, c=0/3
//   SetSecond                                                    @ 006a91dc  body=40, c=0/3
//   SetSkyDomeActive                                             @ 00603528  body=51, c=0/2
//   SetSkyDomeVisible                                            @ 006034c4  body=51, c=0/2
//   SetTextureFilteringQuality                                   @ 006afbe0  body=116, c=0/5
//   SetTileIndex                                                 @ 006b1d50  body=52, c=0/3
//   SetTimeSpeedFactor                                           @ 006ac604  body=48, c=0/3
//   SetVSyncMode                                                 @ 006afd20  body=56, c=0/3
//   SetValueByIndex                                              @ 006c32a4  body=26, c=0/2
//   SetValueByName                                               @ 006c31a8  body=26, c=0/2
//   SetVarsCount                                                 @ 006c33d4  body=23, c=0/2
//   SetVisibilityCulling                                         @ 006b384c  body=55, c=0/3
//   SetYear                                                      @ 006a9060  body=40, c=0/3
//   SetupThrowBehaviourSpeed                                     @ 006de920  body=19, c=0/1
//   Sin                                                          @ 0060e324  body=24, c=0/1
//   SizeFile                                                     @ 0060fe60  body=63, c=0/0
//   SizeOfSerialTypes                                            @ 006c5790  body=60, c=0/3
//   Sleep                                                        @ 0040842c  body=6, c=6/0
//   Sleep                                                        @ 0040842c  body=6, c=6/0
//   Sleep                                                        @ 0040842c  body=6, c=6/0
//   SmoothTerrain                                                @ 006b30ec  body=50, c=0/3
//   Sqr                                                          @ 0060e30c  body=22, c=0/0
//   Sqrt                                                         @ 0060e2f4  body=21, c=0/0
//   StandPattern                                                 @ 006b28d8  body=88, c=0/4
//   StandPatternAdv                                              @ 006b2930  body=525, c=0/19
//   StandPatternWithAngle                                        @ 006b2878  body=94, c=0/4
//   StandPatternWithAngleAdv                                     @ 006b2b60  body=531, c=0/19
//   SubStr                                                       @ 0060dff4  body=25, c=0/1
//   SwitchApplication                                            @ 006ac320  body=56, c=0/3
//   SwitchTo                                                     @ 006c315c  body=23, c=0/2
//   Tan                                                          @ 0060e354  body=24, c=0/1
//   TimeLog                                                      @ 0060dc98  body=52, c=0/2
//   TimeLogReset                                                 @ 0060dd58  body=6, c=0/1
//   Trace                                                        @ 0060dbd0  body=7, c=0/0
//   TraceLineQuadTree                                            @ 006b7f88  body=133, c=0/5
//   TraceLineQuadTreeExt                                         @ 006b8010  body=202, c=0/5
//   Trunc                                                        @ 0060e1dc  body=15, c=0/1
//   UInt64ToStr                                                  @ 0060e110  body=48, c=0/2
//   UIntToStr                                                    @ 0060e0ac  body=49, c=0/2
//   UnloadAmbientThread                                          @ 006bcaf4  body=96, c=0/6
//   UnloadPatterns                                               @ 006b2814  body=46, c=0/2
//   UnlockUpdating                                               @ 006b3d2c  body=25, c=0/2
//   UnregisterGUIAllShortcuts                                    @ 006768f0  body=19, c=0/3
//   UnregisterGUIShortcut                                        @ 006768d4  body=28, c=0/3
//   ViewerBufferInvalidate                                       @ 006b3a68  body=62, c=0/2
//   ViewerBufferRender                                           @ 006b3a10  body=64, c=0/2
//   ViewerBufferUpdate                                           @ 006b3ac0  body=62, c=0/2
//   WindowsRegistryReadString                                    @ 00611234  body=25, c=0/1
//   WorldAddQuadTree                                             @ 006b7cb0  body=123, c=0/6
//   WriteBoolean                                                 @ 0060ff34  body=57, c=0/0
//   WriteBuffer                                                  @ 0060fffc  body=55, c=0/0
//   WriteByte                                                    @ 0060ffb8  body=57, c=0/0
//   WriteFloat                                                   @ 0060fef0  body=57, c=0/0
//   WriteInteger                                                 @ 0060feac  body=57, c=0/0
//   WriteString                                                  @ 0060ff78  body=52, c=0/1
//
// =============================================================== //

// --- ASAPCadencerCount  @006b3d24  body=6  c=0/1 ---
//   callees: FUN_0050a70c


/* DWS-native: function ASAPCadencerCount: Integer */

int __stdcall ASAPCadencerCount(void)

{
  int iVar1;
  
  iVar1 = FUN_0050a70c();
  return iVar1;
}


// --- Abs  @0060e224  body=21  c=0/0 ---


/* DWS-native: function Abs(const val: Float): Float */

float __stdcall Abs(float val)

{
  float in_EAX;
  
  return in_EAX;
}


// --- AddObjectToDestroyList  @006b4660  body=28  c=0/3 ---
//   callees: FUN_00828728, GetDMScriptRoot, GetSoundManager


/* DWS-native: procedure AddObjectToDestroyList(handle: Integer) */

void __stdcall AddObjectToDestroyList(int handle)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetSoundManager((undefined *)pDVar1->submanager);
  FUN_00828728(puVar2,handle);
  return;
}


// --- AddProcAddress  @00611844  body=114  c=0/4 ---
//   callees: GetDMScriptRoot, GetProcAddress, IsFunctionExists, _PChar_NullToEmpty


/* DWS-native: function AddProcAddress(handle: integer; const funcname, funcargsdesc: string):
   boolean */

bool __stdcall AddProcAddress(int handle,char *funcname,char *funcargsdesc)

{
  bool bVar1;
  FARPROC pFVar2;
  DMScriptRoot *pDVar3;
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
    in_stack_ffffffe0 = (char *)_PChar_NullToEmpty(funcname);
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
        pDVar3 = GetDMScriptRoot();
        iVar4 = (**(code **)(*(int *)pDVar3 + 0x30))(pDVar3,funcargsdesc,pFVar2);
        bVar1 = iVar4 != 0;
      }
    }
  }
  *in_FS_OFFSET = in_stack_ffffffe0;
  return bVar1;
}


// --- AmbientThreadListImportFile  @006bb36c  body=84  c=0/8 ---
//   callees: FUN_007102a4, FUN_008363f4, FUN_008986c0, FUN_008990cc, GetDMScriptRoot, _CollectionB_Count, _Collection_GetItemBounded, _TObject_Free


/* DWS-native: procedure AmbientThreadListImportFile(const afromfile: String) */

void __stdcall AmbientThreadListImportFile(char *afromfile)

{
  char cVar1;
  undefined *obj;
  int iVar2;
  undefined4 uVar3;
  DMScriptRoot *pDVar4;
  undefined4 uVar5;
  
  obj = (undefined *)FUN_008986c0(&PTR_FUN_00894eb4,1);
  cVar1 = FUN_008990cc(obj,afromfile);
  if (cVar1 != '\0') {
    iVar2 = _CollectionB_Count(obj);
    if (0 < iVar2) {
      uVar3 = _Collection_GetItemBounded(obj,0);
      pDVar4 = GetDMScriptRoot();
      uVar5 = FUN_007102a4(pDVar4->submanager);
      FUN_008363f4(uVar5,uVar3);
    }
  }
  _TObject_Free(obj);
  return;
}


// --- ApplicationInvalidate  @006b4688  body=87  c=0/5 ---
//   callees: FUN_0057d060, FUN_0057d10c, FUN_0057d1ec, GetDMScriptRoot, _TCadencer_Progress


/* DWS-native: function ApplicationInvalidate(const framespersecond: Float): Boolean */

bool __stdcall ApplicationInvalidate(float framespersecond)

{
  DMScriptRoot *pDVar1;
  float10 in_ST0;
  
  pDVar1 = GetDMScriptRoot();
  FUN_0057d10c(*(undefined4 *)&pDVar1->submanager->field_0x54);
  if ((float10)framespersecond <= in_ST0) {
    pDVar1 = GetDMScriptRoot();
    FUN_0057d1ec(*(undefined4 *)&pDVar1->submanager->field_0x54,0);
  }
  else {
    pDVar1 = GetDMScriptRoot();
    _TCadencer_Progress(pDVar1->submanager->cadencer);
    pDVar1 = GetDMScriptRoot();
    FUN_0057d060(*(undefined4 *)&pDVar1->submanager->field_0x54);
  }
  return (float10)framespersecond > in_ST0;
}


// --- ApplicationProcessMessages  @006b46e0  body=14  c=0/2 ---
//   callees: FUN_00718044, GetDMScriptRoot


/* DWS-native: procedure ApplicationProcessMessages */

void __stdcall ApplicationProcessMessages(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_00718044(pDVar1->submanager);
  return;
}


// --- ArcCos  @0060e384  body=24  c=0/1 ---
//   callees: FUN_004a67b8


/* DWS-native: function ArcCos(const val: Float): Float */

float __stdcall ArcCos(float val)

{
  float fVar1;
  
  fVar1 = (float)FUN_004a67b8();
  return fVar1;
}


// --- ArcSin  @0060e36c  body=24  c=0/1 ---
//   callees: FUN_004a6810


/* DWS-native: function ArcSin(const val: Float): Float */

float __stdcall ArcSin(float val)

{
  float fVar1;
  
  fVar1 = (float)FUN_004a6810();
  return fVar1;
}


// --- ArcTan  @0060e39c  body=23  c=0/0 ---


/* DWS-native: function ArcTan(const val: Float): Float */

float __stdcall ArcTan(float val)

{
  float in_EAX;
  
  fpatan((float10)val,(float10)1);
  return in_EAX;
}


// --- ArgumentsToSerialTypes  @006c5710  body=40  c=0/3 ---
//   callees: FUN_0070be60, GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: procedure ArgumentsToSerialTypes(const smhnd: Integer) */

void __stdcall ArgumentsToSerialTypes(int smhnd)

{
  DMScriptRoot *pDVar1;
  TStateMachine *pTVar2;
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidateStateMachineHandle((undefined *)pDVar1,smhnd);
  if (pTVar2 != (TStateMachine *)0x0) {
    pDVar1 = GetDMScriptRoot();
    FUN_0070be60(pDVar1,pTVar2);
  }
  return;
}


// --- AssignTrackPointFromParent  @00651534  body=29  c=0/3 ---
//   callees: FUN_007cf89c, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure AssignTrackPointFromParent(const gohandle: Integer) */

void __stdcall AssignTrackPointFromParent(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_007cf89c();
  }
  return;
}


// --- Assigned  @006c4650  body=14  c=0/0 ---


/* DWS-native: function Assigned(const p: Pointer): Boolean */

bool __stdcall Assigned(undefined *p)

{
  return p != (undefined *)0x0;
}


// --- AttachGUIElementToElement  @006749f8  body=61  c=0/2 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: procedure AttachGUIElementToElement(aindex: Integer; aattachto: Integer) */

void __stdcall AttachGUIElementToElement(int aindex,int aattachto)

{
  DMScriptRoot *pDVar1;
  int *piVar2;
  int iVar3;
  
  pDVar1 = GetDMScriptRoot();
  piVar2 = (int *)GetCollectionItemByIndex(pDVar1,aindex);
  pDVar1 = GetDMScriptRoot();
  iVar3 = GetCollectionItemByIndex(pDVar1,aattachto);
  if ((piVar2 != (int *)0x0) && (iVar3 != 0)) {
    (**(code **)(*piVar2 + 0x84))(piVar2,iVar3);
  }
  return;
}


// --- AutoScanAIRegionEvadePortal  @006a9744  body=1405  c=0/12 ---
//   callees: FUN_00406d50, FUN_00406e7c, FUN_006a9360, FUN_006a94e0, FUN_006a9644, FUN_006a96bc, FUN_00767ea4, FUN_00768dec, ... +4 more


/* DWS-native: function AutoScanAIRegionEvadePortal(const sonnotify: String): Integer */

int __stdcall AutoScanAIRegionEvadePortal(char *sonnotify)

{
  bool bVar1;
  undefined1 *puVar2;
  DMScriptRoot *pDVar3;
  undefined *puVar4;
  int iVar5;
  int iVar6;
  int iVar7;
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
    pDVar3 = GetDMScriptRoot();
    local_1c = *(int *)(pDVar3->submanager->path_pool_holder + 4);
    pDVar3 = GetDMScriptRoot();
    local_8 = *(undefined4 *)(*(int *)(pDVar3->submanager->path_pool_holder + 4) + 0x54);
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
      iVar6 = *(int *)(local_1c + 4);
      local_24 = *(int *)(local_1c + 8);
      if (iVar6 < local_24) {
        local_24 = iVar6;
        if (iVar6 < 0) {
          local_24 = iVar6 + 3;
        }
      }
      else if (local_24 < 0) {
        local_24 = local_24 + 3;
      }
      local_24 = local_24 >> 2;
      bVar1 = false;
      iVar6 = 0;
      while ((iVar6 < local_24 && (iVar5 = iVar6, !bVar1))) {
        while ((iVar5 < local_24 && (!bVar1))) {
          if (*(byte *)(*(int *)(local_14 + iVar6 * 4) + iVar5) == local_20) {
            bVar1 = true;
            local_2c = iVar5;
            local_28 = iVar6;
          }
          else if (*(byte *)(*(int *)(local_14 + iVar5 * 4) + iVar6) == local_20) {
            bVar1 = true;
            local_2c = iVar6;
            local_28 = iVar5;
          }
          iVar5 = iVar5 + 1;
        }
        iVar6 = iVar6 + 1;
      }
      FUN_007d93cc(local_1c,local_28 * 2,local_2c * 2,local_38);
      if ((bVar1) && (iVar6 = FUN_006a9360(local_38), iVar6 == 0)) {
        local_18 = local_18 + 1;
        GetDMScriptRoot();
        puVar4 = GetAIRegionManager();
        iVar6 = FUN_00768dec(*(undefined4 *)(puVar4 + 0x34));
        _System_LStrAsg((char **)(iVar6 + 0xc),"@EvadePortal.Left.Top");
        _System_LStrAsg((char **)(iVar6 + 0x60),sonnotify);
        FUN_00767ea4(iVar6);
        *(undefined1 *)(iVar6 + 0x44) = 0;
        *(undefined1 *)(iVar6 + 0x6d) = 1;
        *(undefined1 *)(iVar6 + 0x10) = 1;
      }
      bVar1 = false;
      iVar6 = 0;
      while ((iVar6 < local_24 && (iVar5 = iVar6, !bVar1))) {
        while ((iVar5 < local_24 && (!bVar1))) {
          iVar7 = (local_10 + -1) - iVar5;
          if (*(byte *)(*(int *)(local_14 + iVar6 * 4) + iVar7) == local_20) {
            bVar1 = true;
            local_2c = iVar7;
            local_28 = iVar6;
          }
          else {
            iVar7 = (local_10 + -1) - iVar6;
            if (*(byte *)(*(int *)(local_14 + iVar5 * 4) + iVar7) == local_20) {
              bVar1 = true;
              local_2c = iVar7;
              local_28 = iVar5;
            }
          }
          iVar5 = iVar5 + 1;
        }
        iVar6 = iVar6 + 1;
      }
      FUN_007d93cc(local_1c,local_28 * 2,local_2c * 2,local_38);
      if ((bVar1) && (iVar6 = FUN_006a9360(local_38), iVar6 == 0)) {
        local_18 = local_18 + 1;
        GetDMScriptRoot();
        puVar4 = GetAIRegionManager();
        iVar6 = FUN_00768dec(*(undefined4 *)(puVar4 + 0x34));
        _System_LStrAsg((char **)(iVar6 + 0xc),"@EvadePortal.Right.Top");
        _System_LStrAsg((char **)(iVar6 + 0x60),sonnotify);
        FUN_00767ea4(iVar6);
        *(undefined1 *)(iVar6 + 0x44) = 0;
        *(undefined1 *)(iVar6 + 0x6d) = 1;
        *(undefined1 *)(iVar6 + 0x10) = 1;
      }
      bVar1 = false;
      iVar6 = 0;
      while ((iVar6 < local_24 && (iVar5 = iVar6, !bVar1))) {
        while ((iVar5 < local_24 && (!bVar1))) {
          iVar7 = (local_c + -1) - iVar6;
          if (*(byte *)(*(int *)(local_14 + iVar7 * 4) + iVar5) == local_20) {
            bVar1 = true;
            local_2c = iVar5;
            local_28 = iVar7;
          }
          else {
            iVar7 = (local_c + -1) - iVar5;
            if (*(byte *)(*(int *)(local_14 + iVar7 * 4) + iVar6) == local_20) {
              bVar1 = true;
              local_2c = iVar6;
              local_28 = iVar7;
            }
          }
          iVar5 = iVar5 + 1;
        }
        iVar6 = iVar6 + 1;
      }
      FUN_007d93cc(local_1c,local_28 * 2,local_2c * 2,local_38);
      if ((bVar1) && (iVar6 = FUN_006a9360(local_38), iVar6 == 0)) {
        local_18 = local_18 + 1;
        GetDMScriptRoot();
        puVar4 = GetAIRegionManager();
        iVar6 = FUN_00768dec(*(undefined4 *)(puVar4 + 0x34));
        _System_LStrAsg((char **)(iVar6 + 0xc),"@EvadePortal.Left.Bottom");
        _System_LStrAsg((char **)(iVar6 + 0x60),sonnotify);
        FUN_00767ea4(iVar6);
        *(undefined1 *)(iVar6 + 0x44) = 0;
        *(undefined1 *)(iVar6 + 0x6d) = 1;
        *(undefined1 *)(iVar6 + 0x10) = 1;
      }
      bVar1 = false;
      iVar6 = 0;
      while ((iVar6 < local_24 && (iVar5 = iVar6, !bVar1))) {
        while ((iVar5 < local_24 && (!bVar1))) {
          if (*(byte *)(*(int *)(local_14 + ((local_c + -1) - iVar6) * 4) +
                       ((local_10 + -1) - iVar5)) == local_20) {
            bVar1 = true;
            local_28 = (int)*(uint *)(local_1c + 8) >> 1;
            if (local_28 < 0) {
              local_28 = local_28 + (uint)((*(uint *)(local_1c + 8) & 1) != 0);
            }
            local_28 = local_28 - iVar6;
            local_2c = (int)*(uint *)(local_1c + 4) >> 1;
            if (local_2c < 0) {
              local_2c = local_2c + (uint)((*(uint *)(local_1c + 4) & 1) != 0);
            }
            local_2c = local_2c - iVar5;
          }
          else if (*(byte *)(*(int *)(local_14 + ((local_c + -1) - iVar5) * 4) +
                            ((local_10 + -1) - iVar6)) == local_20) {
            bVar1 = true;
            local_28 = (local_c + -1) - iVar5;
            local_2c = (local_10 + -1) - iVar6;
          }
          iVar5 = iVar5 + 1;
        }
        iVar6 = iVar6 + 1;
      }
      FUN_007d93cc(local_1c,local_28 * 2,local_2c * 2,local_38);
      if ((bVar1) && (iVar6 = FUN_006a9360(local_38), iVar6 == 0)) {
        local_18 = local_18 + 1;
        FUN_007d93cc(local_1c,local_28 * 2,local_2c * 2,local_38);
        GetDMScriptRoot();
        puVar4 = GetAIRegionManager();
        iVar6 = FUN_00768dec(*(undefined4 *)(puVar4 + 0x34));
        _System_LStrAsg((char **)(iVar6 + 0xc),"@EvadePortal.Right.Bottom");
        _System_LStrAsg((char **)(iVar6 + 0x60),sonnotify);
        FUN_00767ea4(iVar6);
        *(undefined1 *)(iVar6 + 0x44) = 0;
        *(undefined1 *)(iVar6 + 0x6d) = 1;
        *(undefined1 *)(iVar6 + 0x10) = 1;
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
  iVar6 = FUN_00406e7c(&local_14,&DAT_006a933c,puVar2);
  return iVar6;
}


// --- BeginPlayingCurrentScenario  @006acb8c  body=60  c=0/4 ---
//   callees: FUN_007a4a74, FUN_007a4b94, GetDMScriptRoot, GetPlayersCollection


/* DWS-native: procedure BeginPlayingCurrentScenario() */

void __stdcall BeginPlayingCurrentScenario(void)

{
  TGameSubManager *pTVar1;
  undefined *puVar2;
  int iVar3;
  
  pTVar1 = (TGameSubManager *)GetDMScriptRoot();
  puVar2 = GetPlayersCollection(pTVar1);
  if (puVar2 != (undefined *)0x0) {
    pTVar1 = (TGameSubManager *)GetDMScriptRoot();
    puVar2 = GetPlayersCollection(pTVar1);
    iVar3 = FUN_007a4b94(*(undefined4 *)(puVar2 + 0x44));
    if (iVar3 != 0) {
      pTVar1 = (TGameSubManager *)GetDMScriptRoot();
      puVar2 = GetPlayersCollection(pTVar1);
      FUN_007a4b94(*(undefined4 *)(puVar2 + 0x44));
      FUN_007a4a74();
    }
  }
  return;
}


// --- BoolToStr  @0060e154  body=20  c=0/1 ---
//   callees: FUN_0040cbfc


/* DWS-native: function BoolToStr(val: Boolean): String */

char * __stdcall BoolToStr(bool val)

{
  char *pcVar1;
  undefined3 in_stack_00000005;
  undefined1 in_stack_00000008;
  
  pcVar1 = (char *)FUN_0040cbfc(in_stack_00000008,1,_val);
  return pcVar1;
}


// --- BreakConnectionsByTrackNodes  @0068a880  body=37  c=0/3 ---
//   callees: FUN_007e4ff8, FUN_007e5fa8, GetDMScriptRoot


/* DWS-native: procedure BreakConnectionsByTrackNodes(dist: Float) */

void __stdcall BreakConnectionsByTrackNodes(float dist)

{
  DMScriptRoot *pDVar1;
  undefined4 extraout_ECX;
  undefined4 extraout_EDX;
  
  pDVar1 = GetDMScriptRoot();
  FUN_007e5fa8(*(undefined4 *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x5c),
               extraout_EDX,extraout_ECX,dist);
  FUN_007e4ff8();
  return;
}


// --- BreakWallByGOHandle  @006b23ec  body=106  c=0/5 ---
//   callees: FUN_00747a50, GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrClr, _TGameObject_GetCustomName


/* DWS-native: procedure BreakWallByGOHandle(const gohandle: Integer) */

void __stdcall BreakWallByGOHandle(int gohandle)

{
  char *pcVar1;
  DMScriptRoot *pDVar2;
  TGameObject *pTVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *puStack_10;
  char *local_8;
  
  puStack_10 = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_14 = &LAB_006b2456;
  uStack_18 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_18;
  pDVar2 = GetDMScriptRoot();
  if (pDVar2->submanager != (TGameSubManager *)0x0) {
    pDVar2 = GetDMScriptRoot();
    pTVar3 = ValidateGameObjectHandle((undefined *)pDVar2,gohandle);
    if (pTVar3 != (TGameObject *)0x0) {
      _TGameObject_GetCustomName(pTVar3,&local_8);
      pcVar1 = local_8;
      pDVar2 = GetDMScriptRoot();
      FUN_00747a50(*(undefined4 *)&pDVar2->submanager->field_0x168,pcVar1);
    }
  }
  *in_FS_OFFSET = uStack_18;
  puStack_10 = &LAB_006b245d;
  puStack_14 = (undefined1 *)0x6b2455;
  _System_LStrClr(&local_8);
  return;
}


// --- CalcGroupUnitsMinMaxDistanceByHandle  @006657a0  body=256  c=0/4 ---
//   callees: FUN_007b1d58, GetDMScriptRoot, ResolveTaggedHandle, _Group_GetCount


/* DWS-native: procedure CalcGroupUnitsMinMaxDistanceByHandle(grhandle: Integer; var amin, amax:
   Float) */

void __stdcall CalcGroupUnitsMinMaxDistanceByHandle(int grhandle,float *amin,float amax)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  int iVar3;
  undefined4 uVar4;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    *amin = 0.0;
    *(undefined4 *)amax = 0;
  }
  else {
    iVar2 = _Group_GetCount(puVar1);
    iVar2 = iVar2 + -1;
    if (-1 < iVar2) {
      do {
        iVar3 = FUN_007b1d58(puVar1,iVar2);
        iVar3 = *(int *)(iVar3 + 0xcc);
        if ((*(int *)(puVar1 + 0x188) == 0) ||
           (*(float *)(iVar3 + 0xf8) < *(float *)(*(int *)(*(int *)(puVar1 + 0x188) + 0xcc) + 0xf8))
           ) {
          uVar4 = FUN_007b1d58(puVar1,iVar2);
          *(undefined4 *)(puVar1 + 0x188) = uVar4;
        }
        if ((*(int *)(puVar1 + 0x18c) == 0) ||
           (*(float *)(*(int *)(*(int *)(puVar1 + 0x18c) + 0xcc) + 0xf8) < *(float *)(iVar3 + 0xf8))
           ) {
          uVar4 = FUN_007b1d58(puVar1,iVar2);
          *(undefined4 *)(puVar1 + 0x18c) = uVar4;
        }
        iVar2 = iVar2 + -1;
      } while (iVar2 != -1);
    }
    if (*(int *)(puVar1 + 0x188) == 0) {
      *amin = 0.0;
    }
    else {
      *amin = *(float *)(*(int *)(*(int *)(puVar1 + 0x188) + 0xcc) + 0xf8);
    }
    if (*(int *)(puVar1 + 0x18c) == 0) {
      *(undefined4 *)amax = 0;
    }
    else {
      *(undefined4 *)amax = *(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x18c) + 0xcc) + 0xf8);
    }
  }
  return;
}


// --- CalcThrowBehaviourDirection  @006de8c0  body=75  c=0/1 ---
//   callees: FUN_0062404c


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


// --- CanSupportOldDpiAwareness  @006116e4  body=15  c=0/1 ---
//   callees: FUN_00607e5c


/* DWS-native: function CanSupportOldDpiAwareness(autoenable: boolean): boolean */

bool __stdcall CanSupportOldDpiAwareness(bool autoenable)

{
  bool bVar1;
  
  bVar1 = (bool)FUN_00607e5c(autoenable);
  return bVar1;
}


// --- CanSupportPerMonitorDpi  @006116d4  body=15  c=0/1 ---
//   callees: FUN_00607e30


/* DWS-native: function CanSupportPerMonitorDpi(autoenable: boolean): boolean */

bool __stdcall CanSupportPerMonitorDpi(bool autoenable)

{
  bool bVar1;
  
  bVar1 = (bool)FUN_00607e30(autoenable);
  return bVar1;
}


// --- Ceil  @0060e1fc  body=15  c=0/1 ---
//   callees: FUN_004a6a6c


/* DWS-native: function Ceil(const val: Float): Integer */

int __stdcall Ceil(float val)

{
  int iVar1;
  
  iVar1 = FUN_004a6a6c();
  return iVar1;
}


// --- Chr  @0060e080  body=10  c=0/0 ---


/* DWS-native: function Chr(const val: Byte): Char */

int __stdcall Chr(byte val)

{
  undefined4 in_EAX;
  
  return CONCAT31((int3)((uint)in_EAX >> 8),val);
}


// --- Clamp  @0060e3b4  body=30  c=0/1 ---
//   callees: FUN_004a6e64


/* DWS-native: function Clamp(const val, min, max: Float): Float */

float __stdcall Clamp(float val,float min,float max)

{
  float fVar1;
  
  fVar1 = (float)FUN_004a6e64();
  return fVar1;
}


// --- ClampInt  @0060e3d4  body=21  c=0/1 ---
//   callees: FUN_004a6e54


/* DWS-native: function ClampInt(const val, min, max: Integer): Integer */

int __stdcall ClampInt(int val,int min,int max)

{
  int iVar1;
  
  iVar1 = FUN_004a6e54(val,min,max);
  return iVar1;
}


// --- CleanRecordManager  @006aee68  body=17  c=0/2 ---
//   callees: FUN_00735bf0, GetDMScriptRoot


/* DWS-native: procedure CleanRecordManager */

void __stdcall CleanRecordManager(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_00735bf0(pDVar1->submanager->record_manager);
  return;
}


// --- CleanSerialTypes  @006c5704  body=11  c=0/2 ---
//   callees: FUN_0070aea0, GetDMScriptRoot


/* DWS-native: procedure CleanSerialTypes */

void __stdcall CleanSerialTypes(void)

{
  GetDMScriptRoot();
  FUN_0070aea0();
  return;
}


// --- ClearEditManagerPickedObjects  @006a9204  body=34  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure ClearEditManagerPickedObjects() */

void __stdcall ClearEditManagerPickedObjects(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    (**(code **)(**(int **)(*(int *)&pDVar1->submanager->field_0x64 + 0x164) + 0xc))();
  }
  return;
}


// --- ClearFriendPlayersByHandle  @006982d0  body=29  c=0/3 ---
//   callees: FUN_0078eb38, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: procedure ClearFriendPlayersByHandle(plhandle: Integer) */

void __stdcall ClearFriendPlayersByHandle(int plhandle)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 != (TPlayer *)0x0) {
    FUN_0078eb38();
  }
  return;
}


// --- ClearVariables  @006c39b8  body=17  c=0/2 ---
//   callees: FUN_00865314, GetDMScriptRoot


/* DWS-native: procedure ClearVariables() */

void __stdcall ClearVariables(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_00865314(*(undefined4 *)(pDVar1->exec_context + 0x18));
  return;
}


// --- CloseQuery  @006ac310  body=16  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure CloseQuery() */

void __stdcall CloseQuery(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  pDVar1->submanager->field_0xf0 = 1;
  return;
}


// --- ConnectTrackNodesByHandle  @0068a7bc  body=82  c=0/4 ---
//   callees: FUN_007063ac, FUN_007e5c58, FUN_007e5fa8, GetDMScriptRoot


/* DWS-native: procedure ConnectTrackNodesByHandle(const tnhandle1, tnhandle2 : Integer) */

void __stdcall ConnectTrackNodesByHandle(int tnhandle1,int tnhandle2)

{
  DMScriptRoot *pDVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  pDVar1 = GetDMScriptRoot();
  uVar2 = FUN_007e5fa8(*(undefined4 *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x5c));
  pDVar1 = GetDMScriptRoot();
  iVar3 = FUN_007063ac(pDVar1,tnhandle1);
  pDVar1 = GetDMScriptRoot();
  iVar4 = FUN_007063ac(pDVar1,tnhandle2);
  if ((iVar3 != 0) && (iVar4 != 0)) {
    FUN_007e5c58(uVar2,iVar3,iVar4);
  }
  return;
}


// --- ConsoleClear  @00705b68  body=92  c=0/6 ---
//   callees: FUN_00403e68, FUN_00405adc, GetConsoleScreenBufferInfo, GetStdHandle, SetConsoleCursorPosition, _System_LStrClr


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
  _System_LStrClr((char **)&DAT_00905138);
  return;
}


// --- ConsoleRead  @00705af8  body=36  c=0/2 ---
//   callees: FUN_00403b84, FUN_004056c8


/* DWS-native: function ConsoleRead: String */

char * __stdcall ConsoleRead(void)

{
  char *pcVar1;
  undefined4 *in_stack_00000004;
  
  FUN_00403b84(PTR_DAT_008fc540,in_stack_00000004);
  pcVar1 = (char *)FUN_004056c8(&DAT_00905138,*in_stack_00000004);
  return pcVar1;
}


// --- ConsoleReadln  @00705b1c  body=62  c=0/3 ---
//   callees: FUN_00403b84, FUN_00403bf0, FUN_00405780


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


// --- ConsoleWrite  @00705a24  body=78  c=0/5 ---
//   callees: FUN_0040383c, FUN_004056c8, FUN_00405adc, _System_LStrAddRef, _System_LStrClr


/* DWS-native: procedure ConsoleWrite(val: String) */

void __stdcall ConsoleWrite(char *val)

{
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_10;
  undefined1 *puStack_c;
  undefined1 *puStack_8;
  
  puStack_8 = (undefined1 *)0x705a2f;
  _System_LStrAddRef(val);
  puStack_c = &LAB_00705a72;
  uStack_10 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_10;
  puStack_8 = &stack0xfffffffc;
  FUN_00405adc(PTR_DAT_008fbf68,val);
  FUN_0040383c();
  FUN_004056c8(&DAT_00905138,val);
  *in_FS_OFFSET = uStack_10;
  puStack_8 = &LAB_00705a79;
  puStack_c = (undefined1 *)0x705a71;
  _System_LStrClr(&val);
  return;
}


// --- ConsoleWriteToFile  @00705bc4  body=67  c=0/3 ---
//   callees: FUN_0089a704, _System_LStrAddRef, _System_LStrClr


/* DWS-native: procedure ConsoleWriteToFile(filename: String) */

void __stdcall ConsoleWriteToFile(char *filename)

{
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_10;
  undefined1 *puStack_c;
  undefined1 *puStack_8;
  
  puStack_8 = (undefined1 *)0x705bcf;
  _System_LStrAddRef(filename);
  puStack_c = &LAB_00705c07;
  uStack_10 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_10;
  if (filename != (char *)0x0) {
    puStack_8 = &stack0xfffffffc;
    FUN_0089a704(filename,DAT_00905138);
  }
  *in_FS_OFFSET = uStack_10;
  puStack_8 = &LAB_00705c0e;
  puStack_c = (undefined1 *)0x705c06;
  _System_LStrClr(&filename);
  return;
}


// --- ConsoleWriteln  @00705a80  body=94  c=0/5 ---
//   callees: FUN_00403e68, FUN_00405780, FUN_00405adc, _System_LStrAddRef, _System_LStrClr


/* DWS-native: procedure ConsoleWriteln(val: String) */

void __stdcall ConsoleWriteln(char *val)

{
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_10;
  undefined1 *puStack_c;
  undefined1 *puStack_8;
  
  puStack_8 = (undefined1 *)0x705a8b;
  _System_LStrAddRef(val);
  puStack_c = &LAB_00705ade;
  uStack_10 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_10;
  puStack_8 = &stack0xfffffffc;
  FUN_00405adc(PTR_DAT_008fbf68,val);
  FUN_00403e68();
  FUN_00405780(&DAT_00905138,3);
  *in_FS_OFFSET = &DAT_00705af4;
  _System_LStrClr(&val);
  return;
}


// --- ConstructorTypeBase  @006c54b8  body=23  c=0/2 ---
//   callees: FUN_0070d704, GetDMScriptRoot


/* DWS-native: procedure ConstructorTypeBase(const typ, addr: Pointer) */

void __stdcall ConstructorTypeBase(undefined *typ,undefined *addr)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_0070d704(pDVar1,typ,addr);
  return;
}


// --- CopyFileStream  @0060faa0  body=144  c=0/5 ---
//   callees: FUN_00427f00, FUN_0042817c, FUN_004a17e8, _System_LStrArrayClr, _TObject_Free


/* DWS-native: procedure CopyFileStream(const srcfilename, dstfilename: String) */

void __stdcall CopyFileStream(char *srcfilename,char *dstfilename)

{
  undefined4 *obj;
  undefined *obj_00;
  undefined4 in_ECX;
  undefined4 *in_FS_OFFSET;
  undefined4 uVar1;
  undefined1 *puStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  char *local_c;
  undefined4 local_8;
  
  puStack_18 = &stack0xfffffffc;
  local_8 = 0;
  local_c = (char *)0x0;
  puStack_1c = &LAB_0060fb30;
  puStack_20 = (undefined1 *)*in_FS_OFFSET;
  *in_FS_OFFSET = &puStack_20;
  uVar1 = 0;
  FUN_004a17e8(srcfilename,&local_8,in_ECX,0);
  obj = (undefined4 *)FUN_0042817c(&PTR_LAB_00422c58,1,local_8,uVar1);
  uVar1 = 0xffff;
  FUN_004a17e8(dstfilename,&local_c);
  obj_00 = (undefined *)FUN_0042817c(&PTR_LAB_00422c58,1,local_c,uVar1);
  uVar1 = (**(code **)*obj)();
  FUN_00427f00(obj_00,obj);
  _TObject_Free((undefined *)obj);
  _TObject_Free(obj_00);
  *in_FS_OFFSET = uVar1;
  puStack_20 = &LAB_0060fb37;
  _System_LStrArrayClr(&local_c,2);
  return;
}


// --- Cos  @0060e33c  body=24  c=0/1 ---
//   callees: FUN_00403404


/* DWS-native: function Cos(const val: Float): Float */

float __stdcall Cos(float val)

{
  float fVar1;
  
  fVar1 = (float)FUN_00403404();
  return fVar1;
}


// --- CreateFunction  @006118c4  body=78  c=0/2 ---
//   callees: GetDMScriptRoot, IsFunctionExists


/* DWS-native: function CreateFunction(const funcargsdesc: string; const addr: pointer): boolean */

bool __stdcall CreateFunction(char *funcargsdesc,undefined *addr)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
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
    pDVar2 = GetDMScriptRoot();
    iVar3 = (**(code **)(*(int *)pDVar2 + 0x30))(pDVar2,funcargsdesc,addr);
    bVar1 = iVar3 != 0;
  }
  *in_FS_OFFSET = pcVar4;
  return bVar1;
}


// --- CreateGroup  @00660c88  body=80  c=0/6 ---
//   callees: FUN_0078ee04, GetDMScriptRoot, GetPlayersCollection, _GroupStruct_GetHandle, _PlayersCollection_FindByName, _System_LStrAsg


/* DWS-native: function CreateGroup(const playername: String; const groupname: String): Integer */

int __stdcall CreateGroup(char *playername,char *groupname)

{
  TGameSubManager *pTVar1;
  undefined *puVar2;
  int iVar3;
  int iVar4;
  
  iVar4 = 0;
  pTVar1 = (TGameSubManager *)GetDMScriptRoot();
  puVar2 = GetPlayersCollection(pTVar1);
  if (puVar2 == (undefined *)0x0) {
    iVar3 = 0;
  }
  else {
    pTVar1 = (TGameSubManager *)GetDMScriptRoot();
    puVar2 = GetPlayersCollection(pTVar1);
    iVar3 = _PlayersCollection_FindByName(puVar2,playername);
  }
  if (iVar3 != 0) {
    iVar4 = FUN_0078ee04();
    _System_LStrAsg((char **)(iVar4 + 0xc),groupname);
    iVar4 = _GroupStruct_GetHandle(iVar4);
  }
  return iVar4;
}


// --- CreatePlayer  @00694a88  body=87  c=0/8 ---
//   callees: FUN_00572df0, FUN_00710068, FUN_0078e320, FUN_0078e444, FUN_0078fe38, FUN_00846de4, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function CreatePlayer(const playername, racename, controlmode: String): Integer */

int __stdcall CreatePlayer(char *playername,char *racename,char *controlmode)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined4 uVar3;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0078fe38(pDVar1->submanager->players_collection);
  pDVar1 = GetDMScriptRoot();
  uVar3 = FUN_00710068(pDVar1->submanager);
  uVar3 = FUN_00572df0(uVar3,racename);
  FUN_0078e320(iVar2,uVar3);
  _System_LStrAsg((char **)(iVar2 + 0xc),playername);
  uVar3 = FUN_00846de4(controlmode);
  FUN_0078e444(iVar2,uVar3);
  return iVar2;
}


// --- CreatePoolGameObjectHandle  @00654e0c  body=247  c=0/15 ---
//   callees: FUN_00572df0, FUN_00710068, FUN_0078e320, FUN_0078e444, FUN_0078ec3c, FUN_0078fe38, FUN_007b1d58, FUN_007b1dd0, ... +7 more


/* DWS-native: function CreatePoolGameObjectHandle(const racename: String; const basename: String;
   positionx: Float; positiony: Float; positionz: Float): Integer */

int __stdcall
CreatePoolGameObjectHandle
          (char *racename,char *basename,float positionx,float positiony,float positionz)

{
  TGameSubManager *submanager;
  undefined *puVar1;
  int iVar2;
  DMScriptRoot *pDVar3;
  undefined4 uVar4;
  int iVar5;
  int iVar6;
  float local_10;
  float local_c;
  float local_8;
  
  submanager = (TGameSubManager *)GetDMScriptRoot();
  puVar1 = GetPlayersCollection(submanager);
  iVar2 = _PlayersCollection_FindByName(puVar1,"@pool");
  if (iVar2 == 0) {
    pDVar3 = GetDMScriptRoot();
    iVar2 = FUN_0078fe38(pDVar3->submanager->players_collection);
    pDVar3 = GetDMScriptRoot();
    uVar4 = FUN_00710068(pDVar3->submanager);
    uVar4 = FUN_00572df0(uVar4,&DAT_00654f1c);
    FUN_0078e320(iVar2,uVar4);
    _System_LStrAsg((char **)(iVar2 + 0xc),"@pool");
    FUN_0078e444(iVar2,2);
    *(undefined1 *)(iVar2 + 0x44) = 1;
    *(undefined1 *)(iVar2 + 0x7c) = 1;
  }
  iVar5 = FUN_007c0104(*(undefined4 *)(iVar2 + 0x30),basename);
  local_10 = positionx;
  local_c = positiony;
  local_8 = positionz;
  if ((iVar5 != 0) && (iVar6 = _Group_GetCount(iVar5), 0 < iVar6)) {
    iVar2 = _Group_GetCount(iVar5);
    iVar2 = FUN_007b1d58(iVar5,iVar2 + -1);
    FUN_007b1dd0(iVar5,iVar2);
    FUN_00890d00(*(undefined4 *)(iVar2 + 0x44),&local_10);
    return iVar2;
  }
  iVar2 = FUN_0078ec3c(iVar2,racename,basename,0,0,0,0,0,0,0,&local_10);
  return iVar2;
}


// --- CreateSnapShot  @0067afcc  body=514  c=0/16 ---
//   callees: FUN_004055e8, FUN_00405780, FUN_0040d0a4, FUN_0040f008, FUN_0040fc98, FUN_004c322c, FUN_004c3618, FUN_004d15b8, ... +8 more


/* DWS-native: procedure CreateSnapShot(ashowgui: Boolean) */

void __stdcall CreateSnapShot(bool ashowgui)

{
  undefined1 uVar1;
  undefined1 *puVar2;
  char cVar3;
  char cVar4;
  DMScriptRoot *pDVar5;
  undefined *puVar6;
  int *piVar7;
  undefined4 uVar8;
  undefined4 *in_FS_OFFSET;
  char *local_30;
  undefined4 local_2c;
  undefined1 *local_28;
  undefined1 *local_24;
  undefined4 local_20;
  char *local_1c;
  undefined1 *local_18;
  int local_10;
  char *local_c;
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
  pDVar5 = GetDMScriptRoot();
  local_24 = (undefined1 *)0x67aff8;
  puVar6 = GetGUIRoot((undefined *)pDVar5->submanager);
  uVar1 = puVar6[100];
  local_8 = (int *)0x0;
  local_28 = &LAB_0067b1ce;
  local_2c = *in_FS_OFFSET;
  *in_FS_OFFSET = &local_2c;
  local_30 = (char *)0x67b016;
  local_24 = &stack0xfffffffc;
  pDVar5 = GetDMScriptRoot();
  local_30 = (char *)0x67b01e;
  piVar7 = (int *)GetGUIRoot((undefined *)pDVar5->submanager);
  local_30 = (char *)0x67b026;
  (**(code **)(*piVar7 + 0x38))(piVar7,ashowgui);
  local_30 = (char *)0x67b02b;
  pDVar5 = GetDMScriptRoot();
  local_30 = (char *)0x67b036;
  uVar8 = FUN_0057c968(*(undefined4 *)&pDVar5->submanager->field_0x54);
  local_30 = (char *)0x67b03d;
  FUN_004d24d8(uVar8,0);
  local_30 = (char *)0x67b042;
  pDVar5 = GetDMScriptRoot();
  local_30 = (char *)0x67b04d;
  FUN_0057c968(*(undefined4 *)&pDVar5->submanager->field_0x54);
  local_30 = (char *)0x67b052;
  local_8 = (int *)FUN_004d15b8();
  local_30 = (char *)0x67b05a;
  pDVar5 = GetDMScriptRoot();
  if (pDVar5->submanager->field_0x1a5 == '\0') {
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
  FUN_0040f008();
  FUN_0040fc98("hh.nn.ss",&local_24);
  puVar2 = local_24;
  FUN_00405780(&local_10,3);
  _System_LStrConcat(&local_28,local_10,&DAT_0067b284);
  cVar3 = FUN_004c3618(local_28);
  if (cVar3 == '\0') {
    _System_LStrConcat(&local_c,local_10,&DAT_0067b284);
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
  _System_LStrAsg((char **)&DAT_008fa3b0,local_c);
  *in_FS_OFFSET = puVar2;
  pDVar5 = GetDMScriptRoot();
  piVar7 = (int *)GetGUIRoot((undefined *)pDVar5->submanager);
  (**(code **)(*piVar7 + 0x38))(piVar7,uVar1);
  _TObject_Free((undefined *)local_8);
  return;
}


// --- CreateSnapShotExt  @0067b298  body=573  c=0/17 ---
//   callees: FUN_004055e8, FUN_00405780, FUN_0040d0a4, FUN_0040f008, FUN_0040fc98, FUN_004c322c, FUN_004c3618, FUN_004d15b8, ... +9 more


/* DWS-native: procedure CreateSnapShotExt(const showgui: Boolean; const filename: String; const w,
   h: Integer) */

void __stdcall CreateSnapShotExt(bool showgui,char *filename,int w,int h)

{
  undefined1 uVar1;
  char cVar2;
  DMScriptRoot *pDVar3;
  undefined *puVar4;
  int *piVar5;
  undefined4 uVar6;
  int iVar7;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_34;
  undefined1 *local_30;
  undefined1 *local_2c;
  undefined4 local_28;
  undefined1 *local_24;
  undefined1 *local_20;
  int local_10;
  char *local_c;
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
  pDVar3 = GetDMScriptRoot();
  local_2c = (undefined1 *)0x67b2cf;
  puVar4 = GetGUIRoot((undefined *)pDVar3->submanager);
  uVar1 = puVar4[100];
  local_8 = (int *)0x0;
  local_30 = &LAB_0067b4d5;
  uStack_34 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_34;
  local_2c = &stack0xfffffffc;
  pDVar3 = GetDMScriptRoot();
  piVar5 = (int *)GetGUIRoot((undefined *)pDVar3->submanager);
  (**(code **)(*piVar5 + 0x38))(piVar5,showgui);
  pDVar3 = GetDMScriptRoot();
  uVar6 = FUN_0057c968(*(undefined4 *)&pDVar3->submanager->field_0x54);
  FUN_004d24d8(uVar6,0);
  pDVar3 = GetDMScriptRoot();
  FUN_0057c968(*(undefined4 *)&pDVar3->submanager->field_0x54);
  local_8 = (int *)FUN_004d15b8();
  if (filename == (char *)0x0) {
    pDVar3 = GetDMScriptRoot();
    if (pDVar3->submanager->field_0x1a5 == '\0') {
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
    _System_LStrConcat(&local_28,local_10,&DAT_0067b58c);
    cVar2 = FUN_004c3618(local_28);
    if (cVar2 == '\0') {
      _System_LStrConcat(&local_c,local_10,&DAT_0067b58c);
    }
    else {
      iVar7 = 0x61;
      do {
        FUN_004055e8(&local_2c,iVar7);
        FUN_00405780(&local_c,4);
        cVar2 = FUN_004c3618(local_c);
        if (cVar2 == '\0') break;
        iVar7 = iVar7 + 1;
      } while ((char)iVar7 != '{');
    }
  }
  else {
    _System_IntfCopy(&local_c,filename);
  }
  if ((0 < w) && (0 < h)) {
    (**(code **)(*local_8 + 0x40))(local_8,w);
    (**(code **)(*local_8 + 0x34))(local_8,h);
  }
  FUN_0040d0a4(local_c,&local_30);
  FUN_004c322c(local_30);
  (**(code **)(*local_8 + 0x50))(local_8,local_c);
  _System_LStrAsg((char **)&DAT_008fa3b0,local_c);
  *in_FS_OFFSET = uStack_34;
  local_2c = &LAB_0067b4dc;
  local_30 = (undefined1 *)0x67b4bc;
  pDVar3 = GetDMScriptRoot();
  local_30 = (undefined1 *)0x67b4c4;
  piVar5 = (int *)GetGUIRoot((undefined *)pDVar3->submanager);
  local_30 = (undefined1 *)0x67b4cc;
  (**(code **)(*piVar5 + 0x38))(piVar5,uVar1);
  local_30 = (undefined1 *)0x67b4d4;
  _TObject_Free((undefined *)local_8);
  return;
}


// --- CreateTypeBase  @006c547c  body=32  c=0/2 ---
//   callees: FUN_0070da80, GetDMScriptRoot


/* DWS-native: function CreateTypeBase(const typ: Pointer): Pointer */

undefined * __stdcall CreateTypeBase(undefined *typ)

{
  DMScriptRoot *pDVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  undefined *local_8;
  
  uVar3 = 1;
  uVar2 = 1;
  pDVar1 = GetDMScriptRoot();
  FUN_0070da80(pDVar1,typ,&local_8,uVar2,uVar3);
  return local_8;
}


// --- DScriptAssignDataTypeBase  @006c5638  body=35  c=0/2 ---
//   callees: FUN_0070d4d4, GetDMScriptRoot


/* DWS-native: procedure DScriptAssignDataTypeBase(const typsrc, typdst, addrsrc, addrdst: Pointer;
   const compared: Boolean) */

void __stdcall
DScriptAssignDataTypeBase
          (undefined *typsrc,undefined *typdst,undefined *addrsrc,undefined *addrdst,bool compared)

{
  uint uVar1;
  DMScriptRoot *pDVar2;
  
  uVar1 = (uint)compared;
  pDVar2 = GetDMScriptRoot();
  FUN_0070d4d4(pDVar2,typsrc,typdst,uVar1,addrdst,addrsrc);
  return;
}


// --- DScriptGetgDbgString0  @0060f2f8  body=23  c=0/1 ---
//   callees: _System_LStrAsg


/* DWS-native: function DScriptGetgDbgString0: String */

char * __stdcall DScriptGetgDbgString0(void)

{
  char **in_stack_00000004;
  
  _System_LStrAsg(in_stack_00000004,*(char **)PTR_DAT_008fc164);
  return (char *)in_stack_00000004;
}


// --- DScriptIsSameTypeBase  @006c561c  body=27  c=0/2 ---
//   callees: FUN_0070d3c4, GetDMScriptRoot


/* DWS-native: function DScriptIsSameTypeBase(const typ1, typ2: Pointer; const compared: Boolean):
   Boolean */

bool __stdcall DScriptIsSameTypeBase(undefined *typ1,undefined *typ2,bool compared)

{
  undefined1 uVar1;
  uint uVar2;
  DMScriptRoot *pDVar3;
  
  uVar2 = (uint)compared;
  pDVar3 = GetDMScriptRoot();
  uVar1 = FUN_0070d3c4(pDVar3,typ1,typ2,uVar2);
  return (bool)uVar1;
}


// --- DScriptSetgDbgString0  @0060f2b0  body=60  c=0/3 ---
//   callees: _System_LStrAddRef, _System_LStrAsg, _System_LStrClr


/* DWS-native: procedure DScriptSetgDbgString0(arg: String) */

void __stdcall DScriptSetgDbgString0(char *arg)

{
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_10;
  undefined1 *puStack_c;
  undefined1 *puStack_8;
  
  puStack_8 = (undefined1 *)0x60f2bb;
  _System_LStrAddRef(arg);
  puStack_c = &LAB_0060f2ec;
  uStack_10 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_10;
  puStack_8 = &stack0xfffffffc;
  _System_LStrAsg((char **)PTR_DAT_008fc164,arg);
  *in_FS_OFFSET = uStack_10;
  puStack_8 = &LAB_0060f2f3;
  puStack_c = (undefined1 *)0x60f2eb;
  _System_LStrClr(&arg);
  return;
}


// --- DateTimeFormat  @0060eab8  body=33  c=0/2 ---
//   callees: FUN_0040d560, FUN_0040fc98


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


// --- DateTimeNow  @0060ea98  body=30  c=0/2 ---
//   callees: FUN_0040f008, FUN_0040fc98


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


// --- Dec  @0060e2c4  body=15  c=0/0 ---


/* DWS-native: procedure Dec(var a: Integer; b: Integer) */

void __stdcall Dec(int *a,int b)

{
  *a = *a - b;
  return;
}


// --- DefaultSystemCodePage  @0060f24c  body=6  c=0/1 ---
//   callees: FUN_0053df84


/* DWS-native: function DefaultSystemCodePage: Integer */

int __stdcall DefaultSystemCodePage(void)

{
  int iVar1;
  
  iVar1 = FUN_0053df84();
  return iVar1;
}


// --- DelFOWObjects  @006b8344  body=43  c=0/3 ---
//   callees: FUN_0089e038, GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure DelFOWObjects(hnd: Integer) */

void __stdcall DelFOWObjects(int hnd)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  FUN_0089e038(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x118) + 200) + 0x44),hnd);
  return;
}


// --- DeleteVariableByIndex  @006c3364  body=26  c=0/2 ---
//   callees: FUN_0086581c, GetDMScriptRoot


/* DWS-native: procedure DeleteVariableByIndex(index: Integer) */

void __stdcall DeleteVariableByIndex(int index)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_0086581c(*(undefined4 *)(pDVar1->exec_context + 0x18),index);
  return;
}


// --- DestroyDecalByHandle  @006b382c  body=31  c=0/2 ---
//   callees: FUN_00706364, GetDMScriptRoot


/* DWS-native: procedure DestroyDecalByHandle(const dhandle: Integer) */

void __stdcall DestroyDecalByHandle(int dhandle)

{
  DMScriptRoot *pDVar1;
  int *piVar2;
  
  pDVar1 = GetDMScriptRoot();
  piVar2 = (int *)FUN_00706364(pDVar1,dhandle);
  if (piVar2 != (int *)0x0) {
    (**(code **)(*piVar2 + -4))(piVar2,1);
  }
  return;
}


// --- DestroyEditManagerPickedObjects  @006acc60  body=23  c=0/2 ---
//   callees: FUN_0075e49c, GetDMScriptRoot


/* DWS-native: procedure DestroyEditManagerPickedObjects() */

void __stdcall DestroyEditManagerPickedObjects(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_0075e49c(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x64 + 0x164));
  return;
}


// --- DestroyGUIChildren  @0067498c  body=105  c=0/5 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass, _TGameObject_GetChildByIndex, _TGameObject_GetChildCount


/* DWS-native: procedure DestroyGUIChildren(index: Integer) */

void __stdcall DestroyGUIChildren(int index)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  int iVar4;
  int *obj;
  
  if ((0xfffe < index) || (index < -9)) {
    pDVar2 = GetDMScriptRoot();
    iVar3 = GetCollectionItemByIndex(pDVar2,index);
    if (iVar3 != 0) {
      iVar4 = _TGameObject_GetChildCount(iVar3);
      iVar4 = iVar4 + -1;
      if (-1 < iVar4) {
        do {
          obj = (int *)_TGameObject_GetChildByIndex(iVar3,iVar4);
          bVar1 = _System_IsClass((undefined *)obj,(undefined *)&PTR_FUN_00867298);
          if (bVar1) {
            (**(code **)(*obj + -4))(obj,1);
          }
          iVar4 = iVar4 + -1;
        } while (iVar4 != -1);
      }
    }
  }
  return;
}


// --- DestroyGUIElement  @0067495c  body=48  c=0/2 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: procedure DestroyGUIElement(index: Integer) */

void __stdcall DestroyGUIElement(int index)

{
  DMScriptRoot *pDVar1;
  int *piVar2;
  
  if ((0xfffe < index) || (index < -9)) {
    pDVar1 = GetDMScriptRoot();
    piVar2 = (int *)GetCollectionItemByIndex(pDVar1,index);
    if (piVar2 != (int *)0x0) {
      (**(code **)(*piVar2 + -4))(piVar2,1);
    }
  }
  return;
}


// --- DestroyGameManagerPickedObjects  @006acc78  body=23  c=0/2 ---
//   callees: FUN_0075e49c, GetDMScriptRoot


/* DWS-native: procedure DestroyGameManagerPickedObjects() */

void __stdcall DestroyGameManagerPickedObjects(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_0075e49c(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x68 + 0xf0));
  return;
}


// --- DestroyPFXManager  @006debb4  body=41  c=0/3 ---
//   callees: FUN_0076046c, GetDMScriptRoot, _TObject_Free


/* DWS-native: procedure DestroyPFXManager(const managername: String) */

void __stdcall DestroyPFXManager(char *managername)

{
  DMScriptRoot *pDVar1;
  undefined *obj;
  
  pDVar1 = GetDMScriptRoot();
  obj = (undefined *)
        FUN_0076046c(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x50 + 0x88),managername);
  if (obj != (undefined *)0x0) {
    _TObject_Free(obj);
  }
  return;
}


// --- DestroyTypeBase  @006c549c  body=25  c=0/2 ---
//   callees: FUN_0070dad0, GetDMScriptRoot


/* DWS-native: procedure DestroyTypeBase(const typ: Pointer; var addr: Pointer) */

void __stdcall DestroyTypeBase(undefined *typ,undefined **addr)

{
  DMScriptRoot *pDVar1;
  undefined4 uVar2;
  
  uVar2 = 1;
  pDVar1 = GetDMScriptRoot();
  FUN_0070dad0(pDVar1,typ,addr,uVar2);
  return;
}


// --- DestructorTypeBase  @006c54d0  body=23  c=0/2 ---
//   callees: FUN_0070d8d4, GetDMScriptRoot


/* DWS-native: procedure DestructorTypeBase(const typ, addr: Pointer) */

void __stdcall DestructorTypeBase(undefined *typ,undefined *addr)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_0070d8d4(pDVar1,typ,addr);
  return;
}


// --- EmulateGUIShortcut  @00676904  body=28  c=0/3 ---
//   callees: FUN_007703e8, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure EmulateGUIShortcut(const name: String) */

void __stdcall EmulateGUIShortcut(char *name)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  FUN_007703e8(puVar2,name);
  return;
}


// --- EndPlayingCurrentScenario  @006acbc8  body=60  c=0/4 ---
//   callees: FUN_007a4a88, FUN_007a4b94, GetDMScriptRoot, GetPlayersCollection


/* DWS-native: procedure EndPlayingCurrentScenario() */

void __stdcall EndPlayingCurrentScenario(void)

{
  TGameSubManager *pTVar1;
  undefined *puVar2;
  int iVar3;
  
  pTVar1 = (TGameSubManager *)GetDMScriptRoot();
  puVar2 = GetPlayersCollection(pTVar1);
  if (puVar2 != (undefined *)0x0) {
    pTVar1 = (TGameSubManager *)GetDMScriptRoot();
    puVar2 = GetPlayersCollection(pTVar1);
    iVar3 = FUN_007a4b94(*(undefined4 *)(puVar2 + 0x44));
    if (iVar3 != 0) {
      pTVar1 = (TGameSubManager *)GetDMScriptRoot();
      puVar2 = GetPlayersCollection(pTVar1);
      FUN_007a4b94(*(undefined4 *)(puVar2 + 0x44));
      FUN_007a4a88();
    }
  }
  return;
}


// --- ErrorLog  @0060dc58  body=52  c=0/2 ---
//   callees: FUN_008cea24, _System_LStrClr


/* DWS-native: procedure ErrorLog(const msg: String) */

void __stdcall ErrorLog(char *msg)

{
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  char *local_8;
  
  puStack_c = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_10 = &LAB_0060dc8c;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  FUN_008cea24(msg,&local_8);
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_0060dc93;
  puStack_10 = (undefined1 *)0x60dc8b;
  _System_LStrClr(&local_8);
  return;
}


// --- EvaluateCode  @006c4a0c  body=20  c=0/2 ---
//   callees: FUN_0070ac7c, GetDMScriptRoot


/* DWS-native: procedure EvaluateCode(const code: String) */

void __stdcall EvaluateCode(char *code)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_0070ac7c(pDVar1,code);
  return;
}


// --- EvaluateCodeThread  @006c4a34  body=20  c=0/2 ---
//   callees: FUN_0070ad00, GetDMScriptRoot


/* DWS-native: function EvaluateCodeThread(const code: String): Boolean */

bool __stdcall EvaluateCodeThread(char *code)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  
  pDVar2 = GetDMScriptRoot();
  uVar1 = FUN_0070ad00(pDVar2,code);
  return (bool)uVar1;
}


// --- EvaluateFile  @006c4a20  body=20  c=0/2 ---
//   callees: FUN_0070aca0, GetDMScriptRoot


/* DWS-native: function EvaluateFile(const filename: String): Boolean */

bool __stdcall EvaluateFile(char *filename)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  
  pDVar2 = GetDMScriptRoot();
  uVar1 = FUN_0070aca0(pDVar2,filename);
  return (bool)uVar1;
}


// --- EvaluateFileThread  @006c4a48  body=20  c=0/2 ---
//   callees: FUN_0070ad40, GetDMScriptRoot


/* DWS-native: function EvaluateFileThread(const filename: String): Boolean */

bool __stdcall EvaluateFileThread(char *filename)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  
  pDVar2 = GetDMScriptRoot();
  uVar1 = FUN_0070ad40(pDVar2,filename);
  return (bool)uVar1;
}


// --- ExchangePlayerIndex  @00694b98  body=29  c=0/2 ---
//   callees: FUN_0078fe14, GetDMScriptRoot


/* DWS-native: procedure ExchangePlayerIndex(const index1, index2: Integer) */

void __stdcall ExchangePlayerIndex(int index1,int index2)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_0078fe14(pDVar1->submanager->players_collection,index1,index2);
  return;
}


// --- ExecuteState  @006c3174  body=23  c=0/2 ---
//   callees: FUN_008638e0, GetDMScriptRoot


/* DWS-native: procedure ExecuteState(const state: String) */

void __stdcall ExecuteState(char *state)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_008638e0(pDVar1->exec_context,state);
  return;
}


// --- Exp  @0060e464  body=24  c=0/1 ---
//   callees: FUN_00403414


/* DWS-native: function Exp(const val: Float): Float */

float __stdcall Exp(float val)

{
  float fVar1;
  
  fVar1 = (float)FUN_00403414();
  return fVar1;
}


// --- ExportCameras  @006afa1c  body=78  c=0/5 ---
//   callees: FUN_004c32fc, FUN_007aa644, GetCameraInfoManager, GetDMScriptRoot, _TObject_Free


/* DWS-native: procedure ExportCameras(const filename: String) */

void __stdcall ExportCameras(char *filename)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  undefined *local_8;
  
  puStack_c = (undefined1 *)0x6afa2e;
  local_8 = (undefined *)FUN_004c32fc(filename,0xffff,0);
  puStack_10 = &LAB_006afa6a;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraInfoManager((undefined *)pDVar1->submanager);
  FUN_007aa644(puVar2,local_8);
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006afa71;
  puStack_10 = (undefined1 *)0x6afa69;
  _TObject_Free(local_8);
  return;
}


// --- ExportTextCameras  @006afabc  body=52  c=0/3 ---
//   callees: FUN_007aa988, GetCameraInfoManager, GetDMScriptRoot


/* DWS-native: procedure ExportTextCameras(const filename: String) */

void __stdcall ExportTextCameras(char *filename)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_10;
  undefined1 *puStack_c;
  undefined1 *puStack_8;
  
  puStack_8 = &stack0xfffffffc;
  puStack_c = &LAB_006afaf0;
  uStack_10 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_10;
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraInfoManager((undefined *)pDVar1->submanager);
  FUN_007aa988(puVar2,filename);
  *in_FS_OFFSET = uStack_10;
  return;
}


// --- ExprotSnapShotFromCurrentMap  @006aea38  body=110  c=0/4 ---
//   callees: FUN_0040d0a4, FUN_004c322c, GetDMScriptRoot, _System_LStrClr


/* DWS-native: procedure ExprotSnapShotFromCurrentMap(const sfile: String) */

void __stdcall ExprotSnapShotFromCurrentMap(char *sfile)

{
  int *piVar1;
  DMScriptRoot *pDVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_2c;
  undefined1 *puStack_28;
  undefined1 *puStack_24;
  undefined4 uStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  char *local_8;
  
  puStack_18 = &stack0xfffffffc;
  puStack_24 = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_1c = &LAB_006aeab0;
  uStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_20;
  puStack_28 = &LAB_006aea90;
  uStack_2c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_2c;
  FUN_0040d0a4(sfile,&local_8);
  FUN_004c322c(local_8);
  pDVar2 = GetDMScriptRoot();
  piVar1 = *(int **)&pDVar2->submanager->field_0x194;
  (**(code **)(*piVar1 + 0x50))(piVar1,sfile);
  *in_FS_OFFSET = uStack_2c;
  *in_FS_OFFSET = uStack_20;
  puStack_18 = &LAB_006aeab7;
  puStack_1c = (undefined1 *)0x6aeaaf;
  _System_LStrClr(&local_8);
  return;
}


// --- ExtractFileExt  @0060ea50  body=18  c=0/1 ---
//   callees: FUN_0040d1f8


/* DWS-native: function ExtractFileExt(const afile: String): String */

char * __stdcall ExtractFileExt(char *afile)

{
  char *pcVar1;
  undefined4 in_stack_00000008;
  
  pcVar1 = (char *)FUN_0040d1f8(in_stack_00000008,afile);
  return pcVar1;
}


// --- ExtractFileName  @0060e9f4  body=90  c=0/3 ---
//   callees: FUN_00405960, FUN_00846810, _System_LStrLen


/* DWS-native: function ExtractFileName(const afile: String): String */

char * __stdcall ExtractFileName(char *afile)

{
  char cVar1;
  char *pcVar2;
  undefined4 uVar3;
  char *pcVar4;
  undefined4 in_stack_00000008;
  
  FUN_00846810(in_stack_00000008,afile);
  pcVar2 = (char *)_System_LStrLen(*(undefined4 *)afile);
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
        uVar3 = _System_LStrLen(*(undefined4 *)afile);
        pcVar4 = (char *)FUN_00405960(afile,pcVar4,uVar3);
        return pcVar4;
      }
      pcVar4 = pcVar4 + -1;
    } while (pcVar4 != (char *)0x0);
  }
  return pcVar2;
}


// --- ExtractFilePath  @0060ea64  body=18  c=0/1 ---
//   callees: FUN_0040d0a4


/* DWS-native: function ExtractFilePath(const afile: String): String */

char * __stdcall ExtractFilePath(char *afile)

{
  char *pcVar1;
  undefined4 in_stack_00000008;
  
  pcVar1 = (char *)FUN_0040d0a4(in_stack_00000008,afile);
  return pcVar1;
}


// --- FastClearPlayers  @00699f90  body=32  c=0/2 ---
//   callees: GetDMScriptRoot, _PathThread_Clean


/* DWS-native: procedure FastClearPlayers(const pathdatathreadsafeclean: Boolean) */

void __stdcall FastClearPlayers(bool pathdatathreadsafeclean)

{
  DMScriptRoot *pDVar1;
  
  if (pathdatathreadsafeclean) {
    pDVar1 = GetDMScriptRoot();
    _PathThread_Clean(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 4));
  }
  return;
}


// --- FillMem  @006c460c  body=58  c=0/1 ---
//   callees: _System_FillMem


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
    _System_FillMem(*p,size,val);
  }
  *in_FS_OFFSET = uStack_1c;
  return;
}


// --- FindUniqIdByGameObject  @006b37ac  body=26  c=0/2 ---
//   callees: FUN_0078fa0c, GetDMScriptRoot


/* DWS-native: function FindUniqIdByGameObject(const gohnd: Integer): Integer */

int __stdcall FindUniqIdByGameObject(int gohnd)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0078fa0c(pDVar1->submanager->players_collection,gohnd);
  return iVar2;
}


// --- FloatToStr  @0060e168  body=25  c=0/1 ---
//   callees: FUN_0089a60c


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


// --- Floor  @0060e1ec  body=15  c=0/1 ---
//   callees: FUN_004a6aa0


/* DWS-native: function Floor(const val: Float): Integer */

int __stdcall Floor(float val)

{
  int iVar1;
  
  iVar1 = FUN_004a6aa0();
  return iVar1;
}


// --- FormatColorTagCount  @0067d908  body=15  c=0/1 ---
//   callees: FUN_0053bd60


/* DWS-native: function FormatColorTagCount(const val: String): Integer */

int __stdcall FormatColorTagCount(char *val)

{
  int iVar1;
  
  iVar1 = FUN_0053bd60(val);
  return iVar1;
}


// --- FormatColorToHex3  @0067d9a8  body=42  c=0/2 ---
//   callees: FUN_0089aa14, _Vector_Init4Reversed


/* DWS-native: function FormatColorToHex3(c0, c1, c2: Float): String */

char * __stdcall FormatColorToHex3(float c0,float c1,float c2)

{
  char *pcVar1;
  undefined4 in_ECX;
  undefined4 in_EDX;
  undefined4 in_stack_00000010;
  undefined1 local_14 [16];
  
  _Vector_Init4Reversed(local_14,in_EDX,in_ECX,0,in_stack_00000010,c2,c1);
  pcVar1 = (char *)FUN_0089aa14(local_14,c0);
  return pcVar1;
}


// --- FormatColorToHex4  @0067d9d4  body=43  c=0/2 ---
//   callees: FUN_0089aa14, _Vector_Init4Reversed


/* DWS-native: function FormatColorToHex4(c0, c1, c2, c3: Float): String */

char * __stdcall FormatColorToHex4(float c0,float c1,float c2,float c3)

{
  char *pcVar1;
  undefined4 in_ECX;
  undefined4 in_EDX;
  undefined4 in_stack_00000014;
  undefined1 local_14 [16];
  
  _Vector_Init4Reversed(local_14,in_EDX,in_ECX,in_stack_00000014,c3,c2,c1);
  pcVar1 = (char *)FUN_0089aa14(local_14,c0);
  return pcVar1;
}


// --- FormatGetJustTextWithoutTags  @0067d918  body=61  c=0/3 ---
//   callees: FUN_0053bd6c, _System_LStrAddRef, _System_LStrClr


/* DWS-native: function FormatGetJustTextWithoutTags(const val: String; tag: String): String */

char * __stdcall FormatGetJustTextWithoutTags(char *val,char *tag)

{
  char *pcVar1;
  undefined4 *in_FS_OFFSET;
  char *in_stack_0000000c;
  undefined4 uStack_10;
  undefined1 *puStack_c;
  undefined1 *puStack_8;
  
  puStack_8 = (undefined1 *)0x67d923;
  _System_LStrAddRef(in_stack_0000000c);
  puStack_c = &LAB_0067d955;
  uStack_10 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_10;
  puStack_8 = &stack0xfffffffc;
  FUN_0053bd6c(tag,in_stack_0000000c,val);
  *in_FS_OFFSET = uStack_10;
  puStack_8 = &LAB_0067d95c;
  puStack_c = (undefined1 *)0x67d954;
  pcVar1 = _System_LStrClr(&stack0x0000000c);
  return pcVar1;
}


// --- FormatHexToColor3  @0067da00  body=105  c=0/4 ---
//   callees: FUN_0089ab14, _System_LStrAddRef, _System_LStrClr, _Vector_Init3Reversed


/* DWS-native: procedure FormatHexToColor3(hex: String; var c0, c1, c2: Float) */

void __stdcall FormatHexToColor3(char *hex,float *c0,float c1,float c2)

{
  float *pfVar1;
  float fVar2;
  float fVar3;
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
  _System_LStrAddRef(hex);
  puStack_30 = &LAB_0067da69;
  uStack_34 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_34;
  puStack_2c = &stack0xfffffffc;
  _Vector_Init3Reversed(local_10);
  FUN_0089ab14(hex,local_10,&local_1c);
  *pfVar1 = local_1c;
  *(undefined4 *)fVar2 = local_18;
  *(undefined4 *)fVar3 = local_14;
  *in_FS_OFFSET = uStack_34;
  puStack_2c = &LAB_0067da70;
  puStack_30 = (undefined1 *)0x67da68;
  _System_LStrClr(&hex);
  return;
}


// --- FormatHexToColor4  @0067da7c  body=118  c=0/4 ---
//   callees: FUN_0089acb0, _System_LStrAddRef, _System_LStrClr, _Vector_Init4Reversed


/* DWS-native: procedure FormatHexToColor4(hex: String; var c0, c1, c2, c3: Float) */

void __stdcall FormatHexToColor4(char *hex,float *c0,float c1,float c2,float c3)

{
  float *pfVar1;
  float fVar2;
  float fVar3;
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
  _System_LStrAddRef(hex);
  puStack_38 = &LAB_0067daf2;
  uStack_3c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_3c;
  puStack_34 = &stack0xfffffffc;
  _Vector_Init4Reversed(local_14);
  FUN_0089acb0(hex,local_14,&local_24);
  *pfVar1 = local_24;
  *(undefined4 *)fVar2 = local_20;
  *(undefined4 *)fVar3 = local_1c;
  *(undefined4 *)c3 = local_18;
  *in_FS_OFFSET = uStack_3c;
  puStack_34 = &LAB_0067daf9;
  puStack_38 = (undefined1 *)0x67daf1;
  _System_LStrClr(&hex);
  return;
}


// --- FormatIsHexString  @0067d960  body=58  c=0/3 ---
//   callees: FUN_0089a8e8, _System_LStrAddRef, _System_LStrClr


/* DWS-native: function FormatIsHexString(hex: String): Boolean */

bool __stdcall FormatIsHexString(char *hex)

{
  char *pcVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x67d96c;
  _System_LStrAddRef(hex);
  puStack_10 = &LAB_0067d99a;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  FUN_0089a8e8(hex);
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_0067d9a1;
  puStack_10 = (undefined1 *)0x67d999;
  pcVar1 = _System_LStrClr(&hex);
  return SUB41(pcVar1,0);
}


// --- FormatPosToTextPos  @0067d4c8  body=18  c=0/1 ---
//   callees: FUN_0053b478


/* DWS-native: function FormatPosToTextPos(const val: String; const pos: Integer): Integer */

int __stdcall FormatPosToTextPos(char *val,int pos)

{
  int iVar1;
  
  iVar1 = FUN_0053b478(val,pos);
  return iVar1;
}


// --- FormatRefCount  @0067d5ec  body=15  c=0/1 ---
//   callees: FUN_0053b598


/* DWS-native: function FormatRefCount(const val: String): Integer */

int __stdcall FormatRefCount(char *val)

{
  int iVar1;
  
  iVar1 = FUN_0053b598(val);
  return iVar1;
}


// --- FormatRefData  @0067d5fc  body=29  c=0/1 ---
//   callees: FUN_0053b674


/* DWS-native: function FormatRefData(const val: String; const refind: Integer; var refpos: Integer;
   var refarg, refval: String): Boolean */

bool __stdcall FormatRefData(char *val,int refind,int *refpos,char **refarg,char *refval)

{
  undefined1 uVar1;
  
  uVar1 = FUN_0053b674(val,refind,refpos,refval,refarg);
  return (bool)uVar1;
}


// --- FormatStyleTagCount  @0067d8f8  body=15  c=0/1 ---
//   callees: FUN_0053bd54


/* DWS-native: function FormatStyleTagCount(const val: String): Integer */

int __stdcall FormatStyleTagCount(char *val)

{
  int iVar1;
  
  iVar1 = FUN_0053bd54(val);
  return iVar1;
}


// --- FormatTagCount  @0067d88c  body=61  c=0/3 ---
//   callees: FUN_0053baac, _System_LStrAddRef, _System_LStrClr


/* DWS-native: function FormatTagCount(const val: String; tag: String): Integer */

int __stdcall FormatTagCount(char *val,char *tag)

{
  char *pcVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x67d898;
  _System_LStrAddRef(tag);
  puStack_10 = &LAB_0067d8c9;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  FUN_0053baac(val,tag);
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_0067d8d0;
  puStack_10 = (undefined1 *)0x67d8c8;
  pcVar1 = _System_LStrClr(&tag);
  return (int)pcVar1;
}


// --- FormatTagCountData  @0067d8d8  body=29  c=0/1 ---
//   callees: FUN_0053bba4


/* DWS-native: function FormatTagCountData(const val: String; var color, style, refer: Integer; var
   justtext: String): Integer */

int __stdcall FormatTagCountData(char *val,int *color,int style,int refer,char **justtext)

{
  int iVar1;
  
  iVar1 = FUN_0053bba4(val,color,style,justtext,refer);
  return iVar1;
}


// --- FormatTagData  @0067d740  body=33  c=0/1 ---
//   callees: FUN_0053b874


/* DWS-native: function FormatTagData(const val: String; const tagind: Integer; var tag: String; var
   tagpos, taglen: Integer; var tagarg: String): Boolean */

bool __stdcall FormatTagData(char *val,int tagind,char **tag,int *tagpos,int taglen,char **tagarg)

{
  undefined1 uVar1;
  
  uVar1 = FUN_0053b874(val,tagind,tag,tagarg,taglen,tagpos);
  return (bool)uVar1;
}


// --- FrameCount  @006b46f0  body=17  c=0/2 ---
//   callees: FUN_0057d080, GetDMScriptRoot


/* DWS-native: function FrameCount: Integer */

int __stdcall FrameCount(void)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0057d080(*(undefined4 *)&pDVar1->submanager->field_0x54);
  return iVar2;
}


// --- FramesPerSecond  @006b3d48  body=44  c=0/2 ---
//   callees: FUN_0057d10c, GetDMScriptRoot


/* DWS-native: function FramesPerSecond: Float */

float __stdcall FramesPerSecond(void)

{
  DMScriptRoot *pDVar1;
  float fVar2;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager == (TGameSubManager *)0x0) {
    fVar2 = 0.0;
  }
  else {
    pDVar1 = GetDMScriptRoot();
    fVar2 = (float)FUN_0057d10c(*(undefined4 *)&pDVar1->submanager->field_0x54);
  }
  return fVar2;
}


// --- FramesPerSecondText  @006b3d74  body=53  c=0/3 ---
//   callees: FUN_0057d15c, GetDMScriptRoot, _System_LStrClr


/* DWS-native: function FramesPerSecondText(decimals: Integer): String */

char * __stdcall FramesPerSecondText(int decimals)

{
  DMScriptRoot *pDVar1;
  char *pcVar2;
  undefined4 in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager == (TGameSubManager *)0x0) {
    pcVar2 = _System_LStrClr((char **)decimals);
  }
  else {
    pDVar1 = GetDMScriptRoot();
    pcVar2 = (char *)FUN_0057d15c(*(undefined4 *)&pDVar1->submanager->field_0x54,in_stack_00000008,
                                  decimals);
  }
  return pcVar2;
}


// --- FreeLibrary  @00401380  body=6  c=1/0 ---
//   callers: FUN_00405264


bool __stdcall FreeLibrary(int handle)

{
  bool bVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401380. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  bVar1 = FreeLibrary(handle);
  return bVar1;
}


// --- FreeLibrary  @00401380  body=6  c=1/0 ---
//   callers: FUN_00405264


bool __stdcall FreeLibrary(int handle)

{
  bool bVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401380. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  bVar1 = FreeLibrary(handle);
  return bVar1;
}


// --- FreeLibrary  @00401380  body=6  c=1/0 ---
//   callers: FUN_00405264


bool __stdcall FreeLibrary(int handle)

{
  bool bVar1;
  
                    /* WARNING: Could not recover jumptable at 0x00401380. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  bVar1 = FreeLibrary(handle);
  return bVar1;
}


// --- FreeMem  @006c4584  body=49  c=0/1 ---
//   callees: _System_FreeMem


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
    _System_FreeMem();
  }
  *in_FS_OFFSET = uStack_1c;
  return;
}


// --- FreeToPoolGameObjectHandle  @00654f24  body=257  c=0/15 ---
//   callees: FUN_00572df0, FUN_00710068, FUN_0078e320, FUN_0078e444, FUN_0078ee04, FUN_0078fe38, FUN_007b1d74, FUN_007c0104, ... +7 more


/* DWS-native: procedure FreeToPoolGameObjectHandle(gohandle: Integer) */

void __stdcall FreeToPoolGameObjectHandle(int gohandle)

{
  DMScriptRoot *pDVar1;
  TGameObject *pTVar2;
  TGameSubManager *submanager;
  undefined *puVar3;
  int iVar4;
  undefined4 uVar5;
  int iVar6;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_24;
  undefined1 *puStack_20;
  undefined1 *puStack_1c;
  char *local_c;
  undefined4 local_8;
  
  puStack_1c = &stack0xfffffffc;
  local_8 = 0;
  local_c = (char *)0x0;
  puStack_20 = &LAB_00655025;
  uStack_24 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_24;
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)pDVar1,gohandle);
  if (pTVar2 != (TGameObject *)0x0) {
    submanager = (TGameSubManager *)GetDMScriptRoot();
    puVar3 = GetPlayersCollection(submanager);
    iVar4 = _PlayersCollection_FindByName(puVar3,"@pool");
    if (iVar4 == 0) {
      pDVar1 = GetDMScriptRoot();
      iVar4 = FUN_0078fe38(pDVar1->submanager->players_collection);
      pDVar1 = GetDMScriptRoot();
      uVar5 = FUN_00710068(pDVar1->submanager);
      uVar5 = FUN_00572df0(uVar5,&DAT_00655050);
      FUN_0078e320(iVar4,uVar5);
      _System_LStrAsg((char **)(iVar4 + 0xc),"@pool");
      FUN_0078e444(iVar4,2);
      *(undefined1 *)(iVar4 + 0x44) = 1;
      *(undefined1 *)(iVar4 + 0x7c) = 1;
    }
    _TGameObject_GetBaseName(pTVar2,&local_8);
    iVar6 = FUN_007c0104(*(undefined4 *)(iVar4 + 0x30),local_8);
    if (iVar6 == 0) {
      iVar6 = FUN_0078ee04(iVar4);
      _TGameObject_GetBaseName(pTVar2,&local_c);
      _System_LStrAsg((char **)(iVar6 + 0xc),local_c);
      *(undefined1 *)(iVar6 + 0x30) = 0;
      *(undefined1 *)(iVar6 + 0x1ac) = 1;
    }
    FUN_007b1d74(iVar6,pTVar2);
  }
  *in_FS_OFFSET = uStack_24;
  puStack_1c = &LAB_0065502c;
  puStack_20 = (undefined1 *)0x655024;
  _System_LStrArrayClr(&local_c,2);
  return;
}


// --- FreeToPoolGameObjectTimeoutHandle  @00655058  body=52  c=0/4 ---
//   callees: BehaviourListAdd, GetDMScriptRoot, GetGameObjectBehaviours, ValidateGameObjectHandle


/* DWS-native: procedure FreeToPoolGameObjectTimeoutHandle(gohandle: Integer; Timeout: Float) */

void __stdcall FreeToPoolGameObjectTimeoutHandle(int gohandle,float Timeout)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  undefined *list;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    list = (undefined *)GetGameObjectBehaviours(pTVar1);
    BehaviourListAdd(list,(undefined *)&PTR_FUN_00611bfc);
    *(float *)(list + 0xc) = Timeout;
  }
  return;
}


// --- GObjDoProcFrndsStLog2  @006543d8  body=677  c=0/20 ---
//   callees: FUN_006542cc, FUN_0078eb78, FUN_007c7eac, FUN_007ca4f8, FUN_007cc808, FUN_007ce3c0, FUN_007ce3cc, FUN_007d1824, ... +12 more


/* DWS-native: procedure GObjDoProcFrndsStLog2(const gohandle: Integer; ffov, fcoltag_equal:
   Integer; fisendpind_equal: Boolean; fcountcolobjs_greater, frelquart_notequal, fgrstackindtodecv,
   fcoltagtoset: Integer; fexecstendpind_true, fexecstendpind_false: String) */

void __stdcall
GObjDoProcFrndsStLog2
          (int gohandle,int ffov,int fcoltag_equal,bool fisendpind_equal,int fcountcolobjs_greater,
          int frelquart_notequal,int fgrstackindtodecv,int fcoltagtoset,char *fexecstendpind_true,
          char *fexecstendpind_false)

{
  undefined *puVar1;
  char cVar2;
  char cVar3;
  bool bVar4;
  DMScriptRoot *root;
  TGameObject *pTVar5;
  int iVar6;
  undefined4 uVar7;
  int iVar8;
  int iVar9;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_38;
  undefined1 *puStack_34;
  undefined1 *puStack_30;
  char *local_20;
  char *local_1c;
  int local_18;
  int local_14;
  int local_10;
  int local_c;
  int local_8;
  
  local_20 = (char *)0x0;
  local_1c = (char *)0x0;
  puStack_30 = (undefined1 *)0x6543f1;
  _System_LStrAddRef(fexecstendpind_true);
  puStack_30 = (undefined1 *)0x6543f9;
  _System_LStrAddRef(fexecstendpind_false);
  puStack_34 = &LAB_0065467d;
  uStack_38 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_38;
  puStack_30 = &stack0xfffffffc;
  root = GetDMScriptRoot();
  pTVar5 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar5 != (TGameObject *)0x0) {
    local_14 = -1;
    local_8 = pTVar5->player_handle;
    cVar2 = FUN_007c7eac(pTVar5);
    if ((cVar2 != '\0') && (*(int *)&pTVar5->field_0x170 == fcoltag_equal)) {
      cVar2 = FUN_006542cc(pTVar5,local_8,0);
      if (cVar2 != '\0') {
        puVar1 = pTVar5->group_struct;
        if (puVar1 != (undefined *)0x0) {
          iVar6 = FUN_008642f8(*(undefined4 *)(puVar1 + 0x18),fgrstackindtodecv,&stack0xfffffffc);
          FUN_00864350(*(undefined4 *)(puVar1 + 0x18),fgrstackindtodecv,iVar6 + -1);
        }
        *(int *)&pTVar5->field_0x170 = fcoltagtoset;
        local_10 = _StateMachine_GetStateByName
                             (*(undefined4 *)(*(int *)(pTVar5->sync_wrapper + 0x28) + 0x10),
                              fexecstendpind_false);
        if (local_10 != -1) {
          uVar7 = _TGameObject_GetSyncContext(pTVar5);
          FUN_00863934(uVar7,local_10);
        }
      }
    }
    iVar6 = FUN_007ce3c0(pTVar5);
    iVar6 = iVar6 + -1;
    if (-1 < iVar6) {
      do {
        iVar8 = FUN_007ce3cc(pTVar5,iVar6);
        local_18 = *(int *)(iVar8 + 0xa8);
        cVar2 = FUN_007c7eac(iVar8);
        if ((cVar2 != '\0') && (*(int *)(iVar8 + 0x170) == fcoltag_equal)) {
          if (local_8 != local_18) {
            cVar2 = FUN_0078eb78(local_8,local_18);
            if (cVar2 == '\0') goto LAB_0065464b;
          }
          cVar2 = FUN_007cc808(iVar8,pTVar5);
          cVar3 = FUN_007d5d0c(*(undefined4 *)(iVar8 + 0xcc));
          if (cVar2 == cVar3) {
            cVar2 = FUN_006542cc(iVar8,local_18,pTVar5);
            if (cVar2 != '\0') {
              local_c = *(int *)(iVar8 + 0xac);
              if (local_c != 0) {
                iVar9 = FUN_008642f8(*(undefined4 *)(local_c + 0x18),fgrstackindtodecv,
                                     &stack0xfffffffc);
                FUN_00864350(*(undefined4 *)(local_c + 0x18),fgrstackindtodecv,iVar9 + -1);
              }
              *(int *)(iVar8 + 0x170) = fcoltagtoset;
              cVar2 = FUN_007d1824(*(undefined4 *)(iVar8 + 0xcc));
              if (cVar2 == '\0') {
                FUN_00863e74(*(undefined4 *)(*(int *)(*(int *)(iVar8 + 200) + 0x28) + 0x10),local_10
                             ,&local_20);
                bVar4 = _System_LStrEqu(local_20,fexecstendpind_false);
                if (bVar4) {
                  FUN_007ca4f8(iVar8,local_10);
                }
                else {
                  local_10 = _StateMachine_GetStateByName
                                       (*(undefined4 *)
                                         (*(int *)(*(int *)(iVar8 + 200) + 0x28) + 0x10),
                                        fexecstendpind_false);
                  if (local_10 != -1) {
                    FUN_007ca4f8(iVar8,local_10);
                  }
                }
              }
              else {
                FUN_00863e74(*(undefined4 *)(*(int *)(*(int *)(iVar8 + 200) + 0x28) + 0x10),local_14
                             ,&local_1c);
                bVar4 = _System_LStrEqu(local_1c,fexecstendpind_true);
                if (bVar4) {
                  FUN_007ca4f8(iVar8,local_14);
                }
                else {
                  local_14 = _StateMachine_GetStateByName
                                       (*(undefined4 *)
                                         (*(int *)(*(int *)(iVar8 + 200) + 0x28) + 0x10),
                                        fexecstendpind_true);
                  if (local_14 != -1) {
                    FUN_007ca4f8(iVar8,local_14);
                  }
                }
              }
            }
          }
        }
LAB_0065464b:
        iVar6 = iVar6 + -1;
      } while (iVar6 != -1);
    }
  }
  *in_FS_OFFSET = uStack_38;
  puStack_30 = &LAB_00654684;
  puStack_34 = (undefined1 *)0x65466f;
  _System_LStrArrayClr(&local_20,2);
  puStack_34 = (undefined1 *)0x65467c;
  _System_LStrArrayClr(&fexecstendpind_true,2);
  return;
}


// --- GenerateMapNeeded  @006ab83c  body=476  c=0/4 ---
//   callees: GetDMScriptRoot, _System_LStrAsg, _System_LStrClr, _System_PackInt64


/* DWS-native: procedure GenerateMapNeeded(const filename, zonename, presetname: String; const w, h,
   c, k0, k1, seasind, watind: Integer; const mapinffile, trigfile, sndvolfile, ambsndfile,
   inimachfile, inimachstate, guifile, guistate, lightname: String) */

void __stdcall
GenerateMapNeeded(char *filename,char *zonename,char *presetname,int w,int h,int c,int k0,int k1,
                 int seasind,int watind,char *mapinffile,char *trigfile,char *sndvolfile,
                 char *ambsndfile,char *inimachfile,char *inimachstate,char *guifile,char *guistate,
                 char *lightname)

{
  TGameSubManager *pTVar1;
  undefined4 uVar2;
  DMScriptRoot *pDVar3;
  int iVar4;
  int extraout_EDX;
  
  pDVar3 = GetDMScriptRoot();
  pDVar3->submanager->generate_needed_flag = 1;
  pDVar3 = GetDMScriptRoot();
  _System_LStrAsg((char **)&pDVar3->submanager->field_0xf4,filename);
  pDVar3 = GetDMScriptRoot();
  _System_LStrAsg((char **)&pDVar3->submanager->field_0xf8,zonename);
  pDVar3 = GetDMScriptRoot();
  _System_LStrAsg((char **)&pDVar3->submanager->field_0xfc,presetname);
  pDVar3 = GetDMScriptRoot();
  pDVar3->submanager->maprequest_width = w;
  pDVar3 = GetDMScriptRoot();
  pDVar3->submanager->maprequest_height = h;
  pDVar3 = GetDMScriptRoot();
  *(int *)&pDVar3->submanager->field_0x108 = c;
  iVar4 = _System_PackInt64(k0,k1);
  pDVar3 = GetDMScriptRoot();
  pTVar1 = pDVar3->submanager;
  pTVar1->maprequest_seed_lo = iVar4;
  pTVar1->maprequest_seed_hi = extraout_EDX;
  pDVar3 = GetDMScriptRoot();
  uVar2 = *(undefined4 *)(*(int *)(*(int *)&pDVar3->submanager->field_0x50 + 0x50) + 0x10);
  pDVar3 = GetDMScriptRoot();
  *(undefined4 *)&pDVar3->submanager->field_0x118 = uVar2;
  pDVar3 = GetDMScriptRoot();
  *(int *)&pDVar3->submanager->field_0x11c = seasind;
  pDVar3 = GetDMScriptRoot();
  *(int *)&pDVar3->submanager->field_0x120 = watind;
  pDVar3 = GetDMScriptRoot();
  _System_LStrAsg((char **)&pDVar3->submanager->field_0x124,mapinffile);
  pDVar3 = GetDMScriptRoot();
  _System_LStrAsg((char **)&pDVar3->submanager->field_0x128,trigfile);
  pDVar3 = GetDMScriptRoot();
  _System_LStrAsg((char **)&pDVar3->submanager->field_0x12c,sndvolfile);
  pDVar3 = GetDMScriptRoot();
  _System_LStrAsg((char **)&pDVar3->submanager->field_0x130,ambsndfile);
  pDVar3 = GetDMScriptRoot();
  _System_LStrAsg((char **)&pDVar3->submanager->field_0x134,inimachfile);
  pDVar3 = GetDMScriptRoot();
  _System_LStrAsg((char **)&pDVar3->submanager->field_0x138,inimachstate);
  pDVar3 = GetDMScriptRoot();
  _System_LStrAsg((char **)&pDVar3->submanager->field_0x13c,guifile);
  pDVar3 = GetDMScriptRoot();
  _System_LStrAsg((char **)&pDVar3->submanager->field_0x140,guistate);
  pDVar3 = GetDMScriptRoot();
  _System_LStrAsg((char **)&pDVar3->submanager->field_0x144,lightname);
  pDVar3 = GetDMScriptRoot();
  _System_LStrClr((char **)&pDVar3->submanager->field_0x148);
  pDVar3 = GetDMScriptRoot();
  pDVar3->submanager->field_0x14c = 1;
  pDVar3 = GetDMScriptRoot();
  _System_LStrClr((char **)&pDVar3->submanager->field_0x150);
  return;
}


// --- GenerateMapNeededExt  @006aba18  body=463  c=0/4 ---
//   callees: GetDMScriptRoot, _System_LStrAsg, _System_LStrClr, _System_PackInt64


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
  TGameSubManager *pTVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  int extraout_EDX;
  
  pDVar2 = GetDMScriptRoot();
  pDVar2->submanager->generate_needed_flag = 1;
  pDVar2 = GetDMScriptRoot();
  _System_LStrAsg((char **)&pDVar2->submanager->field_0xf4,filename);
  pDVar2 = GetDMScriptRoot();
  _System_LStrAsg((char **)&pDVar2->submanager->field_0xf8,zonename);
  pDVar2 = GetDMScriptRoot();
  _System_LStrAsg((char **)&pDVar2->submanager->field_0xfc,presetname);
  pDVar2 = GetDMScriptRoot();
  pDVar2->submanager->maprequest_width = w;
  pDVar2 = GetDMScriptRoot();
  pDVar2->submanager->maprequest_height = h;
  pDVar2 = GetDMScriptRoot();
  *(int *)&pDVar2->submanager->field_0x108 = c;
  iVar3 = _System_PackInt64(k0,k1);
  pDVar2 = GetDMScriptRoot();
  pTVar1 = pDVar2->submanager;
  pTVar1->maprequest_seed_lo = iVar3;
  pTVar1->maprequest_seed_hi = extraout_EDX;
  pDVar2 = GetDMScriptRoot();
  *(int *)&pDVar2->submanager->field_0x118 = setind;
  pDVar2 = GetDMScriptRoot();
  *(int *)&pDVar2->submanager->field_0x11c = seasind;
  pDVar2 = GetDMScriptRoot();
  *(int *)&pDVar2->submanager->field_0x120 = watind;
  pDVar2 = GetDMScriptRoot();
  _System_LStrAsg((char **)&pDVar2->submanager->field_0x124,mapinffile);
  pDVar2 = GetDMScriptRoot();
  _System_LStrAsg((char **)&pDVar2->submanager->field_0x128,trigfile);
  pDVar2 = GetDMScriptRoot();
  _System_LStrAsg((char **)&pDVar2->submanager->field_0x12c,sndvolfile);
  pDVar2 = GetDMScriptRoot();
  _System_LStrAsg((char **)&pDVar2->submanager->field_0x130,ambsndfile);
  pDVar2 = GetDMScriptRoot();
  _System_LStrAsg((char **)&pDVar2->submanager->field_0x134,inimachfile);
  pDVar2 = GetDMScriptRoot();
  _System_LStrAsg((char **)&pDVar2->submanager->field_0x138,inimachstate);
  pDVar2 = GetDMScriptRoot();
  _System_LStrAsg((char **)&pDVar2->submanager->field_0x13c,guifile);
  pDVar2 = GetDMScriptRoot();
  _System_LStrAsg((char **)&pDVar2->submanager->field_0x140,guistate);
  pDVar2 = GetDMScriptRoot();
  _System_LStrAsg((char **)&pDVar2->submanager->field_0x144,lightname);
  pDVar2 = GetDMScriptRoot();
  _System_LStrAsg((char **)&pDVar2->submanager->field_0x148,casttype);
  pDVar2 = GetDMScriptRoot();
  pDVar2->submanager->field_0x14c = 1;
  pDVar2 = GetDMScriptRoot();
  _System_LStrClr((char **)&pDVar2->submanager->field_0x150);
  return;
}


// --- GenerateMapNeededExtBorder  @006abbe8  body=468  c=0/3 ---
//   callees: GetDMScriptRoot, _System_LStrAsg, _System_PackInt64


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
  TGameSubManager *pTVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  int extraout_EDX;
  
  pDVar2 = GetDMScriptRoot();
  pDVar2->submanager->generate_needed_flag = 1;
  pDVar2 = GetDMScriptRoot();
  _System_LStrAsg((char **)&pDVar2->submanager->field_0xf4,filename);
  pDVar2 = GetDMScriptRoot();
  _System_LStrAsg((char **)&pDVar2->submanager->field_0xf8,zonename);
  pDVar2 = GetDMScriptRoot();
  _System_LStrAsg((char **)&pDVar2->submanager->field_0xfc,presetname);
  pDVar2 = GetDMScriptRoot();
  pDVar2->submanager->maprequest_width = w;
  pDVar2 = GetDMScriptRoot();
  pDVar2->submanager->maprequest_height = h;
  pDVar2 = GetDMScriptRoot();
  *(int *)&pDVar2->submanager->field_0x108 = c;
  iVar3 = _System_PackInt64(k0,k1);
  pDVar2 = GetDMScriptRoot();
  pTVar1 = pDVar2->submanager;
  pTVar1->maprequest_seed_lo = iVar3;
  pTVar1->maprequest_seed_hi = extraout_EDX;
  pDVar2 = GetDMScriptRoot();
  *(int *)&pDVar2->submanager->field_0x118 = setind;
  pDVar2 = GetDMScriptRoot();
  *(int *)&pDVar2->submanager->field_0x11c = seasind;
  pDVar2 = GetDMScriptRoot();
  *(int *)&pDVar2->submanager->field_0x120 = watind;
  pDVar2 = GetDMScriptRoot();
  _System_LStrAsg((char **)&pDVar2->submanager->field_0x124,mapinffile);
  pDVar2 = GetDMScriptRoot();
  _System_LStrAsg((char **)&pDVar2->submanager->field_0x128,trigfile);
  pDVar2 = GetDMScriptRoot();
  _System_LStrAsg((char **)&pDVar2->submanager->field_0x12c,sndvolfile);
  pDVar2 = GetDMScriptRoot();
  _System_LStrAsg((char **)&pDVar2->submanager->field_0x130,ambsndfile);
  pDVar2 = GetDMScriptRoot();
  _System_LStrAsg((char **)&pDVar2->submanager->field_0x134,inimachfile);
  pDVar2 = GetDMScriptRoot();
  _System_LStrAsg((char **)&pDVar2->submanager->field_0x138,inimachstate);
  pDVar2 = GetDMScriptRoot();
  _System_LStrAsg((char **)&pDVar2->submanager->field_0x13c,guifile);
  pDVar2 = GetDMScriptRoot();
  _System_LStrAsg((char **)&pDVar2->submanager->field_0x140,guistate);
  pDVar2 = GetDMScriptRoot();
  _System_LStrAsg((char **)&pDVar2->submanager->field_0x144,lightname);
  pDVar2 = GetDMScriptRoot();
  _System_LStrAsg((char **)&pDVar2->submanager->field_0x148,casttype);
  pDVar2 = GetDMScriptRoot();
  pDVar2->submanager->field_0x14c = border;
  pDVar2 = GetDMScriptRoot();
  _System_LStrAsg((char **)&pDVar2->submanager->field_0x150,poststate);
  return;
}


// --- GenerateMapRandKey  @006ac244  body=31  c=0/2 ---
//   callees: FUN_00403a0c, _System_UnpackInt64


/* DWS-native: procedure GenerateMapRandKey(var randkey0: Integer; var randkey1: Integer) */

void __stdcall GenerateMapRandKey(int *randkey0,int *randkey1)

{
  int in_lo;
  int _unused_ecx;
  
  in_lo = FUN_00403a0c(0x7fffffff);
  _System_UnpackInt64(randkey0,randkey1,_unused_ecx,in_lo,in_lo >> 0x1f);
  return;
}


// --- GetAbsSoundManagerListenerAsObject  @006bbee0  body=43  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: function GetAbsSoundManagerListenerAsObject : Boolean */

bool __stdcall GetAbsSoundManagerListenerAsObject(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  undefined *puVar3;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  puVar2 = *(undefined **)(*(int *)(puVar2 + 0xc0) + 0x58);
  pDVar1 = GetDMScriptRoot();
  puVar3 = GetUIRootManager((undefined *)pDVar1->submanager);
  return puVar2 == puVar3;
}


// --- GetActiveTrackNodeListIndex  @0068b018  body=21  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetActiveTrackNodeListIndex : Integer */

int __stdcall GetActiveTrackNodeListIndex(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  return *(int *)(*(int *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x5c) + 0x1c);
}


// --- GetAngleToPosition  @0060e924  body=189  c=0/7 ---
//   callees: FUN_004a2a60, FUN_004a3308, FUN_004a3528, FUN_004a6520, FUN_004a67b8, _Vector_Init3Reversed, _Vector_Subtract3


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
  
  _Vector_Init3Reversed(local_38,in_EDX,in_ECX,nulldirz,nulldiry,nulldirx);
  _Vector_Init3Reversed(local_14);
  _Vector_Init3Reversed(local_20);
  _Vector_Subtract3(local_20,local_14,&local_2c);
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


// --- GetAngleViaDirectionByHandle  @0066223c  body=45  c=0/3 ---
//   callees: FUN_007b45d0, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetAngleViaDirectionByHandle(grhandle: Integer): Float */

float __stdcall GetAngleViaDirectionByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = (float)FUN_007b45d0();
  }
  return fVar2;
}


// --- GetAntiAliasing  @006afcd8  body=72  c=0/3 ---
//   callees: FUN_00717998, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function GetAntiAliasing: String */

char * __stdcall GetAntiAliasing(void)

{
  DMScriptRoot *pDVar1;
  uint uVar2;
  char **in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager == (TGameSubManager *)0x0) {
    _System_LStrAsg(in_stack_00000004,*(char **)PTR_PTR_008fbbdc);
  }
  else {
    pDVar1 = GetDMScriptRoot();
    uVar2 = FUN_00717998(pDVar1->submanager);
    _System_LStrAsg(in_stack_00000004,*(char **)(PTR_PTR_008fbbdc + (uVar2 & 0x7f) * 4));
  }
  return (char *)in_stack_00000004;
}


// --- GetAppParamCom  @006b8730  body=73  c=0/3 ---
//   callees: FUN_0089b520, _System_LStrAddRef, _System_LStrClr


/* DWS-native: function GetAppParamCom(cmd: String; first: Integer): Integer */

int __stdcall GetAppParamCom(char *cmd,int first)

{
  char *pcVar1;
  int iVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  iVar2 = first;
  puStack_c = (undefined1 *)0x6b873f;
  _System_LStrAddRef(cmd);
  puStack_10 = &LAB_006b8779;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  if (iVar2 < 1) {
    iVar2 = 1;
  }
  puStack_c = &stack0xfffffffc;
  FUN_0089b520(cmd,iVar2);
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006b8780;
  puStack_10 = (undefined1 *)0x6b8778;
  pcVar1 = _System_LStrClr(&cmd);
  return (int)pcVar1;
}


// --- GetAppParamDef  @006b87ac  body=74  c=0/3 ---
//   callees: FUN_0089b5fc, _System_LStrAddRef, _System_LStrArrayClr


/* DWS-native: function GetAppParamDef(cmd, def: String): String */

char * __stdcall GetAppParamDef(char *cmd,char *def)

{
  char **array_ptr;
  undefined4 *in_FS_OFFSET;
  undefined4 in_stack_0000000c;
  undefined4 uStack_10;
  undefined1 *puStack_c;
  undefined1 *puStack_8;
  
  puStack_8 = (undefined1 *)0x6b87b7;
  _System_LStrAddRef(def);
  puStack_8 = (undefined1 *)0x6b87bf;
  _System_LStrAddRef(in_stack_0000000c);
  puStack_c = &LAB_006b87f6;
  uStack_10 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_10;
  puStack_8 = &stack0xfffffffc;
  FUN_0089b5fc(def,in_stack_0000000c,cmd);
  *in_FS_OFFSET = uStack_10;
  puStack_8 = &LAB_006b87fd;
  array_ptr = &def;
  puStack_c = (undefined1 *)0x6b87f5;
  _System_LStrArrayClr(array_ptr,2);
  return (char *)array_ptr;
}


// --- GetAppParamExist  @006b8728  body=6  c=0/1 ---
//   callees: FUN_0089b514


/* DWS-native: function GetAppParamExist: Boolean */

bool __stdcall GetAppParamExist(void)

{
  bool bVar1;
  
  bVar1 = (bool)FUN_0089b514();
  return bVar1;
}


// --- GetAppParamVal  @006b8788  body=35  c=0/1 ---
//   callees: FUN_0089b5e4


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


// --- GetAppSaveDirectoryPath  @006b4734  body=15  c=0/1 ---
//   callees: FUN_00891ee0


/* DWS-native: function GetAppSaveDirectoryPath: String */

char * __stdcall GetAppSaveDirectoryPath(void)

{
  char *pcVar1;
  undefined4 in_stack_00000004;
  
  pcVar1 = (char *)FUN_00891ee0(in_stack_00000004);
  return pcVar1;
}


// --- GetApplicationFileName  @0061121c  body=22  c=0/1 ---
//   callees: FUN_0047cf44


/* DWS-native: function GetApplicationFileName: string */

char * __stdcall GetApplicationFileName(void)

{
  char *pcVar1;
  undefined4 in_stack_00000004;
  
  pcVar1 = (char *)FUN_0047cf44(*(undefined4 *)PTR_DAT_008fc6ac,in_stack_00000004);
  return pcVar1;
}


// --- GetArrowAngle  @006a9fc8  body=75  c=0/1 ---
//   callees: FUN_00847314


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


// --- GetAvailableResolutionsToActiveParser  @006aeac0  body=595  c=0/9 ---
//   callees: FUN_0047a1c4, FUN_0047a1d0, FUN_0057a700, FUN_00895430, FUN_00895878, FUN_00896e90, FUN_008970b0, FUN_008971c4, ... +1 more


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* DWS-native: function GetAvailableResolutionsToActiveParser(awide: Boolean; aminwidth, aminheight:
   Integer): Boolean */

bool __stdcall GetAvailableResolutionsToActiveParser(bool awide,int aminwidth,int aminheight)

{
  undefined *puVar1;
  DMScriptRoot *pDVar2;
  undefined4 uVar3;
  uint uVar4;
  bool bVar5;
  int iVar6;
  int local_8;
  
  puVar1 = PTR_DAT_008fba08;
  bVar5 = false;
  pDVar2 = GetDMScriptRoot();
  if (*(int *)&pDVar2->field_0x74 != 0) {
    pDVar2 = GetDMScriptRoot();
    FUN_00895878(*(undefined4 *)&pDVar2->field_0x74);
    FUN_0057a700();
    local_8 = *(int *)PTR_DAT_008fbbfc + -1;
    if (0 < local_8) {
      iVar6 = 1;
      do {
        if (((*(char *)(*(int *)puVar1 + 4 + iVar6 * 10) == ' ') &&
            (aminwidth <= (int)(uint)*(ushort *)(*(int *)puVar1 + iVar6 * 10))) &&
           (aminheight <= (int)(uint)*(ushort *)(*(int *)puVar1 + 2 + iVar6 * 10))) {
          if (awide) {
            if ((ABS((float10)*(ushort *)(*(int *)puVar1 + iVar6 * 10) /
                     (float10)*(ushort *)(*(int *)puVar1 + 2 + iVar6 * 10) - _DAT_006aed14) <=
                 _DAT_006aed20) ||
               (ABS((float10)*(ushort *)(*(int *)puVar1 + iVar6 * 10) /
                    (float10)*(ushort *)(*(int *)puVar1 + 2 + iVar6 * 10) - _DAT_006aed2c) <=
                _DAT_006aed20)) {
LAB_006aec2b:
              pDVar2 = GetDMScriptRoot();
              uVar3 = FUN_00895430(*(undefined4 *)&pDVar2->field_0x74,&DAT_006aed40);
              FUN_008970b0(uVar3,"index",iVar6);
              FUN_008970b0(uVar3,"Width",*(undefined2 *)(*(int *)puVar1 + iVar6 * 10));
              FUN_008970b0(uVar3,"Height",*(undefined2 *)(*(int *)puVar1 + 2 + iVar6 * 10));
              FUN_008970b0(uVar3,"ColorDepth",*(undefined1 *)(*(int *)puVar1 + 4 + iVar6 * 10));
              FUN_008970b0(uVar3,"MaxFrequency",*(undefined1 *)(*(int *)puVar1 + 5 + iVar6 * 10));
              FUN_008971c4(uVar3,"Description",*(undefined4 *)(*(int *)puVar1 + 6 + iVar6 * 10));
              uVar4 = FUN_0047a1d0(*(undefined4 *)PTR_DAT_008fcd5c);
              if (uVar4 == *(ushort *)(*(int *)puVar1 + iVar6 * 10)) {
                uVar4 = FUN_0047a1c4(*(undefined4 *)PTR_DAT_008fcd5c);
                if (uVar4 == *(ushort *)(*(int *)puVar1 + 2 + iVar6 * 10)) {
                  FUN_00896e90(uVar3,"Default",CONCAT31((int3)((uint)*(int *)puVar1 >> 8),1));
                }
              }
            }
          }
          else if ((_DAT_006aed20 <=
                    ABS((float10)*(ushort *)(*(int *)puVar1 + iVar6 * 10) /
                        (float10)*(ushort *)(*(int *)puVar1 + 2 + iVar6 * 10) - _DAT_006aed14)) &&
                  (_DAT_006aed20 <=
                   ABS((float10)*(ushort *)(*(int *)puVar1 + iVar6 * 10) /
                       (float10)*(ushort *)(*(int *)puVar1 + 2 + iVar6 * 10) - _DAT_006aed2c)))
          goto LAB_006aec2b;
        }
        iVar6 = iVar6 + 1;
        local_8 = local_8 + -1;
      } while (local_8 != 0);
    }
    bVar5 = true;
  }
  return bVar5;
}


// --- GetBehavioursCanAdd  @006dd5a0  body=74  c=0/4 ---
//   callees: BehaviourClassByName, FUN_006d890c, GetGameObjectBehaviours, thunk_FUN_004047b0


/* DWS-native: function GetBehavioursCanAdd(objhnd: Integer; const classname: String): Boolean */

bool __stdcall GetBehavioursCanAdd(int objhnd,char *classname)

{
  char cVar1;
  undefined1 uVar2;
  undefined *puVar3;
  int iVar4;
  int *piVar5;
  
  puVar3 = BehaviourClassByName(classname);
  iVar4 = FUN_006d890c(objhnd);
  if (((iVar4 != 0) && (puVar3 != (undefined *)0x0)) &&
     (cVar1 = thunk_FUN_004047b0(puVar3,&PTR_FUN_004c66f8), cVar1 != '\0')) {
    piVar5 = (int *)GetGameObjectBehaviours(iVar4);
    uVar2 = (**(code **)(*piVar5 + 0x18))(piVar5,puVar3);
    return (bool)uVar2;
  }
  return false;
}


// --- GetBlendToLightPattern  @00603a6c  body=56  c=0/3 ---
//   callees: FUN_007eb6a4, GetDMScriptRoot, _System_LStrClr


/* DWS-native: function GetBlendToLightPattern : String */

char * __stdcall GetBlendToLightPattern(void)

{
  DMScriptRoot *pDVar1;
  char *pcVar2;
  char **in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager == (TGameSubManager *)0x0) {
    pcVar2 = _System_LStrClr(in_stack_00000004);
  }
  else {
    pDVar1 = GetDMScriptRoot();
    pcVar2 = (char *)FUN_007eb6a4(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x50 + 0x188),
                                  in_stack_00000004);
  }
  return pcVar2;
}


// --- GetBlendToLightPatternInterval  @00603a1c  body=35  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetBlendToLightPatternInterval : Integer */

int __stdcall GetBlendToLightPatternInterval(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    return *(int *)(*(int *)(*(int *)&pDVar1->submanager->field_0x50 + 0x188) + 0x24);
  }
  return 0;
}


// --- GetBoolValueByIndex  @006c3330  body=23  c=0/2 ---
//   callees: FUN_008643a8, GetDMScriptRoot


/* DWS-native: function GetBoolValueByIndex(index: Integer): Boolean */

bool __stdcall GetBoolValueByIndex(int index)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  
  pDVar2 = GetDMScriptRoot();
  uVar1 = FUN_008643a8(pDVar2->exec_context,index);
  return (bool)uVar1;
}


// --- GetBoolValueByName  @006c3254  body=23  c=0/2 ---
//   callees: FUN_0086414c, GetDMScriptRoot


/* DWS-native: function GetBoolValueByName(const name: String): Boolean */

bool __stdcall GetBoolValueByName(char *name)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  
  pDVar2 = GetDMScriptRoot();
  uVar1 = FUN_0086414c(pDVar2->exec_context,name);
  return (bool)uVar1;
}


// --- GetBuildVersion  @0060eadc  body=29  c=0/2 ---
//   callees: GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function GetBuildVersion: String */

char * __stdcall GetBuildVersion(void)

{
  DMScriptRoot *pDVar1;
  char **in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  _System_LStrAsg(in_stack_00000004,*(char **)&pDVar1->submanager->field_0x19c);
  return (char *)in_stack_00000004;
}


// --- GetCastlePlayerBounds  @00698b8c  body=600  c=0/8 ---
//   callees: FUN_0040580c, FUN_004ca7dc, FUN_00749cec, FUN_0074a2b8, FUN_0078e3f4, GetDMScriptRoot, ValidatePlayerHandle, _Collection_Count


/* DWS-native: procedure GetCastlePlayerBounds(plhandle: Integer; var minx, maxx, miny, maxy: Float)
    */

void __stdcall GetCastlePlayerBounds(int plhandle,float *minx,float maxx,float miny,float maxy)

{
  TCollection_Internal *self;
  undefined *puVar1;
  bool bVar2;
  DMScriptRoot *pDVar3;
  TPlayer *pTVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  undefined1 uVar8;
  float10 in_ST0;
  float10 in_ST1;
  float10 in_ST2;
  float10 in_ST3;
  float10 in_ST4;
  float10 in_ST5;
  float10 in_ST6;
  float10 in_ST7;
  int local_14;
  float local_10;
  int local_c;
  
  pDVar3 = GetDMScriptRoot();
  pTVar4 = ValidatePlayerHandle((undefined *)pDVar3,plhandle);
  bVar2 = false;
  if (pTVar4 != (TPlayer *)0x0) {
    *minx = 3.4e+38;
    *(undefined4 *)maxx = 0xff7fc99e;
    *(undefined4 *)miny = 0x7f7fc99e;
    *(undefined4 *)maxy = 0xff7fc99e;
    pDVar3 = GetDMScriptRoot();
    local_14 = _Collection_Count(*(TCollection_Internal **)
                                  (*(int *)&pDVar3->submanager->field_0x168 + 0x30));
    if (-1 < local_14 + -1) {
      uVar8 = local_14 == 0;
      local_c = 0;
      do {
        pDVar3 = GetDMScriptRoot();
        iVar5 = FUN_0074a2b8(*(undefined4 *)(*(int *)&pDVar3->submanager->field_0x168 + 0x30),
                             local_c);
        FUN_0040580c(*(undefined4 *)(iVar5 + 0x14),pTVar4->name);
        if ((bool)uVar8) {
          pDVar3 = GetDMScriptRoot();
          iVar5 = FUN_0074a2b8(*(undefined4 *)(*(int *)&pDVar3->submanager->field_0x168 + 0x30),
                               local_c);
          self = *(TCollection_Internal **)(iVar5 + 0x1c);
          iVar5 = _Collection_Count(self);
          if (iVar5 < 1) {
            local_10 = 0.0;
          }
          else {
            iVar5 = FUN_00749cec(self,0);
            FUN_0078e3f4(pTVar4,*(undefined4 *)(iVar5 + 0x2c));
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
          iVar5 = _Collection_Count(self);
          if (-1 < iVar5 + -1) {
            iVar7 = 0;
            do {
              iVar6 = FUN_00749cec(self,iVar7);
              if (*(float *)(iVar6 + 0x54) < *minx) {
                iVar6 = FUN_00749cec(self,iVar7);
                *minx = *(float *)(iVar6 + 0x54);
              }
              iVar6 = FUN_00749cec(self,iVar7);
              if (*(float *)maxx < *(float *)(iVar6 + 0x54)) {
                iVar6 = FUN_00749cec(self,iVar7);
                *(undefined4 *)maxx = *(undefined4 *)(iVar6 + 0x54);
              }
              iVar6 = FUN_00749cec(self,iVar7);
              if (*(float *)(iVar6 + 0x5c) < *(float *)miny) {
                iVar6 = FUN_00749cec(self,iVar7);
                *(undefined4 *)miny = *(undefined4 *)(iVar6 + 0x5c);
              }
              iVar6 = FUN_00749cec(self,iVar7);
              if (*(float *)maxy < *(float *)(iVar6 + 0x5c)) {
                iVar6 = FUN_00749cec(self,iVar7);
                *(undefined4 *)maxy = *(undefined4 *)(iVar6 + 0x5c);
              }
              iVar7 = iVar7 + 1;
              iVar5 = iVar5 + -1;
            } while (iVar5 != 0);
          }
          *minx = *minx - local_10;
          *(float *)maxx = *(float *)maxx + local_10;
          *(float *)miny = *(float *)miny - local_10;
          *(float *)maxy = *(float *)maxy + local_10;
          bVar2 = true;
          in_ST7 = in_ST6;
        }
        local_c = local_c + 1;
        local_14 = local_14 + -1;
        uVar8 = local_14 == 0;
      } while (!(bool)uVar8);
    }
  }
  if (!bVar2) {
    pDVar3 = GetDMScriptRoot();
    puVar1 = pDVar3->submanager->path_pool_holder;
    iVar5 = *(int *)(puVar1 + 8);
    *minx = (float)-iVar5 / 2.0;
    *(float *)maxx = (float)iVar5 / 2.0;
    iVar5 = *(int *)(puVar1 + 0xc);
    *(float *)miny = (float)-iVar5 / 2.0;
    *(float *)maxy = (float)iVar5 / 2.0;
  }
  return;
}


// --- GetCastlePlayerOuterBarbakanHandle  @00698de8  body=1199  c=0/20 ---
//   callees: FUN_0040580c, FUN_004a215c, FUN_004a328c, FUN_004a359c, FUN_004ca3b8, FUN_004ca7dc, FUN_0050dff8, FUN_005103e0, ... +12 more


/* DWS-native: function GetCastlePlayerOuterBarbakanHandle(plhandle: Integer): Integer */

int __stdcall GetCastlePlayerOuterBarbakanHandle(int plhandle)

{
  bool bVar1;
  float10 fVar2;
  char cVar3;
  DMScriptRoot *pDVar4;
  int iVar5;
  int iVar6;
  undefined *puVar7;
  uint uVar8;
  undefined4 *puVar9;
  int idx;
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
  TCollection_Internal *local_30;
  int local_2c;
  char local_25;
  float local_24;
  float local_20;
  float local_1c;
  float local_18;
  int local_14;
  int local_10;
  TPlayer *local_c;
  int local_8;
  
  pDVar4 = GetDMScriptRoot();
  local_c = ValidatePlayerHandle((undefined *)pDVar4,plhandle);
  local_8 = 0;
  if (local_c != (TPlayer *)0x0) {
    pDVar4 = GetDMScriptRoot();
    puVar7 = pDVar4->submanager->path_pool_holder;
    local_a8 = (float)-*(int *)(puVar7 + 8);
    local_ac = (float)-*(int *)(puVar7 + 0xc);
    _Vector_Init3Reversed_Alt(local_a4);
    local_a8 = (float)-*(int *)(puVar7 + 8);
    _Vector_Init3Reversed_Alt(local_98);
    _Vector_Init3Reversed_Alt(local_8c);
    local_a8 = (float)-*(int *)(puVar7 + 0xc);
    fVar12 = in_ST6;
    _Vector_Init3Reversed_Alt(local_80);
    local_24 = -1.0;
    pDVar4 = GetDMScriptRoot();
    local_2c = _Collection_Count(*(TCollection_Internal **)
                                  (*(int *)&pDVar4->submanager->field_0x168 + 0x30));
    if (-1 < local_2c + -1) {
      uVar10 = local_2c == 0;
      local_10 = 0;
      do {
        pDVar4 = GetDMScriptRoot();
        iVar5 = FUN_0074a2b8(*(undefined4 *)(*(int *)&pDVar4->submanager->field_0x168 + 0x30),
                             local_10);
        FUN_0040580c(*(undefined4 *)(iVar5 + 0x14),local_c->name);
        if ((bool)uVar10) {
          pDVar4 = GetDMScriptRoot();
          iVar5 = FUN_0074a2b8(*(undefined4 *)(*(int *)&pDVar4->submanager->field_0x168 + 0x30),
                               local_10);
          local_30 = *(TCollection_Internal **)(iVar5 + 0x1c);
          iVar5 = _Collection_Count(local_30);
          if (-1 < iVar5 + -1) {
            local_14 = 0;
            local_34 = iVar5;
            do {
              iVar5 = FUN_00749cec(local_30,local_14);
              if (*(char *)(iVar5 + 0x30) == '\x02') {
                local_25 = '\0';
                iVar5 = FUN_00749cec(local_30,local_14);
                iVar6 = FUN_0078e3f4(local_c,*(undefined4 *)(iVar5 + 0x2c));
                pDVar4 = GetDMScriptRoot();
                iVar5 = *(int *)(*(int *)(*(int *)&pDVar4->submanager->field_0x168 + 0x7c) + 0xc);
                if (-1 < iVar5 + -1) {
                  idx = 0;
                  fVar11 = in_ST3;
                  fVar2 = in_ST5;
                  local_38 = iVar5;
                  do {
                    in_ST5 = fVar12;
                    in_ST3 = fVar2;
                    pDVar4 = GetDMScriptRoot();
                    puVar7 = _Collection_GetItem(*(TCollection_Internal **)
                                                  (*(int *)&pDVar4->submanager->field_0x168 + 0x7c),
                                                 idx);
                    _TTransform_CopyPositionTo(*(undefined4 *)(iVar6 + 0x44),local_b8);
                    FUN_005103e0(puVar7 + 0x14,local_b8);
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
                      _TTransform_CopyPositionTo(*(undefined4 *)(iVar6 + 0x44),local_b8);
                      in_ST1 = in_ST3;
                      in_ST3 = in_ST5;
                      in_ST5 = fVar12;
                      FUN_005103e0(puVar7 + 0x20,local_b8);
                      local_ac = (float)in_ST0;
                      in_ST0 = in_ST2;
                      in_ST2 = in_ST4;
                      in_ST4 = in_ST6;
                      in_ST6 = in_ST5;
                      FUN_004ca7dc(iVar6);
                      fVar12 = in_ST6;
                      if (fVar11 <= (float10)local_ac) {
                        _Vector_Subtract3(puVar7 + 0x14,puVar7 + 0x20,local_44);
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
                        _Vector_Scale3(local_44,local_b8);
                        _Vector_Add3(puVar7 + 0x14,local_b8,&local_50);
                        FUN_004ca7dc(iVar6);
                        _Vector_Scale3(local_44,local_b8);
                        _Vector_Add3(puVar7 + 0x20,local_b8,&local_5c);
                        _TTransform_CopyPositionTo(*(undefined4 *)(iVar6 + 0x44),local_68);
                        FUN_004ca3b8(iVar6,local_c8);
                        FUN_004a215c(local_c8,local_44);
                        FUN_004a359c(local_44);
                        local_40 = 0;
                        FUN_004a328c(local_44);
                        pDVar4 = GetDMScriptRoot();
                        puVar7 = pDVar4->submanager->path_pool_holder;
                        local_a8 = (float)(*(int *)(puVar7 + 8) + *(int *)(puVar7 + 0xc));
                        fVar12 = in_ST6;
                        _Vector_Scale3(local_44,local_b8);
                        _Vector_Add3(local_68,local_b8,local_74);
                        cVar3 = FUN_0050dff8(&local_18,&local_1c);
                        if (cVar3 != '\0') {
                          local_25 = '\x01';
                          break;
                        }
                      }
                    }
                    idx = idx + 1;
                    local_38 = local_38 + -1;
                    fVar11 = in_ST3;
                    fVar2 = in_ST5;
                  } while (local_38 != 0);
                }
                if (local_25 == '\0') {
                  local_20 = 0.0;
                  iVar5 = 0;
                  puVar9 = local_a4;
                  do {
                    local_50 = *puVar9;
                    local_4c = puVar9[1];
                    local_48 = puVar9[2];
                    uVar8 = iVar5 + 1U & 0x80000003;
                    if ((int)uVar8 < 0) {
                      uVar8 = (uVar8 - 1 | 0xfffffffc) + 1;
                    }
                    local_5c = local_a4[uVar8 * 3];
                    local_58 = local_a4[uVar8 * 3 + 1];
                    local_54 = local_a4[uVar8 * 3 + 2];
                    cVar3 = FUN_0050dff8(&local_18,&local_1c);
                    if (cVar3 != '\0') {
                      local_20 = SQRT((local_18 - local_68[0]) * (local_18 - local_68[0]) +
                                      (local_1c - local_60) * (local_1c - local_60));
                      in_ST6 = in_ST5;
                      break;
                    }
                    iVar5 = iVar5 + 1;
                    puVar9 = puVar9 + 3;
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


// --- GetCirclesCountAroundCircle  @0060eb34  body=18  c=0/1 ---
//   callees: FUN_005106b4


/* DWS-native: function GetCirclesCountAroundCircle(const insideradius, outsideradius: Float):
   Integer */

int __stdcall GetCirclesCountAroundCircle(float insideradius,float outsideradius)

{
  int iVar1;
  
  iVar1 = FUN_005106b4();
  return iVar1;
}


// --- GetClimaticZoneIndexByParams  @006b189c  body=48  c=0/2 ---
//   callees: FUN_00731c38, GetDMScriptRoot


/* DWS-native: function GetClimaticZoneIndexByParams(const tile: Integer): Integer */

int __stdcall GetClimaticZoneIndexByParams(int tile)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager == (TGameSubManager *)0x0) {
    iVar2 = -1;
  }
  else {
    pDVar1 = GetDMScriptRoot();
    iVar2 = FUN_00731c38(*(undefined4 *)&pDVar1->submanager->mapgen_state[1].field_0xc,tile);
  }
  return iVar2;
}


// --- GetClipCursor  @006b881c  body=15  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetClipCursor: boolean */

bool __stdcall GetClipCursor(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  return (bool)pDVar1->submanager->field_0x1d0;
}


// --- GetCoreVersion  @0060eb1c  body=6  c=0/0 ---


/* DWS-native: function GetCoreVersion: Integer */

int __stdcall GetCoreVersion(void)

{
  return 1;
}


// --- GetDEPExcepted  @00611268  body=8  c=0/0 ---


/* DWS-native: function GetDEPExcepted: boolean */

bool __stdcall GetDEPExcepted(void)

{
  return (bool)*PTR_DAT_008fbadc;
}


// --- GetDOFEnable  @006afafc  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: function GetDOFEnable(): Boolean */

bool __stdcall GetDOFEnable(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
    return (bool)puVar2[0x160];
  }
  return false;
}


// --- GetDateTimeManagerEnabled  @006af9b4  body=9  c=0/1 ---
//   callees: FUN_00872ce4


/* DWS-native: function GetDateTimeManagerEnabled: Boolean */

bool __stdcall GetDateTimeManagerEnabled(void)

{
  int iVar1;
  
  iVar1 = FUN_00872ce4();
  return (bool)*(undefined1 *)(iVar1 + 0x1c);
}


// --- GetDay  @006a90d4  body=36  c=0/3 ---
//   callees: FUN_00705db4, FUN_00872ed4, GetDMScriptRoot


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


// --- GetDecalsInArea  @006b1b1c  body=202  c=0/6 ---
//   callees: FUN_008231c0, FUN_0089de54, GetDMScriptRoot, GetSoundManager, _Collection_GetItem, _System_IsClass


/* DWS-native: procedure GetDecalsInArea(const x, y: Integer; const rad: Float) */

void __stdcall GetDecalsInArea(int x,int y,float rad)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *puVar3;
  undefined4 extraout_ECX;
  int idx;
  float fVar4;
  float fVar5;
  
  pDVar2 = GetDMScriptRoot();
  if (pDVar2->submanager == (TGameSubManager *)0x0) {
    pDVar2 = GetDMScriptRoot();
    (**(code **)(**(int **)&pDVar2->field_0x54 + 0x48))();
  }
  else {
    pDVar2 = GetDMScriptRoot();
    (**(code **)(**(int **)&pDVar2->field_0x54 + 0x48))();
    fVar5 = (float)x + 0.5;
    fVar4 = (float)y + 0.5;
    pDVar2 = GetDMScriptRoot();
    puVar3 = GetSoundManager((undefined *)pDVar2->submanager);
    pDVar2 = GetDMScriptRoot();
    FUN_008231c0(puVar3,*(undefined4 *)&pDVar2->field_0x54,extraout_ECX,rad,fVar4,fVar5);
    pDVar2 = GetDMScriptRoot();
    idx = *(int *)(*(int *)&pDVar2->field_0x54 + 0xc) + -1;
    if (-1 < idx) {
      do {
        pDVar2 = GetDMScriptRoot();
        puVar3 = _Collection_GetItem(*(TCollection_Internal **)&pDVar2->field_0x54,idx);
        if (puVar3 == (undefined *)0x0) {
LAB_006b1bbd:
          pDVar2 = GetDMScriptRoot();
          FUN_0089de54(*(undefined4 *)&pDVar2->field_0x54,idx);
        }
        else {
          pDVar2 = GetDMScriptRoot();
          puVar3 = _Collection_GetItem(*(TCollection_Internal **)&pDVar2->field_0x54,idx);
          bVar1 = _System_IsClass(puVar3,(undefined *)&PTR_FUN_00809788);
          if (!bVar1) goto LAB_006b1bbd;
        }
        idx = idx + -1;
      } while (idx != -1);
    }
  }
  return;
}


// --- GetDelimiterStringByIndex  @0060f62c  body=29  c=0/1 ---
//   callees: FUN_0089b0b8


/* DWS-native: function GetDelimiterStringByIndex(const value: String; const delimiter, quotechar:
   Char; index: Integer): String */

char * __stdcall GetDelimiterStringByIndex(char *value,int delimiter,int quotechar,int index)

{
  char *pcVar1;
  
  pcVar1 = (char *)FUN_0089b0b8(delimiter,(undefined1)quotechar,(undefined1)index,value);
  return pcVar1;
}


// --- GetDelimiterStringCount  @0060f614  body=21  c=0/1 ---
//   callees: FUN_0089afc0


/* DWS-native: function GetDelimiterStringCount(const value: String; const delimiter, quotechar:
   Char): Integer */

int __stdcall GetDelimiterStringCount(char *value,int delimiter,int quotechar)

{
  int iVar1;
  
  iVar1 = FUN_0089afc0(value,(undefined1)delimiter,(undefined1)quotechar);
  return iVar1;
}


// --- GetDetectClassInstance  @0060fdc8  body=25  c=0/2 ---
//   callees: FUN_007064cc, GetDMScriptRoot


/* DWS-native: function GetDetectClassInstance(const hnd: Integer): Boolean */

bool __stdcall GetDetectClassInstance(int hnd)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_007064cc(pDVar1,hnd);
  return iVar2 != 0;
}


// --- GetDetectClassName  @0060fd7c  body=76  c=0/5 ---
//   callees: FUN_004044c4, FUN_00405664, FUN_007064cc, GetDMScriptRoot, _System_LStrClr


/* DWS-native: function GetDetectClassName(const hnd: Integer): String */

char * __stdcall GetDetectClassName(int hnd)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  undefined1 local_104 [256];
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_007064cc(pDVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = _System_LStrClr((char **)hnd);
  }
  else {
    FUN_004044c4(iVar2,local_104);
    pcVar3 = (char *)FUN_00405664(hnd,local_104);
  }
  return pcVar3;
}


// --- GetDisplayMode  @006aee3c  body=42  c=0/2 ---
//   callees: GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function GetDisplayMode: String */

char * __stdcall GetDisplayMode(void)

{
  DMScriptRoot *pDVar1;
  char **in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  _System_LStrAsg(in_stack_00000004,
                  *(char **)(PTR_PTR_008fc354 +
                            (uint)*(byte *)(*(int *)&pDVar1->submanager->field_0x50 + 0x19c) * 4));
  return (char *)in_stack_00000004;
}


// --- GetEffectsCanAdd  @006dd5ec  body=74  c=0/4 ---
//   callees: BehaviourClassByName, FUN_004cc430, FUN_006d890c, thunk_FUN_004047b0


/* DWS-native: function GetEffectsCanAdd(objhnd: Integer; const classname: String): Boolean */

bool __stdcall GetEffectsCanAdd(int objhnd,char *classname)

{
  char cVar1;
  undefined1 uVar2;
  undefined *puVar3;
  int iVar4;
  int *piVar5;
  
  puVar3 = BehaviourClassByName(classname);
  iVar4 = FUN_006d890c(objhnd);
  if (((iVar4 != 0) && (puVar3 != (undefined *)0x0)) &&
     (cVar1 = thunk_FUN_004047b0(puVar3,&PTR_FUN_004c66f8), cVar1 != '\0')) {
    piVar5 = (int *)FUN_004cc430(iVar4);
    uVar2 = (**(code **)(*piVar5 + 0x18))(piVar5,puVar3);
    return (bool)uVar2;
  }
  return false;
}


// --- GetFOWLOSData  @006b8524  body=54  c=0/3 ---
//   callees: FUN_00762324, GetDMScriptRoot, GetUIRootManager


/* DWS-native: function GetFOWLOSData(x, z: Float): Integer */

int __stdcall GetFOWLOSData(float x,float z)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  int iVar3;
  undefined4 extraout_ECX;
  undefined4 extraout_EDX;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  iVar3 = FUN_00762324(*(undefined4 *)(*(int *)(puVar2 + 0x118) + 200),extraout_EDX,extraout_ECX,z,x
                      );
  if (iVar3 == 0) {
    iVar3 = 0;
  }
  else {
    iVar3 = *(int *)(iVar3 + 0x18);
  }
  return iVar3;
}


// --- GetFXAAEnable  @006afb94  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: function GetFXAAEnable(): Boolean */

bool __stdcall GetFXAAEnable(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
    return (bool)puVar2[0x162];
  }
  return false;
}


// --- GetFloatValueByIndex  @006c32c0  body=32  c=0/2 ---
//   callees: FUN_00864238, GetDMScriptRoot


/* DWS-native: function GetFloatValueByIndex(index: Integer): Float */

float __stdcall GetFloatValueByIndex(int index)

{
  DMScriptRoot *pDVar1;
  float fVar2;
  
  pDVar1 = GetDMScriptRoot();
  fVar2 = (float)FUN_00864238(pDVar1->exec_context,index);
  return fVar2;
}


// --- GetFloatValueByName  @006c31c4  body=32  c=0/2 ---
//   callees: FUN_00863fdc, GetDMScriptRoot


/* DWS-native: function GetFloatValueByName(const name: String): Float */

float __stdcall GetFloatValueByName(char *name)

{
  DMScriptRoot *pDVar1;
  float fVar2;
  
  pDVar1 = GetDMScriptRoot();
  fVar2 = (float)FUN_00863fdc(pDVar1->exec_context,name);
  return fVar2;
}


// --- GetFogEnable  @006b4744  body=23  c=0/2 ---
//   callees: FUN_0057c968, GetDMScriptRoot


/* DWS-native: function GetFogEnable: Boolean */

bool __stdcall GetFogEnable(void)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0057c968(*(undefined4 *)&pDVar1->submanager->field_0x54);
  return (bool)*(undefined1 *)(iVar2 + 0x111);
}


// --- GetFormatFontFamilyCount  @0067d220  body=53  c=0/4 ---
//   callees: FUN_0053c20c, FUN_005a4734, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GetFormatFontFamilyCount(const fontname: String): Integer */

int __stdcall GetFormatFontFamilyCount(char *fontname)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  int iVar3;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  iVar3 = FUN_005a4734(*(undefined4 *)(puVar2 + 0x26c),fontname);
  if (iVar3 == 0) {
    iVar3 = 0;
  }
  else {
    iVar3 = FUN_0053c20c(*(undefined4 *)(*(int *)(iVar3 + 0xc) + 0x4c));
  }
  return iVar3;
}


// --- GetFormatFontFamilyIndexByStyle  @0067d2e8  body=54  c=0/4 ---
//   callees: FUN_0053d0f0, FUN_005a4734, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GetFormatFontFamilyIndexByStyle(const fontname: String; const style:
   String): Integer */

int __stdcall GetFormatFontFamilyIndexByStyle(char *fontname,char *style)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  int iVar3;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  iVar3 = FUN_005a4734(*(undefined4 *)(puVar2 + 0x26c),fontname);
  if (iVar3 == 0) {
    iVar3 = -1;
  }
  else {
    iVar3 = FUN_0053d0f0(*(undefined4 *)(iVar3 + 0xc),style);
  }
  return iVar3;
}


// --- GetFormatFontFamilyNameByIndex  @0067d258  body=69  c=0/5 ---
//   callees: FUN_0053cff8, FUN_005a4734, GetDMScriptRoot, GetGUIRoot, _System_LStrClr


/* DWS-native: function GetFormatFontFamilyNameByIndex(const fontname: String; const idx: Integer):
   String */

char * __stdcall GetFormatFontFamilyNameByIndex(char *fontname,int idx)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  int iVar3;
  char *pcVar4;
  undefined4 in_stack_0000000c;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  iVar3 = FUN_005a4734(*(undefined4 *)(puVar2 + 0x26c),idx);
  if (iVar3 == 0) {
    pcVar4 = _System_LStrClr((char **)fontname);
  }
  else {
    pcVar4 = (char *)FUN_0053cff8(*(undefined4 *)(iVar3 + 0xc),in_stack_0000000c,fontname);
  }
  return pcVar4;
}


// --- GetFormatFontFamilyNameByStyle  @0067d320  body=69  c=0/5 ---
//   callees: FUN_0053d13c, FUN_005a4734, GetDMScriptRoot, GetGUIRoot, _System_LStrClr


/* DWS-native: function GetFormatFontFamilyNameByStyle(const fontname: String; const style: String):
   String */

char * __stdcall GetFormatFontFamilyNameByStyle(char *fontname,char *style)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  int iVar3;
  char *pcVar4;
  undefined4 in_stack_0000000c;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  iVar3 = FUN_005a4734(*(undefined4 *)(puVar2 + 0x26c),style);
  if (iVar3 == 0) {
    pcVar4 = _System_LStrClr((char **)fontname);
  }
  else {
    pcVar4 = (char *)FUN_0053d13c(*(undefined4 *)(iVar3 + 0xc),in_stack_0000000c,fontname);
  }
  return pcVar4;
}


// --- GetFormatFontFamilyStyleByIndex  @0067d2a0  body=69  c=0/5 ---
//   callees: FUN_0053d040, FUN_005a4734, GetDMScriptRoot, GetGUIRoot, _System_LStrClr


/* DWS-native: function GetFormatFontFamilyStyleByIndex(const fontname: String; const idx: Integer):
   String */

char * __stdcall GetFormatFontFamilyStyleByIndex(char *fontname,int idx)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  int iVar3;
  char *pcVar4;
  undefined4 in_stack_0000000c;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  iVar3 = FUN_005a4734(*(undefined4 *)(puVar2 + 0x26c),idx);
  if (iVar3 == 0) {
    pcVar4 = _System_LStrClr((char **)fontname);
  }
  else {
    pcVar4 = (char *)FUN_0053d040(*(undefined4 *)(iVar3 + 0xc),in_stack_0000000c,fontname);
  }
  return pcVar4;
}


// --- GetFormatMap  @006b6438  body=15  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetFormatMap: Integer */

int __stdcall GetFormatMap(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  return *(int *)&pDVar1->submanager->field_0x1bc;
}


// --- GetFriendPlayerHandleByIndex  @00694fd8  body=99  c=0/6 ---
//   callees: FUN_0078e380, FUN_0078eb70, GetDMScriptRoot, GetPlayersCollection, ValidatePlayerHandle, _PlayersCollection_FindByName


/* DWS-native: function GetFriendPlayerHandleByIndex(playerhandle: Integer; index: Integer): Integer
    */

int __stdcall GetFriendPlayerHandleByIndex(int playerhandle,int index)

{
  undefined4 uVar1;
  TGameSubManager *pTVar2;
  undefined *puVar3;
  DMScriptRoot *root;
  TPlayer *pTVar4;
  int iVar5;
  int iVar6;
  
  iVar6 = 0;
  pTVar2 = (TGameSubManager *)GetDMScriptRoot();
  puVar3 = GetPlayersCollection(pTVar2);
  if (puVar3 != (undefined *)0x0) {
    root = GetDMScriptRoot();
    pTVar4 = ValidatePlayerHandle((undefined *)root,playerhandle);
    if ((pTVar4 != (TPlayer *)0x0) && (-1 < index)) {
      iVar5 = FUN_0078eb70(pTVar4);
      if (index < iVar5) {
        iVar6 = FUN_0078e380(pTVar4,index);
        uVar1 = *(undefined4 *)(iVar6 + 0xc);
        pTVar2 = (TGameSubManager *)GetDMScriptRoot();
        puVar3 = GetPlayersCollection(pTVar2);
        iVar6 = _PlayersCollection_FindByName(puVar3,uVar1);
      }
    }
  }
  return iVar6;
}


// --- GetGRHandleByIndex  @00660ee8  body=75  c=0/5 ---
//   callees: FUN_007c00f0, GetDMScriptRoot, GetPlayersCollection, _GroupStruct_GetHandle, _PlayersCollection_FindByName


/* DWS-native: function GetGRHandleByIndex(const playername: String; groupindex: Integer): Integer
    */

int __stdcall GetGRHandleByIndex(char *playername,int groupindex)

{
  TGameSubManager *pTVar1;
  undefined *puVar2;
  int iVar3;
  
  pTVar1 = (TGameSubManager *)GetDMScriptRoot();
  puVar2 = GetPlayersCollection(pTVar1);
  if (puVar2 == (undefined *)0x0) {
    iVar3 = 0;
  }
  else {
    pTVar1 = (TGameSubManager *)GetDMScriptRoot();
    puVar2 = GetPlayersCollection(pTVar1);
    iVar3 = _PlayersCollection_FindByName(puVar2,playername);
  }
  if (iVar3 == 0) {
    iVar3 = 0;
  }
  else {
    iVar3 = FUN_007c00f0(*(undefined4 *)(iVar3 + 0x30),groupindex);
  }
  if (iVar3 == 0) {
    iVar3 = 0;
  }
  else {
    iVar3 = _GroupStruct_GetHandle();
  }
  return iVar3;
}


// --- GetGRHandleByPlayerHandleByIndex  @00660f34  body=70  c=0/5 ---
//   callees: FUN_007c00f0, GetDMScriptRoot, GetPlayersCollection, ValidatePlayerHandle, _GroupStruct_GetHandle


/* DWS-native: function GetGRHandleByPlayerHandleByIndex(playerhandle: Integer; groupindex:
   Integer): Integer */

int __stdcall GetGRHandleByPlayerHandleByIndex(int playerhandle,int groupindex)

{
  TGameSubManager *submanager;
  undefined *puVar1;
  DMScriptRoot *root;
  TPlayer *pTVar2;
  int iVar3;
  
  submanager = (TGameSubManager *)GetDMScriptRoot();
  puVar1 = GetPlayersCollection(submanager);
  if (puVar1 == (undefined *)0x0) {
    pTVar2 = (TPlayer *)0x0;
  }
  else {
    root = GetDMScriptRoot();
    pTVar2 = ValidatePlayerHandle((undefined *)root,playerhandle);
  }
  if (pTVar2 == (TPlayer *)0x0) {
    iVar3 = 0;
  }
  else {
    iVar3 = FUN_007c00f0(*(undefined4 *)&pTVar2->field_0x30,groupindex);
  }
  if (iVar3 == 0) {
    iVar3 = 0;
  }
  else {
    iVar3 = _GroupStruct_GetHandle();
  }
  return iVar3;
}


// --- GetGUPProgressBarFullScreen  @00676510  body=26  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: function GetGUPProgressBarFullScreen(): Boolean */

bool __stdcall GetGUPProgressBarFullScreen(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  return (bool)*(undefined1 *)(*(int *)(puVar2 + 0x13c) + 0x28c);
}


// --- GetGlobalMapGeneratorRandomKey  @006ac2b4  body=44  c=0/2 ---
//   callees: GetDMScriptRoot, _System_UnpackInt64


/* DWS-native: procedure GetGlobalMapGeneratorRandomKey(var randkey0: Integer; var randkey1:
   Integer) */

void __stdcall GetGlobalMapGeneratorRandomKey(int *randkey0,int *randkey1)

{
  GlobalMapGenState *pGVar1;
  DMScriptRoot *pDVar2;
  int _unused_ecx;
  
  pDVar2 = GetDMScriptRoot();
  pGVar1 = pDVar2->submanager->global_mapgen_state;
  _System_UnpackInt64(randkey0,randkey1,_unused_ecx,pGVar1->seed_lo,pGVar1->seed_hi);
  return;
}


// --- GetGroupsListCount  @00664cc8  body=12  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetGroupsListCount: Integer */

int __stdcall GetGroupsListCount(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  return *(int *)(*(int *)&pDVar1->field_0x60 + 0xc);
}


// --- GetGroupsListGroupHandleByIndex  @00664cd4  body=53  c=0/3 ---
//   callees: GetDMScriptRoot, _Collection_GetItem, _GroupStruct_GetHandle


/* DWS-native: function GetGroupsListGroupHandleByIndex(aindex: Integer): Integer */

int __stdcall GetGroupsListGroupHandleByIndex(int aindex)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  if ((-1 < aindex) &&
     (pDVar1 = GetDMScriptRoot(), aindex < *(int *)(*(int *)&pDVar1->field_0x60 + 0xc))) {
    pDVar1 = GetDMScriptRoot();
    _Collection_GetItem(*(TCollection_Internal **)&pDVar1->field_0x60,aindex);
    iVar2 = _GroupStruct_GetHandle();
    return iVar2;
  }
  return 0;
}


// --- GetGroupsListInArea  @00664c44  body=126  c=0/3 ---
//   callees: FUN_00823ca4, GetDMScriptRoot, GetSoundManager


/* DWS-native: procedure GetGroupsListInArea(x: Float; y: Float; width: Float; height: Float) */

void __stdcall GetGroupsListInArea(float x,float y,float width,float height)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  float fVar3;
  float fVar4;
  float fVar5;
  float fVar6;
  
  pDVar1 = GetDMScriptRoot();
  (**(code **)(**(int **)&pDVar1->field_0x60 + 0x48))();
  fVar6 = x - width / 2.0;
  fVar5 = y - height / 2.0;
  fVar4 = width / 2.0 + x;
  fVar3 = height / 2.0 + y;
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetSoundManager((undefined *)pDVar1->submanager);
  pDVar1 = GetDMScriptRoot();
  FUN_00823ca4(puVar2,*(undefined4 *)&pDVar1->field_0x60,0,fVar3,fVar4,fVar5,fVar6);
  return;
}


// --- GetHandleEditManagerPickedObjects  @006b7d54  body=134  c=0/4 ---
//   callees: FUN_0075df14, GetDMScriptRoot, _GroupStruct_GetHandle, _System_IsClass


/* DWS-native: function GetHandleEditManagerPickedObjects(const index: Integer): Integer */

int __stdcall GetHandleEditManagerPickedObjects(int index)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = FUN_0075df14(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x64 + 0x164),index);
  if (iVar3 != 0) {
    pDVar2 = GetDMScriptRoot();
    obj = (undefined *)
          FUN_0075df14(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x64 + 0x164),index);
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_007af634);
    if (bVar1) {
      pDVar2 = GetDMScriptRoot();
      FUN_0075df14(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x64 + 0x164),index);
      iVar3 = _GroupStruct_GetHandle();
      return iVar3;
    }
  }
  pDVar2 = GetDMScriptRoot();
  iVar3 = FUN_0075df14(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x64 + 0x164),index);
  return iVar3;
}


// --- GetHandleGameManagerPickedObjects  @006b7df4  body=134  c=0/4 ---
//   callees: FUN_0075df14, GetDMScriptRoot, _GroupStruct_GetHandle, _System_IsClass


/* DWS-native: function GetHandleGameManagerPickedObjects(const index: Integer): Integer */

int __stdcall GetHandleGameManagerPickedObjects(int index)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = FUN_0075df14(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x68 + 0xf0),index);
  if (iVar3 != 0) {
    pDVar2 = GetDMScriptRoot();
    obj = (undefined *)
          FUN_0075df14(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x68 + 0xf0),index);
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_007af634);
    if (bVar1) {
      pDVar2 = GetDMScriptRoot();
      FUN_0075df14(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x68 + 0xf0),index);
      iVar3 = _GroupStruct_GetHandle();
      return iVar3;
    }
  }
  pDVar2 = GetDMScriptRoot();
  iVar3 = FUN_0075df14(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x68 + 0xf0),index);
  return iVar3;
}


// --- GetHardwareCPUInfo  @006108d0  body=102  c=0/1 ---
//   callees: FUN_00607a04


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


// --- GetHardwareRAMInfo  @00610938  body=122  c=0/2 ---
//   callees: FUN_0040673c, FUN_00607b60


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


// --- GetHeightData  @006b31c4  body=313  c=0/4 ---
//   callees: FUN_004a6b30, FUN_007101f8, FUN_0082edcc, GetDMScriptRoot


/* DWS-native: function GetHeightData(const x, y: Integer): Float */

float __stdcall GetHeightData(int x,int y)

{
  uint uVar1;
  char cVar2;
  DMScriptRoot *pDVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  float fVar7;
  
  pDVar3 = GetDMScriptRoot();
  if (pDVar3->submanager != (TGameSubManager *)0x0) {
    GetDMScriptRoot();
    GetDMScriptRoot();
    cVar2 = FUN_004a6b30();
    if (cVar2 != '\0') {
      GetDMScriptRoot();
      GetDMScriptRoot();
      cVar2 = FUN_004a6b30();
      if (cVar2 != '\0') {
        pDVar3 = GetDMScriptRoot();
        uVar1 = *(uint *)(pDVar3->submanager->path_pool_holder + 8);
        iVar4 = (int)uVar1 >> 1;
        if (iVar4 < 0) {
          iVar4 = iVar4 + (uint)((uVar1 & 1) != 0);
        }
        pDVar3 = GetDMScriptRoot();
        uVar1 = *(uint *)(pDVar3->submanager->path_pool_holder + 0xc);
        iVar5 = (int)uVar1 >> 1;
        if (iVar5 < 0) {
          iVar5 = iVar5 + (uint)((uVar1 & 1) != 0);
        }
        pDVar3 = GetDMScriptRoot();
        iVar6 = FUN_007101f8(pDVar3->submanager);
        fVar7 = (float)FUN_0082edcc(*(undefined4 *)(iVar6 + 200),x + iVar4,iVar5 - y);
        return fVar7;
      }
    }
    pDVar3 = (DMScriptRoot *)0x0;
  }
  return (float)pDVar3;
}


// --- GetHighlightRenderSettings  @006e055c  body=214  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure GetHighlightRenderSettings(var size, dirx, diry, dirz: Float; var texs:
   Integer; var scaling, visible: Boolean) */

void __stdcall
GetHighlightRenderSettings
          (float *size,float dirx,float diry,float dirz,int *texs,bool *scaling,bool visible)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  undefined3 in_stack_0000001d;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  *size = *(float *)(*(int *)(puVar2 + 0xec) + 0xa0);
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  *(undefined4 *)dirx = *(undefined4 *)(*(int *)(puVar2 + 0xec) + 0xa4);
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  *(undefined4 *)diry = *(undefined4 *)(*(int *)(puVar2 + 0xec) + 0xa8);
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  *(undefined4 *)dirz = *(undefined4 *)(*(int *)(puVar2 + 0xec) + 0xac);
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  *texs = *(int *)(*(int *)(puVar2 + 0xec) + 0xb4);
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  *scaling = *(bool *)(*(int *)(puVar2 + 0xec) + 0xb0);
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  *_visible = *(undefined1 *)(*(int *)(puVar2 + 0xec) + 100);
  return;
}


// --- GetHour  @006a9120  body=36  c=0/3 ---
//   callees: FUN_00705db4, FUN_00872ee0, GetDMScriptRoot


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


// --- GetIndexByName  @006c3380  body=26  c=0/2 ---
//   callees: FUN_00865338, GetDMScriptRoot


/* DWS-native: function GetIndexByName(const name: String): Integer */

int __stdcall GetIndexByName(char *name)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00865338(*(undefined4 *)(pDVar1->exec_context + 0x18),name);
  return iVar2;
}


// --- GetIndexOfObjectByBaseName  @006aa814  body=48  c=0/4 ---
//   callees: FUN_00572df0, FUN_00573f18, FUN_00710068, GetDMScriptRoot


/* DWS-native: function GetIndexOfObjectByBaseName(const racename: String; const basename: String):
   Integer */

int __stdcall GetIndexOfObjectByBaseName(char *racename,char *basename)

{
  DMScriptRoot *pDVar1;
  undefined4 uVar2;
  int iVar3;
  
  pDVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710068(pDVar1->submanager);
  iVar3 = FUN_00572df0(uVar2,racename);
  if (iVar3 == 0) {
    iVar3 = -1;
  }
  else {
    iVar3 = FUN_00573f18(*(undefined4 *)(iVar3 + 0x34),basename);
  }
  return iVar3;
}


// --- GetIntValueByIndex  @006c32fc  body=23  c=0/2 ---
//   callees: FUN_008642f8, GetDMScriptRoot


/* DWS-native: function GetIntValueByIndex(index: Integer): Integer */

int __stdcall GetIntValueByIndex(int index)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_008642f8(pDVar1->exec_context,index);
  return iVar2;
}


// --- GetIntValueByName  @006c3200  body=23  c=0/2 ---
//   callees: GetDMScriptRoot, _StateMachine_GetVariableInt


/* DWS-native: function GetIntValueByName(const name: String): Integer */

int __stdcall GetIntValueByName(char *name)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = _StateMachine_GetVariableInt(pDVar1->exec_context,name);
  return iVar2;
}


// --- GetInvertAngleViaDirectionByHandle  @0066226c  body=47  c=0/3 ---
//   callees: FUN_007b4644, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetInvertAngleViaDirectionByHandle(grhandle: Integer): Float */

float __stdcall GetInvertAngleViaDirectionByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = (float)FUN_007b4644();
  }
  return fVar2;
}


// --- GetIsFriendPlayers  @00694cb8  body=82  c=0/4 ---
//   callees: FUN_0078eb78, GetDMScriptRoot, GetPlayersCollection, _PlayersCollection_FindByName


/* DWS-native: function GetIsFriendPlayers(const playername1: String; const playername2: String):
   Boolean */

bool __stdcall GetIsFriendPlayers(char *playername1,char *playername2)

{
  undefined1 uVar1;
  TGameSubManager *pTVar2;
  undefined *puVar3;
  int iVar4;
  undefined4 uVar5;
  
  uVar1 = 0;
  pTVar2 = (TGameSubManager *)GetDMScriptRoot();
  puVar3 = GetPlayersCollection(pTVar2);
  if (puVar3 != (undefined *)0x0) {
    pTVar2 = (TGameSubManager *)GetDMScriptRoot();
    puVar3 = GetPlayersCollection(pTVar2);
    iVar4 = _PlayersCollection_FindByName(puVar3,playername1);
    pTVar2 = (TGameSubManager *)GetDMScriptRoot();
    puVar3 = GetPlayersCollection(pTVar2);
    uVar5 = _PlayersCollection_FindByName(puVar3,playername2);
    if (iVar4 != 0) {
      uVar1 = FUN_0078eb78(iVar4,uVar5);
    }
  }
  return (bool)uVar1;
}


// --- GetIsFriendPlayersByHandle  @00694d0c  body=72  c=0/4 ---
//   callees: FUN_0078eb78, GetDMScriptRoot, GetPlayersCollection, ValidatePlayerHandle


/* DWS-native: function GetIsFriendPlayersByHandle(playerhandle1: Integer; playerhandle2: Integer):
   Boolean */

bool __stdcall GetIsFriendPlayersByHandle(int playerhandle1,int playerhandle2)

{
  undefined1 uVar1;
  TGameSubManager *submanager;
  undefined *puVar2;
  DMScriptRoot *pDVar3;
  TPlayer *pTVar4;
  TPlayer *pTVar5;
  
  uVar1 = 0;
  submanager = (TGameSubManager *)GetDMScriptRoot();
  puVar2 = GetPlayersCollection(submanager);
  if (puVar2 != (undefined *)0x0) {
    pDVar3 = GetDMScriptRoot();
    pTVar4 = ValidatePlayerHandle((undefined *)pDVar3,playerhandle1);
    pDVar3 = GetDMScriptRoot();
    pTVar5 = ValidatePlayerHandle((undefined *)pDVar3,playerhandle2);
    if (pTVar4 != (TPlayer *)0x0) {
      uVar1 = FUN_0078eb78(pTVar4,pTVar5);
    }
  }
  return (bool)uVar1;
}


// --- GetKeyCodeByName  @00675484  body=23  c=1/1 ---
//   callees: FUN_005a2340
//   callers: IsKeyDownByName


/* DWS-native: function GetKeyCodeByName(const sname: String): Integer */

int __stdcall GetKeyCodeByName(char *sname)

{
  uint uVar1;
  
  uVar1 = FUN_005a2340(&PTR_LAB_005a21d0,sname);
  return uVar1 & 0xffff;
}


// --- GetKeyNameByCode  @0067549c  body=24  c=0/1 ---
//   callees: FUN_005a2544


/* DWS-native: function GetKeyNameByCode(code: Integer): String */

char * __stdcall GetKeyNameByCode(int code)

{
  char *pcVar1;
  undefined2 in_stack_00000008;
  
  pcVar1 = (char *)FUN_005a2544(&PTR_LAB_005a21d0,in_stack_00000008,code);
  return pcVar1;
}


// --- GetLastCreateSnapShotFileName  @0067b5a0  body=21  c=0/1 ---
//   callees: _System_LStrAsg


/* DWS-native: function GetLastCreateSnapShotFileName: String */

char * __stdcall GetLastCreateSnapShotFileName(void)

{
  char **in_stack_00000004;
  
  _System_LStrAsg(in_stack_00000004,DAT_008fa3b0);
  return (char *)in_stack_00000004;
}


// --- GetLastOSError  @0061173c  body=6  c=0/1 ---
//   callees: GetLastError


/* DWS-native: function GetLastOSError: integer */

int __stdcall GetLastOSError(void)

{
  DWORD DVar1;
  
  DVar1 = GetLastError();
  return DVar1;
}


// --- GetLayerTrackNodesCount  @0068a93c  body=37  c=0/3 ---
//   callees: FUN_007e5ce4, FUN_007e5fa8, GetDMScriptRoot


/* DWS-native: function GetLayerTrackNodesCount(const layer : Integer) : Integer */

int __stdcall GetLayerTrackNodesCount(int layer)

{
  DMScriptRoot *pDVar1;
  undefined4 uVar2;
  int iVar3;
  
  pDVar1 = GetDMScriptRoot();
  uVar2 = FUN_007e5fa8(*(undefined4 *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x5c));
  iVar3 = FUN_007e5ce4(uVar2,layer);
  return iVar3;
}


// --- GetLensFlareAngle  @00603844  body=46  c=0/2 ---
//   callees: GetDMScriptRoot, GetVisualEffectManager


/* DWS-native: function GetLensFlareAngle : Float */

float __stdcall GetLensFlareAngle(void)

{
  int iVar1;
  float fVar2;
  
  GetDMScriptRoot();
  iVar1 = GetVisualEffectManager();
  if (iVar1 == 0) {
    fVar2 = 0.0;
  }
  else {
    GetDMScriptRoot();
    iVar1 = GetVisualEffectManager();
    fVar2 = *(float *)(iVar1 + 0xdc);
  }
  return fVar2;
}


// --- GetLensFlareFileName  @00603928  body=45  c=0/3 ---
//   callees: GetDMScriptRoot, GetVisualEffectManager, _System_LStrAsg


/* DWS-native: function GetLensFlareFileName : String */

char * __stdcall GetLensFlareFileName(void)

{
  int iVar1;
  char **ppcVar2;
  char **in_stack_00000004;
  
  GetDMScriptRoot();
  iVar1 = GetVisualEffectManager();
  ppcVar2 = (char **)0x0;
  if (iVar1 != 0) {
    GetDMScriptRoot();
    iVar1 = GetVisualEffectManager();
    _System_LStrAsg(in_stack_00000004,*(char **)(iVar1 + 0xf4));
    ppcVar2 = in_stack_00000004;
  }
  return (char *)ppcVar2;
}


// --- GetLensFlareZOffset  @0060389c  body=46  c=0/2 ---
//   callees: GetDMScriptRoot, GetVisualEffectManager


/* DWS-native: function GetLensFlareZOffset : Float */

float __stdcall GetLensFlareZOffset(void)

{
  int iVar1;
  float fVar2;
  
  GetDMScriptRoot();
  iVar1 = GetVisualEffectManager();
  if (iVar1 == 0) {
    fVar2 = 0.0;
  }
  else {
    GetDMScriptRoot();
    iVar1 = GetVisualEffectManager();
    fVar2 = *(float *)(iVar1 + 0xd8);
  }
  return fVar2;
}


// --- GetLightPatternID  @00603acc  body=101  c=0/5 ---
//   callees: FUN_007e9e34, GetDMScriptRoot, _Collection_Count, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetLightPatternID(index : Integer) : String */

char * __stdcall GetLightPatternID(int index)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  char *pcVar3;
  int in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  if ((pDVar1->submanager != (TGameSubManager *)0x0) && (-1 < in_stack_00000008)) {
    pDVar1 = GetDMScriptRoot();
    iVar2 = _Collection_Count(*(TCollection_Internal **)
                               (*(int *)&pDVar1->submanager->field_0x50 + 0x188));
    if (in_stack_00000008 < iVar2) {
      pDVar1 = GetDMScriptRoot();
      iVar2 = FUN_007e9e34(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x50 + 0x188),
                           in_stack_00000008);
      _System_LStrAsg((char **)index,*(char **)(iVar2 + 0xc));
      return (char *)index;
    }
  }
  pcVar3 = _System_LStrClr((char **)index);
  return pcVar3;
}


// --- GetLightPatternsCount  @00603aa4  body=37  c=0/2 ---
//   callees: GetDMScriptRoot, _Collection_Count


/* DWS-native: function GetLightPatternsCount : Integer */

int __stdcall GetLightPatternsCount(void)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    iVar2 = _Collection_Count(*(TCollection_Internal **)
                               (*(int *)&pDVar1->submanager->field_0x50 + 0x188));
    return iVar2;
  }
  return 0;
}


// --- GetMem  @006c450c  body=50  c=0/1 ---
//   callees: _System_AllocMem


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
  puVar1 = (undefined *)_System_AllocMem(size);
  *p = puVar1;
  *in_FS_OFFSET = uStack_1c;
  return;
}


// --- GetMeshNameOfObjectByIndex  @006aa844  body=111  c=0/8 ---
//   callees: FUN_005658f4, FUN_00572adc, FUN_00572df0, FUN_00573a00, FUN_00710068, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetMeshNameOfObjectByIndex(const racename: String; index: Integer;
   indexmesh: Integer): String */

char * __stdcall GetMeshNameOfObjectByIndex(char *racename,int index,int indexmesh)

{
  DMScriptRoot *pDVar1;
  undefined4 uVar2;
  int iVar3;
  char *pcVar4;
  int iVar5;
  undefined4 in_stack_00000010;
  
  pDVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710068(pDVar1->submanager);
  iVar3 = FUN_00572df0(uVar2,index);
  if (iVar3 == 0) {
    iVar3 = 0;
  }
  else {
    iVar3 = FUN_00572adc(iVar3,indexmesh);
  }
  pcVar4 = _System_LStrClr((char **)racename);
  if (iVar3 != 0) {
    uVar2 = FUN_00573a00(iVar3);
    iVar5 = FUN_005658f4(uVar2,in_stack_00000010);
    pcVar4 = (char *)0x0;
    if (iVar5 != 0) {
      uVar2 = FUN_00573a00(iVar3);
      iVar3 = FUN_005658f4(uVar2,in_stack_00000010);
      _System_LStrAsg((char **)racename,*(char **)(iVar3 + 8));
      pcVar4 = racename;
    }
  }
  return pcVar4;
}


// --- GetMeshUseableOfObjectByIndex  @006aa8b4  body=95  c=0/6 ---
//   callees: FUN_00572adc, FUN_00572df0, FUN_00573ad8, FUN_00710068, FUN_0083e290, GetDMScriptRoot


/* DWS-native: function GetMeshUseableOfObjectByIndex(const racename: String; index: Integer;
   indexmesh: Integer): Boolean */

bool __stdcall GetMeshUseableOfObjectByIndex(char *racename,int index,int indexmesh)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  undefined4 uVar3;
  int iVar4;
  int iVar5;
  
  pDVar2 = GetDMScriptRoot();
  uVar3 = FUN_00710068(pDVar2->submanager);
  iVar4 = FUN_00572df0(uVar3,racename);
  if (iVar4 == 0) {
    iVar4 = 0;
  }
  else {
    iVar4 = FUN_00572adc(iVar4,index);
  }
  uVar1 = 0;
  if (iVar4 != 0) {
    iVar5 = FUN_00573ad8(iVar4);
    if (*(int *)(iVar5 + 0x20) != 0) {
      iVar4 = FUN_00573ad8(iVar4);
      uVar1 = FUN_0083e290(*(undefined4 *)(iVar4 + 0x20),indexmesh);
    }
  }
  return (bool)uVar1;
}


// --- GetMinMaxGridCols  @006637e4  body=45  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GetMinMaxGridCols(grhandle: Integer; var mincol: Integer; var maxcol:
   Integer) */

void __stdcall GetMinMaxGridCols(int grhandle,int *mincol,int *maxcol)

{
  int iVar1;
  DMScriptRoot *root;
  undefined *puVar2;
  
  root = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar2 != (undefined *)0x0) {
    iVar1 = *(int *)(puVar2 + 0x14);
    *mincol = *(int *)(iVar1 + 0x30);
    *maxcol = *(int *)(iVar1 + 0x34);
  }
  return;
}


// --- GetMiniMapFrustumVisible  @00674f38  body=26  c=0/2 ---
//   callees: GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GetMiniMapFrustumVisible(): Boolean */

bool __stdcall GetMiniMapFrustumVisible(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  return (bool)*(undefined1 *)(*(int *)(puVar2 + 700) + 0x1fc);
}


// --- GetMinute  @006a916c  body=36  c=0/3 ---
//   callees: FUN_00705db4, FUN_00872eec, GetDMScriptRoot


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


// --- GetMonitorDPIFromPoint  @0061171c  body=32  c=0/1 ---
//   callees: FUN_00608080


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


// --- GetMonth  @006a9088  body=36  c=0/3 ---
//   callees: FUN_00705db4, FUN_00872ec8, GetDMScriptRoot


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


// --- GetNameByIndex  @006c339c  body=26  c=0/2 ---
//   callees: FUN_00864484, GetDMScriptRoot


/* DWS-native: function GetNameByIndex(index: Integer): String */

char * __stdcall GetNameByIndex(int index)

{
  DMScriptRoot *pDVar1;
  char *pcVar2;
  undefined4 in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  pcVar2 = (char *)FUN_00864484(pDVar1->exec_context,in_stack_00000008,index);
  return pcVar2;
}


// --- GetNearestTrackNodeHandle  @0068ad64  body=43  c=0/3 ---
//   callees: FUN_007e5890, FUN_007e5fa8, GetDMScriptRoot


/* DWS-native: function GetNearestTrackNodeHandle(const x, y : Float; layer : Integer) : Integer */

int __stdcall GetNearestTrackNodeHandle(float x,float y,int layer)

{
  DMScriptRoot *pDVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 extraout_ECX;
  
  pDVar1 = GetDMScriptRoot();
  uVar2 = FUN_007e5fa8(*(undefined4 *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x5c));
  iVar3 = FUN_007e5890(uVar2,layer,extraout_ECX,y,x);
  return iVar3;
}


// --- GetOGLTextureLODBias  @006b4be4  body=16  c=0/0 ---


/* DWS-native: function GetOGLTextureLODBias: Float */

float __stdcall GetOGLTextureLODBias(void)

{
  return *(float *)PTR_DAT_008fcce8;
}


// --- GetOSErrorMessage  @00611744  body=18  c=0/1 ---
//   callees: FUN_00410598


/* DWS-native: function GetOSErrorMessage(code: integer): string */

char * __stdcall GetOSErrorMessage(int code)

{
  char *pcVar1;
  undefined4 in_stack_00000008;
  
  pcVar1 = (char *)FUN_00410598(in_stack_00000008,code);
  return pcVar1;
}


// --- GetObjectBasedVisibilityCulling  @006b38d4  body=24  c=0/2 ---
//   callees: GetDMScriptRoot, GetSoundManager


/* DWS-native: function GetObjectBasedVisibilityCulling: Boolean */

bool __stdcall GetObjectBasedVisibilityCulling(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetSoundManager((undefined *)pDVar1->submanager);
  return puVar2[0x149] == '\x02';
}


// --- GetObjectClassNameByHandle  @0060de5c  body=68  c=0/3 ---
//   callees: FUN_004044c4, FUN_00405664, _System_LStrClr


/* DWS-native: function GetObjectClassNameByHandle(ahandle: Integer): String */

char * __stdcall GetObjectClassNameByHandle(int ahandle)

{
  char *pcVar1;
  undefined4 *in_stack_00000008;
  undefined1 local_104 [256];
  
  if (((int)in_stack_00000008 < 1) || (in_stack_00000008 == (undefined4 *)0x0)) {
    pcVar1 = _System_LStrClr((char **)ahandle);
  }
  else {
    FUN_004044c4(*in_stack_00000008,local_104);
    pcVar1 = (char *)FUN_00405664(ahandle,local_104);
  }
  return pcVar1;
}


// --- GetOrAddPlayerProgressSectionByInterval  @0069a4f8  body=40  c=0/3 ---
//   callees: FUN_0078dd40, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: function GetOrAddPlayerProgressSectionByInterval(plhnd, psinterval: Integer): Integer
    */

int __stdcall GetOrAddPlayerProgressSectionByInterval(int plhnd,int psinterval)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhnd);
  if (pTVar1 == (TPlayer *)0x0) {
    iVar2 = -1;
  }
  else {
    iVar2 = FUN_0078dd40(*(undefined4 *)&pTVar1->field_0x18,psinterval);
  }
  return iVar2;
}


// --- GetOrCreateBehaviourInertia  @006de934  body=33  c=0/3 ---
//   callees: FUN_005f1648, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetOrCreateBehaviourInertia(gohnd: Integer): Integer */

int __stdcall GetOrCreateBehaviourInertia(int gohnd)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (pTVar1 == (TGameObject *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_005f1648();
  }
  return iVar2;
}


// --- GetOrCreatePFXManager  @006deac8  body=84  c=0/5 ---
//   callees: FUN_00425a7c, FUN_00760338, FUN_0076046c, FUN_0076088c, GetDMScriptRoot


/* DWS-native: function GetOrCreatePFXManager(const managername: String): Integer */

int __stdcall GetOrCreatePFXManager(char *managername)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0076046c(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x50 + 0x88),managername);
  if (iVar2 == 0) {
    pDVar1 = GetDMScriptRoot();
    iVar2 = FUN_0076088c(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x50 + 0x88));
    FUN_00760338(iVar2,managername);
  }
  iVar2 = FUN_00425a7c(iVar2);
  return iVar2;
}


// --- GetOrCreateTrackNodeList  @0068afac  body=62  c=0/3 ---
//   callees: FUN_007e5f5c, FUN_007e5f80, GetDMScriptRoot


/* DWS-native: function GetOrCreateTrackNodeList(index : Integer) : Integer */

int __stdcall GetOrCreateTrackNodeList(int index)

{
  int iVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  iVar1 = *(int *)(*(int *)(pDVar2->submanager->path_pool_holder + 4) + 0x5c);
  if ((index < 0) || (*(int *)(iVar1 + 0xc) <= index)) {
    iVar3 = FUN_007e5f80(iVar1);
  }
  else {
    iVar3 = FUN_007e5f5c(iVar1,index);
    *(int *)(iVar1 + 0x1c) = index;
  }
  return iVar3;
}


// --- GetPerfLanRecv  @006b89b0  body=43  c=0/3 ---
//   callees: FUN_005bbcc0, GetDMScriptRoot, GetUIRootManager


/* DWS-native: function GetPerfLanRecv(index: integer): Float */

float __stdcall GetPerfLanRecv(int index)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  float fVar3;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  fVar3 = (float)FUN_005bbcc0(*(undefined4 *)(puVar2 + 0x134),index);
  return fVar3;
}


// --- GetPerfLanSend  @006b8984  body=43  c=0/3 ---
//   callees: FUN_005bbcc0, GetDMScriptRoot, GetUIRootManager


/* DWS-native: function GetPerfLanSend(index: integer): Float */

float __stdcall GetPerfLanSend(int index)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  float fVar3;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  fVar3 = (float)FUN_005bbcc0(*(undefined4 *)(puVar2 + 0x130),index);
  return fVar3;
}


// --- GetPerfProgress  @006b8958  body=43  c=0/3 ---
//   callees: FUN_005bbcc0, GetDMScriptRoot, GetUIRootManager


/* DWS-native: function GetPerfProgress(index: integer): Float */

float __stdcall GetPerfProgress(int index)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  float fVar3;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  fVar3 = (float)FUN_005bbcc0(*(undefined4 *)(puVar2 + 300),index);
  return fVar3;
}


// --- GetPerfRender  @006b892c  body=43  c=0/3 ---
//   callees: FUN_005bbcc0, GetDMScriptRoot, GetUIRootManager


/* DWS-native: function GetPerfRender(index: integer): Float */

float __stdcall GetPerfRender(int index)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  float fVar3;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  fVar3 = (float)FUN_005bbcc0(*(undefined4 *)(puVar2 + 0x128),index);
  return fVar3;
}


// --- GetPerfTotal  @006b8900  body=43  c=0/3 ---
//   callees: FUN_005bbcc0, GetDMScriptRoot, GetUIRootManager


/* DWS-native: function GetPerfTotal(index: integer): Float */

float __stdcall GetPerfTotal(int index)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  float fVar3;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  fVar3 = (float)FUN_005bbcc0(*(undefined4 *)(puVar2 + 0x124),index);
  return fVar3;
}


// --- GetPerformanceView  @006b3dac  body=115  c=0/2 ---
//   callees: FUN_007101ec, GetDMScriptRoot


/* DWS-native: procedure GetPerformanceView(var atotal, arender, aprogress, alansend, alanrecv:
   Boolean) */

void __stdcall
GetPerformanceView(bool *atotal,bool arender,bool aprogress,bool alansend,bool alanrecv)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined3 in_stack_00000009;
  undefined3 in_stack_0000000d;
  undefined3 in_stack_00000011;
  undefined3 in_stack_00000015;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_007101ec(pDVar1->submanager);
  iVar2 = *(int *)(iVar2 + 0x34);
  *atotal = *(bool *)(*(int *)(iVar2 + 0x124) + 100);
  *_arender = *(undefined1 *)(*(int *)(iVar2 + 0x128) + 100);
  *_aprogress = *(undefined1 *)(*(int *)(iVar2 + 300) + 100);
  if (*(int *)(iVar2 + 0x130) == 0) {
    *_alansend = 0;
  }
  else {
    *_alansend = *(undefined1 *)(*(int *)(iVar2 + 0x130) + 100);
  }
  if (*(int *)(iVar2 + 0x134) == 0) {
    *_alanrecv = 0;
  }
  else {
    *_alanrecv = *(undefined1 *)(*(int *)(iVar2 + 0x134) + 100);
  }
  return;
}


// --- GetPickPosition  @006ac65c  body=67  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure GetPickPosition(var x: Float; var y: Float; var z: Float) */

void __stdcall GetPickPosition(float *x,float *y,float *z)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  *x = *(float *)&pDVar1->submanager->field_0xc4;
  pDVar1 = GetDMScriptRoot();
  *y = *(float *)&pDVar1->submanager->field_0xcc;
  pDVar1 = GetDMScriptRoot();
  *z = -*(float *)&pDVar1->submanager->field_0xc8;
  return;
}


// --- GetPointDecalDistance  @006b22f0  body=248  c=0/11 ---
//   callees: FUN_004a3c30, FUN_004a5ad4, FUN_004a64e4, FUN_00706364, FUN_0080a2d4, GetDMScriptRoot, _TTransform_CopyPositionTo, _Vector_Add3, ... +3 more


/* DWS-native: function GetPointDecalDistance(const dhandle: Integer; const x, y: Float): Float */

float __stdcall GetPointDecalDistance(int dhandle,float x,float y)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined1 local_50 [12];
  undefined1 local_44 [12];
  undefined1 local_38 [12];
  undefined1 local_2c [12];
  undefined1 local_20 [12];
  undefined1 local_14 [16];
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    iVar2 = FUN_00706364(pDVar1,dhandle);
    pDVar1 = (DMScriptRoot *)0x0;
    if (iVar2 != 0) {
      _TTransform_CopyPositionTo(*(undefined4 *)(iVar2 + 0x44),local_14);
      FUN_0080a2d4(iVar2);
      FUN_004a64e4();
      _TTransform_CopyPositionTo(*(undefined4 *)(iVar2 + 0x48),local_50);
      FUN_004a3c30(local_50,local_38);
      _Vector_Scale3(local_38,local_50);
      _Vector_Add3(local_14,local_50,local_20);
      _Vector_Scale3(local_38,local_50);
      _Vector_Subtract3(local_14,local_50,local_2c);
      _Vector_Init3Reversed(local_44);
      pDVar1 = (DMScriptRoot *)FUN_004a5ad4(local_44,local_20,local_2c);
    }
  }
  return (float)pDVar1;
}


// --- GetPosSoundManagerListenerAsObject  @006bbe50  body=97  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure GetPosSoundManagerListenerAsObject(var x : Float; var y : Float; var z :
   Float) */

void __stdcall GetPosSoundManagerListenerAsObject(float *x,float *y,float *z)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  *x = *(float *)(*(int *)(*(int *)(puVar2 + 0xc0) + 0x44) + 0x1c);
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  *y = *(float *)(*(int *)(*(int *)(puVar2 + 0xc0) + 0x44) + 0x20);
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  *z = *(float *)(*(int *)(*(int *)(puVar2 + 0xc0) + 0x44) + 0x24);
  return;
}


// --- GetPresetByParams  @006b1c8c  body=71  c=0/3 ---
//   callees: FUN_007319c0, FUN_00731b48, GetDMScriptRoot


/* DWS-native: function GetPresetByParams(const zoneindex: Integer; const minheight, maxheight,
   angle: Float): Integer */

int __stdcall GetPresetByParams(int zoneindex,float minheight,float maxheight,float angle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager == (TGameSubManager *)0x0) {
    iVar2 = -1;
  }
  else {
    pDVar1 = GetDMScriptRoot();
    iVar2 = FUN_00731b48(*(undefined4 *)&pDVar1->submanager->mapgen_state[1].field_0xc,zoneindex);
    if (iVar2 == 0) {
      iVar2 = -1;
    }
    else {
      iVar2 = FUN_007319c0();
    }
  }
  return iVar2;
}


// --- GetPrimaryMonitorDPI  @006116fc  body=6  c=0/1 ---
//   callees: FUN_00607ec4


/* DWS-native: function GetPrimaryMonitorDPI: integer */

int __stdcall GetPrimaryMonitorDPI(void)

{
  int iVar1;
  
  iVar1 = FUN_00607ec4();
  return iVar1;
}


// --- GetProcAddress  @004013b0  body=6  c=1/0 ---
//   callers: FUN_00406fd8


bool __stdcall GetProcAddress(int handle,char *funcname,undefined **addr)

{
  bool bVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004013b0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  bVar1 = GetProcAddress(handle,funcname,addr);
  return bVar1;
}


// --- GetProcAddress  @004013b0  body=6  c=1/0 ---
//   callers: FUN_00406fd8


bool __stdcall GetProcAddress(int handle,char *funcname,undefined **addr)

{
  bool bVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004013b0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  bVar1 = GetProcAddress(handle,funcname,addr);
  return bVar1;
}


// --- GetProcAddress  @004013b0  body=6  c=1/0 ---
//   callers: FUN_00406fd8


bool __stdcall GetProcAddress(int handle,char *funcname,undefined **addr)

{
  bool bVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004013b0. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  bVar1 = GetProcAddress(handle,funcname,addr);
  return bVar1;
}


// --- GetProcessDEPEnabled  @00611260  body=8  c=0/0 ---


/* DWS-native: function GetProcessDEPEnabled: boolean */

bool __stdcall GetProcessDEPEnabled(void)

{
  return (bool)*PTR_DAT_008fc68c;
}


// --- GetProcessID  @00611278  body=256  c=0/8 ---
//   callees: CloseHandle, FUN_00404e00, FUN_00405670, FUN_0040bf2c, FUN_0060624c, FUN_0060626c, FUN_0060628c, _System_LStrClr


/* DWS-native: function GetProcessID(const processname: string; var processid: integer): boolean */

bool __stdcall GetProcessID(char *processname,int *processid)

{
  char cVar1;
  int iVar2;
  BOOL BVar3;
  char *pcVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStackY_168;
  undefined4 uStack_15c;
  undefined1 *puStack_158;
  undefined1 *puStack_154;
  undefined4 local_150;
  undefined1 *puStack_14c;
  undefined1 *puStack_148;
  char *local_138;
  undefined4 local_134 [2];
  int local_12c;
  undefined1 local_110 [260];
  HANDLE local_c;
  undefined1 local_5;
  
  puStack_148 = &stack0xfffffffc;
  puStack_154 = &stack0xfffffffc;
  local_138 = (char *)0x0;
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
    iVar2 = FUN_0060626c(local_c,local_134);
    if (iVar2 != 0) {
      do {
        FUN_00405670(&local_138,local_110,0x104);
        cVar1 = FUN_0040bf2c(local_138,processname);
        if (cVar1 != '\0') {
          *processid = local_12c;
          local_5 = 1;
          break;
        }
        iVar2 = FUN_0060628c(local_c,local_134);
      } while (iVar2 != 0);
      *in_FS_OFFSET = uStackY_168;
      uStackY_168 = 0x61135e;
      BVar3 = CloseHandle(local_c);
      return SUB41(BVar3,0);
    }
    FUN_00404e00();
    *in_FS_OFFSET = uStack_15c;
  }
  *in_FS_OFFSET = local_150;
  puStack_148 = &LAB_0061139a;
  puStack_14c = (undefined1 *)0x611392;
  pcVar4 = _System_LStrClr(&local_138);
  return SUB41(pcVar4,0);
}


// --- GetProcessMemoryInfo  @006116c0  body=18  c=0/1 ---
//   callees: FUN_008921b4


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


// --- GetProgressMaxDisabled  @0069a6c0  body=17  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: function GetProgressMaxDisabled: Boolean */

bool __stdcall GetProgressMaxDisabled(void)

{
  TGameSubManager *submanager;
  undefined *puVar1;
  
  submanager = (TGameSubManager *)GetDMScriptRoot();
  puVar1 = GetPlayersCollection(submanager);
  return (bool)puVar1[0xac];
}


// --- GetProgressPlayersPerformance  @0069a688  body=26  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: function GetProgressPlayersPerformance: Float */

float __stdcall GetProgressPlayersPerformance(void)

{
  TGameSubManager *submanager;
  undefined *puVar1;
  
  submanager = (TGameSubManager *)GetDMScriptRoot();
  puVar1 = GetPlayersCollection(submanager);
  return (float)puVar1;
}


// --- GetProgressPlayersPriority  @0069a658  body=19  c=0/3 ---
//   callees: FUN_0078fad4, GetDMScriptRoot, GetPlayersCollection


/* DWS-native: function GetProgressPlayersPriority: Integer */

int __stdcall GetProgressPlayersPriority(void)

{
  TGameSubManager *submanager;
  uint uVar1;
  
  submanager = (TGameSubManager *)GetDMScriptRoot();
  GetPlayersCollection(submanager);
  uVar1 = FUN_0078fad4();
  return uVar1 & 0x7f;
}


// --- GetProgressPlayersThread  @0069a62c  body=16  c=0/3 ---
//   callees: FUN_0078fac8, GetDMScriptRoot, GetPlayersCollection


/* DWS-native: function GetProgressPlayersThread: Boolean */

bool __stdcall GetProgressPlayersThread(void)

{
  undefined1 uVar1;
  TGameSubManager *submanager;
  
  submanager = (TGameSubManager *)GetDMScriptRoot();
  GetPlayersCollection(submanager);
  uVar1 = FUN_0078fac8();
  return (bool)uVar1;
}


// --- GetProgressingPauseMode  @006acca8  body=14  c=0/2 ---
//   callees: FUN_007175c0, GetDMScriptRoot


/* DWS-native: function GetProgressingPauseMode:Boolean */

bool __stdcall GetProgressingPauseMode(void)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  
  pDVar2 = GetDMScriptRoot();
  uVar1 = FUN_007175c0(pDVar2->submanager);
  return (bool)uVar1;
}


// --- GetRaceNameByIndex  @006aa624  body=60  c=0/5 ---
//   callees: FUN_00572ddc, FUN_00710068, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetRaceNameByIndex(index: Integer): String */

char * __stdcall GetRaceNameByIndex(int index)

{
  DMScriptRoot *pDVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710068(pDVar1->submanager);
  iVar3 = FUN_00572ddc(uVar2,in_stack_00000008);
  if (iVar3 == 0) {
    index = (int)_System_LStrClr((char **)index);
  }
  else {
    _System_LStrAsg((char **)index,*(char **)(iVar3 + 0x10));
  }
  return (char *)index;
}


// --- GetRadiusBoxOfObjectByIndex  @006aa6cc  body=239  c=0/7 ---
//   callees: FUN_004a6d7c, FUN_00572adc, FUN_00572df0, FUN_00573a00, FUN_00573ad8, FUN_00710068, GetDMScriptRoot


/* DWS-native: function GetRadiusBoxOfObjectByIndex(const racename: String; index: Integer): Float
    */

float __stdcall GetRadiusBoxOfObjectByIndex(char *racename,int index)

{
  DMScriptRoot *pDVar1;
  undefined4 uVar2;
  int iVar3;
  int *piVar4;
  int iVar5;
  float fVar6;
  float local_18;
  float local_14;
  float local_10;
  
  pDVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710068(pDVar1->submanager);
  iVar3 = FUN_00572df0(uVar2,racename);
  if (iVar3 == 0) {
    iVar3 = 0;
  }
  else {
    iVar3 = FUN_00572adc(iVar3,index);
  }
  if (iVar3 == 0) {
    fVar6 = 0.0;
  }
  else {
    piVar4 = (int *)FUN_00573a00(iVar3);
    (**(code **)(*piVar4 + 0x54))(piVar4,&local_18);
    iVar5 = FUN_00573ad8(iVar3);
    if (*(int *)(iVar5 + 0x40) != 0) {
      iVar5 = FUN_00573ad8(iVar3);
      fVar6 = *(float *)(*(int *)(iVar5 + 0x40) + 0xc);
      iVar5 = FUN_00573ad8(iVar3);
      local_18 = fVar6 * local_18 * *(float *)(*(int *)(iVar5 + 0x40) + 0x24);
      iVar5 = FUN_00573ad8(iVar3);
      fVar6 = *(float *)(*(int *)(iVar5 + 0x40) + 0x10);
      iVar5 = FUN_00573ad8(iVar3);
      local_14 = fVar6 * local_14 * *(float *)(*(int *)(iVar5 + 0x40) + 0x24);
      iVar5 = FUN_00573ad8(iVar3);
      fVar6 = *(float *)(*(int *)(iVar5 + 0x40) + 0x14);
      iVar3 = FUN_00573ad8(iVar3);
      local_10 = fVar6 * local_10 * *(float *)(*(int *)(iVar3 + 0x40) + 0x24);
    }
    fVar6 = (float)FUN_004a6d7c(&local_18);
  }
  return fVar6;
}


// --- GetRayCastIntersectGameObject  @006aaed8  body=166  c=0/2 ---
//   callees: FUN_0073fa38, GetDMScriptRoot


/* DWS-native: function GetRayCastIntersectGameObject(start_x, start_y, start_z: Float; end_x,
   end_y, end_z: Float; var int_x, int_y, int_z: Float): Integer */

int __stdcall
GetRayCastIntersectGameObject
          (float start_x,float start_y,float start_z,float end_x,float end_y,float end_z,
          float *int_x,float int_y,float int_z)

{
  undefined4 uVar1;
  DMScriptRoot *pDVar2;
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
  
  pDVar2 = GetDMScriptRoot();
  if (*(int *)&pDVar2->submanager->field_0x68 == 0) {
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
    pDVar2 = GetDMScriptRoot();
    uVar1 = *(undefined4 *)&pDVar2->field_0x5c;
    pDVar2 = GetDMScriptRoot();
    FUN_0073fa38(*(undefined4 *)&pDVar2->submanager->field_0x68,uVar1,&local_14,pfVar3,piVar4,pfVar5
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


// --- GetRayCastIntersectGameObjectFromMouseRay  @006aadd4  body=257  c=0/9 ---
//   callees: FUN_004a215c, FUN_004a27a4, FUN_004ca428, FUN_004d1b94, FUN_00510528, FUN_0057c968, FUN_0073fa38, GetCameraManager, ... +1 more


/* DWS-native: function GetRayCastIntersectGameObjectFromMouseRay(): Integer */

int __stdcall GetRayCastIntersectGameObjectFromMouseRay(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  undefined4 uVar3;
  undefined4 uVar4;
  undefined1 *puVar5;
  int *piVar6;
  undefined4 *puVar7;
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
  
  pDVar1 = GetDMScriptRoot();
  if (*(int *)&pDVar1->submanager->field_0x68 == 0) {
    local_50 = 0;
  }
  else {
    pDVar1 = GetDMScriptRoot();
    puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
    FUN_004ca428(puVar2,local_28);
    FUN_004a215c(local_28,local_4c);
    puVar7 = &local_40;
    pDVar1 = GetDMScriptRoot();
    uVar3 = FUN_0057c968(*(undefined4 *)&pDVar1->submanager->field_0x54);
    pDVar1 = GetDMScriptRoot();
    uVar4 = *(undefined4 *)&pDVar1->submanager->field_0x98;
    pDVar1 = GetDMScriptRoot();
    FUN_004d1b94(uVar3,*(undefined4 *)&pDVar1->submanager->field_0x94,uVar4,puVar7);
    pDVar1 = GetDMScriptRoot();
    puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
    uVar4 = *(undefined4 *)(puVar2 + 0xa4);
    FUN_00510528(local_4c,&local_40,local_c,uVar4);
    FUN_004a27a4(local_4c,local_c,&local_18,uVar4);
    piVar6 = &local_50;
    local_40 = local_18;
    local_3c = local_14;
    local_38 = local_10;
    puVar7 = &local_40;
    puVar5 = local_34;
    pDVar1 = GetDMScriptRoot();
    uVar4 = *(undefined4 *)&pDVar1->field_0x5c;
    pDVar1 = GetDMScriptRoot();
    FUN_0073fa38(*(undefined4 *)&pDVar1->submanager->field_0x68,uVar4,local_4c,puVar5,piVar6,puVar7)
    ;
    if (local_50 == 0) {
      local_50 = 0;
    }
  }
  return local_50;
}


// --- GetRealTime  @006ac864  body=15  c=0/1 ---
//   callees: FUN_0040eff4


/* DWS-native: function GetRealTime(): Float */

float __stdcall GetRealTime(void)

{
  float fVar1;
  
  fVar1 = (float)FUN_0040eff4();
  return fVar1;
}


// --- GetRegisterGUIShortcut  @0067682c  body=68  c=0/4 ---
//   callees: FUN_00770440, GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: function GetRegisterGUIShortcut(const name: String): String */

char * __stdcall GetRegisterGUIShortcut(char *name)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  int iVar3;
  undefined4 in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  iVar3 = FUN_00770440(puVar2,in_stack_00000008);
  if (iVar3 == 0) {
    _System_LStrAsg((char **)name,*(char **)PTR_DAT_008fc930);
  }
  else {
    _System_LStrAsg((char **)name,*(char **)(iVar3 + 8));
  }
  return name;
}


// --- GetRiverMapValue  @006b2284  body=105  c=0/2 ---
//   callees: FUN_0071b8dc, GetDMScriptRoot


/* DWS-native: function GetRiverMapValue(const i, j: Integer): Boolean */

bool __stdcall GetRiverMapValue(int i,int j)

{
  DMScriptRoot *pDVar1;
  uint uVar2;
  
  pDVar1 = GetDMScriptRoot();
  if ((((pDVar1->submanager != (TGameSubManager *)0x0) && (-1 < i)) &&
      (pDVar1 = GetDMScriptRoot(), i < *(int *)(pDVar1->submanager->path_pool_holder + 8))) &&
     ((-1 < j &&
      (pDVar1 = GetDMScriptRoot(), j < *(int *)(pDVar1->submanager->path_pool_holder + 0xc))))) {
    pDVar1 = GetDMScriptRoot();
    uVar2 = FUN_0071b8dc(pDVar1->submanager->global_mapgen_state,i,j);
    return uVar2 < 0x80000000;
  }
  return true;
}


// --- GetSSAOEnable  @006afb48  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: function GetSSAOEnable(): Boolean */

bool __stdcall GetSSAOEnable(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
    return (bool)puVar2[0x161];
  }
  return false;
}


// --- GetSeasonType  @006ac874  body=39  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetSeasonType(): Integer */

int __stdcall GetSeasonType(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (*(int *)(pDVar1->submanager->path_pool_holder + 0x18) != 0) {
    pDVar1 = GetDMScriptRoot();
    return (uint)*(byte *)(*(int *)(pDVar1->submanager->path_pool_holder + 0x18) + 0x18);
  }
  return 0;
}


// --- GetSecond  @006a91b8  body=36  c=0/3 ---
//   callees: FUN_00705db4, FUN_00872ef8, GetDMScriptRoot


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


// --- GetSkyDomeActive  @0060355c  body=46  c=0/2 ---
//   callees: GetDMScriptRoot, GetVisualEffectManager


/* DWS-native: function GetSkyDomeActive(): Boolean */

bool __stdcall GetSkyDomeActive(void)

{
  int iVar1;
  undefined1 unaff_BL;
  
  GetDMScriptRoot();
  iVar1 = GetVisualEffectManager();
  if (*(int *)(iVar1 + 0xb4) != 0) {
    GetDMScriptRoot();
    iVar1 = GetVisualEffectManager();
    unaff_BL = *(undefined1 *)(*(int *)(iVar1 + 0xac) + 0xb1);
  }
  return (bool)unaff_BL;
}


// --- GetSkyDomeVisible  @006034f8  body=46  c=0/2 ---
//   callees: GetDMScriptRoot, GetVisualEffectManager


/* DWS-native: function GetSkyDomeVisible(): Boolean */

bool __stdcall GetSkyDomeVisible(void)

{
  int iVar1;
  undefined1 unaff_BL;
  
  GetDMScriptRoot();
  iVar1 = GetVisualEffectManager();
  if (*(int *)(iVar1 + 0xac) != 0) {
    GetDMScriptRoot();
    iVar1 = GetVisualEffectManager();
    unaff_BL = *(undefined1 *)(*(int *)(iVar1 + 0xac) + 0xb0);
  }
  return (bool)unaff_BL;
}


// --- GetStreamSizeTypeBase  @006c5554  body=35  c=0/2 ---
//   callees: FUN_0070b220, GetDMScriptRoot


/* DWS-native: function GetStreamSizeTypeBase(const typ, addr: Pointer; const nam: String; const sm:
   Integer; useproc: boolean): Integer */

int __stdcall GetStreamSizeTypeBase(undefined *typ,undefined *addr,char *nam,int sm,bool useproc)

{
  uint uVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  uVar1 = (uint)useproc;
  pDVar2 = GetDMScriptRoot();
  iVar3 = FUN_0070b220(pDVar2,typ,addr,uVar1,sm,nam);
  return iVar3;
}


// --- GetSystemDEPPolicy  @00611258  body=8  c=0/0 ---


/* DWS-native: function GetSystemDEPPolicy: integer */

int __stdcall GetSystemDEPPolicy(void)

{
  return *(int *)PTR_DAT_008fc778;
}


// --- GetTagObjectByStateMachine  @006c545c  body=31  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: function GetTagObjectByStateMachine(const smhnd: Integer): Integer */

int __stdcall GetTagObjectByStateMachine(int smhnd)

{
  DMScriptRoot *root;
  TStateMachine *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateStateMachineHandle((undefined *)root,smhnd);
  if (pTVar1 == (TStateMachine *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = pTVar1->taghandle;
  }
  return iVar2;
}


// --- GetTextureFilteringQuality  @006afc8c  body=75  c=0/3 ---
//   callees: FUN_0057d3a0, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function GetTextureFilteringQuality: String */

char * __stdcall GetTextureFilteringQuality(void)

{
  DMScriptRoot *pDVar1;
  uint uVar2;
  char **in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager == (TGameSubManager *)0x0) {
    _System_LStrAsg(in_stack_00000004,*(char **)PTR_PTR_008fc2a4);
  }
  else {
    pDVar1 = GetDMScriptRoot();
    uVar2 = FUN_0057d3a0(*(undefined4 *)&pDVar1->submanager->field_0x54);
    _System_LStrAsg(in_stack_00000004,*(char **)(PTR_PTR_008fc2a4 + (uVar2 & 0x7f) * 4));
  }
  return (char *)in_stack_00000004;
}


// --- GetTileIndex  @006b1d0c  body=66  c=0/3 ---
//   callees: FUN_007101f8, FUN_0082ec5c, GetDMScriptRoot


/* DWS-native: function GetTileIndex(const i, j: Integer): Integer */

int __stdcall GetTileIndex(int i,int j)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  uint uVar3;
  byte *pbVar4;
  byte local_1c [24];
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager == (TGameSubManager *)0x0) {
    uVar3 = 0;
  }
  else {
    pbVar4 = local_1c;
    pDVar1 = GetDMScriptRoot();
    iVar2 = FUN_007101f8(pDVar1->submanager);
    FUN_0082ec5c(*(undefined4 *)(iVar2 + 200),i,j,pbVar4);
    uVar3 = (uint)local_1c[0];
  }
  return uVar3;
}


// --- GetTileName  @006b1d84  body=113  c=0/7 ---
//   callees: FUN_00576e34, FUN_007101f8, FUN_0082e2f4, FUN_0082ec5c, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetTileName(const i, j: Integer): String */

char * __stdcall GetTileName(int i,int j)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined4 uVar3;
  undefined4 in_stack_0000000c;
  undefined1 *puVar4;
  undefined1 local_1c [24];
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager == (TGameSubManager *)0x0) {
    i = (int)_System_LStrClr((char **)i);
  }
  else {
    puVar4 = local_1c;
    pDVar1 = GetDMScriptRoot();
    iVar2 = FUN_007101f8(pDVar1->submanager);
    FUN_0082ec5c(*(undefined4 *)(iVar2 + 200),j,in_stack_0000000c,puVar4);
    pDVar1 = GetDMScriptRoot();
    uVar3 = FUN_00576e34(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 0x18));
    iVar2 = FUN_0082e2f4(uVar3,local_1c[0]);
    _System_LStrAsg((char **)i,*(char **)(iVar2 + 0x18));
  }
  return (char *)i;
}


// --- GetTimeSpeedFactor  @006ac638  body=34  c=0/3 ---
//   callees: FUN_00710228, FUN_00872e90, GetDMScriptRoot


/* DWS-native: function GetTimeSpeedFactor(): Float */

float __stdcall GetTimeSpeedFactor(void)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  float fVar3;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00710228(pDVar1->submanager);
  fVar3 = (float)FUN_00872e90(*(undefined4 *)(iVar2 + 0xa4));
  return fVar3;
}


// --- GetTotalTime  @006ac778  body=122  c=0/3 ---
//   callees: FUN_00872ce4, FUN_00872e1c, GetDMScriptRoot


/* DWS-native: function GetTotalTime(): Float */

float __stdcall GetTotalTime(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    if (pDVar1->submanager->record_manager->field_0xf1 == '\x01') {
      FUN_00872ce4();
      FUN_00872e1c();
      pDVar1 = GetDMScriptRoot();
      pDVar1 = (DMScriptRoot *)pDVar1->submanager->record_manager;
    }
    else {
      FUN_00872ce4();
      FUN_00872e1c();
      pDVar1 = GetDMScriptRoot();
      pDVar1 = (DMScriptRoot *)pDVar1->submanager->record_manager;
    }
  }
  return (float)pDVar1;
}


// --- GetTriangleArea  @0060fa4c  body=81  c=0/2 ---
//   callees: FUN_004a6d20, _Vector_Init3Reversed


/* DWS-native: function GetTriangleArea(const x0, y0, x1, y1, x2, y2: Float): Float */

float __stdcall GetTriangleArea(float x0,float y0,float x1,float y1,float x2,float y2)

{
  float fVar1;
  undefined4 in_ECX;
  undefined4 in_EDX;
  undefined1 local_2c [12];
  undefined1 local_20 [12];
  undefined1 local_14 [16];
  
  _Vector_Init3Reversed(local_14,in_EDX,in_ECX,y0,0,x0);
  _Vector_Init3Reversed(local_20);
  _Vector_Init3Reversed(local_2c);
  fVar1 = (float)FUN_004a6d20(local_14,local_20,local_2c);
  return fVar1;
}


// --- GetTriangleCircleCenter  @0060f998  body=36  c=0/1 ---
//   callees: FUN_00510c60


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


// --- GetTriangleCircleCenterTouchSides  @0060f9bc  body=36  c=0/1 ---
//   callees: FUN_00510d6c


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


// --- GetTypeBaseByTypeName  @006c5510  body=65  c=0/2 ---
//   callees: FUN_0051fcb0, GetDMScriptRoot


/* DWS-native: function GetTypeBaseByTypeName(const typnam: String; const findinserialtypes:
   Boolean): Pointer */

undefined * __stdcall GetTypeBaseByTypeName(char *typnam,bool findinserialtypes)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  if (findinserialtypes) {
    pDVar1 = GetDMScriptRoot();
    if (*(int *)&pDVar1->field_0xb4 == 0) {
      puVar2 = (undefined *)0x0;
    }
    else {
      pDVar1 = GetDMScriptRoot();
      puVar2 = (undefined *)FUN_0051fcb0(*(undefined4 *)&pDVar1->field_0xb4,typnam);
    }
  }
  else {
    pDVar1 = GetDMScriptRoot();
    puVar2 = (undefined *)FUN_0051fcb0(pDVar1,typnam);
  }
  return puVar2;
}


// --- GetTypeNameByTypeBase  @006c54e8  body=40  c=0/2 ---
//   callees: _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetTypeNameByTypeBase(const typ: Pointer): String */

char * __stdcall GetTypeNameByTypeBase(undefined *typ)

{
  int in_stack_00000008;
  
  if (in_stack_00000008 == 0) {
    typ = _System_LStrClr((char **)typ);
  }
  else {
    _System_LStrAsg((char **)typ,*(char **)(in_stack_00000008 + 4));
  }
  return typ;
}


// --- GetUseableMaterialNameOfObjectByIndex  @006aa994  body=178  c=0/8 ---
//   callees: FUN_00572adc, FUN_00572df0, FUN_00573ad8, FUN_00710068, FUN_0083e724, FUN_0083f060, GetDMScriptRoot, _System_LStrClr


/* DWS-native: function GetUseableMaterialNameOfObjectByIndex(const racename: String; index:
   Integer; indexmesh: Integer; indexmaterial: Integer): String */

char * __stdcall
GetUseableMaterialNameOfObjectByIndex(char *racename,int index,int indexmesh,int indexmaterial)

{
  DMScriptRoot *pDVar1;
  undefined4 uVar2;
  int iVar3;
  char *pcVar4;
  int iVar5;
  int *piVar6;
  int in_stack_00000014;
  
  pDVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710068(pDVar1->submanager);
  iVar3 = FUN_00572df0(uVar2,index);
  if (iVar3 == 0) {
    iVar3 = 0;
  }
  else {
    iVar3 = FUN_00572adc(iVar3,indexmesh);
  }
  pcVar4 = _System_LStrClr((char **)racename);
  if (iVar3 != 0) {
    pcVar4 = (char *)FUN_00573ad8(iVar3);
    if (*(int *)(pcVar4 + 0x24) != 0) {
      iVar5 = FUN_00573ad8(iVar3);
      pcVar4 = (char *)FUN_0083f060(*(undefined4 *)(iVar5 + 0x24),indexmaterial);
      if ((pcVar4 != (char *)0x0) && (-1 < in_stack_00000014)) {
        iVar5 = FUN_00573ad8(iVar3);
        FUN_0083f060(*(undefined4 *)(iVar5 + 0x24),indexmaterial);
        piVar6 = (int *)FUN_0083e724();
        pcVar4 = (char *)(**(code **)(*piVar6 + 0x14))();
        if (in_stack_00000014 < (int)pcVar4) {
          iVar3 = FUN_00573ad8(iVar3);
          FUN_0083f060(*(undefined4 *)(iVar3 + 0x24),indexmaterial);
          piVar6 = (int *)FUN_0083e724();
          pcVar4 = (char *)(**(code **)(*piVar6 + 0xc))(piVar6,in_stack_00000014,racename);
        }
      }
    }
  }
  return pcVar4;
}


// --- GetVSyncMode  @006afd58  body=76  c=0/3 ---
//   callees: FUN_0057c9ec, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function GetVSyncMode: String */

char * __stdcall GetVSyncMode(void)

{
  DMScriptRoot *pDVar1;
  uint uVar2;
  char **in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager == (TGameSubManager *)0x0) {
    _System_LStrAsg(in_stack_00000004,*(char **)(PTR_PTR_008fc400 + 4));
  }
  else {
    pDVar1 = GetDMScriptRoot();
    uVar2 = FUN_0057c9ec(*(undefined4 *)&pDVar1->submanager->field_0x54);
    _System_LStrAsg(in_stack_00000004,*(char **)(PTR_PTR_008fc400 + (uVar2 & 0x7f) * 4));
  }
  return (char *)in_stack_00000004;
}


// --- GetValidGameObjectHandle  @006c3234  body=30  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetValidGameObjectHandle(gohandle: Integer): Boolean */

bool __stdcall GetValidGameObjectHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  return pTVar1 != (TGameObject *)0x0;
}


// --- GetValueByIndex  @006c3288  body=26  c=0/2 ---
//   callees: FUN_00864210, GetDMScriptRoot


/* DWS-native: function GetValueByIndex(index: Integer): String */

char * __stdcall GetValueByIndex(int index)

{
  DMScriptRoot *pDVar1;
  char *pcVar2;
  undefined4 in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  pcVar2 = (char *)FUN_00864210(pDVar1->exec_context,in_stack_00000008,index);
  return pcVar2;
}


// --- GetValueByName  @006c318c  body=26  c=0/2 ---
//   callees: FUN_00863fb4, GetDMScriptRoot


/* DWS-native: function GetValueByName(const name: String): String */

char * __stdcall GetValueByName(char *name)

{
  DMScriptRoot *pDVar1;
  char *pcVar2;
  undefined4 in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  pcVar2 = (char *)FUN_00863fb4(pDVar1->exec_context,in_stack_00000008,name);
  return pcVar2;
}


// --- GetValueExistedByIndex  @006c39cc  body=23  c=0/2 ---
//   callees: FUN_00864524, GetDMScriptRoot


/* DWS-native: function GetValueExistedByIndex(index: Integer): Boolean */

bool __stdcall GetValueExistedByIndex(int index)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  
  pDVar2 = GetDMScriptRoot();
  uVar1 = FUN_00864524(pDVar2->exec_context,index);
  return (bool)uVar1;
}


// --- GetValueExistedByName  @006c39e4  body=23  c=0/2 ---
//   callees: FUN_0086450c, GetDMScriptRoot


/* DWS-native: function GetValueExistedByName(const name: String): Boolean */

bool __stdcall GetValueExistedByName(char *name)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  
  pDVar2 = GetDMScriptRoot();
  uVar1 = FUN_0086450c(pDVar2->exec_context,name);
  return (bool)uVar1;
}


// --- GetVarsCount  @006c33ec  body=14  c=0/2 ---
//   callees: FUN_008644ac, GetDMScriptRoot


/* DWS-native: function GetVarsCount(): Integer */

int __stdcall GetVarsCount(void)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_008644ac(pDVar1->exec_context);
  return iVar2;
}


// --- GetViewerHeight  @006aa3cc  body=31  c=0/2 ---
//   callees: FUN_0057cdf4, GetDMScriptRoot


/* DWS-native: function GetViewerHeight(): Integer */

int __stdcall GetViewerHeight(void)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    iVar2 = FUN_0057cdf4(*(undefined4 *)&pDVar1->submanager->field_0x54);
    return iVar2;
  }
  return 0;
}


// --- GetViewerWidth  @006aa3ac  body=31  c=0/2 ---
//   callees: FUN_0057cd90, GetDMScriptRoot


/* DWS-native: function GetViewerWidth(): Integer */

int __stdcall GetViewerWidth(void)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    iVar2 = FUN_0057cd90(*(undefined4 *)&pDVar1->submanager->field_0x54);
    return iVar2;
  }
  return 0;
}


// --- GetVirtualProtectFails  @00611270  body=8  c=0/0 ---


/* DWS-native: function GetVirtualProtectFails: integer */

int __stdcall GetVirtualProtectFails(void)

{
  return *(int *)PTR_DAT_008fc744;
}


// --- GetVisibilityCulling  @006b3884  body=24  c=0/2 ---
//   callees: GetDMScriptRoot, GetSoundManager


/* DWS-native: function GetVisibilityCulling: Boolean */

bool __stdcall GetVisibilityCulling(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetSoundManager((undefined *)pDVar1->submanager);
  return puVar2[0x149] == '\x01';
}


// --- GetVisibleAtDesignTimeOfObjectByIndex  @006aaa48  body=95  c=0/5 ---
//   callees: FUN_00572adc, FUN_00572df0, FUN_00573ad8, FUN_00710068, GetDMScriptRoot


/* DWS-native: function GetVisibleAtDesignTimeOfObjectByIndex(const racename: String; index:
   Integer): Boolean */

bool __stdcall GetVisibleAtDesignTimeOfObjectByIndex(char *racename,int index)

{
  DMScriptRoot *pDVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  undefined1 uVar5;
  
  pDVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710068(pDVar1->submanager);
  iVar3 = FUN_00572df0(uVar2,racename);
  if (iVar3 == 0) {
    iVar3 = 0;
  }
  else {
    iVar3 = FUN_00572adc(iVar3,index);
  }
  uVar5 = 0;
  if (iVar3 != 0) {
    iVar4 = FUN_00573ad8(iVar3);
    if (iVar4 != 0) {
      iVar4 = FUN_00573ad8(iVar3);
      if (*(int *)(iVar4 + 0x10) != 0) {
        iVar3 = FUN_00573ad8(iVar3);
        uVar5 = *(undefined1 *)(*(int *)(iVar3 + 0x10) + 0xc);
      }
    }
  }
  return (bool)uVar5;
}


// --- GetWallCollidedCount  @00655450  body=132  c=0/6 ---
//   callees: FUN_00747558, FUN_007481e0, GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrClr, _TGameObject_GetCustomName


/* DWS-native: function GetWallCollidedCount(gohandle: Integer): Integer */

int __stdcall GetWallCollidedCount(int gohandle)

{
  DMScriptRoot *pDVar1;
  TGameObject *pTVar2;
  int iVar3;
  char *pcVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  char *local_8;
  
  puStack_14 = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_18 = &LAB_006554d4;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)pDVar1,gohandle);
  if (pTVar2 != (TGameObject *)0x0) {
    _TGameObject_GetCustomName(pTVar2,&local_8);
    pcVar4 = local_8;
    pDVar1 = GetDMScriptRoot();
    iVar3 = FUN_00747558(*(undefined4 *)&pDVar1->submanager->field_0x168,pcVar4);
    if (iVar3 != 0) {
      pDVar1 = GetDMScriptRoot();
      FUN_007481e0(*(undefined4 *)&pDVar1->submanager->field_0x168,iVar3);
    }
  }
  *in_FS_OFFSET = uStack_1c;
  puStack_14 = &LAB_006554db;
  puStack_18 = (undefined1 *)0x6554d3;
  pcVar4 = _System_LStrClr(&local_8);
  return (int)pcVar4;
}


// --- GetWallCount  @006b2484  body=36  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetWallCount: Integer */

int __stdcall GetWallCount(void)

{
  DMScriptRoot *pDVar1;
  int unaff_EBX;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    unaff_EBX = *(int *)(*(int *)(*(int *)&pDVar1->submanager->field_0x168 + 0x7c) + 0xc);
  }
  return unaff_EBX;
}


// --- GetWallExtentsByIndex  @006b24a8  body=202  c=0/3 ---
//   callees: FUN_004a6b30, GetDMScriptRoot, _Collection_GetItem


/* DWS-native: function GetWallExtentsByIndex(wallindex: Integer; var leftx, leftz, rightx, rightz:
   Float): Boolean */

bool __stdcall
GetWallExtentsByIndex(int wallindex,float *leftx,float leftz,float rightx,float rightz)

{
  int iVar1;
  char cVar2;
  DMScriptRoot *pDVar3;
  undefined *puVar4;
  bool local_5;
  
  local_5 = false;
  *leftx = 0.0;
  *(undefined4 *)leftz = 0;
  *(undefined4 *)rightx = 0;
  *(undefined4 *)rightz = 0;
  pDVar3 = GetDMScriptRoot();
  if (pDVar3->submanager != (TGameSubManager *)0x0) {
    pDVar3 = GetDMScriptRoot();
    iVar1 = *(int *)&pDVar3->submanager->field_0x168;
    cVar2 = FUN_004a6b30();
    if (cVar2 != '\0') {
      local_5 = true;
      puVar4 = _Collection_GetItem(*(TCollection_Internal **)(iVar1 + 0x7c),wallindex);
      *leftx = *(float *)(puVar4 + 0x14);
      puVar4 = _Collection_GetItem(*(TCollection_Internal **)(iVar1 + 0x7c),wallindex);
      *(undefined4 *)leftz = *(undefined4 *)(puVar4 + 0x1c);
      puVar4 = _Collection_GetItem(*(TCollection_Internal **)(iVar1 + 0x7c),wallindex);
      *(undefined4 *)rightx = *(undefined4 *)(puVar4 + 0x20);
      puVar4 = _Collection_GetItem(*(TCollection_Internal **)(iVar1 + 0x7c),wallindex);
      *(undefined4 *)rightz = *(undefined4 *)(puVar4 + 0x28);
    }
  }
  return local_5;
}


// --- GetWallMaxCollidedCount  @006554e4  body=150  c=0/8 ---
//   callees: FUN_00747558, FUN_007481e0, FUN_0074b05c, FUN_0074b068, GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrClr, _TGameObject_GetCustomName


/* DWS-native: function GetWallMaxCollidedCount(gohandle: Integer): Integer */

int __stdcall GetWallMaxCollidedCount(int gohandle)

{
  DMScriptRoot *pDVar1;
  TGameObject *pTVar2;
  int iVar3;
  char *pcVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  char *local_8;
  
  puStack_14 = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_18 = &LAB_0065557a;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)pDVar1,gohandle);
  if (pTVar2 != (TGameObject *)0x0) {
    _TGameObject_GetCustomName(pTVar2,&local_8);
    pcVar4 = local_8;
    pDVar1 = GetDMScriptRoot();
    iVar3 = FUN_00747558(*(undefined4 *)&pDVar1->submanager->field_0x168,pcVar4);
    if (iVar3 != 0) {
      pDVar1 = GetDMScriptRoot();
      iVar3 = FUN_007481e0(*(undefined4 *)&pDVar1->submanager->field_0x168,iVar3);
      if (iVar3 != 0) {
        FUN_0074b068(iVar3);
        FUN_0074b05c(iVar3);
      }
    }
  }
  *in_FS_OFFSET = uStack_1c;
  puStack_14 = &LAB_00655581;
  puStack_18 = (undefined1 *)0x655579;
  pcVar4 = _System_LStrClr(&local_8);
  return (int)pcVar4;
}


// --- GetWallNearestPoint  @006b25e0  body=213  c=0/5 ---
//   callees: FUN_004a3910, FUN_004a5a20, GetDMScriptRoot, _Collection_GetItem, _Vector_Init3Reversed


/* DWS-native: procedure GetWallNearestPoint(const posx, posy: Float; var resx, resy: Float) */

void __stdcall GetWallNearestPoint(float posx,float posy,float *resx,float resy)

{
  int iVar1;
  DMScriptRoot *pDVar2;
  undefined *puVar3;
  undefined4 in_ECX;
  int idx;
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
  _Vector_Init3Reversed(local_30,0,in_ECX,posy,0,posx);
  pDVar2 = GetDMScriptRoot();
  iVar1 = *(int *)&pDVar2->submanager->field_0x168;
  iVar4 = *(int *)(*(int *)(iVar1 + 0x7c) + 0xc);
  if (-1 < iVar4 + -1) {
    idx = 0;
    do {
      puVar3 = _Collection_GetItem(*(TCollection_Internal **)(iVar1 + 0x7c),idx);
      local_18 = *(undefined4 *)(puVar3 + 0x14);
      local_14 = *(undefined4 *)(puVar3 + 0x18);
      local_10 = *(undefined4 *)(puVar3 + 0x1c);
      puVar3 = _Collection_GetItem(*(TCollection_Internal **)(iVar1 + 0x7c),idx);
      local_24 = *(undefined4 *)(puVar3 + 0x20);
      local_20 = *(undefined4 *)(puVar3 + 0x24);
      local_1c = *(undefined4 *)(puVar3 + 0x28);
      FUN_004a5a20(local_30,&local_18,&local_24,local_3c);
      FUN_004a3910(local_30,local_3c);
      local_c = (float)in_ST0;
      if (local_c < local_8) {
        *resx = local_3c[0];
        *(undefined4 *)resy = local_34;
        local_8 = local_c;
      }
      idx = idx + 1;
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


// --- GetWallNearestPointAndIndex  @006b26b8  body=231  c=0/5 ---
//   callees: FUN_004a3910, FUN_004a5a20, GetDMScriptRoot, _Collection_GetItem, _Vector_Init3Reversed


/* DWS-native: procedure GetWallNearestPointAndIndex(const posx, posy: Float; var resx, resy: Float;
   var index: Integer) */

void __stdcall GetWallNearestPointAndIndex(float posx,float posy,float *resx,float resy,int *index)

{
  int iVar1;
  DMScriptRoot *pDVar2;
  undefined *puVar3;
  undefined4 in_ECX;
  int idx;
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
  _Vector_Init3Reversed(local_30,0,in_ECX,posy,0,posx);
  pDVar2 = GetDMScriptRoot();
  iVar1 = *(int *)&pDVar2->submanager->field_0x168;
  iVar4 = *(int *)(*(int *)(iVar1 + 0x7c) + 0xc);
  if (-1 < iVar4 + -1) {
    idx = 0;
    do {
      puVar3 = _Collection_GetItem(*(TCollection_Internal **)(iVar1 + 0x7c),idx);
      local_18 = *(undefined4 *)(puVar3 + 0x14);
      local_14 = *(undefined4 *)(puVar3 + 0x18);
      local_10 = *(undefined4 *)(puVar3 + 0x1c);
      puVar3 = _Collection_GetItem(*(TCollection_Internal **)(iVar1 + 0x7c),idx);
      local_24 = *(undefined4 *)(puVar3 + 0x20);
      local_20 = *(undefined4 *)(puVar3 + 0x24);
      local_1c = *(undefined4 *)(puVar3 + 0x28);
      FUN_004a5a20(local_30,&local_18,&local_24,local_3c);
      FUN_004a3910(local_30,local_3c);
      local_c = (float)in_ST0;
      if (local_c < local_8) {
        *index = idx;
        *resx = local_3c[0];
        *(undefined4 *)resy = local_34;
        local_8 = local_c;
      }
      idx = idx + 1;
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


// --- GetWin32VideoControllerInfo  @006109b4  body=972  c=0/12 ---
//   callees: CoInitialize, CoUninitialize, FUN_00407660, FUN_00419b08, FUN_0041d16c, FUN_0041de58, FUN_0041e294, FUN_0041e37c, ... +4 more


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


// --- GetWindowMonitorDPI  @00611704  body=22  c=0/3 ---
//   callees: FUN_0057c5b4, FUN_00607f10, GetDMScriptRoot


/* DWS-native: function GetWindowMonitorDPI: integer */

int __stdcall GetWindowMonitorDPI(void)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  FUN_0057c5b4(*(undefined4 *)&pDVar1->submanager->field_0x54);
  iVar2 = FUN_00607f10();
  return iVar2;
}


// --- GetYear  @006a903c  body=36  c=0/3 ---
//   callees: FUN_00705db4, FUN_00872ebc, GetDMScriptRoot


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


// --- HTTPGetData  @00686690  body=63  c=0/1 ---
//   callees: FUN_0067e180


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


// --- HTTPGetPars  @006866dc  body=135  c=0/4 ---
//   callees: FUN_0042861c, FUN_0067e180, FUN_008983a4, _TObject_Free


/* DWS-native: procedure HTTPGetPars(parser: Integer; const url: string; const conntimeout,
   recvtimeout, sendtimeout, maxfilesize: integer) */

void __stdcall
HTTPGetPars(int parser,char *url,int conntimeout,int recvtimeout,int sendtimeout,int maxfilesize)

{
  undefined *obj;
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
  obj = (undefined *)FUN_0042861c(&PTR_LAB_00422dc4,1,local_8);
  FUN_008983a4(parser,obj);
  *in_FS_OFFSET = uStack_48;
  puStack_40 = &LAB_0068676a;
  puStack_44 = (undefined1 *)0x686762;
  _TObject_Free(obj);
  return;
}


// --- ImportCameras  @006af9c0  body=79  c=0/5 ---
//   callees: FUN_004c32fc, FUN_007aa8ac, GetCameraInfoManager, GetDMScriptRoot, _TObject_Free


/* DWS-native: procedure ImportCameras(const filename: String; clear: Boolean) */

void __stdcall ImportCameras(char *filename,bool clear)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  undefined *local_8;
  
  puStack_c = (undefined1 *)0x6af9d0;
  local_8 = (undefined *)FUN_004c32fc(filename,0,0);
  puStack_10 = &LAB_006afa0f;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraInfoManager((undefined *)pDVar1->submanager);
  FUN_007aa8ac(puVar2,local_8,clear);
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006afa16;
  puStack_10 = (undefined1 *)0x6afa0e;
  _TObject_Free(local_8);
  return;
}


// --- ImportSnapShotToCurrentMap  @006ae9e4  body=72  c=0/2 ---
//   callees: FUN_004c3618, GetDMScriptRoot


/* DWS-native: procedure ImportSnapShotToCurrentMap(const sfile: String) */

void __stdcall ImportSnapShotToCurrentMap(char *sfile)

{
  int *piVar1;
  char cVar2;
  DMScriptRoot *pDVar3;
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
    pDVar3 = GetDMScriptRoot();
    piVar1 = *(int **)&pDVar3->submanager->field_0x194;
    (**(code **)(*piVar1 + 0x4c))(piVar1,sfile);
  }
  *in_FS_OFFSET = uStack_1c;
  return;
}


// --- ImportTextCameras  @006afa78  body=55  c=0/3 ---
//   callees: FUN_007aa9d0, GetCameraInfoManager, GetDMScriptRoot


/* DWS-native: procedure ImportTextCameras(const filename: String; clear: Boolean) */

void __stdcall ImportTextCameras(char *filename,bool clear)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_10;
  undefined1 *puStack_c;
  undefined1 *puStack_8;
  
  puStack_8 = &stack0xfffffffc;
  puStack_c = &LAB_006afaaf;
  uStack_10 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_10;
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraInfoManager((undefined *)pDVar1->submanager);
  FUN_007aa9d0(puVar2,filename,clear);
  *in_FS_OFFSET = uStack_10;
  return;
}


// --- Inc  @0060e2b4  body=15  c=0/0 ---


/* DWS-native: procedure Inc(var a: Integer; b: Integer) */

void __stdcall Inc(int *a,int b)

{
  *a = *a + b;
  return;
}


// --- IndexOfLocaleTableList  @006ae81c  body=32  c=0/2 ---
//   callees: FUN_005de0d0, GetDMScriptRoot


/* DWS-native: function IndexOfLocaleTableList(const id: String): Integer */

int __stdcall IndexOfLocaleTableList(char *id)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_005de0d0(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x50 + 0x13c),id);
  return iVar2;
}


// --- IndexOfLocaleTableListByFile  @006ae83c  body=32  c=0/2 ---
//   callees: FUN_005de124, GetDMScriptRoot


/* DWS-native: function IndexOfLocaleTableListByFile(const filename: String): Integer */

int __stdcall IndexOfLocaleTableListByFile(char *filename)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_005de124(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x50 + 0x13c),filename);
  return iVar2;
}


// --- InsertCameraTrackPoint  @005ff910  body=141  c=0/5 ---
//   callees: FUN_0059954c, FUN_005999b0, FUN_00890d34, GetCameraTrackManager, GetDMScriptRoot


/* DWS-native: procedure InsertCameraTrackPoint(const name: String; index: Integer; targetx: Float;
   targety: Float; targetz: Float; eyex: Float; eyey: Float; eyez: Float) */

void __stdcall
InsertCameraTrackPoint
          (char *name,int index,float targetx,float targety,float targetz,float eyex,float eyey,
          float eyez)

{
  undefined *puVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 extraout_ECX;
  undefined4 extraout_ECX_00;
  undefined4 extraout_ECX_01;
  undefined4 extraout_ECX_02;
  undefined4 extraout_ECX_03;
  undefined4 extraout_ECX_04;
  
  GetDMScriptRoot();
  puVar1 = GetCameraTrackManager();
  if (puVar1 != (undefined *)0x0) {
    GetDMScriptRoot();
    puVar1 = GetCameraTrackManager();
    uVar2 = FUN_005999b0(puVar1,name);
    iVar3 = FUN_0059954c(uVar2,index);
    FUN_00890d34(*(undefined4 *)(iVar3 + 0x14),0,extraout_ECX,eyex);
    FUN_00890d34(*(undefined4 *)(iVar3 + 0x14),1,extraout_ECX_00,eyey);
    FUN_00890d34(*(undefined4 *)(iVar3 + 0x14),2,extraout_ECX_01,eyez);
    FUN_00890d34(*(undefined4 *)(iVar3 + 0x10),0,extraout_ECX_02,targetx);
    FUN_00890d34(*(undefined4 *)(iVar3 + 0x10),1,extraout_ECX_03,targety);
    FUN_00890d34(*(undefined4 *)(iVar3 + 0x10),2,extraout_ECX_04,targetz);
  }
  return;
}


// --- Int64ToStr  @0060e0e0  body=48  c=0/2 ---
//   callees: FUN_00405664, FUN_00406934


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


// --- IntToStr  @0060e140  body=18  c=0/1 ---
//   callees: FUN_0040c758


/* DWS-native: function IntToStr(val: Integer): String */

char * __stdcall IntToStr(int val)

{
  char *pcVar1;
  undefined4 in_stack_00000008;
  
  pcVar1 = (char *)FUN_0040c758(in_stack_00000008,val);
  return pcVar1;
}


// --- IsAppInDEPExceptionList  @00611250  body=8  c=0/0 ---


/* DWS-native: function IsAppInDEPExceptionList: boolean */

bool __stdcall IsAppInDEPExceptionList(void)

{
  return (bool)*PTR_DAT_008fcd0c;
}


// --- IsChildInCircle  @006b1bec  body=88  c=0/4 ---
//   callees: FUN_00824da0, GetDMScriptRoot, GetSoundManager, _PlayersCollection_FindByName


/* DWS-native: function IsChildInCircle(const centerx, centery, radius: Float; const playername,
   basename: String): Boolean */

bool __stdcall
IsChildInCircle(float centerx,float centery,float radius,char *playername,char *basename)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  undefined4 uVar3;
  undefined *puVar4;
  float fVar5;
  float fVar6;
  
  pDVar2 = GetDMScriptRoot();
  uVar3 = _PlayersCollection_FindByName(pDVar2->submanager->players_collection,playername);
  fVar6 = centerx + 0.5;
  fVar5 = centery + 0.5;
  pDVar2 = GetDMScriptRoot();
  puVar4 = GetSoundManager((undefined *)pDVar2->submanager);
  uVar1 = FUN_00824da0(puVar4,uVar3,basename,radius,fVar5,fVar6);
  return (bool)uVar1;
}


// --- IsDelimiterCharExists  @0060f600  body=18  c=0/1 ---
//   callees: FUN_0089af80


/* DWS-native: function IsDelimiterCharExists(const value: String; const delimiter: Char): Boolean
    */

bool __stdcall IsDelimiterCharExists(char *value,int delimiter)

{
  undefined1 uVar1;
  
  uVar1 = FUN_0089af80(value,(undefined1)delimiter);
  return (bool)uVar1;
}


// --- IsElementByHandle  @0060de40  body=25  c=0/2 ---
//   callees: FUN_00706270, GetDMScriptRoot


/* DWS-native: function IsElementByHandle(index: Integer): Boolean */

bool __stdcall IsElementByHandle(int index)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706270(pDVar1,index);
  return iVar2 != 0;
}


// --- IsEngine  @006b4680  body=3  c=0/0 ---


/* DWS-native: function IsEngine: Boolean */

bool __stdcall IsEngine(void)

{
  return true;
}


// --- IsExistsGameObjectProperty  @00699fb0  body=65  c=0/4 ---
//   callees: FUN_00572df0, FUN_00573f58, FUN_00710068, GetDMScriptRoot


/* DWS-native: function IsExistsGameObjectProperty(const racename: String; const basename: String):
   Boolean */

bool __stdcall IsExistsGameObjectProperty(char *racename,char *basename)

{
  DMScriptRoot *pDVar1;
  undefined4 uVar2;
  int iVar3;
  
  pDVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710068(pDVar1->submanager);
  iVar3 = FUN_00572df0(uVar2,racename);
  if (iVar3 == 0) {
    iVar3 = 0;
  }
  else {
    iVar3 = *(int *)(iVar3 + 0x34);
  }
  if (iVar3 == 0) {
    iVar3 = 0;
  }
  else {
    iVar3 = FUN_00573f58(iVar3,basename);
  }
  return iVar3 != 0;
}


// --- IsFunctionExists  @00611920  body=173  c=2/10 ---
//   callees: FUN_00517364, FUN_00517400, FUN_00517c98, FUN_00517db4, FUN_00519134, FUN_0070e9fc, GetDMScriptRoot, _System_IntfCopy, ... +2 more
//   callers: AddProcAddress, CreateFunction


/* DWS-native: function IsFunctionExists(const funcargsdesc: string): boolean */

bool __stdcall IsFunctionExists(char *funcargsdesc)

{
  char cVar1;
  undefined *obj;
  DMScriptRoot *pDVar2;
  char *pcVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  char *local_8;
  
  puStack_14 = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_18 = &LAB_006119cd;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  obj = (undefined *)FUN_00517364(&PTR_LAB_005187e8,1);
  FUN_00517400(obj,funcargsdesc);
  FUN_00517c98(obj);
  cVar1 = FUN_00519134(obj,4);
  if (((cVar1 == '\0') && (cVar1 = FUN_00519134(obj,5), cVar1 == '\0')) ||
     (cVar1 = FUN_00517db4(obj,5), cVar1 == '\0')) {
    _System_LStrClr(&local_8);
  }
  else {
    _System_IntfCopy(&local_8,*(undefined4 *)(*(int *)(obj + 0x24) + 8));
  }
  if (local_8 != (char *)0x0) {
    pDVar2 = GetDMScriptRoot();
    FUN_0070e9fc(pDVar2,local_8);
  }
  _TObject_Free(obj);
  *in_FS_OFFSET = uStack_1c;
  puStack_14 = &LAB_006119d4;
  puStack_18 = (undefined1 *)0x6119cc;
  pcVar3 = _System_LStrClr(&local_8);
  return SUB41(pcVar3,0);
}


// --- IsInRange  @0060e3ec  body=35  c=0/0 ---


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


// --- IsInRangeInt  @0060e410  body=26  c=0/0 ---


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


// --- IsKeyDown  @00675438  body=21  c=0/1 ---
//   callees: FUN_005a22a4


/* DWS-native: function IsKeyDown(vk: Integer): Boolean */

bool __stdcall IsKeyDown(int vk)

{
  undefined1 uVar1;
  
  uVar1 = FUN_005a22a4(&PTR_LAB_005a21d0,(undefined2)vk);
  return (bool)uVar1;
}


// --- IsKeyDownByName  @00675468  body=28  c=0/2 ---
//   callees: FUN_005a22a4, GetKeyCodeByName


/* DWS-native: function IsKeyDownByName(const sname: String): Boolean */

bool __stdcall IsKeyDownByName(char *sname)

{
  undefined1 uVar1;
  int iVar2;
  
  iVar2 = GetKeyCodeByName(sname);
  uVar1 = FUN_005a22a4(&PTR_LAB_005a21d0,iVar2);
  return (bool)uVar1;
}


// --- IsPlayingCurrentScenarioImmediately  @006acc54  body=9  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function IsPlayingCurrentScenarioImmediately(): Boolean */

bool __stdcall IsPlayingCurrentScenarioImmediately(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  return (bool)pDVar1->field_0x6c;
}


// --- IsPointInHex  @0060f9e0  body=108  c=0/1 ---
//   callees: FUN_004a6ef0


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


// --- IsPointInsideCastle  @006b27a0  body=67  c=0/3 ---
//   callees: FUN_0074797c, GetDMScriptRoot, _Vector_Init3Reversed


/* DWS-native: function IsPointInsideCastle(const posx, posy: Float): Boolean */

bool __stdcall IsPointInsideCastle(float posx,float posy)

{
  DMScriptRoot *pDVar1;
  undefined4 in_ECX;
  undefined4 in_EDX;
  undefined1 unaff_BL;
  undefined1 local_10 [12];
  
  _Vector_Init3Reversed(local_10,in_EDX,in_ECX,posy,0,posx);
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    unaff_BL = FUN_0074797c(*(undefined4 *)&pDVar1->submanager->field_0x168,local_10);
  }
  return (bool)unaff_BL;
}


// --- IsPositionInMapWorld  @006ac6a0  body=175  c=0/2 ---
//   callees: FUN_007101f8, GetDMScriptRoot


/* DWS-native: function IsPositionInMapWorld(x: Float; y: Float; z: Float): Boolean */

bool __stdcall IsPositionInMapWorld(float x,float y,float z)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_007101f8(pDVar1->submanager);
  iVar3 = (int)*(uint *)(iVar2 + 0xd4) >> 1;
  if (iVar3 < 0) {
    iVar3 = iVar3 + (uint)((*(uint *)(iVar2 + 0xd4) & 1) != 0);
  }
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_007101f8(pDVar1->submanager);
  iVar4 = (int)*(uint *)(iVar2 + 0xd8) >> 1;
  if (iVar4 < 0) {
    iVar4 = iVar4 + (uint)((*(uint *)(iVar2 + 0xd8) & 1) != 0);
  }
  if (0.0 <= (float)iVar3 + x) {
    pDVar1 = GetDMScriptRoot();
    iVar2 = FUN_007101f8(pDVar1->submanager);
    if (((float)iVar3 + x <= (float)*(int *)(iVar2 + 0xd4)) && (0.0 <= (float)iVar4 + z)) {
      pDVar1 = GetDMScriptRoot();
      iVar2 = FUN_007101f8(pDVar1->submanager);
      if ((float)iVar4 + z <= (float)*(int *)(iVar2 + 0xd8)) {
        return true;
      }
    }
  }
  return false;
}


// --- IsProcessesExist  @006113a8  body=381  c=0/11 ---
//   callees: CloseHandle, FUN_00404e00, FUN_00405670, FUN_0040bf2c, FUN_0060624c, FUN_0060626c, FUN_0060628c, FUN_0089afc0, ... +3 more


/* DWS-native: function IsProcessesExist(const processes, delimiter: string; usage: integer):
   boolean */

bool __stdcall IsProcessesExist(char *processes,char *delimiter,int usage)

{
  char cVar1;
  int iVar2;
  int iVar3;
  BOOL BVar4;
  char *pcVar5;
  int *in_FS_OFFSET;
  char **ppcVar6;
  int iStack_170;
  undefined1 *puStack_16c;
  undefined1 *puStack_168;
  int iStack_164;
  undefined1 *puStack_160;
  undefined1 *puStack_15c;
  int local_158;
  undefined1 *puStack_154;
  undefined1 *puStack_150;
  char *local_140;
  undefined4 local_13c;
  uint local_138;
  undefined1 local_118 [260];
  int local_14;
  HANDLE local_10;
  char *local_c;
  undefined1 local_5;
  
  puStack_150 = &stack0xfffffffc;
  puStack_15c = &stack0xfffffffc;
  local_140 = (char *)0x0;
  local_c = (char *)0x0;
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
    iVar2 = FUN_0060626c(local_10,&local_13c);
    if (iVar2 != 0) {
      iVar2 = 0;
      local_14 = FUN_0089afc0(processes,*delimiter,0x22);
      if (local_14 < 1) {
        _System_IntfCopy(&local_c,processes);
      }
      else {
        FUN_0089b0b8(processes,*delimiter,0x22,&local_c,0);
      }
LAB_00611479:
      do {
        FUN_00405670(&local_140,local_118,0x104);
        cVar1 = FUN_0040bf2c(local_140,local_c);
        if (cVar1 != '\0') goto LAB_006114bf;
        if (usage < 1) {
LAB_006114c5:
          iVar3 = FUN_0060628c(local_10,&local_13c);
          if (iVar3 != 0) goto LAB_00611479;
        }
        else {
          if (usage < 0) {
            if (-1 < usage >> 0x1f) goto LAB_006114c5;
          }
          else if (local_138 <= (uint)usage) goto LAB_006114c5;
LAB_006114bf:
          local_5 = 1;
        }
        iVar2 = iVar2 + 1;
        ppcVar6 = &local_c;
        FUN_0089b0b8(processes,*delimiter,0x22);
        if (local_14 <= iVar2) {
          *in_FS_OFFSET = (int)ppcVar6;
          BVar4 = CloseHandle(local_10);
          return SUB41(BVar4,0);
        }
      } while( true );
    }
    FUN_00404e00();
    *in_FS_OFFSET = iStack_164;
  }
  *in_FS_OFFSET = local_158;
  puStack_150 = &LAB_00611547;
  puStack_154 = (undefined1 *)0x611537;
  _System_LStrClr(&local_140);
  puStack_154 = (undefined1 *)0x61153f;
  pcVar5 = _System_LStrClr(&local_c);
  return SUB41(pcVar5,0);
}


// --- IsSegmentWallsIntersect  @006b2574  body=106  c=0/3 ---
//   callees: FUN_00747610, GetDMScriptRoot, _Vector_Init3Reversed


/* DWS-native: function IsSegmentWallsIntersect(const x0, y0, x1, y1: Float; var xres, yres: Float):
   Boolean */

bool __stdcall IsSegmentWallsIntersect(float x0,float y0,float x1,float y1,float *xres,float yres)

{
  DMScriptRoot *pDVar1;
  undefined1 unaff_BL;
  float *pfVar2;
  float local_28 [2];
  undefined4 local_20;
  undefined1 local_1c [12];
  undefined1 local_10 [12];
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    _Vector_Init3Reversed(local_10);
    _Vector_Init3Reversed(local_1c);
    pfVar2 = local_28;
    pDVar1 = GetDMScriptRoot();
    unaff_BL = FUN_00747610(*(undefined4 *)&pDVar1->submanager->field_0x168,local_10,local_1c,pfVar2
                           );
    *xres = local_28[0];
    *(undefined4 *)yres = local_20;
  }
  return (bool)unaff_BL;
}


// --- IsWindows81OrLater  @006116f4  body=6  c=0/1 ---
//   callees: FUN_00607e84


/* DWS-native: function IsWindows81OrLater: boolean */

bool __stdcall IsWindows81OrLater(void)

{
  bool bVar1;
  
  bVar1 = (bool)FUN_00607e84();
  return bVar1;
}


// --- KeyPressed  @00675450  body=24  c=0/1 ---
//   callees: FUN_005a2374


/* DWS-native: function KeyPressed(minvkcode: Integer): Integer */

int __stdcall KeyPressed(int minvkcode)

{
  uint uVar1;
  
  uVar1 = FUN_005a2374(&PTR_LAB_005a21d0,(undefined2)minvkcode);
  return uVar1 & 0xffff;
}


// --- LastFrameTime  @006b4704  body=26  c=0/2 ---
//   callees: FUN_0057d0bc, GetDMScriptRoot


/* DWS-native: function LastFrameTime: Float */

float __stdcall LastFrameTime(void)

{
  DMScriptRoot *pDVar1;
  float fVar2;
  
  pDVar1 = GetDMScriptRoot();
  fVar2 = (float)FUN_0057d0bc(*(undefined4 *)&pDVar1->submanager->field_0x54);
  return fVar2;
}


// --- LensFlareDataListClear  @00603b84  body=40  c=0/2 ---
//   callees: FUN_007e89f0, GetDMScriptRoot


/* DWS-native: procedure LensFlareDataListClear */

void __stdcall LensFlareDataListClear(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    FUN_007e89f0(*(undefined4 *)(*(int *)(*(int *)&pDVar1->submanager->field_0x50 + 0x188) + 0x13c))
    ;
  }
  return;
}


// --- Lerp  @0060e2d4  body=30  c=0/1 ---
//   callees: FUN_004a2b6c


/* DWS-native: function Lerp(const a, b, t: Float): Float */

float __stdcall Lerp(float a,float b,float t)

{
  float fVar1;
  
  fVar1 = (float)FUN_004a2b6c();
  return fVar1;
}


// --- Ln  @0060e448  body=25  c=0/0 ---


/* DWS-native: function Ln(const val: Float): Float */

float __stdcall Ln(float val)

{
  float in_EAX;
  
  return in_EAX;
}


// --- LoadImageToMaterial  @0067b66c  body=118  c=0/6 ---
//   callees: FUN_00434d58, FUN_004e659c, FUN_00770a50, GetDMScriptRoot, GetGUIRoot, _TObject_Free


/* DWS-native: function LoadImageToMaterial(const simagefile: String; const smaterial: String):
   Boolean */

bool __stdcall LoadImageToMaterial(char *simagefile,char *smaterial)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  undefined *puVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *puStack_10;
  undefined *local_c;
  undefined1 local_5;
  
  puStack_10 = &stack0xfffffffc;
  local_5 = 0;
  local_c = (undefined *)0x0;
  puStack_14 = &LAB_0067b6e2;
  uStack_18 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_18;
  local_c = (undefined *)FUN_00434d58(&PTR_LAB_0043061c,1);
  cVar1 = FUN_004e659c(&PTR_FUN_004e62f4,simagefile,local_c);
  if (cVar1 != '\0') {
    pDVar2 = GetDMScriptRoot();
    puVar3 = GetGUIRoot((undefined *)pDVar2->submanager);
    local_5 = FUN_00770a50(puVar3,smaterial,*(undefined4 *)(local_c + 0xc));
  }
  *in_FS_OFFSET = 0;
  puStack_14 = &LAB_0067b6e9;
  uStack_18 = 0x67b6e1;
  _TObject_Free(local_c);
  return SUB41(local_c,0);
}


// --- LoadLibrary  @00611758  body=55  c=0/2 ---
//   callees: LoadLibraryA, _PChar_NullToEmpty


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
  lpLibFileName = (LPCSTR)_PChar_NullToEmpty(libname);
  pHVar1 = LoadLibraryA(lpLibFileName);
  *in_FS_OFFSET = uStack_1c;
  return (int)pHVar1;
}


// --- LoadPatterns  @006b27e4  body=46  c=0/2 ---
//   callees: FUN_0075d81c, GetDMScriptRoot


/* DWS-native: procedure LoadPatterns(const binload, objload: Boolean) */

void __stdcall LoadPatterns(bool binload,bool objload)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    FUN_0075d81c(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x50 + 0x168),binload,objload);
  }
  return;
}


// --- LoadSerialFromParser  @006c5764  body=43  c=0/3 ---
//   callees: FUN_0070643c, FUN_0070c4b4, GetDMScriptRoot


/* DWS-native: procedure LoadSerialFromParser(const parserhnd: Integer; clean: Boolean) */

void __stdcall LoadSerialFromParser(int parserhnd,bool clean)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070643c(pDVar1,parserhnd);
  if (iVar2 != 0) {
    pDVar1 = GetDMScriptRoot();
    FUN_0070c4b4(pDVar1,parserhnd,clean);
  }
  return;
}


// --- LoadStreamTypeBase  @006c55a0  body=39  c=0/2 ---
//   callees: FUN_0070bb04, GetDMScriptRoot


/* DWS-native: procedure LoadStreamTypeBase(const fs: Integer; const typ, addr: Pointer; const nam:
   String; const sm: Integer; useproc: boolean) */

void __stdcall
LoadStreamTypeBase(int fs,undefined *typ,undefined *addr,char *nam,int sm,bool useproc)

{
  uint uVar1;
  DMScriptRoot *pDVar2;
  
  uVar1 = (uint)useproc;
  pDVar2 = GetDMScriptRoot();
  FUN_0070bb04(pDVar2,fs,typ,uVar1,sm,nam,addr);
  return;
}


// --- LockThreadAcquire  @006c4a5c  body=30  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure LockThreadAcquire */

void __stdcall LockThreadAcquire(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (*(int *)&pDVar1->field_0xfc != 0) {
    pDVar1 = GetDMScriptRoot();
    (**(code **)**(undefined4 **)&pDVar1->field_0xfc)();
  }
  return;
}


// --- LockThreadRelease  @006c4a7c  body=31  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure LockThreadRelease */

void __stdcall LockThreadRelease(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (*(int *)&pDVar1->field_0xfc != 0) {
    pDVar1 = GetDMScriptRoot();
    (**(code **)(**(int **)&pDVar1->field_0xfc + 4))();
  }
  return;
}


// --- LowerTerrain  @006b307c  body=53  c=0/3 ---
//   callees: FUN_007101f8, FUN_0080f5dc, GetDMScriptRoot


/* DWS-native: procedure LowerTerrain(const x, y: Integer; const round: Boolean; const mb: Integer;
   const delta: Float) */

void __stdcall LowerTerrain(int x,int y,bool round,int mb,float delta)

{
  DMScriptRoot *pDVar1;
  uint uVar2;
  uint uVar3;
  undefined4 uVar4;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    uVar2 = (uint)round;
    uVar3 = mb & 0xff;
    pDVar1 = GetDMScriptRoot();
    uVar4 = FUN_007101f8(pDVar1->submanager);
    FUN_0080f5dc(uVar4,x,y,delta,uVar3,uVar2);
  }
  return;
}


// --- MathCeil  @0060e20c  body=22  c=0/1 ---
//   callees: FUN_00439fbc


/* DWS-native: function MathCeil(const val: Float): Integer */

int __stdcall MathCeil(float val)

{
  int iVar1;
  
  iVar1 = FUN_00439fbc();
  return iVar1;
}


// --- Max  @0060e23c  body=19  c=0/0 ---


/* DWS-native: function Max(const a, b: Integer): Integer */

int __stdcall Max(int a,int b)

{
  if (a <= b) {
    a = b;
  }
  return a;
}


// --- MaxFloat  @0060e264  body=37  c=0/0 ---


/* DWS-native: function MaxFloat(const a, b: Float): Float */

float __stdcall MaxFloat(float a,float b)

{
  if (b < a) {
    b = a;
  }
  return b;
}


// --- MergeStreamTypeBase  @006c55c8  body=47  c=0/2 ---
//   callees: FUN_0070b54c, GetDMScriptRoot


/* DWS-native: procedure MergeStreamTypeBase(const fs: Integer; const typdst, addr: Pointer; const
   nam: String; const sm: Integer; useproc: boolean; const typsrc: Pointer; const compared: boolean)
    */

void __stdcall
MergeStreamTypeBase(int fs,undefined *typdst,undefined *addr,char *nam,int sm,bool useproc,
                   undefined *typsrc,bool compared)

{
  uint uVar1;
  uint uVar2;
  DMScriptRoot *pDVar3;
  
  uVar1 = (uint)useproc;
  uVar2 = (uint)compared;
  pDVar3 = GetDMScriptRoot();
  FUN_0070b54c(pDVar3,fs,typsrc,uVar2,uVar1,sm,nam,addr,typdst);
  return;
}


// --- Min  @0060e250  body=19  c=0/0 ---


/* DWS-native: function Min(const a, b: Integer): Integer */

int __stdcall Min(int a,int b)

{
  if (b <= a) {
    a = b;
  }
  return a;
}


// --- MinFloat  @0060e28c  body=37  c=0/0 ---


/* DWS-native: function MinFloat(const a, b: Float): Float */

float __stdcall MinFloat(float a,float b)

{
  if (a < b) {
    b = a;
  }
  return b;
}


// --- MoveMem  @006c45c0  body=66  c=0/1 ---
//   callees: _System_MoveMem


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
    _System_MoveMem(source,*dest);
  }
  *in_FS_OFFSET = uStack_1c;
  return;
}


// --- NeedRestartGUI  @0067b730  body=19  c=0/3 ---
//   callees: FUN_0076c710, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure NeedRestartGUI */

void __stdcall NeedRestartGUI(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  GetGUIRoot((undefined *)pDVar1->submanager);
  FUN_0076c710();
  return;
}


// --- OctreeRayCastIntersect  @006550b8  body=151  c=0/4 ---
//   callees: FUN_007cd1e0, GetDMScriptRoot, ValidateGameObjectHandle, _Vector_Init4Reversed


/* DWS-native: function OctreeRayCastIntersect(gohandle: Integer; rs_x, rs_y, rs_z: Float; dir_x,
   dir_y, dir_z: Float; var p_x, p_y, p_z: Float; var n_x, n_y, n_z: Float): Boolean */

bool __stdcall
OctreeRayCastIntersect
          (int gohandle,float rs_x,float rs_y,float rs_z,float dir_x,float dir_y,float dir_z,
          float *p_x,float p_y,float p_z,float *n_x,float n_y,float n_z)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  undefined1 unaff_BL;
  float *pfVar2;
  float *pfVar3;
  undefined1 local_44 [16];
  undefined1 local_34 [16];
  float local_24;
  undefined4 local_20;
  undefined4 local_1c;
  float local_14;
  undefined4 local_10;
  undefined4 local_c;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    pfVar3 = &local_14;
    pfVar2 = &local_24;
    _Vector_Init4Reversed(local_34);
    _Vector_Init4Reversed(local_44);
    unaff_BL = FUN_007cd1e0(pTVar1,local_44,local_34,pfVar2,pfVar3);
    *p_x = local_14;
    *(undefined4 *)p_y = local_10;
    *(undefined4 *)p_z = local_c;
    *n_x = local_24;
    *(undefined4 *)n_y = local_20;
    *(undefined4 *)n_z = local_1c;
  }
  return (bool)unaff_BL;
}


// --- OctreeRayCastIntersectChildren  @00655150  body=151  c=0/4 ---
//   callees: FUN_007cd1fc, GetDMScriptRoot, ValidateGameObjectHandle, _Vector_Init4Reversed


/* DWS-native: function OctreeRayCastIntersectChildren(gohandle: Integer; rs_x, rs_y, rs_z: Float;
   dir_x, dir_y, dir_z: Float; var p_x, p_y, p_z: Float; var n_x, n_y, n_z: Float): Boolean */

bool __stdcall
OctreeRayCastIntersectChildren
          (int gohandle,float rs_x,float rs_y,float rs_z,float dir_x,float dir_y,float dir_z,
          float *p_x,float p_y,float p_z,float *n_x,float n_y,float n_z)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  undefined1 unaff_BL;
  float *pfVar2;
  float *pfVar3;
  undefined1 local_44 [16];
  undefined1 local_34 [16];
  float local_24;
  undefined4 local_20;
  undefined4 local_1c;
  float local_14;
  undefined4 local_10;
  undefined4 local_c;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    pfVar3 = &local_14;
    pfVar2 = &local_24;
    _Vector_Init4Reversed(local_34);
    _Vector_Init4Reversed(local_44);
    unaff_BL = FUN_007cd1fc(pTVar1,local_44,local_34,pfVar2,pfVar3);
    *p_x = local_14;
    *(undefined4 *)p_y = local_10;
    *(undefined4 *)p_z = local_c;
    *n_x = local_24;
    *(undefined4 *)n_y = local_20;
    *(undefined4 *)n_z = local_1c;
  }
  return (bool)unaff_BL;
}


// --- OneSideConnectTrackNodesByHandle  @0068a810  body=82  c=0/4 ---
//   callees: FUN_007063ac, FUN_007e5cb0, FUN_007e5fa8, GetDMScriptRoot


/* DWS-native: procedure OneSideConnectTrackNodesByHandle(const tnhandle1, tnhandle2 : Integer) */

void __stdcall OneSideConnectTrackNodesByHandle(int tnhandle1,int tnhandle2)

{
  DMScriptRoot *pDVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  pDVar1 = GetDMScriptRoot();
  uVar2 = FUN_007e5fa8(*(undefined4 *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x5c));
  pDVar1 = GetDMScriptRoot();
  iVar3 = FUN_007063ac(pDVar1,tnhandle1);
  pDVar1 = GetDMScriptRoot();
  iVar4 = FUN_007063ac(pDVar1,tnhandle2);
  if ((iVar3 != 0) && (iVar4 != 0)) {
    FUN_007e5cb0(uVar2,iVar3,iVar4);
  }
  return;
}


// --- OpenURL  @006b882c  body=73  c=0/2 ---
//   callees: ShellExecuteA, _PChar_NullToEmpty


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
  lpFile = (LPCSTR)_PChar_NullToEmpty(url);
  ShellExecuteA(*(HWND *)(*(int *)PTR_DAT_008fc6ac + 0x30),"open",lpFile,lpParameters,lpDirectory,
                nShowCmd);
  *in_FS_OFFSET = uStack_1c;
  return;
}


// --- Ord  @0060e08c  body=29  c=0/1 ---
//   callees: _System_LStrLen


/* DWS-native: function Ord(const val: String): Byte */

byte __stdcall Ord(char *val)

{
  byte bVar1;
  int iVar2;
  
  iVar2 = _System_LStrLen(val);
  if (iVar2 < 1) {
    bVar1 = 0;
  }
  else {
    bVar1 = *val;
  }
  return bVar1;
}


// --- PaintTerrain  @006b3158  body=107  c=0/3 ---
//   callees: FUN_007101f8, FUN_0080ef04, GetDMScriptRoot


/* DWS-native: procedure PaintTerrain(const x, y: Float; const tilebrush, cliffbrush, waterbrush:
   Integer; const ramp: Boolean; const cliffapply, level, size: Integer; const round, reproduce:
   Boolean) */

void __stdcall
PaintTerrain(float x,float y,int tilebrush,int cliffbrush,int waterbrush,bool ramp,int cliffapply,
            int level,int size,bool round,bool reproduce)

{
  DMScriptRoot *pDVar1;
  undefined4 uVar2;
  undefined2 local_18;
  undefined2 local_16;
  undefined2 local_14;
  bool local_12;
  undefined1 local_11;
  undefined1 local_10;
  undefined1 local_f;
  bool local_e;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    local_18 = (undefined2)tilebrush;
    local_16 = (undefined2)cliffbrush;
    local_14 = (undefined2)waterbrush;
    local_12 = ramp;
    local_11 = (undefined1)cliffapply;
    local_10 = (undefined1)level;
    local_f = (undefined1)size;
    local_e = round;
    pDVar1 = GetDMScriptRoot();
    uVar2 = FUN_007101f8(pDVar1->submanager);
    FUN_0080ef04(uVar2,&local_18,reproduce,y,x);
  }
  return;
}


// --- PlateauTerrain  @006b30b4  body=54  c=0/3 ---
//   callees: FUN_007101f8, FUN_0080f710, GetDMScriptRoot


/* DWS-native: procedure PlateauTerrain(const x, y: Integer; const round: Boolean; const mb:
   Integer; const reproduce: Boolean) */

void __stdcall PlateauTerrain(int x,int y,bool round,int mb,bool reproduce)

{
  DMScriptRoot *pDVar1;
  uint uVar2;
  uint uVar3;
  uint uVar4;
  undefined4 uVar5;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    uVar2 = (uint)round;
    uVar3 = mb & 0xff;
    uVar4 = (uint)reproduce;
    pDVar1 = GetDMScriptRoot();
    uVar5 = FUN_007101f8(pDVar1->submanager);
    FUN_0080f710(uVar5,x,y,uVar4,uVar3,uVar2);
  }
  return;
}


// --- PlayCurrentScenarioImmediately  @006acc04  body=78  c=0/4 ---
//   callees: FUN_007a4a90, FUN_007a4b94, GetDMScriptRoot, GetPlayersCollection


/* DWS-native: procedure PlayCurrentScenarioImmediately() */

void __stdcall PlayCurrentScenarioImmediately(void)

{
  DMScriptRoot *pDVar1;
  TGameSubManager *pTVar2;
  undefined *puVar3;
  int iVar4;
  
  pDVar1 = GetDMScriptRoot();
  pDVar1->field_0x6c = 1;
  pTVar2 = (TGameSubManager *)GetDMScriptRoot();
  puVar3 = GetPlayersCollection(pTVar2);
  if (puVar3 != (undefined *)0x0) {
    pTVar2 = (TGameSubManager *)GetDMScriptRoot();
    puVar3 = GetPlayersCollection(pTVar2);
    iVar4 = FUN_007a4b94(*(undefined4 *)(puVar3 + 0x44));
    if (iVar4 != 0) {
      pTVar2 = (TGameSubManager *)GetDMScriptRoot();
      puVar3 = GetPlayersCollection(pTVar2);
      FUN_007a4b94(*(undefined4 *)(puVar3 + 0x44));
      FUN_007a4a90();
    }
  }
  pDVar1 = GetDMScriptRoot();
  pDVar1->field_0x6c = 0;
  return;
}


// --- PointInSector  @0060e850  body=95  c=0/0 ---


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


// --- PointLineClosestPoint  @0060e8b4  body=109  c=0/2 ---
//   callees: FUN_004a597c, _Vector_Init3Reversed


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
  _Vector_Init3Reversed(local_1c,in_EDX,in_ECX,ldz,ldy,ldx);
  puVar2 = local_1c;
  _Vector_Init3Reversed(local_28);
  puVar1 = local_28;
  _Vector_Init3Reversed(local_34);
  FUN_004a597c(local_34,puVar1,puVar2,pfVar3);
  *x = local_10;
  *(undefined4 *)y = local_c;
  *(undefined4 *)z = local_8;
  return;
}


// --- PointerToAddr  @006c4500  body=10  c=0/0 ---


/* DWS-native: function PointerToAddr(const p: Pointer): Integer */

int __stdcall PointerToAddr(undefined *p)

{
  return (int)p;
}


// --- Pow  @0060e42c  body=27  c=0/1 ---
//   callees: FUN_004a6410


/* DWS-native: function Pow(const base, exponent: Float): Float */

float __stdcall Pow(float base,float exponent)

{
  float fVar1;
  
  fVar1 = (float)FUN_004a6410();
  return fVar1;
}


// --- PreloadAmbientThread  @006bc9f8  body=154  c=0/6 ---
//   callees: FUN_00514d0c, FUN_007102a4, FUN_00834e0c, FUN_008351cc, GetDMScriptRoot, _Collection_Count


/* DWS-native: function PreloadAmbientThread(thread: Integer): Boolean */

bool __stdcall PreloadAmbientThread(int thread)

{
  undefined4 uVar1;
  char cVar2;
  bool bVar3;
  int iVar4;
  int iVar5;
  DMScriptRoot *pDVar6;
  int *piVar7;
  
  if (thread == 0) {
    bVar3 = false;
  }
  else {
    iVar4 = _Collection_Count(*(TCollection_Internal **)(thread + 8));
    iVar4 = iVar4 + -1;
    if (-1 < iVar4) {
      do {
        iVar5 = FUN_00834e0c(*(undefined4 *)(thread + 8),iVar4);
        uVar1 = *(undefined4 *)(iVar5 + 0x10);
        pDVar6 = GetDMScriptRoot();
        iVar5 = FUN_007102a4(pDVar6->submanager);
        iVar5 = FUN_00514d0c(*(undefined4 *)(*(int *)(iVar5 + 0x10) + 0x30),uVar1);
        if (iVar5 != 0) {
          pDVar6 = GetDMScriptRoot();
          piVar7 = (int *)FUN_008351cc(*(undefined4 *)&pDVar6->submanager->field_0x88);
          cVar2 = (**(code **)(*piVar7 + 0x44))(piVar7,*(undefined4 *)(iVar5 + 0x14));
          if (cVar2 == '\0') {
            pDVar6 = GetDMScriptRoot();
            piVar7 = (int *)FUN_008351cc(*(undefined4 *)&pDVar6->submanager->field_0x88);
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


// --- PrepareSpaceChildren  @006b2464  body=30  c=0/3 ---
//   callees: FUN_00828254, GetDMScriptRoot, GetSoundManager


/* DWS-native: procedure PrepareSpaceChildren */

void __stdcall PrepareSpaceChildren(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    GetSoundManager((undefined *)pDVar1->submanager);
    FUN_00828254();
  }
  return;
}


// --- ProcessesToParserStruct  @00611554  body=293  c=0/9 ---
//   callees: CloseHandle, FUN_00404e00, FUN_0040ddf8, FUN_0060624c, FUN_0060626c, FUN_0060628c, FUN_00895430, _System_LStrAsg, ... +1 more


/* DWS-native: procedure ProcessesToParserStruct(const parser: integer) */

void __stdcall ProcessesToParserStruct(int parser)

{
  int iVar1;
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
  char *local_134;
  undefined4 local_130;
  undefined4 local_12c;
  undefined1 local_10c [260];
  HANDLE local_8;
  
  puStack_154 = &stack0xfffffffc;
  puStack_160 = &stack0xfffffffc;
  local_134 = (char *)0x0;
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
    iVar1 = FUN_0060626c(local_8,&local_130);
    if (iVar1 != 0) {
      do {
        iVar1 = FUN_00895430(parser,&DAT_006116ac);
        local_144 = local_10c;
        local_140 = 6;
        local_13c = local_12c;
        local_138 = 0;
        FUN_0040ddf8("%s %d",&local_144,1,&local_134);
        _System_LStrAsg((char **)(iVar1 + 0x10),local_134);
        iVar1 = FUN_0060628c(local_8,&local_130);
      } while (iVar1 != 0);
      *in_FS_OFFSET = uStack_174;
      uStack_174 = 0x61165f;
      CloseHandle(local_8);
      return;
    }
    FUN_00404e00();
    *in_FS_OFFSET = uStack_168;
  }
  *in_FS_OFFSET = local_15c;
  puStack_154 = &LAB_0061169b;
  puStack_158 = (undefined1 *)0x611693;
  _System_LStrClr(&local_134);
  return;
}


// --- PutDecalByName  @006b37e4  body=70  c=0/5 ---
//   callees: FUN_00710220, FUN_0080c680, FUN_00890d00, GetDMScriptRoot, _Vector_Init3Reversed


/* DWS-native: function PutDecalByName(const x, y: Float; const decalname: String): Integer */

int __stdcall PutDecalByName(float x,float y,char *decalname)

{
  DMScriptRoot *pDVar1;
  undefined4 uVar2;
  int iVar3;
  undefined1 local_10 [12];
  
  pDVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710220(pDVar1->submanager);
  iVar3 = FUN_0080c680(uVar2,decalname);
  if (iVar3 != 0) {
    _Vector_Init3Reversed(local_10);
    FUN_00890d00(*(undefined4 *)(iVar3 + 0x44),local_10);
  }
  return iVar3;
}


// --- RaiseTerrain  @006b3044  body=53  c=0/3 ---
//   callees: FUN_007101f8, FUN_0080f4a8, GetDMScriptRoot


/* DWS-native: procedure RaiseTerrain(const x, y: Integer; const round: Boolean; const mb: Integer;
   const delta: Float) */

void __stdcall RaiseTerrain(int x,int y,bool round,int mb,float delta)

{
  DMScriptRoot *pDVar1;
  uint uVar2;
  uint uVar3;
  undefined4 uVar4;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    uVar2 = (uint)round;
    uVar3 = mb & 0xff;
    pDVar1 = GetDMScriptRoot();
    uVar4 = FUN_007101f8(pDVar1->submanager);
    FUN_0080f4a8(uVar4,x,y,delta,uVar3,uVar2);
  }
  return;
}


// --- RayCastHeight  @006afda4  body=34  c=0/2 ---
//   callees: FUN_007175f0, GetDMScriptRoot


/* DWS-native: function RayCastHeight(x, y: Float): Float */

float __stdcall RayCastHeight(float x,float y)

{
  DMScriptRoot *pDVar1;
  float fVar2;
  undefined1 local_8 [4];
  
  pDVar1 = GetDMScriptRoot();
  fVar2 = (float)FUN_007175f0(pDVar1->submanager,local_8);
  return fVar2;
}


// --- RayCastTerrain  @006afdc8  body=180  c=0/5 ---
//   callees: FUN_004a257c, FUN_004a3224, FUN_007101f8, GetDMScriptRoot, _Vector_Init4Reversed


/* DWS-native: function RayCastTerrain(x1, y1, z1, x2, y2, z2: Float; var xres, yres, zres: Float):
   Boolean */

bool __stdcall
RayCastTerrain(float x1,float y1,float z1,float x2,float y2,float z2,float *xres,float yres,
              float zres)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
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
  
  _Vector_Init4Reversed(local_14,in_EDX,in_ECX,0,-z1,y1,x1);
  _Vector_Init4Reversed(local_24);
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
    pDVar2 = GetDMScriptRoot();
    piVar3 = (int *)FUN_007101f8(pDVar2->submanager);
    uVar1 = (**(code **)(*piVar3 + 100))(piVar3,local_14,local_34,uVar4,pfVar5);
    *xres = local_44;
    *(undefined4 *)yres = local_40;
    *(undefined4 *)zres = local_3c;
  }
  return (bool)uVar1;
}


// --- RayCastWater  @006afe80  body=73  c=0/3 ---
//   callees: FUN_007101f8, FUN_00811f68, GetDMScriptRoot


/* DWS-native: function RayCastWater(x, y: Float; var h: Float): Boolean */

bool __stdcall RayCastWater(float x,float y,float *h)

{
  float fVar1;
  DMScriptRoot *pDVar2;
  float10 in_ST0;
  
  pDVar2 = GetDMScriptRoot();
  FUN_007101f8(pDVar2->submanager);
  FUN_00811f68();
  *h = (float)in_ST0;
  fVar1 = *h;
  if (fVar1 <= -3.4e+38) {
    *h = 0.0;
  }
  return -3.4e+38 < fVar1;
}


// --- ReadBoolean  @006100c8  body=57  c=0/0 ---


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


// --- ReadBuffer  @006101cc  body=57  c=0/0 ---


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


// --- ReadByte  @00610188  body=57  c=0/0 ---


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


// --- ReadFloat  @00610084  body=57  c=0/0 ---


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


// --- ReadInteger  @00610040  body=57  c=0/0 ---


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


// --- ReadString  @0061010c  body=96  c=0/3 ---
//   callees: FUN_00846a44, _System_LStrAsg, _System_LStrClr


/* DWS-native: procedure ReadString(const fs: Integer; var val: String) */

void __stdcall ReadString(int fs,char **val)

{
  undefined1 *puVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_2c;
  undefined1 *puStack_28;
  undefined1 *puStack_24;
  undefined4 local_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  char *local_8;
  
  puStack_18 = &stack0xfffffffc;
  puStack_24 = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_1c = &LAB_00610176;
  local_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &local_20;
  puStack_28 = &LAB_00610156;
  uStack_2c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_2c;
  puVar1 = &stack0xfffffffc;
  if (fs != 0) {
    FUN_00846a44(fs,&local_8);
    _System_LStrAsg(val,local_8);
    puVar1 = puStack_24;
  }
  puStack_24 = puVar1;
  *in_FS_OFFSET = uStack_2c;
  *in_FS_OFFSET = local_20;
  puStack_18 = &LAB_0061017d;
  puStack_1c = (undefined1 *)0x610175;
  _System_LStrClr(&local_8);
  return;
}


// --- ReallocMem  @006c4548  body=48  c=0/1 ---
//   callees: FUN_00402ecc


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


// --- ReflectTrackNodeConnections  @0068a864  body=28  c=0/3 ---
//   callees: FUN_007e4f34, FUN_007e5fa8, GetDMScriptRoot


/* DWS-native: procedure ReflectTrackNodeConnections */

void __stdcall ReflectTrackNodeConnections(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_007e5fa8(*(undefined4 *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x5c));
  FUN_007e4f34();
  return;
}


// --- RefreshFileList  @006c4a9c  body=20  c=0/2 ---
//   callees: FUN_0070ada0, GetDMScriptRoot


/* DWS-native: function RefreshFileList(const path: String): Integer */

int __stdcall RefreshFileList(char *path)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070ada0(pDVar1,path);
  return iVar2;
}


// --- RegenerateMapNeeded  @006ac234  body=16  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure RegenerateMapNeeded() */

void __stdcall RegenerateMapNeeded(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  pDVar1->submanager->generate_needed_flag = 1;
  return;
}


// --- RegisterGUIShortcut  @006767c0  body=58  c=0/4 ---
//   callees: FUN_0076b750, FUN_007701f0, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure RegisterGUIShortcut(bignorefocus: Boolean; const name: String; const
   shortcut: String; const presstype: String; const executestate: String; tag: Integer) */

void __stdcall
RegisterGUIShortcut(bool bignorefocus,char *name,char *shortcut,char *presstype,char *executestate,
                   int tag)

{
  undefined4 uVar1;
  uint uVar2;
  DMScriptRoot *pDVar3;
  undefined *puVar4;
  
  uVar1 = FUN_0076b750(presstype);
  uVar2 = (uint)bignorefocus;
  pDVar3 = GetDMScriptRoot();
  puVar4 = GetGUIRoot((undefined *)pDVar3->submanager);
  FUN_007701f0(puVar4,shortcut,"SHIFT+CTRL+ALT+LBUTTON+RBUTTON+MBUTTON",uVar2,tag,executestate,name,
               uVar1);
  return;
}


// --- RegisterGUIShortcutIgnoreShift  @0067689c  body=56  c=0/4 ---
//   callees: FUN_0076b750, FUN_007701f0, GetDMScriptRoot, GetGUIRoot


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
  DMScriptRoot *pDVar3;
  undefined *puVar4;
  
  uVar1 = FUN_0076b750(presstype);
  uVar2 = (uint)bignorefocus;
  pDVar3 = GetDMScriptRoot();
  puVar4 = GetGUIRoot((undefined *)pDVar3->submanager);
  FUN_007701f0(puVar4,shortcut,signoreshift,uVar2,tag,executestate,name,uVar1);
  return;
}


// --- ReloadGUILoadProgressBar  @0067652c  body=114  c=0/4 ---
//   callees: FUN_005dcbec, GetDMScriptRoot, GetUIRootManager, _System_LStrClr


/* DWS-native: procedure ReloadGUILoadProgressBar() */

void __stdcall ReloadGUILoadProgressBar(void)

{
  undefined4 uVar1;
  char *pcVar2;
  DMScriptRoot *pDVar3;
  undefined *puVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  char *local_8;
  
  puStack_c = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_10 = &LAB_0067659e;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  pDVar3 = GetDMScriptRoot();
  uVar1 = *(undefined4 *)(pDVar3->submanager->path_pool_holder + 0x5c);
  pDVar3 = GetDMScriptRoot();
  FUN_005dcbec(*(undefined4 *)(*(int *)&pDVar3->submanager->field_0x50 + 0x108),uVar1,&local_8);
  pcVar2 = local_8;
  pDVar3 = GetDMScriptRoot();
  puVar4 = GetUIRootManager((undefined *)pDVar3->submanager);
  (**(code **)(**(int **)(puVar4 + 0x13c) + 0x170))(*(int **)(puVar4 + 0x13c),pcVar2);
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006765a5;
  puStack_10 = (undefined1 *)0x67659d;
  _System_LStrClr(&local_8);
  return;
}


// --- ReloadGUISaveProgressBar  @006765a8  body=114  c=0/4 ---
//   callees: FUN_005dcbec, GetDMScriptRoot, GetUIRootManager, _System_LStrClr


/* DWS-native: procedure ReloadGUISaveProgressBar() */

void __stdcall ReloadGUISaveProgressBar(void)

{
  undefined4 uVar1;
  char *pcVar2;
  DMScriptRoot *pDVar3;
  undefined *puVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  char *local_8;
  
  puStack_c = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_10 = &LAB_0067661a;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  pDVar3 = GetDMScriptRoot();
  uVar1 = *(undefined4 *)(pDVar3->submanager->path_pool_holder + 0x60);
  pDVar3 = GetDMScriptRoot();
  FUN_005dcbec(*(undefined4 *)(*(int *)&pDVar3->submanager->field_0x50 + 0x108),uVar1,&local_8);
  pcVar2 = local_8;
  pDVar3 = GetDMScriptRoot();
  puVar4 = GetUIRootManager((undefined *)pDVar3->submanager);
  (**(code **)(**(int **)(puVar4 + 0x13c) + 0x170))(*(int **)(puVar4 + 0x13c),pcVar2);
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_00676621;
  puStack_10 = (undefined1 *)0x676619;
  _System_LStrClr(&local_8);
  return;
}


// --- ReloadGameObjectBaseName  @0064826c  body=321  c=0/19 ---
//   callees: BehaviourListClear, FUN_004cc430, FUN_004cc458, FUN_00572df0, FUN_00573a00, FUN_00573ad8, FUN_00573f58, FUN_00710068, ... +11 more


/* DWS-native: procedure ReloadGameObjectBaseName(gohandle: Integer; const aracename, anewbase:
   String) */

void __stdcall ReloadGameObjectBaseName(int gohandle,char *aracename,char *anewbase)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  TGameObject *pTVar3;
  int iVar4;
  undefined *puVar5;
  undefined4 uVar6;
  undefined4 uVar7;
  undefined4 uVar8;
  undefined4 uVar9;
  undefined4 uVar10;
  undefined4 uVar11;
  undefined4 uVar12;
  undefined4 uVar13;
  undefined1 local_38 [12];
  undefined4 local_2c;
  undefined4 local_28;
  undefined4 local_24;
  undefined4 local_20;
  undefined1 local_1c [12];
  undefined1 local_10 [12];
  
  pDVar2 = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle((undefined *)pDVar2,gohandle);
  if (pTVar3 != (TGameObject *)0x0) {
    if (aracename == (char *)0x0) {
      iVar4 = FUN_007c73fc(pTVar3);
    }
    else {
      pDVar2 = GetDMScriptRoot();
      uVar6 = FUN_00710068(pDVar2->submanager);
      iVar4 = FUN_00572df0(uVar6,aracename);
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
      cVar1 = GameObjectHasBehaviours(pTVar3);
      if (cVar1 != '\0') {
        puVar5 = (undefined *)GetGameObjectBehaviours(pTVar3);
        BehaviourListClear(puVar5);
      }
      cVar1 = FUN_004cc458(pTVar3);
      if (cVar1 != '\0') {
        puVar5 = (undefined *)FUN_004cc430(pTVar3);
        BehaviourListClear(puVar5);
      }
      uVar6 = FUN_00573a00(iVar4);
      FUN_007c76b8(pTVar3,uVar6);
      _TTransform_CopyPositionTo(*(undefined4 *)&pTVar3->field_0x48,local_10);
      _TTransform_CopyPositionTo(*(undefined4 *)&pTVar3->field_0x4c,local_1c);
      uVar13 = 0;
      uVar12 = 0;
      uVar11 = 0;
      uVar10 = 0;
      uVar9 = 0;
      uVar8 = 0;
      uVar7 = 0;
      _TTransform_CopyPositionTo(pTVar3->transform,local_38);
      uVar6 = FUN_00573ad8(iVar4);
      FUN_007c6e28(pTVar3,uVar6,local_38,uVar7,uVar8,uVar9,uVar10,uVar11,uVar12,uVar13);
      FUN_007c8170(pTVar3);
      FUN_00890c7c(*(undefined4 *)&pTVar3->field_0x48,local_10);
      FUN_00890d00(*(undefined4 *)&pTVar3->field_0x4c,local_1c);
      pDVar2 = GetDMScriptRoot();
      local_24 = *(undefined4 *)&pDVar2->submanager->field_0xe0;
      local_20 = *(undefined4 *)&pDVar2->submanager->field_0xe4;
      local_2c = 0xd2f1a9fc;
      local_28 = 0x3f50624d;
      (*(code *)pTVar3->vtable->Progress)(pTVar3,&local_2c);
    }
  }
  return;
}


// --- ReloadGameObjectLodActorByHandle  @0064bc24  body=27  c=0/3 ---
//   callees: FUN_0064bb60, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure ReloadGameObjectLodActorByHandle(gohandle: Integer; const asubfrom,
   asubnew: String) */

void __stdcall ReloadGameObjectLodActorByHandle(int gohandle,char *asubfrom,char *asubnew)

{
  DMScriptRoot *root;
  
  root = GetDMScriptRoot();
  ValidateGameObjectHandle((undefined *)root,gohandle);
  FUN_0064bb60();
  return;
}


// --- ReloadGameObjectProperties  @00648194  body=214  c=0/14 ---
//   callees: BehaviourListClear, FUN_004cc430, FUN_004cc458, FUN_00572df0, FUN_00573ad8, FUN_00573f58, FUN_00710068, FUN_007c65a4, ... +6 more


/* DWS-native: procedure ReloadGameObjectProperties(gohandle: Integer; const aracename, anewbase:
   String) */

void __stdcall ReloadGameObjectProperties(int gohandle,char *aracename,char *anewbase)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  TGameObject *pTVar3;
  int iVar4;
  undefined4 uVar5;
  undefined *puVar6;
  int iVar7;
  
  pDVar2 = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle((undefined *)pDVar2,gohandle);
  if (pTVar3 != (TGameObject *)0x0) {
    if (aracename == (char *)0x0) {
      iVar4 = FUN_007c73fc(pTVar3);
    }
    else {
      pDVar2 = GetDMScriptRoot();
      uVar5 = FUN_00710068(pDVar2->submanager);
      iVar4 = FUN_00572df0(uVar5,aracename);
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
      cVar1 = GameObjectHasBehaviours(pTVar3);
      if (cVar1 != '\0') {
        puVar6 = (undefined *)GetGameObjectBehaviours(pTVar3);
        BehaviourListClear(puVar6);
      }
      cVar1 = FUN_004cc458(pTVar3);
      if (cVar1 != '\0') {
        puVar6 = (undefined *)FUN_004cc430(pTVar3);
        BehaviourListClear(puVar6);
      }
      iVar7 = FUN_00573ad8(iVar4);
      FUN_007c65a4(pTVar3,*(undefined4 *)(iVar7 + 0x20));
      iVar7 = FUN_00573ad8(iVar4);
      FUN_007c65a4(pTVar3,*(undefined4 *)(iVar7 + 0x50));
      iVar4 = FUN_00573ad8(iVar4);
      FUN_007c65a4(pTVar3,*(undefined4 *)(iVar4 + 0x40));
      pTVar3->field_0x1a8 = 1;
      FUN_007c8170(pTVar3);
    }
  }
  return;
}


// --- ReloadProjectNeeded  @006b8e6c  body=16  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure ReloadProjectNeeded() */

void __stdcall ReloadProjectNeeded(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  pDVar1->submanager->field_0x164 = 1;
  return;
}


// --- RemoveFunction  @006119e0  body=209  c=0/11 ---
//   callees: FUN_00517364, FUN_00517400, FUN_00517c98, FUN_00517db4, FUN_00519134, FUN_00520430, FUN_0070e9fc, GetDMScriptRoot, ... +3 more


/* DWS-native: function RemoveFunction(const funcargsdesc: string): boolean */

bool __stdcall RemoveFunction(char *funcargsdesc)

{
  char cVar1;
  undefined *obj;
  DMScriptRoot *pDVar2;
  int iVar3;
  char *pcVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_2c;
  undefined1 *puStack_28;
  undefined1 *puStack_24;
  undefined4 local_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  char *local_8;
  
  puStack_18 = &stack0xfffffffc;
  puStack_24 = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_1c = &LAB_00611abd;
  local_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &local_20;
  puStack_28 = &LAB_00611a9b;
  uStack_2c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_2c;
  obj = (undefined *)FUN_00517364(&PTR_LAB_005187e8,1);
  FUN_00517400(obj,funcargsdesc);
  FUN_00517c98(obj);
  cVar1 = FUN_00519134(obj,4);
  if (((cVar1 == '\0') && (cVar1 = FUN_00519134(obj,5), cVar1 == '\0')) ||
     (cVar1 = FUN_00517db4(obj,5), cVar1 == '\0')) {
    _System_LStrClr(&local_8);
  }
  else {
    _System_IntfCopy(&local_8,*(undefined4 *)(*(int *)(obj + 0x24) + 8));
  }
  pDVar2 = GetDMScriptRoot();
  iVar3 = FUN_0070e9fc(pDVar2,local_8);
  if (iVar3 != 0) {
    pDVar2 = GetDMScriptRoot();
    FUN_00520430(pDVar2,iVar3);
  }
  _TObject_Free(obj);
  *in_FS_OFFSET = uStack_2c;
  *in_FS_OFFSET = local_20;
  puStack_18 = &LAB_00611ac4;
  puStack_1c = (undefined1 *)0x611abc;
  pcVar4 = _System_LStrClr(&local_8);
  return SUB41(pcVar4,0);
}


// --- RemoveGUIChildren  @006748e4  body=119  c=0/7 ---
//   callees: FUN_00770bb8, GetCollectionItemByIndex, GetDMScriptRoot, GetGUIRoot, _System_IsClass, _TGameObject_GetChildByIndex, _TGameObject_GetChildCount


/* DWS-native: procedure RemoveGUIChildren(index: Integer) */

void __stdcall RemoveGUIChildren(int index)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  int iVar4;
  undefined *puVar5;
  undefined4 uVar6;
  
  if ((0xfffe < index) || (index < -9)) {
    pDVar2 = GetDMScriptRoot();
    iVar3 = GetCollectionItemByIndex(pDVar2,index);
    if (iVar3 != 0) {
      iVar4 = _TGameObject_GetChildCount(iVar3);
      iVar4 = iVar4 + -1;
      if (-1 < iVar4) {
        do {
          puVar5 = (undefined *)_TGameObject_GetChildByIndex(iVar3,iVar4);
          bVar1 = _System_IsClass(puVar5,(undefined *)&PTR_FUN_00867298);
          if (bVar1) {
            uVar6 = _TGameObject_GetChildByIndex(iVar3,iVar4);
            pDVar2 = GetDMScriptRoot();
            puVar5 = GetGUIRoot((undefined *)pDVar2->submanager);
            FUN_00770bb8(puVar5,uVar6);
          }
          iVar4 = iVar4 + -1;
        } while (iVar4 != -1);
      }
    }
  }
  return;
}


// --- RemoveGUIElement  @006748a4  body=63  c=0/4 ---
//   callees: FUN_00770bb8, GetCollectionItemByIndex, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure RemoveGUIElement(index: Integer) */

void __stdcall RemoveGUIElement(int index)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined *puVar3;
  
  if ((0xfffe < index) || (index < -9)) {
    pDVar1 = GetDMScriptRoot();
    iVar2 = GetCollectionItemByIndex(pDVar1,index);
    if (iVar2 != 0) {
      pDVar1 = GetDMScriptRoot();
      puVar3 = GetGUIRoot((undefined *)pDVar1->submanager);
      FUN_00770bb8(puVar3,iVar2);
    }
  }
  return;
}


// --- RemoveGUIMiniMapPrimitive  @00676264  body=60  c=0/4 ---
//   callees: FUN_007745b0, FUN_007745dc, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure RemoveGUIMiniMapPrimitive(index: Integer) */

void __stdcall RemoveGUIMiniMapPrimitive(int index)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  undefined4 uVar3;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  uVar3 = FUN_007745b0(*(undefined4 *)(puVar2 + 700),index);
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  FUN_007745dc(*(undefined4 *)(puVar2 + 700),uVar3);
  return;
}


// --- RemoveGroupByHandle  @00660df4  body=31  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure RemoveGroupByHandle(grhandle: Integer) */

void __stdcall RemoveGroupByHandle(int grhandle)

{
  DMScriptRoot *root;
  int *piVar1;
  
  root = GetDMScriptRoot();
  piVar1 = (int *)ResolveTaggedHandle((undefined *)root,grhandle);
  if (piVar1 != (int *)0x0) {
    (**(code **)(*piVar1 + -4))(piVar1,1);
  }
  return;
}


// --- RenameFileStream  @0060fb70  body=18  c=0/1 ---
//   callees: FUN_0040cff8


/* DWS-native: procedure RenameFileStream(const oldfilename, newfilename: String) */

void __stdcall RenameFileStream(char *oldfilename,char *newfilename)

{
  FUN_0040cff8(oldfilename,newfilename);
  return;
}


// --- RequestAmbientThread  @006bca94  body=93  c=0/5 ---
//   callees: FUN_00514d0c, FUN_007102a4, FUN_00834e0c, GetDMScriptRoot, _Collection_Count


/* DWS-native: function RequestAmbientThread(thread: Integer): Boolean */

bool __stdcall RequestAmbientThread(int thread)

{
  undefined4 uVar1;
  bool bVar2;
  int iVar3;
  int iVar4;
  DMScriptRoot *pDVar5;
  
  if (thread == 0) {
    bVar2 = false;
  }
  else {
    iVar3 = _Collection_Count(*(TCollection_Internal **)(thread + 8));
    iVar3 = iVar3 + -1;
    if (-1 < iVar3) {
      do {
        iVar4 = FUN_00834e0c(*(undefined4 *)(thread + 8),iVar3);
        uVar1 = *(undefined4 *)(iVar4 + 0x10);
        pDVar5 = GetDMScriptRoot();
        iVar4 = FUN_007102a4(pDVar5->submanager);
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


// --- ResetBlendToLightPattern  @00603b60  body=34  c=0/2 ---
//   callees: FUN_007eb658, GetDMScriptRoot


/* DWS-native: procedure ResetBlendToLightPattern */

void __stdcall ResetBlendToLightPattern(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    FUN_007eb658(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x50 + 0x188));
  }
  return;
}


// --- ResetPerformanceMonitor  @006b4720  body=17  c=0/2 ---
//   callees: FUN_0057d1b8, GetDMScriptRoot


/* DWS-native: procedure ResetPerformanceMonitor */

void __stdcall ResetPerformanceMonitor(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_0057d1b8(*(undefined4 *)&pDVar1->submanager->field_0x54);
  return;
}


// --- RestartApplication  @006ac360  body=24  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure RestartApplication */

void __stdcall RestartApplication(void)

{
  DMScriptRoot *pDVar1;
  
  *PTR_DAT_008fc9d8 = 1;
  pDVar1 = GetDMScriptRoot();
  pDVar1->submanager->field_0xf0 = 1;
  return;
}


// --- RestartApplicationParam  @006ac378  body=43  c=0/2 ---
//   callees: GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure RestartApplicationParam(const param: string) */

void __stdcall RestartApplicationParam(char *param)

{
  DMScriptRoot *pDVar1;
  
  *PTR_DAT_008fc9d8 = 1;
  _System_LStrAsg((char **)PTR_DAT_008fcdf4,param);
  pDVar1 = GetDMScriptRoot();
  pDVar1->submanager->field_0xf0 = 1;
  return;
}


// --- Round  @0060e1cc  body=15  c=0/1 ---
//   callees: _System_RoundFloatToInt


/* DWS-native: function Round(const val: Float): Integer */

int __stdcall Round(float val)

{
  int iVar1;
  
  iVar1 = _System_RoundFloatToInt();
  return iVar1;
}


// --- SafeErrorLog  @0060daa4  body=62  c=0/3 ---
//   callees: FUN_00891628, FUN_008cea24, _System_LStrClr


/* DWS-native: procedure SafeErrorLog(const msg: String) */

void __stdcall SafeErrorLog(char *msg)

{
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  char *local_8;
  
  puStack_c = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_10 = &LAB_0060dae2;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  FUN_008cea24(msg,&local_8);
  FUN_00891628(DAT_008fa30c);
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_0060dae9;
  puStack_10 = (undefined1 *)0x60dae1;
  _System_LStrClr(&local_8);
  return;
}


// --- SafeLog  @0060da0c  body=62  c=0/3 ---
//   callees: FUN_00891628, FUN_008ce9bc, _System_LStrClr


/* DWS-native: procedure SafeLog(const msg: String) */

void __stdcall SafeLog(char *msg)

{
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  char *local_8;
  
  puStack_c = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_10 = &LAB_0060da4a;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  FUN_008ce9bc(msg,&local_8);
  FUN_00891628(DAT_008fa30c);
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_0060da51;
  puStack_10 = (undefined1 *)0x60da49;
  _System_LStrClr(&local_8);
  return;
}


// --- SafeLogClose  @0060dbc0  body=16  c=0/2 ---
//   callees: FUN_00891628, FUN_008ce6cc


/* DWS-native: procedure SafeLogClose() */

void __stdcall SafeLogClose(void)

{
  FUN_008ce6cc();
  FUN_00891628(DAT_008fa30c);
  return;
}


// --- SafeLogEx  @0060da58  body=62  c=0/3 ---
//   callees: FUN_00891628, FUN_008ce9a4, _System_LStrClr


/* DWS-native: procedure SafeLogEx(const msg: String) */

void __stdcall SafeLogEx(char *msg)

{
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  char *local_8;
  
  puStack_c = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_10 = &LAB_0060da96;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  FUN_008ce9a4(msg,&local_8);
  FUN_00891628(DAT_008fa30c);
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_0060da9d;
  puStack_10 = (undefined1 *)0x60da95;
  _System_LStrClr(&local_8);
  return;
}


// --- SafeLogOpen  @0060db3c  body=85  c=0/4 ---
//   callees: FUN_00405780, FUN_00891628, FUN_008ce5ec, _System_LStrClr


/* DWS-native: procedure SafeLogOpen(const msg: String) */

void __stdcall SafeLogOpen(char *msg)

{
  undefined4 in_ECX;
  undefined4 *in_FS_OFFSET;
  char *pcVar1;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  char *local_8;
  
  puStack_c = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_10 = &LAB_0060db91;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  pcVar1 = " -----";
  FUN_00405780(&local_8,3,in_ECX," -----",msg,"----- ");
  FUN_008ce5ec(local_8);
  FUN_00891628(DAT_008fa30c);
  *in_FS_OFFSET = pcVar1;
  _System_LStrClr(&local_8);
  return;
}


// --- SafeTimeLog  @0060daf0  body=62  c=0/3 ---
//   callees: FUN_00891628, FUN_008cea8c, _System_LStrClr


/* DWS-native: procedure SafeTimeLog(const msg: String) */

void __stdcall SafeTimeLog(char *msg)

{
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  char *local_8;
  
  puStack_c = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_10 = &LAB_0060db2e;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  FUN_008cea8c(msg,&local_8);
  FUN_00891628(DAT_008fa30c);
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_0060db35;
  puStack_10 = (undefined1 *)0x60db2d;
  _System_LStrClr(&local_8);
  return;
}


// --- SafeTrace  @0060da04  body=7  c=0/0 ---


/* DWS-native: procedure SafeTrace(const msg: String) */

void __stdcall SafeTrace(char *msg)

{
  return;
}


// --- SameText  @0060dea0  body=18  c=0/1 ---
//   callees: _System_LStrEqu


/* DWS-native: function SameText(const s1: String; const s2: String): Boolean */

bool __stdcall SameText(char *s1,char *s2)

{
  bool bVar1;
  
  bVar1 = _System_LStrEqu(s1,s2);
  return bVar1;
}


// --- SaveClassToFile  @006c565c  body=100  c=0/7 ---
//   callees: FUN_0051fcb0, FUN_0070c2b4, FUN_008986c0, FUN_0089940c, FUN_00899dbc, GetDMScriptRoot, _TObject_Free


/* DWS-native: procedure SaveClassToFile(const filename, classname: String) */

void __stdcall SaveClassToFile(char *filename,char *classname)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined *obj;
  undefined4 uVar3;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0051fcb0(pDVar1,classname);
  if ((iVar2 != 0) && (*(char *)(iVar2 + 0x2c) == '\a')) {
    obj = (undefined *)FUN_008986c0(&PTR_FUN_00894eb4,1);
    uVar3 = FUN_00899dbc(obj,0,0,0,0);
    pDVar1 = GetDMScriptRoot();
    FUN_0070c2b4(pDVar1,iVar2,uVar3);
    FUN_0089940c(obj,filename);
    _TObject_Free(obj);
  }
  return;
}


// --- SavePresetStatsToBMP  @0060f7f8  body=415  c=0/9 ---
//   callees: FUN_00432be8, FUN_00437030, FUN_00437600, FUN_004c32fc, FUN_004c3618, FUN_00730d6c, FUN_00731360, GetDMScriptRoot, ... +1 more


/* DWS-native: procedure SavePresetStatsToBMP(const amapfilename, abmpfilename: String) */

void __stdcall SavePresetStatsToBMP(char *amapfilename,char *abmpfilename)

{
  char cVar1;
  int *obj;
  int *piVar2;
  DMScriptRoot *pDVar3;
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
    obj = (int *)FUN_004c32fc(amapfilename,CONCAT22(extraout_var,0x20),0);
    piVar2 = (int *)FUN_00437030(&PTR_FUN_004308c8,1);
    (**(code **)(*obj + 0xc))(obj,&local_10,4);
    (**(code **)(*obj + 0xc))(obj,&local_14,4);
    (**(code **)(*piVar2 + 0x40))(piVar2,local_10);
    (**(code **)(*piVar2 + 0x34))(piVar2,local_14);
    if (-1 < local_10 + -1) {
      local_24 = local_10;
      local_18 = 0;
      do {
        if (-1 < local_14 + -1) {
          local_1c = 0;
          iVar6 = local_14;
          do {
            (**(code **)(*obj + 0xc))(obj,&local_8,4);
            (**(code **)(*obj + 0xc))(obj,&local_c,4);
            if ((local_8 < 0) || (local_c < 0)) {
              uVar7 = 0;
              uVar5 = FUN_00437600(piVar2);
              FUN_00432be8(uVar5,local_18,local_1c,uVar7);
            }
            else {
              pDVar3 = GetDMScriptRoot();
              iVar4 = FUN_00731360(*(undefined4 *)&pDVar3->submanager->mapgen_state[1].field_0x8,
                                   local_8);
              if (iVar4 == 0) {
                uVar7 = 0;
                uVar5 = FUN_00437600(piVar2);
                FUN_00432be8(uVar5,local_18,local_1c,uVar7);
              }
              else {
                iVar4 = FUN_00730d6c(*(undefined4 *)(iVar4 + 0x1c),local_c);
                if (iVar4 == 0) {
                  uVar7 = 0;
                  uVar5 = FUN_00437600(piVar2);
                  FUN_00432be8(uVar5,local_18,local_1c,uVar7);
                }
                else {
                  iVar4 = *(int *)(iVar4 + 0x20) + *(int *)(iVar4 + 0x24) * 0x100 +
                          *(int *)(iVar4 + 0x28) * 0x10000;
                  uVar5 = FUN_00437600(piVar2);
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
    (**(code **)(*piVar2 + 0x50))(piVar2,abmpfilename);
    (**(code **)(*piVar2 + -4))(piVar2,1);
    _TObject_Free((undefined *)obj);
  }
  return;
}


// --- SaveSerialToParser  @006c5738  body=43  c=0/3 ---
//   callees: FUN_0070643c, FUN_0070c6b4, GetDMScriptRoot


/* DWS-native: procedure SaveSerialToParser(const parserhnd: Integer; clean: Boolean) */

void __stdcall SaveSerialToParser(int parserhnd,bool clean)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070643c(pDVar1,parserhnd);
  if (iVar2 != 0) {
    pDVar1 = GetDMScriptRoot();
    FUN_0070c6b4(pDVar1,parserhnd,clean);
  }
  return;
}


// --- SaveStreamTypeBase  @006c5578  body=39  c=0/2 ---
//   callees: FUN_0070b3b4, GetDMScriptRoot


/* DWS-native: procedure SaveStreamTypeBase(const fs: Integer; const typ, addr: Pointer; const nam:
   String; const sm: Integer; useproc: boolean) */

void __stdcall
SaveStreamTypeBase(int fs,undefined *typ,undefined *addr,char *nam,int sm,bool useproc)

{
  uint uVar1;
  DMScriptRoot *pDVar2;
  
  uVar1 = (uint)useproc;
  pDVar2 = GetDMScriptRoot();
  FUN_0070b3b4(pDVar2,fs,typ,uVar1,sm,nam,addr);
  return;
}


// --- ScreenToWorldRayCast  @006aabd4  body=343  c=0/13 ---
//   callees: FUN_004a215c, FUN_004a21c8, FUN_004a238c, FUN_004a257c, FUN_004a29e8, FUN_004a3418, FUN_004a36cc, FUN_004ca428, ... +5 more


/* DWS-native: procedure ScreenToWorldRayCast(ascreenx, ascreeny: Integer; var arayx, arayy, arayz:
   Float) */

void __stdcall ScreenToWorldRayCast(int ascreenx,int ascreeny,float *arayx,float arayy,float arayz)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  undefined *puVar3;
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
  
  pDVar2 = GetDMScriptRoot();
  puVar3 = GetCameraManager((undefined *)pDVar2->submanager);
  puVar6 = local_44;
  pDVar2 = GetDMScriptRoot();
  FUN_00716420(pDVar2->submanager,ascreenx,ascreeny,puVar6);
  FUN_004ca428(puVar3,local_28);
  local_20 = -local_20;
  FUN_004a21c8(local_44,local_64);
  FUN_004a257c(local_64,local_28,local_18);
  FUN_004a3418(local_18);
  pfVar7 = &local_54;
  uVar5 = 0;
  pDVar2 = GetDMScriptRoot();
  piVar4 = (int *)FUN_007101f8(pDVar2->submanager);
  cVar1 = (**(code **)(*piVar4 + 100))(piVar4,local_28,local_18,uVar5,pfVar7);
  if (cVar1 == '\0') {
    local_4c = -local_4c;
    FUN_004ca428(puVar3,local_64);
    FUN_004a257c(&local_54,local_64,local_38);
    local_34 = 0;
    FUN_004a3418(local_38);
    FUN_004a215c(&local_54,local_70);
    FUN_004ca428(puVar3,local_64);
    FUN_004a215c(local_64,local_7c);
    FUN_005103e0(local_7c,local_70);
    local_8 = (float)in_ST0;
    FUN_004a29e8(local_18,local_38);
    local_8 = (float)((float10)local_8 / in_ST1);
    FUN_004a36cc(local_18,local_64);
    FUN_004ca428(puVar3,local_8c);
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


// --- SeekBoolean  @00610298  body=55  c=0/0 ---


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


// --- SeekBuffer  @0061035c  body=59  c=0/0 ---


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


// --- SeekByte  @00610318  body=55  c=0/0 ---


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


// --- SeekFloat  @00610254  body=55  c=0/0 ---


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


// --- SeekInteger  @00610210  body=55  c=0/0 ---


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


// --- SeekStreamTypeBase  @006c55f8  body=35  c=0/2 ---
//   callees: FUN_0070b52c, GetDMScriptRoot


/* DWS-native: procedure SeekStreamTypeBase(const fs: Integer; const typ: Pointer; const nam:
   String; const sm: Integer; useproc: boolean) */

void __stdcall SeekStreamTypeBase(int fs,undefined *typ,char *nam,int sm,bool useproc)

{
  uint uVar1;
  DMScriptRoot *pDVar2;
  
  uVar1 = (uint)useproc;
  pDVar2 = GetDMScriptRoot();
  FUN_0070b52c(pDVar2,fs,typ,uVar1,sm,nam);
  return;
}


// --- SeekString  @006102dc  body=49  c=0/1 ---
//   callees: FUN_008469a8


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


// --- SerializedToSerialTypes  @006c56f0  body=20  c=0/2 ---
//   callees: FUN_0070bf48, GetDMScriptRoot


/* DWS-native: procedure SerializedToSerialTypes(const clean: Boolean) */

void __stdcall SerializedToSerialTypes(bool clean)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_0070bf48(pDVar1,clean);
  return;
}


// --- SetAbsSoundManagerListenerAsObject  @006bbf0c  body=93  c=0/4 ---
//   callees: FUN_004cb720, GetCameraManager, GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure SetAbsSoundManagerListenerAsObject(const val : Boolean) */

void __stdcall SetAbsSoundManagerListenerAsObject(bool val)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  undefined *puVar3;
  
  if (val) {
    pDVar1 = GetDMScriptRoot();
    puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
    pDVar1 = GetDMScriptRoot();
    puVar3 = GetUIRootManager((undefined *)pDVar1->submanager);
    FUN_004cb720(*(undefined4 *)(puVar3 + 0xc0),puVar2);
  }
  else {
    pDVar1 = GetDMScriptRoot();
    puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
    pDVar1 = GetDMScriptRoot();
    puVar3 = GetUIRootManager((undefined *)pDVar1->submanager);
    FUN_004cb720(*(undefined4 *)(puVar3 + 0xc0),puVar2);
  }
  return;
}


// --- SetActiveTrackNodeList  @0068afec  body=42  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure SetActiveTrackNodeList(index : Integer) */

void __stdcall SetActiveTrackNodeList(int index)

{
  int iVar1;
  DMScriptRoot *pDVar2;
  
  pDVar2 = GetDMScriptRoot();
  iVar1 = *(int *)(*(int *)(pDVar2->submanager->path_pool_holder + 4) + 0x5c);
  if ((-1 < index) && (index < *(int *)(iVar1 + 0xc))) {
    *(int *)(iVar1 + 0x1c) = index;
  }
  return;
}


// --- SetAllFormationLogicsMaxWidth  @00698924  body=159  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: procedure SetAllFormationLogicsMaxWidth(cmaxwidth: Float) */

void __stdcall SetAllFormationLogicsMaxWidth(float cmaxwidth)

{
  TGameSubManager *pTVar1;
  undefined *puVar2;
  
  pTVar1 = (TGameSubManager *)GetDMScriptRoot();
  puVar2 = GetPlayersCollection(pTVar1);
  *(float *)(*(int *)(puVar2 + 0x4c) + 0x3c) = cmaxwidth;
  pTVar1 = (TGameSubManager *)GetDMScriptRoot();
  puVar2 = GetPlayersCollection(pTVar1);
  *(float *)(*(int *)(puVar2 + 0x50) + 0x3c) = cmaxwidth;
  pTVar1 = (TGameSubManager *)GetDMScriptRoot();
  puVar2 = GetPlayersCollection(pTVar1);
  *(float *)(*(int *)(puVar2 + 0x54) + 0x3c) = cmaxwidth;
  pTVar1 = (TGameSubManager *)GetDMScriptRoot();
  puVar2 = GetPlayersCollection(pTVar1);
  *(float *)(*(int *)(puVar2 + 0x58) + 0x3c) = cmaxwidth;
  pTVar1 = (TGameSubManager *)GetDMScriptRoot();
  puVar2 = GetPlayersCollection(pTVar1);
  *(float *)(*(int *)(puVar2 + 0x5c) + 0x3c) = cmaxwidth;
  pTVar1 = (TGameSubManager *)GetDMScriptRoot();
  puVar2 = GetPlayersCollection(pTVar1);
  *(float *)(*(int *)(puVar2 + 0x60) + 0x3c) = cmaxwidth;
  pTVar1 = (TGameSubManager *)GetDMScriptRoot();
  puVar2 = GetPlayersCollection(pTVar1);
  *(float *)(*(int *)(puVar2 + 100) + 0x3c) = cmaxwidth;
  pTVar1 = (TGameSubManager *)GetDMScriptRoot();
  puVar2 = GetPlayersCollection(pTVar1);
  *(float *)(*(int *)(puVar2 + 0x68) + 0x3c) = cmaxwidth;
  return;
}


// --- SetAntiAliasing  @006afc54  body=53  c=0/3 ---
//   callees: FUN_00717968, FUN_00895358, GetDMScriptRoot


/* DWS-native: procedure SetAntiAliasing(const val: String) */

void __stdcall SetAntiAliasing(char *val)

{
  DMScriptRoot *pDVar1;
  undefined4 uVar2;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    uVar2 = FUN_00895358(PTR_PTR_008fbbdc,5,val,0);
    pDVar1 = GetDMScriptRoot();
    FUN_00717968(pDVar1->submanager,uVar2);
  }
  return;
}


// --- SetBlendToLightPattern  @00603a40  body=43  c=0/2 ---
//   callees: FUN_007ea618, GetDMScriptRoot


/* DWS-native: procedure SetBlendToLightPattern(const id : String) */

void __stdcall SetBlendToLightPattern(char *id)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    FUN_007ea618(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x50 + 0x188),id);
  }
  return;
}


// --- SetBlendToLightPatternInterval  @006039f0  body=41  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure SetBlendToLightPatternInterval(interval : Integer) */

void __stdcall SetBlendToLightPatternInterval(int interval)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    *(int *)(*(int *)(*(int *)&pDVar1->submanager->field_0x50 + 0x188) + 0x24) = interval;
  }
  return;
}


// --- SetBoolValueByIndex  @006c3348  body=26  c=0/2 ---
//   callees: FUN_0086444c, GetDMScriptRoot


/* DWS-native: procedure SetBoolValueByIndex(index: Integer; value: Boolean) */

void __stdcall SetBoolValueByIndex(int index,bool value)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_0086444c(pDVar1->exec_context,index,value);
  return;
}


// --- SetBoolValueByName  @006c326c  body=26  c=0/2 ---
//   callees: FUN_008641d8, GetDMScriptRoot


/* DWS-native: procedure SetBoolValueByName(const name: String; value: Boolean) */

void __stdcall SetBoolValueByName(char *name,bool value)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_008641d8(pDVar1->exec_context,name,value);
  return;
}


// --- SetClipCursor  @006b8804  body=23  c=0/2 ---
//   callees: FUN_00717a64, GetDMScriptRoot


/* DWS-native: procedure SetClipCursor(const val: boolean) */

void __stdcall SetClipCursor(bool val)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_00717a64(pDVar1->submanager,val);
  return;
}


// --- SetDOFEnable  @006afb20  body=40  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure SetDOFEnable(const val: Boolean) */

void __stdcall SetDOFEnable(bool val)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
    puVar2[0x160] = val;
  }
  return;
}


// --- SetDateTimeManagerEnabled  @006af9a0  body=18  c=0/1 ---
//   callees: FUN_00872ce4


/* DWS-native: procedure SetDateTimeManagerEnabled(enabled: Boolean) */

void __stdcall SetDateTimeManagerEnabled(bool enabled)

{
  int iVar1;
  
  iVar1 = FUN_00872ce4();
  *(bool *)(iVar1 + 0x1c) = enabled;
  return;
}


// --- SetDay  @006a90f8  body=40  c=0/3 ---
//   callees: FUN_00705db4, FUN_0087302c, GetDMScriptRoot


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


// --- SetDisplayMode  @006aedfc  body=63  c=0/3 ---
//   callees: FUN_00717b9c, FUN_00895358, GetDMScriptRoot


/* DWS-native: procedure SetDisplayMode(const mode: String) */

void __stdcall SetDisplayMode(char *mode)

{
  DMScriptRoot *pDVar1;
  undefined4 uVar2;
  
  pDVar1 = GetDMScriptRoot();
  uVar2 = FUN_00895358(PTR_PTR_008fc354,3,mode,
                       *(undefined1 *)(*(int *)&pDVar1->submanager->field_0x50 + 0x19c));
  pDVar1 = GetDMScriptRoot();
  FUN_00717b9c(pDVar1->submanager,uVar2);
  return;
}


// --- SetFXAAEnable  @006afbb8  body=40  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure SetFXAAEnable(const val: Boolean) */

void __stdcall SetFXAAEnable(bool val)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
    puVar2[0x162] = val;
  }
  return;
}


// --- SetFloatValueByIndex  @006c32e0  body=26  c=0/2 ---
//   callees: FUN_0086429c, GetDMScriptRoot


/* DWS-native: procedure SetFloatValueByIndex(index: Integer; value: Float) */

void __stdcall SetFloatValueByIndex(int index,float value)

{
  DMScriptRoot *pDVar1;
  undefined4 extraout_ECX;
  
  pDVar1 = GetDMScriptRoot();
  FUN_0086429c(pDVar1->exec_context,index,extraout_ECX,value);
  return;
}


// --- SetFloatValueByName  @006c31e4  body=26  c=0/2 ---
//   callees: FUN_00864040, GetDMScriptRoot


/* DWS-native: procedure SetFloatValueByName(const name: String; value: Float) */

void __stdcall SetFloatValueByName(char *name,float value)

{
  DMScriptRoot *pDVar1;
  undefined4 extraout_ECX;
  
  pDVar1 = GetDMScriptRoot();
  FUN_00864040(pDVar1->exec_context,name,extraout_ECX,value);
  return;
}


// --- SetFogEnable  @006b475c  body=31  c=0/3 ---
//   callees: FUN_004d286c, FUN_0057c968, GetDMScriptRoot


/* DWS-native: procedure SetFogEnable(const val: Boolean) */

void __stdcall SetFogEnable(bool val)

{
  DMScriptRoot *pDVar1;
  undefined4 uVar2;
  
  pDVar1 = GetDMScriptRoot();
  uVar2 = FUN_0057c968(*(undefined4 *)&pDVar1->submanager->field_0x54);
  FUN_004d286c(uVar2,val);
  return;
}


// --- SetFormatMap  @006b6448  body=24  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure SetFormatMap(val: Integer) */

void __stdcall SetFormatMap(int val)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  *(int *)&pDVar1->submanager->field_0x1bc = val;
  return;
}


// --- SetFullAmbientSoundVolume  @006bcb54  body=107  c=0/7 ---
//   callees: FUN_007102a4, FUN_00834bfc, FUN_00834e0c, FUN_00836280, FUN_008364a4, GetDMScriptRoot, _Collection_Count


/* DWS-native: procedure SetFullAmbientSoundVolume(value: Float) */

void __stdcall SetFullAmbientSoundVolume(float value)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined4 uVar3;
  int iVar4;
  int iVar5;
  undefined4 extraout_ECX;
  undefined4 extraout_ECX_00;
  
  pDVar1 = GetDMScriptRoot();
  FUN_007102a4(pDVar1->submanager);
  iVar2 = FUN_008364a4();
  iVar2 = iVar2 + -1;
  if (-1 < iVar2) {
    do {
      pDVar1 = GetDMScriptRoot();
      uVar3 = FUN_007102a4(pDVar1->submanager);
      iVar4 = FUN_00836280(uVar3,iVar2);
      iVar5 = _Collection_Count(*(TCollection_Internal **)(iVar4 + 8));
      iVar5 = iVar5 + -1;
      uVar3 = extraout_ECX;
      if (-1 < iVar5) {
        do {
          FUN_00834e0c(*(undefined4 *)(iVar4 + 8),iVar5,uVar3,value);
          FUN_00834bfc();
          iVar5 = iVar5 + -1;
          uVar3 = extraout_ECX_00;
        } while (iVar5 != -1);
      }
      iVar2 = iVar2 + -1;
    } while (iVar2 != -1);
  }
  return;
}


// --- SetFullScreenMode  @006aedc4  body=29  c=0/2 ---
//   callees: FUN_0057b1c4, GetDMScriptRoot


/* DWS-native: procedure SetFullScreenMode(const amode: integer); */

void __stdcall SetFullScreenMode(int amode)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_0057b1c4(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x54 + 0x30),amode);
  return;
}


// --- SetGUPProgressBarFullScreen  @006764ec  body=35  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure SetGUPProgressBarFullScreen(value: Boolean) */

void __stdcall SetGUPProgressBarFullScreen(bool value)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  *(bool *)(*(int *)(puVar2 + 0x13c) + 0x28c) = value;
  return;
}


// --- SetGlobalMapGeneratorRandomKey  @006ac2e0  body=46  c=0/2 ---
//   callees: GetDMScriptRoot, _System_PackInt64


/* DWS-native: procedure SetGlobalMapGeneratorRandomKey(const randkey0, randkey1: Integer) */

void __stdcall SetGlobalMapGeneratorRandomKey(int randkey0,int randkey1)

{
  GlobalMapGenState *pGVar1;
  int iVar2;
  DMScriptRoot *pDVar3;
  int extraout_EDX;
  
  iVar2 = _System_PackInt64(randkey0,randkey1);
  pDVar3 = GetDMScriptRoot();
  pGVar1 = pDVar3->submanager->global_mapgen_state;
  pGVar1->seed_lo = iVar2;
  pGVar1->seed_hi = extraout_EDX;
  return;
}


// --- SetHeightData  @006b3300  body=296  c=0/4 ---
//   callees: FUN_004a6b30, FUN_007101f8, FUN_0082ee04, GetDMScriptRoot


/* DWS-native: procedure SetHeightData(const x, y: Integer; const cheightvalue: Float) */

void __stdcall SetHeightData(int x,int y,float cheightvalue)

{
  uint uVar1;
  char cVar2;
  DMScriptRoot *pDVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  
  pDVar3 = GetDMScriptRoot();
  if (pDVar3->submanager != (TGameSubManager *)0x0) {
    GetDMScriptRoot();
    GetDMScriptRoot();
    cVar2 = FUN_004a6b30();
    if (cVar2 != '\0') {
      GetDMScriptRoot();
      GetDMScriptRoot();
      cVar2 = FUN_004a6b30();
      if (cVar2 != '\0') {
        pDVar3 = GetDMScriptRoot();
        uVar1 = *(uint *)(pDVar3->submanager->path_pool_holder + 8);
        iVar5 = (int)uVar1 >> 1;
        if (iVar5 < 0) {
          iVar5 = iVar5 + (uint)((uVar1 & 1) != 0);
        }
        pDVar3 = GetDMScriptRoot();
        uVar1 = *(uint *)(pDVar3->submanager->path_pool_holder + 0xc);
        iVar6 = (int)uVar1 >> 1;
        if (iVar6 < 0) {
          iVar6 = iVar6 + (uint)((uVar1 & 1) != 0);
        }
        pDVar3 = GetDMScriptRoot();
        iVar4 = FUN_007101f8(pDVar3->submanager);
        FUN_0082ee04(*(undefined4 *)(iVar4 + 200),iVar5 + x,iVar6 - y,cheightvalue);
      }
    }
  }
  return;
}


// --- SetHighlightRenderSettings  @006e0634  body=186  c=0/3 ---
//   callees: GetDMScriptRoot, GetUIRootManager, _Vector_Init3Reversed


/* DWS-native: procedure SetHighlightRenderSettings(const size, dirx, diry, dirz: Float; texs:
   Integer; scaling, visible: Boolean) */

void __stdcall
SetHighlightRenderSettings
          (float size,float dirx,float diry,float dirz,int texs,bool scaling,bool visible)

{
  int iVar1;
  DMScriptRoot *pDVar2;
  undefined *puVar3;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  pDVar2 = GetDMScriptRoot();
  puVar3 = GetUIRootManager((undefined *)pDVar2->submanager);
  *(float *)(*(int *)(puVar3 + 0xec) + 0xa0) = size;
  _Vector_Init3Reversed(&local_10);
  pDVar2 = GetDMScriptRoot();
  puVar3 = GetUIRootManager((undefined *)pDVar2->submanager);
  iVar1 = *(int *)(puVar3 + 0xec);
  *(undefined4 *)(iVar1 + 0xa4) = local_10;
  *(undefined4 *)(iVar1 + 0xa8) = local_c;
  *(undefined4 *)(iVar1 + 0xac) = local_8;
  pDVar2 = GetDMScriptRoot();
  puVar3 = GetUIRootManager((undefined *)pDVar2->submanager);
  *(int *)(*(int *)(puVar3 + 0xec) + 0xb4) = texs;
  pDVar2 = GetDMScriptRoot();
  puVar3 = GetUIRootManager((undefined *)pDVar2->submanager);
  *(bool *)(*(int *)(puVar3 + 0xec) + 0xb0) = scaling;
  pDVar2 = GetDMScriptRoot();
  puVar3 = GetUIRootManager((undefined *)pDVar2->submanager);
  (**(code **)(**(int **)(puVar3 + 0xec) + 0x38))(*(int **)(puVar3 + 0xec),visible);
  return;
}


// --- SetHour  @006a9144  body=40  c=0/3 ---
//   callees: FUN_00705db4, FUN_008730c0, GetDMScriptRoot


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


// --- SetIntValueByIndex  @006c3314  body=26  c=0/2 ---
//   callees: FUN_00864350, GetDMScriptRoot


/* DWS-native: procedure SetIntValueByIndex(index: Integer; value: Integer) */

void __stdcall SetIntValueByIndex(int index,int value)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_00864350(pDVar1->exec_context,index,value);
  return;
}


// --- SetIntValueByName  @006c3218  body=26  c=0/2 ---
//   callees: FUN_008640f4, GetDMScriptRoot


/* DWS-native: procedure SetIntValueByName(const name: String; value: Integer) */

void __stdcall SetIntValueByName(char *name,int value)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_008640f4(pDVar1->exec_context,name,value);
  return;
}


// --- SetLensFlareAngle  @0060381c  body=40  c=0/2 ---
//   callees: GetDMScriptRoot, GetVisualEffectManager


/* DWS-native: procedure SetLensFlareAngle(angle : Float) */

void __stdcall SetLensFlareAngle(float angle)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetVisualEffectManager();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    iVar1 = GetVisualEffectManager();
    *(float *)(iVar1 + 0xdc) = angle;
  }
  return;
}


// --- SetLensFlareFileName  @006038cc  body=79  c=0/5 ---
//   callees: FUN_0059ea68, GetDMScriptRoot, GetVisualEffectManager, _System_LStrAddRef, _System_LStrClr


/* DWS-native: procedure SetLensFlareFileName(filename : String) */

void __stdcall SetLensFlareFileName(char *filename)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_10;
  undefined1 *puStack_c;
  undefined1 *puStack_8;
  
  puStack_8 = (undefined1 *)0x6038d7;
  _System_LStrAddRef(filename);
  puStack_c = &LAB_0060391b;
  uStack_10 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_10;
  puStack_8 = &stack0xfffffffc;
  GetDMScriptRoot();
  iVar1 = GetVisualEffectManager();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    uVar2 = GetVisualEffectManager();
    FUN_0059ea68(uVar2,filename);
  }
  *in_FS_OFFSET = uStack_10;
  puStack_8 = &LAB_00603922;
  puStack_c = (undefined1 *)0x60391a;
  _System_LStrClr(&filename);
  return;
}


// --- SetLensFlareZOffset  @00603874  body=40  c=0/2 ---
//   callees: GetDMScriptRoot, GetVisualEffectManager


/* DWS-native: procedure SetLensFlareZOffset(zoffset : Float) */

void __stdcall SetLensFlareZOffset(float zoffset)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetVisualEffectManager();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    iVar1 = GetVisualEffectManager();
    *(float *)(iVar1 + 0xd8) = zoffset;
  }
  return;
}


// --- SetLightPattern  @006039c4  body=43  c=0/2 ---
//   callees: FUN_007e9f78, GetDMScriptRoot


/* DWS-native: procedure SetLightPattern(const id : String) */

void __stdcall SetLightPattern(char *id)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    FUN_007e9f78(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x50 + 0x188),id);
  }
  return;
}


// --- SetLightPatternByIndex  @00603b34  body=43  c=0/2 ---
//   callees: FUN_007e9f94, GetDMScriptRoot


/* DWS-native: procedure SetLightPatternByIndex(index : Integer) */

void __stdcall SetLightPatternByIndex(int index)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    FUN_007e9f94(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x50 + 0x188),index);
  }
  return;
}


// --- SetMinMaxGridCols  @006637bc  body=39  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure SetMinMaxGridCols(grhandle: Integer; mincol: Integer; maxcol: Integer) */

void __stdcall SetMinMaxGridCols(int grhandle,int mincol,int maxcol)

{
  int iVar1;
  DMScriptRoot *root;
  undefined *puVar2;
  
  root = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar2 != (undefined *)0x0) {
    iVar1 = *(int *)(puVar2 + 0x14);
    *(int *)(iVar1 + 0x30) = mincol;
    *(int *)(iVar1 + 0x34) = maxcol;
  }
  return;
}


// --- SetMiniMapFrustumVisible  @00674f54  body=35  c=0/2 ---
//   callees: GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure SetMiniMapFrustumVisible(frustumvisible: Boolean) */

void __stdcall SetMiniMapFrustumVisible(bool frustumvisible)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  *(bool *)(*(int *)(puVar2 + 700) + 0x1fc) = frustumvisible;
  return;
}


// --- SetMinimapTextureToMaterial  @0067b6f4  body=32  c=0/3 ---
//   callees: FUN_00770af0, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function SetMinimapTextureToMaterial(const material: String): Boolean */

bool __stdcall SetMinimapTextureToMaterial(char *material)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  undefined1 unaff_BL;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  FUN_00770af0(puVar2,material);
  return (bool)unaff_BL;
}


// --- SetMinute  @006a9190  body=40  c=0/3 ---
//   callees: FUN_00705db4, FUN_00873150, GetDMScriptRoot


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


// --- SetMonth  @006a90ac  body=40  c=0/3 ---
//   callees: FUN_00705db4, FUN_00872f98, GetDMScriptRoot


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


// --- SetNameByIndex  @006c33b8  body=26  c=0/2 ---
//   callees: FUN_008644a0, GetDMScriptRoot


/* DWS-native: procedure SetNameByIndex(index: Integer; const name: String) */

void __stdcall SetNameByIndex(int index,char *name)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_008644a0(pDVar1->exec_context,index,name);
  return;
}


// --- SetOGLTextureLODBias  @006b4bf4  body=17  c=0/0 ---


/* DWS-native: procedure SetOGLTextureLODBias(bias: Float) */

void __stdcall SetOGLTextureLODBias(float bias)

{
  *(float *)PTR_DAT_008fcce8 = bias;
  return;
}


// --- SetObjectBasedVisibilityCulling  @006b389c  body=55  c=0/3 ---
//   callees: FUN_00822024, GetDMScriptRoot, GetSoundManager


/* DWS-native: procedure SetObjectBasedVisibilityCulling(const val: Boolean) */

void __stdcall SetObjectBasedVisibilityCulling(bool val)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  if (val) {
    pDVar1 = GetDMScriptRoot();
    puVar2 = GetSoundManager((undefined *)pDVar1->submanager);
    FUN_00822024(puVar2,2);
  }
  else {
    pDVar1 = GetDMScriptRoot();
    puVar2 = GetSoundManager((undefined *)pDVar1->submanager);
    FUN_00822024(puVar2,1);
  }
  return;
}


// --- SetPerformanceView  @006b3e20  body=38  c=0/2 ---
//   callees: FUN_00717d8c, GetDMScriptRoot


/* DWS-native: procedure SetPerformanceView(atotal, arender, aprogress, alansend, alanrecv: Boolean)
    */

void __stdcall
SetPerformanceView(bool atotal,bool arender,bool aprogress,bool alansend,bool alanrecv)

{
  uint uVar1;
  uint uVar2;
  uint uVar3;
  DMScriptRoot *pDVar4;
  
  uVar1 = (uint)aprogress;
  uVar2 = (uint)alansend;
  uVar3 = (uint)alanrecv;
  pDVar4 = GetDMScriptRoot();
  FUN_00717d8c(pDVar4->submanager,atotal,arender,uVar3,uVar2,uVar1);
  return;
}


// --- SetPickedObjectsTargetPosition  @006ab7c8  body=69  c=0/2 ---
//   callees: FUN_005f2a70, GetDMScriptRoot


/* DWS-native: procedure SetPickedObjectsTargetPosition(x: Float; y: Float; z: Float) */

void __stdcall SetPickedObjectsTargetPosition(float x,float y,float z)

{
  DMScriptRoot *pDVar1;
  float local_10;
  float local_c;
  float local_8;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    local_10 = x;
    local_c = y;
    local_8 = z;
    pDVar1 = GetDMScriptRoot();
    FUN_005f2a70(*(undefined4 *)(*(int *)(*(int *)&pDVar1->submanager->field_0x68 + 0xf0) + 8),
                 &local_10);
  }
  return;
}


// --- SetPosSoundManagerListenerAsObject  @006bbeb4  body=43  c=0/3 ---
//   callees: FUN_00890ca4, GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure SetPosSoundManagerListenerAsObject(const x, y, z : Float) */

void __stdcall SetPosSoundManagerListenerAsObject(float x,float y,float z)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  undefined4 extraout_ECX;
  undefined4 extraout_EDX;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  FUN_00890ca4(*(undefined4 *)(*(int *)(puVar2 + 0xc0) + 0x44),extraout_EDX,extraout_ECX,z,y,x);
  return;
}


// --- SetProgressMaxDisabled  @0069a6a4  body=26  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: procedure SetProgressMaxDisabled(const v: Boolean) */

void __stdcall SetProgressMaxDisabled(bool v)

{
  TGameSubManager *submanager;
  undefined *puVar1;
  
  submanager = (TGameSubManager *)GetDMScriptRoot();
  puVar1 = GetPlayersCollection(submanager);
  puVar1[0xac] = v;
  return;
}


// --- SetProgressPlayersPriority  @0069a66c  body=25  c=0/3 ---
//   callees: FUN_0078faec, GetDMScriptRoot, GetPlayersCollection


/* DWS-native: procedure SetProgressPlayersPriority(const v: Integer) */

void __stdcall SetProgressPlayersPriority(int v)

{
  TGameSubManager *submanager;
  undefined *puVar1;
  
  submanager = (TGameSubManager *)GetDMScriptRoot();
  puVar1 = GetPlayersCollection(submanager);
  FUN_0078faec(puVar1,(undefined1)v);
  return;
}


// --- SetProgressPlayersThread  @0069a63c  body=25  c=0/3 ---
//   callees: FUN_0078fab8, GetDMScriptRoot, GetPlayersCollection


/* DWS-native: procedure SetProgressPlayersThread(const v: Boolean) */

void __stdcall SetProgressPlayersThread(bool v)

{
  TGameSubManager *submanager;
  undefined *puVar1;
  
  submanager = (TGameSubManager *)GetDMScriptRoot();
  puVar1 = GetPlayersCollection(submanager);
  FUN_0078fab8(puVar1,v);
  return;
}


// --- SetProgressingPauseMode  @006acc90  body=23  c=0/2 ---
//   callees: FUN_007175d0, GetDMScriptRoot


/* DWS-native: procedure SetProgressingPauseMode(value: Boolean) */

void __stdcall SetProgressingPauseMode(bool value)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_007175d0(pDVar1->submanager,value);
  return;
}


// --- SetSSAOEnable  @006afb6c  body=40  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure SetSSAOEnable(const val: Boolean) */

void __stdcall SetSSAOEnable(bool val)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
    puVar2[0x161] = val;
  }
  return;
}


// --- SetSeasonType  @006ac89c  body=103  c=0/3 ---
//   callees: FUN_00576e08, FUN_00739268, GetDMScriptRoot


/* DWS-native: procedure SetSeasonType(index: integer) */

void __stdcall SetSeasonType(int index)

{
  undefined4 uVar1;
  DMScriptRoot *pDVar2;
  
  pDVar2 = GetDMScriptRoot();
  if (*(int *)(pDVar2->submanager->path_pool_holder + 0x18) != 0) {
    pDVar2 = GetDMScriptRoot();
    if (*(char *)(*(int *)(pDVar2->submanager->path_pool_holder + 0x18) + 0x18) != (char)index) {
      pDVar2 = GetDMScriptRoot();
      FUN_00576e08(*(undefined4 *)(pDVar2->submanager->path_pool_holder + 0x18),index & 0xff);
      pDVar2 = GetDMScriptRoot();
      uVar1 = *(undefined4 *)(pDVar2->submanager->path_pool_holder + 0x18);
      pDVar2 = GetDMScriptRoot();
      FUN_00739268(pDVar2->submanager->path_pool_holder,uVar1);
    }
  }
  return;
}


// --- SetSecond  @006a91dc  body=40  c=0/3 ---
//   callees: FUN_00705db4, FUN_008731e0, GetDMScriptRoot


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


// --- SetSkyDomeActive  @00603528  body=51  c=0/2 ---
//   callees: GetDMScriptRoot, GetVisualEffectManager


/* DWS-native: procedure SetSkyDomeActive(active: boolean) */

void __stdcall SetSkyDomeActive(bool active)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetVisualEffectManager();
  if (*(int *)(iVar1 + 0xac) != 0) {
    GetDMScriptRoot();
    iVar1 = GetVisualEffectManager();
    *(bool *)(*(int *)(iVar1 + 0xac) + 0xb1) = active;
  }
  return;
}


// --- SetSkyDomeVisible  @006034c4  body=51  c=0/2 ---
//   callees: GetDMScriptRoot, GetVisualEffectManager


/* DWS-native: procedure SetSkyDomeVisible(visible: boolean) */

void __stdcall SetSkyDomeVisible(bool visible)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetVisualEffectManager();
  if (*(int *)(iVar1 + 0xac) != 0) {
    GetDMScriptRoot();
    iVar1 = GetVisualEffectManager();
    *(bool *)(*(int *)(iVar1 + 0xac) + 0xb0) = visible;
  }
  return;
}


// --- SetTextureFilteringQuality  @006afbe0  body=116  c=0/5 ---
//   callees: FUN_0057d328, FUN_0057d3a0, FUN_00754088, FUN_00895358, GetDMScriptRoot


/* DWS-native: procedure SetTextureFilteringQuality(const val: String) */

void __stdcall SetTextureFilteringQuality(char *val)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  uint uVar3;
  undefined4 uVar4;
  
  pDVar2 = GetDMScriptRoot();
  if (pDVar2->submanager != (TGameSubManager *)0x0) {
    pDVar2 = GetDMScriptRoot();
    uVar3 = FUN_0057d3a0(*(undefined4 *)&pDVar2->submanager->field_0x54);
    uVar4 = FUN_00895358(PTR_PTR_008fc2a4,5,val,uVar3 & 0x7f);
    pDVar2 = GetDMScriptRoot();
    cVar1 = FUN_0057d3a0(*(undefined4 *)&pDVar2->submanager->field_0x54);
    if ((char)uVar4 != cVar1) {
      pDVar2 = GetDMScriptRoot();
      FUN_0057d328(*(undefined4 *)&pDVar2->submanager->field_0x54,uVar4);
      pDVar2 = GetDMScriptRoot();
      FUN_00754088(*(undefined4 *)&pDVar2->submanager->field_0x50,1);
    }
  }
  return;
}


// --- SetTileIndex  @006b1d50  body=52  c=0/3 ---
//   callees: FUN_007101f8, FUN_008326b8, GetDMScriptRoot


/* DWS-native: procedure SetTileIndex(const i, j, tile: Integer) */

void __stdcall SetTileIndex(int i,int j,int tile)

{
  DMScriptRoot *pDVar1;
  uint uVar2;
  int iVar3;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    uVar2 = tile & 0xff;
    pDVar1 = GetDMScriptRoot();
    iVar3 = FUN_007101f8(pDVar1->submanager);
    FUN_008326b8(*(undefined4 *)(iVar3 + 200),i,j,uVar2);
  }
  return;
}


// --- SetTimeSpeedFactor  @006ac604  body=48  c=0/3 ---
//   callees: FUN_00710228, FUN_00872e6c, GetDMScriptRoot


/* DWS-native: procedure SetTimeSpeedFactor(factor: Float) */

void __stdcall SetTimeSpeedFactor(float factor)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined4 extraout_ECX;
  undefined4 extraout_ECX_00;
  undefined4 extraout_EDX;
  undefined4 extraout_EDX_00;
  
  if (0.0 < factor) {
    pDVar1 = GetDMScriptRoot();
    iVar2 = FUN_00710228(pDVar1->submanager,extraout_EDX,extraout_ECX,factor);
    FUN_00872e6c(*(undefined4 *)(iVar2 + 0xa4),extraout_EDX_00,extraout_ECX_00,factor);
  }
  return;
}


// --- SetVSyncMode  @006afd20  body=56  c=0/3 ---
//   callees: FUN_0057c9f4, FUN_00895358, GetDMScriptRoot


/* DWS-native: procedure SetVSyncMode(const val: String) */

void __stdcall SetVSyncMode(char *val)

{
  DMScriptRoot *pDVar1;
  undefined4 uVar2;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    uVar2 = FUN_00895358(PTR_PTR_008fc400,1,val,1);
    pDVar1 = GetDMScriptRoot();
    FUN_0057c9f4(*(undefined4 *)&pDVar1->submanager->field_0x54,uVar2);
  }
  return;
}


// --- SetValueByIndex  @006c32a4  body=26  c=0/2 ---
//   callees: FUN_0086422c, GetDMScriptRoot


/* DWS-native: procedure SetValueByIndex(index: Integer; const value: String) */

void __stdcall SetValueByIndex(int index,char *value)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_0086422c(pDVar1->exec_context,index,value);
  return;
}


// --- SetValueByName  @006c31a8  body=26  c=0/2 ---
//   callees: FUN_00863fd0, GetDMScriptRoot


/* DWS-native: procedure SetValueByName(const name: String; const value: String) */

void __stdcall SetValueByName(char *name,char *value)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_00863fd0(pDVar1->exec_context,name,value);
  return;
}


// --- SetVarsCount  @006c33d4  body=23  c=0/2 ---
//   callees: FUN_008644b8, GetDMScriptRoot


/* DWS-native: procedure SetVarsCount(count: Integer) */

void __stdcall SetVarsCount(int count)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_008644b8(pDVar1->exec_context,count);
  return;
}


// --- SetVisibilityCulling  @006b384c  body=55  c=0/3 ---
//   callees: FUN_00822024, GetDMScriptRoot, GetSoundManager


/* DWS-native: procedure SetVisibilityCulling(const val: Boolean) */

void __stdcall SetVisibilityCulling(bool val)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  if (val) {
    pDVar1 = GetDMScriptRoot();
    puVar2 = GetSoundManager((undefined *)pDVar1->submanager);
    FUN_00822024(puVar2,1);
  }
  else {
    pDVar1 = GetDMScriptRoot();
    puVar2 = GetSoundManager((undefined *)pDVar1->submanager);
    FUN_00822024(puVar2,0);
  }
  return;
}


// --- SetYear  @006a9060  body=40  c=0/3 ---
//   callees: FUN_00705db4, FUN_00872f04, GetDMScriptRoot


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


// --- SetupThrowBehaviourSpeed  @006de920  body=19  c=0/1 ---
//   callees: FUN_0062415c


/* DWS-native: procedure SetupThrowBehaviourSpeed(behaviour: Integer) */

void __stdcall SetupThrowBehaviourSpeed(int behaviour)

{
  if (behaviour != 0) {
    FUN_0062415c();
  }
  return;
}


// --- Sin  @0060e324  body=24  c=0/1 ---
//   callees: FUN_0040342c


/* DWS-native: function Sin(const val: Float): Float */

float __stdcall Sin(float val)

{
  float fVar1;
  
  fVar1 = (float)FUN_0040342c();
  return fVar1;
}


// --- SizeFile  @0060fe60  body=63  c=0/0 ---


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


// --- SizeOfSerialTypes  @006c5790  body=60  c=0/3 ---
//   callees: FUN_0052012c, FUN_0070afa0, GetDMScriptRoot


/* DWS-native: function SizeOfSerialTypes: Integer */

int __stdcall SizeOfSerialTypes(void)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  int *piVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  
  iVar6 = 0;
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0052012c(*(undefined4 *)&pDVar1->field_0xb4);
  if (-1 < iVar2 + -1) {
    iVar5 = 0;
    do {
      pDVar1 = GetDMScriptRoot();
      piVar3 = (int *)FUN_0070afa0(pDVar1,iVar5);
      iVar4 = (**(code **)(*piVar3 + 8))();
      iVar6 = iVar6 + iVar4;
      iVar5 = iVar5 + 1;
      iVar2 = iVar2 + -1;
    } while (iVar2 != 0);
  }
  return iVar6;
}


// --- Sleep  @0040842c  body=6  c=6/0 ---
//   callers: FUN_004095f4, FUN_004097b0, FUN_00409a38, FUN_00409d48, FUN_0046eed4, FUN_00891628


void __stdcall Sleep(int milisecvalue)

{
                    /* WARNING: Could not recover jumptable at 0x0040842c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  Sleep(milisecvalue);
  return;
}


// --- Sleep  @0040842c  body=6  c=6/0 ---
//   callers: FUN_004095f4, FUN_004097b0, FUN_00409a38, FUN_00409d48, FUN_0046eed4, FUN_00891628


void __stdcall Sleep(int milisecvalue)

{
                    /* WARNING: Could not recover jumptable at 0x0040842c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  Sleep(milisecvalue);
  return;
}


// --- Sleep  @0040842c  body=6  c=6/0 ---
//   callers: FUN_004095f4, FUN_004097b0, FUN_00409a38, FUN_00409d48, FUN_0046eed4, FUN_00891628


void __stdcall Sleep(int milisecvalue)

{
                    /* WARNING: Could not recover jumptable at 0x0040842c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  Sleep(milisecvalue);
  return;
}


// --- SmoothTerrain  @006b30ec  body=50  c=0/3 ---
//   callees: FUN_007101f8, FUN_0080f848, GetDMScriptRoot


/* DWS-native: procedure SmoothTerrain(const x, y: Integer; const round: Boolean; const mb: Integer)
    */

void __stdcall SmoothTerrain(int x,int y,bool round,int mb)

{
  DMScriptRoot *pDVar1;
  uint uVar2;
  uint uVar3;
  undefined4 uVar4;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    uVar2 = (uint)round;
    uVar3 = mb & 0xff;
    pDVar1 = GetDMScriptRoot();
    uVar4 = FUN_007101f8(pDVar1->submanager);
    FUN_0080f848(uVar4,x,y,uVar3,uVar2);
  }
  return;
}


// --- Sqr  @0060e30c  body=22  c=0/0 ---


/* DWS-native: function Sqr(const val: Float): Float */

float __stdcall Sqr(float val)

{
  float in_EAX;
  
  return in_EAX;
}


// --- Sqrt  @0060e2f4  body=21  c=0/0 ---


/* DWS-native: function Sqrt(const val: Float): Float */

float __stdcall Sqrt(float val)

{
  float in_EAX;
  
  return in_EAX;
}


// --- StandPattern  @006b28d8  body=88  c=0/4 ---
//   callees: FUN_0075c228, FUN_0075d11c, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: procedure StandPattern(const plhandle: Integer; const patternname: String; const
   standx, standz, rotangle: Float) */

void __stdcall StandPattern(int plhandle,char *patternname,float standx,float standz,float rotangle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  TPlayer *pTVar3;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    iVar2 = FUN_0075d11c(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x50 + 0x168),
                         patternname);
    pDVar1 = GetDMScriptRoot();
    pTVar3 = ValidatePlayerHandle((undefined *)pDVar1,plhandle);
    if ((iVar2 != 0) && (pTVar3 != (TPlayer *)0x0)) {
      FUN_0075c228(iVar2,pTVar3,0,rotangle,standz,standx);
    }
  }
  return;
}


// --- StandPatternAdv  @006b2930  body=525  c=0/19 ---
//   callees: FUN_0040c758, FUN_0075c228, FUN_0075d11c, FUN_0078e3e8, FUN_0078edec, FUN_0078ee04, FUN_007b1d74, FUN_007cfed0, ... +11 more


/* DWS-native: function StandPatternAdv(const plhandle: Integer; const patternname: String; const
   standx, standz, rotangle: Float; makegr, movetopar: Boolean; grname, parbase: String; parind:
   Integer): Integer */

int __stdcall
StandPatternAdv(int plhandle,char *patternname,float standx,float standz,float rotangle,bool makegr,
               bool movetopar,char *grname,char *parbase,int parind)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  TPlayer *pTVar4;
  undefined4 uVar5;
  int iVar6;
  char **array_ptr;
  int iVar7;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_34;
  undefined1 *puStack_30;
  undefined1 *puStack_2c;
  char *local_1c;
  undefined4 local_18;
  int local_14;
  char *local_10;
  int local_c;
  int local_8;
  
  local_1c = (char *)0x0;
  local_18 = 0;
  local_10 = (char *)0x0;
  puStack_2c = (undefined1 *)0x6b294c;
  _System_LStrAddRef(grname);
  puStack_2c = (undefined1 *)0x6b2954;
  _System_LStrAddRef(parbase);
  puStack_30 = &LAB_006b2b3d;
  uStack_34 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_34;
  puStack_2c = &stack0xfffffffc;
  pDVar2 = GetDMScriptRoot();
  if (pDVar2->submanager != (TGameSubManager *)0x0) {
    pDVar2 = GetDMScriptRoot();
    iVar3 = FUN_0075d11c(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x168),
                         patternname);
    pDVar2 = GetDMScriptRoot();
    pTVar4 = ValidatePlayerHandle((undefined *)pDVar2,plhandle);
    if ((iVar3 != 0) && (pTVar4 != (TPlayer *)0x0)) {
      local_8 = FUN_0078edec(pTVar4);
      FUN_0075c228(iVar3,pTVar4,0,rotangle,standz,standx);
      if (makegr) {
        if (grname == (char *)0x0) {
          iVar3 = _Collection_Count(*(TCollection_Internal **)&pTVar4->field_0x30);
          FUN_0040c758(iVar3,&local_18);
          _System_LStrConcat(&local_10,"group.",local_18);
        }
        else {
          _System_IntfCopy(&local_10,grname);
        }
        local_c = FUN_0078ee04(pTVar4);
        _System_LStrAsg((char **)(local_c + 0xc),local_10);
        iVar3 = FUN_0078edec(pTVar4);
        iVar3 = iVar3 + -1;
        if (local_8 - iVar3 == 0 || local_8 < iVar3) {
          iVar7 = (local_8 - iVar3) + -1;
          do {
            uVar5 = FUN_0078e3e8(pTVar4,iVar3);
            FUN_007b1d74(local_c,uVar5);
            iVar3 = iVar3 + -1;
            iVar7 = iVar7 + 1;
          } while (iVar7 != 0);
        }
      }
      if (movetopar) {
        local_14 = 0;
        if (parbase != (char *)0x0) {
          iVar3 = FUN_0078edec(pTVar4);
          iVar3 = iVar3 + -1;
          if (local_8 - iVar3 == 0 || local_8 < iVar3) {
            iVar7 = (local_8 - iVar3) + -1;
            do {
              uVar5 = FUN_0078e3e8(pTVar4,iVar3);
              _TGameObject_GetBaseName(uVar5,&local_1c);
              bVar1 = _System_LStrEqu(local_1c,parbase);
              if (bVar1) {
                local_14 = FUN_0078e3e8(pTVar4,iVar3);
                break;
              }
              iVar3 = iVar3 + -1;
              iVar7 = iVar7 + 1;
            } while (iVar7 != 0);
          }
        }
        if (local_14 == 0) {
          iVar3 = parind + local_8;
          if ((iVar3 < local_8) || (iVar7 = FUN_0078edec(pTVar4), iVar7 <= iVar3)) {
            local_14 = FUN_0078e3e8(pTVar4,local_8);
          }
          else {
            local_14 = FUN_0078e3e8(pTVar4,iVar3);
          }
        }
        if (local_14 != 0) {
          iVar3 = FUN_0078edec(pTVar4);
          iVar3 = iVar3 + -1;
          if (local_8 - iVar3 == 0 || local_8 < iVar3) {
            iVar7 = (local_8 - iVar3) + -1;
            do {
              iVar6 = FUN_0078e3e8(pTVar4,iVar3);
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
  *in_FS_OFFSET = uStack_34;
  puStack_2c = &LAB_006b2b44;
  puStack_30 = (undefined1 *)0x6b2b27;
  _System_LStrArrayClr(&local_1c,2);
  puStack_30 = (undefined1 *)0x6b2b2f;
  _System_LStrClr(&local_10);
  array_ptr = &grname;
  puStack_30 = (undefined1 *)0x6b2b3c;
  _System_LStrArrayClr(array_ptr,2);
  return (int)array_ptr;
}


// --- StandPatternWithAngle  @006b2878  body=94  c=0/4 ---
//   callees: FUN_00755f30, FUN_0075d11c, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: procedure StandPatternWithAngle(const plhandle: Integer; const patternname: String;
   const standx, standz, rotangle, minangle, maxangle: Float) */

void __stdcall
StandPatternWithAngle
          (int plhandle,char *patternname,float standx,float standz,float rotangle,float minangle,
          float maxangle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  TPlayer *pTVar3;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    iVar2 = FUN_0075d11c(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x50 + 0x168),
                         patternname);
    pDVar1 = GetDMScriptRoot();
    pTVar3 = ValidatePlayerHandle((undefined *)pDVar1,plhandle);
    if ((iVar2 != 0) && (pTVar3 != (TPlayer *)0x0)) {
      FUN_00755f30(iVar2,pTVar3,0,maxangle,minangle,rotangle,standz,standx);
    }
  }
  return;
}


// --- StandPatternWithAngleAdv  @006b2b60  body=531  c=0/19 ---
//   callees: FUN_0040c758, FUN_00755f30, FUN_0075d11c, FUN_0078e3e8, FUN_0078edec, FUN_0078ee04, FUN_007b1d74, FUN_007cfed0, ... +11 more


/* DWS-native: function StandPatternWithAngleAdv(const plhandle: Integer; const patternname: String;
   const standx, standz, rotangle, minangle, maxangle: Float; makegr, movetopar: Boolean; grname,
   parbase: String; parind: Integer): Integer */

int __stdcall
StandPatternWithAngleAdv
          (int plhandle,char *patternname,float standx,float standz,float rotangle,float minangle,
          float maxangle,bool makegr,bool movetopar,char *grname,char *parbase,int parind)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  TPlayer *pTVar4;
  undefined4 uVar5;
  int iVar6;
  char **array_ptr;
  int iVar7;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_34;
  undefined1 *puStack_30;
  undefined1 *puStack_2c;
  char *local_1c;
  undefined4 local_18;
  int local_14;
  char *local_10;
  int local_c;
  int local_8;
  
  local_1c = (char *)0x0;
  local_18 = 0;
  local_10 = (char *)0x0;
  puStack_2c = (undefined1 *)0x6b2b7c;
  _System_LStrAddRef(grname);
  puStack_2c = (undefined1 *)0x6b2b84;
  _System_LStrAddRef(parbase);
  puStack_30 = &LAB_006b2d73;
  uStack_34 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_34;
  puStack_2c = &stack0xfffffffc;
  pDVar2 = GetDMScriptRoot();
  if (pDVar2->submanager != (TGameSubManager *)0x0) {
    pDVar2 = GetDMScriptRoot();
    iVar3 = FUN_0075d11c(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x168),
                         patternname);
    pDVar2 = GetDMScriptRoot();
    pTVar4 = ValidatePlayerHandle((undefined *)pDVar2,plhandle);
    if ((iVar3 != 0) && (pTVar4 != (TPlayer *)0x0)) {
      local_8 = FUN_0078edec(pTVar4);
      FUN_00755f30(iVar3,pTVar4,0,maxangle,minangle,rotangle,standz,standx);
      if (makegr) {
        if (grname == (char *)0x0) {
          iVar3 = _Collection_Count(*(TCollection_Internal **)&pTVar4->field_0x30);
          FUN_0040c758(iVar3,&local_18);
          _System_LStrConcat(&local_10,"group.",local_18);
        }
        else {
          _System_IntfCopy(&local_10,grname);
        }
        local_c = FUN_0078ee04(pTVar4);
        _System_LStrAsg((char **)(local_c + 0xc),local_10);
        iVar3 = FUN_0078edec(pTVar4);
        iVar3 = iVar3 + -1;
        if (local_8 - iVar3 == 0 || local_8 < iVar3) {
          iVar7 = (local_8 - iVar3) + -1;
          do {
            uVar5 = FUN_0078e3e8(pTVar4,iVar3);
            FUN_007b1d74(local_c,uVar5);
            iVar3 = iVar3 + -1;
            iVar7 = iVar7 + 1;
          } while (iVar7 != 0);
        }
      }
      if (movetopar) {
        local_14 = 0;
        if (parbase != (char *)0x0) {
          iVar3 = FUN_0078edec(pTVar4);
          iVar3 = iVar3 + -1;
          if (local_8 - iVar3 == 0 || local_8 < iVar3) {
            iVar7 = (local_8 - iVar3) + -1;
            do {
              uVar5 = FUN_0078e3e8(pTVar4,iVar3);
              _TGameObject_GetBaseName(uVar5,&local_1c);
              bVar1 = _System_LStrEqu(local_1c,parbase);
              if (bVar1) {
                local_14 = FUN_0078e3e8(pTVar4,iVar3);
                break;
              }
              iVar3 = iVar3 + -1;
              iVar7 = iVar7 + 1;
            } while (iVar7 != 0);
          }
        }
        if (local_14 == 0) {
          iVar3 = parind + local_8;
          if ((iVar3 < local_8) || (iVar7 = FUN_0078edec(pTVar4), iVar7 <= iVar3)) {
            local_14 = FUN_0078e3e8(pTVar4,local_8);
          }
          else {
            local_14 = FUN_0078e3e8(pTVar4,iVar3);
          }
        }
        if (local_14 != 0) {
          iVar3 = FUN_0078edec(pTVar4);
          iVar3 = iVar3 + -1;
          if (local_8 - iVar3 == 0 || local_8 < iVar3) {
            iVar7 = (local_8 - iVar3) + -1;
            do {
              iVar6 = FUN_0078e3e8(pTVar4,iVar3);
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
  *in_FS_OFFSET = uStack_34;
  puStack_2c = &LAB_006b2d7a;
  puStack_30 = (undefined1 *)0x6b2d5d;
  _System_LStrArrayClr(&local_1c,2);
  puStack_30 = (undefined1 *)0x6b2d65;
  _System_LStrClr(&local_10);
  array_ptr = &grname;
  puStack_30 = (undefined1 *)0x6b2d72;
  _System_LStrArrayClr(array_ptr,2);
  return (int)array_ptr;
}


// --- SubStr  @0060dff4  body=25  c=0/1 ---
//   callees: _System_LStrSubStr


/* DWS-native: function SubStr(const source: String; aindex, acount: Integer): String */

char * __stdcall SubStr(char *source,int aindex,int acount)

{
  char *pcVar1;
  undefined4 in_stack_00000010;
  
  pcVar1 = (char *)_System_LStrSubStr(aindex,acount,in_stack_00000010,source);
  return pcVar1;
}


// --- SwitchApplication  @006ac320  body=56  c=0/3 ---
//   callees: GetDMScriptRoot, ShellExecuteA, _PChar_NullToEmpty


/* DWS-native: procedure SwitchApplication(const app: String; const params: String) */

void __stdcall SwitchApplication(char *app,char *params)

{
  LPCSTR lpParameters;
  LPCSTR lpFile;
  DMScriptRoot *pDVar1;
  LPCSTR lpDirectory;
  INT nShowCmd;
  
  nShowCmd = 1;
  lpDirectory = (LPCSTR)0x0;
  lpParameters = (LPCSTR)_PChar_NullToEmpty(params);
  lpFile = (LPCSTR)_PChar_NullToEmpty(app);
  ShellExecuteA((HWND)0x0,"open",lpFile,lpParameters,lpDirectory,nShowCmd);
  pDVar1 = GetDMScriptRoot();
  pDVar1->submanager->field_0xf0 = 1;
  return;
}


// --- SwitchTo  @006c315c  body=23  c=0/2 ---
//   callees: FUN_00863a38, GetDMScriptRoot


/* DWS-native: procedure SwitchTo(const state: String) */

void __stdcall SwitchTo(char *state)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_00863a38(pDVar1->exec_context,state);
  return;
}


// --- Tan  @0060e354  body=24  c=0/1 ---
//   callees: FUN_004a6924


/* DWS-native: function Tan(const val: Float): Float */

float __stdcall Tan(float val)

{
  float fVar1;
  
  fVar1 = (float)FUN_004a6924();
  return fVar1;
}


// --- TimeLog  @0060dc98  body=52  c=0/2 ---
//   callees: FUN_008cea8c, _System_LStrClr


/* DWS-native: procedure TimeLog(const msg: String) */

void __stdcall TimeLog(char *msg)

{
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  char *local_8;
  
  puStack_c = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_10 = &LAB_0060dccc;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  FUN_008cea8c(msg,&local_8);
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_0060dcd3;
  puStack_10 = (undefined1 *)0x60dccb;
  _System_LStrClr(&local_8);
  return;
}


// --- TimeLogReset  @0060dd58  body=6  c=0/1 ---
//   callees: FUN_008ce448


/* DWS-native: procedure TimeLogReset() */

void __stdcall TimeLogReset(void)

{
  FUN_008ce448();
  return;
}


// --- Trace  @0060dbd0  body=7  c=0/0 ---


/* DWS-native: procedure Trace(const msg: String) */

void __stdcall Trace(char *msg)

{
  return;
}


// --- TraceLineQuadTree  @006b7f88  body=133  c=0/5 ---
//   callees: FUN_0050fba0, FUN_0084d05c, GetDMScriptRoot, _Collection_HighIndex, _Vector_Init3Reversed


/* DWS-native: function TraceLineQuadTree(stx, stz, endx, endz: Float; prior, quadtree: Integer):
   Boolean */

bool __stdcall TraceLineQuadTree(float stx,float stz,float endx,float endz,int prior,int quadtree)

{
  int iVar1;
  char cVar2;
  undefined1 uVar3;
  DMScriptRoot *pDVar4;
  int iVar5;
  undefined1 local_20 [12];
  undefined1 local_14 [12];
  undefined4 local_8;
  
  pDVar4 = GetDMScriptRoot();
  iVar1 = *(int *)(pDVar4->submanager->path_pool_holder + 4);
  iVar5 = _Collection_HighIndex(*(TCollection_Internal **)(iVar1 + 0x68));
  cVar2 = FUN_0050fba0(quadtree,0,iVar5);
  if (cVar2 == '\0') {
    uVar3 = 0;
  }
  else {
    local_8 = *(undefined4 *)(*(int *)(iVar1 + 0x54) + 0x14);
    *(int *)(*(int *)(iVar1 + 0x54) + 0x14) = prior;
    _Vector_Init3Reversed(local_14);
    _Vector_Init3Reversed(local_20);
    uVar3 = FUN_0084d05c(*(undefined4 *)(iVar1 + 0x54),quadtree,local_14,local_20);
    *(undefined4 *)(*(int *)(iVar1 + 0x54) + 0x14) = local_8;
  }
  return (bool)uVar3;
}


// --- TraceLineQuadTreeExt  @006b8010  body=202  c=0/5 ---
//   callees: FUN_0050fba0, FUN_0084c63c, GetDMScriptRoot, _Collection_HighIndex, _Vector_Init3Reversed


/* DWS-native: function TraceLineQuadTreeExt(stx, stz, endx, endz: Float; prior, quadtree: Integer;
   var resnearx, resnearz, resfarx, resfarz: Float): Boolean */

bool __stdcall
TraceLineQuadTreeExt
          (float stx,float stz,float endx,float endz,int prior,int quadtree,float *resnearx,
          float resnearz,float resfarx,float resfarz)

{
  int iVar1;
  char cVar2;
  undefined1 uVar3;
  DMScriptRoot *pDVar4;
  int iVar5;
  undefined4 local_38 [2];
  undefined4 local_30;
  float local_2c [2];
  undefined4 local_24;
  undefined1 local_20 [12];
  undefined1 local_14 [12];
  undefined4 local_8;
  
  pDVar4 = GetDMScriptRoot();
  iVar1 = *(int *)(pDVar4->submanager->path_pool_holder + 4);
  iVar5 = _Collection_HighIndex(*(TCollection_Internal **)(iVar1 + 0x68));
  cVar2 = FUN_0050fba0(quadtree,0,iVar5);
  if (cVar2 == '\0') {
    uVar3 = 0;
    *resnearx = 0.0;
    *(undefined4 *)resnearz = 0;
    *(undefined4 *)resfarx = 0;
    *(undefined4 *)resfarz = 0;
  }
  else {
    local_8 = *(undefined4 *)(*(int *)(iVar1 + 0x54) + 0x14);
    *(int *)(*(int *)(iVar1 + 0x54) + 0x14) = prior;
    _Vector_Init3Reversed(local_14);
    _Vector_Init3Reversed(local_20);
    uVar3 = FUN_0084c63c(*(undefined4 *)(iVar1 + 0x54),quadtree,local_14,local_38,local_2c,1,
                         local_20);
    *resnearx = local_2c[0];
    *(undefined4 *)resnearz = local_24;
    *(undefined4 *)resfarx = local_38[0];
    *(undefined4 *)resfarz = local_30;
    *(undefined4 *)(*(int *)(iVar1 + 0x54) + 0x14) = local_8;
  }
  return (bool)uVar3;
}


// --- Trunc  @0060e1dc  body=15  c=0/1 ---
//   callees: FUN_004a698c


/* DWS-native: function Trunc(const val: Float): Integer */

int __stdcall Trunc(float val)

{
  int iVar1;
  
  iVar1 = FUN_004a698c();
  return iVar1;
}


// --- UInt64ToStr  @0060e110  body=48  c=0/2 ---
//   callees: FUN_00405664, FUN_00406934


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


// --- UIntToStr  @0060e0ac  body=49  c=0/2 ---
//   callees: FUN_00405664, FUN_00406934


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


// --- UnloadAmbientThread  @006bcaf4  body=96  c=0/6 ---
//   callees: FUN_00514c80, FUN_00514d0c, FUN_007102a4, FUN_00834e0c, GetDMScriptRoot, _Collection_Count


/* DWS-native: function UnloadAmbientThread(thread: Integer): Boolean */

bool __stdcall UnloadAmbientThread(int thread)

{
  undefined4 uVar1;
  bool bVar2;
  int iVar3;
  int iVar4;
  DMScriptRoot *pDVar5;
  
  if (thread == 0) {
    bVar2 = false;
  }
  else {
    iVar3 = _Collection_Count(*(TCollection_Internal **)(thread + 8));
    iVar3 = iVar3 + -1;
    if (-1 < iVar3) {
      do {
        iVar4 = FUN_00834e0c(*(undefined4 *)(thread + 8),iVar3);
        uVar1 = *(undefined4 *)(iVar4 + 0x10);
        pDVar5 = GetDMScriptRoot();
        iVar4 = FUN_007102a4(pDVar5->submanager);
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


// --- UnloadPatterns  @006b2814  body=46  c=0/2 ---
//   callees: FUN_0075dbc4, GetDMScriptRoot


/* DWS-native: procedure UnloadPatterns(const binunload, objunload: Boolean) */

void __stdcall UnloadPatterns(bool binunload,bool objunload)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    FUN_0075dbc4(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x50 + 0x168),binunload,
                 objunload);
  }
  return;
}


// --- UnlockUpdating  @006b3d2c  body=25  c=0/2 ---
//   callees: FUN_0071749c, GetDMScriptRoot


/* DWS-native: procedure UnlockUpdating */

void __stdcall UnlockUpdating(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    FUN_0071749c(pDVar1->submanager);
  }
  return;
}


// --- UnregisterGUIAllShortcuts  @006768f0  body=19  c=0/3 ---
//   callees: FUN_007703d4, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure UnregisterGUIAllShortcuts() */

void __stdcall UnregisterGUIAllShortcuts(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  GetGUIRoot((undefined *)pDVar1->submanager);
  FUN_007703d4();
  return;
}


// --- UnregisterGUIShortcut  @006768d4  body=28  c=0/3 ---
//   callees: FUN_00770330, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure UnregisterGUIShortcut(const name: String) */

void __stdcall UnregisterGUIShortcut(char *name)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  FUN_00770330(puVar2,name);
  return;
}


// --- ViewerBufferInvalidate  @006b3a68  body=62  c=0/2 ---
//   callees: FUN_0057d060, GetDMScriptRoot


/* DWS-native: procedure ViewerBufferInvalidate */

void __stdcall ViewerBufferInvalidate(void)

{
  DMScriptRoot *pDVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_006b3aa1;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    FUN_0057d060(*(undefined4 *)&pDVar1->submanager->field_0x54);
  }
  *in_FS_OFFSET = uStack_1c;
  return;
}


// --- ViewerBufferRender  @006b3a10  body=64  c=0/2 ---
//   callees: FUN_0057d3b0, GetDMScriptRoot


/* DWS-native: procedure ViewerBufferRender */

void __stdcall ViewerBufferRender(void)

{
  DMScriptRoot *pDVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_006b3a4b;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    FUN_0057d3b0(*(undefined4 *)&pDVar1->submanager->field_0x54,0);
  }
  *in_FS_OFFSET = uStack_1c;
  return;
}


// --- ViewerBufferUpdate  @006b3ac0  body=62  c=0/2 ---
//   callees: FUN_0057d2f4, GetDMScriptRoot


/* DWS-native: procedure ViewerBufferUpdate */

void __stdcall ViewerBufferUpdate(void)

{
  DMScriptRoot *pDVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_006b3af9;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    FUN_0057d2f4(*(undefined4 *)&pDVar1->submanager->field_0x54);
  }
  *in_FS_OFFSET = uStack_1c;
  return;
}


// --- WindowsRegistryReadString  @00611234  body=25  c=0/1 ---
//   callees: FUN_006078e8


/* DWS-native: function WindowsRegistryReadString(root: integer; const key, name: string): string */

char * __stdcall WindowsRegistryReadString(int root,char *key,char *name)

{
  char *pcVar1;
  undefined4 in_stack_00000010;
  
  pcVar1 = (char *)FUN_006078e8(key,name,in_stack_00000010,root);
  return pcVar1;
}


// --- WorldAddQuadTree  @006b7cb0  body=123  c=0/6 ---
//   callees: FUN_00406224, FUN_007d9c20, FUN_008472fc, GetDMScriptRoot, _System_LStrAddRef, _System_LStrClr


/* DWS-native: procedure WorldAddQuadTree(prior : Integer; testoption : String) */

void __stdcall WorldAddQuadTree(int prior,char *testoption)

{
  undefined1 *puVar1;
  DMScriptRoot *pDVar2;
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
  _System_LStrAddRef(testoption);
  puStack_1c = &LAB_006b7d2b;
  iStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = (int)&iStack_20;
  puStack_24 = (undefined4 *)0x6b7cd5;
  puStack_18 = &stack0xfffffffc;
  pDVar2 = GetDMScriptRoot();
  if (*(int *)(pDVar2->submanager->path_pool_holder + 4) != 0) {
    uVar3 = FUN_008472fc(testoption);
    puStack_24 = &local_10;
    pDVar2 = GetDMScriptRoot();
    FUN_007d9c20(*(undefined4 *)(pDVar2->submanager->path_pool_holder + 4),prior,uVar3);
  }
  puVar1 = puStack_1c;
  *in_FS_OFFSET = (int)puStack_24;
  puStack_1c = &LAB_006b7d32;
  iStack_20 = 0x6b7d22;
  FUN_00406224(&local_10,&DAT_007d7078,puVar1);
  iStack_20 = 0x6b7d2a;
  _System_LStrClr(&testoption);
  return;
}


// --- WriteBoolean  @0060ff34  body=57  c=0/0 ---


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


// --- WriteBuffer  @0060fffc  body=55  c=0/0 ---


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


// --- WriteByte  @0060ffb8  body=57  c=0/0 ---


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


// --- WriteFloat  @0060fef0  body=57  c=0/0 ---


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


// --- WriteInteger  @0060feac  body=57  c=0/0 ---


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


// --- WriteString  @0060ff78  body=52  c=0/1 ---
//   callees: FUN_00846a88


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


