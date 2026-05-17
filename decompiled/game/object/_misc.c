// =============================================================== //
// Bucket: game/object/_misc
// Functions: 320
// =============================================================== //
//
// Table of contents:
//   DoGameObjectProcLogic0AnimationReachedCav                    @ 00654b20  body=350, callers=0
//   DoGameObjectProcLogic0AnimationReachedCavArch                @ 00654c84  body=386, callers=0
//   DoGameObjectProcLogic0AnimationReachedInf                    @ 00654854  body=317, callers=0
//   DoGameObjectProcLogic0AnimationReachedInfArch                @ 00654998  body=387, callers=0
//   FindGameObjectByUniqId                                       @ 006b37c8  body=26, callers=0
//   GameObjectAbsoluteToLocalByHandle                            @ 006500a8  body=110, callers=0
//   GameObjectAddNewChild                                        @ 0065335c  body=49, callers=0
//   GameObjectByIndexSwitchToState                               @ 0064857c  body=119, callers=0
//   GameObjectCalcPathAdvByHandle                                @ 00653d18  body=178, callers=0
//   GameObjectCalcPathByHandle                                   @ 00653dcc  body=156, callers=0
//   GameObjectCalcPathExtByHandle                                @ 00653e68  body=150, callers=0
//   GameObjectCancelDelayExecuteStateByHandle                    @ 0064abc0  body=29, callers=0
//   GameObjectChangeUniqIdByHandle                               @ 00657114  body=51, callers=0
//   GameObjectCheckLine                                          @ 006553c0  body=142, callers=0
//   GameObjectChildToParent                                      @ 00651230  body=318, callers=0
//   GameObjectClearVariablesByHandle                             @ 0064a9a0  body=43, callers=0
//   GameObjectCreateProgressStateMachineBehaviour                @ 00655c38  body=229, callers=0
//   GameObjectCreateTLFAnimationBehaviour                        @ 00653548  body=228, callers=0
//   GameObjectCreateTLFAnimationChildrenBehaviour                @ 00653390  body=228, callers=0
//   GameObjectDeattachDecalByHandle                              @ 00656e24  body=52, callers=0
//   GameObjectDelayExecuteStateByHandle                          @ 0064aa74  body=143, callers=0
//   GameObjectDeleteWantWallCellByHandle                         @ 00655c10  body=37, callers=0
//   GameObjectDestroyByHandle                                    @ 00653898  body=31, callers=0
//   GameObjectDestroyDecalByHandle                               @ 00656ddc  body=69, callers=0
//   GameObjectDestroyProgressStateMachineBehaviour               @ 00655d20  body=113, callers=0
//   GameObjectDestroyTLFAnimationBehaviour                       @ 0065380c  body=139, callers=0
//   GameObjectDestroyTLFAnimationChildrenBehaviour               @ 006534c4  body=132, callers=0
//   GameObjectEffectBehaviourByHandle                            @ 0064e478  body=73, callers=0
//   GameObjectExecuteStateByHandle                               @ 0064a9cc  body=82, callers=0
//   GameObjectFriendCollidedObjectsExecStateByHandle             @ 00650864  body=266, callers=0
//   GameObjectGetActorNameByHandle                               @ 00645c44  body=51, callers=0
//   GameObjectGetMyActorName                                     @ 00645c10  body=52, callers=0
//   GameObjectGetOrCreateEffectFXManagerByHandle                 @ 00656634  body=63, callers=0
//   GameObjectGetOrCreateEffectFXSourceByHandle                  @ 006565f4  body=63, callers=0
//   GameObjectGetTrackPointMoveDistanceToAlignByHandle           @ 0065119c  body=66, callers=0
//   GameObjectGetTrackPointMoveDistanceToEndByHandle             @ 00651158  body=66, callers=0
//   GameObjectGetUseableSeasonMaterialCount                      @ 006538e8  body=168, callers=0
//   GameObjectLiftByHandle                                       @ 00646fe4  body=32, callers=0
//   GameObjectLocalToAbsoluteByHandle                            @ 00650038  body=110, callers=0
//   GameObjectMakeUniqId                                         @ 0064ef24  body=52, callers=0
//   GameObjectMoveAroundByHandle                                 @ 006470ec  body=68, callers=0
//   GameObjectMoveByHandle                                       @ 0064702c  body=32, callers=0
//   GameObjectParentToChild                                      @ 00652dd0  body=266, callers=0
//   GameObjectParentToChildAbsolute                              @ 00652d88  body=72, callers=0
//   GameObjectPitchByHandle                                      @ 00647158  body=32, callers=0
//   GameObjectPointToByHandle                                    @ 0064739c  body=86, callers=0
//   GameObjectRequestToDestroyByHandle                           @ 006538b8  body=46, callers=0
//   GameObjectResetAndPitchTurnRollByHandle                      @ 00647278  body=38, callers=0
//   GameObjectResetDirUpByHandle                                 @ 006530d8  body=90, callers=0
//   GameObjectResetFrameAnimationBlend                           @ 006551e8  body=29, callers=0
//   GameObjectResetProgressLastTimeByHandle                      @ 00657044  body=57, callers=0
//   GameObjectResetRotationsByHandle                             @ 00647228  body=29, callers=0
//   GameObjectRestartAutoChildrenProperty                        @ 00653c5c  body=66, callers=0
//   GameObjectRollByHandle                                       @ 006471a0  body=32, callers=0
//   GameObjectRootSetupIdentityRecTransformationByHandle         @ 00656fa0  body=53, callers=0
//   GameObjectRotateAbsoluteByHandle                             @ 006472d0  body=38, callers=0
//   GameObjectSetFBFrameAnimationByHandle                        @ 0064f464  body=38, callers=0
//   GameObjectSetFrameAnimationByHandle                          @ 0064f408  body=43, callers=0
//   GameObjectSetupIdentityRecTransformationByHandle             @ 00656f74  body=42, callers=0
//   GameObjectSetupRotatingToDirectionByHandle                   @ 00649034  body=379, callers=0
//   GameObjectSetupRotatingToTargetByHandle                      @ 006491bc  body=379, callers=0
//   GameObjectSlideByHandle                                      @ 00647320  body=32, callers=0
//   GameObjectSortRayCastList                                    @ 006aad2c  body=70, callers=0
//   GameObjectTLFAnimationStop                                   @ 00651514  body=29, callers=0
//   GameObjectTLFToMatrix                                        @ 006514f4  body=29, callers=0
//   GameObjectTranslateByHandle                                  @ 0064707c  body=38, callers=0
//   GameObjectTryRootUseNoChildrenRecTransformationByHandle      @ 00656f54  body=29, callers=0
//   GameObjectTurnByHandle                                       @ 006471e8  body=32, callers=0
//   GameObjectVirtualMoveByHandle                                @ 00646f54  body=32, callers=0
//   GameObjectVirtualTurnByHandle                                @ 00646f74  body=32, callers=0
//   GetGameObjectAbsolutePositionByHandle                        @ 00656e58  body=87, callers=0
//   GetGameObjectAbsoluteScaleByHandle                           @ 00656efc  body=87, callers=0
//   GetGameObjectAbsoluteVectorTransformByHandle                 @ 00646dd4  body=120, callers=0
//   GetGameObjectActiveWallCellHandleByHandle                    @ 00655be8  body=40, callers=0
//   GetGameObjectActorIndexByHandle                              @ 006502bc  body=33, callers=0
//   GetGameObjectAlignmentToFlagmanByHandle                      @ 00651208  body=40, callers=0
//   GetGameObjectAllChildByCustomNameToArrayByHandle             @ 0064bc64  body=190, callers=0
//   GetGameObjectAutoOffsetByHandle                              @ 0064db44  body=33, callers=0
//   GetGameObjectAxisAlignedDimensionsByHandle                   @ 006559dc  body=88, callers=0
//   GetGameObjectBaseNameByHandle                                @ 00648474  body=51, callers=0
//   GetGameObjectBaseNameByIndex                                 @ 006483b0  body=92, callers=0
//   GetGameObjectBoolValueByHandle                               @ 0064ce68  body=47, callers=0
//   GetGameObjectBoolValueIndByHandle                            @ 0064d018  body=47, callers=0
//   GetGameObjectBoundingDataByHandle                            @ 00652024  body=63, callers=0
//   GetGameObjectBoundingModeByHandle                            @ 00651f98  body=63, callers=0
//   GetGameObjectBoundingSpaceByHandle                           @ 006520b0  body=63, callers=0
//   GetGameObjectBoundingSphereByHandle                          @ 00646b1c  body=45, callers=0
//   GetGameObjectChildStrExistsBaseNameByHandle                  @ 00653134  body=163, callers=0
//   GetGameObjectCollidedFrontFriendsCountByHandle               @ 0064de18  body=33, callers=0
//   GetGameObjectCollidedGOHandleByHandle                        @ 0064caac  body=42, callers=0
//   GetGameObjectCollidedMySTOCountByHandle                      @ 0064ddd0  body=33, callers=0
//   GetGameObjectCollidedStateNameByHandle                       @ 0064d3cc  body=51, callers=0
//   GetGameObjectCollidedTagByHandle                             @ 0064ee14  body=34, callers=0
//   GetGameObjectCountChildByHandle                              @ 0064bd34  body=33, callers=0
//   GetGameObjectCountCollidedObjectsByHandle                    @ 0064ca5c  body=33, callers=0
//   GetGameObjectCountInTLFAnimationBehaviour                    @ 006537bc  body=78, callers=0
//   GetGameObjectCountInTLFAnimationChildrenBehaviour            @ 00653474  body=78, callers=0
//   GetGameObjectCurrentFrameBlendByHandle                       @ 00656004  body=33, callers=0
//   GetGameObjectCurrentFrameByHandle                            @ 00645ce4  body=33, callers=0
//   GetGameObjectCustomBoundingAABBByHandle                      @ 0065213c  body=146, callers=0
//   GetGameObjectCustomBoundingSphereByHandle                    @ 0065241c  body=73, callers=0
//   GetGameObjectCustomNameByHandle                              @ 006484a8  body=51, callers=0
//   GetGameObjectCustomNameByIndex                               @ 00648520  body=92, callers=0
//   GetGameObjectD2ToCamByHandle                                 @ 00656fd8  body=57, callers=0
//   GetGameObjectDecalHandleByHandle                             @ 00656d40  body=34, callers=0
//   GetGameObjectDefScalePropsByHandle                           @ 00657830  body=177, callers=0
//   GetGameObjectDefaultFrameAnimationCyclesNameByHandle         @ 0064ffac  body=73, callers=0
//   GetGameObjectDeferredFrameBlendByHandle                      @ 0065650c  body=40, callers=0
//   GetGameObjectDeferredFramesByHandle                          @ 0065655c  body=90, callers=0
//   GetGameObjectDelayExecuteStateNameByHandle                   @ 0064aa2c  body=70, callers=0
//   GetGameObjectDepthUnderWaterByHandle                         @ 0064dda0  body=47, callers=0
//   GetGameObjectDirectionByHandle                               @ 0064ecb0  body=53, callers=0
//   GetGameObjectDistanceToByHandle                              @ 0064b118  body=77, callers=0
//   GetGameObjectEndFrameBlendByHandle                           @ 0065618c  body=40, callers=0
//   GetGameObjectEndFrameByHandle                                @ 00655f94  body=33, callers=0
//   GetGameObjectEnemyInCollisionListByHandle                    @ 0064dd04  body=33, callers=0
//   GetGameObjectEpsilonAngleByHandle                            @ 006487b0  body=50, callers=0
//   GetGameObjectEpsilonDistanceByHandle                         @ 006486f8  body=50, callers=0
//   GetGameObjectEulerFromMatrixByHandle                         @ 00657740  body=106, callers=0
//   GetGameObjectExistPlayerInRadiusByHandle                     @ 00655930  body=171, callers=0
//   GetGameObjectFBAnimationCycleNameByHandle                    @ 0064ba74  body=55, callers=0
//   GetGameObjectFeedBackPlayedByHandle                          @ 0064dc14  body=42, callers=0
//   GetGameObjectFloatValueByHandle                              @ 0064c2ec  body=68, callers=0
//   GetGameObjectFloatValueIndByHandle                           @ 0064cfac  body=59, callers=0
//   GetGameObjectFrameAnimationDataByHandle                      @ 006562b0  body=128, callers=0
//   GetGameObjectFrameAnimationNameByHandle                      @ 00645ba8  body=51, callers=0
//   GetGameObjectFrameAnimationSynchronizeOptionByHandle         @ 00650250  body=53, callers=0
//   GetGameObjectFromGroupDirectionXByHandle                     @ 0064cd24  body=56, callers=0
//   GetGameObjectFromGroupDirectionYByHandle                     @ 0064cd5c  body=56, callers=0
//   GetGameObjectFromGroupDirectionZByHandle                     @ 0064cd94  body=56, callers=0
//   GetGameObjectGOHandleChildByBaseName                         @ 0064bd80  body=45, callers=0
//   GetGameObjectGOHandleChildByCustomName                       @ 0064bdb0  body=42, callers=0
//   GetGameObjectGOHandleChildByHandle                           @ 0064bd58  body=40, callers=0
//   GetGameObjectGrHandleByHandle                                @ 0064c330  body=39, callers=0
//   GetGameObjectGroupNameByHandle                               @ 0064ae0c  body=51, callers=0
//   GetGameObjectHandleByCustomName                              @ 0064e688  body=42, callers=0
//   GetGameObjectHandleByIndex                                   @ 0064e6b4  body=42, callers=0
//   GetGameObjectHandleByUniqueId                                @ 0064eef4  body=26, callers=0
//   GetGameObjectInLoadStateNameByHandle                         @ 00650300  body=61, callers=0
//   GetGameObjectIndexByHandle                                   @ 0064e6e0  body=42, callers=0
//   GetGameObjectIntValueByHandle                                @ 0064c274  body=58, callers=0
//   GetGameObjectIntValueIndByHandle                             @ 0064cf34  body=58, callers=0
//   GetGameObjectIntervalFactorByHandle                          @ 00655e74  body=53, callers=0
//   GetGameObjectKeyNameIndByHandle                              @ 0064d078  body=59, callers=0
//   GetGameObjectLODActorNameByHandle                            @ 0064be04  body=38, callers=0
//   GetGameObjectLODActorNameExistsByHandle                      @ 0064c09c  body=124, callers=0
//   GetGameObjectLibMaterialByHandle                             @ 006577ac  body=39, callers=0
//   GetGameObjectListByIndex                                     @ 006b1ae0  body=48, callers=0
//   GetGameObjectListCount                                       @ 006b1b10  body=12, callers=0
//   GetGameObjectMaterialNameByHandle                            @ 00645f30  body=66, callers=0
//   GetGameObjectMaxFrameBlendByHandle                           @ 00656074  body=40, callers=0
//   GetGameObjectMinFrameBlendByHandle                           @ 006560c4  body=40, callers=0
//   GetGameObjectMoveRelativeQuarterByHandle                     @ 00652ca8  body=46, callers=0
//   GetGameObjectNearestToPlayerByHandle                         @ 00655884  body=172, callers=0
//   GetGameObjectOffsetYByHandle                                 @ 00648bf4  body=45, callers=0
//   GetGameObjectOrientationByHandle                             @ 00655248  body=127, callers=0
//   GetGameObjectOrignIntervalByHandle                           @ 00656204  body=45, callers=0
//   GetGameObjectParentHandle                                    @ 006552c8  body=31, callers=0
//   GetGameObjectPickedByHandle                                  @ 0064b004  body=34, callers=0
//   GetGameObjectPitchAngleByHandle                              @ 00647424  body=45, callers=0
//   GetGameObjectPlayableObjectByHandle                          @ 0064ac80  body=33, callers=0
//   GetGameObjectPlayerHandleByHandle                            @ 0064d61c  body=34, callers=0
//   GetGameObjectPlayerNameByHandle                              @ 00648440  body=51, callers=0
//   GetGameObjectPositionInWaterByHandle                         @ 0064dd4c  body=33, callers=0
//   GetGameObjectPositionXByHandle                               @ 006477dc  body=45, callers=0
//   GetGameObjectPositionYByHandle                               @ 00646abc  body=45, callers=0
//   GetGameObjectPositionZByHandle                               @ 00646aec  body=45, callers=0
//   GetGameObjectPrevStatesTagByHandle                           @ 0064f08c  body=34, callers=0
//   GetGameObjectProgressLastTimeByHandle                        @ 00657014  body=46, callers=0
//   GetGameObjectQuarterDistanceByHandleToPoint                  @ 0064c3e8  body=115, callers=0
//   GetGameObjectRaceNameByHandle                                @ 0064ef58  body=51, callers=0
//   GetGameObjectRaceTag                                         @ 0065508c  body=42, callers=0
//   GetGameObjectRelativeAngleByHandle                           @ 0064c1b4  body=63, callers=0
//   GetGameObjectRelativePositionByHandle                        @ 0064c12c  body=66, callers=0
//   GetGameObjectRelativeQuarterByHandle                         @ 0064c4ec  body=66, callers=0
//   GetGameObjectRelativeQuarterExtByHandle                      @ 0064c9a8  body=69, callers=0
//   GetGameObjectRelativeQuarterIntByHandle                      @ 0064c530  body=67, callers=0
//   GetGameObjectRelativeQuarterIntByHandleToPoint               @ 0064c3b0  body=54, callers=0
//   GetGameObjectRelativeQuarterIntExtByHandle                   @ 0064c9f0  body=70, callers=0
//   GetGameObjectRollAngleByHandle                               @ 006474cc  body=45, callers=0
//   GetGameObjectRootHandleByHandle                              @ 006509c0  body=37, callers=0
//   GetGameObjectRotatingTargetCoordsByHandle                    @ 00649588  body=86, callers=0
//   GetGameObjectRotatingTargetVectorByHandle                    @ 00649438  body=71, callers=0
//   GetGameObjectSTArrowAngleByHandle                            @ 0064cbbc  body=45, callers=0
//   GetGameObjectSTArrowAngleLastByteByHandle                    @ 0064cc0c  body=33, callers=0
//   GetGameObjectSTOHandleByHandle                               @ 0064cad8  body=63, callers=0
//   GetGameObjectSTOTypeByHandle                                 @ 0064cb60  body=90, callers=0
//   GetGameObjectScaleXByHandle                                  @ 0064761c  body=47, callers=0
//   GetGameObjectScaleYByHandle                                  @ 0064767c  body=47, callers=0
//   GetGameObjectScaleZByHandle                                  @ 006476dc  body=47, callers=0
//   GetGameObjectSelectionSizeByHandle                           @ 0064e3d0  body=82, callers=0
//   GetGameObjectSqrDistanceToByHandle                           @ 0064c704  body=77, callers=0
//   GetGameObjectStartFrameBlendByHandle                         @ 00656114  body=40, callers=0
//   GetGameObjectStartFrameByHandle                              @ 00655f24  body=33, callers=0
//   GetGameObjectStringPropertyClassificationValueByIndex        @ 00650164  body=123, callers=0
//   GetGameObjectStringPropertyClassificationValueByKey          @ 00650118  body=76, callers=0
//   GetGameObjectStringPropertyClassificationsCount              @ 006501e0  body=57, callers=0
//   GetGameObjectStringPropertyTag                               @ 0065021c  body=52, callers=0
//   GetGameObjectTLFPositionByHandle                             @ 00646cc4  body=150, callers=0
//   GetGameObjectTLFTransformedPositionLocalByHandle             @ 00646c04  body=192, callers=0
//   GetGameObjectTLFTransformedPositionZByHandle                 @ 00646b4c  body=181, callers=0
//   GetGameObjectTagFloatByHandle                                @ 006576f4  body=38, callers=0
//   GetGameObjectTagPathDataThread                               @ 00653f24  body=34, callers=0
//   GetGameObjectTileInPositionByHandle                          @ 0064edc4  body=44, callers=0
//   GetGameObjectTransformedVirtualDirectionXByHandle            @ 0064c7a8  body=59, callers=0
//   GetGameObjectTransformedVirtualDirectionYByHandle            @ 0064c7e4  body=59, callers=0
//   GetGameObjectTransformedVirtualDirectionZByHandle            @ 0064c820  body=59, callers=0
//   GetGameObjectTransformedVirtualUpXByHandle                   @ 0064c85c  body=59, callers=0
//   GetGameObjectTransformedVirtualUpYByHandle                   @ 0064c898  body=59, callers=0
//   GetGameObjectTransformedVirtualUpZByHandle                   @ 0064c8d4  body=59, callers=0
//   GetGameObjectTurnAngleByHandle                               @ 00647574  body=45, callers=0
//   GetGameObjectUncollideDeltaByHandle                          @ 006526b4  body=73, callers=0
//   GetGameObjectUncollidedStateNameByHandle                     @ 0064d47c  body=51, callers=0
//   GetGameObjectUniqueIdByHandle                                @ 0064eed0  body=34, callers=0
//   GetGameObjectValueByHandle                                   @ 0064ac3c  body=68, callers=0
//   GetGameObjectValueIndByHandle                                @ 0064cef8  body=59, callers=0
//   GetGameObjectValueIndExistedByHandle                         @ 00652ff8  body=47, callers=0
//   GetGameObjectVarsCountByHandle                               @ 0064d570  body=44, callers=0
//   GetGameObjectVectorTransformByHandle                         @ 00646d5c  body=120, callers=0
//   GetGameObjectVirtualUpXByHandle                              @ 00647d10  body=45, callers=0
//   GetGameObjectVirtualUpYByHandle                              @ 00647d40  body=45, callers=0
//   GetGameObjectVirtualUpZByHandle                              @ 00647d70  body=45, callers=0
//   GetGameObjectVisibleByHandle                                 @ 0064d718  body=31, callers=0
//   GetGameObjectWallHandleByHandle                              @ 00655b5c  body=124, callers=0
//   GetGameObjectWantWallCellHandleByHandle                      @ 00655b00  body=40, callers=0
//   GetGameObjectWantWallHandleByHandle                          @ 00655b28  body=51, callers=0
//   IsGameObjectByHandle                                         @ 0060ddec  body=25, callers=0
//   IsGameObjectWithTLF                                          @ 006514b0  body=67, callers=0
//   ResetGameObjectPrevStatesTagByHandle                         @ 0064f170  body=32, callers=0
//   SetGameObjectAbsolutePositionByHandle                        @ 00656eb0  body=73, callers=0
//   SetGameObjectActorIndexByHandle                              @ 006502e0  body=32, callers=0
//   SetGameObjectActorNameByHandle                               @ 00645ca0  body=32, callers=0
//   SetGameObjectAlignmentToFlagmanByHandle                      @ 006511e0  body=39, callers=0
//   SetGameObjectArrowByHandle                                   @ 00649bc4  body=190, callers=0
//   SetGameObjectArrowSpeedFactorByHandle                        @ 0064c388  body=39, callers=0
//   SetGameObjectArrowTargetCoordsAngleByHandle                  @ 0064a448  body=289, callers=0
//   SetGameObjectArrowTargetCoordsAngleExByHandle                @ 0064a570  body=286, callers=0
//   SetGameObjectArrowTargetCoordsByHandle                       @ 0064a214  body=264, callers=0
//   SetGameObjectArrowTargetEpsilonDistanceByHandle              @ 0064a8a8  body=39, callers=0
//   SetGameObjectAutoOffsetByHandle                              @ 0064db68  body=32, callers=0
//   SetGameObjectBoolValueByHandle                               @ 0064ce98  body=46, callers=0
//   SetGameObjectBoolValueIndByHandle                            @ 0064d048  body=46, callers=0
//   SetGameObjectBoundingDataByHandle                            @ 00652064  body=74, callers=0
//   SetGameObjectBoundingModeByHandle                            @ 00651fd8  body=74, callers=0
//   SetGameObjectBoundingSpaceByHandle                           @ 006520f0  body=74, callers=0
//   SetGameObjectColIntMaskOptionsByHandle                       @ 0065558c  body=99, callers=0
//   SetGameObjectColIntMaskTestPriorityOptionByHandle            @ 00655648  body=73, callers=0
//   SetGameObjectColIntMaskTestTypeOptionByHandle                @ 006555fc  body=73, callers=0
//   SetGameObjectCollidedStateNameByHandle                       @ 0064d400  body=32, callers=0
//   SetGameObjectCollidedTagByHandle                             @ 0064edf0  body=33, callers=0
//   SetGameObjectCurrentFrameBlendByHandle                       @ 00656028  body=75, callers=0
//   SetGameObjectCurrentFrameByHandle                            @ 00645d70  body=75, callers=0
//   SetGameObjectCurrentFrameDeltaByHandle                       @ 00656260  body=80, callers=0
//   SetGameObjectCustomBoundingAABBByHandle                      @ 006521d0  body=115, callers=0
//   SetGameObjectCustomBoundingSphereByHandle                    @ 00652468  body=74, callers=0
//   SetGameObjectCustomNameByHandle                              @ 006484dc  body=32, callers=0
//   SetGameObjectDecalHandleByHandle                             @ 00656d64  body=119, callers=0
//   SetGameObjectDeferredFrameBlendByHandle                      @ 00656534  body=39, callers=0
//   SetGameObjectDeferredFramesByHandle                          @ 006565b8  body=57, callers=0
//   SetGameObjectEndFrameBlendByHandle                           @ 006561b4  body=80, callers=0
//   SetGameObjectEndFrameByHandle                                @ 00655fb8  body=75, callers=0
//   SetGameObjectEpsilonAngleByHandle                            @ 00648810  body=36, callers=0
//   SetGameObjectEpsilonDistanceByHandle                         @ 00648758  body=36, callers=0
//   SetGameObjectExecuteStateCollidedGameObjectsByHandle         @ 0064e290  body=230, callers=0
//   SetGameObjectFloatValueByHandle                              @ 0064c2b0  body=57, callers=0
//   SetGameObjectFloatValueIndByHandle                           @ 0064cfe8  body=46, callers=0
//   SetGameObjectFlyByHandle                                     @ 00649ad0  body=44, callers=0
//   SetGameObjectFrameAnimationSynchronizeOptionByHandle         @ 00650288  body=51, callers=0
//   SetGameObjectInLoadStateNameByHandle                         @ 00650340  body=87, callers=0
//   SetGameObjectIntValueByHandle                                @ 0064c238  body=57, callers=0
//   SetGameObjectIntValueIndByHandle                             @ 0064cf70  body=57, callers=0
//   SetGameObjectIntervalFactorByHandle                          @ 00655eac  body=39, callers=0
//   SetGameObjectKeyNameIndByHandle                              @ 0064d0b4  body=46, callers=0
//   SetGameObjectLODActorIndexByHandle                           @ 0064e388  body=32, callers=0
//   SetGameObjectLODActorNameByHandle                            @ 0064bad4  body=32, callers=0
//   SetGameObjectMaterialNameByHandle                            @ 00645fb4  body=53, callers=0
//   SetGameObjectMatrixByHandle                                  @ 0065362c  body=263, callers=0
//   SetGameObjectMaxFrameBlendByHandle                           @ 0065609c  body=39, callers=0
//   SetGameObjectMinFrameBlendByHandle                           @ 006560ec  body=39, callers=0
//   SetGameObjectOffsetYByHandle                                 @ 00648b9c  body=39, callers=0
//   SetGameObjectOrientationByHandle                             @ 00655208  body=62, callers=0
//   SetGameObjectOrignIntervalByHandle                           @ 00656234  body=44, callers=0
//   SetGameObjectPickedByHandle                                  @ 0064ae40  body=201, callers=0
//   SetGameObjectPitchAngleByHandle                              @ 0064747c  body=32, callers=0
//   SetGameObjectPlayableObjectByHandle                          @ 0064aca4  body=32, callers=0
//   SetGameObjectPlayerHandleByHandle                            @ 00655ab8  body=69, callers=0
//   SetGameObjectPlayerNameByHandle                              @ 00648628  body=32, callers=0
//   SetGameObjectPositionByHandle                                @ 00646edc  body=79, callers=0
//   SetGameObjectRollAngleByHandle                               @ 00647524  body=32, callers=0
//   SetGameObjectRotatingTargetCoordsByHandle                    @ 006494d8  body=80, callers=0
//   SetGameObjectRotatingTargetVectorByHandle                    @ 0064939c  body=80, callers=0
//   SetGameObjectRotationDampingByHandle                         @ 00657670  body=46, callers=0
//   SetGameObjectRuleCollidedExecEnByHandle                      @ 0064df80  body=58, callers=0
//   SetGameObjectRuleCollidedExecFrByHandle                      @ 0064df44  body=58, callers=0
//   SetGameObjectRuleCollidedExecNlByHandle                      @ 0064dfbc  body=58, callers=0
//   SetGameObjectRuleUnCollidedExecEnByHandle                    @ 0064e118  body=58, callers=0
//   SetGameObjectRuleUnCollidedExecFrByHandle                    @ 0064e0dc  body=58, callers=0
//   SetGameObjectRuleUnCollidedExecNlByHandle                    @ 0064e154  body=58, callers=0
//   SetGameObjectSTArrowAngleByHandle                            @ 0064cbec  body=32, callers=0
//   SetGameObjectSTArrowAngleLastByteByHandle                    @ 0064cc30  body=32, callers=0
//   SetGameObjectSTOHandleByHandle                               @ 0064cb18  body=69, callers=0
//   SetGameObjectScaleByHandle                                   @ 0064773c  body=41, callers=0
//   SetGameObjectStartFrameBlendByHandle                         @ 0065613c  body=80, callers=0
//   SetGameObjectStartFrameByHandle                              @ 00655f48  body=75, callers=0
//   SetGameObjectTagFloatByHandle                                @ 0065771c  body=33, callers=0
//   SetGameObjectTagPathDataThread                               @ 00653f00  body=33, callers=0
//   SetGameObjectTargetObjectByHandle                            @ 00648c78  body=50, callers=0
//   SetGameObjectTargetRotatingModeByHandle                      @ 00648ce0  body=49, callers=0
//   SetGameObjectTranslationDampingByHandle                      @ 006576a0  body=46, callers=0
//   SetGameObjectTurnAngleByHandle                               @ 006475cc  body=32, callers=0
//   SetGameObjectTurnSpeedByHandle                               @ 006576d0  body=35, callers=0
//   SetGameObjectUncollideDeltaByHandle                          @ 00652700  body=61, callers=0
//   SetGameObjectUncollidedStateNameByHandle                     @ 0064d4b0  body=32, callers=0
//   SetGameObjectValueByHandle                                   @ 0064ac00  body=57, callers=0
//   SetGameObjectValueIndByHandle                                @ 0064cec8  body=46, callers=0
//   SetGameObjectVarsCountByHandle                               @ 0064d5c4  body=43, callers=0
//   SetGameObjectVirtualDirectionByHandle                        @ 00648688  body=60, callers=0
//   SetGameObjectVirtualUpByHandle                               @ 00647df0  body=77, callers=0
//   SetGameObjectVisibleByHandle                                 @ 0064d738  body=32, callers=0
//   SetGameObjectVisualPropertiesByHandle                        @ 00655694  body=493, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      00654b20
// name:      DoGameObjectProcLogic0AnimationReachedCav
// signature: DWS-native: procedure DoGameObjectProcLogic0AnimationReachedCav(const cenumactionfight, cgostack_action, cenummovewalk, cenummoverun: Integer; const continueteststate, dofightdefence2continuestate, dospeedcontrolstate: String)
// body_size: 350
// callers (0): (none)
// callees (8): FUN_0040470c, FUN_00705d38, FUN_00705d48, FUN_007c7eac, FUN_007cee7c, FUN_008638e0, FUN_008642f8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure DoGameObjectProcLogic0AnimationReachedCav(const cenumactionfight,
   cgostack_action, cenummovewalk, cenummoverun: Integer; const continueteststate,
   dofightdefence2continuestate, dospeedcontrolstate: String) */

void __stdcall
DoGameObjectProcLogic0AnimationReachedCav
          (int cenumactionfight,int cgostack_action,int cenummovewalk,int cenummoverun,
          char *continueteststate,char *dofightdefence2continuestate,char *dospeedcontrolstate)

{
  char cVar1;
  int iVar2;
  int iVar3;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    cVar1 = FUN_007c7eac(iVar2);
    if (cVar1 != '\0') {
      iVar3 = *(int *)(iVar2 + 0x170);
      if (iVar3 < 2) {
        FUN_007cee7c(iVar2,~cenumactionfight & *(uint *)(iVar2 + 0x188));
        iVar2 = GetDMScriptRoot();
        iVar2 = FUN_008642f8(*(undefined4 *)(iVar2 + 0x50),cgostack_action);
        if ((cenummovewalk <= iVar2) && (iVar2 <= cenummoverun)) {
          iVar2 = GetDMScriptRoot();
          FUN_008638e0(*(undefined4 *)(iVar2 + 0x50),dospeedcontrolstate);
        }
      }
      else {
        FUN_007cee7c(iVar2,~cenumactionfight & *(uint *)(iVar2 + 0x188));
        if (iVar3 == 2) {
          iVar3 = *(int *)(iVar2 + 0xb0);
          cVar1 = FUN_0040470c(iVar3,&PTR_FUN_007c31ac);
          if (cVar1 == '\0') {
            iVar3 = 0;
          }
          if ((iVar3 == 0) || (cVar1 = FUN_007c7eac(iVar3), cVar1 == '\0')) {
            iVar3 = GetDMScriptRoot();
            FUN_008638e0(*(undefined4 *)(iVar3 + 0x50),continueteststate);
          }
        }
        else if (iVar3 == 3) {
          iVar3 = GetDMScriptRoot();
          FUN_008638e0(*(undefined4 *)(iVar3 + 0x50),continueteststate);
        }
        else if (iVar3 == 4) {
          iVar3 = *(int *)(iVar2 + 0xb0);
          cVar1 = FUN_0040470c(iVar3,&PTR_FUN_007c31ac);
          if (cVar1 == '\0') {
            iVar3 = 0;
          }
          if ((iVar3 == 0) || (cVar1 = FUN_007c7eac(iVar3), cVar1 == '\0')) {
            iVar3 = GetDMScriptRoot();
            FUN_008638e0(*(undefined4 *)(iVar3 + 0x50),continueteststate);
          }
          else {
            iVar3 = GetDMScriptRoot();
            FUN_008638e0(*(undefined4 *)(iVar3 + 0x50),dofightdefence2continuestate);
          }
        }
        if ((*(byte *)(*(int *)(iVar2 + 0xd4) + 4) & 2) != 0) {
          *(byte *)(*(int *)(iVar2 + 0xd4) + 4) = *(byte *)(*(int *)(iVar2 + 0xd4) + 4) & 0xfd;
        }
      }
    }
  }
  return;
}


// ====================================================================== //
// addr:      00654c84
// name:      DoGameObjectProcLogic0AnimationReachedCavArch
// signature: DWS-native: procedure DoGameObjectProcLogic0AnimationReachedCavArch(const cenumactionfight, cgostack_action, cgostack_wpnstate, cenummovewalk, cenummoverun: Integer; const continuetest, dofightdefence2continue, dospeedcontrol, firecontinue: String)
// body_size: 386
// callers (0): (none)
// callees (8): FUN_0040470c, FUN_00705d38, FUN_00705d48, FUN_007c7eac, FUN_007cee7c, FUN_008638e0, FUN_008642f8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure DoGameObjectProcLogic0AnimationReachedCavArch(const cenumactionfight,
   cgostack_action, cgostack_wpnstate, cenummovewalk, cenummoverun: Integer; const continuetest,
   dofightdefence2continue, dospeedcontrol, firecontinue: String) */

void __stdcall
DoGameObjectProcLogic0AnimationReachedCavArch
          (int cenumactionfight,int cgostack_action,int cgostack_wpnstate,int cenummovewalk,
          int cenummoverun,char *continuetest,char *dofightdefence2continue,char *dospeedcontrol,
          char *firecontinue)

{
  char cVar1;
  int iVar2;
  int iVar3;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    cVar1 = FUN_007c7eac(iVar2);
    if (cVar1 != '\0') {
      iVar3 = *(int *)(iVar2 + 0x170);
      if (iVar3 < 2) {
        FUN_007cee7c(iVar2,~cenumactionfight & *(uint *)(iVar2 + 0x188));
        iVar2 = GetDMScriptRoot();
        iVar2 = FUN_008642f8(*(undefined4 *)(iVar2 + 0x50),cgostack_action);
        if ((cenummovewalk <= iVar2) && (iVar2 <= cenummoverun)) {
          iVar2 = GetDMScriptRoot();
          FUN_008638e0(*(undefined4 *)(iVar2 + 0x50),dospeedcontrol);
        }
        iVar2 = GetDMScriptRoot();
        iVar2 = FUN_008642f8(*(undefined4 *)(iVar2 + 0x50),cgostack_wpnstate);
        if (iVar2 != 0) {
          iVar2 = GetDMScriptRoot();
          FUN_008638e0(*(undefined4 *)(iVar2 + 0x50),firecontinue);
        }
      }
      else {
        FUN_007cee7c(iVar2,~cenumactionfight & *(uint *)(iVar2 + 0x188));
        if (iVar3 == 2) {
          iVar3 = *(int *)(iVar2 + 0xb0);
          cVar1 = FUN_0040470c(iVar3,&PTR_FUN_007c31ac);
          if (cVar1 == '\0') {
            iVar3 = 0;
          }
          if ((iVar3 == 0) || (cVar1 = FUN_007c7eac(iVar3), cVar1 == '\0')) {
            iVar3 = GetDMScriptRoot();
            FUN_008638e0(*(undefined4 *)(iVar3 + 0x50),continuetest);
          }
        }
        else if (iVar3 == 3) {
          iVar3 = GetDMScriptRoot();
          FUN_008638e0(*(undefined4 *)(iVar3 + 0x50),continuetest);
        }
        else if (iVar3 == 4) {
          iVar3 = *(int *)(iVar2 + 0xb0);
          cVar1 = FUN_0040470c(iVar3,&PTR_FUN_007c31ac);
          if (cVar1 == '\0') {
            iVar3 = 0;
          }
          if ((iVar3 == 0) || (cVar1 = FUN_007c7eac(iVar3), cVar1 == '\0')) {
            iVar3 = GetDMScriptRoot();
            FUN_008638e0(*(undefined4 *)(iVar3 + 0x50),continuetest);
          }
          else {
            iVar3 = GetDMScriptRoot();
            FUN_008638e0(*(undefined4 *)(iVar3 + 0x50),dofightdefence2continue);
          }
        }
        if ((*(byte *)(*(int *)(iVar2 + 0xd4) + 4) & 2) != 0) {
          *(byte *)(*(int *)(iVar2 + 0xd4) + 4) = *(byte *)(*(int *)(iVar2 + 0xd4) + 4) & 0xfd;
        }
      }
    }
  }
  return;
}


// ====================================================================== //
// addr:      00654854
// name:      DoGameObjectProcLogic0AnimationReachedInf
// signature: DWS-native: procedure DoGameObjectProcLogic0AnimationReachedInf(const cenumactionfight, cenumactionresurrect: Integer; const continueteststate, dofightdefence2continuestate, resurrectstate: String)
// body_size: 317
// callers (0): (none)
// callees (7): FUN_0040470c, FUN_00705d38, FUN_00705d48, FUN_007c7eac, FUN_007cee7c, FUN_008638e0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure DoGameObjectProcLogic0AnimationReachedInf(const cenumactionfight,
   cenumactionresurrect: Integer; const continueteststate, dofightdefence2continuestate,
   resurrectstate: String) */

void __stdcall
DoGameObjectProcLogic0AnimationReachedInf
          (int cenumactionfight,int cenumactionresurrect,char *continueteststate,
          char *dofightdefence2continuestate,char *resurrectstate)

{
  uint uVar1;
  char cVar2;
  int iVar3;
  int iVar4;
  
  GetDMScriptRoot();
  cVar2 = FUN_00705d48();
  if (cVar2 != '\0') {
    GetDMScriptRoot();
    iVar3 = FUN_00705d38();
    uVar1 = *(uint *)(iVar3 + 0x188);
    cVar2 = FUN_007c7eac(iVar3);
    if (cVar2 == '\0') {
      if ((cenumactionresurrect & uVar1) != 0) {
        iVar3 = GetDMScriptRoot();
        FUN_008638e0(*(undefined4 *)(iVar3 + 0x50),resurrectstate);
      }
    }
    else {
      iVar4 = *(int *)(iVar3 + 0x170);
      if (1 < iVar4) {
        FUN_007cee7c(iVar3,~cenumactionfight & uVar1);
        if (iVar4 == 2) {
          iVar4 = *(int *)(iVar3 + 0xb0);
          cVar2 = FUN_0040470c(iVar4,&PTR_FUN_007c31ac);
          if (cVar2 == '\0') {
            iVar4 = 0;
          }
          if ((iVar4 == 0) || (cVar2 = FUN_007c7eac(iVar4), cVar2 == '\0')) {
            iVar4 = GetDMScriptRoot();
            FUN_008638e0(*(undefined4 *)(iVar4 + 0x50),continueteststate);
          }
        }
        else if (iVar4 == 3) {
          iVar4 = GetDMScriptRoot();
          FUN_008638e0(*(undefined4 *)(iVar4 + 0x50),continueteststate);
        }
        else if (iVar4 == 4) {
          iVar4 = *(int *)(iVar3 + 0xb0);
          cVar2 = FUN_0040470c(iVar4,&PTR_FUN_007c31ac);
          if (cVar2 == '\0') {
            iVar4 = 0;
          }
          if ((iVar4 == 0) || (cVar2 = FUN_007c7eac(iVar4), cVar2 == '\0')) {
            iVar4 = GetDMScriptRoot();
            FUN_008638e0(*(undefined4 *)(iVar4 + 0x50),continueteststate);
          }
          else {
            iVar4 = GetDMScriptRoot();
            FUN_008638e0(*(undefined4 *)(iVar4 + 0x50),dofightdefence2continuestate);
          }
        }
        if ((*(byte *)(*(int *)(iVar3 + 0xd4) + 4) & 2) != 0) {
          *(byte *)(*(int *)(iVar3 + 0xd4) + 4) = *(byte *)(*(int *)(iVar3 + 0xd4) + 4) & 0xfd;
        }
      }
    }
  }
  return;
}


// ====================================================================== //
// addr:      00654998
// name:      DoGameObjectProcLogic0AnimationReachedInfArch
// signature: DWS-native: procedure DoGameObjectProcLogic0AnimationReachedInfArch(const cenumactionfight, cenumactionresurrect, cgostack_wpnstate: Integer; const continueteststate, dofightdefence2continuestate, resurrectstate, firecontinuestate: String)
// body_size: 387
// callers (0): (none)
// callees (8): FUN_0040470c, FUN_00705d38, FUN_00705d48, FUN_007c7eac, FUN_007cee7c, FUN_008638e0, FUN_008642f8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure DoGameObjectProcLogic0AnimationReachedInfArch(const cenumactionfight,
   cenumactionresurrect, cgostack_wpnstate: Integer; const continueteststate,
   dofightdefence2continuestate, resurrectstate, firecontinuestate: String) */

void __stdcall
DoGameObjectProcLogic0AnimationReachedInfArch
          (int cenumactionfight,int cenumactionresurrect,int cgostack_wpnstate,
          char *continueteststate,char *dofightdefence2continuestate,char *resurrectstate,
          char *firecontinuestate)

{
  uint uVar1;
  char cVar2;
  int iVar3;
  int iVar4;
  
  GetDMScriptRoot();
  cVar2 = FUN_00705d48();
  if (cVar2 != '\0') {
    GetDMScriptRoot();
    iVar3 = FUN_00705d38();
    uVar1 = *(uint *)(iVar3 + 0x188);
    cVar2 = FUN_007c7eac(iVar3);
    if (cVar2 == '\0') {
      if ((cenumactionresurrect & uVar1) != 0) {
        iVar3 = GetDMScriptRoot();
        FUN_008638e0(*(undefined4 *)(iVar3 + 0x50),resurrectstate);
      }
    }
    else {
      iVar4 = *(int *)(iVar3 + 0x170);
      if (iVar4 < 2) {
        iVar4 = GetDMScriptRoot();
        iVar4 = FUN_008642f8(*(undefined4 *)(iVar4 + 0x50),cgostack_wpnstate);
        if (iVar4 != 0) {
          iVar4 = GetDMScriptRoot();
          FUN_008638e0(*(undefined4 *)(iVar4 + 0x50),firecontinuestate);
          if ((*(byte *)(*(int *)(iVar3 + 0xd4) + 4) & 2) != 0) {
            *(byte *)(*(int *)(iVar3 + 0xd4) + 4) = *(byte *)(*(int *)(iVar3 + 0xd4) + 4) & 0xfd;
          }
        }
      }
      else {
        FUN_007cee7c(iVar3,~cenumactionfight & uVar1);
        if (iVar4 == 2) {
          iVar4 = *(int *)(iVar3 + 0xb0);
          cVar2 = FUN_0040470c(iVar4,&PTR_FUN_007c31ac);
          if (cVar2 == '\0') {
            iVar4 = 0;
          }
          if ((iVar4 == 0) || (cVar2 = FUN_007c7eac(iVar4), cVar2 == '\0')) {
            iVar4 = GetDMScriptRoot();
            FUN_008638e0(*(undefined4 *)(iVar4 + 0x50),continueteststate);
          }
        }
        else if (iVar4 == 3) {
          iVar4 = GetDMScriptRoot();
          FUN_008638e0(*(undefined4 *)(iVar4 + 0x50),continueteststate);
        }
        else if (iVar4 == 4) {
          iVar4 = *(int *)(iVar3 + 0xb0);
          cVar2 = FUN_0040470c(iVar4,&PTR_FUN_007c31ac);
          if (cVar2 == '\0') {
            iVar4 = 0;
          }
          if ((iVar4 == 0) || (cVar2 = FUN_007c7eac(iVar4), cVar2 == '\0')) {
            iVar4 = GetDMScriptRoot();
            FUN_008638e0(*(undefined4 *)(iVar4 + 0x50),continueteststate);
          }
          else {
            iVar4 = GetDMScriptRoot();
            FUN_008638e0(*(undefined4 *)(iVar4 + 0x50),dofightdefence2continuestate);
          }
        }
        if ((*(byte *)(*(int *)(iVar3 + 0xd4) + 4) & 2) != 0) {
          *(byte *)(*(int *)(iVar3 + 0xd4) + 4) = *(byte *)(*(int *)(iVar3 + 0xd4) + 4) & 0xfd;
        }
      }
    }
  }
  return;
}


// ====================================================================== //
// addr:      006b37c8
// name:      FindGameObjectByUniqId
// signature: DWS-native: function FindGameObjectByUniqId(const id: Integer): Integer
// body_size: 26
// callers (0): (none)
// callees (2): FUN_0078fa24, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function FindGameObjectByUniqId(const id: Integer): Integer */

int __stdcall FindGameObjectByUniqId(int id)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_0078fa24(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x60),id);
  return iVar1;
}


// ====================================================================== //
// addr:      006500a8
// name:      GameObjectAbsoluteToLocalByHandle
// signature: DWS-native: procedure GameObjectAbsoluteToLocalByHandle(gohandle: Integer; var x, y, z: Float)
// body_size: 110
// callers (0): (none)
// callees (3): FUN_004ca4f8, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectAbsoluteToLocalByHandle(gohandle: Integer; var x, y, z: Float) */

void __stdcall GameObjectAbsoluteToLocalByHandle(int gohandle,float *x,float y,float z)

{
  undefined4 uVar1;
  int iVar2;
  float local_1c;
  undefined4 local_18;
  undefined4 local_14;
  float local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    local_10 = *x;
    local_c = *(undefined4 *)y;
    local_8 = *(undefined4 *)z;
    FUN_004ca4f8(iVar2,&local_10,&local_1c);
    *x = local_1c;
    *(undefined4 *)y = local_18;
    *(undefined4 *)z = local_14;
  }
  return;
}


// ====================================================================== //
// addr:      0065335c
// name:      GameObjectAddNewChild
// signature: DWS-native: function GameObjectAddNewChild(const gohandle: integer; const racename: string; const basename: string): Integer
// body_size: 49
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007c52e4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GameObjectAddNewChild(const gohandle: integer; const racename: string; const
   basename: string): Integer */

int __stdcall GameObjectAddNewChild(int gohandle,char *racename,char *basename)

{
  undefined4 uVar1;
  int iVar2;
  int unaff_EBX;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if ((iVar2 != 0) && (unaff_EBX = FUN_007c52e4(iVar2,basename,racename), unaff_EBX == 0)) {
    unaff_EBX = 0;
  }
  return unaff_EBX;
}


// ====================================================================== //
// addr:      0064857c
// name:      GameObjectByIndexSwitchToState
// signature: DWS-native: procedure GameObjectByIndexSwitchToState(const playername: String; index: Integer; const statename: String)
// body_size: 119
// callers (0): (none)
// callees (7): FUN_00405400, FUN_00405498, FUN_0078e3e8, FUN_0078f90c, FUN_007ca2fc, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: procedure GameObjectByIndexSwitchToState(const playername: String; index: Integer;
   const statename: String) */

void __stdcall GameObjectByIndexSwitchToState(char *playername,int index,char *statename)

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
  puStack_14 = &LAB_006485f3;
  uStack_18 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_18;
  FUN_00405498(&local_8,statename);
  GetDMScriptRoot();
  iVar2 = GetPlayersCollection();
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    GetDMScriptRoot();
    uVar3 = GetPlayersCollection();
    iVar2 = FUN_0078f90c(uVar3,playername);
  }
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_0078e3e8(iVar2,index);
  }
  if (iVar2 != 0) {
    FUN_007ca2fc(iVar2,local_8);
  }
  puVar1 = puStack_10;
  *in_FS_OFFSET = uStack_18;
  puStack_10 = &LAB_006485fa;
  puStack_14 = (undefined1 *)0x6485f2;
  FUN_00405400(&local_8,uStack_18,puVar1);
  return;
}


// ====================================================================== //
// addr:      00653d18
// name:      GameObjectCalcPathAdvByHandle
// signature: DWS-native: function GameObjectCalcPathAdvByHandle(const gohandle: Integer; const endx, endz: Float; const usethread, useclear: Boolean; const curind, skipcount, maxwavedepth: Integer; const onthreadstate: String; const calcasap: Boolean): Integer
// body_size: 178
// callers (0): (none)
// callees (7): FUN_004a2188, FUN_004a21b4, FUN_00706090, FUN_007cfafc, FUN_007d7524, FUN_00890d28, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GameObjectCalcPathAdvByHandle(const gohandle: Integer; const endx, endz:
   Float; const usethread, useclear: Boolean; const curind, skipcount, maxwavedepth: Integer; const
   onthreadstate: String; const calcasap: Boolean): Integer */

int __stdcall
GameObjectCalcPathAdvByHandle
          (int gohandle,float endx,float endz,bool usethread,bool useclear,int curind,int skipcount,
          int maxwavedepth,char *onthreadstate,bool calcasap)

{
  undefined4 uVar1;
  int iVar2;
  uint uVar3;
  int iVar4;
  undefined1 *puVar5;
  undefined1 local_28 [12];
  undefined1 local_1c [12];
  undefined1 local_10 [12];
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    FUN_00890d28(*(undefined4 *)(iVar2 + 0x44),local_28);
    FUN_004a21b4(local_10,local_28);
    FUN_004a2188(local_1c);
    if (usethread) {
      puVar5 = local_1c;
      uVar1 = CONCAT31((int3)((uint)puVar5 >> 8),useclear);
      uVar3 = (uint)calcasap;
      iVar4 = GetDMScriptRoot();
      FUN_007d7524(*(undefined4 *)(*(int *)(*(int *)(iVar4 + 0x4c) + 0x5c) + 4),
                   *(undefined4 *)(iVar2 + 0xd0),local_10,uVar3,onthreadstate,maxwavedepth,skipcount
                   ,curind,uVar1,puVar5);
      iVar2 = *(int *)(iVar2 + 0x1a4);
    }
    else {
      iVar2 = FUN_007cfafc(iVar2,local_10,local_1c,maxwavedepth,skipcount,curind,useclear);
    }
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00653dcc
// name:      GameObjectCalcPathByHandle
// signature: DWS-native: function GameObjectCalcPathByHandle(const gohandle: Integer; const endx, endz: Float; usethread, useclear: Boolean): Integer
// body_size: 156
// callers (0): (none)
// callees (7): FUN_004a2188, FUN_004a21b4, FUN_00706090, FUN_007cfafc, FUN_007d7524, FUN_00890d28, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GameObjectCalcPathByHandle(const gohandle: Integer; const endx, endz: Float;
   usethread, useclear: Boolean): Integer */

int __stdcall
GameObjectCalcPathByHandle(int gohandle,float endx,float endz,bool usethread,bool useclear)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  undefined4 uVar4;
  undefined4 uVar5;
  undefined4 uVar6;
  undefined4 uVar7;
  undefined4 uVar8;
  undefined1 *puVar9;
  undefined1 local_28 [12];
  undefined1 local_1c [12];
  undefined1 local_10 [12];
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    FUN_00890d28(*(undefined4 *)(iVar2 + 0x44),local_28);
    FUN_004a21b4(local_10,local_28);
    FUN_004a2188(local_1c);
    if (usethread) {
      puVar9 = local_1c;
      uVar8 = 1;
      uVar7 = 0;
      uVar6 = 0;
      uVar5 = 0x3c;
      uVar4 = 0;
      uVar1 = 0;
      iVar3 = GetDMScriptRoot();
      FUN_007d7524(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x5c) + 4),
                   *(undefined4 *)(iVar2 + 0xd0),local_10,uVar1,uVar4,uVar5,uVar6,uVar7,uVar8,puVar9
                  );
      iVar2 = *(int *)(iVar2 + 0x1a4);
    }
    else {
      iVar2 = FUN_007cfafc(iVar2,local_10,local_1c,0x3c,0,0,useclear);
    }
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00653e68
// name:      GameObjectCalcPathExtByHandle
// signature: DWS-native: function GameObjectCalcPathExtByHandle(const gohandle: Integer; const startx, startz, endx, endz: Float; usethread, useclear: Boolean): Integer
// body_size: 150
// callers (0): (none)
// callees (5): FUN_004a2188, FUN_00706090, FUN_007cfafc, FUN_007d7524, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GameObjectCalcPathExtByHandle(const gohandle: Integer; const startx, startz,
   endx, endz: Float; usethread, useclear: Boolean): Integer */

int __stdcall
GameObjectCalcPathExtByHandle
          (int gohandle,float startx,float startz,float endx,float endz,bool usethread,bool useclear
          )

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  undefined4 uVar4;
  undefined4 uVar5;
  undefined4 uVar6;
  undefined4 uVar7;
  undefined4 uVar8;
  undefined1 *puVar9;
  undefined1 local_1c [12];
  undefined1 local_10 [12];
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    FUN_004a2188(local_10);
    FUN_004a2188(local_1c);
    if (usethread) {
      puVar9 = local_1c;
      uVar8 = 1;
      uVar7 = 0;
      uVar6 = 0;
      uVar5 = 0x3c;
      uVar4 = 0;
      uVar1 = 0;
      iVar3 = GetDMScriptRoot();
      FUN_007d7524(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x5c) + 4),
                   *(undefined4 *)(iVar2 + 0xd0),local_10,uVar1,uVar4,uVar5,uVar6,uVar7,uVar8,puVar9
                  );
      iVar2 = *(int *)(iVar2 + 0x1a4);
    }
    else {
      iVar2 = FUN_007cfafc(iVar2,local_10,local_1c,0x3c,0,0,useclear);
    }
  }
  return iVar2;
}


// ====================================================================== //
// addr:      0064abc0
// name:      GameObjectCancelDelayExecuteStateByHandle
// signature: DWS-native: procedure GameObjectCancelDelayExecuteStateByHandle(gohandle: Integer)
// body_size: 29
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007ca4c0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectCancelDelayExecuteStateByHandle(gohandle: Integer) */

void __stdcall GameObjectCancelDelayExecuteStateByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_007ca4c0();
  }
  return;
}


// ====================================================================== //
// addr:      00657114
// name:      GameObjectChangeUniqIdByHandle
// signature: DWS-native: procedure GameObjectChangeUniqIdByHandle(const gohnd, newid: Integer)
// body_size: 51
// callers (0): (none)
// callees (4): FUN_00706090, FUN_00710238, FUN_00828694, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectChangeUniqIdByHandle(const gohnd, newid: Integer) */

void __stdcall GameObjectChangeUniqIdByHandle(int gohnd,int newid)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if (iVar2 != 0) {
    iVar3 = GetDMScriptRoot();
    uVar1 = FUN_00710238(*(undefined4 *)(iVar3 + 0x4c));
    FUN_00828694(uVar1,iVar2,newid);
  }
  return;
}


// ====================================================================== //
// addr:      006553c0
// name:      GameObjectCheckLine
// signature: DWS-native: function GameObjectCheckLine(gohandle: Integer; lsx, lsz, lex, lez: Float; var resx: Float; var resz: Float): Integer
// body_size: 142
// callers (0): (none)
// callees (4): FUN_004a2144, FUN_00706090, FUN_0084bc8c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GameObjectCheckLine(gohandle: Integer; lsx, lsz, lex, lez: Float; var resx:
   Float; var resz: Float): Integer */

int __stdcall
GameObjectCheckLine(int gohandle,float lsx,float lsz,float lex,float lez,float *resx,float *resz)

{
  undefined4 uVar1;
  int iVar2;
  uint uVar3;
  float *pfVar4;
  undefined1 local_28 [12];
  undefined1 local_1c [12];
  float local_10;
  undefined4 local_c;
  float local_8;
  
  local_10 = *(float *)PTR_DAT_008fc308;
  local_c = *(undefined4 *)(PTR_DAT_008fc308 + 4);
  local_8 = *(float *)(PTR_DAT_008fc308 + 8);
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if ((iVar2 == 0) || (*(int *)(iVar2 + 0xd0) == 0)) {
    uVar3 = 0;
  }
  else {
    pfVar4 = &local_10;
    FUN_004a2144(local_1c);
    FUN_004a2144(local_28);
    uVar3 = FUN_0084bc8c(*(undefined4 *)(iVar2 + 0xd0),local_28,local_1c,pfVar4);
    uVar3 = uVar3 & 0x7f;
  }
  *resx = local_10;
  *resz = local_8;
  return uVar3;
}


// ====================================================================== //
// addr:      00651230
// name:      GameObjectChildToParent
// signature: DWS-native: procedure GameObjectChildToParent(const gohandle: Integer)
// body_size: 318
// callers (0): (none)
// callees (13): FUN_0040470c, FUN_004056c0, FUN_004c9df0, FUN_00706090, FUN_007101ec, FUN_0078ec30, FUN_007c32ec, FUN_007c3328, ... +5 more
// ====================================================================== //


/* DWS-native: procedure GameObjectChildToParent(const gohandle: Integer) */

void __stdcall GameObjectChildToParent(int gohandle)

{
  char cVar1;
  undefined4 uVar2;
  int *piVar3;
  int iVar4;
  undefined4 *puVar5;
  undefined4 *puVar6;
  undefined4 *puVar7;
  undefined4 *puVar8;
  byte bVar9;
  
  bVar9 = 0;
  uVar2 = GetDMScriptRoot();
  piVar3 = (int *)FUN_00706090(uVar2,gohandle);
  if (piVar3 != (int *)0x0) {
    FUN_007ced58(piVar3);
    puVar7 = (undefined4 *)(piVar3[0x11] + 0x20 + (uint)bVar9 * -8);
    puVar5 = (undefined4 *)(*(int *)(piVar3[0x16] + 0x44) + 0x20 + (uint)bVar9 * -8);
    *(undefined4 *)(piVar3[0x11] + 0x1c) = *(undefined4 *)(*(int *)(piVar3[0x16] + 0x44) + 0x1c);
    puVar8 = puVar7 + (uint)bVar9 * -2 + 1;
    puVar6 = puVar5 + (uint)bVar9 * -2 + 1;
    *puVar7 = *puVar5;
    *puVar8 = *puVar6;
    puVar8[(uint)bVar9 * -2 + 1] = puVar6[(uint)bVar9 * -2 + 1];
    puVar7 = (undefined4 *)(piVar3[0x12] + 0x20 + (uint)bVar9 * -8);
    puVar5 = (undefined4 *)(*(int *)(piVar3[0x16] + 0x48) + 0x20 + (uint)bVar9 * -8);
    *(undefined4 *)(piVar3[0x12] + 0x1c) = *(undefined4 *)(*(int *)(piVar3[0x16] + 0x48) + 0x1c);
    puVar8 = puVar7 + (uint)bVar9 * -2 + 1;
    puVar6 = puVar5 + (uint)bVar9 * -2 + 1;
    *puVar7 = *puVar5;
    *puVar8 = *puVar6;
    puVar8[(uint)bVar9 * -2 + 1] = puVar6[(uint)bVar9 * -2 + 1];
    puVar7 = (undefined4 *)(piVar3[0x13] + 0x20 + (uint)bVar9 * -8);
    puVar5 = (undefined4 *)(*(int *)(piVar3[0x16] + 0x4c) + 0x20 + (uint)bVar9 * -8);
    *(undefined4 *)(piVar3[0x13] + 0x1c) = *(undefined4 *)(*(int *)(piVar3[0x16] + 0x4c) + 0x1c);
    puVar8 = puVar7 + (uint)bVar9 * -2 + 1;
    puVar6 = puVar5 + (uint)bVar9 * -2 + 1;
    *puVar7 = *puVar5;
    *puVar8 = *puVar6;
    puVar8[(uint)bVar9 * -2 + 1] = puVar6[(uint)bVar9 * -2 + 1];
    puVar7 = (undefined4 *)(piVar3[0x14] + 0x20 + (uint)bVar9 * -8);
    puVar5 = (undefined4 *)(*(int *)(piVar3[0x16] + 0x50) + 0x20 + (uint)bVar9 * -8);
    *(undefined4 *)(piVar3[0x14] + 0x1c) = *(undefined4 *)(*(int *)(piVar3[0x16] + 0x50) + 0x1c);
    puVar8 = puVar7 + (uint)bVar9 * -2 + 1;
    puVar6 = puVar5 + (uint)bVar9 * -2 + 1;
    *puVar7 = *puVar5;
    *puVar8 = *puVar6;
    puVar8[(uint)bVar9 * -2 + 1] = puVar6[(uint)bVar9 * -2 + 1];
    FUN_004c9df0(piVar3,0);
    iVar4 = GetDMScriptRoot();
    iVar4 = FUN_007101ec(*(undefined4 *)(iVar4 + 0x4c));
    (**(code **)(*piVar3 + 0x84))(piVar3,*(undefined4 *)(*(int *)(iVar4 + 0x34) + 0xb0));
    *(undefined1 *)(piVar3 + 0x28) = 1;
    *(undefined1 *)(piVar3 + 0x43) = 1;
    (**(code **)(*piVar3 + 0xa4))(piVar3,piVar3[0x11]);
    cVar1 = FUN_007c3328(piVar3);
    if (cVar1 != '\0') {
      iVar4 = FUN_007c32ec(piVar3);
      if (iVar4 != 0) {
        FUN_007c32ec(piVar3);
        FUN_00863a64();
      }
      iVar4 = FUN_004056c0(*(undefined4 *)(*(int *)(piVar3[0x32] + 0x28) + 0x14));
      if (0 < iVar4) {
        FUN_007ca310(piVar3,*(undefined4 *)(*(int *)(piVar3[0x32] + 0x28) + 0x14));
      }
    }
    if (piVar3[0x2a] != 0) {
      FUN_0078ec30(piVar3[0x2a],piVar3);
    }
    FUN_007ced34(piVar3);
    iVar4 = piVar3[0x26];
    cVar1 = FUN_0040470c(iVar4,&DAT_0081eca4);
    if (cVar1 != '\0') {
      *(int **)(iVar4 + 0x6c) = piVar3;
      *(code **)(iVar4 + 0x68) = FUN_007cef24;
    }
  }
  return;
}


// ====================================================================== //
// addr:      0064a9a0
// name:      GameObjectClearVariablesByHandle
// signature: DWS-native: procedure GameObjectClearVariablesByHandle(gohandle: Integer)
// body_size: 43
// callers (0): (none)
// callees (4): FUN_00706090, FUN_007c32ec, FUN_00865314, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectClearVariablesByHandle(gohandle: Integer) */

void __stdcall GameObjectClearVariablesByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    iVar2 = FUN_007c32ec(iVar2);
    FUN_00865314(*(undefined4 *)(iVar2 + 0x18));
  }
  return;
}


// ====================================================================== //
// addr:      00655c38
// name:      GameObjectCreateProgressStateMachineBehaviour
// signature: DWS-native: function GameObjectCreateProgressStateMachineBehaviour(const gohandle: Integer; const filescript, statename: String; const static, enabled: Boolean; const interval: Integer): Integer
// body_size: 229
// callers (0): (none)
// callees (12): FUN_0040470c, FUN_004c49a8, FUN_004cc3e4, FUN_0056a838, FUN_00618c1c, FUN_00618c34, FUN_00618ca8, FUN_00618d38, ... +4 more
// ====================================================================== //


/* DWS-native: function GameObjectCreateProgressStateMachineBehaviour(const gohandle: Integer; const
   filescript, statename: String; const static, enabled: Boolean; const interval: Integer): Integer
    */

int __stdcall
GameObjectCreateProgressStateMachineBehaviour
          (int gohandle,char *filescript,char *statename,bool static,bool enabled,int interval)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  int unaff_EBX;
  int iVar5;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 != 0) {
    unaff_EBX = 0;
    iVar4 = FUN_004cc3e4(iVar3);
    iVar5 = *(int *)(iVar4 + 0xc) + -1;
    if (-1 < iVar5) {
      do {
        uVar2 = FUN_004c49a8(iVar4,iVar5);
        cVar1 = FUN_0040470c(uVar2,&PTR_FUN_00612210);
        if (cVar1 != '\0') {
          unaff_EBX = FUN_004c49a8(iVar4,iVar5);
          break;
        }
        iVar5 = iVar5 + -1;
      } while (iVar5 != -1);
    }
    if (unaff_EBX == 0) {
      uVar2 = FUN_004cc3e4(iVar3);
      unaff_EBX = FUN_00618d38(&PTR_FUN_00612210,1,uVar2);
      if ((filescript == (char *)0x0) && (iVar4 = FUN_007c32ec(iVar3), iVar4 != 0)) {
        uVar2 = FUN_007c32ec(iVar3);
      }
      else {
        uVar2 = FUN_007d0280(iVar3);
        uVar2 = FUN_0056a838(uVar2,filescript);
      }
      if (static) {
        FUN_00618c1c(unaff_EBX,uVar2);
      }
      else {
        FUN_00618c34(unaff_EBX,uVar2);
      }
      FUN_00618ca8(unaff_EBX,statename);
      *(int *)(unaff_EBX + 0x14) = interval;
      *(bool *)(unaff_EBX + 0x1d) = enabled;
    }
  }
  return unaff_EBX;
}


// ====================================================================== //
// addr:      00653548
// name:      GameObjectCreateTLFAnimationBehaviour
// signature: DWS-native: function GameObjectCreateTLFAnimationBehaviour(const gohandle, gobehhandle, gotlfhandle: Integer): Integer
// body_size: 228
// callers (0): (none)
// callees (7): FUN_0040470c, FUN_004c49a8, FUN_004cc3e4, FUN_00622194, FUN_00622338, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GameObjectCreateTLFAnimationBehaviour(const gohandle, gobehhandle,
   gotlfhandle: Integer): Integer */

int __stdcall GameObjectCreateTLFAnimationBehaviour(int gohandle,int gobehhandle,int gotlfhandle)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int unaff_EBX;
  int iVar8;
  int local_10;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  uVar2 = GetDMScriptRoot();
  iVar4 = FUN_00706090(uVar2,gobehhandle);
  uVar2 = GetDMScriptRoot();
  iVar5 = FUN_00706090(uVar2,gotlfhandle);
  if (((iVar3 != 0) && (iVar4 != 0)) && (iVar5 != 0)) {
    local_10 = 0;
    iVar6 = FUN_004cc3e4(iVar3);
    iVar8 = *(int *)(iVar6 + 0xc) + -1;
    if (-1 < iVar8) {
      do {
        uVar2 = FUN_004c49a8(iVar6,iVar8);
        cVar1 = FUN_0040470c(uVar2,&PTR_FUN_00612d94);
        if (cVar1 != '\0') {
          iVar7 = FUN_004c49a8(iVar6,iVar8);
          if (iVar5 == *(int *)(iVar7 + 0x14)) {
            local_10 = FUN_004c49a8(iVar6,iVar8);
            break;
          }
        }
        iVar8 = iVar8 + -1;
      } while (iVar8 != -1);
    }
    if (local_10 == 0) {
      uVar2 = FUN_004cc3e4(iVar3);
      local_10 = FUN_00622338(&PTR_FUN_00612d94,1,uVar2);
      *(int *)(local_10 + 0x14) = iVar5;
    }
    FUN_00622194(local_10,iVar4);
    unaff_EBX = local_10;
  }
  return unaff_EBX;
}


// ====================================================================== //
// addr:      00653390
// name:      GameObjectCreateTLFAnimationChildrenBehaviour
// signature: DWS-native: function GameObjectCreateTLFAnimationChildrenBehaviour(const gohandle, gobehhandle, gotlfhandle: Integer): Integer
// body_size: 228
// callers (0): (none)
// callees (7): FUN_0040470c, FUN_004c49a8, FUN_004cc3e4, FUN_0062504c, FUN_006251f0, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GameObjectCreateTLFAnimationChildrenBehaviour(const gohandle, gobehhandle,
   gotlfhandle: Integer): Integer */

int __stdcall
GameObjectCreateTLFAnimationChildrenBehaviour(int gohandle,int gobehhandle,int gotlfhandle)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int unaff_EBX;
  int iVar8;
  int local_10;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  uVar2 = GetDMScriptRoot();
  iVar4 = FUN_00706090(uVar2,gobehhandle);
  uVar2 = GetDMScriptRoot();
  iVar5 = FUN_00706090(uVar2,gotlfhandle);
  if (((iVar3 != 0) && (iVar4 != 0)) && (iVar5 != 0)) {
    local_10 = 0;
    iVar6 = FUN_004cc3e4(iVar3);
    iVar8 = *(int *)(iVar6 + 0xc) + -1;
    if (-1 < iVar8) {
      do {
        uVar2 = FUN_004c49a8(iVar6,iVar8);
        cVar1 = FUN_0040470c(uVar2,&PTR_FUN_006130ec);
        if (cVar1 != '\0') {
          iVar7 = FUN_004c49a8(iVar6,iVar8);
          if (iVar5 == *(int *)(iVar7 + 0x14)) {
            local_10 = FUN_004c49a8(iVar6,iVar8);
            break;
          }
        }
        iVar8 = iVar8 + -1;
      } while (iVar8 != -1);
    }
    if (local_10 == 0) {
      uVar2 = FUN_004cc3e4(iVar3);
      local_10 = FUN_006251f0(&PTR_FUN_006130ec,1,uVar2);
      *(int *)(local_10 + 0x14) = iVar5;
    }
    FUN_0062504c(local_10,iVar4);
    unaff_EBX = local_10;
  }
  return unaff_EBX;
}


// ====================================================================== //
// addr:      00656e24
// name:      GameObjectDeattachDecalByHandle
// signature: DWS-native: procedure GameObjectDeattachDecalByHandle(const gohnd: Integer)
// body_size: 52
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectDeattachDecalByHandle(const gohnd: Integer) */

void __stdcall GameObjectDeattachDecalByHandle(int gohnd)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if ((iVar2 != 0) && (*(int *)(iVar2 + 0xd8) != 0)) {
    *(undefined4 *)(*(int *)(iVar2 + 0xd8) + 0xc) = 0;
    *(undefined4 *)(iVar2 + 0xd8) = 0;
  }
  return;
}


// ====================================================================== //
// addr:      0064aa74
// name:      GameObjectDelayExecuteStateByHandle
// signature: DWS-native: procedure GameObjectDelayExecuteStateByHandle(gohandle: Integer; const state: String; ftime: Float)
// body_size: 143
// callers (0): (none)
// callees (7): FUN_00405400, FUN_0040be30, FUN_00706090, FUN_007c32ec, FUN_007ca418, FUN_00863e74, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectDelayExecuteStateByHandle(gohandle: Integer; const state: String;
   ftime: Float) */

void __stdcall GameObjectDelayExecuteStateByHandle(int gohandle,char *state,float ftime)

{
  undefined1 *puVar1;
  char cVar2;
  undefined4 uVar3;
  int iVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *puStack_10;
  undefined4 local_8;
  
  puStack_10 = &stack0xfffffffc;
  local_8 = 0;
  puStack_14 = &LAB_0064ab03;
  uStack_18 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_18;
  uVar3 = GetDMScriptRoot();
  iVar4 = FUN_00706090(uVar3,gohandle);
  if (iVar4 != 0) {
    if (*(float *)(iVar4 + 0x178) < 0.0) {
      FUN_007ca418(iVar4,state);
    }
    else {
      uVar3 = FUN_007c32ec(iVar4);
      FUN_00863e74(uVar3,*(int *)(iVar4 + 0x17c) + -1,&local_8);
      cVar2 = FUN_0040be30(local_8,state);
      if (cVar2 == '\0') {
        FUN_007ca418(iVar4,state);
      }
    }
  }
  puVar1 = puStack_10;
  *in_FS_OFFSET = uStack_18;
  puStack_10 = &LAB_0064ab0a;
  puStack_14 = (undefined1 *)0x64ab02;
  FUN_00405400(&local_8,uStack_18,puVar1);
  return;
}


// ====================================================================== //
// addr:      00655c10
// name:      GameObjectDeleteWantWallCellByHandle
// signature: DWS-native: procedure GameObjectDeleteWantWallCellByHandle(const gohandle: Integer)
// body_size: 37
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007d6e70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectDeleteWantWallCellByHandle(const gohandle: Integer) */

void __stdcall GameObjectDeleteWantWallCellByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_007d6e70(*(undefined4 *)(iVar2 + 0xcc),0);
  }
  return;
}


// ====================================================================== //
// addr:      00653898
// name:      GameObjectDestroyByHandle
// signature: DWS-native: procedure GameObjectDestroyByHandle(const gohandle: Integer)
// body_size: 31
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectDestroyByHandle(const gohandle: Integer) */

void __stdcall GameObjectDestroyByHandle(int gohandle)

{
  undefined4 uVar1;
  int *piVar2;
  
  uVar1 = GetDMScriptRoot();
  piVar2 = (int *)FUN_00706090(uVar1,gohandle);
  if (piVar2 != (int *)0x0) {
    (**(code **)(*piVar2 + -4))(piVar2,1);
  }
  return;
}


// ====================================================================== //
// addr:      00656ddc
// name:      GameObjectDestroyDecalByHandle
// signature: DWS-native: procedure GameObjectDestroyDecalByHandle(const gohnd: Integer)
// body_size: 69
// callers (0): (none)
// callees (4): FUN_00706090, FUN_00710220, FUN_0080c7d0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectDestroyDecalByHandle(const gohnd: Integer) */

void __stdcall GameObjectDestroyDecalByHandle(int gohnd)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if ((iVar2 != 0) && (*(int *)(iVar2 + 0xd8) != 0)) {
    iVar3 = GetDMScriptRoot();
    uVar1 = FUN_00710220(*(undefined4 *)(iVar3 + 0x4c));
    FUN_0080c7d0(uVar1,*(undefined4 *)(iVar2 + 0xd8));
    *(undefined4 *)(iVar2 + 0xd8) = 0;
  }
  return;
}


// ====================================================================== //
// addr:      00655d20
// name:      GameObjectDestroyProgressStateMachineBehaviour
// signature: DWS-native: procedure GameObjectDestroyProgressStateMachineBehaviour(const gohandle: Integer)
// body_size: 113
// callers (0): (none)
// callees (6): FUN_0040470c, FUN_004c49a8, FUN_004cc3e4, FUN_004cc40c, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectDestroyProgressStateMachineBehaviour(const gohandle: Integer) */

void __stdcall GameObjectDestroyProgressStateMachineBehaviour(int gohandle)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  int *piVar5;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 != 0) {
    cVar1 = FUN_004cc40c(iVar3);
    if (cVar1 != '\0') {
      iVar4 = FUN_004cc3e4(iVar3);
      iVar4 = *(int *)(iVar4 + 0xc) + -1;
      if (-1 < iVar4) {
        do {
          uVar2 = FUN_004cc3e4(iVar3);
          uVar2 = FUN_004c49a8(uVar2,iVar4);
          cVar1 = FUN_0040470c(uVar2,&PTR_FUN_00612210);
          if (cVar1 != '\0') {
            uVar2 = FUN_004cc3e4(iVar3);
            piVar5 = (int *)FUN_004c49a8(uVar2,iVar4);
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
// addr:      0065380c
// name:      GameObjectDestroyTLFAnimationBehaviour
// signature: DWS-native: procedure GameObjectDestroyTLFAnimationBehaviour(const gohandle: Integer)
// body_size: 139
// callers (0): (none)
// callees (8): FUN_0040470c, FUN_004c49a8, FUN_004cc3e4, FUN_004cc40c, FUN_006222d0, FUN_00706090, FUN_007cfda0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectDestroyTLFAnimationBehaviour(const gohandle: Integer) */

void __stdcall GameObjectDestroyTLFAnimationBehaviour(int gohandle)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  int *piVar5;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 != 0) {
    cVar1 = FUN_004cc40c(iVar3);
    if (cVar1 != '\0') {
      iVar4 = FUN_004cc3e4(iVar3);
      iVar4 = *(int *)(iVar4 + 0xc) + -1;
      if (-1 < iVar4) {
        do {
          uVar2 = FUN_004cc3e4(iVar3);
          uVar2 = FUN_004c49a8(uVar2,iVar4);
          cVar1 = FUN_0040470c(uVar2,&PTR_FUN_00612d94);
          if (cVar1 != '\0') {
            uVar2 = FUN_004cc3e4(iVar3);
            FUN_004c49a8(uVar2,iVar4);
            FUN_006222d0();
            uVar2 = FUN_004cc3e4(iVar3);
            piVar5 = (int *)FUN_004c49a8(uVar2,iVar4);
            (**(code **)(*piVar5 + -4))(piVar5,1);
          }
          iVar4 = iVar4 + -1;
        } while (iVar4 != -1);
      }
      FUN_007cfda0(iVar3);
    }
  }
  return;
}


// ====================================================================== //
// addr:      006534c4
// name:      GameObjectDestroyTLFAnimationChildrenBehaviour
// signature: DWS-native: procedure GameObjectDestroyTLFAnimationChildrenBehaviour(const gohandle: Integer)
// body_size: 132
// callers (0): (none)
// callees (7): FUN_0040470c, FUN_004c49a8, FUN_004cc3e4, FUN_004cc40c, FUN_00625188, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectDestroyTLFAnimationChildrenBehaviour(const gohandle: Integer) */

void __stdcall GameObjectDestroyTLFAnimationChildrenBehaviour(int gohandle)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  int *piVar5;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 != 0) {
    cVar1 = FUN_004cc40c(iVar3);
    if (cVar1 != '\0') {
      iVar4 = FUN_004cc3e4(iVar3);
      iVar4 = *(int *)(iVar4 + 0xc) + -1;
      if (-1 < iVar4) {
        do {
          uVar2 = FUN_004cc3e4(iVar3);
          uVar2 = FUN_004c49a8(uVar2,iVar4);
          cVar1 = FUN_0040470c(uVar2,&PTR_FUN_006130ec);
          if (cVar1 != '\0') {
            uVar2 = FUN_004cc3e4(iVar3);
            FUN_004c49a8(uVar2,iVar4);
            FUN_00625188();
            uVar2 = FUN_004cc3e4(iVar3);
            piVar5 = (int *)FUN_004c49a8(uVar2,iVar4);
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
// addr:      0064e478
// name:      GameObjectEffectBehaviourByHandle
// signature: DWS-native: function GameObjectEffectBehaviourByHandle(gohandle: Integer; const key: String): Integer
// body_size: 73
// callers (0): (none)
// callees (5): FUN_004c4bf0, FUN_004cc430, FUN_004ccca0, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GameObjectEffectBehaviourByHandle(gohandle: Integer; const key: String):
   Integer */

int __stdcall GameObjectEffectBehaviourByHandle(int gohandle,char *key)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  
  iVar4 = 0;
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    uVar1 = FUN_004cc430(iVar2);
    iVar3 = FUN_004c4bf0(uVar1,key);
    if (-1 < iVar3) {
      uVar1 = FUN_004cc430(iVar2);
      iVar4 = FUN_004ccca0(uVar1,iVar3);
    }
  }
  return iVar4;
}


// ====================================================================== //
// addr:      0064a9cc
// name:      GameObjectExecuteStateByHandle
// signature: DWS-native: procedure GameObjectExecuteStateByHandle(gohandle: Integer; const state: String)
// body_size: 82
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00405498, FUN_00706090, FUN_007ca310, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectExecuteStateByHandle(gohandle: Integer; const state: String) */

void __stdcall GameObjectExecuteStateByHandle(int gohandle,char *state)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *puStack_10;
  undefined4 local_8;
  
  puStack_10 = &stack0xfffffffc;
  local_8 = 0;
  puStack_14 = &LAB_0064aa1e;
  uStack_18 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_18;
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  FUN_00405498(&local_8,state);
  if (iVar3 != 0) {
    FUN_007ca310(iVar3,local_8);
  }
  puVar1 = puStack_10;
  *in_FS_OFFSET = uStack_18;
  puStack_10 = &LAB_0064aa25;
  puStack_14 = (undefined1 *)0x64aa1d;
  FUN_00405400(&local_8,uStack_18,puVar1);
  return;
}


// ====================================================================== //
// addr:      00650864
// name:      GameObjectFriendCollidedObjectsExecStateByHandle
// signature: DWS-native: procedure GameObjectFriendCollidedObjectsExecStateByHandle(gohandle, collidedtag: Integer; const state: String)
// body_size: 266
// callers (0): (none)
// callees (11): FUN_00405400, FUN_0040be30, FUN_00706090, FUN_0078eb78, FUN_007c7eac, FUN_007ca4f8, FUN_007ce3c0, FUN_007ce3cc, ... +3 more
// ====================================================================== //


/* DWS-native: procedure GameObjectFriendCollidedObjectsExecStateByHandle(gohandle, collidedtag:
   Integer; const state: String) */

void __stdcall
GameObjectFriendCollidedObjectsExecStateByHandle(int gohandle,int collidedtag,char *state)

{
  undefined1 *puVar1;
  char cVar2;
  undefined4 uVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_2c;
  undefined1 *puStack_28;
  undefined1 *puStack_24;
  undefined4 local_14;
  int local_10;
  int local_c;
  undefined4 local_8;
  
  puStack_24 = &stack0xfffffffc;
  local_14 = 0;
  puStack_28 = &LAB_0065096e;
  uStack_2c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_2c;
  local_8 = 0xffffffff;
  uVar3 = GetDMScriptRoot();
  iVar4 = FUN_00706090(uVar3,gohandle);
  if (iVar4 != 0) {
    local_10 = *(int *)(iVar4 + 0xa8);
    iVar5 = FUN_007ce3c0(iVar4);
    iVar5 = iVar5 + -1;
    if (-1 < iVar5) {
      do {
        iVar6 = FUN_007ce3cc(iVar4,iVar5);
        local_c = *(int *)(iVar6 + 0xa8);
        cVar2 = FUN_007c7eac(iVar6);
        if ((cVar2 != '\0') && (*(int *)(iVar6 + 0x170) == collidedtag)) {
          if (local_10 != local_c) {
            cVar2 = FUN_0078eb78(local_10,local_c);
            if (cVar2 == '\0') goto LAB_0065094e;
          }
          FUN_00863e74(*(undefined4 *)(*(int *)(*(int *)(iVar6 + 200) + 0x28) + 0x10),local_8,
                       &local_14);
          cVar2 = FUN_0040be30(local_14,state);
          if (cVar2 == '\0') {
            local_8 = FUN_00863c3c(*(undefined4 *)(*(int *)(*(int *)(iVar6 + 200) + 0x28) + 0x10),
                                   state);
            FUN_007ca4f8(iVar6,local_8);
          }
          else {
            FUN_007ca4f8(iVar6,local_8);
          }
        }
LAB_0065094e:
        iVar5 = iVar5 + -1;
      } while (iVar5 != -1);
    }
  }
  puVar1 = puStack_24;
  *in_FS_OFFSET = uStack_2c;
  puStack_24 = &LAB_00650975;
  puStack_28 = (undefined1 *)0x65096d;
  FUN_00405400(&local_14,uStack_2c,puVar1);
  return;
}


// ====================================================================== //
// addr:      00645c44
// name:      GameObjectGetActorNameByHandle
// signature: DWS-native: function GameObjectGetActorNameByHandle(gohandle: Integer): String
// body_size: 51
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00706090, FUN_007c7458, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GameObjectGetActorNameByHandle(gohandle: Integer): String */

char * __stdcall GameObjectGetActorNameByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(gohandle);
  }
  else {
    pcVar3 = (char *)FUN_007c7458(iVar2,gohandle);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      00645c10
// name:      GameObjectGetMyActorName
// signature: DWS-native: function GameObjectGetMyActorName(): String
// body_size: 52
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00705d38, FUN_00705d48, FUN_007c7458, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GameObjectGetMyActorName(): String */

char * __stdcall GameObjectGetMyActorName(void)

{
  char cVar1;
  undefined4 uVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 == '\0') {
    pcVar3 = (char *)FUN_00405400(in_stack_00000004);
  }
  else {
    GetDMScriptRoot();
    uVar2 = FUN_00705d38();
    pcVar3 = (char *)FUN_007c7458(uVar2,in_stack_00000004);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      00656634
// name:      GameObjectGetOrCreateEffectFXManagerByHandle
// signature: DWS-native: function GameObjectGetOrCreateEffectFXManagerByHandle(const gohnd: Integer; const managername, key: String): Integer
// body_size: 63
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007609a4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GameObjectGetOrCreateEffectFXManagerByHandle(const gohnd: Integer; const
   managername, key: String): Integer */

int __stdcall GameObjectGetOrCreateEffectFXManagerByHandle(int gohnd,char *managername,char *key)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar3 = GetDMScriptRoot();
    iVar2 = FUN_007609a4(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x50) + 0x88),iVar2,
                         managername,key);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006565f4
// name:      GameObjectGetOrCreateEffectFXSourceByHandle
// signature: DWS-native: function GameObjectGetOrCreateEffectFXSourceByHandle(const gohnd: Integer; const sourcename, key: String): Integer
// body_size: 63
// callers (0): (none)
// callees (3): FUN_00706090, FUN_00761bf8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GameObjectGetOrCreateEffectFXSourceByHandle(const gohnd: Integer; const
   sourcename, key: String): Integer */

int __stdcall GameObjectGetOrCreateEffectFXSourceByHandle(int gohnd,char *sourcename,char *key)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar3 = GetDMScriptRoot();
    iVar2 = FUN_00761bf8(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x50) + 0x90),iVar2,
                         sourcename,key);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      0065119c
// name:      GameObjectGetTrackPointMoveDistanceToAlignByHandle
// signature: DWS-native: function GameObjectGetTrackPointMoveDistanceToAlignByHandle(gohandle: Integer): Float
// body_size: 66
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007d1cf8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GameObjectGetTrackPointMoveDistanceToAlignByHandle(gohandle: Integer): Float
    */

float __stdcall GameObjectGetTrackPointMoveDistanceToAlignByHandle(int gohandle)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  float fVar4;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  cVar1 = FUN_007d1cf8(*(undefined4 *)(iVar3 + 0xcc));
  if (cVar1 == '\0') {
    fVar4 = 0.0;
  }
  else {
    fVar4 = *(float *)(*(int *)(iVar3 + 0xcc) + 0xf8);
  }
  return fVar4;
}


// ====================================================================== //
// addr:      00651158
// name:      GameObjectGetTrackPointMoveDistanceToEndByHandle
// signature: DWS-native: function GameObjectGetTrackPointMoveDistanceToEndByHandle(gohandle: Integer): Float
// body_size: 66
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007d1cf8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GameObjectGetTrackPointMoveDistanceToEndByHandle(gohandle: Integer): Float
    */

float __stdcall GameObjectGetTrackPointMoveDistanceToEndByHandle(int gohandle)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  float fVar4;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  cVar1 = FUN_007d1cf8(*(undefined4 *)(iVar3 + 0xcc));
  if (cVar1 == '\0') {
    fVar4 = 0.0;
  }
  else {
    fVar4 = *(float *)(*(int *)(iVar3 + 0xcc) + 0xf4);
  }
  return fVar4;
}


// ====================================================================== //
// addr:      006538e8
// name:      GameObjectGetUseableSeasonMaterialCount
// signature: DWS-native: function GameObjectGetUseableSeasonMaterialCount(const gohandle, season: Integer): Integer
// body_size: 168
// callers (0): (none)
// callees (6): FUN_00706090, FUN_007c749c, FUN_007c7cd4, FUN_0083f060, FUN_00846754, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GameObjectGetUseableSeasonMaterialCount(const gohandle, season: Integer):
   Integer */

int __stdcall GameObjectGetUseableSeasonMaterialCount(int gohandle,int season)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  
  iVar5 = 0;
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (((iVar3 != 0) &&
      (cVar1 = FUN_00846754(*(int *)(iVar3 + 200),*(undefined4 *)(*(int *)(iVar3 + 200) + 0x24)),
      cVar1 != '\0')) && (iVar4 = FUN_007c7cd4(iVar3), -1 < iVar4)) {
    uVar2 = FUN_007c749c(iVar3);
    iVar3 = FUN_0083f060(*(undefined4 *)(*(int *)(iVar3 + 200) + 0x24),uVar2);
    if ((iVar3 != 0) && (*(char *)(iVar3 + 0x18) != '\0')) {
      if (season == 0) {
        iVar5 = (**(code **)(**(int **)(iVar3 + 0x1c) + 0x14))();
      }
      else if (season == 1) {
        iVar5 = (**(code **)(**(int **)(iVar3 + 0x20) + 0x14))();
      }
      else if (season == 2) {
        iVar5 = (**(code **)(**(int **)(iVar3 + 0x24) + 0x14))();
      }
      else if (season == 3) {
        iVar5 = (**(code **)(**(int **)(iVar3 + 0x28) + 0x14))();
      }
    }
  }
  return iVar5;
}


// ====================================================================== //
// addr:      00646fe4
// name:      GameObjectLiftByHandle
// signature: DWS-native: procedure GameObjectLiftByHandle(gohandle: Integer; distance: Float)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_004cacac, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectLiftByHandle(gohandle: Integer; distance: Float) */

void __stdcall GameObjectLiftByHandle(int gohandle,float distance)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_004cacac();
  }
  return;
}


// ====================================================================== //
// addr:      00650038
// name:      GameObjectLocalToAbsoluteByHandle
// signature: DWS-native: procedure GameObjectLocalToAbsoluteByHandle(gohandle: Integer; var x, y, z: Float)
// body_size: 110
// callers (0): (none)
// callees (3): FUN_004ca538, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectLocalToAbsoluteByHandle(gohandle: Integer; var x, y, z: Float) */

void __stdcall GameObjectLocalToAbsoluteByHandle(int gohandle,float *x,float y,float z)

{
  undefined4 uVar1;
  int iVar2;
  float local_1c;
  undefined4 local_18;
  undefined4 local_14;
  float local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    local_10 = *x;
    local_c = *(undefined4 *)y;
    local_8 = *(undefined4 *)z;
    FUN_004ca538(iVar2,&local_10,&local_1c);
    *x = local_1c;
    *(undefined4 *)y = local_18;
    *(undefined4 *)z = local_14;
  }
  return;
}


// ====================================================================== //
// addr:      0064ef24
// name:      GameObjectMakeUniqId
// signature: DWS-native: function GameObjectMakeUniqId(gohandle: Integer): Integer
// body_size: 52
// callers (0): (none)
// callees (4): FUN_00706090, FUN_00710238, FUN_00828554, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GameObjectMakeUniqId(gohandle: Integer): Integer */

int __stdcall GameObjectMakeUniqId(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar3 = GetDMScriptRoot();
    uVar1 = FUN_00710238(*(undefined4 *)(iVar3 + 0x4c));
    iVar2 = FUN_00828554(uVar1,iVar2);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006470ec
// name:      GameObjectMoveAroundByHandle
// signature: DWS-native: procedure GameObjectMoveAroundByHandle(gohandle: Integer; pitchdelta: Float; turndelta: Float; anx: Float; any: Float; anz: Float)
// body_size: 68
// callers (0): (none)
// callees (4): FUN_004a21e8, FUN_00706090, FUN_007cca84, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectMoveAroundByHandle(gohandle: Integer; pitchdelta: Float;
   turndelta: Float; anx: Float; any: Float; anz: Float) */

void __stdcall
GameObjectMoveAroundByHandle
          (int gohandle,float pitchdelta,float turndelta,float anx,float any,float anz)

{
  undefined4 uVar1;
  int iVar2;
  undefined4 extraout_ECX;
  undefined1 local_14 [16];
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_004a21e8(local_14);
    FUN_007cca84(iVar2,local_14,extraout_ECX,turndelta,pitchdelta);
  }
  return;
}


// ====================================================================== //
// addr:      0064702c
// name:      GameObjectMoveByHandle
// signature: DWS-native: procedure GameObjectMoveByHandle(gohandle: Integer; distance: Float)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_004cacd4, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectMoveByHandle(gohandle: Integer; distance: Float) */

void __stdcall GameObjectMoveByHandle(int gohandle,float distance)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_004cacd4();
  }
  return;
}


// ====================================================================== //
// addr:      00652dd0
// name:      GameObjectParentToChild
// signature: DWS-native: procedure GameObjectParentToChild(const gohandle, togohandle: Integer)
// body_size: 266
// callers (0): (none)
// callees (11): FUN_004c9df0, FUN_0056a364, FUN_00706090, FUN_007101ec, FUN_0078ed30, FUN_007ced34, FUN_007ced58, FUN_007cfda0, ... +3 more
// ====================================================================== //


/* DWS-native: procedure GameObjectParentToChild(const gohandle, togohandle: Integer) */

void __stdcall GameObjectParentToChild(int gohandle,int togohandle)

{
  int iVar1;
  undefined4 uVar2;
  int *piVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  
  uVar2 = GetDMScriptRoot();
  piVar3 = (int *)FUN_00706090(uVar2,gohandle);
  uVar2 = GetDMScriptRoot();
  iVar4 = FUN_00706090(uVar2,togohandle);
  if ((piVar3 != (int *)0x0) && (iVar4 != 0)) {
    FUN_007ced58(piVar3);
    iVar1 = piVar3[0x5d];
    (**(code **)(*piVar3 + 0x84))(piVar3,iVar4);
    iVar5 = GetDMScriptRoot();
    iVar5 = FUN_007101ec(*(undefined4 *)(iVar5 + 0x4c));
    iVar5 = *(int *)(*(int *)(*(int *)(iVar5 + 0x34) + 0xb0) + 400);
    if ((0 < iVar1) && (iVar1 < *(int *)(iVar5 + 0xc))) {
      iVar6 = FUN_0089df30(iVar5,iVar1);
      if (iVar6 == 0) {
        FUN_0089e030(iVar5,iVar1,piVar3);
        piVar3[0x5d] = iVar1;
      }
    }
    *(undefined1 *)(piVar3 + 0x28) = 0;
    *(undefined1 *)(piVar3 + 0x43) = 1;
    if (piVar3[0x2a] != 0) {
      FUN_0078ed30(piVar3[0x2a],piVar3);
    }
    piVar3[0x26] = 0;
    FUN_007ced34(piVar3);
    if (*(int *)(*(int *)(*(int *)(iVar4 + 0xa4) + 0xa0) + 0x1b8) !=
        *(int *)(*(int *)(piVar3[0x29] + 0xa0) + 0x1b8)) {
      FUN_0056a364();
    }
    FUN_004c9df0(piVar3,1);
    FUN_007cfda0(iVar4);
  }
  return;
}


// ====================================================================== //
// addr:      00652d88
// name:      GameObjectParentToChildAbsolute
// signature: DWS-native: procedure GameObjectParentToChildAbsolute(const gochild, goparent: Integer)
// body_size: 72
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007cfed0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectParentToChildAbsolute(const gochild, goparent: Integer) */

void __stdcall GameObjectParentToChildAbsolute(int gochild,int goparent)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gochild);
  uVar1 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar1,goparent);
  if ((((iVar2 != 0) && (iVar3 != 0)) && (*(char *)(iVar2 + 0xa0) != '\0')) &&
     (*(char *)(iVar3 + 0xa0) != '\0')) {
    FUN_007cfed0(iVar2,iVar3);
  }
  return;
}


// ====================================================================== //
// addr:      00647158
// name:      GameObjectPitchByHandle
// signature: DWS-native: procedure GameObjectPitchByHandle(gohandle: Integer; angle: Float)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_004cb0c8, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectPitchByHandle(gohandle: Integer; angle: Float) */

void __stdcall GameObjectPitchByHandle(int gohandle,float angle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_004cb0c8();
  }
  return;
}


// ====================================================================== //
// addr:      0064739c
// name:      GameObjectPointToByHandle
// signature: DWS-native: procedure GameObjectPointToByHandle(gohandle: Integer; px: Float; py: Float; pz: Float; upx: Float; upy: Float; upz: Float)
// body_size: 86
// callers (0): (none)
// callees (4): FUN_004a21e8, FUN_004cb614, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectPointToByHandle(gohandle: Integer; px: Float; py: Float; pz:
   Float; upx: Float; upy: Float; upz: Float) */

void __stdcall
GameObjectPointToByHandle(int gohandle,float px,float py,float pz,float upx,float upy,float upz)

{
  undefined4 uVar1;
  int iVar2;
  undefined1 local_24 [16];
  undefined1 local_14 [16];
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_004a21e8(local_14);
    FUN_004a21e8(local_24);
    FUN_004cb614(iVar2,local_24,local_14);
  }
  return;
}


// ====================================================================== //
// addr:      006538b8
// name:      GameObjectRequestToDestroyByHandle
// signature: DWS-native: procedure GameObjectRequestToDestroyByHandle(const gohnd: Integer)
// body_size: 46
// callers (0): (none)
// callees (3): FUN_00706090, FUN_00731e5c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectRequestToDestroyByHandle(const gohnd: Integer) */

void __stdcall GameObjectRequestToDestroyByHandle(int gohnd)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if (iVar2 != 0) {
    iVar3 = GetDMScriptRoot();
    FUN_00731e5c(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 0x6c),iVar2);
  }
  return;
}


// ====================================================================== //
// addr:      00647278
// name:      GameObjectResetAndPitchTurnRollByHandle
// signature: DWS-native: procedure GameObjectResetAndPitchTurnRollByHandle(gohandle: Integer; degx: Float; degy: Float; degz: Float)
// body_size: 38
// callers (0): (none)
// callees (3): FUN_004cadb4, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectResetAndPitchTurnRollByHandle(gohandle: Integer; degx: Float;
   degy: Float; degz: Float) */

void __stdcall
GameObjectResetAndPitchTurnRollByHandle(int gohandle,float degx,float degy,float degz)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_004cadb4();
  }
  return;
}


// ====================================================================== //
// addr:      006530d8
// name:      GameObjectResetDirUpByHandle
// signature: DWS-native: procedure GameObjectResetDirUpByHandle(const gohandle: Integer)
// body_size: 90
// callers (0): (none)
// callees (4): FUN_00706090, FUN_00846754, FUN_00890cd0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectResetDirUpByHandle(const gohandle: Integer) */

void __stdcall GameObjectResetDirUpByHandle(int gohandle)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 != 0) {
    cVar1 = FUN_00846754(*(int *)(iVar3 + 200),*(undefined4 *)(*(int *)(iVar3 + 200) + 0x44));
    if (cVar1 != '\0') {
      FUN_00890cd0(*(undefined4 *)(iVar3 + 0x48),*(int *)(*(int *)(iVar3 + 200) + 0x44) + 0xc);
      FUN_00890cd0(*(undefined4 *)(iVar3 + 0x4c),*(int *)(*(int *)(iVar3 + 200) + 0x44) + 0x1c);
    }
  }
  return;
}


// ====================================================================== //
// addr:      006551e8
// name:      GameObjectResetFrameAnimationBlend
// signature: DWS-native: procedure GameObjectResetFrameAnimationBlend(gohandle: Integer)
// body_size: 29
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007c8170, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectResetFrameAnimationBlend(gohandle: Integer) */

void __stdcall GameObjectResetFrameAnimationBlend(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_007c8170();
  }
  return;
}


// ====================================================================== //
// addr:      00657044
// name:      GameObjectResetProgressLastTimeByHandle
// signature: DWS-native: procedure GameObjectResetProgressLastTimeByHandle(const gohnd: Integer)
// body_size: 57
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectResetProgressLastTimeByHandle(const gohnd: Integer) */

void __stdcall GameObjectResetProgressLastTimeByHandle(int gohnd)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if (iVar2 != 0) {
    iVar3 = GetDMScriptRoot();
    iVar3 = *(int *)(*(int *)(iVar3 + 0x4c) + 0x70);
    *(undefined4 *)(iVar2 + 0x148) = *(undefined4 *)(iVar3 + 0x50);
    *(undefined4 *)(iVar2 + 0x14c) = *(undefined4 *)(iVar3 + 0x54);
  }
  return;
}


// ====================================================================== //
// addr:      00647228
// name:      GameObjectResetRotationsByHandle
// signature: DWS-native: procedure GameObjectResetRotationsByHandle(gohandle: Integer)
// body_size: 29
// callers (0): (none)
// callees (3): FUN_004cad30, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectResetRotationsByHandle(gohandle: Integer) */

void __stdcall GameObjectResetRotationsByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_004cad30();
  }
  return;
}


// ====================================================================== //
// addr:      00653c5c
// name:      GameObjectRestartAutoChildrenProperty
// signature: DWS-native: procedure GameObjectRestartAutoChildrenProperty(const gohandle: Integer)
// body_size: 66
// callers (0): (none)
// callees (4): FUN_00706090, FUN_007c5958, FUN_00846754, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectRestartAutoChildrenProperty(const gohandle: Integer) */

void __stdcall GameObjectRestartAutoChildrenProperty(int gohandle)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 != 0) {
    cVar1 = FUN_00846754(*(int *)(iVar3 + 200),*(undefined4 *)(*(int *)(iVar3 + 200) + 0x50));
    if (cVar1 != '\0') {
      FUN_007c5958(iVar3,*(undefined4 *)(*(int *)(iVar3 + 200) + 0x50));
    }
  }
  return;
}


// ====================================================================== //
// addr:      006471a0
// name:      GameObjectRollByHandle
// signature: DWS-native: procedure GameObjectRollByHandle(gohandle: Integer; angle: Float)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_004cb27c, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectRollByHandle(gohandle: Integer; angle: Float) */

void __stdcall GameObjectRollByHandle(int gohandle,float angle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_004cb27c();
  }
  return;
}


// ====================================================================== //
// addr:      00656fa0
// name:      GameObjectRootSetupIdentityRecTransformationByHandle
// signature: DWS-native: function GameObjectRootSetupIdentityRecTransformationByHandle(const gohnd: Integer): Integer
// body_size: 53
// callers (0): (none)
// callees (4): FUN_00706090, FUN_007cfd08, FUN_007cfde0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GameObjectRootSetupIdentityRecTransformationByHandle(const gohnd: Integer):
   Integer */

int __stdcall GameObjectRootSetupIdentityRecTransformationByHandle(int gohnd)

{
  undefined4 uVar1;
  int iVar2;
  int local_8;
  
  local_8 = 0;
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if (iVar2 != 0) {
    uVar1 = FUN_007cfd08(iVar2);
    FUN_007cfde0(uVar1,&local_8);
  }
  return local_8;
}


// ====================================================================== //
// addr:      006472d0
// name:      GameObjectRotateAbsoluteByHandle
// signature: DWS-native: procedure GameObjectRotateAbsoluteByHandle(gohandle: Integer; rx: Float; ry: Float; rz: Float)
// body_size: 38
// callers (0): (none)
// callees (3): FUN_004caf54, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectRotateAbsoluteByHandle(gohandle: Integer; rx: Float; ry: Float;
   rz: Float) */

void __stdcall GameObjectRotateAbsoluteByHandle(int gohandle,float rx,float ry,float rz)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_004caf54();
  }
  return;
}


// ====================================================================== //
// addr:      0064f464
// name:      GameObjectSetFBFrameAnimationByHandle
// signature: DWS-native: procedure GameObjectSetFBFrameAnimationByHandle(gohandle: Integer; const frameanimationname: String; randomoffsetframeanimation: Boolean)
// body_size: 38
// callers (0): (none)
// callees (3): FUN_00706090, FUN_0086fd08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectSetFBFrameAnimationByHandle(gohandle: Integer; const
   frameanimationname: String; randomoffsetframeanimation: Boolean) */

void __stdcall
GameObjectSetFBFrameAnimationByHandle
          (int gohandle,char *frameanimationname,bool randomoffsetframeanimation)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_0086fd08(*(undefined4 *)(iVar2 + 0xd4),frameanimationname);
  }
  return;
}


// ====================================================================== //
// addr:      0064f408
// name:      GameObjectSetFrameAnimationByHandle
// signature: DWS-native: procedure GameObjectSetFrameAnimationByHandle(gohandle: Integer; const frameanimationname: String; randomoffsetframeanimation: Boolean)
// body_size: 43
// callers (0): (none)
// callees (3): FUN_00706090, FUN_0086fcb0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectSetFrameAnimationByHandle(gohandle: Integer; const
   frameanimationname: String; randomoffsetframeanimation: Boolean) */

void __stdcall
GameObjectSetFrameAnimationByHandle
          (int gohandle,char *frameanimationname,bool randomoffsetframeanimation)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_0086fcb0(*(undefined4 *)(iVar2 + 0xd4),frameanimationname,randomoffsetframeanimation,1);
  }
  return;
}


// ====================================================================== //
// addr:      00656f74
// name:      GameObjectSetupIdentityRecTransformationByHandle
// signature: DWS-native: function GameObjectSetupIdentityRecTransformationByHandle(const gohnd: Integer): Integer
// body_size: 42
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007cfde0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GameObjectSetupIdentityRecTransformationByHandle(const gohnd: Integer):
   Integer */

int __stdcall GameObjectSetupIdentityRecTransformationByHandle(int gohnd)

{
  undefined4 uVar1;
  int iVar2;
  int local_8;
  
  local_8 = 0;
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if (iVar2 != 0) {
    FUN_007cfde0(iVar2,&local_8);
  }
  return local_8;
}


// ====================================================================== //
// addr:      00649034
// name:      GameObjectSetupRotatingToDirectionByHandle
// signature: DWS-native: function GameObjectSetupRotatingToDirectionByHandle(gohnd: Integer; dirx, diry, dirz: Float; const turnleft, turnright, idle: String; animangle: Float; animtimeinterval: Integer; minturnangle: Float; usecycles: Boolean): Boolean
// body_size: 379
// callers (0): (none)
// callees (8): FUN_00405454, FUN_004a67b8, FUN_004a6a6c, FUN_00706090, FUN_007d2570, FUN_007d2678, FUN_007d2788, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GameObjectSetupRotatingToDirectionByHandle(gohnd: Integer; dirx, diry, dirz:
   Float; const turnleft, turnright, idle: String; animangle: Float; animtimeinterval: Integer;
   minturnangle: Float; usecycles: Boolean): Boolean */

bool __stdcall
GameObjectSetupRotatingToDirectionByHandle
          (int gohnd,float dirx,float diry,float dirz,char *turnleft,char *turnright,char *idle,
          float animangle,int animtimeinterval,float minturnangle,bool usecycles)

{
  float fVar1;
  char cVar2;
  undefined4 uVar3;
  int iVar4;
  int iVar5;
  bool bVar6;
  float10 in_ST1;
  
  bVar6 = false;
  uVar3 = GetDMScriptRoot();
  iVar4 = FUN_00706090(uVar3,gohnd);
  if (iVar4 != 0) {
    iVar5 = *(int *)(iVar4 + 0xcc);
    *(float *)(iVar5 + 0x80) = dirx;
    *(float *)(iVar5 + 0x84) = diry;
    *(float *)(iVar5 + 0x88) = dirz;
    FUN_007d2570(iVar5,3);
    FUN_004a67b8();
    fVar1 = *(float *)PTR_DAT_008fcb40;
    bVar6 = minturnangle <= (float)(in_ST1 * (float10)fVar1);
    if (bVar6) {
      cVar2 = FUN_007d2678(*(undefined4 *)(iVar4 + 0xcc),3);
      if (cVar2 == '\0') {
        FUN_00405454(*(int *)(iVar4 + 0xcc) + 0x4c,turnright);
      }
      else {
        FUN_00405454(*(int *)(iVar4 + 0xcc) + 0x4c,turnleft);
      }
      FUN_00405454(*(int *)(iVar4 + 0xcc) + 0x50,idle);
      if (usecycles) {
        *(byte *)(*(int *)(iVar4 + 0xcc) + 0x49) = *(byte *)(*(int *)(iVar4 + 0xcc) + 0x49) | 1;
      }
      else {
        *(byte *)(*(int *)(iVar4 + 0xcc) + 0x49) = *(byte *)(*(int *)(iVar4 + 0xcc) + 0x49) & 0xfe;
      }
      if (animtimeinterval < 1) {
        animtimeinterval = 1000;
      }
      iVar5 = FUN_004a6a6c();
      iVar5 = iVar5 + -1;
      if (iVar5 < 1) {
        iVar5 = 1;
      }
      iVar4 = *(int *)(iVar4 + 0xcc);
      *(float *)(iVar4 + 0x38) =
           ((float)*(int *)(iVar4 + 0x34) * (float)(in_ST1 * (float10)fVar1)) /
           (float)(animtimeinterval * iVar5);
      *(int *)(iVar4 + 0x128) = iVar5;
      FUN_007d2788(iVar4,CONCAT31((int3)((uint)iVar4 >> 8),3));
    }
  }
  return bVar6;
}


// ====================================================================== //
// addr:      006491bc
// name:      GameObjectSetupRotatingToTargetByHandle
// signature: DWS-native: function GameObjectSetupRotatingToTargetByHandle(gohnd: Integer; posx, posy, posz: Float; const turnleft, turnright, idle: String; animangle: Float; animtimeinterval: Integer; minturnangle: Float; usecycles: Boolean): Boolean
// body_size: 379
// callers (0): (none)
// callees (8): FUN_00405454, FUN_004a67b8, FUN_004a6a6c, FUN_00706090, FUN_007d2570, FUN_007d2678, FUN_007d2788, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GameObjectSetupRotatingToTargetByHandle(gohnd: Integer; posx, posy, posz:
   Float; const turnleft, turnright, idle: String; animangle: Float; animtimeinterval: Integer;
   minturnangle: Float; usecycles: Boolean): Boolean */

bool __stdcall
GameObjectSetupRotatingToTargetByHandle
          (int gohnd,float posx,float posy,float posz,char *turnleft,char *turnright,char *idle,
          float animangle,int animtimeinterval,float minturnangle,bool usecycles)

{
  float fVar1;
  char cVar2;
  undefined4 uVar3;
  int iVar4;
  int iVar5;
  bool bVar6;
  float10 in_ST1;
  
  bVar6 = false;
  uVar3 = GetDMScriptRoot();
  iVar4 = FUN_00706090(uVar3,gohnd);
  if (iVar4 != 0) {
    iVar5 = *(int *)(iVar4 + 0xcc);
    *(float *)(iVar5 + 0x8c) = posx;
    *(float *)(iVar5 + 0x90) = posy;
    *(float *)(iVar5 + 0x94) = posz;
    FUN_007d2570(iVar5,2);
    FUN_004a67b8();
    fVar1 = *(float *)PTR_DAT_008fcb40;
    bVar6 = minturnangle <= (float)(in_ST1 * (float10)fVar1);
    if (bVar6) {
      cVar2 = FUN_007d2678(*(undefined4 *)(iVar4 + 0xcc),2);
      if (cVar2 == '\0') {
        FUN_00405454(*(int *)(iVar4 + 0xcc) + 0x4c,turnright);
      }
      else {
        FUN_00405454(*(int *)(iVar4 + 0xcc) + 0x4c,turnleft);
      }
      FUN_00405454(*(int *)(iVar4 + 0xcc) + 0x50,idle);
      if (usecycles) {
        *(byte *)(*(int *)(iVar4 + 0xcc) + 0x49) = *(byte *)(*(int *)(iVar4 + 0xcc) + 0x49) | 1;
      }
      else {
        *(byte *)(*(int *)(iVar4 + 0xcc) + 0x49) = *(byte *)(*(int *)(iVar4 + 0xcc) + 0x49) & 0xfe;
      }
      if (animtimeinterval < 1) {
        animtimeinterval = 1000;
      }
      iVar5 = FUN_004a6a6c();
      iVar5 = iVar5 + -1;
      if (iVar5 < 1) {
        iVar5 = 1;
      }
      iVar4 = *(int *)(iVar4 + 0xcc);
      *(float *)(iVar4 + 0x38) =
           ((float)*(int *)(iVar4 + 0x34) * (float)(in_ST1 * (float10)fVar1)) /
           (float)(animtimeinterval * iVar5);
      *(int *)(iVar4 + 0x128) = iVar5;
      FUN_007d2788(iVar4,CONCAT31((int3)((uint)iVar4 >> 8),2));
    }
  }
  return bVar6;
}


// ====================================================================== //
// addr:      00647320
// name:      GameObjectSlideByHandle
// signature: DWS-native: procedure GameObjectSlideByHandle(gohandle: Integer; distance: Float)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_004cacfc, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectSlideByHandle(gohandle: Integer; distance: Float) */

void __stdcall GameObjectSlideByHandle(int gohandle,float distance)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_004cacfc();
  }
  return;
}


// ====================================================================== //
// addr:      006aad2c
// name:      GameObjectSortRayCastList
// signature: DWS-native: procedure GameObjectSortRayCastList
// body_size: 70
// callers (0): (none)
// callees (6): FUN_004a215c, FUN_004ca428, FUN_00710238, FUN_00710280, FUN_008216cc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectSortRayCastList */

void __stdcall GameObjectSortRayCastList(void)

{
  int iVar1;
  undefined4 uVar2;
  undefined1 auStack_1c [12];
  undefined1 local_10 [16];
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  FUN_004ca428(uVar2,local_10);
  FUN_004a215c(local_10,auStack_1c);
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710238(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = GetDMScriptRoot();
  FUN_008216cc(uVar2,*(undefined4 *)(iVar1 + 0x5c),auStack_1c);
  return;
}


// ====================================================================== //
// addr:      00651514
// name:      GameObjectTLFAnimationStop
// signature: DWS-native: procedure GameObjectTLFAnimationStop(const gohandle: Integer)
// body_size: 29
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007cf808, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectTLFAnimationStop(const gohandle: Integer) */

void __stdcall GameObjectTLFAnimationStop(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_007cf808();
  }
  return;
}


// ====================================================================== //
// addr:      006514f4
// name:      GameObjectTLFToMatrix
// signature: DWS-native: procedure GameObjectTLFToMatrix(const gohandle: Integer)
// body_size: 29
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007cf588, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectTLFToMatrix(const gohandle: Integer) */

void __stdcall GameObjectTLFToMatrix(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_007cf588();
  }
  return;
}


// ====================================================================== //
// addr:      0064707c
// name:      GameObjectTranslateByHandle
// signature: DWS-native: procedure GameObjectTranslateByHandle(gohandle: Integer; tx: Float; ty: Float; tz: Float)
// body_size: 38
// callers (0): (none)
// callees (3): FUN_004cc4b8, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectTranslateByHandle(gohandle: Integer; tx: Float; ty: Float; tz:
   Float) */

void __stdcall GameObjectTranslateByHandle(int gohandle,float tx,float ty,float tz)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_004cc4b8();
  }
  return;
}


// ====================================================================== //
// addr:      00656f54
// name:      GameObjectTryRootUseNoChildrenRecTransformationByHandle
// signature: DWS-native: procedure GameObjectTryRootUseNoChildrenRecTransformationByHandle(const gohnd: Integer)
// body_size: 29
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007cfda0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectTryRootUseNoChildrenRecTransformationByHandle(const gohnd:
   Integer) */

void __stdcall GameObjectTryRootUseNoChildrenRecTransformationByHandle(int gohnd)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if (iVar2 != 0) {
    FUN_007cfda0();
  }
  return;
}


// ====================================================================== //
// addr:      006471e8
// name:      GameObjectTurnByHandle
// signature: DWS-native: procedure GameObjectTurnByHandle(gohandle: Integer; angle: Float)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_004cb434, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectTurnByHandle(gohandle: Integer; angle: Float) */

void __stdcall GameObjectTurnByHandle(int gohandle,float angle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_004cb434();
  }
  return;
}


// ====================================================================== //
// addr:      00646f54
// name:      GameObjectVirtualMoveByHandle
// signature: DWS-native: procedure GameObjectVirtualMoveByHandle(gohandle: Integer; distance: Float)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007cca4c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectVirtualMoveByHandle(gohandle: Integer; distance: Float) */

void __stdcall GameObjectVirtualMoveByHandle(int gohandle,float distance)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_007cca4c();
  }
  return;
}


// ====================================================================== //
// addr:      00646f74
// name:      GameObjectVirtualTurnByHandle
// signature: DWS-native: procedure GameObjectVirtualTurnByHandle(gohandle: Integer; angle: Float)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007cca74, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectVirtualTurnByHandle(gohandle: Integer; angle: Float) */

void __stdcall GameObjectVirtualTurnByHandle(int gohandle,float angle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_007cca74();
  }
  return;
}


// ====================================================================== //
// addr:      00656e58
// name:      GetGameObjectAbsolutePositionByHandle
// signature: DWS-native: procedure GetGameObjectAbsolutePositionByHandle(const gohnd: Integer; var x: Float; var y: Float; var z: Float)
// body_size: 87
// callers (0): (none)
// callees (3): FUN_004ca428, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetGameObjectAbsolutePositionByHandle(const gohnd: Integer; var x: Float;
   var y: Float; var z: Float) */

void __stdcall GetGameObjectAbsolutePositionByHandle(int gohnd,float *x,float *y,float *z)

{
  undefined4 uVar1;
  int iVar2;
  float local_14;
  float local_10;
  float local_c;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if (iVar2 != 0) {
    FUN_004ca428(iVar2,&local_14);
    *x = local_14;
    FUN_004ca428(iVar2,&local_14);
    *y = local_10;
    FUN_004ca428(iVar2,&local_14);
    *z = local_c;
  }
  return;
}


// ====================================================================== //
// addr:      00656efc
// name:      GetGameObjectAbsoluteScaleByHandle
// signature: DWS-native: procedure GetGameObjectAbsoluteScaleByHandle(const gohnd: Integer; var x: Float; var y: Float; var z: Float)
// body_size: 87
// callers (0): (none)
// callees (3): FUN_004ca218, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetGameObjectAbsoluteScaleByHandle(const gohnd: Integer; var x: Float; var
   y: Float; var z: Float) */

void __stdcall GetGameObjectAbsoluteScaleByHandle(int gohnd,float *x,float *y,float *z)

{
  undefined4 uVar1;
  int iVar2;
  float local_14;
  float local_10;
  float local_c;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if (iVar2 != 0) {
    FUN_004ca218(iVar2,&local_14);
    *x = local_14;
    FUN_004ca218(iVar2,&local_14);
    *y = local_10;
    FUN_004ca218(iVar2,&local_14);
    *z = local_c;
  }
  return;
}


// ====================================================================== //
// addr:      00646dd4
// name:      GetGameObjectAbsoluteVectorTransformByHandle
// signature: DWS-native: procedure GetGameObjectAbsoluteVectorTransformByHandle(gohnd: Integer; var x, y, z: Float)
// body_size: 120
// callers (0): (none)
// callees (5): FUN_004a2188, FUN_004a4910, FUN_004ca134, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetGameObjectAbsoluteVectorTransformByHandle(gohnd: Integer; var x, y, z:
   Float) */

void __stdcall GetGameObjectAbsoluteVectorTransformByHandle(int gohnd,float *x,float y,float z)

{
  undefined4 uVar1;
  int iVar2;
  undefined1 local_5c [64];
  float local_1c;
  undefined4 local_18;
  undefined4 local_14;
  undefined1 local_10 [12];
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if (iVar2 != 0) {
    FUN_004a2188(local_10);
    FUN_004ca134(iVar2,local_5c);
    FUN_004a4910(local_10,local_5c,&local_1c);
    *x = local_1c;
    *(undefined4 *)y = local_18;
    *(undefined4 *)z = local_14;
  }
  return;
}


// ====================================================================== //
// addr:      00655be8
// name:      GetGameObjectActiveWallCellHandleByHandle
// signature: DWS-native: function GetGameObjectActiveWallCellHandleByHandle(const gohandle: Integer): Integer
// body_size: 40
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectActiveWallCellHandleByHandle(const gohandle: Integer): Integer
    */

int __stdcall GetGameObjectActiveWallCellHandleByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(*(int *)(iVar2 + 0xcc) + 0x15c);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006502bc
// name:      GetGameObjectActorIndexByHandle
// signature: DWS-native: function GetGameObjectActorIndexByHandle(gohandle: Integer): Integer
// body_size: 33
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007c749c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectActorIndexByHandle(gohandle: Integer): Integer */

int __stdcall GetGameObjectActorIndexByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007c749c();
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00651208
// name:      GetGameObjectAlignmentToFlagmanByHandle
// signature: DWS-native: function GetGameObjectAlignmentToFlagmanByHandle(gohandle: Integer): Boolean
// body_size: 40
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectAlignmentToFlagmanByHandle(gohandle: Integer): Boolean */

bool __stdcall GetGameObjectAlignmentToFlagmanByHandle(int gohandle)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(*(int *)(iVar3 + 0xcc) + 0x114);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      0064bc64
// name:      GetGameObjectAllChildByCustomNameToArrayByHandle
// signature: DWS-native: function GetGameObjectAllChildByCustomNameToArrayByHandle(gohandle: Integer; const scustom: String): Integer
// body_size: 190
// callers (0): (none)
// callees (9): FUN_0040470c, FUN_00405400, FUN_0040be30, FUN_004c9d70, FUN_004c9d90, FUN_00706090, FUN_007c7d48, FUN_0089e558, ... +1 more
// ====================================================================== //


/* DWS-native: function GetGameObjectAllChildByCustomNameToArrayByHandle(gohandle: Integer; const
   scustom: String): Integer */

int __stdcall GetGameObjectAllChildByCustomNameToArrayByHandle(int gohandle,char *scustom)

{
  undefined1 *puVar1;
  char cVar2;
  int iVar3;
  undefined4 uVar4;
  int iVar5;
  int iVar6;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_24;
  undefined1 *puStack_20;
  undefined1 *puStack_1c;
  undefined4 local_c;
  int local_8;
  
  puStack_1c = &stack0xfffffffc;
  local_c = 0;
  puStack_20 = &LAB_0064bd22;
  uStack_24 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_24;
  iVar3 = GetDMScriptRoot();
  (**(code **)(**(int **)(iVar3 + 0x54) + 0x48))();
  uVar4 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar4,gohandle);
  if (iVar3 != 0) {
    iVar5 = FUN_004c9d90(iVar3);
    if (-1 < iVar5 + -1) {
      local_8 = 0;
      do {
        uVar4 = FUN_004c9d70(iVar3,local_8);
        cVar2 = FUN_0040470c(uVar4,&PTR_FUN_007c31ac);
        if (cVar2 != '\0') {
          FUN_007c7d48(uVar4,&local_c);
          cVar2 = FUN_0040be30(local_c,scustom);
          if (cVar2 != '\0') {
            iVar6 = GetDMScriptRoot();
            FUN_0089e558(*(undefined4 *)(iVar6 + 0x54),uVar4);
          }
        }
        local_8 = local_8 + 1;
        iVar5 = iVar5 + -1;
      } while (iVar5 != 0);
    }
  }
  GetDMScriptRoot();
  puVar1 = puStack_1c;
  *in_FS_OFFSET = uStack_24;
  puStack_1c = &LAB_0064bd29;
  puStack_20 = (undefined1 *)0x64bd21;
  iVar3 = FUN_00405400(&local_c,uStack_24,puVar1);
  return iVar3;
}


// ====================================================================== //
// addr:      0064db44
// name:      GetGameObjectAutoOffsetByHandle
// signature: DWS-native: function GetGameObjectAutoOffsetByHandle(gohandle: Integer): Boolean
// body_size: 33
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007ca824, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectAutoOffsetByHandle(gohandle: Integer): Boolean */

bool __stdcall GetGameObjectAutoOffsetByHandle(int gohandle)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 == 0) {
    uVar1 = 1;
  }
  else {
    uVar1 = FUN_007ca824();
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006559dc
// name:      GetGameObjectAxisAlignedDimensionsByHandle
// signature: DWS-native: procedure GetGameObjectAxisAlignedDimensionsByHandle(const gohandle: Integer; var x, y, z: Float)
// body_size: 88
// callers (0): (none)
// callees (3): FUN_004ca664, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetGameObjectAxisAlignedDimensionsByHandle(const gohandle: Integer; var x,
   y, z: Float) */

void __stdcall GetGameObjectAxisAlignedDimensionsByHandle(int gohandle,float *x,float y,float z)

{
  undefined4 uVar1;
  int iVar2;
  float local_14;
  undefined4 local_10;
  undefined4 local_c;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    *x = 0.0;
    *(undefined4 *)y = 0;
    *(undefined4 *)z = 0;
  }
  else {
    FUN_004ca664(iVar2,&local_14);
    *x = local_14;
    *(undefined4 *)y = local_10;
    *(undefined4 *)z = local_c;
  }
  return;
}


// ====================================================================== //
// addr:      00648474
// name:      GetGameObjectBaseNameByHandle
// signature: DWS-native: function GetGameObjectBaseNameByHandle(gohandle: Integer): String
// body_size: 51
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00706090, FUN_007c7db8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectBaseNameByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectBaseNameByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(gohandle);
  }
  else {
    pcVar3 = (char *)FUN_007c7db8(iVar2,gohandle);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006483b0
// name:      GetGameObjectBaseNameByIndex
// signature: DWS-native: function GetGameObjectBaseNameByIndex(const playername: String; index: Integer): String
// body_size: 92
// callers (0): (none)
// callees (6): FUN_00405400, FUN_0078e3e8, FUN_0078f90c, FUN_007c7db8, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function GetGameObjectBaseNameByIndex(const playername: String; index: Integer):
   String */

char * __stdcall GetGameObjectBaseNameByIndex(char *playername,int index)

{
  int iVar1;
  undefined4 uVar2;
  char *pcVar3;
  undefined4 in_stack_0000000c;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    GetDMScriptRoot();
    uVar2 = GetPlayersCollection();
    iVar1 = FUN_0078f90c(uVar2,index);
  }
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = FUN_0078e3e8(iVar1,in_stack_0000000c);
  }
  if (iVar1 == 0) {
    pcVar3 = (char *)FUN_00405400(playername);
  }
  else {
    pcVar3 = (char *)FUN_007c7db8(iVar1,playername);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      0064ce68
// name:      GetGameObjectBoolValueByHandle
// signature: DWS-native: function GetGameObjectBoolValueByHandle(gohandle: Integer; const key: String): Boolean
// body_size: 47
// callers (0): (none)
// callees (4): FUN_00706090, FUN_007c32ec, FUN_0086414c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectBoolValueByHandle(gohandle: Integer; const key: String):
   Boolean */

bool __stdcall GetGameObjectBoolValueByHandle(int gohandle,char *key)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar2 = FUN_007c32ec(iVar3);
    uVar1 = FUN_0086414c(uVar2,key);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      0064d018
// name:      GetGameObjectBoolValueIndByHandle
// signature: DWS-native: function GetGameObjectBoolValueIndByHandle(gohandle: Integer; index: Integer): Boolean
// body_size: 47
// callers (0): (none)
// callees (4): FUN_00706090, FUN_007c32ec, FUN_008643a8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectBoolValueIndByHandle(gohandle: Integer; index: Integer):
   Boolean */

bool __stdcall GetGameObjectBoolValueIndByHandle(int gohandle,int index)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar2 = FUN_007c32ec(iVar3);
    uVar1 = FUN_008643a8(uVar2,index);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00652024
// name:      GetGameObjectBoundingDataByHandle
// signature: DWS-native: function GetGameObjectBoundingDataByHandle(const gohnd: Integer): Integer
// body_size: 63
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectBoundingDataByHandle(const gohnd: Integer): Integer */

int __stdcall GetGameObjectBoundingDataByHandle(int gohnd)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohnd);
  if ((iVar3 != 0) &&
     (cVar1 = FUN_0040470c(*(undefined4 *)(iVar3 + 0x98),&DAT_0081eca4), cVar1 != '\0')) {
    return (uint)*(byte *)(*(int *)(iVar3 + 0x98) + 0x31);
  }
  return 0;
}


// ====================================================================== //
// addr:      00651f98
// name:      GetGameObjectBoundingModeByHandle
// signature: DWS-native: function GetGameObjectBoundingModeByHandle(const gohnd: Integer): Integer
// body_size: 63
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectBoundingModeByHandle(const gohnd: Integer): Integer */

int __stdcall GetGameObjectBoundingModeByHandle(int gohnd)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohnd);
  if ((iVar3 != 0) &&
     (cVar1 = FUN_0040470c(*(undefined4 *)(iVar3 + 0x98),&DAT_0081eca4), cVar1 != '\0')) {
    return (uint)*(byte *)(*(int *)(iVar3 + 0x98) + 0x30);
  }
  return 0;
}


// ====================================================================== //
// addr:      006520b0
// name:      GetGameObjectBoundingSpaceByHandle
// signature: DWS-native: function GetGameObjectBoundingSpaceByHandle(const gohnd: Integer): Integer
// body_size: 63
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectBoundingSpaceByHandle(const gohnd: Integer): Integer */

int __stdcall GetGameObjectBoundingSpaceByHandle(int gohnd)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohnd);
  if ((iVar3 != 0) &&
     (cVar1 = FUN_0040470c(*(undefined4 *)(iVar3 + 0x98),&DAT_0081eca4), cVar1 != '\0')) {
    return (uint)*(byte *)(*(int *)(iVar3 + 0x98) + 0x32);
  }
  return 0;
}


// ====================================================================== //
// addr:      00646b1c
// name:      GetGameObjectBoundingSphereByHandle
// signature: DWS-native: function GetGameObjectBoundingSphereByHandle(gohandle: Integer): Float
// body_size: 45
// callers (0): (none)
// callees (3): FUN_004ca7dc, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectBoundingSphereByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectBoundingSphereByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = (float)FUN_004ca7dc();
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00653134
// name:      GetGameObjectChildStrExistsBaseNameByHandle
// signature: DWS-native: function GetGameObjectChildStrExistsBaseNameByHandle(const gohandle: Integer; const csubbasename: String): Integer
// body_size: 163
// callers (0): (none)
// callees (8): FUN_00405424, FUN_00405a04, FUN_0040bd3c, FUN_00706090, FUN_007c7db8, FUN_007ccc18, FUN_007cce00, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectChildStrExistsBaseNameByHandle(const gohandle: Integer; const
   csubbasename: String): Integer */

int __stdcall GetGameObjectChildStrExistsBaseNameByHandle(int gohandle,char *csubbasename)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_2c;
  undefined1 *puStack_28;
  undefined1 *puStack_24;
  undefined4 local_14;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  puStack_24 = &stack0xfffffffc;
  local_8 = 0;
  local_c = 0;
  local_10 = 0;
  local_14 = 0;
  puStack_28 = &LAB_006531d7;
  uStack_2c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_2c;
  uVar3 = GetDMScriptRoot();
  iVar4 = FUN_00706090(uVar3,gohandle);
  local_8 = 0;
  uVar3 = local_8;
  if (iVar4 != 0) {
    iVar5 = FUN_007ccc18(iVar4);
    iVar5 = iVar5 + -1;
    uVar3 = local_8;
    if (-1 < iVar5) {
      do {
        uVar3 = FUN_007cce00(iVar4,iVar5);
        FUN_007c7db8(uVar3,&local_10);
        FUN_0040bd3c(local_10,&local_c);
        uVar2 = local_c;
        FUN_0040bd3c(csubbasename,&local_14);
        iVar6 = FUN_00405a04(local_14,uVar2);
        if (0 < iVar6) break;
        iVar5 = iVar5 + -1;
        uVar3 = local_8;
      } while (iVar5 != -1);
    }
  }
  local_8 = uVar3;
  puVar1 = puStack_24;
  *in_FS_OFFSET = uStack_2c;
  puStack_24 = &LAB_006531de;
  puStack_28 = (undefined1 *)0x6531d6;
  iVar4 = FUN_00405424(&local_14,3,puVar1);
  return iVar4;
}


// ====================================================================== //
// addr:      0064de18
// name:      GetGameObjectCollidedFrontFriendsCountByHandle
// signature: DWS-native: function GetGameObjectCollidedFrontFriendsCountByHandle(gohandle: Integer): Integer
// body_size: 33
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007ce6cc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectCollidedFrontFriendsCountByHandle(gohandle: Integer): Integer
    */

int __stdcall GetGameObjectCollidedFrontFriendsCountByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007ce6cc();
  }
  return iVar2;
}


// ====================================================================== //
// addr:      0064caac
// name:      GetGameObjectCollidedGOHandleByHandle
// signature: DWS-native: function GetGameObjectCollidedGOHandleByHandle(gohandle: Integer; index: Integer): Integer
// body_size: 42
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007ce3cc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectCollidedGOHandleByHandle(gohandle: Integer; index: Integer):
   Integer */

int __stdcall GetGameObjectCollidedGOHandleByHandle(int gohandle,int index)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007ce3cc(iVar2,index);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      0064ddd0
// name:      GetGameObjectCollidedMySTOCountByHandle
// signature: DWS-native: function GetGameObjectCollidedMySTOCountByHandle(gohandle: Integer): Integer
// body_size: 33
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007ce744, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectCollidedMySTOCountByHandle(gohandle: Integer): Integer */

int __stdcall GetGameObjectCollidedMySTOCountByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007ce744();
  }
  return iVar2;
}


// ====================================================================== //
// addr:      0064d3cc
// name:      GetGameObjectCollidedStateNameByHandle
// signature: DWS-native: function GetGameObjectCollidedStateNameByHandle(gohandle: Integer): String
// body_size: 51
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00706090, FUN_007ce430, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectCollidedStateNameByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectCollidedStateNameByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(gohandle);
  }
  else {
    pcVar3 = (char *)FUN_007ce430(iVar2,gohandle);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      0064ee14
// name:      GetGameObjectCollidedTagByHandle
// signature: DWS-native: function GetGameObjectCollidedTagByHandle(gohandle: Integer):Integer
// body_size: 34
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectCollidedTagByHandle(gohandle: Integer):Integer */

int __stdcall GetGameObjectCollidedTagByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0x170);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      0064bd34
// name:      GetGameObjectCountChildByHandle
// signature: DWS-native: function GetGameObjectCountChildByHandle(gohandle: Integer): Integer
// body_size: 33
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007ccc18, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectCountChildByHandle(gohandle: Integer): Integer */

int __stdcall GetGameObjectCountChildByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007ccc18();
  }
  return iVar2;
}


// ====================================================================== //
// addr:      0064ca5c
// name:      GetGameObjectCountCollidedObjectsByHandle
// signature: DWS-native: function GetGameObjectCountCollidedObjectsByHandle(gohandle: Integer): Integer
// body_size: 33
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007ce3c0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectCountCollidedObjectsByHandle(gohandle: Integer): Integer */

int __stdcall GetGameObjectCountCollidedObjectsByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007ce3c0();
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006537bc
// name:      GetGameObjectCountInTLFAnimationBehaviour
// signature: DWS-native: function GetGameObjectCountInTLFAnimationBehaviour(const gohandle: Integer): Integer
// body_size: 78
// callers (0): (none)
// callees (6): FUN_004c4ba0, FUN_004cc3e4, FUN_004cc40c, FUN_00622824, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectCountInTLFAnimationBehaviour(const gohandle: Integer): Integer
    */

int __stdcall GetGameObjectCountInTLFAnimationBehaviour(int gohandle)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 == 0) {
    iVar3 = 0;
  }
  else {
    cVar1 = FUN_004cc40c(iVar3);
    if (cVar1 == '\0') {
      iVar3 = 0;
    }
    else {
      uVar2 = FUN_004cc3e4(iVar3);
      iVar3 = FUN_004c4ba0(uVar2,&PTR_FUN_00612d94);
    }
    if (iVar3 == 0) {
      iVar3 = 0;
    }
    else {
      iVar3 = FUN_00622824();
    }
  }
  return iVar3;
}


// ====================================================================== //
// addr:      00653474
// name:      GetGameObjectCountInTLFAnimationChildrenBehaviour
// signature: DWS-native: function GetGameObjectCountInTLFAnimationChildrenBehaviour(const gohandle: Integer): Integer
// body_size: 78
// callers (0): (none)
// callees (6): FUN_004c4ba0, FUN_004cc3e4, FUN_004cc40c, FUN_006256ec, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectCountInTLFAnimationChildrenBehaviour(const gohandle: Integer):
   Integer */

int __stdcall GetGameObjectCountInTLFAnimationChildrenBehaviour(int gohandle)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 == 0) {
    iVar3 = 0;
  }
  else {
    cVar1 = FUN_004cc40c(iVar3);
    if (cVar1 == '\0') {
      iVar3 = 0;
    }
    else {
      uVar2 = FUN_004cc3e4(iVar3);
      iVar3 = FUN_004c4ba0(uVar2,&PTR_FUN_006130ec);
    }
    if (iVar3 == 0) {
      iVar3 = 0;
    }
    else {
      iVar3 = FUN_006256ec();
    }
  }
  return iVar3;
}


// ====================================================================== //
// addr:      00656004
// name:      GetGameObjectCurrentFrameBlendByHandle
// signature: DWS-native: function GetGameObjectCurrentFrameBlendByHandle(const gohandle: Integer): Integer
// body_size: 33
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007c774c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectCurrentFrameBlendByHandle(const gohandle: Integer): Integer */

int __stdcall GetGameObjectCurrentFrameBlendByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007c774c();
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00645ce4
// name:      GetGameObjectCurrentFrameByHandle
// signature: DWS-native: function GetGameObjectCurrentFrameByHandle(gohandle: Integer): Integer
// body_size: 33
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007c772c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectCurrentFrameByHandle(gohandle: Integer): Integer */

int __stdcall GetGameObjectCurrentFrameByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007c772c();
  }
  return iVar2;
}


// ====================================================================== //
// addr:      0065213c
// name:      GetGameObjectCustomBoundingAABBByHandle
// signature: DWS-native: procedure GetGameObjectCustomBoundingAABBByHandle(const gohnd: Integer; var minx: Float; var miny: Float; var minz: Float; var maxx: Float; var maxy: Float; var maxz: Float)
// body_size: 146
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetGameObjectCustomBoundingAABBByHandle(const gohnd: Integer; var minx:
   Float; var miny: Float; var minz: Float; var maxx: Float; var maxy: Float; var maxz: Float) */

void __stdcall
GetGameObjectCustomBoundingAABBByHandle
          (int gohnd,float *minx,float *miny,float *minz,float *maxx,float *maxy,float *maxz)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohnd);
  if ((iVar3 != 0) &&
     (cVar1 = FUN_0040470c(*(undefined4 *)(iVar3 + 0x98),&DAT_0081eca4), cVar1 != '\0')) {
    iVar3 = *(int *)(iVar3 + 0x98);
    *minx = *(float *)(iVar3 + 0x34);
    *miny = *(float *)(iVar3 + 0x38);
    *minz = *(float *)(iVar3 + 0x3c);
    *maxx = *(float *)(iVar3 + 0x40);
    *maxy = *(float *)(iVar3 + 0x44);
    *maxz = *(float *)(iVar3 + 0x48);
    return;
  }
  *minx = 0.0;
  *miny = 0.0;
  *minz = 0.0;
  *maxx = 0.0;
  *maxy = 0.0;
  *maxz = 0.0;
  return;
}


// ====================================================================== //
// addr:      0065241c
// name:      GetGameObjectCustomBoundingSphereByHandle
// signature: DWS-native: function GetGameObjectCustomBoundingSphereByHandle(const gohnd: Integer): Float
// body_size: 73
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectCustomBoundingSphereByHandle(const gohnd: Integer): Float */

float __stdcall GetGameObjectCustomBoundingSphereByHandle(int gohnd)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohnd);
  if ((iVar3 != 0) &&
     (cVar1 = FUN_0040470c(*(undefined4 *)(iVar3 + 0x98),&DAT_0081eca4), cVar1 != '\0')) {
    return *(float *)(*(int *)(iVar3 + 0x98) + 0x4c);
  }
  return 0.0;
}


// ====================================================================== //
// addr:      006484a8
// name:      GetGameObjectCustomNameByHandle
// signature: DWS-native: function GetGameObjectCustomNameByHandle(gohandle: Integer): String
// body_size: 51
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00706090, FUN_007c7d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectCustomNameByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectCustomNameByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(gohandle);
  }
  else {
    pcVar3 = (char *)FUN_007c7d48(iVar2,gohandle);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      00648520
// name:      GetGameObjectCustomNameByIndex
// signature: DWS-native: function GetGameObjectCustomNameByIndex(const playername: String; index: Integer): String
// body_size: 92
// callers (0): (none)
// callees (6): FUN_00405400, FUN_0078e3e8, FUN_0078f90c, FUN_007c7d48, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function GetGameObjectCustomNameByIndex(const playername: String; index: Integer):
   String */

char * __stdcall GetGameObjectCustomNameByIndex(char *playername,int index)

{
  int iVar1;
  undefined4 uVar2;
  char *pcVar3;
  undefined4 in_stack_0000000c;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    GetDMScriptRoot();
    uVar2 = GetPlayersCollection();
    iVar1 = FUN_0078f90c(uVar2,index);
  }
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = FUN_0078e3e8(iVar1,in_stack_0000000c);
  }
  if (iVar1 == 0) {
    pcVar3 = (char *)FUN_00405400(playername);
  }
  else {
    pcVar3 = (char *)FUN_007c7d48(iVar1,playername);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      00656fd8
// name:      GetGameObjectD2ToCamByHandle
// signature: DWS-native: function GetGameObjectD2ToCamByHandle(const hnd: Integer): Float
// body_size: 57
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectD2ToCamByHandle(const hnd: Integer): Float */

float __stdcall GetGameObjectD2ToCamByHandle(int hnd)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,hnd);
  if ((iVar2 == 0) || (*(char *)(iVar2 + 0xa0) == '\0')) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = *(float *)(*(int *)(iVar2 + 0x98) + 0x60);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00656d40
// name:      GetGameObjectDecalHandleByHandle
// signature: DWS-native: function GetGameObjectDecalHandleByHandle(const gohnd: Integer): Integer
// body_size: 34
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectDecalHandleByHandle(const gohnd: Integer): Integer */

int __stdcall GetGameObjectDecalHandleByHandle(int gohnd)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0xd8);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00657830
// name:      GetGameObjectDefScalePropsByHandle
// signature: DWS-native: procedure GetGameObjectDefScalePropsByHandle(const gohnd: Integer; var x, y, z: Float; var rand: Boolean; var minfact, maxfact, deffact: Float)
// body_size: 177
// callers (0): (none)
// callees (3): FUN_00706090, FUN_00846754, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetGameObjectDefScalePropsByHandle(const gohnd: Integer; var x, y, z:
   Float; var rand: Boolean; var minfact, maxfact, deffact: Float) */

void __stdcall
GetGameObjectDefScalePropsByHandle
          (int gohnd,float *x,float y,float z,bool *rand,float *minfact,float maxfact,float deffact)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohnd);
  if ((iVar3 != 0) &&
     (cVar1 = FUN_00846754(*(int *)(iVar3 + 200),*(undefined4 *)(*(int *)(iVar3 + 200) + 0x40)),
     cVar1 != '\0')) {
    iVar3 = *(int *)(*(int *)(iVar3 + 200) + 0x40);
    *x = *(float *)(iVar3 + 0xc);
    *(undefined4 *)y = *(undefined4 *)(iVar3 + 0x10);
    *(undefined4 *)z = *(undefined4 *)(iVar3 + 0x14);
    *rand = *(bool *)(iVar3 + 0x18);
    *minfact = *(float *)(iVar3 + 0x1c);
    *(undefined4 *)maxfact = *(undefined4 *)(iVar3 + 0x20);
    *(undefined4 *)deffact = *(undefined4 *)(iVar3 + 0x24);
    return;
  }
  iVar3 = *(int *)(iVar3 + 0x50);
  *x = *(float *)(iVar3 + 0x1c);
  *(undefined4 *)y = *(undefined4 *)(iVar3 + 0x20);
  *(undefined4 *)z = *(undefined4 *)(iVar3 + 0x24);
  *rand = false;
  *minfact = 1.0;
  *(undefined4 *)maxfact = 0x3f800000;
  *(undefined4 *)deffact = 0x3f800000;
  return;
}


// ====================================================================== //
// addr:      0064ffac
// name:      GetGameObjectDefaultFrameAnimationCyclesNameByHandle
// signature: DWS-native: function GetGameObjectDefaultFrameAnimationCyclesNameByHandle(gohandle: Integer): String
// body_size: 73
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectDefaultFrameAnimationCyclesNameByHandle(gohandle: Integer):
   String */

char * __stdcall GetGameObjectDefaultFrameAnimationCyclesNameByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,in_stack_00000008);
  if ((iVar2 == 0) || (*(int *)(*(int *)(iVar2 + 200) + 0x3c) == 0)) {
    pcVar3 = (char *)FUN_00405400(gohandle);
  }
  else {
    pcVar3 = (char *)FUN_00405454(gohandle,*(undefined4 *)
                                            (*(int *)(*(int *)(iVar2 + 200) + 0x3c) + 0x14));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      0065650c
// name:      GetGameObjectDeferredFrameBlendByHandle
// signature: DWS-native: function GetGameObjectDeferredFrameBlendByHandle(const gohandle: Integer): Boolean
// body_size: 40
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectDeferredFrameBlendByHandle(const gohandle: Integer): Boolean */

bool __stdcall GetGameObjectDeferredFrameBlendByHandle(int gohandle)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(*(int *)(iVar3 + 0xa4) + 0x128);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      0065655c
// name:      GetGameObjectDeferredFramesByHandle
// signature: DWS-native: procedure GetGameObjectDeferredFramesByHandle(const gohandle: Integer; var defcurrentframe: Integer; var defstartframe: Integer; var defendframe: Integer)
// body_size: 90
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetGameObjectDeferredFramesByHandle(const gohandle: Integer; var
   defcurrentframe: Integer; var defstartframe: Integer; var defendframe: Integer) */

void __stdcall
GetGameObjectDeferredFramesByHandle
          (int gohandle,int *defcurrentframe,int *defstartframe,int *defendframe)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    *defcurrentframe = -1;
    *defstartframe = -1;
    *defendframe = -1;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0xa4);
    *defcurrentframe = *(int *)(iVar2 + 300);
    *defstartframe = *(int *)(iVar2 + 0x130);
    *defendframe = *(int *)(iVar2 + 0x134);
  }
  return;
}


// ====================================================================== //
// addr:      0064aa2c
// name:      GetGameObjectDelayExecuteStateNameByHandle
// signature: DWS-native: function GetGameObjectDelayExecuteStateNameByHandle(gohandle: Integer): String
// body_size: 70
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00706090, FUN_007c32ec, FUN_00863e74, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectDelayExecuteStateNameByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectDelayExecuteStateNameByHandle(int gohandle)

{
  undefined4 uVar1;
  char *pcVar2;
  undefined4 in_stack_00000008;
  
  FUN_00405400(gohandle);
  uVar1 = GetDMScriptRoot();
  pcVar2 = (char *)FUN_00706090(uVar1,in_stack_00000008);
  if ((pcVar2 != (char *)0x0) && (0 < *(int *)(pcVar2 + 0x17c))) {
    uVar1 = FUN_007c32ec(pcVar2);
    pcVar2 = (char *)FUN_00863e74(uVar1,*(int *)(pcVar2 + 0x17c) + -1,gohandle);
  }
  return pcVar2;
}


// ====================================================================== //
// addr:      0064dda0
// name:      GetGameObjectDepthUnderWaterByHandle
// signature: DWS-native: function GetGameObjectDepthUnderWaterByHandle(gohandle: Integer): Float
// body_size: 47
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007ce56c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectDepthUnderWaterByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectDepthUnderWaterByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = (float)FUN_007ce56c();
  }
  return fVar3;
}


// ====================================================================== //
// addr:      0064ecb0
// name:      GetGameObjectDirectionByHandle
// signature: DWS-native: procedure GetGameObjectDirectionByHandle(gohandle: Integer; var x: Float; var y: Float; var z: Float)
// body_size: 53
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetGameObjectDirectionByHandle(gohandle: Integer; var x: Float; var y:
   Float; var z: Float) */

void __stdcall GetGameObjectDirectionByHandle(int gohandle,float *x,float *y,float *z)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    iVar2 = *(int *)(iVar2 + 0x48);
    *x = *(float *)(iVar2 + 0x1c);
    *y = *(float *)(iVar2 + 0x20);
    *z = *(float *)(iVar2 + 0x24);
  }
  return;
}


// ====================================================================== //
// addr:      0064b118
// name:      GetGameObjectDistanceToByHandle
// signature: DWS-native: function GetGameObjectDistanceToByHandle(gohandle: Integer; togohandle: Integer): Float
// body_size: 77
// callers (0): (none)
// callees (3): FUN_004ca604, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectDistanceToByHandle(gohandle: Integer; togohandle: Integer):
   Float */

float __stdcall GetGameObjectDistanceToByHandle(int gohandle,int togohandle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  float fVar4;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    fVar4 = 0.0;
  }
  else {
    uVar1 = GetDMScriptRoot();
    iVar3 = FUN_00706090(uVar1,togohandle);
    if (iVar3 == 0) {
      fVar4 = 0.0;
    }
    else {
      fVar4 = (float)FUN_004ca604(iVar2,iVar3);
    }
  }
  return fVar4;
}


// ====================================================================== //
// addr:      0065618c
// name:      GetGameObjectEndFrameBlendByHandle
// signature: DWS-native: function GetGameObjectEndFrameBlendByHandle(const gohandle: Integer): Integer
// body_size: 40
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectEndFrameBlendByHandle(const gohandle: Integer): Integer */

int __stdcall GetGameObjectEndFrameBlendByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(*(int *)(iVar2 + 0xa4) + 0xcc);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00655f94
// name:      GetGameObjectEndFrameByHandle
// signature: DWS-native: function GetGameObjectEndFrameByHandle(const gohandle: Integer): Integer
// body_size: 33
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007c770c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectEndFrameByHandle(const gohandle: Integer): Integer */

int __stdcall GetGameObjectEndFrameByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007c770c();
  }
  return iVar2;
}


// ====================================================================== //
// addr:      0064dd04
// name:      GetGameObjectEnemyInCollisionListByHandle
// signature: DWS-native: function GetGameObjectEnemyInCollisionListByHandle(gohandle: Integer): Boolean
// body_size: 33
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007ce51c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectEnemyInCollisionListByHandle(gohandle: Integer): Boolean */

bool __stdcall GetGameObjectEnemyInCollisionListByHandle(int gohandle)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_007ce51c();
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006487b0
// name:      GetGameObjectEpsilonAngleByHandle
// signature: DWS-native: function GetGameObjectEpsilonAngleByHandle(gohandle: Integer): Float
// body_size: 50
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectEpsilonAngleByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectEpsilonAngleByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = *(float *)(*(int *)(iVar2 + 0xcc) + 0x40);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      006486f8
// name:      GetGameObjectEpsilonDistanceByHandle
// signature: DWS-native: function GetGameObjectEpsilonDistanceByHandle(gohandle: Integer): Float
// body_size: 50
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectEpsilonDistanceByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectEpsilonDistanceByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = *(float *)(*(int *)(iVar2 + 0xcc) + 0x3c);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00657740
// name:      GetGameObjectEulerFromMatrixByHandle
// signature: DWS-native: procedure GetGameObjectEulerFromMatrixByHandle(const gohnd: Integer; var turn, pitch, roll: Float)
// body_size: 106
// callers (0): (none)
// callees (6): FUN_004a5048, FUN_004a6520, FUN_004a70fc, FUN_004ca134, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetGameObjectEulerFromMatrixByHandle(const gohnd: Integer; var turn, pitch,
   roll: Float) */

void __stdcall GetGameObjectEulerFromMatrixByHandle(int gohnd,float *turn,float pitch,float roll)

{
  undefined4 uVar1;
  int iVar2;
  float10 in_ST0;
  float10 in_ST1;
  float10 in_ST2;
  undefined1 local_50 [12];
  undefined1 local_44 [64];
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if (iVar2 != 0) {
    FUN_004ca134(iVar2,local_44);
    FUN_004a5048(local_44);
    FUN_004a70fc(local_44,local_50,0);
    FUN_004a6520();
    *turn = (float)in_ST0;
    FUN_004a6520();
    *(float *)pitch = (float)in_ST1;
    FUN_004a6520();
    *(float *)roll = (float)in_ST2;
  }
  return;
}


// ====================================================================== //
// addr:      00655930
// name:      GetGameObjectExistPlayerInRadiusByHandle
// signature: DWS-native: function GetGameObjectExistPlayerInRadiusByHandle(const gohandle, toplayerhnd: Integer; const rad: Float): Boolean
// body_size: 171
// callers (0): (none)
// callees (7): FUN_004a396c, FUN_004ca428, FUN_00706090, FUN_00706180, FUN_0078e3e8, FUN_0078edec, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectExistPlayerInRadiusByHandle(const gohandle, toplayerhnd:
   Integer; const rad: Float): Boolean */

bool __stdcall GetGameObjectExistPlayerInRadiusByHandle(int gohandle,int toplayerhnd,float rad)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  float10 in_ST0;
  float10 in_ST1;
  float10 in_ST2;
  float10 in_ST3;
  float10 in_ST4;
  float10 in_ST5;
  float10 in_ST6;
  float10 fVar4;
  undefined1 local_38 [16];
  undefined1 local_28 [16];
  int local_18;
  float local_14;
  float local_10;
  int local_c;
  undefined1 local_5;
  
  local_5 = 0;
  uVar1 = GetDMScriptRoot();
  local_c = FUN_00706090(uVar1,gohandle);
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,toplayerhnd);
  if ((local_c != 0) && (iVar2 != 0)) {
    local_10 = rad * rad;
    fVar4 = in_ST6;
    iVar3 = FUN_0078edec(iVar2);
    if (-1 < iVar3 + -1) {
      local_18 = 0;
      do {
        uVar1 = FUN_0078e3e8(iVar2,local_18);
        FUN_004ca428(uVar1,local_28);
        FUN_004ca428(local_c,local_38);
        FUN_004a396c(local_38,local_28);
        local_14 = (float)in_ST0;
        if (local_14 < local_10) {
          return true;
        }
        local_18 = local_18 + 1;
        iVar3 = iVar3 + -1;
        in_ST0 = in_ST1;
        in_ST1 = in_ST2;
        in_ST2 = in_ST3;
        in_ST3 = in_ST4;
        in_ST4 = in_ST5;
        in_ST5 = in_ST6;
        in_ST6 = fVar4;
      } while (iVar3 != 0);
    }
  }
  return (bool)local_5;
}


// ====================================================================== //
// addr:      0064ba74
// name:      GetGameObjectFBAnimationCycleNameByHandle
// signature: DWS-native: function GetGameObjectFBAnimationCycleNameByHandle(gohandle: Integer): String
// body_size: 55
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00706090, FUN_0086f66c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectFBAnimationCycleNameByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectFBAnimationCycleNameByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(gohandle);
  }
  else {
    pcVar3 = (char *)FUN_0086f66c(*(undefined4 *)(iVar2 + 0xd4),gohandle);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      0064dc14
// name:      GetGameObjectFeedBackPlayedByHandle
// signature: DWS-native: function GetGameObjectFeedBackPlayedByHandle(gohandle: Integer): Boolean
// body_size: 42
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectFeedBackPlayedByHandle(gohandle: Integer): Boolean */

bool __stdcall GetGameObjectFeedBackPlayedByHandle(int gohandle)

{
  bool bVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if ((iVar3 == 0) || (*(int *)(*(int *)(iVar3 + 0xd4) + 0x28) == 0)) {
    bVar1 = false;
  }
  else {
    bVar1 = true;
  }
  return bVar1;
}


// ====================================================================== //
// addr:      0064c2ec
// name:      GetGameObjectFloatValueByHandle
// signature: DWS-native: function GetGameObjectFloatValueByHandle(gohandle: Integer; const key: String): Float
// body_size: 68
// callers (0): (none)
// callees (5): FUN_00706090, FUN_007c32ec, FUN_007c330c, FUN_00863fdc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectFloatValueByHandle(gohandle: Integer; const key: String): Float
    */

float __stdcall GetGameObjectFloatValueByHandle(int gohandle,char *key)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  fVar3 = 0.0;
  if (iVar2 != 0) {
    fVar3 = (float)FUN_007c330c(iVar2);
    if (SUB41(fVar3,0) != '\0') {
      uVar1 = FUN_007c32ec(iVar2);
      fVar3 = (float)FUN_00863fdc(uVar1,key);
    }
  }
  return fVar3;
}


// ====================================================================== //
// addr:      0064cfac
// name:      GetGameObjectFloatValueIndByHandle
// signature: DWS-native: function GetGameObjectFloatValueIndByHandle(gohandle: Integer; index: Integer): Float
// body_size: 59
// callers (0): (none)
// callees (4): FUN_00706090, FUN_007c32ec, FUN_00864238, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectFloatValueIndByHandle(gohandle: Integer; index: Integer): Float
    */

float __stdcall GetGameObjectFloatValueIndByHandle(int gohandle,int index)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    uVar1 = FUN_007c32ec(iVar2);
    fVar3 = (float)FUN_00864238(uVar1,index);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      006562b0
// name:      GetGameObjectFrameAnimationDataByHandle
// signature: DWS-native: function GetGameObjectFrameAnimationDataByHandle(const gohandle: Integer; const name: String; var startframe: Integer; var endframe: Integer): Boolean
// body_size: 128
// callers (0): (none)
// callees (4): FUN_005515a8, FUN_00706090, FUN_007c76a8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectFrameAnimationDataByHandle(const gohandle: Integer; const name:
   String; var startframe: Integer; var endframe: Integer): Boolean */

bool __stdcall
GetGameObjectFrameAnimationDataByHandle(int gohandle,char *name,int *startframe,int *endframe)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (((iVar2 != 0) && (iVar3 = FUN_007c76a8(iVar2), iVar3 != 0)) &&
     (iVar3 = FUN_007c76a8(iVar2), *(int *)(iVar3 + 0x120) != 0)) {
    iVar2 = FUN_007c76a8(iVar2);
    iVar2 = FUN_005515a8(*(undefined4 *)(iVar2 + 0x120),name);
    if (iVar2 != 0) {
      *startframe = *(int *)(iVar2 + 0x10);
      *endframe = *(int *)(iVar2 + 0x14);
      return true;
    }
    *startframe = 0;
    *endframe = 0;
    return false;
  }
  *startframe = 0;
  *endframe = 0;
  return false;
}


// ====================================================================== //
// addr:      00645ba8
// name:      GetGameObjectFrameAnimationNameByHandle
// signature: DWS-native: function GetGameObjectFrameAnimationNameByHandle(gohandle: Integer): String
// body_size: 51
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00706090, FUN_007c7898, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectFrameAnimationNameByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectFrameAnimationNameByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(gohandle);
  }
  else {
    pcVar3 = (char *)FUN_007c7898(iVar2,gohandle);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      00650250
// name:      GetGameObjectFrameAnimationSynchronizeOptionByHandle
// signature: DWS-native: function GetGameObjectFrameAnimationSynchronizeOptionByHandle(gohandle: Integer): Integer
// body_size: 53
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectFrameAnimationSynchronizeOptionByHandle(gohandle: Integer):
   Integer */

int __stdcall GetGameObjectFrameAnimationSynchronizeOptionByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  uint uVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if ((iVar2 == 0) || (*(int *)(*(int *)(iVar2 + 200) + 0x3c) == 0)) {
    uVar3 = 0;
  }
  else {
    uVar3 = (uint)*(byte *)(*(int *)(*(int *)(iVar2 + 200) + 0x3c) + 0x11);
  }
  return uVar3;
}


// ====================================================================== //
// addr:      0064cd24
// name:      GetGameObjectFromGroupDirectionXByHandle
// signature: DWS-native: function GetGameObjectFromGroupDirectionXByHandle(gohandle: Integer): Float
// body_size: 56
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00706090, FUN_007cc15c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectFromGroupDirectionXByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectFromGroupDirectionXByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  float local_14 [4];
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  fVar3 = 0.0;
  if (iVar2 != 0) {
    GetDMScriptRoot();
    uVar1 = FUN_00705d38();
    FUN_007cc15c(uVar1,local_14);
    fVar3 = local_14[0];
  }
  return fVar3;
}


// ====================================================================== //
// addr:      0064cd5c
// name:      GetGameObjectFromGroupDirectionYByHandle
// signature: DWS-native: function GetGameObjectFromGroupDirectionYByHandle(gohandle: Integer): Float
// body_size: 56
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00706090, FUN_007cc15c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectFromGroupDirectionYByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectFromGroupDirectionYByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  undefined1 local_14 [4];
  float local_10;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  fVar3 = 0.0;
  if (iVar2 != 0) {
    GetDMScriptRoot();
    uVar1 = FUN_00705d38();
    FUN_007cc15c(uVar1,local_14);
    fVar3 = local_10;
  }
  return fVar3;
}


// ====================================================================== //
// addr:      0064cd94
// name:      GetGameObjectFromGroupDirectionZByHandle
// signature: DWS-native: function GetGameObjectFromGroupDirectionZByHandle(gohandle: Integer): Float
// body_size: 56
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00706090, FUN_007cc15c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectFromGroupDirectionZByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectFromGroupDirectionZByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  undefined1 local_14 [8];
  float local_c;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  fVar3 = 0.0;
  if (iVar2 != 0) {
    GetDMScriptRoot();
    uVar1 = FUN_00705d38();
    FUN_007cc15c(uVar1,local_14);
    fVar3 = local_c;
  }
  return fVar3;
}


// ====================================================================== //
// addr:      0064bd80
// name:      GetGameObjectGOHandleChildByBaseName
// signature: DWS-native: function GetGameObjectGOHandleChildByBaseName(gohandle: Integer; const arace: String; const abase: String): Integer
// body_size: 45
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007ccc28, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectGOHandleChildByBaseName(gohandle: Integer; const arace: String;
   const abase: String): Integer */

int __stdcall GetGameObjectGOHandleChildByBaseName(int gohandle,char *arace,char *abase)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  iVar3 = 0;
  if (iVar2 != 0) {
    iVar3 = FUN_007ccc28(iVar2,arace,abase,1);
  }
  return iVar3;
}


// ====================================================================== //
// addr:      0064bdb0
// name:      GetGameObjectGOHandleChildByCustomName
// signature: DWS-native: function GetGameObjectGOHandleChildByCustomName(gohandle: Integer; const aname: String): Integer
// body_size: 42
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007ccd38, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectGOHandleChildByCustomName(gohandle: Integer; const aname:
   String): Integer */

int __stdcall GetGameObjectGOHandleChildByCustomName(int gohandle,char *aname)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  iVar3 = 0;
  if (iVar2 != 0) {
    iVar3 = FUN_007ccd38(iVar2,aname,1);
  }
  return iVar3;
}


// ====================================================================== //
// addr:      0064bd58
// name:      GetGameObjectGOHandleChildByHandle
// signature: DWS-native: function GetGameObjectGOHandleChildByHandle(gohandle: Integer; index: Integer): Integer
// body_size: 40
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007cce00, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectGOHandleChildByHandle(gohandle: Integer; index: Integer):
   Integer */

int __stdcall GetGameObjectGOHandleChildByHandle(int gohandle,int index)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  iVar3 = 0;
  if (iVar2 != 0) {
    iVar3 = FUN_007cce00(iVar2,index);
  }
  return iVar3;
}


// ====================================================================== //
// addr:      0064c330
// name:      GetGameObjectGrHandleByHandle
// signature: DWS-native: function GetGameObjectGrHandleByHandle(gohandle: Integer): Integer
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007b03c0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectGrHandleByHandle(gohandle: Integer): Integer */

int __stdcall GetGameObjectGrHandleByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007b03c0(*(undefined4 *)(iVar2 + 0xac));
  }
  return iVar2;
}


// ====================================================================== //
// addr:      0064ae0c
// name:      GetGameObjectGroupNameByHandle
// signature: DWS-native: function GetGameObjectGroupNameByHandle(gohandle: Integer): String
// body_size: 51
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00706090, FUN_007c73a8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectGroupNameByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectGroupNameByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(gohandle);
  }
  else {
    pcVar3 = (char *)FUN_007c73a8(iVar2,gohandle);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      0064e688
// name:      GetGameObjectHandleByCustomName
// signature: DWS-native: function GetGameObjectHandleByCustomName(const name: String; plhandle: Integer): Integer
// body_size: 42
// callers (0): (none)
// callees (3): FUN_00706180, FUN_0078e3f4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectHandleByCustomName(const name: String; plhandle: Integer):
   Integer */

int __stdcall GetGameObjectHandleByCustomName(char *name,int plhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_0078e3f4(iVar2,name);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      0064e6b4
// name:      GetGameObjectHandleByIndex
// signature: DWS-native: function GetGameObjectHandleByIndex(index: Integer; plhandle: Integer): Integer
// body_size: 42
// callers (0): (none)
// callees (3): FUN_00706180, FUN_0078e3e8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectHandleByIndex(index: Integer; plhandle: Integer): Integer */

int __stdcall GetGameObjectHandleByIndex(int index,int plhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_0078e3e8(iVar2,index);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      0064eef4
// name:      GetGameObjectHandleByUniqueId
// signature: DWS-native: function GetGameObjectHandleByUniqueId(uniqueid: Integer): Integer
// body_size: 26
// callers (0): (none)
// callees (2): FUN_0078fa24, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectHandleByUniqueId(uniqueid: Integer): Integer */

int __stdcall GetGameObjectHandleByUniqueId(int uniqueid)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_0078fa24(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x60),uniqueid);
  return iVar1;
}


// ====================================================================== //
// addr:      00650300
// name:      GetGameObjectInLoadStateNameByHandle
// signature: DWS-native: function GetGameObjectInLoadStateNameByHandle(gohandle: Integer): String
// body_size: 61
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectInLoadStateNameByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectInLoadStateNameByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(gohandle);
  }
  else {
    pcVar3 = (char *)FUN_00405454(gohandle,*(undefined4 *)
                                            (*(int *)(*(int *)(iVar2 + 200) + 0x28) + 0x38));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      0064e6e0
// name:      GetGameObjectIndexByHandle
// signature: DWS-native: function GetGameObjectIndexByHandle(gohandle: Integer): Integer
// body_size: 42
// callers (0): (none)
// callees (3): FUN_00706090, FUN_0078edf8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectIndexByHandle(gohandle: Integer): Integer */

int __stdcall GetGameObjectIndexByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    iVar2 = -1;
  }
  else {
    iVar2 = FUN_0078edf8(*(undefined4 *)(iVar2 + 0xa8),iVar2);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      0064c274
// name:      GetGameObjectIntValueByHandle
// signature: DWS-native: function GetGameObjectIntValueByHandle(gohandle: Integer; const key: String): Integer
// body_size: 58
// callers (0): (none)
// callees (5): FUN_00706090, FUN_007c32ec, FUN_007c330c, FUN_0086409c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectIntValueByHandle(gohandle: Integer; const key: String): Integer
    */

int __stdcall GetGameObjectIntValueByHandle(int gohandle,char *key)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if ((iVar3 != 0) && (cVar1 = FUN_007c330c(iVar3), cVar1 != '\0')) {
    uVar2 = FUN_007c32ec(iVar3);
    iVar3 = FUN_0086409c(uVar2,key);
    return iVar3;
  }
  return 0;
}


// ====================================================================== //
// addr:      0064cf34
// name:      GetGameObjectIntValueIndByHandle
// signature: DWS-native: function GetGameObjectIntValueIndByHandle(gohandle: Integer; index: Integer): Integer
// body_size: 58
// callers (0): (none)
// callees (5): FUN_00706090, FUN_007c32ec, FUN_007c330c, FUN_008642f8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectIntValueIndByHandle(gohandle: Integer; index: Integer): Integer
    */

int __stdcall GetGameObjectIntValueIndByHandle(int gohandle,int index)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if ((iVar3 != 0) && (cVar1 = FUN_007c330c(iVar3), cVar1 != '\0')) {
    uVar2 = FUN_007c32ec(iVar3);
    iVar3 = FUN_008642f8(uVar2,index);
    return iVar3;
  }
  return 0;
}


// ====================================================================== //
// addr:      00655e74
// name:      GetGameObjectIntervalFactorByHandle
// signature: DWS-native: function GetGameObjectIntervalFactorByHandle(const gohandle: Integer): Float
// body_size: 53
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectIntervalFactorByHandle(const gohandle: Integer): Float */

float __stdcall GetGameObjectIntervalFactorByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = *(float *)(*(int *)(iVar2 + 0xa4) + 0xf8);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      0064d078
// name:      GetGameObjectKeyNameIndByHandle
// signature: DWS-native: function GetGameObjectKeyNameIndByHandle(gohandle: Integer; index: Integer): String
// body_size: 59
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00706090, FUN_007c32ec, FUN_00864484, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectKeyNameIndByHandle(gohandle: Integer; index: Integer): String
    */

char * __stdcall GetGameObjectKeyNameIndByHandle(int gohandle,int index)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_0000000c;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,index);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(gohandle);
  }
  else {
    uVar1 = FUN_007c32ec(iVar2);
    pcVar3 = (char *)FUN_00864484(uVar1,in_stack_0000000c,gohandle);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      0064be04
// name:      GetGameObjectLODActorNameByHandle
// signature: DWS-native: function GetGameObjectLODActorNameByHandle(gohandle: Integer): String
// body_size: 38
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007c74c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectLODActorNameByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectLODActorNameByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,in_stack_00000008);
  pcVar3 = (char *)0x0;
  if (iVar2 != 0) {
    pcVar3 = (char *)FUN_007c74c8(iVar2,gohandle);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      0064c09c
// name:      GetGameObjectLODActorNameExistsByHandle
// signature: DWS-native: function GetGameObjectLODActorNameExistsByHandle(gohandle: Integer; const inputstr: String): Boolean
// body_size: 124
// callers (0): (none)
// callees (6): FUN_00405424, FUN_00405a04, FUN_0040bd3c, FUN_00706090, FUN_007c74c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectLODActorNameExistsByHandle(gohandle: Integer; const inputstr:
   String): Boolean */

bool __stdcall GetGameObjectLODActorNameExistsByHandle(int gohandle,char *inputstr)

{
  undefined1 *puVar1;
  undefined1 uVar2;
  undefined4 uVar3;
  int iVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_24;
  undefined1 *puStack_20;
  undefined1 *puStack_1c;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  puStack_1c = &stack0xfffffffc;
  local_8 = 0;
  local_c = 0;
  local_10 = 0;
  puStack_20 = &LAB_0064c118;
  uStack_24 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_24;
  uVar3 = GetDMScriptRoot();
  iVar4 = FUN_00706090(uVar3,gohandle);
  if (iVar4 != 0) {
    FUN_007c74c8(iVar4,&local_c);
    FUN_0040bd3c(local_c,&local_8);
    uVar3 = local_8;
    FUN_0040bd3c(inputstr,&local_10);
    FUN_00405a04(local_10,uVar3);
  }
  puVar1 = puStack_1c;
  *in_FS_OFFSET = uStack_24;
  puStack_1c = &LAB_0064c11f;
  puStack_20 = (undefined1 *)0x64c117;
  uVar2 = FUN_00405424(&local_10,3,puVar1);
  return (bool)uVar2;
}


// ====================================================================== //
// addr:      006577ac
// name:      GetGameObjectLibMaterialByHandle
// signature: DWS-native: function GetGameObjectLibMaterialByHandle(const gohnd: Integer): Integer
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007ccf9c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectLibMaterialByHandle(const gohnd: Integer): Integer */

int __stdcall GetGameObjectLibMaterialByHandle(int gohnd)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007ccf9c(iVar2);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006b1ae0
// name:      GetGameObjectListByIndex
// signature: DWS-native: function GetGameObjectListByIndex(index: Integer): Integer
// body_size: 48
// callers (0): (none)
// callees (2): FUN_0089df30, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectListByIndex(index: Integer): Integer */

int __stdcall GetGameObjectListByIndex(int index)

{
  int iVar1;
  
  if ((-1 < index) && (iVar1 = GetDMScriptRoot(), index < *(int *)(*(int *)(iVar1 + 100) + 0xc))) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_0089df30(*(undefined4 *)(iVar1 + 100),index);
    return iVar1;
  }
  return 0;
}


// ====================================================================== //
// addr:      006b1b10
// name:      GetGameObjectListCount
// signature: DWS-native: function GetGameObjectListCount(): Integer
// body_size: 12
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectListCount(): Integer */

int __stdcall GetGameObjectListCount(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return *(int *)(*(int *)(iVar1 + 100) + 0xc);
}


// ====================================================================== //
// addr:      00645f30
// name:      GetGameObjectMaterialNameByHandle
// signature: DWS-native: function GetGameObjectMaterialNameByHandle(gohandle: Integer): String
// body_size: 66
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00568c70, FUN_00706090, FUN_007c7ca4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMaterialNameByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectMaterialNameByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  char *pcVar4;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,in_stack_00000008);
  if ((iVar2 != 0) && (iVar3 = FUN_00568c70(*(undefined4 *)(iVar2 + 0xa4)), iVar3 != 0)) {
    pcVar4 = (char *)FUN_007c7ca4(iVar2,gohandle);
    return pcVar4;
  }
  pcVar4 = (char *)FUN_00405400(gohandle);
  return pcVar4;
}


// ====================================================================== //
// addr:      00656074
// name:      GetGameObjectMaxFrameBlendByHandle
// signature: DWS-native: function GetGameObjectMaxFrameBlendByHandle(const gohandle: Integer): Integer
// body_size: 40
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMaxFrameBlendByHandle(const gohandle: Integer): Integer */

int __stdcall GetGameObjectMaxFrameBlendByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(*(int *)(iVar2 + 0xa4) + 0xc0);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006560c4
// name:      GetGameObjectMinFrameBlendByHandle
// signature: DWS-native: function GetGameObjectMinFrameBlendByHandle(const gohandle: Integer): Integer
// body_size: 40
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMinFrameBlendByHandle(const gohandle: Integer): Integer */

int __stdcall GetGameObjectMinFrameBlendByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(*(int *)(iVar2 + 0xa4) + 0xc4);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00652ca8
// name:      GetGameObjectMoveRelativeQuarterByHandle
// signature: DWS-native: function GetGameObjectMoveRelativeQuarterByHandle(const gohandle: Integer): Integer
// body_size: 46
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007d5d0c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMoveRelativeQuarterByHandle(const gohandle: Integer): Integer
    */

int __stdcall GetGameObjectMoveRelativeQuarterByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  uint uVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    uVar3 = 0;
  }
  else {
    uVar3 = FUN_007d5d0c(*(undefined4 *)(iVar2 + 0xcc));
    uVar3 = uVar3 & 0x7f;
  }
  return uVar3;
}


// ====================================================================== //
// addr:      00655884
// name:      GetGameObjectNearestToPlayerByHandle
// signature: DWS-native: function GetGameObjectNearestToPlayerByHandle(const gohandle: Integer; toplayerhnd: Integer): Integer
// body_size: 172
// callers (0): (none)
// callees (7): FUN_004a396c, FUN_004ca428, FUN_00706090, FUN_00706180, FUN_0078e3e8, FUN_0078edec, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectNearestToPlayerByHandle(const gohandle: Integer; toplayerhnd:
   Integer): Integer */

int __stdcall GetGameObjectNearestToPlayerByHandle(int gohandle,int toplayerhnd)

{
  undefined4 uVar1;
  int iVar2;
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
  undefined1 local_38 [16];
  undefined1 local_28 [16];
  int local_18;
  float local_14;
  float local_10;
  int local_c;
  int local_8;
  
  local_8 = 0;
  uVar1 = GetDMScriptRoot();
  local_18 = FUN_00706090(uVar1,gohandle);
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,toplayerhnd);
  if ((local_18 != 0) && (iVar2 != 0)) {
    local_10 = 3.4e+38;
    iVar3 = FUN_0078edec(iVar2);
    if (-1 < iVar3 + -1) {
      local_c = 0;
      do {
        iVar4 = FUN_0078e3e8(iVar2,local_c);
        FUN_004ca428(iVar4,local_28);
        FUN_004ca428(local_18,local_38);
        FUN_004a396c(local_38,local_28);
        local_14 = (float)in_ST0;
        if (local_14 < local_10) {
          local_10 = local_14;
          local_8 = iVar4;
        }
        local_c = local_c + 1;
        iVar3 = iVar3 + -1;
        in_ST0 = in_ST1;
        in_ST1 = in_ST2;
        in_ST2 = in_ST3;
        in_ST3 = in_ST4;
        in_ST4 = in_ST5;
        in_ST5 = in_ST6;
        in_ST6 = in_ST7;
      } while (iVar3 != 0);
    }
  }
  return local_8;
}


// ====================================================================== //
// addr:      00648bf4
// name:      GetGameObjectOffsetYByHandle
// signature: DWS-native: function GetGameObjectOffsetYByHandle(const gohandle: Integer): Float
// body_size: 45
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007ca844, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectOffsetYByHandle(const gohandle: Integer): Float */

float __stdcall GetGameObjectOffsetYByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = (float)FUN_007ca844();
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00655248
// name:      GetGameObjectOrientationByHandle
// signature: DWS-native: procedure GetGameObjectOrientationByHandle(gohandle: Integer; var up_x: Float; var up_y: Float; var up_z: Float; var dir_x: Float; var dir_y: Float; var dir_z: Float)
// body_size: 127
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetGameObjectOrientationByHandle(gohandle: Integer; var up_x: Float; var
   up_y: Float; var up_z: Float; var dir_x: Float; var dir_y: Float; var dir_z: Float) */

void __stdcall
GetGameObjectOrientationByHandle
          (int gohandle,float *up_x,float *up_y,float *up_z,float *dir_x,float *dir_y,float *dir_z)

{
  int iVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 == 0) {
    *dir_x = 1.0;
    *dir_y = 0.0;
    *dir_z = 0.0;
    *up_x = 0.0;
    *up_y = 1.0;
    *up_z = 0.0;
  }
  else {
    iVar1 = *(int *)(iVar3 + 0x48);
    *dir_x = *(float *)(iVar1 + 0x1c);
    *dir_y = *(float *)(iVar1 + 0x20);
    *dir_z = *(float *)(iVar1 + 0x24);
    iVar3 = *(int *)(iVar3 + 0x4c);
    *up_x = *(float *)(iVar3 + 0x1c);
    *up_y = *(float *)(iVar3 + 0x20);
    *up_z = *(float *)(iVar3 + 0x24);
  }
  return;
}


// ====================================================================== //
// addr:      00656204
// name:      GetGameObjectOrignIntervalByHandle
// signature: DWS-native: function GetGameObjectOrignIntervalByHandle(const gohandle: Integer): Integer
// body_size: 45
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007c76a8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectOrignIntervalByHandle(const gohandle: Integer): Integer */

int __stdcall GetGameObjectOrignIntervalByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007c76a8(iVar2);
    iVar2 = *(int *)(iVar2 + 0x100);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006552c8
// name:      GetGameObjectParentHandle
// signature: DWS-native: function GetGameObjectParentHandle(gohandle: Integer): Integer
// body_size: 31
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectParentHandle(gohandle: Integer): Integer */

int __stdcall GetGameObjectParentHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0x58);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      0064b004
// name:      GetGameObjectPickedByHandle
// signature: DWS-native: function GetGameObjectPickedByHandle(gohandle: Integer): Boolean
// body_size: 34
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectPickedByHandle(gohandle: Integer): Boolean */

bool __stdcall GetGameObjectPickedByHandle(int gohandle)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 0x150);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00647424
// name:      GetGameObjectPitchAngleByHandle
// signature: DWS-native: function GetGameObjectPitchAngleByHandle(gohandle: Integer): Float
// body_size: 45
// callers (0): (none)
// callees (3): FUN_004cb5e4, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectPitchAngleByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectPitchAngleByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = (float)FUN_004cb5e4();
  }
  return fVar3;
}


// ====================================================================== //
// addr:      0064ac80
// name:      GetGameObjectPlayableObjectByHandle
// signature: DWS-native: function GetGameObjectPlayableObjectByHandle(gohandle: Integer): Boolean
// body_size: 33
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007c7eac, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectPlayableObjectByHandle(gohandle: Integer): Boolean */

bool __stdcall GetGameObjectPlayableObjectByHandle(int gohandle)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_007c7eac();
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      0064d61c
// name:      GetGameObjectPlayerHandleByHandle
// signature: DWS-native: function GetGameObjectPlayerHandleByHandle(gohandle: Integer): Integer
// body_size: 34
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectPlayerHandleByHandle(gohandle: Integer): Integer */

int __stdcall GetGameObjectPlayerHandleByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0xa8);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00648440
// name:      GetGameObjectPlayerNameByHandle
// signature: DWS-native: function GetGameObjectPlayerNameByHandle(gohandle: Integer): String
// body_size: 51
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00706090, FUN_007c7e58, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectPlayerNameByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectPlayerNameByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(gohandle);
  }
  else {
    pcVar3 = (char *)FUN_007c7e58(iVar2,gohandle);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      0064dd4c
// name:      GetGameObjectPositionInWaterByHandle
// signature: DWS-native: function GetGameObjectPositionInWaterByHandle(gohandle: Integer): Boolean
// body_size: 33
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007ce60c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectPositionInWaterByHandle(gohandle: Integer): Boolean */

bool __stdcall GetGameObjectPositionInWaterByHandle(int gohandle)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_007ce60c();
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006477dc
// name:      GetGameObjectPositionXByHandle
// signature: DWS-native: function GetGameObjectPositionXByHandle(gohandle: Integer): Float
// body_size: 45
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectPositionXByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectPositionXByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = *(float *)(*(int *)(iVar2 + 0x44) + 0x1c);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00646abc
// name:      GetGameObjectPositionYByHandle
// signature: DWS-native: function GetGameObjectPositionYByHandle(gohandle: Integer): Float
// body_size: 45
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectPositionYByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectPositionYByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = *(float *)(*(int *)(iVar2 + 0x44) + 0x20);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00646aec
// name:      GetGameObjectPositionZByHandle
// signature: DWS-native: function GetGameObjectPositionZByHandle(gohandle: Integer): Float
// body_size: 45
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectPositionZByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectPositionZByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = *(float *)(*(int *)(iVar2 + 0x44) + 0x24);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      0064f08c
// name:      GetGameObjectPrevStatesTagByHandle
// signature: DWS-native: function GetGameObjectPrevStatesTagByHandle(gohandle: Integer): Integer
// body_size: 34
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectPrevStatesTagByHandle(gohandle: Integer): Integer */

int __stdcall GetGameObjectPrevStatesTagByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0x18c);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00657014
// name:      GetGameObjectProgressLastTimeByHandle
// signature: DWS-native: function GetGameObjectProgressLastTimeByHandle(const hnd: Integer): Float
// body_size: 46
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectProgressLastTimeByHandle(const hnd: Integer): Float */

float __stdcall GetGameObjectProgressLastTimeByHandle(int hnd)

{
  undefined4 uVar1;
  float fVar2;
  
  uVar1 = GetDMScriptRoot();
  fVar2 = (float)FUN_00706090(uVar1,hnd);
  if (fVar2 == 0.0) {
    fVar2 = 0.0;
  }
  return fVar2;
}


// ====================================================================== //
// addr:      0064c3e8
// name:      GetGameObjectQuarterDistanceByHandleToPoint
// signature: DWS-native: function GetGameObjectQuarterDistanceByHandleToPoint(gohandle: Integer; x, y, z: Float): Float
// body_size: 115
// callers (0): (none)
// callees (6): FUN_004a5758, FUN_004a5810, FUN_004ca410, FUN_004ca428, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectQuarterDistanceByHandleToPoint(gohandle: Integer; x, y, z:
   Float): Float */

float __stdcall GetGameObjectQuarterDistanceByHandleToPoint(int gohandle,float x,float y,float z)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  undefined1 local_38 [16];
  undefined1 local_28 [16];
  float local_18;
  float local_14;
  float local_10;
  undefined4 local_c;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    FUN_004ca428(iVar2,&local_18);
    FUN_004ca410(iVar2,local_38);
    FUN_004a5758(&local_18,local_38,local_28);
    local_18 = x;
    local_14 = y;
    local_10 = z;
    local_c = 0;
    fVar3 = (float)FUN_004a5810(local_28,&local_18);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      0064ef58
// name:      GetGameObjectRaceNameByHandle
// signature: DWS-native: function GetGameObjectRaceNameByHandle(gohandle: Integer): String
// body_size: 51
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00706090, FUN_007c7df4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectRaceNameByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectRaceNameByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(gohandle);
  }
  else {
    pcVar3 = (char *)FUN_007c7df4(iVar2,gohandle);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      0065508c
// name:      GetGameObjectRaceTag
// signature: DWS-native: function GetGameObjectRaceTag(gohandle: Integer): Integer
// body_size: 42
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007c73fc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectRaceTag(gohandle: Integer): Integer */

int __stdcall GetGameObjectRaceTag(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007c73fc(iVar2);
    iVar2 = *(int *)(iVar2 + 0xc);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      0064c1b4
// name:      GetGameObjectRelativeAngleByHandle
// signature: DWS-native: function GetGameObjectRelativeAngleByHandle(gohandle: Integer; gohandlesecond: Integer): Float
// body_size: 63
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007cc6b8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectRelativeAngleByHandle(gohandle: Integer; gohandlesecond:
   Integer): Float */

float __stdcall GetGameObjectRelativeAngleByHandle(int gohandle,int gohandlesecond)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  uVar1 = GetDMScriptRoot();
  fVar3 = (float)FUN_00706090(uVar1,gohandlesecond);
  if ((iVar2 != 0) && (fVar3 != 0.0)) {
    fVar3 = (float)FUN_007cc6b8(iVar2,fVar3);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      0064c12c
// name:      GetGameObjectRelativePositionByHandle
// signature: DWS-native: function GetGameObjectRelativePositionByHandle(gohandle: Integer; gohandlesecond: Integer): String
// body_size: 66
// callers (0): (none)
// callees (4): FUN_00706090, FUN_007cc638, FUN_00847164, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectRelativePositionByHandle(gohandle: Integer; gohandlesecond:
   Integer): String */

char * __stdcall GetGameObjectRelativePositionByHandle(int gohandle,int gohandlesecond)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_0000000c;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandlesecond);
  uVar1 = GetDMScriptRoot();
  pcVar3 = (char *)FUN_00706090(uVar1,in_stack_0000000c);
  if ((iVar2 != 0) && (pcVar3 != (char *)0x0)) {
    uVar1 = FUN_007cc638(iVar2,pcVar3);
    pcVar3 = (char *)FUN_00847164(uVar1,gohandle);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      0064c4ec
// name:      GetGameObjectRelativeQuarterByHandle
// signature: DWS-native: function GetGameObjectRelativeQuarterByHandle(gohandle: Integer; targetgohandle: Integer): String
// body_size: 66
// callers (0): (none)
// callees (4): FUN_00706090, FUN_007cc714, FUN_00847184, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectRelativeQuarterByHandle(gohandle: Integer; targetgohandle:
   Integer): String */

char * __stdcall GetGameObjectRelativeQuarterByHandle(int gohandle,int targetgohandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_0000000c;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,targetgohandle);
  uVar1 = GetDMScriptRoot();
  pcVar3 = (char *)FUN_00706090(uVar1,in_stack_0000000c);
  if ((iVar2 != 0) && (pcVar3 != (char *)0x0)) {
    uVar1 = FUN_007cc714(iVar2,pcVar3);
    pcVar3 = (char *)FUN_00847184(uVar1,gohandle);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      0064c9a8
// name:      GetGameObjectRelativeQuarterExtByHandle
// signature: DWS-native: function GetGameObjectRelativeQuarterExtByHandle(gohandle: Integer; targetgohandle: Integer; fov: Float): String
// body_size: 69
// callers (0): (none)
// callees (4): FUN_00706090, FUN_007cc808, FUN_00847184, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectRelativeQuarterExtByHandle(gohandle: Integer; targetgohandle:
   Integer; fov: Float): String */

char * __stdcall GetGameObjectRelativeQuarterExtByHandle(int gohandle,int targetgohandle,float fov)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 extraout_ECX;
  undefined4 in_stack_00000010;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,targetgohandle);
  uVar1 = GetDMScriptRoot();
  pcVar3 = (char *)FUN_00706090(uVar1,fov);
  if ((iVar2 != 0) && (pcVar3 != (char *)0x0)) {
    uVar1 = FUN_007cc808(iVar2,pcVar3,extraout_ECX,in_stack_00000010);
    pcVar3 = (char *)FUN_00847184(uVar1,gohandle);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      0064c530
// name:      GetGameObjectRelativeQuarterIntByHandle
// signature: DWS-native: function GetGameObjectRelativeQuarterIntByHandle(gohandle: Integer; targetgohandle: Integer): Integer
// body_size: 67
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007cc714, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectRelativeQuarterIntByHandle(gohandle: Integer; targetgohandle:
   Integer): Integer */

int __stdcall GetGameObjectRelativeQuarterIntByHandle(int gohandle,int targetgohandle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  uint uVar4;
  uint unaff_EDI;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  uVar1 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar1,targetgohandle);
  if ((iVar2 != 0) && (iVar3 != 0)) {
    uVar4 = FUN_007cc714(iVar2,iVar3);
    unaff_EDI = uVar4 & 0x7f;
  }
  return unaff_EDI;
}


// ====================================================================== //
// addr:      0064c3b0
// name:      GetGameObjectRelativeQuarterIntByHandleToPoint
// signature: DWS-native: function GetGameObjectRelativeQuarterIntByHandleToPoint(gohandle: Integer; x, y, z, fov: Float): Integer
// body_size: 54
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007cc928, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectRelativeQuarterIntByHandleToPoint(gohandle: Integer; x, y, z,
   fov: Float): Integer */

int __stdcall
GetGameObjectRelativeQuarterIntByHandleToPoint(int gohandle,float x,float y,float z,float fov)

{
  undefined4 uVar1;
  int iVar2;
  uint uVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    uVar3 = 0;
  }
  else {
    uVar3 = FUN_007cc928(iVar2);
    uVar3 = uVar3 & 0x7f;
  }
  return uVar3;
}


// ====================================================================== //
// addr:      0064c9f0
// name:      GetGameObjectRelativeQuarterIntExtByHandle
// signature: DWS-native: function GetGameObjectRelativeQuarterIntExtByHandle(gohandle: Integer; targetgohandle: Integer; fov: Float): Integer
// body_size: 70
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007cc808, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectRelativeQuarterIntExtByHandle(gohandle: Integer;
   targetgohandle: Integer; fov: Float): Integer */

int __stdcall GetGameObjectRelativeQuarterIntExtByHandle(int gohandle,int targetgohandle,float fov)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  uint uVar4;
  undefined4 extraout_ECX;
  uint unaff_EDI;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  uVar1 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar1,targetgohandle);
  if ((iVar2 != 0) && (iVar3 != 0)) {
    uVar4 = FUN_007cc808(iVar2,iVar3,extraout_ECX,fov);
    unaff_EDI = uVar4 & 0x7f;
  }
  return unaff_EDI;
}


// ====================================================================== //
// addr:      006474cc
// name:      GetGameObjectRollAngleByHandle
// signature: DWS-native: function GetGameObjectRollAngleByHandle(gohandle: Integer): Float
// body_size: 45
// callers (0): (none)
// callees (3): FUN_004cb604, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectRollAngleByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectRollAngleByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = (float)FUN_004cb604();
  }
  return fVar3;
}


// ====================================================================== //
// addr:      006509c0
// name:      GetGameObjectRootHandleByHandle
// signature: DWS-native: function GetGameObjectRootHandleByHandle(gohandle: Integer): Integer
// body_size: 37
// callers (0): (none)
// callees (3): FUN_00650980, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectRootHandleByHandle(gohandle: Integer): Integer */

int __stdcall GetGameObjectRootHandleByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  iVar3 = 0;
  if (iVar2 != 0) {
    iVar3 = FUN_00650980();
  }
  return iVar3;
}


// ====================================================================== //
// addr:      00649588
// name:      GetGameObjectRotatingTargetCoordsByHandle
// signature: DWS-native: procedure GetGameObjectRotatingTargetCoordsByHandle(gohandle: Integer; var x: Float; var y: Float; var z: Float)
// body_size: 86
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetGameObjectRotatingTargetCoordsByHandle(gohandle: Integer; var x: Float;
   var y: Float; var z: Float) */

void __stdcall GetGameObjectRotatingTargetCoordsByHandle(int gohandle,float *x,float *y,float *z)

{
  float fVar1;
  float fVar2;
  undefined4 uVar3;
  int iVar4;
  
  uVar3 = GetDMScriptRoot();
  iVar4 = FUN_00706090(uVar3,gohandle);
  if (iVar4 != 0) {
    iVar4 = *(int *)(iVar4 + 0xcc);
    fVar1 = *(float *)(iVar4 + 0x90);
    fVar2 = *(float *)(iVar4 + 0x94);
    *x = *(float *)(iVar4 + 0x8c);
    *y = fVar1;
    *z = fVar2;
  }
  return;
}


// ====================================================================== //
// addr:      00649438
// name:      GetGameObjectRotatingTargetVectorByHandle
// signature: DWS-native: procedure GetGameObjectRotatingTargetVectorByHandle(gohandle: Integer; var x: Float; var y: Float; var z: Float)
// body_size: 71
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007d2404, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetGameObjectRotatingTargetVectorByHandle(gohandle: Integer; var x: Float;
   var y: Float; var z: Float) */

void __stdcall GetGameObjectRotatingTargetVectorByHandle(int gohandle,float *x,float *y,float *z)

{
  undefined4 uVar1;
  int iVar2;
  float local_10;
  float local_c;
  float local_8;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_007d2404(*(undefined4 *)(iVar2 + 0xcc),&local_10);
    *x = local_10;
    *y = local_c;
    *z = local_8;
  }
  return;
}


// ====================================================================== //
// addr:      0064cbbc
// name:      GetGameObjectSTArrowAngleByHandle
// signature: DWS-native: function GetGameObjectSTArrowAngleByHandle(gohandle: Integer): Float
// body_size: 45
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007ca648, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectSTArrowAngleByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectSTArrowAngleByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = (float)FUN_007ca648();
  }
  return fVar3;
}


// ====================================================================== //
// addr:      0064cc0c
// name:      GetGameObjectSTArrowAngleLastByteByHandle
// signature: DWS-native: function GetGameObjectSTArrowAngleLastByteByHandle(gohandle: Integer): Byte
// body_size: 33
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007ca6c4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectSTArrowAngleLastByteByHandle(gohandle: Integer): Byte */

byte __stdcall GetGameObjectSTArrowAngleLastByteByHandle(int gohandle)

{
  byte bVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 == 0) {
    bVar1 = 0;
  }
  else {
    bVar1 = FUN_007ca6c4();
  }
  return bVar1;
}


// ====================================================================== //
// addr:      0064cad8
// name:      GetGameObjectSTOHandleByHandle
// signature: DWS-native: function GetGameObjectSTOHandleByHandle(gohandle: Integer): Integer
// body_size: 63
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectSTOHandleByHandle(gohandle: Integer): Integer */

int __stdcall GetGameObjectSTOHandleByHandle(int gohandle)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 == 0) {
    iVar3 = 0;
  }
  else {
    cVar1 = FUN_0040470c(*(undefined4 *)(iVar3 + 0xb0),&PTR_FUN_007c31ac);
    if (cVar1 == '\0') {
      iVar3 = 0;
    }
    else {
      iVar3 = *(int *)(iVar3 + 0xb0);
    }
  }
  return iVar3;
}


// ====================================================================== //
// addr:      0064cb60
// name:      GetGameObjectSTOTypeByHandle
// signature: DWS-native: function GetGameObjectSTOTypeByHandle(gohandle: Integer): Integer
// body_size: 90
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectSTOTypeByHandle(gohandle: Integer): Integer */

int __stdcall GetGameObjectSTOTypeByHandle(int gohandle)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 == 0) {
    iVar3 = 0;
  }
  else {
    uVar2 = *(undefined4 *)(iVar3 + 0xb0);
    cVar1 = FUN_0040470c(uVar2,&PTR_FUN_007af634);
    if (cVar1 == '\0') {
      cVar1 = FUN_0040470c(uVar2,&PTR_FUN_007c31ac);
      if (cVar1 == '\0') {
        iVar3 = 0;
      }
      else {
        iVar3 = 2;
      }
    }
    else {
      iVar3 = 1;
    }
  }
  return iVar3;
}


// ====================================================================== //
// addr:      0064761c
// name:      GetGameObjectScaleXByHandle
// signature: DWS-native: function GetGameObjectScaleXByHandle(gohandle: Integer): Float
// body_size: 47
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectScaleXByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectScaleXByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = *(float *)(*(int *)(iVar2 + 0x50) + 0x1c);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      0064767c
// name:      GetGameObjectScaleYByHandle
// signature: DWS-native: function GetGameObjectScaleYByHandle(gohandle: Integer): Float
// body_size: 47
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectScaleYByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectScaleYByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = *(float *)(*(int *)(iVar2 + 0x50) + 0x20);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      006476dc
// name:      GetGameObjectScaleZByHandle
// signature: DWS-native: function GetGameObjectScaleZByHandle(gohandle: Integer): Float
// body_size: 47
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectScaleZByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectScaleZByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = *(float *)(*(int *)(iVar2 + 0x50) + 0x24);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      0064e3d0
// name:      GetGameObjectSelectionSizeByHandle
// signature: DWS-native: function GetGameObjectSelectionSizeByHandle(gohandle: Integer): Float
// body_size: 82
// callers (0): (none)
// callees (3): FUN_00706090, FUN_00846754, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectSelectionSizeByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectSelectionSizeByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  fVar3 = 0.0;
  if (iVar2 != 0) {
    fVar3 = (float)FUN_00846754(*(int *)(iVar2 + 200),*(undefined4 *)(*(int *)(iVar2 + 200) + 0x54))
    ;
    if (SUB41(fVar3,0) != '\0') {
      fVar3 = *(float *)(iVar2 + 0x50);
    }
  }
  return fVar3;
}


// ====================================================================== //
// addr:      0064c704
// name:      GetGameObjectSqrDistanceToByHandle
// signature: DWS-native: function GetGameObjectSqrDistanceToByHandle(gohandle: Integer; togohandle: Integer): Float
// body_size: 77
// callers (0): (none)
// callees (3): FUN_004ca5ac, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectSqrDistanceToByHandle(gohandle: Integer; togohandle: Integer):
   Float */

float __stdcall GetGameObjectSqrDistanceToByHandle(int gohandle,int togohandle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  float fVar4;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    fVar4 = 0.0;
  }
  else {
    uVar1 = GetDMScriptRoot();
    iVar3 = FUN_00706090(uVar1,togohandle);
    if (iVar3 == 0) {
      fVar4 = 0.0;
    }
    else {
      fVar4 = (float)FUN_004ca5ac(iVar2,iVar3);
    }
  }
  return fVar4;
}


// ====================================================================== //
// addr:      00656114
// name:      GetGameObjectStartFrameBlendByHandle
// signature: DWS-native: function GetGameObjectStartFrameBlendByHandle(const gohandle: Integer): Integer
// body_size: 40
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectStartFrameBlendByHandle(const gohandle: Integer): Integer */

int __stdcall GetGameObjectStartFrameBlendByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(*(int *)(iVar2 + 0xa4) + 200);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00655f24
// name:      GetGameObjectStartFrameByHandle
// signature: DWS-native: function GetGameObjectStartFrameByHandle(const gohandle: Integer): Integer
// body_size: 33
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007c76ec, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectStartFrameByHandle(const gohandle: Integer): Integer */

int __stdcall GetGameObjectStartFrameByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007c76ec();
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00650164
// name:      GetGameObjectStringPropertyClassificationValueByIndex
// signature: DWS-native: function GetGameObjectStringPropertyClassificationValueByIndex(gohandle: Integer; const aindex: Integer): String
// body_size: 123
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00427568, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectStringPropertyClassificationValueByIndex(gohandle: Integer;
   const aindex: Integer): String */

char * __stdcall GetGameObjectStringPropertyClassificationValueByIndex(int gohandle,int aindex)

{
  undefined4 uVar1;
  int iVar2;
  uint uVar3;
  char *pcVar4;
  uint in_stack_0000000c;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,aindex);
  if ((iVar2 == 0) || (*(int *)(*(int *)(iVar2 + 200) + 0x14) == 0)) {
LAB_006501d1:
    pcVar4 = (char *)FUN_00405400(gohandle);
  }
  else {
    uVar3 = (**(code **)(**(int **)(*(int *)(*(int *)(iVar2 + 200) + 0x14) + 0x14) + 0x14))();
    if ((int)uVar3 < 0) {
      if ((int)uVar3 >> 0x1f < 1) goto LAB_006501d1;
    }
    else if (uVar3 <= in_stack_0000000c) goto LAB_006501d1;
    pcVar4 = (char *)FUN_00427568(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 200) + 0x14) + 0x14),
                                  in_stack_0000000c,gohandle);
  }
  return pcVar4;
}


// ====================================================================== //
// addr:      00650118
// name:      GetGameObjectStringPropertyClassificationValueByKey
// signature: DWS-native: function GetGameObjectStringPropertyClassificationValueByKey(gohandle: Integer; const akey: String): String
// body_size: 76
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00426b24, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectStringPropertyClassificationValueByKey(gohandle: Integer; const
   akey: String): String */

char * __stdcall GetGameObjectStringPropertyClassificationValueByKey(int gohandle,char *akey)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_0000000c;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,akey);
  if ((iVar2 == 0) || (*(int *)(*(int *)(iVar2 + 200) + 0x14) == 0)) {
    pcVar3 = (char *)FUN_00405400(gohandle);
  }
  else {
    pcVar3 = (char *)FUN_00426b24(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 200) + 0x14) + 0x14),
                                  in_stack_0000000c,gohandle);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006501e0
// name:      GetGameObjectStringPropertyClassificationsCount
// signature: DWS-native: function GetGameObjectStringPropertyClassificationsCount(gohandle: Integer): Integer
// body_size: 57
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectStringPropertyClassificationsCount(gohandle: Integer): Integer
    */

int __stdcall GetGameObjectStringPropertyClassificationsCount(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if ((iVar2 == 0) || (*(int *)(*(int *)(iVar2 + 200) + 0x14) == 0)) {
    iVar2 = 0;
  }
  else {
    iVar2 = (**(code **)(**(int **)(*(int *)(*(int *)(iVar2 + 200) + 0x14) + 0x14) + 0x14))();
  }
  return iVar2;
}


// ====================================================================== //
// addr:      0065021c
// name:      GetGameObjectStringPropertyTag
// signature: DWS-native: function GetGameObjectStringPropertyTag(gohandle: Integer): Integer
// body_size: 52
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectStringPropertyTag(gohandle: Integer): Integer */

int __stdcall GetGameObjectStringPropertyTag(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if ((iVar2 == 0) || (*(int *)(*(int *)(iVar2 + 200) + 0x14) == 0)) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(*(int *)(*(int *)(iVar2 + 200) + 0x14) + 0x18);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00646cc4
// name:      GetGameObjectTLFPositionByHandle
// signature: DWS-native: procedure GetGameObjectTLFPositionByHandle(gohnd: Integer; var x, y, z: Float)
// body_size: 150
// callers (0): (none)
// callees (3): FUN_00553104, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* WARNING: Type propagation algorithm not settling */
/* DWS-native: procedure GetGameObjectTLFPositionByHandle(gohnd: Integer; var x, y, z: Float) */

void __stdcall GetGameObjectTLFPositionByHandle(int gohnd,float *x,float y,float z)

{
  undefined4 uVar1;
  int iVar2;
  undefined4 *puVar3;
  undefined4 *puVar4;
  byte bVar5;
  float afStack_17f0 [1524];
  float local_14;
  undefined4 local_10;
  undefined4 local_c;
  
  bVar5 = 0;
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if (iVar2 == 0) {
    *x = 0.0;
    *(undefined4 *)y = 0;
    *(undefined4 *)z = 0;
  }
  else {
    if (*(char *)(*(int *)(*(int *)(iVar2 + 0xa4) + 0xa0) + 0xec) == '\x03') {
      FUN_00553104(*(undefined4 *)(*(int *)(iVar2 + 0xa4) + 0xa0),
                   *(undefined4 *)(*(int *)(iVar2 + 0xa4) + 0xb4),&stack0xffffffec);
    }
    else {
      puVar3 = (undefined4 *)(*(int *)(iVar2 + 0x44) + 0x20 + (uint)bVar5 * -8);
      local_14 = *(float *)(*(int *)(iVar2 + 0x44) + 0x1c);
      puVar4 = puVar3 + (uint)bVar5 * -2 + 1;
      (&stack0xfffffff0)[(uint)bVar5 * 0xfffffffe] = *puVar3;
      *(undefined4 *)((int)&stack0xfffffff4 + (uint)bVar5 * -8 + (uint)bVar5 * -8) = *puVar4;
      ((undefined4 *)((int)&stack0xfffffff4 + (uint)bVar5 * -8 + (uint)bVar5 * -8))
      [(uint)bVar5 * -2 + 1] = puVar4[(uint)bVar5 * -2 + 1];
    }
    *x = local_14;
    *(undefined4 *)y = local_10;
    *(undefined4 *)z = local_c;
  }
  return;
}


// ====================================================================== //
// addr:      00646c04
// name:      GetGameObjectTLFTransformedPositionLocalByHandle
// signature: DWS-native: procedure GetGameObjectTLFTransformedPositionLocalByHandle(gohnd: Integer; var x, y, z: Float)
// body_size: 192
// callers (0): (none)
// callees (5): FUN_004a4814, FUN_004cc268, FUN_00553104, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetGameObjectTLFTransformedPositionLocalByHandle(gohnd: Integer; var x, y,
   z: Float) */

void __stdcall GetGameObjectTLFTransformedPositionLocalByHandle(int gohnd,float *x,float y,float z)

{
  undefined4 uVar1;
  int iVar2;
  float *pfVar3;
  float *pfVar4;
  byte bVar5;
  float afStack_1800 [1508];
  undefined1 local_64 [64];
  float local_24;
  float afStack_20 [4];
  undefined4 local_10;
  undefined4 local_c;
  
  bVar5 = 0;
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if (iVar2 == 0) {
    *x = 0.0;
    *(undefined4 *)y = 0;
    *(undefined4 *)z = 0;
  }
  else {
    if (*(char *)(*(int *)(*(int *)(iVar2 + 0xa4) + 0xa0) + 0xec) == '\x03') {
      FUN_00553104(*(undefined4 *)(*(int *)(iVar2 + 0xa4) + 0xa0),
                   *(undefined4 *)(*(int *)(iVar2 + 0xa4) + 0xb4),afStack_20 + 3);
      FUN_004cc268(iVar2,local_64);
      FUN_004a4814(afStack_20 + 3,local_64,&local_24);
      afStack_20[3] = local_24;
      afStack_20[(uint)bVar5 * -2 + 4] = afStack_20[(uint)bVar5 * -2];
      afStack_20[(uint)bVar5 * -2 + (uint)bVar5 * -2 + 5] =
           afStack_20[(uint)bVar5 * -2 + (uint)bVar5 * -2 + 1];
      (afStack_20 + (uint)bVar5 * -2 + (uint)bVar5 * -2 + 5)[(uint)bVar5 * -2 + 1] =
           (afStack_20 + (uint)bVar5 * -2 + (uint)bVar5 * -2 + 1)[(uint)bVar5 * -2 + 1];
    }
    else {
      pfVar3 = (float *)(*(int *)(iVar2 + 0x44) + 0x20 + (uint)bVar5 * -8);
      afStack_20[3] = *(float *)(*(int *)(iVar2 + 0x44) + 0x1c);
      pfVar4 = pfVar3 + (uint)bVar5 * -2 + 1;
      afStack_20[(uint)bVar5 * -2 + 4] = *pfVar3;
      afStack_20[(uint)bVar5 * -2 + (uint)bVar5 * -2 + 5] = *pfVar4;
      (afStack_20 + (uint)bVar5 * -2 + (uint)bVar5 * -2 + 5)[(uint)bVar5 * -2 + 1] =
           pfVar4[(uint)bVar5 * -2 + 1];
    }
    *x = afStack_20[3];
    *(undefined4 *)y = local_10;
    *(undefined4 *)z = local_c;
  }
  return;
}


// ====================================================================== //
// addr:      00646b4c
// name:      GetGameObjectTLFTransformedPositionZByHandle
// signature: DWS-native: procedure GetGameObjectTLFTransformedPositionZByHandle(gohandle: Integer; var x, y, z: Float)
// body_size: 181
// callers (0): (none)
// callees (6): FUN_004a4814, FUN_004ca134, FUN_004ca428, FUN_00553104, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetGameObjectTLFTransformedPositionZByHandle(gohandle: Integer; var x, y,
   z: Float) */

void __stdcall GetGameObjectTLFTransformedPositionZByHandle(int gohandle,float *x,float y,float z)

{
  undefined4 uVar1;
  int iVar2;
  byte bVar3;
  float afStack_1800 [1508];
  undefined1 local_64 [64];
  float local_24;
  float afStack_20 [4];
  undefined4 local_10;
  undefined4 local_c;
  
  bVar3 = 0;
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    *x = 0.0;
    *(undefined4 *)y = 0;
    *(undefined4 *)z = 0;
  }
  else {
    if (*(char *)(*(int *)(*(int *)(iVar2 + 0xa4) + 0xa0) + 0xec) == '\x03') {
      FUN_00553104(*(undefined4 *)(*(int *)(iVar2 + 0xa4) + 0xa0),
                   *(undefined4 *)(*(int *)(iVar2 + 0xa4) + 0xb4),afStack_20 + 3);
      FUN_004ca134(iVar2,local_64);
      FUN_004a4814(afStack_20 + 3,local_64,&local_24);
      afStack_20[3] = local_24;
      afStack_20[(uint)bVar3 * -2 + 4] = afStack_20[(uint)bVar3 * -2];
      afStack_20[(uint)bVar3 * -2 + (uint)bVar3 * -2 + 5] =
           afStack_20[(uint)bVar3 * -2 + (uint)bVar3 * -2 + 1];
      (afStack_20 + (uint)bVar3 * -2 + (uint)bVar3 * -2 + 5)[(uint)bVar3 * -2 + 1] =
           (afStack_20 + (uint)bVar3 * -2 + (uint)bVar3 * -2 + 1)[(uint)bVar3 * -2 + 1];
    }
    else {
      FUN_004ca428(iVar2,afStack_20 + 3);
    }
    *x = afStack_20[3];
    *(undefined4 *)y = local_10;
    *(undefined4 *)z = local_c;
  }
  return;
}


// ====================================================================== //
// addr:      006576f4
// name:      GetGameObjectTagFloatByHandle
// signature: DWS-native: function GetGameObjectTagFloatByHandle(const gohnd: Integer): Float
// body_size: 38
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectTagFloatByHandle(const gohnd: Integer): Float */

float __stdcall GetGameObjectTagFloatByHandle(int gohnd)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  fVar3 = 0.0;
  if (iVar2 != 0) {
    fVar3 = *(float *)(iVar2 + 0x9c);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00653f24
// name:      GetGameObjectTagPathDataThread
// signature: DWS-native: function GetGameObjectTagPathDataThread(const gohandle: Integer): Integer
// body_size: 34
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectTagPathDataThread(const gohandle: Integer): Integer */

int __stdcall GetGameObjectTagPathDataThread(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0x1a4);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      0064edc4
// name:      GetGameObjectTileInPositionByHandle
// signature: DWS-native: function GetGameObjectTileInPositionByHandle(gohandle: Integer): Integer
// body_size: 44
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007ce6a4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectTileInPositionByHandle(gohandle: Integer): Integer */

int __stdcall GetGameObjectTileInPositionByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007ce6a4();
    if (iVar2 == 0) {
      iVar2 = 0;
    }
    else {
      iVar2 = *(int *)(iVar2 + 8);
    }
  }
  return iVar2;
}


// ====================================================================== //
// addr:      0064c7a8
// name:      GetGameObjectTransformedVirtualDirectionXByHandle
// signature: DWS-native: function GetGameObjectTransformedVirtualDirectionXByHandle(gohandle: Integer): Float
// body_size: 59
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007cc45c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectTransformedVirtualDirectionXByHandle(gohandle: Integer): Float
    */

float __stdcall GetGameObjectTransformedVirtualDirectionXByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  float local_14 [4];
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    local_14[0] = 0.0;
  }
  else {
    FUN_007cc45c(iVar2,local_14);
  }
  return local_14[0];
}


// ====================================================================== //
// addr:      0064c7e4
// name:      GetGameObjectTransformedVirtualDirectionYByHandle
// signature: DWS-native: function GetGameObjectTransformedVirtualDirectionYByHandle(gohandle: Integer): Float
// body_size: 59
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007cc45c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectTransformedVirtualDirectionYByHandle(gohandle: Integer): Float
    */

float __stdcall GetGameObjectTransformedVirtualDirectionYByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  undefined1 local_14 [4];
  float local_10;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    local_10 = 0.0;
  }
  else {
    FUN_007cc45c(iVar2,local_14);
  }
  return local_10;
}


// ====================================================================== //
// addr:      0064c820
// name:      GetGameObjectTransformedVirtualDirectionZByHandle
// signature: DWS-native: function GetGameObjectTransformedVirtualDirectionZByHandle(gohandle: Integer): Float
// body_size: 59
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007cc45c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectTransformedVirtualDirectionZByHandle(gohandle: Integer): Float
    */

float __stdcall GetGameObjectTransformedVirtualDirectionZByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  undefined1 local_14 [8];
  float local_c;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    local_c = 0.0;
  }
  else {
    FUN_007cc45c(iVar2,local_14);
  }
  return local_c;
}


// ====================================================================== //
// addr:      0064c85c
// name:      GetGameObjectTransformedVirtualUpXByHandle
// signature: DWS-native: function GetGameObjectTransformedVirtualUpXByHandle(gohandle: Integer): Float
// body_size: 59
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007cc340, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectTransformedVirtualUpXByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectTransformedVirtualUpXByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  float local_14 [4];
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    local_14[0] = 0.0;
  }
  else {
    FUN_007cc340(iVar2,local_14);
  }
  return local_14[0];
}


// ====================================================================== //
// addr:      0064c898
// name:      GetGameObjectTransformedVirtualUpYByHandle
// signature: DWS-native: function GetGameObjectTransformedVirtualUpYByHandle(gohandle: Integer): Float
// body_size: 59
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007cc340, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectTransformedVirtualUpYByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectTransformedVirtualUpYByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  undefined1 local_14 [4];
  float local_10;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    local_10 = 0.0;
  }
  else {
    FUN_007cc340(iVar2,local_14);
  }
  return local_10;
}


// ====================================================================== //
// addr:      0064c8d4
// name:      GetGameObjectTransformedVirtualUpZByHandle
// signature: DWS-native: function GetGameObjectTransformedVirtualUpZByHandle(gohandle: Integer): Float
// body_size: 59
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007cc340, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectTransformedVirtualUpZByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectTransformedVirtualUpZByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  undefined1 local_14 [8];
  float local_c;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    local_c = 0.0;
  }
  else {
    FUN_007cc340(iVar2,local_14);
  }
  return local_c;
}


// ====================================================================== //
// addr:      00647574
// name:      GetGameObjectTurnAngleByHandle
// signature: DWS-native: function GetGameObjectTurnAngleByHandle(gohandle: Integer): Float
// body_size: 45
// callers (0): (none)
// callees (3): FUN_004cb5f4, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectTurnAngleByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectTurnAngleByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = (float)FUN_004cb5f4();
  }
  return fVar3;
}


// ====================================================================== //
// addr:      006526b4
// name:      GetGameObjectUncollideDeltaByHandle
// signature: DWS-native: function GetGameObjectUncollideDeltaByHandle(const gohnd: Integer): Float
// body_size: 73
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectUncollideDeltaByHandle(const gohnd: Integer): Float */

float __stdcall GetGameObjectUncollideDeltaByHandle(int gohnd)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohnd);
  if ((iVar3 != 0) &&
     (cVar1 = FUN_0040470c(*(undefined4 *)(iVar3 + 0x98),&DAT_0081eca4), cVar1 != '\0')) {
    return *(float *)(*(int *)(iVar3 + 0x98) + 0x50);
  }
  return 0.0;
}


// ====================================================================== //
// addr:      0064d47c
// name:      GetGameObjectUncollidedStateNameByHandle
// signature: DWS-native: function GetGameObjectUncollidedStateNameByHandle(gohandle: Integer): String
// body_size: 51
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00706090, FUN_007ce4b0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectUncollidedStateNameByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectUncollidedStateNameByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(gohandle);
  }
  else {
    pcVar3 = (char *)FUN_007ce4b0(iVar2,gohandle);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      0064eed0
// name:      GetGameObjectUniqueIdByHandle
// signature: DWS-native: function GetGameObjectUniqueIdByHandle(gohandle: Integer): Integer
// body_size: 34
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectUniqueIdByHandle(gohandle: Integer): Integer */

int __stdcall GetGameObjectUniqueIdByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0x174);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      0064ac3c
// name:      GetGameObjectValueByHandle
// signature: DWS-native: function GetGameObjectValueByHandle(gohandle: Integer; const key: String): String
// body_size: 68
// callers (0): (none)
// callees (6): FUN_00405400, FUN_00706090, FUN_007c32ec, FUN_007c330c, FUN_00863fb4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectValueByHandle(gohandle: Integer; const key: String): String */

char * __stdcall GetGameObjectValueByHandle(int gohandle,char *key)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_0000000c;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,key);
  pcVar3 = (char *)FUN_00405400(gohandle);
  if (iVar2 != 0) {
    pcVar3 = (char *)FUN_007c330c(iVar2);
    if ((char)pcVar3 != '\0') {
      uVar1 = FUN_007c32ec(iVar2);
      pcVar3 = (char *)FUN_00863fb4(uVar1,in_stack_0000000c,gohandle);
    }
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      0064cef8
// name:      GetGameObjectValueIndByHandle
// signature: DWS-native: function GetGameObjectValueIndByHandle(gohandle: Integer; index: Integer): String
// body_size: 59
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00706090, FUN_007c32ec, FUN_00864210, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectValueIndByHandle(gohandle: Integer; index: Integer): String */

char * __stdcall GetGameObjectValueIndByHandle(int gohandle,int index)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_0000000c;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,index);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(gohandle);
  }
  else {
    uVar1 = FUN_007c32ec(iVar2);
    pcVar3 = (char *)FUN_00864210(uVar1,in_stack_0000000c,gohandle);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      00652ff8
// name:      GetGameObjectValueIndExistedByHandle
// signature: DWS-native: function GetGameObjectValueIndExistedByHandle(const gohandle: Integer; index: Integer): Boolean
// body_size: 47
// callers (0): (none)
// callees (4): FUN_00706090, FUN_007c32ec, FUN_00864524, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectValueIndExistedByHandle(const gohandle: Integer; index:
   Integer): Boolean */

bool __stdcall GetGameObjectValueIndExistedByHandle(int gohandle,int index)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar2 = FUN_007c32ec(iVar3);
    uVar1 = FUN_00864524(uVar2,index);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      0064d570
// name:      GetGameObjectVarsCountByHandle
// signature: DWS-native: function GetGameObjectVarsCountByHandle(gohandle: Integer): Integer
// body_size: 44
// callers (0): (none)
// callees (4): FUN_00706090, FUN_007c32ec, FUN_008644ac, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectVarsCountByHandle(gohandle: Integer): Integer */

int __stdcall GetGameObjectVarsCountByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    FUN_007c32ec(iVar2);
    iVar2 = FUN_008644ac();
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00646d5c
// name:      GetGameObjectVectorTransformByHandle
// signature: DWS-native: procedure GetGameObjectVectorTransformByHandle(gohnd: Integer; var x, y, z: Float)
// body_size: 120
// callers (0): (none)
// callees (5): FUN_004a2188, FUN_004a4910, FUN_004cc268, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetGameObjectVectorTransformByHandle(gohnd: Integer; var x, y, z: Float) */

void __stdcall GetGameObjectVectorTransformByHandle(int gohnd,float *x,float y,float z)

{
  undefined4 uVar1;
  int iVar2;
  undefined1 local_5c [64];
  float local_1c;
  undefined4 local_18;
  undefined4 local_14;
  undefined1 local_10 [12];
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if (iVar2 != 0) {
    FUN_004a2188(local_10);
    FUN_004cc268(iVar2,local_5c);
    FUN_004a4910(local_10,local_5c,&local_1c);
    *x = local_1c;
    *(undefined4 *)y = local_18;
    *(undefined4 *)z = local_14;
  }
  return;
}


// ====================================================================== //
// addr:      00647d10
// name:      GetGameObjectVirtualUpXByHandle
// signature: DWS-native: function GetGameObjectVirtualUpXByHandle(gohandle: Integer): Float
// body_size: 45
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectVirtualUpXByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectVirtualUpXByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = *(float *)(iVar2 + 0xdc);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00647d40
// name:      GetGameObjectVirtualUpYByHandle
// signature: DWS-native: function GetGameObjectVirtualUpYByHandle(gohandle: Integer): Float
// body_size: 45
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectVirtualUpYByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectVirtualUpYByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = *(float *)(iVar2 + 0xe0);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00647d70
// name:      GetGameObjectVirtualUpZByHandle
// signature: DWS-native: function GetGameObjectVirtualUpZByHandle(gohandle: Integer): Float
// body_size: 45
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectVirtualUpZByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectVirtualUpZByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = *(float *)(iVar2 + 0xe4);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      0064d718
// name:      GetGameObjectVisibleByHandle
// signature: DWS-native: function GetGameObjectVisibleByHandle(gohandle: Integer): Boolean
// body_size: 31
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectVisibleByHandle(gohandle: Integer): Boolean */

bool __stdcall GetGameObjectVisibleByHandle(int gohandle)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 100);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00655b5c
// name:      GetGameObjectWallHandleByHandle
// signature: DWS-native: function GetGameObjectWallHandleByHandle(const wallhandle: Integer): Integer
// body_size: 124
// callers (0): (none)
// callees (6): FUN_00405400, FUN_00706090, FUN_00747558, FUN_007481e0, FUN_007c7d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectWallHandleByHandle(const wallhandle: Integer): Integer */

int __stdcall GetGameObjectWallHandleByHandle(int wallhandle)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *puStack_10;
  undefined4 local_8;
  
  puStack_10 = &stack0xfffffffc;
  local_8 = 0;
  puStack_14 = &LAB_00655bd8;
  uStack_18 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_18;
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,wallhandle);
  if (iVar3 != 0) {
    FUN_007c7d48(iVar3,&local_8);
    uVar2 = local_8;
    iVar3 = GetDMScriptRoot();
    uVar2 = FUN_00747558(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 0x168),uVar2);
    iVar3 = GetDMScriptRoot();
    FUN_007481e0(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 0x168),uVar2);
  }
  puVar1 = puStack_10;
  *in_FS_OFFSET = uStack_18;
  puStack_10 = &LAB_00655bdf;
  puStack_14 = (undefined1 *)0x655bd7;
  iVar3 = FUN_00405400(&local_8,uStack_18,puVar1);
  return iVar3;
}


// ====================================================================== //
// addr:      00655b00
// name:      GetGameObjectWantWallCellHandleByHandle
// signature: DWS-native: function GetGameObjectWantWallCellHandleByHandle(const gohandle: Integer): Integer
// body_size: 40
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectWantWallCellHandleByHandle(const gohandle: Integer): Integer */

int __stdcall GetGameObjectWantWallCellHandleByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(*(int *)(iVar2 + 0xcc) + 0x160);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00655b28
// name:      GetGameObjectWantWallHandleByHandle
// signature: DWS-native: function GetGameObjectWantWallHandleByHandle(const gohandle: Integer): Integer
// body_size: 51
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectWantWallHandleByHandle(const gohandle: Integer): Integer */

int __stdcall GetGameObjectWantWallHandleByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(*(int *)(iVar2 + 0xcc) + 0x160);
    if (iVar2 == 0) {
      iVar2 = 0;
    }
    else {
      iVar2 = *(int *)(iVar2 + 0x1c);
    }
  }
  return iVar2;
}


// ====================================================================== //
// addr:      0060ddec
// name:      IsGameObjectByHandle
// signature: DWS-native: function IsGameObjectByHandle(gohandle: Integer): Boolean
// body_size: 25
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function IsGameObjectByHandle(gohandle: Integer): Boolean */

bool __stdcall IsGameObjectByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  return iVar2 != 0;
}


// ====================================================================== //
// addr:      006514b0
// name:      IsGameObjectWithTLF
// signature: DWS-native: function IsGameObjectWithTLF(const gohandle: Integer): Boolean
// body_size: 67
// callers (0): (none)
// callees (4): FUN_004f8010, FUN_00706090, FUN_007c76a8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function IsGameObjectWithTLF(const gohandle: Integer): Boolean */

bool __stdcall IsGameObjectWithTLF(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (((iVar2 != 0) && (iVar2 = FUN_007c76a8(), *(char *)(iVar2 + 0xec) == '\x03')) &&
     (iVar2 = FUN_004f8010(*(undefined4 *)(iVar2 + 0x144)), 0 < iVar2)) {
    return true;
  }
  return false;
}


// ====================================================================== //
// addr:      0064f170
// name:      ResetGameObjectPrevStatesTagByHandle
// signature: DWS-native: procedure ResetGameObjectPrevStatesTagByHandle(gohandle: Integer)
// body_size: 32
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ResetGameObjectPrevStatesTagByHandle(gohandle: Integer) */

void __stdcall ResetGameObjectPrevStatesTagByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    *(undefined4 *)(iVar2 + 0x18c) = 0;
  }
  return;
}


// ====================================================================== //
// addr:      00656eb0
// name:      SetGameObjectAbsolutePositionByHandle
// signature: DWS-native: procedure SetGameObjectAbsolutePositionByHandle(const gohnd: Integer; const x, y, z: Float)
// body_size: 73
// callers (0): (none)
// callees (5): FUN_004a21e8, FUN_004ca428, FUN_004ca444, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectAbsolutePositionByHandle(const gohnd: Integer; const x, y, z:
   Float) */

void __stdcall SetGameObjectAbsolutePositionByHandle(int gohnd,float x,float y,float z)

{
  undefined4 uVar1;
  int iVar2;
  undefined4 extraout_ECX;
  undefined1 local_24 [16];
  undefined1 local_14 [16];
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if (iVar2 != 0) {
    FUN_004ca428(iVar2,local_24,extraout_ECX,z,y,x);
    FUN_004a21e8(local_14);
    FUN_004ca444(iVar2,local_14);
  }
  return;
}


// ====================================================================== //
// addr:      006502e0
// name:      SetGameObjectActorIndexByHandle
// signature: DWS-native: procedure SetGameObjectActorIndexByHandle(gohandle: Integer; aindex: Integer)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007c74ac, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectActorIndexByHandle(gohandle: Integer; aindex: Integer) */

void __stdcall SetGameObjectActorIndexByHandle(int gohandle,int aindex)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_007c74ac(iVar2,aindex);
  }
  return;
}


// ====================================================================== //
// addr:      00645ca0
// name:      SetGameObjectActorNameByHandle
// signature: DWS-native: procedure SetGameObjectActorNameByHandle(gohandle: Integer; const actorname: String)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007c7470, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectActorNameByHandle(gohandle: Integer; const actorname: String)
    */

void __stdcall SetGameObjectActorNameByHandle(int gohandle,char *actorname)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_007c7470(iVar2,actorname);
  }
  return;
}


// ====================================================================== //
// addr:      006511e0
// name:      SetGameObjectAlignmentToFlagmanByHandle
// signature: DWS-native: procedure SetGameObjectAlignmentToFlagmanByHandle(gohandle: Integer; aenabled: Boolean)
// body_size: 39
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectAlignmentToFlagmanByHandle(gohandle: Integer; aenabled:
   Boolean) */

void __stdcall SetGameObjectAlignmentToFlagmanByHandle(int gohandle,bool aenabled)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    *(bool *)(*(int *)(iVar2 + 0xcc) + 0x114) = aenabled;
  }
  return;
}


// ====================================================================== //
// addr:      00649bc4
// name:      SetGameObjectArrowByHandle
// signature: DWS-native: procedure SetGameObjectArrowByHandle(gohandle: Integer; startpositionx: Float; startpositiony: Float; startpositionz: Float; dirx: Float; diry: Float; dirz: Float; angle: Float; speed: Float; time: Float)
// body_size: 190
// callers (0): (none)
// callees (3): FUN_00706090, FUN_00890d00, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectArrowByHandle(gohandle: Integer; startpositionx: Float;
   startpositiony: Float; startpositionz: Float; dirx: Float; diry: Float; dirz: Float; angle:
   Float; speed: Float; time: Float) */

void __stdcall
SetGameObjectArrowByHandle
          (int gohandle,float startpositionx,float startpositiony,float startpositionz,float dirx,
          float diry,float dirz,float angle,float speed,float time)

{
  int iVar1;
  undefined4 uVar2;
  int *piVar3;
  float local_10;
  float local_c;
  float local_8;
  
  uVar2 = GetDMScriptRoot();
  piVar3 = (int *)FUN_00706090(uVar2,gohandle);
  if (piVar3 != (int *)0x0) {
    local_10 = startpositionx;
    local_c = startpositiony;
    local_8 = startpositionz;
    iVar1 = piVar3[0x33];
    *(float *)(iVar1 + 0xa0) = startpositionx;
    *(float *)(iVar1 + 0xa4) = startpositiony;
    *(float *)(iVar1 + 0xa8) = startpositionz;
    FUN_00890d00(piVar3[0x11],&local_10);
    (**(code **)(*piVar3 + 0xa4))(piVar3,piVar3[0x11]);
    iVar1 = piVar3[0x33];
    *(float *)(iVar1 + 0xb8) = dirx;
    *(float *)(iVar1 + 0xbc) = diry;
    *(float *)(iVar1 + 0xc0) = dirz;
    *(float *)(iVar1 + 0xc4) = angle;
    *(float *)(iVar1 + 200) = speed;
    *(float *)(iVar1 + 0xd4) = time;
  }
  return;
}


// ====================================================================== //
// addr:      0064c388
// name:      SetGameObjectArrowSpeedFactorByHandle
// signature: DWS-native: procedure SetGameObjectArrowSpeedFactorByHandle(gohandle: Integer; speedfactor: Float)
// body_size: 39
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectArrowSpeedFactorByHandle(gohandle: Integer; speedfactor:
   Float) */

void __stdcall SetGameObjectArrowSpeedFactorByHandle(int gohandle,float speedfactor)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    *(float *)(*(int *)(iVar2 + 0xcc) + 0xcc) = speedfactor;
  }
  return;
}


// ====================================================================== //
// addr:      0064a448
// name:      SetGameObjectArrowTargetCoordsAngleByHandle
// signature: DWS-native: procedure SetGameObjectArrowTargetCoordsAngleByHandle(gohandle: Integer; startpositionx: Float; startpositiony: Float; startpositionz: Float; targetcoordx: Float; targetcoordy: Float; targetcoordz: Float; angle: Float; time: Float)
// body_size: 289
// callers (0): (none)
// callees (6): FUN_004a2504, FUN_004a328c, FUN_00706090, FUN_008474b8, FUN_00890d00, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectArrowTargetCoordsAngleByHandle(gohandle: Integer;
   startpositionx: Float; startpositiony: Float; startpositionz: Float; targetcoordx: Float;
   targetcoordy: Float; targetcoordz: Float; angle: Float; time: Float) */

void __stdcall
SetGameObjectArrowTargetCoordsAngleByHandle
          (int gohandle,float startpositionx,float startpositiony,float startpositionz,
          float targetcoordx,float targetcoordy,float targetcoordz,float angle,float time)

{
  int iVar1;
  undefined4 uVar2;
  int *piVar3;
  float10 in_ST0;
  undefined4 local_28;
  undefined4 local_24;
  undefined4 local_20;
  float local_1c;
  float local_18;
  float local_14;
  float local_10;
  float local_c;
  float local_8;
  
  uVar2 = GetDMScriptRoot();
  piVar3 = (int *)FUN_00706090(uVar2,gohandle);
  if (piVar3 != (int *)0x0) {
    local_10 = startpositionx;
    local_c = startpositiony;
    local_8 = startpositionz;
    local_1c = targetcoordx;
    local_18 = targetcoordy;
    local_14 = targetcoordz;
    iVar1 = piVar3[0x33];
    *(float *)(iVar1 + 0xac) = targetcoordx;
    *(float *)(iVar1 + 0xb0) = targetcoordy;
    *(float *)(iVar1 + 0xb4) = targetcoordz;
    *(float *)(iVar1 + 0xa0) = startpositionx;
    *(float *)(iVar1 + 0xa4) = startpositiony;
    *(float *)(iVar1 + 0xa8) = startpositionz;
    FUN_00890d00(piVar3[0x11],&local_10);
    (**(code **)(*piVar3 + 0xa4))(piVar3,piVar3[0x11]);
    FUN_004a2504(&local_1c,&local_10,&local_28);
    local_24 = 0;
    FUN_004a328c(&local_28);
    iVar1 = piVar3[0x33];
    *(undefined4 *)(iVar1 + 0xb8) = local_28;
    *(undefined4 *)(iVar1 + 0xbc) = local_24;
    *(undefined4 *)(iVar1 + 0xc0) = local_20;
    *(float *)(iVar1 + 0xc4) = angle;
    FUN_008474b8(&local_10,&local_1c);
    iVar1 = piVar3[0x33];
    *(float *)(iVar1 + 200) = (float)in_ST0;
    *(float *)(iVar1 + 0xcc) = 7.0 / *(float *)(piVar3[0x33] + 200);
    *(float *)(iVar1 + 0xd4) = time;
  }
  return;
}


// ====================================================================== //
// addr:      0064a570
// name:      SetGameObjectArrowTargetCoordsAngleExByHandle
// signature: DWS-native: procedure SetGameObjectArrowTargetCoordsAngleExByHandle(gohandle: Integer; startpositionx: Float; startpositiony: Float; startpositionz: Float; targetcoordx: Float; targetcoordy: Float; targetcoordz: Float; angle: Float; time: Float; visiblespeed: Float)
// body_size: 286
// callers (0): (none)
// callees (6): FUN_004a2504, FUN_004a328c, FUN_00706090, FUN_008474b8, FUN_00890d00, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectArrowTargetCoordsAngleExByHandle(gohandle: Integer;
   startpositionx: Float; startpositiony: Float; startpositionz: Float; targetcoordx: Float;
   targetcoordy: Float; targetcoordz: Float; angle: Float; time: Float; visiblespeed: Float) */

void __stdcall
SetGameObjectArrowTargetCoordsAngleExByHandle
          (int gohandle,float startpositionx,float startpositiony,float startpositionz,
          float targetcoordx,float targetcoordy,float targetcoordz,float angle,float time,
          float visiblespeed)

{
  int iVar1;
  undefined4 uVar2;
  int *piVar3;
  float10 in_ST0;
  undefined4 local_28;
  undefined4 local_24;
  undefined4 local_20;
  float local_1c;
  float local_18;
  float local_14;
  float local_10;
  float local_c;
  float local_8;
  
  uVar2 = GetDMScriptRoot();
  piVar3 = (int *)FUN_00706090(uVar2,gohandle);
  if (piVar3 != (int *)0x0) {
    local_10 = startpositionx;
    local_c = startpositiony;
    local_8 = startpositionz;
    local_1c = targetcoordx;
    local_18 = targetcoordy;
    local_14 = targetcoordz;
    iVar1 = piVar3[0x33];
    *(float *)(iVar1 + 0xac) = targetcoordx;
    *(float *)(iVar1 + 0xb0) = targetcoordy;
    *(float *)(iVar1 + 0xb4) = targetcoordz;
    *(float *)(iVar1 + 0xa0) = startpositionx;
    *(float *)(iVar1 + 0xa4) = startpositiony;
    *(float *)(iVar1 + 0xa8) = startpositionz;
    FUN_00890d00(piVar3[0x11],&local_10);
    (**(code **)(*piVar3 + 0xa4))(piVar3,piVar3[0x11]);
    FUN_004a2504(&local_1c,&local_10,&local_28);
    local_24 = 0;
    FUN_004a328c(&local_28);
    iVar1 = piVar3[0x33];
    *(undefined4 *)(iVar1 + 0xb8) = local_28;
    *(undefined4 *)(iVar1 + 0xbc) = local_24;
    *(undefined4 *)(iVar1 + 0xc0) = local_20;
    *(float *)(iVar1 + 0xc4) = angle;
    FUN_008474b8(&local_10,&local_1c);
    iVar1 = piVar3[0x33];
    *(float *)(iVar1 + 200) = (float)in_ST0;
    *(float *)(iVar1 + 0xcc) = visiblespeed / *(float *)(piVar3[0x33] + 200);
    *(float *)(iVar1 + 0xd4) = time;
  }
  return;
}


// ====================================================================== //
// addr:      0064a214
// name:      SetGameObjectArrowTargetCoordsByHandle
// signature: DWS-native: procedure SetGameObjectArrowTargetCoordsByHandle(gohandle: Integer; startpositionx: Float; startpositiony: Float; startpositionz: Float; targetcoordx: Float; targetcoordy: Float; targetcoordz: Float; speed: Float; time: Float)
// body_size: 264
// callers (0): (none)
// callees (6): FUN_004a2504, FUN_004a328c, FUN_00706090, FUN_00847314, FUN_00890d00, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectArrowTargetCoordsByHandle(gohandle: Integer; startpositionx:
   Float; startpositiony: Float; startpositionz: Float; targetcoordx: Float; targetcoordy: Float;
   targetcoordz: Float; speed: Float; time: Float) */

void __stdcall
SetGameObjectArrowTargetCoordsByHandle
          (int gohandle,float startpositionx,float startpositiony,float startpositionz,
          float targetcoordx,float targetcoordy,float targetcoordz,float speed,float time)

{
  int iVar1;
  undefined4 uVar2;
  int *piVar3;
  float10 in_ST0;
  undefined4 local_28;
  undefined4 local_24;
  undefined4 local_20;
  float local_1c;
  float local_18;
  float local_14;
  float local_10;
  float local_c;
  float local_8;
  
  uVar2 = GetDMScriptRoot();
  piVar3 = (int *)FUN_00706090(uVar2,gohandle);
  if (piVar3 != (int *)0x0) {
    local_10 = startpositionx;
    local_c = startpositiony;
    local_8 = startpositionz;
    local_1c = targetcoordx;
    local_18 = targetcoordy;
    local_14 = targetcoordz;
    iVar1 = piVar3[0x33];
    *(float *)(iVar1 + 0xac) = targetcoordx;
    *(float *)(iVar1 + 0xb0) = targetcoordy;
    *(float *)(iVar1 + 0xb4) = targetcoordz;
    *(float *)(iVar1 + 0xa0) = startpositionx;
    *(float *)(iVar1 + 0xa4) = startpositiony;
    *(float *)(iVar1 + 0xa8) = startpositionz;
    FUN_00890d00(piVar3[0x11],&local_10);
    (**(code **)(*piVar3 + 0xa4))(piVar3,piVar3[0x11]);
    FUN_004a2504(&local_1c,&local_10,&local_28);
    local_24 = 0;
    FUN_004a328c(&local_28);
    iVar1 = piVar3[0x33];
    *(undefined4 *)(iVar1 + 0xb8) = local_28;
    *(undefined4 *)(iVar1 + 0xbc) = local_24;
    *(undefined4 *)(iVar1 + 0xc0) = local_20;
    FUN_00847314(&local_10,&local_1c);
    iVar1 = piVar3[0x33];
    *(float *)(iVar1 + 0xc4) = (float)in_ST0;
    *(float *)(iVar1 + 200) = speed;
    *(float *)(iVar1 + 0xd4) = time;
  }
  return;
}


// ====================================================================== //
// addr:      0064a8a8
// name:      SetGameObjectArrowTargetEpsilonDistanceByHandle
// signature: DWS-native: procedure SetGameObjectArrowTargetEpsilonDistanceByHandle(gohandle: Integer; distance: Float)
// body_size: 39
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectArrowTargetEpsilonDistanceByHandle(gohandle: Integer;
   distance: Float) */

void __stdcall SetGameObjectArrowTargetEpsilonDistanceByHandle(int gohandle,float distance)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    *(float *)(*(int *)(iVar2 + 0xcc) + 0xd8) = distance;
  }
  return;
}


// ====================================================================== //
// addr:      0064db68
// name:      SetGameObjectAutoOffsetByHandle
// signature: DWS-native: procedure SetGameObjectAutoOffsetByHandle(gohandle: Integer; autooffset: Boolean)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007ca724, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectAutoOffsetByHandle(gohandle: Integer; autooffset: Boolean) */

void __stdcall SetGameObjectAutoOffsetByHandle(int gohandle,bool autooffset)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_007ca724(iVar2,autooffset);
  }
  return;
}


// ====================================================================== //
// addr:      0064ce98
// name:      SetGameObjectBoolValueByHandle
// signature: DWS-native: procedure SetGameObjectBoolValueByHandle(gohandle: Integer; const key: String; value: Boolean)
// body_size: 46
// callers (0): (none)
// callees (4): FUN_00706090, FUN_007c32ec, FUN_008641d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectBoolValueByHandle(gohandle: Integer; const key: String; value:
   Boolean) */

void __stdcall SetGameObjectBoolValueByHandle(int gohandle,char *key,bool value)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    uVar1 = FUN_007c32ec(iVar2);
    FUN_008641d8(uVar1,key,value);
  }
  return;
}


// ====================================================================== //
// addr:      0064d048
// name:      SetGameObjectBoolValueIndByHandle
// signature: DWS-native: procedure SetGameObjectBoolValueIndByHandle(gohandle: Integer; index: Integer; value: Boolean)
// body_size: 46
// callers (0): (none)
// callees (4): FUN_00706090, FUN_007c32ec, FUN_0086444c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectBoolValueIndByHandle(gohandle: Integer; index: Integer; value:
   Boolean) */

void __stdcall SetGameObjectBoolValueIndByHandle(int gohandle,int index,bool value)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    uVar1 = FUN_007c32ec(iVar2);
    FUN_0086444c(uVar1,index,value);
  }
  return;
}


// ====================================================================== //
// addr:      00652064
// name:      SetGameObjectBoundingDataByHandle
// signature: DWS-native: procedure SetGameObjectBoundingDataByHandle(const gohnd: Integer; val: Integer)
// body_size: 74
// callers (0): (none)
// callees (5): FUN_0040470c, FUN_00706090, FUN_0081fe94, FUN_008202a0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectBoundingDataByHandle(const gohnd: Integer; val: Integer) */

void __stdcall SetGameObjectBoundingDataByHandle(int gohnd,int val)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohnd);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(*(undefined4 *)(iVar3 + 0x98),&DAT_0081eca4);
    if (cVar1 != '\0') {
      FUN_0081fe94(*(undefined4 *)(iVar3 + 0x98),val & 0xff);
      FUN_008202a0(*(undefined4 *)(iVar3 + 0x98));
    }
  }
  return;
}


// ====================================================================== //
// addr:      00651fd8
// name:      SetGameObjectBoundingModeByHandle
// signature: DWS-native: procedure SetGameObjectBoundingModeByHandle(const gohnd: Integer; val: Integer)
// body_size: 74
// callers (0): (none)
// callees (5): FUN_0040470c, FUN_00706090, FUN_0081fe6c, FUN_008202a0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectBoundingModeByHandle(const gohnd: Integer; val: Integer) */

void __stdcall SetGameObjectBoundingModeByHandle(int gohnd,int val)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohnd);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(*(undefined4 *)(iVar3 + 0x98),&DAT_0081eca4);
    if (cVar1 != '\0') {
      FUN_0081fe6c(*(undefined4 *)(iVar3 + 0x98),val & 0xff);
      FUN_008202a0(*(undefined4 *)(iVar3 + 0x98));
    }
  }
  return;
}


// ====================================================================== //
// addr:      006520f0
// name:      SetGameObjectBoundingSpaceByHandle
// signature: DWS-native: procedure SetGameObjectBoundingSpaceByHandle(const gohnd: Integer; val: Integer)
// body_size: 74
// callers (0): (none)
// callees (5): FUN_0040470c, FUN_00706090, FUN_0081febc, FUN_008202a0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectBoundingSpaceByHandle(const gohnd: Integer; val: Integer) */

void __stdcall SetGameObjectBoundingSpaceByHandle(int gohnd,int val)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohnd);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(*(undefined4 *)(iVar3 + 0x98),&DAT_0081eca4);
    if (cVar1 != '\0') {
      FUN_0081febc(*(undefined4 *)(iVar3 + 0x98),val & 0xff);
      FUN_008202a0(*(undefined4 *)(iVar3 + 0x98));
    }
  }
  return;
}


// ====================================================================== //
// addr:      0065558c
// name:      SetGameObjectColIntMaskOptionsByHandle
// signature: DWS-native: procedure SetGameObjectColIntMaskOptionsByHandle(const gohandle: Integer; const optest, opwrite: Boolean)
// body_size: 99
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007cbd3c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectColIntMaskOptionsByHandle(const gohandle: Integer; const
   optest, opwrite: Boolean) */

void __stdcall SetGameObjectColIntMaskOptionsByHandle(int gohandle,bool optest,bool opwrite)

{
  int iVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 != 0) {
    iVar1 = *(int *)(iVar3 + 0xd0);
    *(undefined1 *)(iVar1 + 0x26) = 0;
    if (optest) {
      *(byte *)(iVar1 + 0x26) = *(byte *)(*(int *)(iVar3 + 0xd0) + 0x26) | 1;
    }
    if (opwrite) {
      *(byte *)(*(int *)(iVar3 + 0xd0) + 0x26) = *(byte *)(*(int *)(iVar3 + 0xd0) + 0x26) | 2;
    }
    FUN_007cbd3c(iVar3);
  }
  return;
}


// ====================================================================== //
// addr:      00655648
// name:      SetGameObjectColIntMaskTestPriorityOptionByHandle
// signature: DWS-native: procedure SetGameObjectColIntMaskTestPriorityOptionByHandle(const gohandle: Integer; const testpriorityoption: String)
// body_size: 73
// callers (0): (none)
// callees (4): FUN_00706090, FUN_007cbd3c, FUN_00895358, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectColIntMaskTestPriorityOptionByHandle(const gohandle: Integer;
   const testpriorityoption: String) */

void __stdcall
SetGameObjectColIntMaskTestPriorityOptionByHandle(int gohandle,char *testpriorityoption)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 != 0) {
    uVar1 = FUN_00895358(PTR_PTR_008fbde0,7,testpriorityoption,
                         *(undefined1 *)(*(int *)(iVar3 + 0xd0) + 0x28));
    *(undefined1 *)(*(int *)(iVar3 + 0xd0) + 0x28) = uVar1;
    FUN_007cbd3c(iVar3);
  }
  return;
}


// ====================================================================== //
// addr:      006555fc
// name:      SetGameObjectColIntMaskTestTypeOptionByHandle
// signature: DWS-native: procedure SetGameObjectColIntMaskTestTypeOptionByHandle(const gohandle: Integer; const testtypeoption: String)
// body_size: 73
// callers (0): (none)
// callees (4): FUN_00706090, FUN_007cbd3c, FUN_00895358, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectColIntMaskTestTypeOptionByHandle(const gohandle: Integer;
   const testtypeoption: String) */

void __stdcall SetGameObjectColIntMaskTestTypeOptionByHandle(int gohandle,char *testtypeoption)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 != 0) {
    uVar1 = FUN_00895358(PTR_PTR_008fca54,3,testtypeoption,
                         *(undefined1 *)(*(int *)(iVar3 + 0xd0) + 0x27));
    *(undefined1 *)(*(int *)(iVar3 + 0xd0) + 0x27) = uVar1;
    FUN_007cbd3c(iVar3);
  }
  return;
}


// ====================================================================== //
// addr:      0064d400
// name:      SetGameObjectCollidedStateNameByHandle
// signature: DWS-native: procedure SetGameObjectCollidedStateNameByHandle(gohandle: Integer; const statename: String)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007ce44c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectCollidedStateNameByHandle(gohandle: Integer; const statename:
   String) */

void __stdcall SetGameObjectCollidedStateNameByHandle(int gohandle,char *statename)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_007ce44c(iVar2,statename);
  }
  return;
}


// ====================================================================== //
// addr:      0064edf0
// name:      SetGameObjectCollidedTagByHandle
// signature: DWS-native: procedure SetGameObjectCollidedTagByHandle(gohandle: Integer; tag: Integer)
// body_size: 33
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectCollidedTagByHandle(gohandle: Integer; tag: Integer) */

void __stdcall SetGameObjectCollidedTagByHandle(int gohandle,int tag)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    *(int *)(iVar2 + 0x170) = tag;
  }
  return;
}


// ====================================================================== //
// addr:      00656028
// name:      SetGameObjectCurrentFrameBlendByHandle
// signature: DWS-native: procedure SetGameObjectCurrentFrameBlendByHandle(const gohandle, currentframeblend: Integer)
// body_size: 75
// callers (0): (none)
// callees (4): FUN_00706090, FUN_007c76a8, FUN_007c775c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectCurrentFrameBlendByHandle(const gohandle, currentframeblend:
   Integer) */

void __stdcall SetGameObjectCurrentFrameBlendByHandle(int gohandle,int currentframeblend)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_007c775c(iVar2,currentframeblend);
    iVar3 = FUN_007c76a8(iVar2);
    if (*(int *)(iVar3 + 0x98) == *(int *)(iVar2 + 0xa4)) {
      iVar2 = FUN_007c76a8(iVar2);
      *(int *)(iVar2 + 0x124) = currentframeblend;
    }
  }
  return;
}


// ====================================================================== //
// addr:      00645d70
// name:      SetGameObjectCurrentFrameByHandle
// signature: DWS-native: procedure SetGameObjectCurrentFrameByHandle(gohandle: Integer; currentframe: Integer)
// body_size: 75
// callers (0): (none)
// callees (4): FUN_00706090, FUN_007c76a8, FUN_007c773c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectCurrentFrameByHandle(gohandle: Integer; currentframe: Integer)
    */

void __stdcall SetGameObjectCurrentFrameByHandle(int gohandle,int currentframe)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_007c773c(iVar2,currentframe);
    iVar3 = FUN_007c76a8(iVar2);
    if (*(int *)(iVar3 + 0x98) == *(int *)(iVar2 + 0xa4)) {
      iVar2 = FUN_007c76a8(iVar2);
      *(int *)(iVar2 + 0xf0) = currentframe;
    }
  }
  return;
}


// ====================================================================== //
// addr:      00656260
// name:      SetGameObjectCurrentFrameDeltaByHandle
// signature: DWS-native: procedure SetGameObjectCurrentFrameDeltaByHandle(const gohandle: Integer; const delta: Float)
// body_size: 80
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007c76a8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectCurrentFrameDeltaByHandle(const gohandle: Integer; const
   delta: Float) */

void __stdcall SetGameObjectCurrentFrameDeltaByHandle(int gohandle,float delta)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    *(float *)(*(int *)(iVar2 + 0xa4) + 0xb8) = delta;
    iVar3 = FUN_007c76a8(iVar2);
    if (*(int *)(iVar3 + 0x98) == *(int *)(iVar2 + 0xa4)) {
      iVar2 = FUN_007c76a8(iVar2);
      *(float *)(iVar2 + 0xf4) = delta;
    }
  }
  return;
}


// ====================================================================== //
// addr:      006521d0
// name:      SetGameObjectCustomBoundingAABBByHandle
// signature: DWS-native: procedure SetGameObjectCustomBoundingAABBByHandle(const gohnd: Integer; const minx, miny, minz, maxx, maxy, maxz: Float)
// body_size: 115
// callers (0): (none)
// callees (5): FUN_0040470c, FUN_00706090, FUN_0081fee4, FUN_008202a0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectCustomBoundingAABBByHandle(const gohnd: Integer; const minx,
   miny, minz, maxx, maxy, maxz: Float) */

void __stdcall
SetGameObjectCustomBoundingAABBByHandle
          (int gohnd,float minx,float miny,float minz,float maxx,float maxy,float maxz)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  float local_1c;
  float local_18;
  float local_14;
  float local_10;
  float local_c;
  float local_8;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohnd);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(*(undefined4 *)(iVar3 + 0x98),&DAT_0081eca4);
    if (cVar1 != '\0') {
      local_1c = minx;
      local_18 = miny;
      local_14 = minz;
      local_10 = maxx;
      local_c = maxy;
      local_8 = maxz;
      FUN_0081fee4(*(undefined4 *)(iVar3 + 0x98),&local_1c);
      FUN_008202a0(*(undefined4 *)(iVar3 + 0x98));
    }
  }
  return;
}


// ====================================================================== //
// addr:      00652468
// name:      SetGameObjectCustomBoundingSphereByHandle
// signature: DWS-native: procedure SetGameObjectCustomBoundingSphereByHandle(const gohnd: Integer; val: Float)
// body_size: 74
// callers (0): (none)
// callees (5): FUN_0040470c, FUN_00706090, FUN_0081ff38, FUN_008202a0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectCustomBoundingSphereByHandle(const gohnd: Integer; val: Float)
    */

void __stdcall SetGameObjectCustomBoundingSphereByHandle(int gohnd,float val)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohnd);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(*(undefined4 *)(iVar3 + 0x98),&DAT_0081eca4);
    if (cVar1 != '\0') {
      FUN_0081ff38(*(undefined4 *)(iVar3 + 0x98));
      FUN_008202a0(*(undefined4 *)(iVar3 + 0x98));
    }
  }
  return;
}


// ====================================================================== //
// addr:      006484dc
// name:      SetGameObjectCustomNameByHandle
// signature: DWS-native: procedure SetGameObjectCustomNameByHandle(gohandle: Integer; const sname: String)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007c7d84, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectCustomNameByHandle(gohandle: Integer; const sname: String) */

void __stdcall SetGameObjectCustomNameByHandle(int gohandle,char *sname)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_007c7d84(iVar2,sname);
  }
  return;
}


// ====================================================================== //
// addr:      00656d64
// name:      SetGameObjectDecalHandleByHandle
// signature: DWS-native: procedure SetGameObjectDecalHandleByHandle(const gohnd, dechnd: Integer)
// body_size: 119
// callers (0): (none)
// callees (5): FUN_0040470c, FUN_00706090, FUN_00710220, FUN_0080c7d0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectDecalHandleByHandle(const gohnd, dechnd: Integer) */

void __stdcall SetGameObjectDecalHandleByHandle(int gohnd,int dechnd)

{
  char cVar1;
  undefined4 uVar2;
  int *piVar3;
  int iVar4;
  
  uVar2 = GetDMScriptRoot();
  piVar3 = (int *)FUN_00706090(uVar2,gohnd);
  if (piVar3 != (int *)0x0) {
    if (piVar3[0x36] != 0) {
      iVar4 = GetDMScriptRoot();
      uVar2 = FUN_00710220(*(undefined4 *)(iVar4 + 0x4c));
      FUN_0080c7d0(uVar2,piVar3[0x36]);
      piVar3[0x36] = 0;
    }
    if (dechnd != 0) {
      cVar1 = FUN_0040470c(dechnd,&PTR_FUN_00809788);
      if (cVar1 != '\0') {
        piVar3[0x36] = dechnd;
        *(int **)(dechnd + 0xc) = piVar3;
        (**(code **)(*piVar3 + 0xa4))(piVar3,piVar3[0x11]);
      }
    }
  }
  return;
}


// ====================================================================== //
// addr:      00656534
// name:      SetGameObjectDeferredFrameBlendByHandle
// signature: DWS-native: procedure SetGameObjectDeferredFrameBlendByHandle(const gohandle: Integer; const def: Boolean)
// body_size: 39
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectDeferredFrameBlendByHandle(const gohandle: Integer; const def:
   Boolean) */

void __stdcall SetGameObjectDeferredFrameBlendByHandle(int gohandle,bool def)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    *(bool *)(*(int *)(iVar2 + 0xa4) + 0x128) = def;
  }
  return;
}


// ====================================================================== //
// addr:      006565b8
// name:      SetGameObjectDeferredFramesByHandle
// signature: DWS-native: procedure SetGameObjectDeferredFramesByHandle(const gohandle: Integer; const defcurrentframe, defstartframe, defendframe: Integer)
// body_size: 57
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectDeferredFramesByHandle(const gohandle: Integer; const
   defcurrentframe, defstartframe, defendframe: Integer) */

void __stdcall
SetGameObjectDeferredFramesByHandle
          (int gohandle,int defcurrentframe,int defstartframe,int defendframe)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    iVar2 = *(int *)(iVar2 + 0xa4);
    *(int *)(iVar2 + 300) = defcurrentframe;
    *(int *)(iVar2 + 0x130) = defstartframe;
    *(int *)(iVar2 + 0x134) = defendframe;
  }
  return;
}


// ====================================================================== //
// addr:      006561b4
// name:      SetGameObjectEndFrameBlendByHandle
// signature: DWS-native: procedure SetGameObjectEndFrameBlendByHandle(const gohandle, endframeblend: Integer)
// body_size: 80
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007c76a8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectEndFrameBlendByHandle(const gohandle, endframeblend: Integer)
    */

void __stdcall SetGameObjectEndFrameBlendByHandle(int gohandle,int endframeblend)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    *(int *)(*(int *)(iVar2 + 0xa4) + 0xcc) = endframeblend;
    iVar3 = FUN_007c76a8(iVar2);
    if (*(int *)(iVar3 + 0x98) == *(int *)(iVar2 + 0xa4)) {
      iVar2 = FUN_007c76a8(iVar2);
      *(int *)(iVar2 + 300) = endframeblend;
    }
  }
  return;
}


// ====================================================================== //
// addr:      00655fb8
// name:      SetGameObjectEndFrameByHandle
// signature: DWS-native: procedure SetGameObjectEndFrameByHandle(const gohandle, endframe: Integer)
// body_size: 75
// callers (0): (none)
// callees (4): FUN_00706090, FUN_007c76a8, FUN_007c771c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectEndFrameByHandle(const gohandle, endframe: Integer) */

void __stdcall SetGameObjectEndFrameByHandle(int gohandle,int endframe)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_007c771c(iVar2,endframe);
    iVar3 = FUN_007c76a8(iVar2);
    if (*(int *)(iVar3 + 0x98) == *(int *)(iVar2 + 0xa4)) {
      iVar2 = FUN_007c76a8(iVar2);
      *(int *)(iVar2 + 0xe8) = endframe;
    }
  }
  return;
}


// ====================================================================== //
// addr:      00648810
// name:      SetGameObjectEpsilonAngleByHandle
// signature: DWS-native: procedure SetGameObjectEpsilonAngleByHandle(gohandle: Integer; epsilonangle: Float)
// body_size: 36
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectEpsilonAngleByHandle(gohandle: Integer; epsilonangle: Float)
    */

void __stdcall SetGameObjectEpsilonAngleByHandle(int gohandle,float epsilonangle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    *(float *)(*(int *)(iVar2 + 0xcc) + 0x40) = epsilonangle;
  }
  return;
}


// ====================================================================== //
// addr:      00648758
// name:      SetGameObjectEpsilonDistanceByHandle
// signature: DWS-native: procedure SetGameObjectEpsilonDistanceByHandle(gohandle: Integer; epsilondistance: Float)
// body_size: 36
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectEpsilonDistanceByHandle(gohandle: Integer; epsilondistance:
   Float) */

void __stdcall SetGameObjectEpsilonDistanceByHandle(int gohandle,float epsilondistance)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    *(float *)(*(int *)(iVar2 + 0xcc) + 0x3c) = epsilondistance;
  }
  return;
}


// ====================================================================== //
// addr:      0064e290
// name:      SetGameObjectExecuteStateCollidedGameObjectsByHandle
// signature: DWS-native: procedure SetGameObjectExecuteStateCollidedGameObjectsByHandle(gohandle: Integer; const state: String)
// body_size: 230
// callers (0): (none)
// callees (12): FUN_00405400, FUN_00405498, FUN_0040be30, FUN_00706090, FUN_007c330c, FUN_007c3328, FUN_007ca4f8, FUN_007ce3c0, ... +4 more
// ====================================================================== //


/* DWS-native: procedure SetGameObjectExecuteStateCollidedGameObjectsByHandle(gohandle: Integer;
   const state: String) */

void __stdcall SetGameObjectExecuteStateCollidedGameObjectsByHandle(int gohandle,char *state)

{
  undefined1 *puVar1;
  char cVar2;
  undefined4 uVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_2c;
  undefined1 *puStack_28;
  undefined1 *puStack_24;
  undefined4 local_14;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  puStack_24 = &stack0xfffffffc;
  local_14 = 0;
  local_c = 0;
  puStack_28 = &LAB_0064e376;
  uStack_2c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_2c;
  uVar3 = GetDMScriptRoot();
  iVar4 = FUN_00706090(uVar3,gohandle);
  if (iVar4 != 0) {
    local_10 = 0xffffffff;
    FUN_00405498(&local_c,state);
    iVar5 = FUN_007ce3c0(iVar4);
    iVar5 = iVar5 + -1;
    if (-1 < iVar5) {
      do {
        iVar6 = FUN_007ce3cc(iVar4,iVar5);
        cVar2 = FUN_007c330c(iVar6);
        if (cVar2 != '\0') {
          cVar2 = FUN_007c3328(iVar6);
          if (cVar2 != '\0') {
            local_8 = *(undefined4 *)(*(int *)(*(int *)(iVar6 + 200) + 0x28) + 0x10);
            FUN_00863e74(local_8,local_10,&local_14);
            cVar2 = FUN_0040be30(local_14,local_c);
            if (cVar2 == '\0') {
              local_10 = FUN_00863c3c(local_8,local_c);
            }
            *(int *)(iVar6 + 0xb4) = iVar4;
            FUN_007ca4f8(iVar6,local_10);
          }
        }
        iVar5 = iVar5 + -1;
      } while (iVar5 != -1);
    }
  }
  puVar1 = puStack_24;
  *in_FS_OFFSET = uStack_2c;
  puStack_24 = &LAB_0064e37d;
  puStack_28 = (undefined1 *)0x64e36d;
  FUN_00405400(&local_14,uStack_2c,puVar1);
  puStack_28 = (undefined1 *)0x64e375;
  FUN_00405400(&local_c);
  return;
}


// ====================================================================== //
// addr:      0064c2b0
// name:      SetGameObjectFloatValueByHandle
// signature: DWS-native: procedure SetGameObjectFloatValueByHandle(gohandle: Integer; const key: String; value: Float)
// body_size: 57
// callers (0): (none)
// callees (5): FUN_00706090, FUN_007c32ec, FUN_007c330c, FUN_00864040, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectFloatValueByHandle(gohandle: Integer; const key: String;
   value: Float) */

void __stdcall SetGameObjectFloatValueByHandle(int gohandle,char *key,float value)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 extraout_ECX;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 != 0) {
    cVar1 = FUN_007c330c(iVar3);
    if (cVar1 != '\0') {
      uVar2 = FUN_007c32ec(iVar3);
      FUN_00864040(uVar2,key,extraout_ECX,value);
    }
  }
  return;
}


// ====================================================================== //
// addr:      0064cfe8
// name:      SetGameObjectFloatValueIndByHandle
// signature: DWS-native: procedure SetGameObjectFloatValueIndByHandle(gohandle: Integer; index: Integer; value: Float)
// body_size: 46
// callers (0): (none)
// callees (4): FUN_00706090, FUN_007c32ec, FUN_0086429c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectFloatValueIndByHandle(gohandle: Integer; index: Integer;
   value: Float) */

void __stdcall SetGameObjectFloatValueIndByHandle(int gohandle,int index,float value)

{
  undefined4 uVar1;
  int iVar2;
  undefined4 extraout_ECX;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    uVar1 = FUN_007c32ec(iVar2);
    FUN_0086429c(uVar1,index,extraout_ECX,value);
  }
  return;
}


// ====================================================================== //
// addr:      00649ad0
// name:      SetGameObjectFlyByHandle
// signature: DWS-native: procedure SetGameObjectFlyByHandle(gohandle: Integer; fly: Boolean)
// body_size: 44
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007cfe74, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectFlyByHandle(gohandle: Integer; fly: Boolean) */

void __stdcall SetGameObjectFlyByHandle(int gohandle,bool fly)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    iVar2 = FUN_007cfe74(iVar2);
    *(bool *)(iVar2 + 0x9c) = fly;
  }
  return;
}


// ====================================================================== //
// addr:      00650288
// name:      SetGameObjectFrameAnimationSynchronizeOptionByHandle
// signature: DWS-native: procedure SetGameObjectFrameAnimationSynchronizeOptionByHandle(gohandle: Integer; option: Integer)
// body_size: 51
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectFrameAnimationSynchronizeOptionByHandle(gohandle: Integer;
   option: Integer) */

void __stdcall SetGameObjectFrameAnimationSynchronizeOptionByHandle(int gohandle,int option)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if ((iVar2 != 0) && (*(int *)(*(int *)(iVar2 + 200) + 0x3c) != 0)) {
    *(undefined1 *)(*(int *)(*(int *)(iVar2 + 200) + 0x3c) + 0x11) = (undefined1)option;
  }
  return;
}


// ====================================================================== //
// addr:      00650340
// name:      SetGameObjectInLoadStateNameByHandle
// signature: DWS-native: procedure SetGameObjectInLoadStateNameByHandle(gohandle: Integer; state: String)
// body_size: 87
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00405454, FUN_004058b0, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectInLoadStateNameByHandle(gohandle: Integer; state: String) */

void __stdcall SetGameObjectInLoadStateNameByHandle(int gohandle,char *state)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x65034c;
  FUN_004058b0(state);
  puStack_10 = &LAB_00650397;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 != 0) {
    FUN_00405454(*(int *)(*(int *)(iVar3 + 200) + 0x28) + 0x38,state);
  }
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_0065039e;
  puStack_10 = (undefined1 *)0x650396;
  FUN_00405400(&state,uStack_14,puVar1);
  return;
}


// ====================================================================== //
// addr:      0064c238
// name:      SetGameObjectIntValueByHandle
// signature: DWS-native: procedure SetGameObjectIntValueByHandle(gohandle: Integer; const key: String; value: Integer)
// body_size: 57
// callers (0): (none)
// callees (5): FUN_00706090, FUN_007c32ec, FUN_007c330c, FUN_008640f4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectIntValueByHandle(gohandle: Integer; const key: String; value:
   Integer) */

void __stdcall SetGameObjectIntValueByHandle(int gohandle,char *key,int value)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 != 0) {
    cVar1 = FUN_007c330c(iVar3);
    if (cVar1 != '\0') {
      uVar2 = FUN_007c32ec(iVar3);
      FUN_008640f4(uVar2,key,value);
    }
  }
  return;
}


// ====================================================================== //
// addr:      0064cf70
// name:      SetGameObjectIntValueIndByHandle
// signature: DWS-native: procedure SetGameObjectIntValueIndByHandle(gohandle: Integer; index: Integer; value: Integer)
// body_size: 57
// callers (0): (none)
// callees (5): FUN_00706090, FUN_007c32ec, FUN_007c330c, FUN_00864350, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectIntValueIndByHandle(gohandle: Integer; index: Integer; value:
   Integer) */

void __stdcall SetGameObjectIntValueIndByHandle(int gohandle,int index,int value)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 != 0) {
    cVar1 = FUN_007c330c(iVar3);
    if (cVar1 != '\0') {
      uVar2 = FUN_007c32ec(iVar3);
      FUN_00864350(uVar2,index,value);
    }
  }
  return;
}


// ====================================================================== //
// addr:      00655eac
// name:      SetGameObjectIntervalFactorByHandle
// signature: DWS-native: procedure SetGameObjectIntervalFactorByHandle(const gohandle: Integer; const intervalfactor: Float)
// body_size: 39
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectIntervalFactorByHandle(const gohandle: Integer; const
   intervalfactor: Float) */

void __stdcall SetGameObjectIntervalFactorByHandle(int gohandle,float intervalfactor)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    *(float *)(*(int *)(iVar2 + 0xa4) + 0xf8) = intervalfactor;
  }
  return;
}


// ====================================================================== //
// addr:      0064d0b4
// name:      SetGameObjectKeyNameIndByHandle
// signature: DWS-native: procedure SetGameObjectKeyNameIndByHandle(gohandle: Integer; index: Integer; const name: String)
// body_size: 46
// callers (0): (none)
// callees (4): FUN_00706090, FUN_007c32ec, FUN_008644a0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectKeyNameIndByHandle(gohandle: Integer; index: Integer; const
   name: String) */

void __stdcall SetGameObjectKeyNameIndByHandle(int gohandle,int index,char *name)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    uVar1 = FUN_007c32ec(iVar2);
    FUN_008644a0(uVar1,index,name);
  }
  return;
}


// ====================================================================== //
// addr:      0064e388
// name:      SetGameObjectLODActorIndexByHandle
// signature: DWS-native: procedure SetGameObjectLODActorIndexByHandle(gohandle: Integer; index: Integer)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007c75c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectLODActorIndexByHandle(gohandle: Integer; index: Integer) */

void __stdcall SetGameObjectLODActorIndexByHandle(int gohandle,int index)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_007c75c8(iVar2,index);
  }
  return;
}


// ====================================================================== //
// addr:      0064bad4
// name:      SetGameObjectLODActorNameByHandle
// signature: DWS-native: procedure SetGameObjectLODActorNameByHandle(gohandle: Integer; const lodactorname: String)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007c74e8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectLODActorNameByHandle(gohandle: Integer; const lodactorname:
   String) */

void __stdcall SetGameObjectLODActorNameByHandle(int gohandle,char *lodactorname)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_007c74e8(iVar2,lodactorname);
  }
  return;
}


// ====================================================================== //
// addr:      00645fb4
// name:      SetGameObjectMaterialNameByHandle
// signature: DWS-native: procedure SetGameObjectMaterialNameByHandle(gohandle: Integer; const materialname: String)
// body_size: 53
// callers (0): (none)
// callees (4): FUN_00568c70, FUN_00706090, FUN_007c7cbc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMaterialNameByHandle(gohandle: Integer; const materialname:
   String) */

void __stdcall SetGameObjectMaterialNameByHandle(int gohandle,char *materialname)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    iVar3 = FUN_00568c70(*(undefined4 *)(iVar2 + 0xa4));
    if (iVar3 != 0) {
      FUN_007c7cbc(iVar2,materialname);
    }
  }
  return;
}


// ====================================================================== //
// addr:      0065362c
// name:      SetGameObjectMatrixByHandle
// signature: DWS-native: procedure SetGameObjectMatrixByHandle(const gohandle: integer; posx, posy, posz, dirx, diry, dirz, upx, upy, upz: Float)
// body_size: 263
// callers (0): (none)
// callees (7): FUN_004a3858, FUN_004c9df0, FUN_00706090, FUN_007cfd08, FUN_007cfda0, FUN_00890c98, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMatrixByHandle(const gohandle: integer; posx, posy, posz,
   dirx, diry, dirz, upx, upy, upz: Float) */

void __stdcall
SetGameObjectMatrixByHandle
          (int gohandle,float posx,float posy,float posz,float dirx,float diry,float dirz,float upx,
          float upy,float upz)

{
  int iVar1;
  char cVar2;
  undefined4 uVar3;
  int *piVar4;
  undefined1 local_10 [12];
  
  uVar3 = GetDMScriptRoot();
  piVar4 = (int *)FUN_00706090(uVar3,gohandle);
  if (piVar4 == (int *)0x0) {
    return;
  }
  iVar1 = piVar4[0x11];
  *(float *)(iVar1 + 0x1c) = posx;
  *(float *)(iVar1 + 0x20) = posy;
  *(float *)(iVar1 + 0x24) = posz;
  iVar1 = piVar4[0x12];
  *(float *)(iVar1 + 0x1c) = dirx;
  *(float *)(iVar1 + 0x20) = diry;
  *(float *)(iVar1 + 0x24) = dirz;
  iVar1 = piVar4[0x13];
  *(float *)(iVar1 + 0x1c) = upx;
  *(float *)(iVar1 + 0x20) = upy;
  *(float *)(iVar1 + 0x24) = upz;
  FUN_007cfd08(piVar4);
  FUN_00890c98(piVar4[0x11],local_10);
  cVar2 = FUN_004a3858(local_10,PTR_DAT_008fc308);
  if (cVar2 != '\0') {
    FUN_00890c98(piVar4[0x12],local_10);
    cVar2 = FUN_004a3858(local_10,PTR_DAT_008fc358);
    if (cVar2 != '\0') {
      FUN_00890c98(piVar4[0x13],local_10);
      cVar2 = FUN_004a3858(local_10,PTR_DAT_008fc6bc);
      if (cVar2 != '\0') {
        FUN_00890c98(piVar4[0x14],local_10);
        cVar2 = FUN_004a3858(local_10,PTR_DAT_008fba84);
        if (cVar2 != '\0') {
          FUN_004c9df0(piVar4,1);
          FUN_007cfda0(piVar4);
          goto LAB_0065371f;
        }
      }
    }
  }
  FUN_004c9df0(piVar4,0);
LAB_0065371f:
  (**(code **)(*piVar4 + 0xa4))(piVar4,piVar4[0x13]);
  return;
}


// ====================================================================== //
// addr:      0065609c
// name:      SetGameObjectMaxFrameBlendByHandle
// signature: DWS-native: procedure SetGameObjectMaxFrameBlendByHandle(const gohandle, maxframeblend: Integer)
// body_size: 39
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMaxFrameBlendByHandle(const gohandle, maxframeblend: Integer)
    */

void __stdcall SetGameObjectMaxFrameBlendByHandle(int gohandle,int maxframeblend)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    *(int *)(*(int *)(iVar2 + 0xa4) + 0xc0) = maxframeblend;
  }
  return;
}


// ====================================================================== //
// addr:      006560ec
// name:      SetGameObjectMinFrameBlendByHandle
// signature: DWS-native: procedure SetGameObjectMinFrameBlendByHandle(const gohandle, minframeblend: Integer)
// body_size: 39
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMinFrameBlendByHandle(const gohandle, minframeblend: Integer)
    */

void __stdcall SetGameObjectMinFrameBlendByHandle(int gohandle,int minframeblend)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    *(int *)(*(int *)(iVar2 + 0xa4) + 0xc4) = minframeblend;
  }
  return;
}


// ====================================================================== //
// addr:      00648b9c
// name:      SetGameObjectOffsetYByHandle
// signature: DWS-native: procedure SetGameObjectOffsetYByHandle(gohandle: Integer; y: Float)
// body_size: 39
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectOffsetYByHandle(gohandle: Integer; y: Float) */

void __stdcall SetGameObjectOffsetYByHandle(int gohandle,float y)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    *(float *)(*(int *)(*(int *)(iVar2 + 200) + 0x4c) + 0x10) = y;
  }
  return;
}


// ====================================================================== //
// addr:      00655208
// name:      SetGameObjectOrientationByHandle
// signature: DWS-native: procedure SetGameObjectOrientationByHandle(gohandle: Integer; up_x: Float; up_y: Float; up_z: Float; dir_x: Float; dir_y: Float; dir_z: Float)
// body_size: 62
// callers (0): (none)
// callees (3): FUN_00706090, FUN_00890c10, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectOrientationByHandle(gohandle: Integer; up_x: Float; up_y:
   Float; up_z: Float; dir_x: Float; dir_y: Float; dir_z: Float) */

void __stdcall
SetGameObjectOrientationByHandle
          (int gohandle,float up_x,float up_y,float up_z,float dir_x,float dir_y,float dir_z)

{
  int iVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 != 0) {
    iVar1 = *(int *)(iVar3 + 0x4c);
    *(float *)(iVar1 + 0x1c) = up_x;
    *(float *)(iVar1 + 0x20) = up_y;
    *(float *)(iVar1 + 0x24) = up_z;
    FUN_00890c10(*(undefined4 *)(iVar3 + 0x48),iVar1,up_z,dir_z,dir_y,dir_x);
  }
  return;
}


// ====================================================================== //
// addr:      00656234
// name:      SetGameObjectOrignIntervalByHandle
// signature: DWS-native: procedure SetGameObjectOrignIntervalByHandle(const gohandle, origninterval: Integer)
// body_size: 44
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007c76a8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectOrignIntervalByHandle(const gohandle, origninterval: Integer)
    */

void __stdcall SetGameObjectOrignIntervalByHandle(int gohandle,int origninterval)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    iVar2 = FUN_007c76a8(iVar2);
    *(int *)(iVar2 + 0x100) = origninterval;
  }
  return;
}


// ====================================================================== //
// addr:      0064ae40
// name:      SetGameObjectPickedByHandle
// signature: DWS-native: procedure SetGameObjectPickedByHandle(gohandle: Integer; picked: Boolean)
// body_size: 201
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectPickedByHandle(gohandle: Integer; picked: Boolean) */

void __stdcall SetGameObjectPickedByHandle(int gohandle,bool picked)

{
  int *piVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 != 0) {
    *(bool *)(iVar3 + 0x150) = picked;
    if (picked) {
      iVar4 = GetDMScriptRoot();
      if (*(int *)(*(int *)(iVar4 + 0x4c) + 100) != 0) {
        iVar4 = GetDMScriptRoot();
        piVar1 = *(int **)(*(int *)(*(int *)(iVar4 + 0x4c) + 100) + 0x164);
        (**(code **)(*piVar1 + 4))(piVar1,iVar3);
      }
      iVar4 = GetDMScriptRoot();
      if (*(int *)(*(int *)(iVar4 + 0x4c) + 0x68) != 0) {
        iVar4 = GetDMScriptRoot();
        piVar1 = *(int **)(*(int *)(*(int *)(iVar4 + 0x4c) + 0x68) + 0xf0);
        (**(code **)(*piVar1 + 4))(piVar1,iVar3);
      }
    }
    else {
      iVar4 = GetDMScriptRoot();
      if (*(int *)(*(int *)(iVar4 + 0x4c) + 100) != 0) {
        iVar4 = GetDMScriptRoot();
        piVar1 = *(int **)(*(int *)(*(int *)(iVar4 + 0x4c) + 100) + 0x164);
        (**(code **)(*piVar1 + 8))(piVar1,iVar3);
      }
      iVar4 = GetDMScriptRoot();
      if (*(int *)(*(int *)(iVar4 + 0x4c) + 0x68) != 0) {
        iVar4 = GetDMScriptRoot();
        piVar1 = *(int **)(*(int *)(*(int *)(iVar4 + 0x4c) + 0x68) + 0xf0);
        (**(code **)(*piVar1 + 8))(piVar1,iVar3);
      }
    }
  }
  return;
}


// ====================================================================== //
// addr:      0064747c
// name:      SetGameObjectPitchAngleByHandle
// signature: DWS-native: procedure SetGameObjectPitchAngleByHandle(gohandle: Integer; pitchangle: Float)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_004cb1b4, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectPitchAngleByHandle(gohandle: Integer; pitchangle: Float) */

void __stdcall SetGameObjectPitchAngleByHandle(int gohandle,float pitchangle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_004cb1b4();
  }
  return;
}


// ====================================================================== //
// addr:      0064aca4
// name:      SetGameObjectPlayableObjectByHandle
// signature: DWS-native: procedure SetGameObjectPlayableObjectByHandle(gohandle: Integer; playableobject: Boolean)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007c7ed8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectPlayableObjectByHandle(gohandle: Integer; playableobject:
   Boolean) */

void __stdcall SetGameObjectPlayableObjectByHandle(int gohandle,bool playableobject)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_007c7ed8(iVar2,playableobject);
  }
  return;
}


// ====================================================================== //
// addr:      00655ab8
// name:      SetGameObjectPlayerHandleByHandle
// signature: DWS-native: procedure SetGameObjectPlayerHandleByHandle(const gohandle, newplayerhandle: Integer)
// body_size: 69
// callers (0): (none)
// callees (4): FUN_00706090, FUN_00706180, FUN_0078ed10, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectPlayerHandleByHandle(const gohandle, newplayerhandle: Integer)
    */

void __stdcall SetGameObjectPlayerHandleByHandle(int gohandle,int newplayerhandle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  uVar1 = GetDMScriptRoot();
  iVar3 = FUN_00706180(uVar1,newplayerhandle);
  if (((iVar2 != 0) && (iVar3 != 0)) && (*(int *)(iVar2 + 0xa8) != 0)) {
    FUN_0078ed10(*(undefined4 *)(iVar2 + 0xa8),iVar2,iVar3);
  }
  return;
}


// ====================================================================== //
// addr:      00648628
// name:      SetGameObjectPlayerNameByHandle
// signature: DWS-native: procedure SetGameObjectPlayerNameByHandle(gohandle: Integer; const newplayername: String)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007c7e30, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectPlayerNameByHandle(gohandle: Integer; const newplayername:
   String) */

void __stdcall SetGameObjectPlayerNameByHandle(int gohandle,char *newplayername)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_007c7e30(iVar2,newplayername);
  }
  return;
}


// ====================================================================== //
// addr:      00646edc
// name:      SetGameObjectPositionByHandle
// signature: DWS-native: procedure SetGameObjectPositionByHandle(gohandle: Integer; x: Float; y: Float; z: Float)
// body_size: 79
// callers (0): (none)
// callees (3): FUN_004c9f24, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectPositionByHandle(gohandle: Integer; x: Float; y: Float; z:
   Float) */

void __stdcall SetGameObjectPositionByHandle(int gohandle,float x,float y,float z)

{
  int iVar1;
  undefined4 uVar2;
  int *piVar3;
  
  uVar2 = GetDMScriptRoot();
  piVar3 = (int *)FUN_00706090(uVar2,gohandle);
  if (piVar3 != (int *)0x0) {
    iVar1 = piVar3[0x11];
    *(float *)(iVar1 + 0x1c) = x;
    *(float *)(iVar1 + 0x20) = y;
    *(float *)(iVar1 + 0x24) = z;
    (**(code **)(*piVar3 + 0xa8))();
    FUN_004c9f24(piVar3);
    (**(code **)(*piVar3 + 0xa4))(piVar3,piVar3[0x11]);
  }
  return;
}


// ====================================================================== //
// addr:      00647524
// name:      SetGameObjectRollAngleByHandle
// signature: DWS-native: procedure SetGameObjectRollAngleByHandle(gohandle: Integer; rollangle: Float)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_004cb374, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectRollAngleByHandle(gohandle: Integer; rollangle: Float) */

void __stdcall SetGameObjectRollAngleByHandle(int gohandle,float rollangle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_004cb374();
  }
  return;
}


// ====================================================================== //
// addr:      006494d8
// name:      SetGameObjectRotatingTargetCoordsByHandle
// signature: DWS-native: procedure SetGameObjectRotatingTargetCoordsByHandle(gohandle: Integer; x: Float; y: Float; z: Float)
// body_size: 80
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectRotatingTargetCoordsByHandle(gohandle: Integer; x: Float; y:
   Float; z: Float) */

void __stdcall SetGameObjectRotatingTargetCoordsByHandle(int gohandle,float x,float y,float z)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    iVar2 = *(int *)(iVar2 + 0xcc);
    *(float *)(iVar2 + 0x8c) = x;
    *(float *)(iVar2 + 0x90) = y;
    *(float *)(iVar2 + 0x94) = z;
  }
  return;
}


// ====================================================================== //
// addr:      0064939c
// name:      SetGameObjectRotatingTargetVectorByHandle
// signature: DWS-native: procedure SetGameObjectRotatingTargetVectorByHandle(gohandle: Integer; x: Float; y: Float; z: Float)
// body_size: 80
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectRotatingTargetVectorByHandle(gohandle: Integer; x: Float; y:
   Float; z: Float) */

void __stdcall SetGameObjectRotatingTargetVectorByHandle(int gohandle,float x,float y,float z)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    iVar2 = *(int *)(iVar2 + 0xcc);
    *(float *)(iVar2 + 0x80) = x;
    *(float *)(iVar2 + 0x84) = y;
    *(float *)(iVar2 + 0x88) = z;
  }
  return;
}


// ====================================================================== //
// addr:      00657670
// name:      SetGameObjectRotationDampingByHandle
// signature: DWS-native: procedure SetGameObjectRotationDampingByHandle(hnd: Integer; constant, linear, quadratic: Float)
// body_size: 46
// callers (0): (none)
// callees (4): FUN_005f1648, FUN_005f1868, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectRotationDampingByHandle(hnd: Integer; constant, linear,
   quadratic: Float) */

void __stdcall
SetGameObjectRotationDampingByHandle(int hnd,float constant,float linear,float quadratic)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,hnd);
  if (iVar2 != 0) {
    iVar2 = FUN_005f1648();
    FUN_005f1868(*(undefined4 *)(iVar2 + 0x24));
  }
  return;
}


// ====================================================================== //
// addr:      0064df80
// name:      SetGameObjectRuleCollidedExecEnByHandle
// signature: DWS-native: procedure SetGameObjectRuleCollidedExecEnByHandle(gohandle: Integer; cerq: Integer; fov: Float; bignoremovemode: Boolean)
// body_size: 58
// callers (0): (none)
// callees (5): FUN_00706090, FUN_007d031c, FUN_007d0344, FUN_007d0370, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectRuleCollidedExecEnByHandle(gohandle: Integer; cerq: Integer;
   fov: Float; bignoremovemode: Boolean) */

void __stdcall
SetGameObjectRuleCollidedExecEnByHandle(int gohandle,int cerq,float fov,bool bignoremovemode)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_007d031c(iVar2,cerq & 0xff);
    FUN_007d0344(iVar2);
    FUN_007d0370(iVar2,bignoremovemode);
  }
  return;
}


// ====================================================================== //
// addr:      0064df44
// name:      SetGameObjectRuleCollidedExecFrByHandle
// signature: DWS-native: procedure SetGameObjectRuleCollidedExecFrByHandle(gohandle: Integer; cerq: Integer; fov: Float; bignoremovemode: Boolean)
// body_size: 58
// callers (0): (none)
// callees (5): FUN_00706090, FUN_007d02a8, FUN_007d02d0, FUN_007d02fc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectRuleCollidedExecFrByHandle(gohandle: Integer; cerq: Integer;
   fov: Float; bignoremovemode: Boolean) */

void __stdcall
SetGameObjectRuleCollidedExecFrByHandle(int gohandle,int cerq,float fov,bool bignoremovemode)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_007d02a8(iVar2,cerq & 0xff);
    FUN_007d02d0(iVar2);
    FUN_007d02fc(iVar2,bignoremovemode);
  }
  return;
}


// ====================================================================== //
// addr:      0064dfbc
// name:      SetGameObjectRuleCollidedExecNlByHandle
// signature: DWS-native: procedure SetGameObjectRuleCollidedExecNlByHandle(gohandle: Integer; cerq: Integer; fov: Float; bignoremovemode: Boolean)
// body_size: 58
// callers (0): (none)
// callees (5): FUN_00706090, FUN_007d0390, FUN_007d03b8, FUN_007d03e4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectRuleCollidedExecNlByHandle(gohandle: Integer; cerq: Integer;
   fov: Float; bignoremovemode: Boolean) */

void __stdcall
SetGameObjectRuleCollidedExecNlByHandle(int gohandle,int cerq,float fov,bool bignoremovemode)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_007d0390(iVar2,cerq & 0xff);
    FUN_007d03b8(iVar2);
    FUN_007d03e4(iVar2,bignoremovemode);
  }
  return;
}


// ====================================================================== //
// addr:      0064e118
// name:      SetGameObjectRuleUnCollidedExecEnByHandle
// signature: DWS-native: procedure SetGameObjectRuleUnCollidedExecEnByHandle(gohandle: Integer; cerq: Integer; fov: Float; bignoremovemode: Boolean)
// body_size: 58
// callers (0): (none)
// callees (5): FUN_00706090, FUN_007d0498, FUN_007d04c0, FUN_007d04ec, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectRuleUnCollidedExecEnByHandle(gohandle: Integer; cerq: Integer;
   fov: Float; bignoremovemode: Boolean) */

void __stdcall
SetGameObjectRuleUnCollidedExecEnByHandle(int gohandle,int cerq,float fov,bool bignoremovemode)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_007d0498(iVar2,cerq & 0xff);
    FUN_007d04c0(iVar2);
    FUN_007d04ec(iVar2,bignoremovemode);
  }
  return;
}


// ====================================================================== //
// addr:      0064e0dc
// name:      SetGameObjectRuleUnCollidedExecFrByHandle
// signature: DWS-native: procedure SetGameObjectRuleUnCollidedExecFrByHandle(gohandle: Integer; cerq: Integer; fov: Float; bignoremovemode: Boolean)
// body_size: 58
// callers (0): (none)
// callees (5): FUN_00706090, FUN_007d0404, FUN_007d042c, FUN_007d0458, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectRuleUnCollidedExecFrByHandle(gohandle: Integer; cerq: Integer;
   fov: Float; bignoremovemode: Boolean) */

void __stdcall
SetGameObjectRuleUnCollidedExecFrByHandle(int gohandle,int cerq,float fov,bool bignoremovemode)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_007d0404(iVar2,cerq & 0xff);
    FUN_007d042c(iVar2);
    FUN_007d0458(iVar2,bignoremovemode);
  }
  return;
}


// ====================================================================== //
// addr:      0064e154
// name:      SetGameObjectRuleUnCollidedExecNlByHandle
// signature: DWS-native: procedure SetGameObjectRuleUnCollidedExecNlByHandle(gohandle: Integer; cerq: Integer; fov: Float; bignoremovemode: Boolean)
// body_size: 58
// callers (0): (none)
// callees (5): FUN_00706090, FUN_007d050c, FUN_007d0534, FUN_007d0560, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectRuleUnCollidedExecNlByHandle(gohandle: Integer; cerq: Integer;
   fov: Float; bignoremovemode: Boolean) */

void __stdcall
SetGameObjectRuleUnCollidedExecNlByHandle(int gohandle,int cerq,float fov,bool bignoremovemode)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_007d050c(iVar2,cerq & 0xff);
    FUN_007d0534(iVar2);
    FUN_007d0560(iVar2,bignoremovemode);
  }
  return;
}


// ====================================================================== //
// addr:      0064cbec
// name:      SetGameObjectSTArrowAngleByHandle
// signature: DWS-native: procedure SetGameObjectSTArrowAngleByHandle(gohandle: Integer; angle: Float)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007ca66c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectSTArrowAngleByHandle(gohandle: Integer; angle: Float) */

void __stdcall SetGameObjectSTArrowAngleByHandle(int gohandle,float angle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_007ca66c();
  }
  return;
}


// ====================================================================== //
// addr:      0064cc30
// name:      SetGameObjectSTArrowAngleLastByteByHandle
// signature: DWS-native: procedure SetGameObjectSTArrowAngleLastByteByHandle(gohandle: Integer; b: Byte)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007ca6d0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectSTArrowAngleLastByteByHandle(gohandle: Integer; b: Byte) */

void __stdcall SetGameObjectSTArrowAngleLastByteByHandle(int gohandle,byte b)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_007ca6d0(iVar2,b);
  }
  return;
}


// ====================================================================== //
// addr:      0064cb18
// name:      SetGameObjectSTOHandleByHandle
// signature: DWS-native: procedure SetGameObjectSTOHandleByHandle(gohandle: Integer; stohandle: Integer)
// body_size: 69
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007ca548, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectSTOHandleByHandle(gohandle: Integer; stohandle: Integer) */

void __stdcall SetGameObjectSTOHandleByHandle(int gohandle,int stohandle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    uVar1 = GetDMScriptRoot();
    iVar3 = FUN_00706090(uVar1,stohandle);
    if (iVar3 == 0) {
      FUN_007ca548(iVar2,0);
    }
    else {
      FUN_007ca548(iVar2,stohandle);
    }
  }
  return;
}


// ====================================================================== //
// addr:      0064773c
// name:      SetGameObjectScaleByHandle
// signature: DWS-native: procedure SetGameObjectScaleByHandle(gohandle: Integer; x: Float; y: Float; z: Float)
// body_size: 41
// callers (0): (none)
// callees (3): FUN_00706090, FUN_00890c10, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectScaleByHandle(gohandle: Integer; x: Float; y: Float; z: Float)
    */

void __stdcall SetGameObjectScaleByHandle(int gohandle,float x,float y,float z)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_00890c10(*(undefined4 *)(iVar2 + 0x50));
  }
  return;
}


// ====================================================================== //
// addr:      0065613c
// name:      SetGameObjectStartFrameBlendByHandle
// signature: DWS-native: procedure SetGameObjectStartFrameBlendByHandle(const gohandle, startframeblend: Integer)
// body_size: 80
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007c76a8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectStartFrameBlendByHandle(const gohandle, startframeblend:
   Integer) */

void __stdcall SetGameObjectStartFrameBlendByHandle(int gohandle,int startframeblend)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    *(int *)(*(int *)(iVar2 + 0xa4) + 200) = startframeblend;
    iVar3 = FUN_007c76a8(iVar2);
    if (*(int *)(iVar3 + 0x98) == *(int *)(iVar2 + 0xa4)) {
      iVar2 = FUN_007c76a8(iVar2);
      *(int *)(iVar2 + 0x128) = startframeblend;
    }
  }
  return;
}


// ====================================================================== //
// addr:      00655f48
// name:      SetGameObjectStartFrameByHandle
// signature: DWS-native: procedure SetGameObjectStartFrameByHandle(const gohandle, startframe: Integer)
// body_size: 75
// callers (0): (none)
// callees (4): FUN_00706090, FUN_007c76a8, FUN_007c76fc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectStartFrameByHandle(const gohandle, startframe: Integer) */

void __stdcall SetGameObjectStartFrameByHandle(int gohandle,int startframe)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_007c76fc(iVar2,startframe);
    iVar3 = FUN_007c76a8(iVar2);
    if (*(int *)(iVar3 + 0x98) == *(int *)(iVar2 + 0xa4)) {
      iVar2 = FUN_007c76a8(iVar2);
      *(int *)(iVar2 + 0xe4) = startframe;
    }
  }
  return;
}


// ====================================================================== //
// addr:      0065771c
// name:      SetGameObjectTagFloatByHandle
// signature: DWS-native: procedure SetGameObjectTagFloatByHandle(const gohnd: Integer; const val: Float)
// body_size: 33
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectTagFloatByHandle(const gohnd: Integer; const val: Float) */

void __stdcall SetGameObjectTagFloatByHandle(int gohnd,float val)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if (iVar2 != 0) {
    *(float *)(iVar2 + 0x9c) = val;
  }
  return;
}


// ====================================================================== //
// addr:      00653f00
// name:      SetGameObjectTagPathDataThread
// signature: DWS-native: procedure SetGameObjectTagPathDataThread(const gohandle, tag: Integer)
// body_size: 33
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectTagPathDataThread(const gohandle, tag: Integer) */

void __stdcall SetGameObjectTagPathDataThread(int gohandle,int tag)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    *(int *)(iVar2 + 0x1a4) = tag;
  }
  return;
}


// ====================================================================== //
// addr:      00648c78
// name:      SetGameObjectTargetObjectByHandle
// signature: DWS-native: procedure SetGameObjectTargetObjectByHandle(gohandle: Integer; targetgohandle: Integer)
// body_size: 50
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectTargetObjectByHandle(gohandle: Integer; targetgohandle:
   Integer) */

void __stdcall SetGameObjectTargetObjectByHandle(int gohandle,int targetgohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  uVar1 = GetDMScriptRoot();
  uVar1 = FUN_00706090(uVar1,targetgohandle);
  if (iVar2 != 0) {
    *(undefined4 *)(*(int *)(iVar2 + 0xcc) + 0x78) = uVar1;
  }
  return;
}


// ====================================================================== //
// addr:      00648ce0
// name:      SetGameObjectTargetRotatingModeByHandle
// signature: DWS-native: procedure SetGameObjectTargetRotatingModeByHandle(gohandle: Integer; const rotatingmode: String)
// body_size: 49
// callers (0): (none)
// callees (4): FUN_00706090, FUN_007d2788, FUN_008470d4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectTargetRotatingModeByHandle(gohandle: Integer; const
   rotatingmode: String) */

void __stdcall SetGameObjectTargetRotatingModeByHandle(int gohandle,char *rotatingmode)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    uVar1 = FUN_008470d4(rotatingmode);
    FUN_007d2788(*(undefined4 *)(iVar2 + 0xcc),uVar1);
  }
  return;
}


// ====================================================================== //
// addr:      006576a0
// name:      SetGameObjectTranslationDampingByHandle
// signature: DWS-native: procedure SetGameObjectTranslationDampingByHandle(hnd: Integer; constant, linear, quadratic: Float)
// body_size: 46
// callers (0): (none)
// callees (4): FUN_005f1648, FUN_005f1868, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectTranslationDampingByHandle(hnd: Integer; constant, linear,
   quadratic: Float) */

void __stdcall
SetGameObjectTranslationDampingByHandle(int hnd,float constant,float linear,float quadratic)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,hnd);
  if (iVar2 != 0) {
    iVar2 = FUN_005f1648();
    FUN_005f1868(*(undefined4 *)(iVar2 + 0x20));
  }
  return;
}


// ====================================================================== //
// addr:      006475cc
// name:      SetGameObjectTurnAngleByHandle
// signature: DWS-native: procedure SetGameObjectTurnAngleByHandle(gohandle: Integer; turnangle: Float)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_004cb524, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectTurnAngleByHandle(gohandle: Integer; turnangle: Float) */

void __stdcall SetGameObjectTurnAngleByHandle(int gohandle,float turnangle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_004cb524();
  }
  return;
}


// ====================================================================== //
// addr:      006576d0
// name:      SetGameObjectTurnSpeedByHandle
// signature: DWS-native: procedure SetGameObjectTurnSpeedByHandle(hnd: Integer; speed: Float)
// body_size: 35
// callers (0): (none)
// callees (3): FUN_005f1648, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectTurnSpeedByHandle(hnd: Integer; speed: Float) */

void __stdcall SetGameObjectTurnSpeedByHandle(int hnd,float speed)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,hnd);
  if (iVar2 != 0) {
    iVar2 = FUN_005f1648();
    *(float *)(iVar2 + 0x14) = speed;
  }
  return;
}


// ====================================================================== //
// addr:      00652700
// name:      SetGameObjectUncollideDeltaByHandle
// signature: DWS-native: procedure SetGameObjectUncollideDeltaByHandle(const gohnd: Integer; val: Float)
// body_size: 61
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectUncollideDeltaByHandle(const gohnd: Integer; val: Float) */

void __stdcall SetGameObjectUncollideDeltaByHandle(int gohnd,float val)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohnd);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(*(undefined4 *)(iVar3 + 0x98),&DAT_0081eca4);
    if (cVar1 != '\0') {
      *(float *)(*(int *)(iVar3 + 0x98) + 0x50) = val;
    }
  }
  return;
}


// ====================================================================== //
// addr:      0064d4b0
// name:      SetGameObjectUncollidedStateNameByHandle
// signature: DWS-native: procedure SetGameObjectUncollidedStateNameByHandle(gohandle: Integer; const statename: String)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007ce4cc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectUncollidedStateNameByHandle(gohandle: Integer; const
   statename: String) */

void __stdcall SetGameObjectUncollidedStateNameByHandle(int gohandle,char *statename)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_007ce4cc(iVar2,statename);
  }
  return;
}


// ====================================================================== //
// addr:      0064ac00
// name:      SetGameObjectValueByHandle
// signature: DWS-native: procedure SetGameObjectValueByHandle(gohandle: Integer; const key: String; const value: String)
// body_size: 57
// callers (0): (none)
// callees (5): FUN_00706090, FUN_007c32ec, FUN_007c330c, FUN_00863fd0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectValueByHandle(gohandle: Integer; const key: String; const
   value: String) */

void __stdcall SetGameObjectValueByHandle(int gohandle,char *key,char *value)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 != 0) {
    cVar1 = FUN_007c330c(iVar3);
    if (cVar1 != '\0') {
      uVar2 = FUN_007c32ec(iVar3);
      FUN_00863fd0(uVar2,key,value);
    }
  }
  return;
}


// ====================================================================== //
// addr:      0064cec8
// name:      SetGameObjectValueIndByHandle
// signature: DWS-native: procedure SetGameObjectValueIndByHandle(gohandle: Integer; index: Integer; const value: String)
// body_size: 46
// callers (0): (none)
// callees (4): FUN_00706090, FUN_007c32ec, FUN_0086422c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectValueIndByHandle(gohandle: Integer; index: Integer; const
   value: String) */

void __stdcall SetGameObjectValueIndByHandle(int gohandle,int index,char *value)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    uVar1 = FUN_007c32ec(iVar2);
    FUN_0086422c(uVar1,index,value);
  }
  return;
}


// ====================================================================== //
// addr:      0064d5c4
// name:      SetGameObjectVarsCountByHandle
// signature: DWS-native: procedure SetGameObjectVarsCountByHandle(gohandle: Integer; count: Integer)
// body_size: 43
// callers (0): (none)
// callees (4): FUN_00706090, FUN_007c32ec, FUN_008644b8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectVarsCountByHandle(gohandle: Integer; count: Integer) */

void __stdcall SetGameObjectVarsCountByHandle(int gohandle,int count)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    uVar1 = FUN_007c32ec(iVar2);
    FUN_008644b8(uVar1,count);
  }
  return;
}


// ====================================================================== //
// addr:      00648688
// name:      SetGameObjectVirtualDirectionByHandle
// signature: DWS-native: procedure SetGameObjectVirtualDirectionByHandle(gohandle: Integer; x: Float; y: Float; z: Float)
// body_size: 60
// callers (0): (none)
// callees (4): FUN_004a2144, FUN_00706090, FUN_007cc138, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectVirtualDirectionByHandle(gohandle: Integer; x: Float; y:
   Float; z: Float) */

void __stdcall SetGameObjectVirtualDirectionByHandle(int gohandle,float x,float y,float z)

{
  undefined4 uVar1;
  int iVar2;
  undefined1 local_10 [12];
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_004a2144(local_10);
    FUN_007cc138(iVar2,local_10);
  }
  return;
}


// ====================================================================== //
// addr:      00647df0
// name:      SetGameObjectVirtualUpByHandle
// signature: DWS-native: procedure SetGameObjectVirtualUpByHandle(gohandle: Integer; x: Float; y: Float; z: Float)
// body_size: 77
// callers (0): (none)
// callees (3): FUN_004a2144, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectVirtualUpByHandle(gohandle: Integer; x: Float; y: Float; z:
   Float) */

void __stdcall SetGameObjectVirtualUpByHandle(int gohandle,float x,float y,float z)

{
  undefined4 uVar1;
  int iVar2;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_004a2144(&local_10);
    *(undefined4 *)(iVar2 + 0xdc) = local_10;
    *(undefined4 *)(iVar2 + 0xe0) = local_c;
    *(undefined4 *)(iVar2 + 0xe4) = local_8;
  }
  return;
}


// ====================================================================== //
// addr:      0064d738
// name:      SetGameObjectVisibleByHandle
// signature: DWS-native: procedure SetGameObjectVisibleByHandle(gohandle: Integer; visible: Boolean)
// body_size: 32
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectVisibleByHandle(gohandle: Integer; visible: Boolean) */

void __stdcall SetGameObjectVisibleByHandle(int gohandle,bool visible)

{
  undefined4 uVar1;
  int *piVar2;
  
  uVar1 = GetDMScriptRoot();
  piVar2 = (int *)FUN_00706090(uVar1,gohandle);
  if (piVar2 != (int *)0x0) {
    (**(code **)(*piVar2 + 0x38))(piVar2,visible);
  }
  return;
}


// ====================================================================== //
// addr:      00655694
// name:      SetGameObjectVisualPropertiesByHandle
// signature: DWS-native: procedure SetGameObjectVisualPropertiesByHandle(const gohandle: Integer; const newrace, newbase: String)
// body_size: 493
// callers (0): (none)
// callees (32): FUN_004c4b00, FUN_004cc3e4, FUN_004cc40c, FUN_004cc430, FUN_004cc458, FUN_00572df0, FUN_00573a00, FUN_00573ad8, ... +24 more
// ====================================================================== //


/* DWS-native: procedure SetGameObjectVisualPropertiesByHandle(const gohandle: Integer; const
   newrace, newbase: String) */

void __stdcall SetGameObjectVisualPropertiesByHandle(int gohandle,char *newrace,char *newbase)

{
  char cVar1;
  undefined4 uVar2;
  int *piVar3;
  int iVar4;
  int iVar5;
  undefined4 local_2c;
  undefined4 local_28;
  undefined4 local_24;
  undefined4 local_20;
  undefined1 local_1c [12];
  undefined1 local_10 [12];
  
  uVar2 = GetDMScriptRoot();
  piVar3 = (int *)FUN_00706090(uVar2,gohandle);
  if (piVar3 != (int *)0x0) {
    if (newrace == (char *)0x0) {
      iVar4 = FUN_007c73fc(piVar3);
    }
    else {
      iVar4 = GetDMScriptRoot();
      uVar2 = FUN_00710068(*(undefined4 *)(iVar4 + 0x4c));
      iVar4 = FUN_00572df0(uVar2,newrace);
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
      iVar4 = FUN_00573f58(iVar4,newbase);
    }
    if (iVar4 != 0) {
      FUN_00890d28(piVar3[0x12],local_10);
      FUN_00890d28(piVar3[0x13],local_1c);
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
      FUN_007c39a0(piVar3);
      FUN_007ced58(piVar3);
      uVar2 = FUN_00573a00(iVar4);
      FUN_007c76b8(piVar3,uVar2);
      iVar5 = FUN_00573ad8(iVar4);
      FUN_007c5368(piVar3,*(undefined4 *)(iVar5 + 0x20));
      iVar5 = FUN_00573ad8(iVar4);
      FUN_007c5444(piVar3,*(undefined4 *)(iVar5 + 0x24));
      iVar5 = FUN_00573ad8(iVar4);
      FUN_007c5958(piVar3,*(undefined4 *)(iVar5 + 0x50));
      iVar5 = FUN_00573ad8(iVar4);
      FUN_007c5594(piVar3,*(undefined4 *)(iVar5 + 0x40));
      iVar5 = FUN_00573ad8(iVar4);
      FUN_007c6464(piVar3,*(undefined4 *)(iVar5 + 0x1c));
      iVar5 = FUN_00573ad8(iVar4);
      FUN_007c6368(piVar3,*(undefined4 *)(iVar5 + 0x3c));
      iVar5 = FUN_00573ad8(iVar4);
      FUN_007c5640(piVar3,*(undefined4 *)(iVar5 + 0x44));
      iVar5 = FUN_00573ad8(iVar4);
      FUN_007c5e44(piVar3,*(undefined4 *)(iVar5 + 0x2c));
      iVar5 = FUN_00573ad8(iVar4);
      FUN_007c5ec8(piVar3,*(undefined4 *)(iVar5 + 0x30));
      iVar5 = FUN_00573ad8(iVar4);
      FUN_007c5f54(piVar3,*(undefined4 *)(iVar5 + 0x34));
      iVar5 = FUN_00573ad8(iVar4);
      FUN_007c5fe8(piVar3,*(undefined4 *)(iVar5 + 0x38));
      iVar4 = FUN_00573ad8(iVar4);
      FUN_007c63f0(piVar3,*(undefined4 *)(iVar4 + 0x54));
      FUN_007ced34(piVar3);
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


