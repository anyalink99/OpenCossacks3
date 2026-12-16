// =============================================================== //
// Bucket: game/object/_misc
// Functions: 320
// =============================================================== //
//
// Table of contents:
//   DoGameObjectProcLogic0AnimationReachedCav                    @ 00654b20  body=350, c=0/8
//   DoGameObjectProcLogic0AnimationReachedCavArch                @ 00654c84  body=386, c=0/8
//   DoGameObjectProcLogic0AnimationReachedInf                    @ 00654854  body=317, c=0/7
//   DoGameObjectProcLogic0AnimationReachedInfArch                @ 00654998  body=387, c=0/8
//   FindGameObjectByUniqId                                       @ 006b37c8  body=26, c=0/2
//   GameObjectAbsoluteToLocalByHandle                            @ 006500a8  body=110, c=0/3
//   GameObjectAddNewChild                                        @ 0065335c  body=49, c=0/3
//   GameObjectByIndexSwitchToState                               @ 0064857c  body=119, c=0/7
//   GameObjectCalcPathAdvByHandle                                @ 00653d18  body=178, c=0/7
//   GameObjectCalcPathByHandle                                   @ 00653dcc  body=156, c=0/7
//   GameObjectCalcPathExtByHandle                                @ 00653e68  body=150, c=0/5
//   GameObjectCancelDelayExecuteStateByHandle                    @ 0064abc0  body=29, c=0/3
//   GameObjectChangeUniqIdByHandle                               @ 00657114  body=51, c=0/4
//   GameObjectCheckLine                                          @ 006553c0  body=142, c=0/4
//   GameObjectChildToParent                                      @ 00651230  body=318, c=0/13
//   GameObjectClearVariablesByHandle                             @ 0064a9a0  body=43, c=0/4
//   GameObjectCreateProgressStateMachineBehaviour                @ 00655c38  body=229, c=0/12
//   GameObjectCreateTLFAnimationBehaviour                        @ 00653548  body=228, c=0/7
//   GameObjectCreateTLFAnimationChildrenBehaviour                @ 00653390  body=228, c=0/7
//   GameObjectDeattachDecalByHandle                              @ 00656e24  body=52, c=0/2
//   GameObjectDelayExecuteStateByHandle                          @ 0064aa74  body=143, c=0/7
//   GameObjectDeleteWantWallCellByHandle                         @ 00655c10  body=37, c=0/3
//   GameObjectDestroyByHandle                                    @ 00653898  body=31, c=0/2
//   GameObjectDestroyDecalByHandle                               @ 00656ddc  body=69, c=0/4
//   GameObjectDestroyProgressStateMachineBehaviour               @ 00655d20  body=113, c=0/6
//   GameObjectDestroyTLFAnimationBehaviour                       @ 0065380c  body=139, c=0/8
//   GameObjectDestroyTLFAnimationChildrenBehaviour               @ 006534c4  body=132, c=0/7
//   GameObjectEffectBehaviourByHandle                            @ 0064e478  body=73, c=0/5
//   GameObjectExecuteStateByHandle                               @ 0064a9cc  body=82, c=0/5
//   GameObjectFriendCollidedObjectsExecStateByHandle             @ 00650864  body=266, c=0/11
//   GameObjectGetActorNameByHandle                               @ 00645c44  body=51, c=0/4
//   GameObjectGetMyActorName                                     @ 00645c10  body=52, c=0/5
//   GameObjectGetOrCreateEffectFXManagerByHandle                 @ 00656634  body=63, c=0/3
//   GameObjectGetOrCreateEffectFXSourceByHandle                  @ 006565f4  body=63, c=0/3
//   GameObjectGetTrackPointMoveDistanceToAlignByHandle           @ 0065119c  body=66, c=0/3
//   GameObjectGetTrackPointMoveDistanceToEndByHandle             @ 00651158  body=66, c=0/3
//   GameObjectGetUseableSeasonMaterialCount                      @ 006538e8  body=168, c=0/6
//   GameObjectLiftByHandle                                       @ 00646fe4  body=32, c=0/3
//   GameObjectLocalToAbsoluteByHandle                            @ 00650038  body=110, c=0/3
//   GameObjectMakeUniqId                                         @ 0064ef24  body=52, c=0/4
//   GameObjectMoveAroundByHandle                                 @ 006470ec  body=68, c=0/4
//   GameObjectMoveByHandle                                       @ 0064702c  body=32, c=0/3
//   GameObjectParentToChild                                      @ 00652dd0  body=266, c=0/11
//   GameObjectParentToChildAbsolute                              @ 00652d88  body=72, c=0/3
//   GameObjectPitchByHandle                                      @ 00647158  body=32, c=0/3
//   GameObjectPointToByHandle                                    @ 0064739c  body=86, c=0/4
//   GameObjectRequestToDestroyByHandle                           @ 006538b8  body=46, c=0/3
//   GameObjectResetAndPitchTurnRollByHandle                      @ 00647278  body=38, c=0/3
//   GameObjectResetDirUpByHandle                                 @ 006530d8  body=90, c=0/4
//   GameObjectResetFrameAnimationBlend                           @ 006551e8  body=29, c=0/3
//   GameObjectResetProgressLastTimeByHandle                      @ 00657044  body=57, c=0/2
//   GameObjectResetRotationsByHandle                             @ 00647228  body=29, c=0/3
//   GameObjectRestartAutoChildrenProperty                        @ 00653c5c  body=66, c=0/4
//   GameObjectRollByHandle                                       @ 006471a0  body=32, c=0/3
//   GameObjectRootSetupIdentityRecTransformationByHandle         @ 00656fa0  body=53, c=0/4
//   GameObjectRotateAbsoluteByHandle                             @ 006472d0  body=38, c=0/3
//   GameObjectSetFBFrameAnimationByHandle                        @ 0064f464  body=38, c=0/3
//   GameObjectSetFrameAnimationByHandle                          @ 0064f408  body=43, c=0/3
//   GameObjectSetupIdentityRecTransformationByHandle             @ 00656f74  body=42, c=0/3
//   GameObjectSetupRotatingToDirectionByHandle                   @ 00649034  body=379, c=0/8
//   GameObjectSetupRotatingToTargetByHandle                      @ 006491bc  body=379, c=0/8
//   GameObjectSlideByHandle                                      @ 00647320  body=32, c=0/3
//   GameObjectSortRayCastList                                    @ 006aad2c  body=70, c=0/6
//   GameObjectTLFAnimationStop                                   @ 00651514  body=29, c=0/3
//   GameObjectTLFToMatrix                                        @ 006514f4  body=29, c=0/3
//   GameObjectTranslateByHandle                                  @ 0064707c  body=38, c=0/3
//   GameObjectTryRootUseNoChildrenRecTransformationByHandle      @ 00656f54  body=29, c=0/3
//   GameObjectTurnByHandle                                       @ 006471e8  body=32, c=0/3
//   GameObjectVirtualMoveByHandle                                @ 00646f54  body=32, c=0/3
//   GameObjectVirtualTurnByHandle                                @ 00646f74  body=32, c=0/3
//   GetGameObjectAbsolutePositionByHandle                        @ 00656e58  body=87, c=0/3
//   GetGameObjectAbsoluteScaleByHandle                           @ 00656efc  body=87, c=0/3
//   GetGameObjectAbsoluteVectorTransformByHandle                 @ 00646dd4  body=120, c=0/5
//   GetGameObjectActiveWallCellHandleByHandle                    @ 00655be8  body=40, c=0/2
//   GetGameObjectActorIndexByHandle                              @ 006502bc  body=33, c=0/3
//   GetGameObjectAlignmentToFlagmanByHandle                      @ 00651208  body=40, c=0/2
//   GetGameObjectAllChildByCustomNameToArrayByHandle             @ 0064bc64  body=190, c=0/9
//   GetGameObjectAutoOffsetByHandle                              @ 0064db44  body=33, c=0/3
//   GetGameObjectAxisAlignedDimensionsByHandle                   @ 006559dc  body=88, c=0/3
//   GetGameObjectBaseNameByHandle                                @ 00648474  body=51, c=0/4
//   GetGameObjectBaseNameByIndex                                 @ 006483b0  body=92, c=0/6
//   GetGameObjectBoolValueByHandle                               @ 0064ce68  body=47, c=0/4
//   GetGameObjectBoolValueIndByHandle                            @ 0064d018  body=47, c=0/4
//   GetGameObjectBoundingDataByHandle                            @ 00652024  body=63, c=0/3
//   GetGameObjectBoundingModeByHandle                            @ 00651f98  body=63, c=0/3
//   GetGameObjectBoundingSpaceByHandle                           @ 006520b0  body=63, c=0/3
//   GetGameObjectBoundingSphereByHandle                          @ 00646b1c  body=45, c=0/3
//   GetGameObjectChildStrExistsBaseNameByHandle                  @ 00653134  body=163, c=0/8
//   GetGameObjectCollidedFrontFriendsCountByHandle               @ 0064de18  body=33, c=0/3
//   GetGameObjectCollidedGOHandleByHandle                        @ 0064caac  body=42, c=0/3
//   GetGameObjectCollidedMySTOCountByHandle                      @ 0064ddd0  body=33, c=0/3
//   GetGameObjectCollidedStateNameByHandle                       @ 0064d3cc  body=51, c=0/4
//   GetGameObjectCollidedTagByHandle                             @ 0064ee14  body=34, c=0/2
//   GetGameObjectCountChildByHandle                              @ 0064bd34  body=33, c=0/3
//   GetGameObjectCountCollidedObjectsByHandle                    @ 0064ca5c  body=33, c=0/3
//   GetGameObjectCountInTLFAnimationBehaviour                    @ 006537bc  body=78, c=0/6
//   GetGameObjectCountInTLFAnimationChildrenBehaviour            @ 00653474  body=78, c=0/6
//   GetGameObjectCurrentFrameBlendByHandle                       @ 00656004  body=33, c=0/3
//   GetGameObjectCurrentFrameByHandle                            @ 00645ce4  body=33, c=0/3
//   GetGameObjectCustomBoundingAABBByHandle                      @ 0065213c  body=146, c=0/3
//   GetGameObjectCustomBoundingSphereByHandle                    @ 0065241c  body=73, c=0/3
//   GetGameObjectCustomNameByHandle                              @ 006484a8  body=51, c=0/4
//   GetGameObjectCustomNameByIndex                               @ 00648520  body=92, c=0/6
//   GetGameObjectD2ToCamByHandle                                 @ 00656fd8  body=57, c=0/2
//   GetGameObjectDecalHandleByHandle                             @ 00656d40  body=34, c=0/2
//   GetGameObjectDefScalePropsByHandle                           @ 00657830  body=177, c=0/3
//   GetGameObjectDefaultFrameAnimationCyclesNameByHandle         @ 0064ffac  body=73, c=0/4
//   GetGameObjectDeferredFrameBlendByHandle                      @ 0065650c  body=40, c=0/2
//   GetGameObjectDeferredFramesByHandle                          @ 0065655c  body=90, c=0/2
//   GetGameObjectDelayExecuteStateNameByHandle                   @ 0064aa2c  body=70, c=0/5
//   GetGameObjectDepthUnderWaterByHandle                         @ 0064dda0  body=47, c=0/3
//   GetGameObjectDirectionByHandle                               @ 0064ecb0  body=53, c=0/2
//   GetGameObjectDistanceToByHandle                              @ 0064b118  body=77, c=0/3
//   GetGameObjectEndFrameBlendByHandle                           @ 0065618c  body=40, c=0/2
//   GetGameObjectEndFrameByHandle                                @ 00655f94  body=33, c=0/3
//   GetGameObjectEnemyInCollisionListByHandle                    @ 0064dd04  body=33, c=0/3
//   GetGameObjectEpsilonAngleByHandle                            @ 006487b0  body=50, c=0/2
//   GetGameObjectEpsilonDistanceByHandle                         @ 006486f8  body=50, c=0/2
//   GetGameObjectEulerFromMatrixByHandle                         @ 00657740  body=106, c=0/6
//   GetGameObjectExistPlayerInRadiusByHandle                     @ 00655930  body=171, c=0/7
//   GetGameObjectFBAnimationCycleNameByHandle                    @ 0064ba74  body=55, c=0/4
//   GetGameObjectFeedBackPlayedByHandle                          @ 0064dc14  body=42, c=0/2
//   GetGameObjectFloatValueByHandle                              @ 0064c2ec  body=68, c=0/5
//   GetGameObjectFloatValueIndByHandle                           @ 0064cfac  body=59, c=0/4
//   GetGameObjectFrameAnimationDataByHandle                      @ 006562b0  body=128, c=0/4
//   GetGameObjectFrameAnimationNameByHandle                      @ 00645ba8  body=51, c=0/4
//   GetGameObjectFrameAnimationSynchronizeOptionByHandle         @ 00650250  body=53, c=0/2
//   GetGameObjectFromGroupDirectionXByHandle                     @ 0064cd24  body=56, c=0/4
//   GetGameObjectFromGroupDirectionYByHandle                     @ 0064cd5c  body=56, c=0/4
//   GetGameObjectFromGroupDirectionZByHandle                     @ 0064cd94  body=56, c=0/4
//   GetGameObjectGOHandleChildByBaseName                         @ 0064bd80  body=45, c=0/3
//   GetGameObjectGOHandleChildByCustomName                       @ 0064bdb0  body=42, c=0/3
//   GetGameObjectGOHandleChildByHandle                           @ 0064bd58  body=40, c=0/3
//   GetGameObjectGrHandleByHandle                                @ 0064c330  body=39, c=0/3
//   GetGameObjectGroupNameByHandle                               @ 0064ae0c  body=51, c=0/4
//   GetGameObjectHandleByCustomName                              @ 0064e688  body=42, c=0/3
//   GetGameObjectHandleByIndex                                   @ 0064e6b4  body=42, c=0/3
//   GetGameObjectHandleByUniqueId                                @ 0064eef4  body=26, c=0/2
//   GetGameObjectInLoadStateNameByHandle                         @ 00650300  body=61, c=0/4
//   GetGameObjectIndexByHandle                                   @ 0064e6e0  body=42, c=0/3
//   GetGameObjectIntValueByHandle                                @ 0064c274  body=58, c=0/5
//   GetGameObjectIntValueIndByHandle                             @ 0064cf34  body=58, c=0/5
//   GetGameObjectIntervalFactorByHandle                          @ 00655e74  body=53, c=0/2
//   GetGameObjectKeyNameIndByHandle                              @ 0064d078  body=59, c=0/5
//   GetGameObjectLODActorNameByHandle                            @ 0064be04  body=38, c=0/3
//   GetGameObjectLODActorNameExistsByHandle                      @ 0064c09c  body=124, c=0/6
//   GetGameObjectLibMaterialByHandle                             @ 006577ac  body=39, c=0/3
//   GetGameObjectListByIndex                                     @ 006b1ae0  body=48, c=0/2
//   GetGameObjectListCount                                       @ 006b1b10  body=12, c=0/1
//   GetGameObjectMaterialNameByHandle                            @ 00645f30  body=66, c=0/5
//   GetGameObjectMaxFrameBlendByHandle                           @ 00656074  body=40, c=0/2
//   GetGameObjectMinFrameBlendByHandle                           @ 006560c4  body=40, c=0/2
//   GetGameObjectMoveRelativeQuarterByHandle                     @ 00652ca8  body=46, c=0/3
//   GetGameObjectNearestToPlayerByHandle                         @ 00655884  body=172, c=0/7
//   GetGameObjectOffsetYByHandle                                 @ 00648bf4  body=45, c=0/3
//   GetGameObjectOrientationByHandle                             @ 00655248  body=127, c=0/2
//   GetGameObjectOrignIntervalByHandle                           @ 00656204  body=45, c=0/3
//   GetGameObjectParentHandle                                    @ 006552c8  body=31, c=0/2
//   GetGameObjectPickedByHandle                                  @ 0064b004  body=34, c=0/2
//   GetGameObjectPitchAngleByHandle                              @ 00647424  body=45, c=0/3
//   GetGameObjectPlayableObjectByHandle                          @ 0064ac80  body=33, c=0/3
//   GetGameObjectPlayerHandleByHandle                            @ 0064d61c  body=34, c=0/2
//   GetGameObjectPlayerNameByHandle                              @ 00648440  body=51, c=0/4
//   GetGameObjectPositionInWaterByHandle                         @ 0064dd4c  body=33, c=0/3
//   GetGameObjectPositionXByHandle                               @ 006477dc  body=45, c=0/2
//   GetGameObjectPositionYByHandle                               @ 00646abc  body=45, c=0/2
//   GetGameObjectPositionZByHandle                               @ 00646aec  body=45, c=0/2
//   GetGameObjectPrevStatesTagByHandle                           @ 0064f08c  body=34, c=0/2
//   GetGameObjectProgressLastTimeByHandle                        @ 00657014  body=46, c=0/2
//   GetGameObjectQuarterDistanceByHandleToPoint                  @ 0064c3e8  body=115, c=0/6
//   GetGameObjectRaceNameByHandle                                @ 0064ef58  body=51, c=0/4
//   GetGameObjectRaceTag                                         @ 0065508c  body=42, c=0/3
//   GetGameObjectRelativeAngleByHandle                           @ 0064c1b4  body=63, c=0/3
//   GetGameObjectRelativePositionByHandle                        @ 0064c12c  body=66, c=0/4
//   GetGameObjectRelativeQuarterByHandle                         @ 0064c4ec  body=66, c=0/4
//   GetGameObjectRelativeQuarterExtByHandle                      @ 0064c9a8  body=69, c=0/4
//   GetGameObjectRelativeQuarterIntByHandle                      @ 0064c530  body=67, c=0/3
//   GetGameObjectRelativeQuarterIntByHandleToPoint               @ 0064c3b0  body=54, c=0/3
//   GetGameObjectRelativeQuarterIntExtByHandle                   @ 0064c9f0  body=70, c=0/3
//   GetGameObjectRollAngleByHandle                               @ 006474cc  body=45, c=0/3
//   GetGameObjectRootHandleByHandle                              @ 006509c0  body=37, c=0/3
//   GetGameObjectRotatingTargetCoordsByHandle                    @ 00649588  body=86, c=0/2
//   GetGameObjectRotatingTargetVectorByHandle                    @ 00649438  body=71, c=0/3
//   GetGameObjectSTArrowAngleByHandle                            @ 0064cbbc  body=45, c=0/3
//   GetGameObjectSTArrowAngleLastByteByHandle                    @ 0064cc0c  body=33, c=0/3
//   GetGameObjectSTOHandleByHandle                               @ 0064cad8  body=63, c=0/3
//   GetGameObjectSTOTypeByHandle                                 @ 0064cb60  body=90, c=0/3
//   GetGameObjectScaleXByHandle                                  @ 0064761c  body=47, c=0/2
//   GetGameObjectScaleYByHandle                                  @ 0064767c  body=47, c=0/2
//   GetGameObjectScaleZByHandle                                  @ 006476dc  body=47, c=0/2
//   GetGameObjectSelectionSizeByHandle                           @ 0064e3d0  body=82, c=0/3
//   GetGameObjectSqrDistanceToByHandle                           @ 0064c704  body=77, c=0/3
//   GetGameObjectStartFrameBlendByHandle                         @ 00656114  body=40, c=0/2
//   GetGameObjectStartFrameByHandle                              @ 00655f24  body=33, c=0/3
//   GetGameObjectStringPropertyClassificationValueByIndex        @ 00650164  body=123, c=0/4
//   GetGameObjectStringPropertyClassificationValueByKey          @ 00650118  body=76, c=0/4
//   GetGameObjectStringPropertyClassificationsCount              @ 006501e0  body=57, c=0/2
//   GetGameObjectStringPropertyTag                               @ 0065021c  body=52, c=0/2
//   GetGameObjectTLFPositionByHandle                             @ 00646cc4  body=150, c=0/3
//   GetGameObjectTLFTransformedPositionLocalByHandle             @ 00646c04  body=192, c=0/5
//   GetGameObjectTLFTransformedPositionZByHandle                 @ 00646b4c  body=181, c=0/6
//   GetGameObjectTagFloatByHandle                                @ 006576f4  body=38, c=0/2
//   GetGameObjectTagPathDataThread                               @ 00653f24  body=34, c=0/2
//   GetGameObjectTileInPositionByHandle                          @ 0064edc4  body=44, c=0/3
//   GetGameObjectTransformedVirtualDirectionXByHandle            @ 0064c7a8  body=59, c=0/3
//   GetGameObjectTransformedVirtualDirectionYByHandle            @ 0064c7e4  body=59, c=0/3
//   GetGameObjectTransformedVirtualDirectionZByHandle            @ 0064c820  body=59, c=0/3
//   GetGameObjectTransformedVirtualUpXByHandle                   @ 0064c85c  body=59, c=0/3
//   GetGameObjectTransformedVirtualUpYByHandle                   @ 0064c898  body=59, c=0/3
//   GetGameObjectTransformedVirtualUpZByHandle                   @ 0064c8d4  body=59, c=0/3
//   GetGameObjectTurnAngleByHandle                               @ 00647574  body=45, c=0/3
//   GetGameObjectUncollideDeltaByHandle                          @ 006526b4  body=73, c=0/3
//   GetGameObjectUncollidedStateNameByHandle                     @ 0064d47c  body=51, c=0/4
//   GetGameObjectUniqueIdByHandle                                @ 0064eed0  body=34, c=0/2
//   GetGameObjectValueByHandle                                   @ 0064ac3c  body=68, c=0/6
//   GetGameObjectValueIndByHandle                                @ 0064cef8  body=59, c=0/5
//   GetGameObjectValueIndExistedByHandle                         @ 00652ff8  body=47, c=0/4
//   GetGameObjectVarsCountByHandle                               @ 0064d570  body=44, c=0/4
//   GetGameObjectVectorTransformByHandle                         @ 00646d5c  body=120, c=0/5
//   GetGameObjectVirtualUpXByHandle                              @ 00647d10  body=45, c=0/2
//   GetGameObjectVirtualUpYByHandle                              @ 00647d40  body=45, c=0/2
//   GetGameObjectVirtualUpZByHandle                              @ 00647d70  body=45, c=0/2
//   GetGameObjectVisibleByHandle                                 @ 0064d718  body=31, c=0/2
//   GetGameObjectWallHandleByHandle                              @ 00655b5c  body=124, c=0/6
//   GetGameObjectWantWallCellHandleByHandle                      @ 00655b00  body=40, c=0/2
//   GetGameObjectWantWallHandleByHandle                          @ 00655b28  body=51, c=0/2
//   IsGameObjectByHandle                                         @ 0060ddec  body=25, c=0/2
//   IsGameObjectWithTLF                                          @ 006514b0  body=67, c=0/4
//   ResetGameObjectPrevStatesTagByHandle                         @ 0064f170  body=32, c=0/2
//   SetGameObjectAbsolutePositionByHandle                        @ 00656eb0  body=73, c=0/5
//   SetGameObjectActorIndexByHandle                              @ 006502e0  body=32, c=0/3
//   SetGameObjectActorNameByHandle                               @ 00645ca0  body=32, c=0/3
//   SetGameObjectAlignmentToFlagmanByHandle                      @ 006511e0  body=39, c=0/2
//   SetGameObjectArrowByHandle                                   @ 00649bc4  body=190, c=0/3
//   SetGameObjectArrowSpeedFactorByHandle                        @ 0064c388  body=39, c=0/2
//   SetGameObjectArrowTargetCoordsAngleByHandle                  @ 0064a448  body=289, c=0/6
//   SetGameObjectArrowTargetCoordsAngleExByHandle                @ 0064a570  body=286, c=0/6
//   SetGameObjectArrowTargetCoordsByHandle                       @ 0064a214  body=264, c=0/6
//   SetGameObjectArrowTargetEpsilonDistanceByHandle              @ 0064a8a8  body=39, c=0/2
//   SetGameObjectAutoOffsetByHandle                              @ 0064db68  body=32, c=0/3
//   SetGameObjectBoolValueByHandle                               @ 0064ce98  body=46, c=0/4
//   SetGameObjectBoolValueIndByHandle                            @ 0064d048  body=46, c=0/4
//   SetGameObjectBoundingDataByHandle                            @ 00652064  body=74, c=0/5
//   SetGameObjectBoundingModeByHandle                            @ 00651fd8  body=74, c=0/5
//   SetGameObjectBoundingSpaceByHandle                           @ 006520f0  body=74, c=0/5
//   SetGameObjectColIntMaskOptionsByHandle                       @ 0065558c  body=99, c=0/3
//   SetGameObjectColIntMaskTestPriorityOptionByHandle            @ 00655648  body=73, c=0/4
//   SetGameObjectColIntMaskTestTypeOptionByHandle                @ 006555fc  body=73, c=0/4
//   SetGameObjectCollidedStateNameByHandle                       @ 0064d400  body=32, c=0/3
//   SetGameObjectCollidedTagByHandle                             @ 0064edf0  body=33, c=0/2
//   SetGameObjectCurrentFrameBlendByHandle                       @ 00656028  body=75, c=0/4
//   SetGameObjectCurrentFrameByHandle                            @ 00645d70  body=75, c=0/4
//   SetGameObjectCurrentFrameDeltaByHandle                       @ 00656260  body=80, c=0/3
//   SetGameObjectCustomBoundingAABBByHandle                      @ 006521d0  body=115, c=0/5
//   SetGameObjectCustomBoundingSphereByHandle                    @ 00652468  body=74, c=0/5
//   SetGameObjectCustomNameByHandle                              @ 006484dc  body=32, c=0/3
//   SetGameObjectDecalHandleByHandle                             @ 00656d64  body=119, c=0/5
//   SetGameObjectDeferredFrameBlendByHandle                      @ 00656534  body=39, c=0/2
//   SetGameObjectDeferredFramesByHandle                          @ 006565b8  body=57, c=0/2
//   SetGameObjectEndFrameBlendByHandle                           @ 006561b4  body=80, c=0/3
//   SetGameObjectEndFrameByHandle                                @ 00655fb8  body=75, c=0/4
//   SetGameObjectEpsilonAngleByHandle                            @ 00648810  body=36, c=0/2
//   SetGameObjectEpsilonDistanceByHandle                         @ 00648758  body=36, c=0/2
//   SetGameObjectExecuteStateCollidedGameObjectsByHandle         @ 0064e290  body=230, c=0/12
//   SetGameObjectFloatValueByHandle                              @ 0064c2b0  body=57, c=0/5
//   SetGameObjectFloatValueIndByHandle                           @ 0064cfe8  body=46, c=0/4
//   SetGameObjectFlyByHandle                                     @ 00649ad0  body=44, c=0/3
//   SetGameObjectFrameAnimationSynchronizeOptionByHandle         @ 00650288  body=51, c=0/2
//   SetGameObjectInLoadStateNameByHandle                         @ 00650340  body=87, c=0/5
//   SetGameObjectIntValueByHandle                                @ 0064c238  body=57, c=0/5
//   SetGameObjectIntValueIndByHandle                             @ 0064cf70  body=57, c=0/5
//   SetGameObjectIntervalFactorByHandle                          @ 00655eac  body=39, c=0/2
//   SetGameObjectKeyNameIndByHandle                              @ 0064d0b4  body=46, c=0/4
//   SetGameObjectLODActorIndexByHandle                           @ 0064e388  body=32, c=0/3
//   SetGameObjectLODActorNameByHandle                            @ 0064bad4  body=32, c=0/3
//   SetGameObjectMaterialNameByHandle                            @ 00645fb4  body=53, c=0/4
//   SetGameObjectMatrixByHandle                                  @ 0065362c  body=263, c=0/7
//   SetGameObjectMaxFrameBlendByHandle                           @ 0065609c  body=39, c=0/2
//   SetGameObjectMinFrameBlendByHandle                           @ 006560ec  body=39, c=0/2
//   SetGameObjectOffsetYByHandle                                 @ 00648b9c  body=39, c=0/2
//   SetGameObjectOrientationByHandle                             @ 00655208  body=62, c=0/3
//   SetGameObjectOrignIntervalByHandle                           @ 00656234  body=44, c=0/3
//   SetGameObjectPickedByHandle                                  @ 0064ae40  body=201, c=0/2
//   SetGameObjectPitchAngleByHandle                              @ 0064747c  body=32, c=0/3
//   SetGameObjectPlayableObjectByHandle                          @ 0064aca4  body=32, c=0/3
//   SetGameObjectPlayerHandleByHandle                            @ 00655ab8  body=69, c=0/4
//   SetGameObjectPlayerNameByHandle                              @ 00648628  body=32, c=0/3
//   SetGameObjectPositionByHandle                                @ 00646edc  body=79, c=0/3
//   SetGameObjectRollAngleByHandle                               @ 00647524  body=32, c=0/3
//   SetGameObjectRotatingTargetCoordsByHandle                    @ 006494d8  body=80, c=0/2
//   SetGameObjectRotatingTargetVectorByHandle                    @ 0064939c  body=80, c=0/2
//   SetGameObjectRotationDampingByHandle                         @ 00657670  body=46, c=0/4
//   SetGameObjectRuleCollidedExecEnByHandle                      @ 0064df80  body=58, c=0/5
//   SetGameObjectRuleCollidedExecFrByHandle                      @ 0064df44  body=58, c=0/5
//   SetGameObjectRuleCollidedExecNlByHandle                      @ 0064dfbc  body=58, c=0/5
//   SetGameObjectRuleUnCollidedExecEnByHandle                    @ 0064e118  body=58, c=0/5
//   SetGameObjectRuleUnCollidedExecFrByHandle                    @ 0064e0dc  body=58, c=0/5
//   SetGameObjectRuleUnCollidedExecNlByHandle                    @ 0064e154  body=58, c=0/5
//   SetGameObjectSTArrowAngleByHandle                            @ 0064cbec  body=32, c=0/3
//   SetGameObjectSTArrowAngleLastByteByHandle                    @ 0064cc30  body=32, c=0/3
//   SetGameObjectSTOHandleByHandle                               @ 0064cb18  body=69, c=0/3
//   SetGameObjectScaleByHandle                                   @ 0064773c  body=41, c=0/3
//   SetGameObjectStartFrameBlendByHandle                         @ 0065613c  body=80, c=0/3
//   SetGameObjectStartFrameByHandle                              @ 00655f48  body=75, c=0/4
//   SetGameObjectTagFloatByHandle                                @ 0065771c  body=33, c=0/2
//   SetGameObjectTagPathDataThread                               @ 00653f00  body=33, c=0/2
//   SetGameObjectTargetObjectByHandle                            @ 00648c78  body=50, c=0/2
//   SetGameObjectTargetRotatingModeByHandle                      @ 00648ce0  body=49, c=0/4
//   SetGameObjectTranslationDampingByHandle                      @ 006576a0  body=46, c=0/4
//   SetGameObjectTurnAngleByHandle                               @ 006475cc  body=32, c=0/3
//   SetGameObjectTurnSpeedByHandle                               @ 006576d0  body=35, c=0/3
//   SetGameObjectUncollideDeltaByHandle                          @ 00652700  body=61, c=0/3
//   SetGameObjectUncollidedStateNameByHandle                     @ 0064d4b0  body=32, c=0/3
//   SetGameObjectValueByHandle                                   @ 0064ac00  body=57, c=0/5
//   SetGameObjectValueIndByHandle                                @ 0064cec8  body=46, c=0/4
//   SetGameObjectVarsCountByHandle                               @ 0064d5c4  body=43, c=0/4
//   SetGameObjectVirtualDirectionByHandle                        @ 00648688  body=60, c=0/4
//   SetGameObjectVirtualUpByHandle                               @ 00647df0  body=77, c=0/3
//   SetGameObjectVisibleByHandle                                 @ 0064d738  body=32, c=0/2
//   SetGameObjectVisualPropertiesByHandle                        @ 00655694  body=493, c=0/32
//
// =============================================================== //

// --- DoGameObjectProcLogic0AnimationReachedCav  @00654b20  body=350  c=0/8 ---
//   callees: FUN_007c7eac, FUN_007cee7c, FUN_008638e0, FUN_008642f8, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_IsClass


/* DWS-native: procedure DoGameObjectProcLogic0AnimationReachedCav(const cenumactionfight,
   cgostack_action, cenummovewalk, cenummoverun: Integer; const continueteststate,
   dofightdefence2continuestate, dospeedcontrolstate: String) */

void __stdcall
DoGameObjectProcLogic0AnimationReachedCav
          (int cenumactionfight,int cgostack_action,int cenummovewalk,int cenummoverun,
          char *continueteststate,char *dofightdefence2continuestate,char *dospeedcontrolstate)

{
  bool bVar1;
  char cVar2;
  DMScriptRoot *pDVar3;
  undefined *puVar4;
  int iVar5;
  undefined *puVar6;
  
  pDVar3 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject((undefined *)pDVar3);
  if (bVar1) {
    pDVar3 = GetDMScriptRoot();
    puVar4 = GetCurrentExecutionTarget((undefined *)pDVar3);
    cVar2 = FUN_007c7eac(puVar4);
    if (cVar2 != '\0') {
      iVar5 = *(int *)(puVar4 + 0x170);
      if (iVar5 < 2) {
        FUN_007cee7c(puVar4,~cenumactionfight & *(uint *)(puVar4 + 0x188));
        pDVar3 = GetDMScriptRoot();
        iVar5 = FUN_008642f8(pDVar3->exec_context,cgostack_action);
        if ((cenummovewalk <= iVar5) && (iVar5 <= cenummoverun)) {
          pDVar3 = GetDMScriptRoot();
          FUN_008638e0(pDVar3->exec_context,dospeedcontrolstate);
        }
      }
      else {
        FUN_007cee7c(puVar4,~cenumactionfight & *(uint *)(puVar4 + 0x188));
        if (iVar5 == 2) {
          puVar6 = *(undefined **)(puVar4 + 0xb0);
          bVar1 = _System_IsClass(puVar6,(undefined *)&PTR_FUN_007c31ac);
          if (!bVar1) {
            puVar6 = (undefined *)0x0;
          }
          if ((puVar6 == (undefined *)0x0) || (cVar2 = FUN_007c7eac(puVar6), cVar2 == '\0')) {
            pDVar3 = GetDMScriptRoot();
            FUN_008638e0(pDVar3->exec_context,continueteststate);
          }
        }
        else if (iVar5 == 3) {
          pDVar3 = GetDMScriptRoot();
          FUN_008638e0(pDVar3->exec_context,continueteststate);
        }
        else if (iVar5 == 4) {
          puVar6 = *(undefined **)(puVar4 + 0xb0);
          bVar1 = _System_IsClass(puVar6,(undefined *)&PTR_FUN_007c31ac);
          if (!bVar1) {
            puVar6 = (undefined *)0x0;
          }
          if ((puVar6 == (undefined *)0x0) || (cVar2 = FUN_007c7eac(puVar6), cVar2 == '\0')) {
            pDVar3 = GetDMScriptRoot();
            FUN_008638e0(pDVar3->exec_context,continueteststate);
          }
          else {
            pDVar3 = GetDMScriptRoot();
            FUN_008638e0(pDVar3->exec_context,dofightdefence2continuestate);
          }
        }
        if ((*(byte *)(*(int *)(puVar4 + 0xd4) + 4) & 2) != 0) {
          *(byte *)(*(int *)(puVar4 + 0xd4) + 4) = *(byte *)(*(int *)(puVar4 + 0xd4) + 4) & 0xfd;
        }
      }
    }
  }
  return;
}


// --- DoGameObjectProcLogic0AnimationReachedCavArch  @00654c84  body=386  c=0/8 ---
//   callees: FUN_007c7eac, FUN_007cee7c, FUN_008638e0, FUN_008642f8, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_IsClass


/* DWS-native: procedure DoGameObjectProcLogic0AnimationReachedCavArch(const cenumactionfight,
   cgostack_action, cgostack_wpnstate, cenummovewalk, cenummoverun: Integer; const continuetest,
   dofightdefence2continue, dospeedcontrol, firecontinue: String) */

void __stdcall
DoGameObjectProcLogic0AnimationReachedCavArch
          (int cenumactionfight,int cgostack_action,int cgostack_wpnstate,int cenummovewalk,
          int cenummoverun,char *continuetest,char *dofightdefence2continue,char *dospeedcontrol,
          char *firecontinue)

{
  bool bVar1;
  char cVar2;
  DMScriptRoot *pDVar3;
  undefined *puVar4;
  int iVar5;
  undefined *puVar6;
  
  pDVar3 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject((undefined *)pDVar3);
  if (bVar1) {
    pDVar3 = GetDMScriptRoot();
    puVar4 = GetCurrentExecutionTarget((undefined *)pDVar3);
    cVar2 = FUN_007c7eac(puVar4);
    if (cVar2 != '\0') {
      iVar5 = *(int *)(puVar4 + 0x170);
      if (iVar5 < 2) {
        FUN_007cee7c(puVar4,~cenumactionfight & *(uint *)(puVar4 + 0x188));
        pDVar3 = GetDMScriptRoot();
        iVar5 = FUN_008642f8(pDVar3->exec_context,cgostack_action);
        if ((cenummovewalk <= iVar5) && (iVar5 <= cenummoverun)) {
          pDVar3 = GetDMScriptRoot();
          FUN_008638e0(pDVar3->exec_context,dospeedcontrol);
        }
        pDVar3 = GetDMScriptRoot();
        iVar5 = FUN_008642f8(pDVar3->exec_context,cgostack_wpnstate);
        if (iVar5 != 0) {
          pDVar3 = GetDMScriptRoot();
          FUN_008638e0(pDVar3->exec_context,firecontinue);
        }
      }
      else {
        FUN_007cee7c(puVar4,~cenumactionfight & *(uint *)(puVar4 + 0x188));
        if (iVar5 == 2) {
          puVar6 = *(undefined **)(puVar4 + 0xb0);
          bVar1 = _System_IsClass(puVar6,(undefined *)&PTR_FUN_007c31ac);
          if (!bVar1) {
            puVar6 = (undefined *)0x0;
          }
          if ((puVar6 == (undefined *)0x0) || (cVar2 = FUN_007c7eac(puVar6), cVar2 == '\0')) {
            pDVar3 = GetDMScriptRoot();
            FUN_008638e0(pDVar3->exec_context,continuetest);
          }
        }
        else if (iVar5 == 3) {
          pDVar3 = GetDMScriptRoot();
          FUN_008638e0(pDVar3->exec_context,continuetest);
        }
        else if (iVar5 == 4) {
          puVar6 = *(undefined **)(puVar4 + 0xb0);
          bVar1 = _System_IsClass(puVar6,(undefined *)&PTR_FUN_007c31ac);
          if (!bVar1) {
            puVar6 = (undefined *)0x0;
          }
          if ((puVar6 == (undefined *)0x0) || (cVar2 = FUN_007c7eac(puVar6), cVar2 == '\0')) {
            pDVar3 = GetDMScriptRoot();
            FUN_008638e0(pDVar3->exec_context,continuetest);
          }
          else {
            pDVar3 = GetDMScriptRoot();
            FUN_008638e0(pDVar3->exec_context,dofightdefence2continue);
          }
        }
        if ((*(byte *)(*(int *)(puVar4 + 0xd4) + 4) & 2) != 0) {
          *(byte *)(*(int *)(puVar4 + 0xd4) + 4) = *(byte *)(*(int *)(puVar4 + 0xd4) + 4) & 0xfd;
        }
      }
    }
  }
  return;
}


// --- DoGameObjectProcLogic0AnimationReachedInf  @00654854  body=317  c=0/7 ---
//   callees: FUN_007c7eac, FUN_007cee7c, FUN_008638e0, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_IsClass


/* DWS-native: procedure DoGameObjectProcLogic0AnimationReachedInf(const cenumactionfight,
   cenumactionresurrect: Integer; const continueteststate, dofightdefence2continuestate,
   resurrectstate: String) */

void __stdcall
DoGameObjectProcLogic0AnimationReachedInf
          (int cenumactionfight,int cenumactionresurrect,char *continueteststate,
          char *dofightdefence2continuestate,char *resurrectstate)

{
  uint uVar1;
  int iVar2;
  bool bVar3;
  char cVar4;
  DMScriptRoot *pDVar5;
  undefined *puVar6;
  undefined *puVar7;
  
  pDVar5 = GetDMScriptRoot();
  bVar3 = IsCurrentExecutionTargetGameObject((undefined *)pDVar5);
  if (bVar3) {
    pDVar5 = GetDMScriptRoot();
    puVar6 = GetCurrentExecutionTarget((undefined *)pDVar5);
    uVar1 = *(uint *)(puVar6 + 0x188);
    cVar4 = FUN_007c7eac(puVar6);
    if (cVar4 == '\0') {
      if ((cenumactionresurrect & uVar1) != 0) {
        pDVar5 = GetDMScriptRoot();
        FUN_008638e0(pDVar5->exec_context,resurrectstate);
      }
    }
    else {
      iVar2 = *(int *)(puVar6 + 0x170);
      if (1 < iVar2) {
        FUN_007cee7c(puVar6,~cenumactionfight & uVar1);
        if (iVar2 == 2) {
          puVar7 = *(undefined **)(puVar6 + 0xb0);
          bVar3 = _System_IsClass(puVar7,(undefined *)&PTR_FUN_007c31ac);
          if (!bVar3) {
            puVar7 = (undefined *)0x0;
          }
          if ((puVar7 == (undefined *)0x0) || (cVar4 = FUN_007c7eac(puVar7), cVar4 == '\0')) {
            pDVar5 = GetDMScriptRoot();
            FUN_008638e0(pDVar5->exec_context,continueteststate);
          }
        }
        else if (iVar2 == 3) {
          pDVar5 = GetDMScriptRoot();
          FUN_008638e0(pDVar5->exec_context,continueteststate);
        }
        else if (iVar2 == 4) {
          puVar7 = *(undefined **)(puVar6 + 0xb0);
          bVar3 = _System_IsClass(puVar7,(undefined *)&PTR_FUN_007c31ac);
          if (!bVar3) {
            puVar7 = (undefined *)0x0;
          }
          if ((puVar7 == (undefined *)0x0) || (cVar4 = FUN_007c7eac(puVar7), cVar4 == '\0')) {
            pDVar5 = GetDMScriptRoot();
            FUN_008638e0(pDVar5->exec_context,continueteststate);
          }
          else {
            pDVar5 = GetDMScriptRoot();
            FUN_008638e0(pDVar5->exec_context,dofightdefence2continuestate);
          }
        }
        if ((*(byte *)(*(int *)(puVar6 + 0xd4) + 4) & 2) != 0) {
          *(byte *)(*(int *)(puVar6 + 0xd4) + 4) = *(byte *)(*(int *)(puVar6 + 0xd4) + 4) & 0xfd;
        }
      }
    }
  }
  return;
}


// --- DoGameObjectProcLogic0AnimationReachedInfArch  @00654998  body=387  c=0/8 ---
//   callees: FUN_007c7eac, FUN_007cee7c, FUN_008638e0, FUN_008642f8, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_IsClass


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
  bool bVar2;
  char cVar3;
  DMScriptRoot *pDVar4;
  undefined *puVar5;
  int iVar6;
  undefined *puVar7;
  
  pDVar4 = GetDMScriptRoot();
  bVar2 = IsCurrentExecutionTargetGameObject((undefined *)pDVar4);
  if (bVar2) {
    pDVar4 = GetDMScriptRoot();
    puVar5 = GetCurrentExecutionTarget((undefined *)pDVar4);
    uVar1 = *(uint *)(puVar5 + 0x188);
    cVar3 = FUN_007c7eac(puVar5);
    if (cVar3 == '\0') {
      if ((cenumactionresurrect & uVar1) != 0) {
        pDVar4 = GetDMScriptRoot();
        FUN_008638e0(pDVar4->exec_context,resurrectstate);
      }
    }
    else {
      iVar6 = *(int *)(puVar5 + 0x170);
      if (iVar6 < 2) {
        pDVar4 = GetDMScriptRoot();
        iVar6 = FUN_008642f8(pDVar4->exec_context,cgostack_wpnstate);
        if (iVar6 != 0) {
          pDVar4 = GetDMScriptRoot();
          FUN_008638e0(pDVar4->exec_context,firecontinuestate);
          if ((*(byte *)(*(int *)(puVar5 + 0xd4) + 4) & 2) != 0) {
            *(byte *)(*(int *)(puVar5 + 0xd4) + 4) = *(byte *)(*(int *)(puVar5 + 0xd4) + 4) & 0xfd;
          }
        }
      }
      else {
        FUN_007cee7c(puVar5,~cenumactionfight & uVar1);
        if (iVar6 == 2) {
          puVar7 = *(undefined **)(puVar5 + 0xb0);
          bVar2 = _System_IsClass(puVar7,(undefined *)&PTR_FUN_007c31ac);
          if (!bVar2) {
            puVar7 = (undefined *)0x0;
          }
          if ((puVar7 == (undefined *)0x0) || (cVar3 = FUN_007c7eac(puVar7), cVar3 == '\0')) {
            pDVar4 = GetDMScriptRoot();
            FUN_008638e0(pDVar4->exec_context,continueteststate);
          }
        }
        else if (iVar6 == 3) {
          pDVar4 = GetDMScriptRoot();
          FUN_008638e0(pDVar4->exec_context,continueteststate);
        }
        else if (iVar6 == 4) {
          puVar7 = *(undefined **)(puVar5 + 0xb0);
          bVar2 = _System_IsClass(puVar7,(undefined *)&PTR_FUN_007c31ac);
          if (!bVar2) {
            puVar7 = (undefined *)0x0;
          }
          if ((puVar7 == (undefined *)0x0) || (cVar3 = FUN_007c7eac(puVar7), cVar3 == '\0')) {
            pDVar4 = GetDMScriptRoot();
            FUN_008638e0(pDVar4->exec_context,continueteststate);
          }
          else {
            pDVar4 = GetDMScriptRoot();
            FUN_008638e0(pDVar4->exec_context,dofightdefence2continuestate);
          }
        }
        if ((*(byte *)(*(int *)(puVar5 + 0xd4) + 4) & 2) != 0) {
          *(byte *)(*(int *)(puVar5 + 0xd4) + 4) = *(byte *)(*(int *)(puVar5 + 0xd4) + 4) & 0xfd;
        }
      }
    }
  }
  return;
}


// --- FindGameObjectByUniqId  @006b37c8  body=26  c=0/2 ---
//   callees: FUN_0078fa24, GetDMScriptRoot


/* DWS-native: function FindGameObjectByUniqId(const id: Integer): Integer */

int __stdcall FindGameObjectByUniqId(int id)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0078fa24(pDVar1->submanager->players_collection,id);
  return iVar2;
}


// --- GameObjectAbsoluteToLocalByHandle  @006500a8  body=110  c=0/3 ---
//   callees: FUN_004ca4f8, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectAbsoluteToLocalByHandle(gohandle: Integer; var x, y, z: Float) */

void __stdcall GameObjectAbsoluteToLocalByHandle(int gohandle,float *x,float y,float z)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  float local_1c;
  undefined4 local_18;
  undefined4 local_14;
  float local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    local_10 = *x;
    local_c = *(undefined4 *)y;
    local_8 = *(undefined4 *)z;
    FUN_004ca4f8(pTVar1,&local_10,&local_1c);
    *x = local_1c;
    *(undefined4 *)y = local_18;
    *(undefined4 *)z = local_14;
  }
  return;
}


// --- GameObjectAddNewChild  @0065335c  body=49  c=0/3 ---
//   callees: FUN_007c52e4, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GameObjectAddNewChild(const gohandle: integer; const racename: string; const
   basename: string): Integer */

int __stdcall GameObjectAddNewChild(int gohandle,char *racename,char *basename)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int unaff_EBX;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if ((pTVar1 != (TGameObject *)0x0) &&
     (unaff_EBX = FUN_007c52e4(pTVar1,basename,racename), unaff_EBX == 0)) {
    unaff_EBX = 0;
  }
  return unaff_EBX;
}


// --- GameObjectByIndexSwitchToState  @0064857c  body=119  c=0/7 ---
//   callees: FUN_0078e3e8, FUN_007ca2fc, GetDMScriptRoot, GetPlayersCollection, _PlayersCollection_FindByName, _System_IntfCopy, _System_LStrClr


/* DWS-native: procedure GameObjectByIndexSwitchToState(const playername: String; index: Integer;
   const statename: String) */

void __stdcall GameObjectByIndexSwitchToState(char *playername,int index,char *statename)

{
  TGameSubManager *pTVar1;
  undefined *puVar2;
  int iVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *puStack_10;
  char *local_8;
  
  puStack_10 = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_14 = &LAB_006485f3;
  uStack_18 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_18;
  _System_IntfCopy(&local_8,statename);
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
    iVar3 = FUN_0078e3e8(iVar3,index);
  }
  if (iVar3 != 0) {
    FUN_007ca2fc(iVar3,local_8);
  }
  *in_FS_OFFSET = uStack_18;
  puStack_10 = &LAB_006485fa;
  puStack_14 = (undefined1 *)0x6485f2;
  _System_LStrClr(&local_8);
  return;
}


// --- GameObjectCalcPathAdvByHandle  @00653d18  body=178  c=0/7 ---
//   callees: FUN_004a21b4, FUN_007cfafc, FUN_007d7524, GetDMScriptRoot, ValidateGameObjectHandle, _TTransform_CopyPositionTo, _Vector_Init3Reversed_Alt


/* DWS-native: function GameObjectCalcPathAdvByHandle(const gohandle: Integer; const endx, endz:
   Float; const usethread, useclear: Boolean; const curind, skipcount, maxwavedepth: Integer; const
   onthreadstate: String; const calcasap: Boolean): Integer */

int __stdcall
GameObjectCalcPathAdvByHandle
          (int gohandle,float endx,float endz,bool usethread,bool useclear,int curind,int skipcount,
          int maxwavedepth,char *onthreadstate,bool calcasap)

{
  DMScriptRoot *pDVar1;
  TGameObject *pTVar2;
  undefined4 uVar3;
  uint uVar4;
  int iVar5;
  undefined1 *puVar6;
  undefined1 local_28 [12];
  undefined1 local_1c [12];
  undefined1 local_10 [12];
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)pDVar1,gohandle);
  if (pTVar2 == (TGameObject *)0x0) {
    iVar5 = 0;
  }
  else {
    _TTransform_CopyPositionTo(pTVar2->transform,local_28);
    FUN_004a21b4(local_10,local_28);
    _Vector_Init3Reversed_Alt(local_1c);
    if (usethread) {
      puVar6 = local_1c;
      uVar3 = CONCAT31((int3)((uint)puVar6 >> 8),useclear);
      uVar4 = (uint)calcasap;
      pDVar1 = GetDMScriptRoot();
      FUN_007d7524(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 4),
                   *(undefined4 *)&pTVar2->field_0xd0,local_10,uVar4,onthreadstate,maxwavedepth,
                   skipcount,curind,uVar3,puVar6);
      iVar5 = *(int *)&pTVar2->field_0x1a4;
    }
    else {
      iVar5 = FUN_007cfafc(pTVar2,local_10,local_1c,maxwavedepth,skipcount,curind,useclear);
    }
  }
  return iVar5;
}


// --- GameObjectCalcPathByHandle  @00653dcc  body=156  c=0/7 ---
//   callees: FUN_004a21b4, FUN_007cfafc, FUN_007d7524, GetDMScriptRoot, ValidateGameObjectHandle, _TTransform_CopyPositionTo, _Vector_Init3Reversed_Alt


/* DWS-native: function GameObjectCalcPathByHandle(const gohandle: Integer; const endx, endz: Float;
   usethread, useclear: Boolean): Integer */

int __stdcall
GameObjectCalcPathByHandle(int gohandle,float endx,float endz,bool usethread,bool useclear)

{
  DMScriptRoot *pDVar1;
  TGameObject *pTVar2;
  int iVar3;
  undefined4 uVar4;
  undefined4 uVar5;
  undefined4 uVar6;
  undefined4 uVar7;
  undefined4 uVar8;
  undefined4 uVar9;
  undefined1 *puVar10;
  undefined1 local_28 [12];
  undefined1 local_1c [12];
  undefined1 local_10 [12];
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)pDVar1,gohandle);
  if (pTVar2 == (TGameObject *)0x0) {
    iVar3 = 0;
  }
  else {
    _TTransform_CopyPositionTo(pTVar2->transform,local_28);
    FUN_004a21b4(local_10,local_28);
    _Vector_Init3Reversed_Alt(local_1c);
    if (usethread) {
      puVar10 = local_1c;
      uVar9 = 1;
      uVar8 = 0;
      uVar7 = 0;
      uVar6 = 0x3c;
      uVar5 = 0;
      uVar4 = 0;
      pDVar1 = GetDMScriptRoot();
      FUN_007d7524(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 4),
                   *(undefined4 *)&pTVar2->field_0xd0,local_10,uVar4,uVar5,uVar6,uVar7,uVar8,uVar9,
                   puVar10);
      iVar3 = *(int *)&pTVar2->field_0x1a4;
    }
    else {
      iVar3 = FUN_007cfafc(pTVar2,local_10,local_1c,0x3c,0,0,useclear);
    }
  }
  return iVar3;
}


// --- GameObjectCalcPathExtByHandle  @00653e68  body=150  c=0/5 ---
//   callees: FUN_007cfafc, FUN_007d7524, GetDMScriptRoot, ValidateGameObjectHandle, _Vector_Init3Reversed_Alt


/* DWS-native: function GameObjectCalcPathExtByHandle(const gohandle: Integer; const startx, startz,
   endx, endz: Float; usethread, useclear: Boolean): Integer */

int __stdcall
GameObjectCalcPathExtByHandle
          (int gohandle,float startx,float startz,float endx,float endz,bool usethread,bool useclear
          )

{
  DMScriptRoot *pDVar1;
  TGameObject *pTVar2;
  int iVar3;
  undefined4 uVar4;
  undefined4 uVar5;
  undefined4 uVar6;
  undefined4 uVar7;
  undefined4 uVar8;
  undefined4 uVar9;
  undefined1 *puVar10;
  undefined1 local_1c [12];
  undefined1 local_10 [12];
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)pDVar1,gohandle);
  if (pTVar2 == (TGameObject *)0x0) {
    iVar3 = 0;
  }
  else {
    _Vector_Init3Reversed_Alt(local_10);
    _Vector_Init3Reversed_Alt(local_1c);
    if (usethread) {
      puVar10 = local_1c;
      uVar9 = 1;
      uVar8 = 0;
      uVar7 = 0;
      uVar6 = 0x3c;
      uVar5 = 0;
      uVar4 = 0;
      pDVar1 = GetDMScriptRoot();
      FUN_007d7524(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 4),
                   *(undefined4 *)&pTVar2->field_0xd0,local_10,uVar4,uVar5,uVar6,uVar7,uVar8,uVar9,
                   puVar10);
      iVar3 = *(int *)&pTVar2->field_0x1a4;
    }
    else {
      iVar3 = FUN_007cfafc(pTVar2,local_10,local_1c,0x3c,0,0,useclear);
    }
  }
  return iVar3;
}


// --- GameObjectCancelDelayExecuteStateByHandle  @0064abc0  body=29  c=0/3 ---
//   callees: FUN_007ca4c0, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectCancelDelayExecuteStateByHandle(gohandle: Integer) */

void __stdcall GameObjectCancelDelayExecuteStateByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_007ca4c0();
  }
  return;
}


// --- GameObjectChangeUniqIdByHandle  @00657114  body=51  c=0/4 ---
//   callees: FUN_00828694, GetDMScriptRoot, GetSoundManager, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectChangeUniqIdByHandle(const gohnd, newid: Integer) */

void __stdcall GameObjectChangeUniqIdByHandle(int gohnd,int newid)

{
  DMScriptRoot *pDVar1;
  TGameObject *pTVar2;
  undefined *puVar3;
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)pDVar1,gohnd);
  if (pTVar2 != (TGameObject *)0x0) {
    pDVar1 = GetDMScriptRoot();
    puVar3 = GetSoundManager((undefined *)pDVar1->submanager);
    FUN_00828694(puVar3,pTVar2,newid);
  }
  return;
}


// --- GameObjectCheckLine  @006553c0  body=142  c=0/4 ---
//   callees: FUN_0084bc8c, GetDMScriptRoot, ValidateGameObjectHandle, _Vector_Init3Reversed


/* DWS-native: function GameObjectCheckLine(gohandle: Integer; lsx, lsz, lex, lez: Float; var resx:
   Float; var resz: Float): Integer */

int __stdcall
GameObjectCheckLine(int gohandle,float lsx,float lsz,float lex,float lez,float *resx,float *resz)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  uint uVar2;
  float *pfVar3;
  undefined1 local_28 [12];
  undefined1 local_1c [12];
  float local_10;
  undefined4 local_c;
  float local_8;
  
  local_10 = *(float *)PTR_DAT_008fc308;
  local_c = *(undefined4 *)(PTR_DAT_008fc308 + 4);
  local_8 = *(float *)(PTR_DAT_008fc308 + 8);
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if ((pTVar1 == (TGameObject *)0x0) || (*(int *)&pTVar1->field_0xd0 == 0)) {
    uVar2 = 0;
  }
  else {
    pfVar3 = &local_10;
    _Vector_Init3Reversed(local_1c);
    _Vector_Init3Reversed(local_28);
    uVar2 = FUN_0084bc8c(*(undefined4 *)&pTVar1->field_0xd0,local_28,local_1c,pfVar3);
    uVar2 = uVar2 & 0x7f;
  }
  *resx = local_10;
  *resz = local_8;
  return uVar2;
}


// --- GameObjectChildToParent  @00651230  body=318  c=0/13 ---
//   callees: FUN_004c9df0, FUN_007101ec, FUN_0078ec30, FUN_007c3328, FUN_007ca310, FUN_007ced34, FUN_007ced58, FUN_00863a64, ... +5 more


/* DWS-native: procedure GameObjectChildToParent(const gohandle: Integer) */

void __stdcall GameObjectChildToParent(int gohandle)

{
  undefined *obj;
  char cVar1;
  bool bVar2;
  DMScriptRoot *pDVar3;
  TGameObject *pTVar4;
  int iVar5;
  undefined4 *puVar6;
  undefined4 *puVar7;
  undefined4 *puVar8;
  undefined4 *puVar9;
  byte bVar10;
  
  bVar10 = 0;
  pDVar3 = GetDMScriptRoot();
  pTVar4 = ValidateGameObjectHandle((undefined *)pDVar3,gohandle);
  if (pTVar4 != (TGameObject *)0x0) {
    FUN_007ced58(pTVar4);
    iVar5 = *(int *)(*(int *)&pTVar4->field_0x58 + 0x44);
    puVar8 = (undefined4 *)((int)pTVar4->transform + (uint)bVar10 * -8 + 0x20);
    puVar6 = (undefined4 *)(iVar5 + 0x20 + (uint)bVar10 * -8);
    pTVar4->transform->position_x = *(float *)(iVar5 + 0x1c);
    puVar9 = puVar8 + (uint)bVar10 * -2 + 1;
    puVar7 = puVar6 + (uint)bVar10 * -2 + 1;
    *puVar8 = *puVar6;
    *puVar9 = *puVar7;
    puVar9[(uint)bVar10 * -2 + 1] = puVar7[(uint)bVar10 * -2 + 1];
    iVar5 = *(int *)(*(int *)&pTVar4->field_0x58 + 0x48);
    puVar8 = (undefined4 *)(*(int *)&pTVar4->field_0x48 + 0x20 + (uint)bVar10 * -8);
    puVar6 = (undefined4 *)(iVar5 + 0x20 + (uint)bVar10 * -8);
    *(undefined4 *)(*(int *)&pTVar4->field_0x48 + 0x1c) = *(undefined4 *)(iVar5 + 0x1c);
    puVar9 = puVar8 + (uint)bVar10 * -2 + 1;
    puVar7 = puVar6 + (uint)bVar10 * -2 + 1;
    *puVar8 = *puVar6;
    *puVar9 = *puVar7;
    puVar9[(uint)bVar10 * -2 + 1] = puVar7[(uint)bVar10 * -2 + 1];
    iVar5 = *(int *)(*(int *)&pTVar4->field_0x58 + 0x4c);
    puVar8 = (undefined4 *)(*(int *)&pTVar4->field_0x4c + 0x20 + (uint)bVar10 * -8);
    puVar6 = (undefined4 *)(iVar5 + 0x20 + (uint)bVar10 * -8);
    *(undefined4 *)(*(int *)&pTVar4->field_0x4c + 0x1c) = *(undefined4 *)(iVar5 + 0x1c);
    puVar9 = puVar8 + (uint)bVar10 * -2 + 1;
    puVar7 = puVar6 + (uint)bVar10 * -2 + 1;
    *puVar8 = *puVar6;
    *puVar9 = *puVar7;
    puVar9[(uint)bVar10 * -2 + 1] = puVar7[(uint)bVar10 * -2 + 1];
    iVar5 = *(int *)(*(int *)&pTVar4->field_0x58 + 0x50);
    puVar8 = (undefined4 *)(*(int *)&pTVar4->field_0x50 + 0x20 + (uint)bVar10 * -8);
    puVar6 = (undefined4 *)(iVar5 + 0x20 + (uint)bVar10 * -8);
    *(undefined4 *)(*(int *)&pTVar4->field_0x50 + 0x1c) = *(undefined4 *)(iVar5 + 0x1c);
    puVar9 = puVar8 + (uint)bVar10 * -2 + 1;
    puVar7 = puVar6 + (uint)bVar10 * -2 + 1;
    *puVar8 = *puVar6;
    *puVar9 = *puVar7;
    puVar9[(uint)bVar10 * -2 + 1] = puVar7[(uint)bVar10 * -2 + 1];
    FUN_004c9df0(pTVar4,0);
    pDVar3 = GetDMScriptRoot();
    iVar5 = FUN_007101ec(pDVar3->submanager);
    (**(code **)&pTVar4->vtable->field_0x84)(pTVar4,*(undefined4 *)(*(int *)(iVar5 + 0x34) + 0xb0));
    pTVar4->collision_radius_uses_vector = 1;
    pTVar4->field_0x10c = 1;
    (*(code *)pTVar4->vtable->AfterPositionChanged)(pTVar4,pTVar4->transform);
    cVar1 = FUN_007c3328(pTVar4);
    if (cVar1 != '\0') {
      iVar5 = _TGameObject_GetSyncContext(pTVar4);
      if (iVar5 != 0) {
        _TGameObject_GetSyncContext(pTVar4);
        FUN_00863a64();
      }
      iVar5 = _System_LStrLen(*(undefined4 *)(*(int *)(pTVar4->sync_wrapper + 0x28) + 0x14));
      if (0 < iVar5) {
        FUN_007ca310(pTVar4,*(undefined4 *)(*(int *)(pTVar4->sync_wrapper + 0x28) + 0x14));
      }
    }
    if (pTVar4->player_handle != 0) {
      FUN_0078ec30(pTVar4->player_handle,pTVar4);
    }
    FUN_007ced34(pTVar4);
    obj = pTVar4->collision_data;
    bVar2 = _System_IsClass(obj,&DAT_0081eca4);
    if (bVar2) {
      *(TGameObject **)(obj + 0x6c) = pTVar4;
      *(code **)(obj + 0x68) = FUN_007cef24;
    }
  }
  return;
}


// --- GameObjectClearVariablesByHandle  @0064a9a0  body=43  c=0/4 ---
//   callees: FUN_00865314, GetDMScriptRoot, ValidateGameObjectHandle, _TGameObject_GetSyncContext


/* DWS-native: procedure GameObjectClearVariablesByHandle(gohandle: Integer) */

void __stdcall GameObjectClearVariablesByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    iVar2 = _TGameObject_GetSyncContext(pTVar1);
    FUN_00865314(*(undefined4 *)(iVar2 + 0x18));
  }
  return;
}


// --- GameObjectCreateProgressStateMachineBehaviour  @00655c38  body=229  c=0/12 ---
//   callees: BehaviourListAppendIndex, FUN_0056a838, FUN_00618c1c, FUN_00618c34, FUN_00618ca8, FUN_00618d38, FUN_007d0280, GetDMScriptRoot, ... +4 more


/* DWS-native: function GameObjectCreateProgressStateMachineBehaviour(const gohandle: Integer; const
   filescript, statename: String; const static, enabled: Boolean; const interval: Integer): Integer
    */

int __stdcall
GameObjectCreateProgressStateMachineBehaviour
          (int gohandle,char *filescript,char *statename,bool static,bool enabled,int interval)

{
  bool bVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  int iVar3;
  undefined *obj;
  undefined4 uVar4;
  int unaff_EBX;
  int iVar5;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar2 != (TGameObject *)0x0) {
    unaff_EBX = 0;
    iVar3 = GetGameObjectBehaviours(pTVar2);
    iVar5 = *(int *)(iVar3 + 0xc) + -1;
    if (-1 < iVar5) {
      do {
        obj = (undefined *)BehaviourListAppendIndex(iVar3,iVar5);
        bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_00612210);
        if (bVar1) {
          unaff_EBX = BehaviourListAppendIndex(iVar3,iVar5);
          break;
        }
        iVar5 = iVar5 + -1;
      } while (iVar5 != -1);
    }
    if (unaff_EBX == 0) {
      uVar4 = GetGameObjectBehaviours(pTVar2);
      unaff_EBX = FUN_00618d38(&PTR_FUN_00612210,1,uVar4);
      if ((filescript == (char *)0x0) && (iVar3 = _TGameObject_GetSyncContext(pTVar2), iVar3 != 0))
      {
        uVar4 = _TGameObject_GetSyncContext(pTVar2);
      }
      else {
        uVar4 = FUN_007d0280(pTVar2);
        uVar4 = FUN_0056a838(uVar4,filescript);
      }
      if (static) {
        FUN_00618c1c(unaff_EBX,uVar4);
      }
      else {
        FUN_00618c34(unaff_EBX,uVar4);
      }
      FUN_00618ca8(unaff_EBX,statename);
      *(int *)(unaff_EBX + 0x14) = interval;
      *(bool *)(unaff_EBX + 0x1d) = enabled;
    }
  }
  return unaff_EBX;
}


// --- GameObjectCreateTLFAnimationBehaviour  @00653548  body=228  c=0/7 ---
//   callees: BehaviourListAppendIndex, FUN_00622194, FUN_00622338, GetDMScriptRoot, GetGameObjectBehaviours, ValidateGameObjectHandle, _System_IsClass


/* DWS-native: function GameObjectCreateTLFAnimationBehaviour(const gohandle, gobehhandle,
   gotlfhandle: Integer): Integer */

int __stdcall GameObjectCreateTLFAnimationBehaviour(int gohandle,int gobehhandle,int gotlfhandle)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  TGameObject *pTVar3;
  TGameObject *pTVar4;
  TGameObject *pTVar5;
  int iVar6;
  undefined *obj;
  int iVar7;
  undefined4 uVar8;
  int unaff_EBX;
  int iVar9;
  int local_10;
  
  pDVar2 = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle((undefined *)pDVar2,gohandle);
  pDVar2 = GetDMScriptRoot();
  pTVar4 = ValidateGameObjectHandle((undefined *)pDVar2,gobehhandle);
  pDVar2 = GetDMScriptRoot();
  pTVar5 = ValidateGameObjectHandle((undefined *)pDVar2,gotlfhandle);
  if (((pTVar3 != (TGameObject *)0x0) && (pTVar4 != (TGameObject *)0x0)) &&
     (pTVar5 != (TGameObject *)0x0)) {
    local_10 = 0;
    iVar6 = GetGameObjectBehaviours(pTVar3);
    iVar9 = *(int *)(iVar6 + 0xc) + -1;
    if (-1 < iVar9) {
      do {
        obj = (undefined *)BehaviourListAppendIndex(iVar6,iVar9);
        bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_00612d94);
        if (bVar1) {
          iVar7 = BehaviourListAppendIndex(iVar6,iVar9);
          if (pTVar5 == *(TGameObject **)(iVar7 + 0x14)) {
            local_10 = BehaviourListAppendIndex(iVar6,iVar9);
            break;
          }
        }
        iVar9 = iVar9 + -1;
      } while (iVar9 != -1);
    }
    if (local_10 == 0) {
      uVar8 = GetGameObjectBehaviours(pTVar3);
      local_10 = FUN_00622338(&PTR_FUN_00612d94,1,uVar8);
      *(TGameObject **)(local_10 + 0x14) = pTVar5;
    }
    FUN_00622194(local_10,pTVar4);
    unaff_EBX = local_10;
  }
  return unaff_EBX;
}


// --- GameObjectCreateTLFAnimationChildrenBehaviour  @00653390  body=228  c=0/7 ---
//   callees: BehaviourListAppendIndex, FUN_0062504c, FUN_006251f0, GetDMScriptRoot, GetGameObjectBehaviours, ValidateGameObjectHandle, _System_IsClass


/* DWS-native: function GameObjectCreateTLFAnimationChildrenBehaviour(const gohandle, gobehhandle,
   gotlfhandle: Integer): Integer */

int __stdcall
GameObjectCreateTLFAnimationChildrenBehaviour(int gohandle,int gobehhandle,int gotlfhandle)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  TGameObject *pTVar3;
  TGameObject *pTVar4;
  TGameObject *pTVar5;
  int iVar6;
  undefined *obj;
  int iVar7;
  undefined4 uVar8;
  int unaff_EBX;
  int iVar9;
  int local_10;
  
  pDVar2 = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle((undefined *)pDVar2,gohandle);
  pDVar2 = GetDMScriptRoot();
  pTVar4 = ValidateGameObjectHandle((undefined *)pDVar2,gobehhandle);
  pDVar2 = GetDMScriptRoot();
  pTVar5 = ValidateGameObjectHandle((undefined *)pDVar2,gotlfhandle);
  if (((pTVar3 != (TGameObject *)0x0) && (pTVar4 != (TGameObject *)0x0)) &&
     (pTVar5 != (TGameObject *)0x0)) {
    local_10 = 0;
    iVar6 = GetGameObjectBehaviours(pTVar3);
    iVar9 = *(int *)(iVar6 + 0xc) + -1;
    if (-1 < iVar9) {
      do {
        obj = (undefined *)BehaviourListAppendIndex(iVar6,iVar9);
        bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_006130ec);
        if (bVar1) {
          iVar7 = BehaviourListAppendIndex(iVar6,iVar9);
          if (pTVar5 == *(TGameObject **)(iVar7 + 0x14)) {
            local_10 = BehaviourListAppendIndex(iVar6,iVar9);
            break;
          }
        }
        iVar9 = iVar9 + -1;
      } while (iVar9 != -1);
    }
    if (local_10 == 0) {
      uVar8 = GetGameObjectBehaviours(pTVar3);
      local_10 = FUN_006251f0(&PTR_FUN_006130ec,1,uVar8);
      *(TGameObject **)(local_10 + 0x14) = pTVar5;
    }
    FUN_0062504c(local_10,pTVar4);
    unaff_EBX = local_10;
  }
  return unaff_EBX;
}


// --- GameObjectDeattachDecalByHandle  @00656e24  body=52  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectDeattachDecalByHandle(const gohnd: Integer) */

void __stdcall GameObjectDeattachDecalByHandle(int gohnd)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if ((pTVar1 != (TGameObject *)0x0) && (*(int *)&pTVar1->field_0xd8 != 0)) {
    *(undefined4 *)(*(int *)&pTVar1->field_0xd8 + 0xc) = 0;
    *(undefined4 *)&pTVar1->field_0xd8 = 0;
  }
  return;
}


// --- GameObjectDelayExecuteStateByHandle  @0064aa74  body=143  c=0/7 ---
//   callees: FUN_007ca418, FUN_00863e74, GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrClr, _System_LStrEqu, _TGameObject_GetSyncContext


/* DWS-native: procedure GameObjectDelayExecuteStateByHandle(gohandle: Integer; const state: String;
   ftime: Float) */

void __stdcall GameObjectDelayExecuteStateByHandle(int gohandle,char *state,float ftime)

{
  bool bVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  undefined4 uVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *puStack_10;
  char *local_8;
  
  puStack_10 = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_14 = &LAB_0064ab03;
  uStack_18 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_18;
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar2 != (TGameObject *)0x0) {
    if (*(float *)&pTVar2->field_0x178 < 0.0) {
      FUN_007ca418(pTVar2,state);
    }
    else {
      uVar3 = _TGameObject_GetSyncContext(pTVar2);
      FUN_00863e74(uVar3,*(int *)&pTVar2->field_0x17c + -1,&local_8);
      bVar1 = _System_LStrEqu(local_8,state);
      if (!bVar1) {
        FUN_007ca418(pTVar2,state);
      }
    }
  }
  *in_FS_OFFSET = uStack_18;
  puStack_10 = &LAB_0064ab0a;
  puStack_14 = (undefined1 *)0x64ab02;
  _System_LStrClr(&local_8);
  return;
}


// --- GameObjectDeleteWantWallCellByHandle  @00655c10  body=37  c=0/3 ---
//   callees: FUN_007d6e70, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectDeleteWantWallCellByHandle(const gohandle: Integer) */

void __stdcall GameObjectDeleteWantWallCellByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_007d6e70(*(undefined4 *)&pTVar1->field_0xcc,0);
  }
  return;
}


// --- GameObjectDestroyByHandle  @00653898  body=31  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectDestroyByHandle(const gohandle: Integer) */

void __stdcall GameObjectDestroyByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    (**(code **)&pTVar1->vtable[-1].field_0xfc)(pTVar1,1);
  }
  return;
}


// --- GameObjectDestroyDecalByHandle  @00656ddc  body=69  c=0/4 ---
//   callees: FUN_00710220, FUN_0080c7d0, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectDestroyDecalByHandle(const gohnd: Integer) */

void __stdcall GameObjectDestroyDecalByHandle(int gohnd)

{
  DMScriptRoot *pDVar1;
  TGameObject *pTVar2;
  undefined4 uVar3;
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)pDVar1,gohnd);
  if ((pTVar2 != (TGameObject *)0x0) && (*(int *)&pTVar2->field_0xd8 != 0)) {
    pDVar1 = GetDMScriptRoot();
    uVar3 = FUN_00710220(pDVar1->submanager);
    FUN_0080c7d0(uVar3,*(undefined4 *)&pTVar2->field_0xd8);
    *(undefined4 *)&pTVar2->field_0xd8 = 0;
  }
  return;
}


// --- GameObjectDestroyProgressStateMachineBehaviour  @00655d20  body=113  c=0/6 ---
//   callees: BehaviourListAppendIndex, GameObjectHasBehaviours, GetDMScriptRoot, GetGameObjectBehaviours, ValidateGameObjectHandle, _System_IsClass


/* DWS-native: procedure GameObjectDestroyProgressStateMachineBehaviour(const gohandle: Integer) */

void __stdcall GameObjectDestroyProgressStateMachineBehaviour(int gohandle)

{
  char cVar1;
  bool bVar2;
  DMScriptRoot *root;
  TGameObject *pTVar3;
  int iVar4;
  undefined4 uVar5;
  undefined *obj;
  int *piVar6;
  
  root = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar3 != (TGameObject *)0x0) {
    cVar1 = GameObjectHasBehaviours(pTVar3);
    if (cVar1 != '\0') {
      iVar4 = GetGameObjectBehaviours(pTVar3);
      iVar4 = *(int *)(iVar4 + 0xc) + -1;
      if (-1 < iVar4) {
        do {
          uVar5 = GetGameObjectBehaviours(pTVar3);
          obj = (undefined *)BehaviourListAppendIndex(uVar5,iVar4);
          bVar2 = _System_IsClass(obj,(undefined *)&PTR_FUN_00612210);
          if (bVar2) {
            uVar5 = GetGameObjectBehaviours(pTVar3);
            piVar6 = (int *)BehaviourListAppendIndex(uVar5,iVar4);
            (**(code **)(*piVar6 + -4))(piVar6,1);
          }
          iVar4 = iVar4 + -1;
        } while (iVar4 != -1);
      }
    }
  }
  return;
}


// --- GameObjectDestroyTLFAnimationBehaviour  @0065380c  body=139  c=0/8 ---
//   callees: BehaviourListAppendIndex, FUN_006222d0, FUN_007cfda0, GameObjectHasBehaviours, GetDMScriptRoot, GetGameObjectBehaviours, ValidateGameObjectHandle, _System_IsClass


/* DWS-native: procedure GameObjectDestroyTLFAnimationBehaviour(const gohandle: Integer) */

void __stdcall GameObjectDestroyTLFAnimationBehaviour(int gohandle)

{
  char cVar1;
  bool bVar2;
  DMScriptRoot *root;
  TGameObject *pTVar3;
  int iVar4;
  undefined4 uVar5;
  undefined *obj;
  int *piVar6;
  
  root = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar3 != (TGameObject *)0x0) {
    cVar1 = GameObjectHasBehaviours(pTVar3);
    if (cVar1 != '\0') {
      iVar4 = GetGameObjectBehaviours(pTVar3);
      iVar4 = *(int *)(iVar4 + 0xc) + -1;
      if (-1 < iVar4) {
        do {
          uVar5 = GetGameObjectBehaviours(pTVar3);
          obj = (undefined *)BehaviourListAppendIndex(uVar5,iVar4);
          bVar2 = _System_IsClass(obj,(undefined *)&PTR_FUN_00612d94);
          if (bVar2) {
            uVar5 = GetGameObjectBehaviours(pTVar3);
            BehaviourListAppendIndex(uVar5,iVar4);
            FUN_006222d0();
            uVar5 = GetGameObjectBehaviours(pTVar3);
            piVar6 = (int *)BehaviourListAppendIndex(uVar5,iVar4);
            (**(code **)(*piVar6 + -4))(piVar6,1);
          }
          iVar4 = iVar4 + -1;
        } while (iVar4 != -1);
      }
      FUN_007cfda0(pTVar3);
    }
  }
  return;
}


// --- GameObjectDestroyTLFAnimationChildrenBehaviour  @006534c4  body=132  c=0/7 ---
//   callees: BehaviourListAppendIndex, FUN_00625188, GameObjectHasBehaviours, GetDMScriptRoot, GetGameObjectBehaviours, ValidateGameObjectHandle, _System_IsClass


/* DWS-native: procedure GameObjectDestroyTLFAnimationChildrenBehaviour(const gohandle: Integer) */

void __stdcall GameObjectDestroyTLFAnimationChildrenBehaviour(int gohandle)

{
  char cVar1;
  bool bVar2;
  DMScriptRoot *root;
  TGameObject *pTVar3;
  int iVar4;
  undefined4 uVar5;
  undefined *obj;
  int *piVar6;
  
  root = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar3 != (TGameObject *)0x0) {
    cVar1 = GameObjectHasBehaviours(pTVar3);
    if (cVar1 != '\0') {
      iVar4 = GetGameObjectBehaviours(pTVar3);
      iVar4 = *(int *)(iVar4 + 0xc) + -1;
      if (-1 < iVar4) {
        do {
          uVar5 = GetGameObjectBehaviours(pTVar3);
          obj = (undefined *)BehaviourListAppendIndex(uVar5,iVar4);
          bVar2 = _System_IsClass(obj,(undefined *)&PTR_FUN_006130ec);
          if (bVar2) {
            uVar5 = GetGameObjectBehaviours(pTVar3);
            BehaviourListAppendIndex(uVar5,iVar4);
            FUN_00625188();
            uVar5 = GetGameObjectBehaviours(pTVar3);
            piVar6 = (int *)BehaviourListAppendIndex(uVar5,iVar4);
            (**(code **)(*piVar6 + -4))(piVar6,1);
          }
          iVar4 = iVar4 + -1;
        } while (iVar4 != -1);
      }
    }
  }
  return;
}


// --- GameObjectEffectBehaviourByHandle  @0064e478  body=73  c=0/5 ---
//   callees: FUN_004c4bf0, FUN_004cc430, FUN_004ccca0, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GameObjectEffectBehaviourByHandle(gohandle: Integer; const key: String):
   Integer */

int __stdcall GameObjectEffectBehaviourByHandle(int gohandle,char *key)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  iVar4 = 0;
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    uVar2 = FUN_004cc430(pTVar1);
    iVar3 = FUN_004c4bf0(uVar2,key);
    if (-1 < iVar3) {
      uVar2 = FUN_004cc430(pTVar1);
      iVar4 = FUN_004ccca0(uVar2,iVar3);
    }
  }
  return iVar4;
}


// --- GameObjectExecuteStateByHandle  @0064a9cc  body=82  c=0/5 ---
//   callees: FUN_007ca310, GetDMScriptRoot, ValidateGameObjectHandle, _System_IntfCopy, _System_LStrClr


/* DWS-native: procedure GameObjectExecuteStateByHandle(gohandle: Integer; const state: String) */

void __stdcall GameObjectExecuteStateByHandle(int gohandle,char *state)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *puStack_10;
  char *local_8;
  
  puStack_10 = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_14 = &LAB_0064aa1e;
  uStack_18 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_18;
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  _System_IntfCopy(&local_8,state);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_007ca310(pTVar1,local_8);
  }
  *in_FS_OFFSET = uStack_18;
  puStack_10 = &LAB_0064aa25;
  puStack_14 = (undefined1 *)0x64aa1d;
  _System_LStrClr(&local_8);
  return;
}


// --- GameObjectFriendCollidedObjectsExecStateByHandle  @00650864  body=266  c=0/11 ---
//   callees: FUN_0078eb78, FUN_007c7eac, FUN_007ca4f8, FUN_007ce3c0, FUN_007ce3cc, FUN_00863e74, GetDMScriptRoot, ValidateGameObjectHandle, ... +3 more


/* DWS-native: procedure GameObjectFriendCollidedObjectsExecStateByHandle(gohandle, collidedtag:
   Integer; const state: String) */

void __stdcall
GameObjectFriendCollidedObjectsExecStateByHandle(int gohandle,int collidedtag,char *state)

{
  char cVar1;
  bool bVar2;
  DMScriptRoot *root;
  TGameObject *pTVar3;
  int iVar4;
  int iVar5;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_2c;
  undefined1 *puStack_28;
  undefined1 *puStack_24;
  char *local_14;
  int local_10;
  int local_c;
  undefined4 local_8;
  
  puStack_24 = &stack0xfffffffc;
  local_14 = (char *)0x0;
  puStack_28 = &LAB_0065096e;
  uStack_2c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_2c;
  local_8 = 0xffffffff;
  root = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar3 != (TGameObject *)0x0) {
    local_10 = pTVar3->player_handle;
    iVar4 = FUN_007ce3c0(pTVar3);
    iVar4 = iVar4 + -1;
    if (-1 < iVar4) {
      do {
        iVar5 = FUN_007ce3cc(pTVar3,iVar4);
        local_c = *(int *)(iVar5 + 0xa8);
        cVar1 = FUN_007c7eac(iVar5);
        if ((cVar1 != '\0') && (*(int *)(iVar5 + 0x170) == collidedtag)) {
          if (local_10 != local_c) {
            cVar1 = FUN_0078eb78(local_10,local_c);
            if (cVar1 == '\0') goto LAB_0065094e;
          }
          FUN_00863e74(*(undefined4 *)(*(int *)(*(int *)(iVar5 + 200) + 0x28) + 0x10),local_8,
                       &local_14);
          bVar2 = _System_LStrEqu(local_14,state);
          if (bVar2) {
            FUN_007ca4f8(iVar5,local_8);
          }
          else {
            local_8 = _StateMachine_GetStateByName
                                (*(undefined4 *)(*(int *)(*(int *)(iVar5 + 200) + 0x28) + 0x10),
                                 state);
            FUN_007ca4f8(iVar5,local_8);
          }
        }
LAB_0065094e:
        iVar4 = iVar4 + -1;
      } while (iVar4 != -1);
    }
  }
  *in_FS_OFFSET = uStack_2c;
  puStack_24 = &LAB_00650975;
  puStack_28 = (undefined1 *)0x65096d;
  _System_LStrClr(&local_14);
  return;
}


// --- GameObjectGetActorNameByHandle  @00645c44  body=51  c=0/4 ---
//   callees: FUN_007c7458, GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrClr


/* DWS-native: function GameObjectGetActorNameByHandle(gohandle: Integer): String */

char * __stdcall GameObjectGetActorNameByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  char *pcVar2;
  int in_stack_00000008;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,in_stack_00000008);
  if (pTVar1 == (TGameObject *)0x0) {
    pcVar2 = _System_LStrClr((char **)gohandle);
  }
  else {
    pcVar2 = (char *)FUN_007c7458(pTVar1,gohandle);
  }
  return pcVar2;
}


// --- GameObjectGetMyActorName  @00645c10  body=52  c=0/5 ---
//   callees: FUN_007c7458, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrClr


/* DWS-native: function GameObjectGetMyActorName(): String */

char * __stdcall GameObjectGetMyActorName(void)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *puVar3;
  char *pcVar4;
  char **in_stack_00000004;
  
  pDVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject((undefined *)pDVar2);
  if (bVar1) {
    pDVar2 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget((undefined *)pDVar2);
    pcVar4 = (char *)FUN_007c7458(puVar3,in_stack_00000004);
  }
  else {
    pcVar4 = _System_LStrClr(in_stack_00000004);
  }
  return pcVar4;
}


// --- GameObjectGetOrCreateEffectFXManagerByHandle  @00656634  body=63  c=0/3 ---
//   callees: FUN_007609a4, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GameObjectGetOrCreateEffectFXManagerByHandle(const gohnd: Integer; const
   managername, key: String): Integer */

int __stdcall GameObjectGetOrCreateEffectFXManagerByHandle(int gohnd,char *managername,char *key)

{
  DMScriptRoot *pDVar1;
  TGameObject *pTVar2;
  int iVar3;
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)pDVar1,gohnd);
  if (pTVar2 == (TGameObject *)0x0) {
    iVar3 = 0;
  }
  else {
    pDVar1 = GetDMScriptRoot();
    iVar3 = FUN_007609a4(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x50 + 0x88),pTVar2,
                         managername,key);
  }
  return iVar3;
}


// --- GameObjectGetOrCreateEffectFXSourceByHandle  @006565f4  body=63  c=0/3 ---
//   callees: FUN_00761bf8, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GameObjectGetOrCreateEffectFXSourceByHandle(const gohnd: Integer; const
   sourcename, key: String): Integer */

int __stdcall GameObjectGetOrCreateEffectFXSourceByHandle(int gohnd,char *sourcename,char *key)

{
  DMScriptRoot *pDVar1;
  TGameObject *pTVar2;
  int iVar3;
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)pDVar1,gohnd);
  if (pTVar2 == (TGameObject *)0x0) {
    iVar3 = 0;
  }
  else {
    pDVar1 = GetDMScriptRoot();
    iVar3 = FUN_00761bf8(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x50 + 0x90),pTVar2,
                         sourcename,key);
  }
  return iVar3;
}


// --- GameObjectGetTrackPointMoveDistanceToAlignByHandle  @0065119c  body=66  c=0/3 ---
//   callees: FUN_007d1cf8, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GameObjectGetTrackPointMoveDistanceToAlignByHandle(gohandle: Integer): Float
    */

float __stdcall GameObjectGetTrackPointMoveDistanceToAlignByHandle(int gohandle)

{
  char cVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  float fVar3;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  cVar1 = FUN_007d1cf8(*(undefined4 *)&pTVar2->field_0xcc);
  if (cVar1 == '\0') {
    fVar3 = 0.0;
  }
  else {
    fVar3 = *(float *)(*(int *)&pTVar2->field_0xcc + 0xf8);
  }
  return fVar3;
}


// --- GameObjectGetTrackPointMoveDistanceToEndByHandle  @00651158  body=66  c=0/3 ---
//   callees: FUN_007d1cf8, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GameObjectGetTrackPointMoveDistanceToEndByHandle(gohandle: Integer): Float
    */

float __stdcall GameObjectGetTrackPointMoveDistanceToEndByHandle(int gohandle)

{
  char cVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  float fVar3;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  cVar1 = FUN_007d1cf8(*(undefined4 *)&pTVar2->field_0xcc);
  if (cVar1 == '\0') {
    fVar3 = 0.0;
  }
  else {
    fVar3 = *(float *)(*(int *)&pTVar2->field_0xcc + 0xf4);
  }
  return fVar3;
}


// --- GameObjectGetUseableSeasonMaterialCount  @006538e8  body=168  c=0/6 ---
//   callees: FUN_007c749c, FUN_007c7cd4, FUN_0083f060, FUN_00846754, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GameObjectGetUseableSeasonMaterialCount(const gohandle, season: Integer):
   Integer */

int __stdcall GameObjectGetUseableSeasonMaterialCount(int gohandle,int season)

{
  char cVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  int iVar3;
  undefined4 uVar4;
  int iVar5;
  
  iVar5 = 0;
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (((pTVar2 != (TGameObject *)0x0) &&
      (cVar1 = FUN_00846754(pTVar2->sync_wrapper,*(undefined4 *)(pTVar2->sync_wrapper + 0x24)),
      cVar1 != '\0')) && (iVar3 = FUN_007c7cd4(pTVar2), -1 < iVar3)) {
    uVar4 = FUN_007c749c(pTVar2);
    iVar3 = FUN_0083f060(*(undefined4 *)(pTVar2->sync_wrapper + 0x24),uVar4);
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


// --- GameObjectLiftByHandle  @00646fe4  body=32  c=0/3 ---
//   callees: FUN_004cacac, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectLiftByHandle(gohandle: Integer; distance: Float) */

void __stdcall GameObjectLiftByHandle(int gohandle,float distance)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_004cacac();
  }
  return;
}


// --- GameObjectLocalToAbsoluteByHandle  @00650038  body=110  c=0/3 ---
//   callees: FUN_004ca538, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectLocalToAbsoluteByHandle(gohandle: Integer; var x, y, z: Float) */

void __stdcall GameObjectLocalToAbsoluteByHandle(int gohandle,float *x,float y,float z)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  float local_1c;
  undefined4 local_18;
  undefined4 local_14;
  float local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    local_10 = *x;
    local_c = *(undefined4 *)y;
    local_8 = *(undefined4 *)z;
    FUN_004ca538(pTVar1,&local_10,&local_1c);
    *x = local_1c;
    *(undefined4 *)y = local_18;
    *(undefined4 *)z = local_14;
  }
  return;
}


// --- GameObjectMakeUniqId  @0064ef24  body=52  c=0/4 ---
//   callees: FUN_00828554, GetDMScriptRoot, GetSoundManager, ValidateGameObjectHandle


/* DWS-native: function GameObjectMakeUniqId(gohandle: Integer): Integer */

int __stdcall GameObjectMakeUniqId(int gohandle)

{
  DMScriptRoot *pDVar1;
  TGameObject *pTVar2;
  undefined *puVar3;
  int iVar4;
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)pDVar1,gohandle);
  if (pTVar2 == (TGameObject *)0x0) {
    iVar4 = 0;
  }
  else {
    pDVar1 = GetDMScriptRoot();
    puVar3 = GetSoundManager((undefined *)pDVar1->submanager);
    iVar4 = FUN_00828554(puVar3,pTVar2);
  }
  return iVar4;
}


// --- GameObjectMoveAroundByHandle  @006470ec  body=68  c=0/4 ---
//   callees: FUN_007cca84, GetDMScriptRoot, ValidateGameObjectHandle, _Vector_Init4Reversed


/* DWS-native: procedure GameObjectMoveAroundByHandle(gohandle: Integer; pitchdelta: Float;
   turndelta: Float; anx: Float; any: Float; anz: Float) */

void __stdcall
GameObjectMoveAroundByHandle
          (int gohandle,float pitchdelta,float turndelta,float anx,float any,float anz)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  undefined4 extraout_ECX;
  undefined1 local_14 [16];
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    _Vector_Init4Reversed(local_14);
    FUN_007cca84(pTVar1,local_14,extraout_ECX,turndelta,pitchdelta);
  }
  return;
}


// --- GameObjectMoveByHandle  @0064702c  body=32  c=0/3 ---
//   callees: FUN_004cacd4, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectMoveByHandle(gohandle: Integer; distance: Float) */

void __stdcall GameObjectMoveByHandle(int gohandle,float distance)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_004cacd4();
  }
  return;
}


// --- GameObjectParentToChild  @00652dd0  body=266  c=0/11 ---
//   callees: FUN_004c9df0, FUN_0056a364, FUN_007101ec, FUN_0078ed30, FUN_007ced34, FUN_007ced58, FUN_007cfda0, FUN_0089e030, ... +3 more


/* DWS-native: procedure GameObjectParentToChild(const gohandle, togohandle: Integer) */

void __stdcall GameObjectParentToChild(int gohandle,int togohandle)

{
  int idx;
  TCollection_Internal *self;
  DMScriptRoot *pDVar1;
  TGameObject *pTVar2;
  TGameObject *pTVar3;
  int iVar4;
  undefined *puVar5;
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)pDVar1,gohandle);
  pDVar1 = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle((undefined *)pDVar1,togohandle);
  if ((pTVar2 != (TGameObject *)0x0) && (pTVar3 != (TGameObject *)0x0)) {
    FUN_007ced58(pTVar2);
    idx = pTVar2->unique_id;
    (**(code **)&pTVar2->vtable->field_0x84)(pTVar2,pTVar3);
    pDVar1 = GetDMScriptRoot();
    iVar4 = FUN_007101ec(pDVar1->submanager);
    self = *(TCollection_Internal **)(*(int *)(*(int *)(iVar4 + 0x34) + 0xb0) + 400);
    if ((0 < idx) && (idx < self->count)) {
      puVar5 = _Collection_GetItem(self,idx);
      if (puVar5 == (undefined *)0x0) {
        FUN_0089e030(self,idx,pTVar2);
        pTVar2->unique_id = idx;
      }
    }
    pTVar2->collision_radius_uses_vector = 0;
    pTVar2->field_0x10c = 1;
    if (pTVar2->player_handle != 0) {
      FUN_0078ed30(pTVar2->player_handle,pTVar2);
    }
    pTVar2->collision_data = (undefined *)0x0;
    FUN_007ced34(pTVar2);
    if (*(int *)(*(int *)(*(int *)&pTVar3->field_0xa4 + 0xa0) + 0x1b8) !=
        *(int *)(*(int *)(*(int *)&pTVar2->field_0xa4 + 0xa0) + 0x1b8)) {
      FUN_0056a364();
    }
    FUN_004c9df0(pTVar2,1);
    FUN_007cfda0(pTVar3);
  }
  return;
}


// --- GameObjectParentToChildAbsolute  @00652d88  body=72  c=0/3 ---
//   callees: FUN_007cfed0, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectParentToChildAbsolute(const gochild, goparent: Integer) */

void __stdcall GameObjectParentToChildAbsolute(int gochild,int goparent)

{
  DMScriptRoot *pDVar1;
  TGameObject *pTVar2;
  TGameObject *pTVar3;
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)pDVar1,gochild);
  pDVar1 = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle((undefined *)pDVar1,goparent);
  if ((((pTVar2 != (TGameObject *)0x0) && (pTVar3 != (TGameObject *)0x0)) &&
      (pTVar2->collision_radius_uses_vector != 0)) && (pTVar3->collision_radius_uses_vector != 0)) {
    FUN_007cfed0(pTVar2,pTVar3);
  }
  return;
}


// --- GameObjectPitchByHandle  @00647158  body=32  c=0/3 ---
//   callees: FUN_004cb0c8, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectPitchByHandle(gohandle: Integer; angle: Float) */

void __stdcall GameObjectPitchByHandle(int gohandle,float angle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_004cb0c8();
  }
  return;
}


// --- GameObjectPointToByHandle  @0064739c  body=86  c=0/4 ---
//   callees: FUN_004cb614, GetDMScriptRoot, ValidateGameObjectHandle, _Vector_Init4Reversed


/* DWS-native: procedure GameObjectPointToByHandle(gohandle: Integer; px: Float; py: Float; pz:
   Float; upx: Float; upy: Float; upz: Float) */

void __stdcall
GameObjectPointToByHandle(int gohandle,float px,float py,float pz,float upx,float upy,float upz)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  undefined1 local_24 [16];
  undefined1 local_14 [16];
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    _Vector_Init4Reversed(local_14);
    _Vector_Init4Reversed(local_24);
    FUN_004cb614(pTVar1,local_24,local_14);
  }
  return;
}


// --- GameObjectRequestToDestroyByHandle  @006538b8  body=46  c=0/3 ---
//   callees: FUN_00731e5c, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectRequestToDestroyByHandle(const gohnd: Integer) */

void __stdcall GameObjectRequestToDestroyByHandle(int gohnd)

{
  DMScriptRoot *pDVar1;
  TGameObject *pTVar2;
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)pDVar1,gohnd);
  if (pTVar2 != (TGameObject *)0x0) {
    pDVar1 = GetDMScriptRoot();
    FUN_00731e5c(pDVar1->submanager->record_manager,pTVar2);
  }
  return;
}


// --- GameObjectResetAndPitchTurnRollByHandle  @00647278  body=38  c=0/3 ---
//   callees: FUN_004cadb4, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectResetAndPitchTurnRollByHandle(gohandle: Integer; degx: Float;
   degy: Float; degz: Float) */

void __stdcall
GameObjectResetAndPitchTurnRollByHandle(int gohandle,float degx,float degy,float degz)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_004cadb4();
  }
  return;
}


// --- GameObjectResetDirUpByHandle  @006530d8  body=90  c=0/4 ---
//   callees: FUN_00846754, FUN_00890cd0, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectResetDirUpByHandle(const gohandle: Integer) */

void __stdcall GameObjectResetDirUpByHandle(int gohandle)

{
  char cVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar2 != (TGameObject *)0x0) {
    cVar1 = FUN_00846754(pTVar2->sync_wrapper,*(undefined4 *)(pTVar2->sync_wrapper + 0x44));
    if (cVar1 != '\0') {
      FUN_00890cd0(*(undefined4 *)&pTVar2->field_0x48,*(int *)(pTVar2->sync_wrapper + 0x44) + 0xc);
      FUN_00890cd0(*(undefined4 *)&pTVar2->field_0x4c,*(int *)(pTVar2->sync_wrapper + 0x44) + 0x1c);
    }
  }
  return;
}


// --- GameObjectResetFrameAnimationBlend  @006551e8  body=29  c=0/3 ---
//   callees: FUN_007c8170, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectResetFrameAnimationBlend(gohandle: Integer) */

void __stdcall GameObjectResetFrameAnimationBlend(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_007c8170();
  }
  return;
}


// --- GameObjectResetProgressLastTimeByHandle  @00657044  body=57  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectResetProgressLastTimeByHandle(const gohnd: Integer) */

void __stdcall GameObjectResetProgressLastTimeByHandle(int gohnd)

{
  TCadencer *pTVar1;
  DMScriptRoot *pDVar2;
  TGameObject *pTVar3;
  
  pDVar2 = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle((undefined *)pDVar2,gohnd);
  if (pTVar3 != (TGameObject *)0x0) {
    pDVar2 = GetDMScriptRoot();
    pTVar1 = pDVar2->submanager->cadencer;
    pTVar3->leftover_delta_lo = pTVar1->current_time_lo;
    pTVar3->leftover_delta_hi = pTVar1->current_time_hi;
  }
  return;
}


// --- GameObjectResetRotationsByHandle  @00647228  body=29  c=0/3 ---
//   callees: FUN_004cad30, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectResetRotationsByHandle(gohandle: Integer) */

void __stdcall GameObjectResetRotationsByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_004cad30();
  }
  return;
}


// --- GameObjectRestartAutoChildrenProperty  @00653c5c  body=66  c=0/4 ---
//   callees: FUN_007c5958, FUN_00846754, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectRestartAutoChildrenProperty(const gohandle: Integer) */

void __stdcall GameObjectRestartAutoChildrenProperty(int gohandle)

{
  char cVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar2 != (TGameObject *)0x0) {
    cVar1 = FUN_00846754(pTVar2->sync_wrapper,*(undefined4 *)(pTVar2->sync_wrapper + 0x50));
    if (cVar1 != '\0') {
      FUN_007c5958(pTVar2,*(undefined4 *)(pTVar2->sync_wrapper + 0x50));
    }
  }
  return;
}


// --- GameObjectRollByHandle  @006471a0  body=32  c=0/3 ---
//   callees: FUN_004cb27c, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectRollByHandle(gohandle: Integer; angle: Float) */

void __stdcall GameObjectRollByHandle(int gohandle,float angle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_004cb27c();
  }
  return;
}


// --- GameObjectRootSetupIdentityRecTransformationByHandle  @00656fa0  body=53  c=0/4 ---
//   callees: FUN_007cfd08, FUN_007cfde0, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GameObjectRootSetupIdentityRecTransformationByHandle(const gohnd: Integer):
   Integer */

int __stdcall GameObjectRootSetupIdentityRecTransformationByHandle(int gohnd)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  undefined4 uVar2;
  int local_8;
  
  local_8 = 0;
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (pTVar1 != (TGameObject *)0x0) {
    uVar2 = FUN_007cfd08(pTVar1);
    FUN_007cfde0(uVar2,&local_8);
  }
  return local_8;
}


// --- GameObjectRotateAbsoluteByHandle  @006472d0  body=38  c=0/3 ---
//   callees: FUN_004caf54, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectRotateAbsoluteByHandle(gohandle: Integer; rx: Float; ry: Float;
   rz: Float) */

void __stdcall GameObjectRotateAbsoluteByHandle(int gohandle,float rx,float ry,float rz)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_004caf54();
  }
  return;
}


// --- GameObjectSetFBFrameAnimationByHandle  @0064f464  body=38  c=0/3 ---
//   callees: FUN_0086fd08, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectSetFBFrameAnimationByHandle(gohandle: Integer; const
   frameanimationname: String; randomoffsetframeanimation: Boolean) */

void __stdcall
GameObjectSetFBFrameAnimationByHandle
          (int gohandle,char *frameanimationname,bool randomoffsetframeanimation)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_0086fd08(*(undefined4 *)&pTVar1->field_0xd4,frameanimationname);
  }
  return;
}


// --- GameObjectSetFrameAnimationByHandle  @0064f408  body=43  c=0/3 ---
//   callees: FUN_0086fcb0, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectSetFrameAnimationByHandle(gohandle: Integer; const
   frameanimationname: String; randomoffsetframeanimation: Boolean) */

void __stdcall
GameObjectSetFrameAnimationByHandle
          (int gohandle,char *frameanimationname,bool randomoffsetframeanimation)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_0086fcb0(*(undefined4 *)&pTVar1->field_0xd4,frameanimationname,randomoffsetframeanimation,1)
    ;
  }
  return;
}


// --- GameObjectSetupIdentityRecTransformationByHandle  @00656f74  body=42  c=0/3 ---
//   callees: FUN_007cfde0, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GameObjectSetupIdentityRecTransformationByHandle(const gohnd: Integer):
   Integer */

int __stdcall GameObjectSetupIdentityRecTransformationByHandle(int gohnd)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int local_8;
  
  local_8 = 0;
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_007cfde0(pTVar1,&local_8);
  }
  return local_8;
}


// --- GameObjectSetupRotatingToDirectionByHandle  @00649034  body=379  c=0/8 ---
//   callees: FUN_004a67b8, FUN_004a6a6c, FUN_007d2570, FUN_007d2678, FUN_007d2788, GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg


/* DWS-native: function GameObjectSetupRotatingToDirectionByHandle(gohnd: Integer; dirx, diry, dirz:
   Float; const turnleft, turnright, idle: String; animangle: Float; animtimeinterval: Integer;
   minturnangle: Float; usecycles: Boolean): Boolean */

bool __stdcall
GameObjectSetupRotatingToDirectionByHandle
          (int gohnd,float dirx,float diry,float dirz,char *turnleft,char *turnright,char *idle,
          float animangle,int animtimeinterval,float minturnangle,bool usecycles)

{
  float fVar1;
  int iVar2;
  char cVar3;
  DMScriptRoot *root;
  TGameObject *pTVar4;
  int iVar5;
  bool bVar6;
  float10 in_ST1;
  
  bVar6 = false;
  root = GetDMScriptRoot();
  pTVar4 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (pTVar4 != (TGameObject *)0x0) {
    iVar5 = *(int *)&pTVar4->field_0xcc;
    *(float *)(iVar5 + 0x80) = dirx;
    *(float *)(iVar5 + 0x84) = diry;
    *(float *)(iVar5 + 0x88) = dirz;
    FUN_007d2570(iVar5,3);
    FUN_004a67b8();
    fVar1 = *(float *)PTR_DAT_008fcb40;
    bVar6 = minturnangle <= (float)(in_ST1 * (float10)fVar1);
    if (bVar6) {
      cVar3 = FUN_007d2678(*(undefined4 *)&pTVar4->field_0xcc,3);
      if (cVar3 == '\0') {
        _System_LStrAsg((char **)(*(int *)&pTVar4->field_0xcc + 0x4c),turnright);
      }
      else {
        _System_LStrAsg((char **)(*(int *)&pTVar4->field_0xcc + 0x4c),turnleft);
      }
      _System_LStrAsg((char **)(*(int *)&pTVar4->field_0xcc + 0x50),idle);
      if (usecycles) {
        *(byte *)(*(int *)&pTVar4->field_0xcc + 0x49) =
             *(byte *)(*(int *)&pTVar4->field_0xcc + 0x49) | 1;
      }
      else {
        *(byte *)(*(int *)&pTVar4->field_0xcc + 0x49) =
             *(byte *)(*(int *)&pTVar4->field_0xcc + 0x49) & 0xfe;
      }
      if (animtimeinterval < 1) {
        animtimeinterval = 1000;
      }
      iVar5 = FUN_004a6a6c();
      iVar5 = iVar5 + -1;
      if (iVar5 < 1) {
        iVar5 = 1;
      }
      iVar2 = *(int *)&pTVar4->field_0xcc;
      *(float *)(iVar2 + 0x38) =
           ((float)*(int *)(iVar2 + 0x34) * (float)(in_ST1 * (float10)fVar1)) /
           (float)(animtimeinterval * iVar5);
      *(int *)(iVar2 + 0x128) = iVar5;
      FUN_007d2788(iVar2,CONCAT31((int3)((uint)iVar2 >> 8),3));
    }
  }
  return bVar6;
}


// --- GameObjectSetupRotatingToTargetByHandle  @006491bc  body=379  c=0/8 ---
//   callees: FUN_004a67b8, FUN_004a6a6c, FUN_007d2570, FUN_007d2678, FUN_007d2788, GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg


/* DWS-native: function GameObjectSetupRotatingToTargetByHandle(gohnd: Integer; posx, posy, posz:
   Float; const turnleft, turnright, idle: String; animangle: Float; animtimeinterval: Integer;
   minturnangle: Float; usecycles: Boolean): Boolean */

bool __stdcall
GameObjectSetupRotatingToTargetByHandle
          (int gohnd,float posx,float posy,float posz,char *turnleft,char *turnright,char *idle,
          float animangle,int animtimeinterval,float minturnangle,bool usecycles)

{
  float fVar1;
  int iVar2;
  char cVar3;
  DMScriptRoot *root;
  TGameObject *pTVar4;
  int iVar5;
  bool bVar6;
  float10 in_ST1;
  
  bVar6 = false;
  root = GetDMScriptRoot();
  pTVar4 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (pTVar4 != (TGameObject *)0x0) {
    iVar5 = *(int *)&pTVar4->field_0xcc;
    *(float *)(iVar5 + 0x8c) = posx;
    *(float *)(iVar5 + 0x90) = posy;
    *(float *)(iVar5 + 0x94) = posz;
    FUN_007d2570(iVar5,2);
    FUN_004a67b8();
    fVar1 = *(float *)PTR_DAT_008fcb40;
    bVar6 = minturnangle <= (float)(in_ST1 * (float10)fVar1);
    if (bVar6) {
      cVar3 = FUN_007d2678(*(undefined4 *)&pTVar4->field_0xcc,2);
      if (cVar3 == '\0') {
        _System_LStrAsg((char **)(*(int *)&pTVar4->field_0xcc + 0x4c),turnright);
      }
      else {
        _System_LStrAsg((char **)(*(int *)&pTVar4->field_0xcc + 0x4c),turnleft);
      }
      _System_LStrAsg((char **)(*(int *)&pTVar4->field_0xcc + 0x50),idle);
      if (usecycles) {
        *(byte *)(*(int *)&pTVar4->field_0xcc + 0x49) =
             *(byte *)(*(int *)&pTVar4->field_0xcc + 0x49) | 1;
      }
      else {
        *(byte *)(*(int *)&pTVar4->field_0xcc + 0x49) =
             *(byte *)(*(int *)&pTVar4->field_0xcc + 0x49) & 0xfe;
      }
      if (animtimeinterval < 1) {
        animtimeinterval = 1000;
      }
      iVar5 = FUN_004a6a6c();
      iVar5 = iVar5 + -1;
      if (iVar5 < 1) {
        iVar5 = 1;
      }
      iVar2 = *(int *)&pTVar4->field_0xcc;
      *(float *)(iVar2 + 0x38) =
           ((float)*(int *)(iVar2 + 0x34) * (float)(in_ST1 * (float10)fVar1)) /
           (float)(animtimeinterval * iVar5);
      *(int *)(iVar2 + 0x128) = iVar5;
      FUN_007d2788(iVar2,CONCAT31((int3)((uint)iVar2 >> 8),2));
    }
  }
  return bVar6;
}


// --- GameObjectSlideByHandle  @00647320  body=32  c=0/3 ---
//   callees: FUN_004cacfc, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectSlideByHandle(gohandle: Integer; distance: Float) */

void __stdcall GameObjectSlideByHandle(int gohandle,float distance)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_004cacfc();
  }
  return;
}


// --- GameObjectSortRayCastList  @006aad2c  body=70  c=0/6 ---
//   callees: FUN_004a215c, FUN_004ca428, FUN_008216cc, GetCameraManager, GetDMScriptRoot, GetSoundManager


/* DWS-native: procedure GameObjectSortRayCastList */

void __stdcall GameObjectSortRayCastList(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  undefined1 auStack_1c [12];
  undefined1 local_10 [16];
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  FUN_004ca428(puVar2,local_10);
  FUN_004a215c(local_10,auStack_1c);
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetSoundManager((undefined *)pDVar1->submanager);
  pDVar1 = GetDMScriptRoot();
  FUN_008216cc(puVar2,*(undefined4 *)&pDVar1->field_0x5c,auStack_1c);
  return;
}


// --- GameObjectTLFAnimationStop  @00651514  body=29  c=0/3 ---
//   callees: FUN_007cf808, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectTLFAnimationStop(const gohandle: Integer) */

void __stdcall GameObjectTLFAnimationStop(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_007cf808();
  }
  return;
}


// --- GameObjectTLFToMatrix  @006514f4  body=29  c=0/3 ---
//   callees: FUN_007cf588, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectTLFToMatrix(const gohandle: Integer) */

void __stdcall GameObjectTLFToMatrix(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_007cf588();
  }
  return;
}


// --- GameObjectTranslateByHandle  @0064707c  body=38  c=0/3 ---
//   callees: FUN_004cc4b8, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectTranslateByHandle(gohandle: Integer; tx: Float; ty: Float; tz:
   Float) */

void __stdcall GameObjectTranslateByHandle(int gohandle,float tx,float ty,float tz)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_004cc4b8();
  }
  return;
}


// --- GameObjectTryRootUseNoChildrenRecTransformationByHandle  @00656f54  body=29  c=0/3 ---
//   callees: FUN_007cfda0, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectTryRootUseNoChildrenRecTransformationByHandle(const gohnd:
   Integer) */

void __stdcall GameObjectTryRootUseNoChildrenRecTransformationByHandle(int gohnd)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_007cfda0();
  }
  return;
}


// --- GameObjectTurnByHandle  @006471e8  body=32  c=0/3 ---
//   callees: FUN_004cb434, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectTurnByHandle(gohandle: Integer; angle: Float) */

void __stdcall GameObjectTurnByHandle(int gohandle,float angle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_004cb434();
  }
  return;
}


// --- GameObjectVirtualMoveByHandle  @00646f54  body=32  c=0/3 ---
//   callees: FUN_007cca4c, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectVirtualMoveByHandle(gohandle: Integer; distance: Float) */

void __stdcall GameObjectVirtualMoveByHandle(int gohandle,float distance)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_007cca4c();
  }
  return;
}


// --- GameObjectVirtualTurnByHandle  @00646f74  body=32  c=0/3 ---
//   callees: FUN_007cca74, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectVirtualTurnByHandle(gohandle: Integer; angle: Float) */

void __stdcall GameObjectVirtualTurnByHandle(int gohandle,float angle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_007cca74();
  }
  return;
}


// --- GetGameObjectAbsolutePositionByHandle  @00656e58  body=87  c=0/3 ---
//   callees: FUN_004ca428, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GetGameObjectAbsolutePositionByHandle(const gohnd: Integer; var x: Float;
   var y: Float; var z: Float) */

void __stdcall GetGameObjectAbsolutePositionByHandle(int gohnd,float *x,float *y,float *z)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  float local_14;
  float local_10;
  float local_c;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_004ca428(pTVar1,&local_14);
    *x = local_14;
    FUN_004ca428(pTVar1,&local_14);
    *y = local_10;
    FUN_004ca428(pTVar1,&local_14);
    *z = local_c;
  }
  return;
}


// --- GetGameObjectAbsoluteScaleByHandle  @00656efc  body=87  c=0/3 ---
//   callees: FUN_004ca218, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GetGameObjectAbsoluteScaleByHandle(const gohnd: Integer; var x: Float; var
   y: Float; var z: Float) */

void __stdcall GetGameObjectAbsoluteScaleByHandle(int gohnd,float *x,float *y,float *z)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  float local_14;
  float local_10;
  float local_c;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_004ca218(pTVar1,&local_14);
    *x = local_14;
    FUN_004ca218(pTVar1,&local_14);
    *y = local_10;
    FUN_004ca218(pTVar1,&local_14);
    *z = local_c;
  }
  return;
}


// --- GetGameObjectAbsoluteVectorTransformByHandle  @00646dd4  body=120  c=0/5 ---
//   callees: FUN_004a4910, FUN_004ca134, GetDMScriptRoot, ValidateGameObjectHandle, _Vector_Init3Reversed_Alt


/* DWS-native: procedure GetGameObjectAbsoluteVectorTransformByHandle(gohnd: Integer; var x, y, z:
   Float) */

void __stdcall GetGameObjectAbsoluteVectorTransformByHandle(int gohnd,float *x,float y,float z)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  undefined1 local_5c [64];
  float local_1c;
  undefined4 local_18;
  undefined4 local_14;
  undefined1 local_10 [12];
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (pTVar1 != (TGameObject *)0x0) {
    _Vector_Init3Reversed_Alt(local_10);
    FUN_004ca134(pTVar1,local_5c);
    FUN_004a4910(local_10,local_5c,&local_1c);
    *x = local_1c;
    *(undefined4 *)y = local_18;
    *(undefined4 *)z = local_14;
  }
  return;
}


// --- GetGameObjectActiveWallCellHandleByHandle  @00655be8  body=40  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectActiveWallCellHandleByHandle(const gohandle: Integer): Integer
    */

int __stdcall GetGameObjectActiveWallCellHandleByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(*(int *)&pTVar1->field_0xcc + 0x15c);
  }
  return iVar2;
}


// --- GetGameObjectActorIndexByHandle  @006502bc  body=33  c=0/3 ---
//   callees: FUN_007c749c, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectActorIndexByHandle(gohandle: Integer): Integer */

int __stdcall GetGameObjectActorIndexByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007c749c();
  }
  return iVar2;
}


// --- GetGameObjectAlignmentToFlagmanByHandle  @00651208  body=40  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectAlignmentToFlagmanByHandle(gohandle: Integer): Boolean */

bool __stdcall GetGameObjectAlignmentToFlagmanByHandle(int gohandle)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar2 == (TGameObject *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(*(int *)&pTVar2->field_0xcc + 0x114);
  }
  return (bool)uVar1;
}


// --- GetGameObjectAllChildByCustomNameToArrayByHandle  @0064bc64  body=190  c=0/9 ---
//   callees: FUN_0089e558, GetDMScriptRoot, ValidateGameObjectHandle, _System_IsClass, _System_LStrClr, _System_LStrEqu, _TGameObject_GetChildByIndex, _TGameObject_GetChildCount, ... +1 more


/* DWS-native: function GetGameObjectAllChildByCustomNameToArrayByHandle(gohandle: Integer; const
   scustom: String): Integer */

int __stdcall GetGameObjectAllChildByCustomNameToArrayByHandle(int gohandle,char *scustom)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  TGameObject *pTVar3;
  int iVar4;
  undefined *obj;
  char *pcVar5;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_24;
  undefined1 *puStack_20;
  undefined1 *puStack_1c;
  char *local_c;
  int local_8;
  
  puStack_1c = &stack0xfffffffc;
  local_c = (char *)0x0;
  puStack_20 = &LAB_0064bd22;
  uStack_24 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_24;
  pDVar2 = GetDMScriptRoot();
  (**(code **)(**(int **)&pDVar2->field_0x54 + 0x48))();
  pDVar2 = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle((undefined *)pDVar2,gohandle);
  if (pTVar3 != (TGameObject *)0x0) {
    iVar4 = _TGameObject_GetChildCount(pTVar3);
    if (-1 < iVar4 + -1) {
      local_8 = 0;
      do {
        obj = (undefined *)_TGameObject_GetChildByIndex(pTVar3,local_8);
        bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_007c31ac);
        if (bVar1) {
          _TGameObject_GetCustomName(obj,&local_c);
          bVar1 = _System_LStrEqu(local_c,scustom);
          if (bVar1) {
            pDVar2 = GetDMScriptRoot();
            FUN_0089e558(*(undefined4 *)&pDVar2->field_0x54,obj);
          }
        }
        local_8 = local_8 + 1;
        iVar4 = iVar4 + -1;
      } while (iVar4 != 0);
    }
  }
  GetDMScriptRoot();
  *in_FS_OFFSET = uStack_24;
  puStack_1c = &LAB_0064bd29;
  puStack_20 = (undefined1 *)0x64bd21;
  pcVar5 = _System_LStrClr(&local_c);
  return (int)pcVar5;
}


// --- GetGameObjectAutoOffsetByHandle  @0064db44  body=33  c=0/3 ---
//   callees: FUN_007ca824, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectAutoOffsetByHandle(gohandle: Integer): Boolean */

bool __stdcall GetGameObjectAutoOffsetByHandle(int gohandle)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar2 == (TGameObject *)0x0) {
    uVar1 = 1;
  }
  else {
    uVar1 = FUN_007ca824();
  }
  return (bool)uVar1;
}


// --- GetGameObjectAxisAlignedDimensionsByHandle  @006559dc  body=88  c=0/3 ---
//   callees: FUN_004ca664, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GetGameObjectAxisAlignedDimensionsByHandle(const gohandle: Integer; var x,
   y, z: Float) */

void __stdcall GetGameObjectAxisAlignedDimensionsByHandle(int gohandle,float *x,float y,float z)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  float local_14;
  undefined4 local_10;
  undefined4 local_c;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    *x = 0.0;
    *(undefined4 *)y = 0;
    *(undefined4 *)z = 0;
  }
  else {
    FUN_004ca664(pTVar1,&local_14);
    *x = local_14;
    *(undefined4 *)y = local_10;
    *(undefined4 *)z = local_c;
  }
  return;
}


// --- GetGameObjectBaseNameByHandle  @00648474  body=51  c=0/4 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrClr, _TGameObject_GetBaseName


/* DWS-native: function GetGameObjectBaseNameByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectBaseNameByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  char *pcVar2;
  int in_stack_00000008;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,in_stack_00000008);
  if (pTVar1 == (TGameObject *)0x0) {
    pcVar2 = _System_LStrClr((char **)gohandle);
  }
  else {
    pcVar2 = (char *)_TGameObject_GetBaseName(pTVar1,gohandle);
  }
  return pcVar2;
}


// --- GetGameObjectBaseNameByIndex  @006483b0  body=92  c=0/6 ---
//   callees: FUN_0078e3e8, GetDMScriptRoot, GetPlayersCollection, _PlayersCollection_FindByName, _System_LStrClr, _TGameObject_GetBaseName


/* DWS-native: function GetGameObjectBaseNameByIndex(const playername: String; index: Integer):
   String */

char * __stdcall GetGameObjectBaseNameByIndex(char *playername,int index)

{
  TGameSubManager *pTVar1;
  undefined *puVar2;
  int iVar3;
  char *pcVar4;
  undefined4 in_stack_0000000c;
  
  pTVar1 = (TGameSubManager *)GetDMScriptRoot();
  puVar2 = GetPlayersCollection(pTVar1);
  if (puVar2 == (undefined *)0x0) {
    iVar3 = 0;
  }
  else {
    pTVar1 = (TGameSubManager *)GetDMScriptRoot();
    puVar2 = GetPlayersCollection(pTVar1);
    iVar3 = _PlayersCollection_FindByName(puVar2,index);
  }
  if (iVar3 == 0) {
    iVar3 = 0;
  }
  else {
    iVar3 = FUN_0078e3e8(iVar3,in_stack_0000000c);
  }
  if (iVar3 == 0) {
    pcVar4 = _System_LStrClr((char **)playername);
  }
  else {
    pcVar4 = (char *)_TGameObject_GetBaseName(iVar3,playername);
  }
  return pcVar4;
}


// --- GetGameObjectBoolValueByHandle  @0064ce68  body=47  c=0/4 ---
//   callees: FUN_0086414c, GetDMScriptRoot, ValidateGameObjectHandle, _TGameObject_GetSyncContext


/* DWS-native: function GetGameObjectBoolValueByHandle(gohandle: Integer; const key: String):
   Boolean */

bool __stdcall GetGameObjectBoolValueByHandle(int gohandle,char *key)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  undefined4 uVar3;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar2 == (TGameObject *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar3 = _TGameObject_GetSyncContext(pTVar2);
    uVar1 = FUN_0086414c(uVar3,key);
  }
  return (bool)uVar1;
}


// --- GetGameObjectBoolValueIndByHandle  @0064d018  body=47  c=0/4 ---
//   callees: FUN_008643a8, GetDMScriptRoot, ValidateGameObjectHandle, _TGameObject_GetSyncContext


/* DWS-native: function GetGameObjectBoolValueIndByHandle(gohandle: Integer; index: Integer):
   Boolean */

bool __stdcall GetGameObjectBoolValueIndByHandle(int gohandle,int index)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  undefined4 uVar3;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar2 == (TGameObject *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar3 = _TGameObject_GetSyncContext(pTVar2);
    uVar1 = FUN_008643a8(uVar3,index);
  }
  return (bool)uVar1;
}


// --- GetGameObjectBoundingDataByHandle  @00652024  body=63  c=0/3 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_IsClass


/* DWS-native: function GetGameObjectBoundingDataByHandle(const gohnd: Integer): Integer */

int __stdcall GetGameObjectBoundingDataByHandle(int gohnd)

{
  bool bVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if ((pTVar2 != (TGameObject *)0x0) &&
     (bVar1 = _System_IsClass(pTVar2->collision_data,&DAT_0081eca4), bVar1)) {
    return (uint)(byte)pTVar2->collision_data[0x31];
  }
  return 0;
}


// --- GetGameObjectBoundingModeByHandle  @00651f98  body=63  c=0/3 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_IsClass


/* DWS-native: function GetGameObjectBoundingModeByHandle(const gohnd: Integer): Integer */

int __stdcall GetGameObjectBoundingModeByHandle(int gohnd)

{
  bool bVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if ((pTVar2 != (TGameObject *)0x0) &&
     (bVar1 = _System_IsClass(pTVar2->collision_data,&DAT_0081eca4), bVar1)) {
    return (uint)(byte)pTVar2->collision_data[0x30];
  }
  return 0;
}


// --- GetGameObjectBoundingSpaceByHandle  @006520b0  body=63  c=0/3 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_IsClass


/* DWS-native: function GetGameObjectBoundingSpaceByHandle(const gohnd: Integer): Integer */

int __stdcall GetGameObjectBoundingSpaceByHandle(int gohnd)

{
  bool bVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if ((pTVar2 != (TGameObject *)0x0) &&
     (bVar1 = _System_IsClass(pTVar2->collision_data,&DAT_0081eca4), bVar1)) {
    return (uint)(byte)pTVar2->collision_data[0x32];
  }
  return 0;
}


// --- GetGameObjectBoundingSphereByHandle  @00646b1c  body=45  c=0/3 ---
//   callees: FUN_004ca7dc, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectBoundingSphereByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectBoundingSphereByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = (float)FUN_004ca7dc();
  }
  return fVar2;
}


// --- GetGameObjectChildStrExistsBaseNameByHandle  @00653134  body=163  c=0/8 ---
//   callees: FUN_00405a04, FUN_0040bd3c, FUN_007ccc18, FUN_007cce00, GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrArrayClr, _TGameObject_GetBaseName


/* DWS-native: function GetGameObjectChildStrExistsBaseNameByHandle(const gohandle: Integer; const
   csubbasename: String): Integer */

int __stdcall GetGameObjectChildStrExistsBaseNameByHandle(int gohandle,char *csubbasename)

{
  undefined4 uVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  int iVar3;
  undefined4 uVar4;
  int iVar5;
  char **array_ptr;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_2c;
  undefined1 *puStack_28;
  undefined1 *puStack_24;
  char *local_14;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  puStack_24 = &stack0xfffffffc;
  local_8 = 0;
  local_c = 0;
  local_10 = 0;
  local_14 = (char *)0x0;
  puStack_28 = &LAB_006531d7;
  uStack_2c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_2c;
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  local_8 = 0;
  uVar4 = local_8;
  if (pTVar2 != (TGameObject *)0x0) {
    iVar3 = FUN_007ccc18(pTVar2);
    iVar3 = iVar3 + -1;
    uVar4 = local_8;
    if (-1 < iVar3) {
      do {
        uVar4 = FUN_007cce00(pTVar2,iVar3);
        _TGameObject_GetBaseName(uVar4,&local_10);
        FUN_0040bd3c(local_10,&local_c);
        uVar1 = local_c;
        FUN_0040bd3c(csubbasename,&local_14);
        iVar5 = FUN_00405a04(local_14,uVar1);
        if (0 < iVar5) break;
        iVar3 = iVar3 + -1;
        uVar4 = local_8;
      } while (iVar3 != -1);
    }
  }
  local_8 = uVar4;
  *in_FS_OFFSET = uStack_2c;
  puStack_24 = &LAB_006531de;
  array_ptr = &local_14;
  puStack_28 = (undefined1 *)0x6531d6;
  _System_LStrArrayClr(array_ptr,3);
  return (int)array_ptr;
}


// --- GetGameObjectCollidedFrontFriendsCountByHandle  @0064de18  body=33  c=0/3 ---
//   callees: FUN_007ce6cc, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectCollidedFrontFriendsCountByHandle(gohandle: Integer): Integer
    */

int __stdcall GetGameObjectCollidedFrontFriendsCountByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007ce6cc();
  }
  return iVar2;
}


// --- GetGameObjectCollidedGOHandleByHandle  @0064caac  body=42  c=0/3 ---
//   callees: FUN_007ce3cc, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectCollidedGOHandleByHandle(gohandle: Integer; index: Integer):
   Integer */

int __stdcall GetGameObjectCollidedGOHandleByHandle(int gohandle,int index)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007ce3cc(pTVar1,index);
  }
  return iVar2;
}


// --- GetGameObjectCollidedMySTOCountByHandle  @0064ddd0  body=33  c=0/3 ---
//   callees: FUN_007ce744, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectCollidedMySTOCountByHandle(gohandle: Integer): Integer */

int __stdcall GetGameObjectCollidedMySTOCountByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007ce744();
  }
  return iVar2;
}


// --- GetGameObjectCollidedStateNameByHandle  @0064d3cc  body=51  c=0/4 ---
//   callees: FUN_007ce430, GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrClr


/* DWS-native: function GetGameObjectCollidedStateNameByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectCollidedStateNameByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  char *pcVar2;
  int in_stack_00000008;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,in_stack_00000008);
  if (pTVar1 == (TGameObject *)0x0) {
    pcVar2 = _System_LStrClr((char **)gohandle);
  }
  else {
    pcVar2 = (char *)FUN_007ce430(pTVar1,gohandle);
  }
  return pcVar2;
}


// --- GetGameObjectCollidedTagByHandle  @0064ee14  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectCollidedTagByHandle(gohandle: Integer):Integer */

int __stdcall GetGameObjectCollidedTagByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)&pTVar1->field_0x170;
  }
  return iVar2;
}


// --- GetGameObjectCountChildByHandle  @0064bd34  body=33  c=0/3 ---
//   callees: FUN_007ccc18, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectCountChildByHandle(gohandle: Integer): Integer */

int __stdcall GetGameObjectCountChildByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007ccc18();
  }
  return iVar2;
}


// --- GetGameObjectCountCollidedObjectsByHandle  @0064ca5c  body=33  c=0/3 ---
//   callees: FUN_007ce3c0, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectCountCollidedObjectsByHandle(gohandle: Integer): Integer */

int __stdcall GetGameObjectCountCollidedObjectsByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007ce3c0();
  }
  return iVar2;
}


// --- GetGameObjectCountInTLFAnimationBehaviour  @006537bc  body=78  c=0/6 ---
//   callees: BehaviourListFindByClass, FUN_00622824, GameObjectHasBehaviours, GetDMScriptRoot, GetGameObjectBehaviours, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectCountInTLFAnimationBehaviour(const gohandle: Integer): Integer
    */

int __stdcall GetGameObjectCountInTLFAnimationBehaviour(int gohandle)

{
  char cVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  undefined *puVar3;
  int iVar4;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar2 == (TGameObject *)0x0) {
    iVar4 = 0;
  }
  else {
    cVar1 = GameObjectHasBehaviours(pTVar2);
    if (cVar1 == '\0') {
      puVar3 = (undefined *)0x0;
    }
    else {
      puVar3 = (undefined *)GetGameObjectBehaviours(pTVar2);
      puVar3 = BehaviourListFindByClass(puVar3,(undefined *)&PTR_FUN_00612d94);
    }
    if (puVar3 == (undefined *)0x0) {
      iVar4 = 0;
    }
    else {
      iVar4 = FUN_00622824();
    }
  }
  return iVar4;
}


// --- GetGameObjectCountInTLFAnimationChildrenBehaviour  @00653474  body=78  c=0/6 ---
//   callees: BehaviourListFindByClass, FUN_006256ec, GameObjectHasBehaviours, GetDMScriptRoot, GetGameObjectBehaviours, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectCountInTLFAnimationChildrenBehaviour(const gohandle: Integer):
   Integer */

int __stdcall GetGameObjectCountInTLFAnimationChildrenBehaviour(int gohandle)

{
  char cVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  undefined *puVar3;
  int iVar4;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar2 == (TGameObject *)0x0) {
    iVar4 = 0;
  }
  else {
    cVar1 = GameObjectHasBehaviours(pTVar2);
    if (cVar1 == '\0') {
      puVar3 = (undefined *)0x0;
    }
    else {
      puVar3 = (undefined *)GetGameObjectBehaviours(pTVar2);
      puVar3 = BehaviourListFindByClass(puVar3,(undefined *)&PTR_FUN_006130ec);
    }
    if (puVar3 == (undefined *)0x0) {
      iVar4 = 0;
    }
    else {
      iVar4 = FUN_006256ec();
    }
  }
  return iVar4;
}


// --- GetGameObjectCurrentFrameBlendByHandle  @00656004  body=33  c=0/3 ---
//   callees: FUN_007c774c, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectCurrentFrameBlendByHandle(const gohandle: Integer): Integer */

int __stdcall GetGameObjectCurrentFrameBlendByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007c774c();
  }
  return iVar2;
}


// --- GetGameObjectCurrentFrameByHandle  @00645ce4  body=33  c=0/3 ---
//   callees: FUN_007c772c, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectCurrentFrameByHandle(gohandle: Integer): Integer */

int __stdcall GetGameObjectCurrentFrameByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007c772c();
  }
  return iVar2;
}


// --- GetGameObjectCustomBoundingAABBByHandle  @0065213c  body=146  c=0/3 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_IsClass


/* DWS-native: procedure GetGameObjectCustomBoundingAABBByHandle(const gohnd: Integer; var minx:
   Float; var miny: Float; var minz: Float; var maxx: Float; var maxy: Float; var maxz: Float) */

void __stdcall
GetGameObjectCustomBoundingAABBByHandle
          (int gohnd,float *minx,float *miny,float *minz,float *maxx,float *maxy,float *maxz)

{
  undefined *puVar1;
  bool bVar2;
  DMScriptRoot *root;
  TGameObject *pTVar3;
  
  root = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if ((pTVar3 != (TGameObject *)0x0) &&
     (bVar2 = _System_IsClass(pTVar3->collision_data,&DAT_0081eca4), bVar2)) {
    puVar1 = pTVar3->collision_data;
    *minx = *(float *)(puVar1 + 0x34);
    *miny = *(float *)(puVar1 + 0x38);
    *minz = *(float *)(puVar1 + 0x3c);
    *maxx = *(float *)(puVar1 + 0x40);
    *maxy = *(float *)(puVar1 + 0x44);
    *maxz = *(float *)(puVar1 + 0x48);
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


// --- GetGameObjectCustomBoundingSphereByHandle  @0065241c  body=73  c=0/3 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_IsClass


/* DWS-native: function GetGameObjectCustomBoundingSphereByHandle(const gohnd: Integer): Float */

float __stdcall GetGameObjectCustomBoundingSphereByHandle(int gohnd)

{
  bool bVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if ((pTVar2 != (TGameObject *)0x0) &&
     (bVar1 = _System_IsClass(pTVar2->collision_data,&DAT_0081eca4), bVar1)) {
    return *(float *)(pTVar2->collision_data + 0x4c);
  }
  return 0.0;
}


// --- GetGameObjectCustomNameByHandle  @006484a8  body=51  c=0/4 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrClr, _TGameObject_GetCustomName


/* DWS-native: function GetGameObjectCustomNameByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectCustomNameByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  char *pcVar2;
  int in_stack_00000008;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,in_stack_00000008);
  if (pTVar1 == (TGameObject *)0x0) {
    pcVar2 = _System_LStrClr((char **)gohandle);
  }
  else {
    pcVar2 = (char *)_TGameObject_GetCustomName(pTVar1,gohandle);
  }
  return pcVar2;
}


// --- GetGameObjectCustomNameByIndex  @00648520  body=92  c=0/6 ---
//   callees: FUN_0078e3e8, GetDMScriptRoot, GetPlayersCollection, _PlayersCollection_FindByName, _System_LStrClr, _TGameObject_GetCustomName


/* DWS-native: function GetGameObjectCustomNameByIndex(const playername: String; index: Integer):
   String */

char * __stdcall GetGameObjectCustomNameByIndex(char *playername,int index)

{
  TGameSubManager *pTVar1;
  undefined *puVar2;
  int iVar3;
  char *pcVar4;
  undefined4 in_stack_0000000c;
  
  pTVar1 = (TGameSubManager *)GetDMScriptRoot();
  puVar2 = GetPlayersCollection(pTVar1);
  if (puVar2 == (undefined *)0x0) {
    iVar3 = 0;
  }
  else {
    pTVar1 = (TGameSubManager *)GetDMScriptRoot();
    puVar2 = GetPlayersCollection(pTVar1);
    iVar3 = _PlayersCollection_FindByName(puVar2,index);
  }
  if (iVar3 == 0) {
    iVar3 = 0;
  }
  else {
    iVar3 = FUN_0078e3e8(iVar3,in_stack_0000000c);
  }
  if (iVar3 == 0) {
    pcVar4 = _System_LStrClr((char **)playername);
  }
  else {
    pcVar4 = (char *)_TGameObject_GetCustomName(iVar3,playername);
  }
  return pcVar4;
}


// --- GetGameObjectD2ToCamByHandle  @00656fd8  body=57  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectD2ToCamByHandle(const hnd: Integer): Float */

float __stdcall GetGameObjectD2ToCamByHandle(int hnd)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,hnd);
  if ((pTVar1 == (TGameObject *)0x0) || (pTVar1->collision_radius_uses_vector == 0)) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = *(float *)(pTVar1->collision_data + 0x60);
  }
  return fVar2;
}


// --- GetGameObjectDecalHandleByHandle  @00656d40  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectDecalHandleByHandle(const gohnd: Integer): Integer */

int __stdcall GetGameObjectDecalHandleByHandle(int gohnd)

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
    iVar2 = *(int *)&pTVar1->field_0xd8;
  }
  return iVar2;
}


// --- GetGameObjectDefScalePropsByHandle  @00657830  body=177  c=0/3 ---
//   callees: FUN_00846754, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GetGameObjectDefScalePropsByHandle(const gohnd: Integer; var x, y, z:
   Float; var rand: Boolean; var minfact, maxfact, deffact: Float) */

void __stdcall
GetGameObjectDefScalePropsByHandle
          (int gohnd,float *x,float y,float z,bool *rand,float *minfact,float maxfact,float deffact)

{
  int iVar1;
  char cVar2;
  DMScriptRoot *root;
  TGameObject *pTVar3;
  
  root = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if ((pTVar3 != (TGameObject *)0x0) &&
     (cVar2 = FUN_00846754(pTVar3->sync_wrapper,*(undefined4 *)(pTVar3->sync_wrapper + 0x40)),
     cVar2 != '\0')) {
    iVar1 = *(int *)(pTVar3->sync_wrapper + 0x40);
    *x = *(float *)(iVar1 + 0xc);
    *(undefined4 *)y = *(undefined4 *)(iVar1 + 0x10);
    *(undefined4 *)z = *(undefined4 *)(iVar1 + 0x14);
    *rand = *(bool *)(iVar1 + 0x18);
    *minfact = *(float *)(iVar1 + 0x1c);
    *(undefined4 *)maxfact = *(undefined4 *)(iVar1 + 0x20);
    *(undefined4 *)deffact = *(undefined4 *)(iVar1 + 0x24);
    return;
  }
  iVar1 = *(int *)&pTVar3->field_0x50;
  *x = *(float *)(iVar1 + 0x1c);
  *(undefined4 *)y = *(undefined4 *)(iVar1 + 0x20);
  *(undefined4 *)z = *(undefined4 *)(iVar1 + 0x24);
  *rand = false;
  *minfact = 1.0;
  *(undefined4 *)maxfact = 0x3f800000;
  *(undefined4 *)deffact = 0x3f800000;
  return;
}


// --- GetGameObjectDefaultFrameAnimationCyclesNameByHandle  @0064ffac  body=73  c=0/4 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectDefaultFrameAnimationCyclesNameByHandle(gohandle: Integer):
   String */

char * __stdcall GetGameObjectDefaultFrameAnimationCyclesNameByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int in_stack_00000008;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,in_stack_00000008);
  if ((pTVar1 == (TGameObject *)0x0) || (*(int *)(pTVar1->sync_wrapper + 0x3c) == 0)) {
    gohandle = (int)_System_LStrClr((char **)gohandle);
  }
  else {
    _System_LStrAsg((char **)gohandle,*(char **)(*(int *)(pTVar1->sync_wrapper + 0x3c) + 0x14));
  }
  return (char *)gohandle;
}


// --- GetGameObjectDeferredFrameBlendByHandle  @0065650c  body=40  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectDeferredFrameBlendByHandle(const gohandle: Integer): Boolean */

bool __stdcall GetGameObjectDeferredFrameBlendByHandle(int gohandle)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar2 == (TGameObject *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(*(int *)&pTVar2->field_0xa4 + 0x128);
  }
  return (bool)uVar1;
}


// --- GetGameObjectDeferredFramesByHandle  @0065655c  body=90  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GetGameObjectDeferredFramesByHandle(const gohandle: Integer; var
   defcurrentframe: Integer; var defstartframe: Integer; var defendframe: Integer) */

void __stdcall
GetGameObjectDeferredFramesByHandle
          (int gohandle,int *defcurrentframe,int *defstartframe,int *defendframe)

{
  int iVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar2 == (TGameObject *)0x0) {
    *defcurrentframe = -1;
    *defstartframe = -1;
    *defendframe = -1;
  }
  else {
    iVar1 = *(int *)&pTVar2->field_0xa4;
    *defcurrentframe = *(int *)(iVar1 + 300);
    *defstartframe = *(int *)(iVar1 + 0x130);
    *defendframe = *(int *)(iVar1 + 0x134);
  }
  return;
}


// --- GetGameObjectDelayExecuteStateNameByHandle  @0064aa2c  body=70  c=0/5 ---
//   callees: FUN_00863e74, GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrClr, _TGameObject_GetSyncContext


/* DWS-native: function GetGameObjectDelayExecuteStateNameByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectDelayExecuteStateNameByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  undefined4 uVar2;
  int in_stack_00000008;
  
  _System_LStrClr((char **)gohandle);
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,in_stack_00000008);
  if ((pTVar1 != (TGameObject *)0x0) && (0 < *(int *)&pTVar1->field_0x17c)) {
    uVar2 = _TGameObject_GetSyncContext(pTVar1);
    pTVar1 = (TGameObject *)FUN_00863e74(uVar2,*(int *)&pTVar1->field_0x17c + -1,gohandle);
  }
  return (char *)pTVar1;
}


// --- GetGameObjectDepthUnderWaterByHandle  @0064dda0  body=47  c=0/3 ---
//   callees: FUN_007ce56c, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectDepthUnderWaterByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectDepthUnderWaterByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = (float)FUN_007ce56c();
  }
  return fVar2;
}


// --- GetGameObjectDirectionByHandle  @0064ecb0  body=53  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GetGameObjectDirectionByHandle(gohandle: Integer; var x: Float; var y:
   Float; var z: Float) */

void __stdcall GetGameObjectDirectionByHandle(int gohandle,float *x,float *y,float *z)

{
  int iVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar2 != (TGameObject *)0x0) {
    iVar1 = *(int *)&pTVar2->field_0x48;
    *x = *(float *)(iVar1 + 0x1c);
    *y = *(float *)(iVar1 + 0x20);
    *z = *(float *)(iVar1 + 0x24);
  }
  return;
}


// --- GetGameObjectDistanceToByHandle  @0064b118  body=77  c=0/3 ---
//   callees: FUN_004ca604, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectDistanceToByHandle(gohandle: Integer; togohandle: Integer):
   Float */

float __stdcall GetGameObjectDistanceToByHandle(int gohandle,int togohandle)

{
  DMScriptRoot *pDVar1;
  TGameObject *pTVar2;
  TGameObject *pTVar3;
  float fVar4;
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)pDVar1,gohandle);
  if (pTVar2 == (TGameObject *)0x0) {
    fVar4 = 0.0;
  }
  else {
    pDVar1 = GetDMScriptRoot();
    pTVar3 = ValidateGameObjectHandle((undefined *)pDVar1,togohandle);
    if (pTVar3 == (TGameObject *)0x0) {
      fVar4 = 0.0;
    }
    else {
      fVar4 = (float)FUN_004ca604(pTVar2,pTVar3);
    }
  }
  return fVar4;
}


// --- GetGameObjectEndFrameBlendByHandle  @0065618c  body=40  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectEndFrameBlendByHandle(const gohandle: Integer): Integer */

int __stdcall GetGameObjectEndFrameBlendByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(*(int *)&pTVar1->field_0xa4 + 0xcc);
  }
  return iVar2;
}


// --- GetGameObjectEndFrameByHandle  @00655f94  body=33  c=0/3 ---
//   callees: FUN_007c770c, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectEndFrameByHandle(const gohandle: Integer): Integer */

int __stdcall GetGameObjectEndFrameByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007c770c();
  }
  return iVar2;
}


// --- GetGameObjectEnemyInCollisionListByHandle  @0064dd04  body=33  c=0/3 ---
//   callees: FUN_007ce51c, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectEnemyInCollisionListByHandle(gohandle: Integer): Boolean */

bool __stdcall GetGameObjectEnemyInCollisionListByHandle(int gohandle)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar2 == (TGameObject *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_007ce51c();
  }
  return (bool)uVar1;
}


// --- GetGameObjectEpsilonAngleByHandle  @006487b0  body=50  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectEpsilonAngleByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectEpsilonAngleByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = *(float *)(*(int *)&pTVar1->field_0xcc + 0x40);
  }
  return fVar2;
}


// --- GetGameObjectEpsilonDistanceByHandle  @006486f8  body=50  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectEpsilonDistanceByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectEpsilonDistanceByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = *(float *)(*(int *)&pTVar1->field_0xcc + 0x3c);
  }
  return fVar2;
}


// --- GetGameObjectEulerFromMatrixByHandle  @00657740  body=106  c=0/6 ---
//   callees: FUN_004a5048, FUN_004a6520, FUN_004a70fc, FUN_004ca134, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GetGameObjectEulerFromMatrixByHandle(const gohnd: Integer; var turn, pitch,
   roll: Float) */

void __stdcall GetGameObjectEulerFromMatrixByHandle(int gohnd,float *turn,float pitch,float roll)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  float10 in_ST0;
  float10 in_ST1;
  float10 in_ST2;
  undefined1 local_50 [12];
  undefined1 local_44 [64];
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_004ca134(pTVar1,local_44);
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


// --- GetGameObjectExistPlayerInRadiusByHandle  @00655930  body=171  c=0/7 ---
//   callees: FUN_004a396c, FUN_004ca428, FUN_0078e3e8, FUN_0078edec, GetDMScriptRoot, ValidateGameObjectHandle, ValidatePlayerHandle


/* DWS-native: function GetGameObjectExistPlayerInRadiusByHandle(const gohandle, toplayerhnd:
   Integer; const rad: Float): Boolean */

bool __stdcall GetGameObjectExistPlayerInRadiusByHandle(int gohandle,int toplayerhnd,float rad)

{
  DMScriptRoot *pDVar1;
  TPlayer *pTVar2;
  int iVar3;
  undefined4 uVar4;
  float10 in_ST0;
  float10 in_ST1;
  float10 in_ST2;
  float10 in_ST3;
  float10 in_ST4;
  float10 in_ST5;
  float10 in_ST6;
  float10 fVar5;
  undefined1 local_38 [16];
  undefined1 local_28 [16];
  int local_18;
  float local_14;
  float local_10;
  TGameObject *local_c;
  undefined1 local_5;
  
  local_5 = 0;
  pDVar1 = GetDMScriptRoot();
  local_c = ValidateGameObjectHandle((undefined *)pDVar1,gohandle);
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidatePlayerHandle((undefined *)pDVar1,toplayerhnd);
  if ((local_c != (TGameObject *)0x0) && (pTVar2 != (TPlayer *)0x0)) {
    local_10 = rad * rad;
    fVar5 = in_ST6;
    iVar3 = FUN_0078edec(pTVar2);
    if (-1 < iVar3 + -1) {
      local_18 = 0;
      do {
        uVar4 = FUN_0078e3e8(pTVar2,local_18);
        FUN_004ca428(uVar4,local_28);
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
        in_ST6 = fVar5;
      } while (iVar3 != 0);
    }
  }
  return (bool)local_5;
}


// --- GetGameObjectFBAnimationCycleNameByHandle  @0064ba74  body=55  c=0/4 ---
//   callees: FUN_0086f66c, GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrClr


/* DWS-native: function GetGameObjectFBAnimationCycleNameByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectFBAnimationCycleNameByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  char *pcVar2;
  int in_stack_00000008;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,in_stack_00000008);
  if (pTVar1 == (TGameObject *)0x0) {
    pcVar2 = _System_LStrClr((char **)gohandle);
  }
  else {
    pcVar2 = (char *)FUN_0086f66c(*(undefined4 *)&pTVar1->field_0xd4,gohandle);
  }
  return pcVar2;
}


// --- GetGameObjectFeedBackPlayedByHandle  @0064dc14  body=42  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectFeedBackPlayedByHandle(gohandle: Integer): Boolean */

bool __stdcall GetGameObjectFeedBackPlayedByHandle(int gohandle)

{
  bool bVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if ((pTVar2 == (TGameObject *)0x0) || (*(int *)(*(int *)&pTVar2->field_0xd4 + 0x28) == 0)) {
    bVar1 = false;
  }
  else {
    bVar1 = true;
  }
  return bVar1;
}


// --- GetGameObjectFloatValueByHandle  @0064c2ec  body=68  c=0/5 ---
//   callees: FUN_00863fdc, GetDMScriptRoot, ValidateGameObjectHandle, _TGameObject_GetSyncContext, _TGameObject_IsSyncContextValid


/* DWS-native: function GetGameObjectFloatValueByHandle(gohandle: Integer; const key: String): Float
    */

float __stdcall GetGameObjectFloatValueByHandle(int gohandle,char *key)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  float fVar2;
  undefined4 uVar3;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  fVar2 = 0.0;
  if (pTVar1 != (TGameObject *)0x0) {
    fVar2 = (float)_TGameObject_IsSyncContextValid(pTVar1);
    if (SUB41(fVar2,0) != '\0') {
      uVar3 = _TGameObject_GetSyncContext(pTVar1);
      fVar2 = (float)FUN_00863fdc(uVar3,key);
    }
  }
  return fVar2;
}


// --- GetGameObjectFloatValueIndByHandle  @0064cfac  body=59  c=0/4 ---
//   callees: FUN_00864238, GetDMScriptRoot, ValidateGameObjectHandle, _TGameObject_GetSyncContext


/* DWS-native: function GetGameObjectFloatValueIndByHandle(gohandle: Integer; index: Integer): Float
    */

float __stdcall GetGameObjectFloatValueIndByHandle(int gohandle,int index)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  undefined4 uVar2;
  float fVar3;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    fVar3 = 0.0;
  }
  else {
    uVar2 = _TGameObject_GetSyncContext(pTVar1);
    fVar3 = (float)FUN_00864238(uVar2,index);
  }
  return fVar3;
}


// --- GetGameObjectFrameAnimationDataByHandle  @006562b0  body=128  c=0/4 ---
//   callees: FUN_005515a8, FUN_007c76a8, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectFrameAnimationDataByHandle(const gohandle: Integer; const name:
   String; var startframe: Integer; var endframe: Integer): Boolean */

bool __stdcall
GetGameObjectFrameAnimationDataByHandle(int gohandle,char *name,int *startframe,int *endframe)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (((pTVar1 != (TGameObject *)0x0) && (iVar2 = FUN_007c76a8(pTVar1), iVar2 != 0)) &&
     (iVar2 = FUN_007c76a8(pTVar1), *(int *)(iVar2 + 0x120) != 0)) {
    iVar2 = FUN_007c76a8(pTVar1);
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


// --- GetGameObjectFrameAnimationNameByHandle  @00645ba8  body=51  c=0/4 ---
//   callees: FUN_007c7898, GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrClr


/* DWS-native: function GetGameObjectFrameAnimationNameByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectFrameAnimationNameByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  char *pcVar2;
  int in_stack_00000008;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,in_stack_00000008);
  if (pTVar1 == (TGameObject *)0x0) {
    pcVar2 = _System_LStrClr((char **)gohandle);
  }
  else {
    pcVar2 = (char *)FUN_007c7898(pTVar1,gohandle);
  }
  return pcVar2;
}


// --- GetGameObjectFrameAnimationSynchronizeOptionByHandle  @00650250  body=53  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectFrameAnimationSynchronizeOptionByHandle(gohandle: Integer):
   Integer */

int __stdcall GetGameObjectFrameAnimationSynchronizeOptionByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  uint uVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if ((pTVar1 == (TGameObject *)0x0) || (*(int *)(pTVar1->sync_wrapper + 0x3c) == 0)) {
    uVar2 = 0;
  }
  else {
    uVar2 = (uint)*(byte *)(*(int *)(pTVar1->sync_wrapper + 0x3c) + 0x11);
  }
  return uVar2;
}


// --- GetGameObjectFromGroupDirectionXByHandle  @0064cd24  body=56  c=0/4 ---
//   callees: FUN_007cc15c, GetCurrentExecutionTarget, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectFromGroupDirectionXByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectFromGroupDirectionXByHandle(int gohandle)

{
  DMScriptRoot *pDVar1;
  TGameObject *pTVar2;
  undefined *puVar3;
  float fVar4;
  float local_14 [4];
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)pDVar1,gohandle);
  fVar4 = 0.0;
  if (pTVar2 != (TGameObject *)0x0) {
    pDVar1 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget((undefined *)pDVar1);
    FUN_007cc15c(puVar3,local_14);
    fVar4 = local_14[0];
  }
  return fVar4;
}


// --- GetGameObjectFromGroupDirectionYByHandle  @0064cd5c  body=56  c=0/4 ---
//   callees: FUN_007cc15c, GetCurrentExecutionTarget, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectFromGroupDirectionYByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectFromGroupDirectionYByHandle(int gohandle)

{
  DMScriptRoot *pDVar1;
  TGameObject *pTVar2;
  undefined *puVar3;
  float fVar4;
  undefined1 local_14 [4];
  float local_10;
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)pDVar1,gohandle);
  fVar4 = 0.0;
  if (pTVar2 != (TGameObject *)0x0) {
    pDVar1 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget((undefined *)pDVar1);
    FUN_007cc15c(puVar3,local_14);
    fVar4 = local_10;
  }
  return fVar4;
}


// --- GetGameObjectFromGroupDirectionZByHandle  @0064cd94  body=56  c=0/4 ---
//   callees: FUN_007cc15c, GetCurrentExecutionTarget, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectFromGroupDirectionZByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectFromGroupDirectionZByHandle(int gohandle)

{
  DMScriptRoot *pDVar1;
  TGameObject *pTVar2;
  undefined *puVar3;
  float fVar4;
  undefined1 local_14 [8];
  float local_c;
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)pDVar1,gohandle);
  fVar4 = 0.0;
  if (pTVar2 != (TGameObject *)0x0) {
    pDVar1 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget((undefined *)pDVar1);
    FUN_007cc15c(puVar3,local_14);
    fVar4 = local_c;
  }
  return fVar4;
}


// --- GetGameObjectGOHandleChildByBaseName  @0064bd80  body=45  c=0/3 ---
//   callees: FUN_007ccc28, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectGOHandleChildByBaseName(gohandle: Integer; const arace: String;
   const abase: String): Integer */

int __stdcall GetGameObjectGOHandleChildByBaseName(int gohandle,char *arace,char *abase)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  iVar2 = 0;
  if (pTVar1 != (TGameObject *)0x0) {
    iVar2 = FUN_007ccc28(pTVar1,arace,abase,1);
  }
  return iVar2;
}


// --- GetGameObjectGOHandleChildByCustomName  @0064bdb0  body=42  c=0/3 ---
//   callees: FUN_007ccd38, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectGOHandleChildByCustomName(gohandle: Integer; const aname:
   String): Integer */

int __stdcall GetGameObjectGOHandleChildByCustomName(int gohandle,char *aname)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  iVar2 = 0;
  if (pTVar1 != (TGameObject *)0x0) {
    iVar2 = FUN_007ccd38(pTVar1,aname,1);
  }
  return iVar2;
}


// --- GetGameObjectGOHandleChildByHandle  @0064bd58  body=40  c=0/3 ---
//   callees: FUN_007cce00, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectGOHandleChildByHandle(gohandle: Integer; index: Integer):
   Integer */

int __stdcall GetGameObjectGOHandleChildByHandle(int gohandle,int index)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  iVar2 = 0;
  if (pTVar1 != (TGameObject *)0x0) {
    iVar2 = FUN_007cce00(pTVar1,index);
  }
  return iVar2;
}


// --- GetGameObjectGrHandleByHandle  @0064c330  body=39  c=0/3 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _GroupStruct_GetHandle


/* DWS-native: function GetGameObjectGrHandleByHandle(gohandle: Integer): Integer */

int __stdcall GetGameObjectGrHandleByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = _GroupStruct_GetHandle(pTVar1->group_struct);
  }
  return iVar2;
}


// --- GetGameObjectGroupNameByHandle  @0064ae0c  body=51  c=0/4 ---
//   callees: FUN_007c73a8, GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrClr


/* DWS-native: function GetGameObjectGroupNameByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectGroupNameByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  char *pcVar2;
  int in_stack_00000008;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,in_stack_00000008);
  if (pTVar1 == (TGameObject *)0x0) {
    pcVar2 = _System_LStrClr((char **)gohandle);
  }
  else {
    pcVar2 = (char *)FUN_007c73a8(pTVar1,gohandle);
  }
  return pcVar2;
}


// --- GetGameObjectHandleByCustomName  @0064e688  body=42  c=0/3 ---
//   callees: FUN_0078e3f4, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: function GetGameObjectHandleByCustomName(const name: String; plhandle: Integer):
   Integer */

int __stdcall GetGameObjectHandleByCustomName(char *name,int plhandle)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 == (TPlayer *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_0078e3f4(pTVar1,name);
  }
  return iVar2;
}


// --- GetGameObjectHandleByIndex  @0064e6b4  body=42  c=0/3 ---
//   callees: FUN_0078e3e8, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: function GetGameObjectHandleByIndex(index: Integer; plhandle: Integer): Integer */

int __stdcall GetGameObjectHandleByIndex(int index,int plhandle)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 == (TPlayer *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_0078e3e8(pTVar1,index);
  }
  return iVar2;
}


// --- GetGameObjectHandleByUniqueId  @0064eef4  body=26  c=0/2 ---
//   callees: FUN_0078fa24, GetDMScriptRoot


/* DWS-native: function GetGameObjectHandleByUniqueId(uniqueid: Integer): Integer */

int __stdcall GetGameObjectHandleByUniqueId(int uniqueid)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0078fa24(pDVar1->submanager->players_collection,uniqueid);
  return iVar2;
}


// --- GetGameObjectInLoadStateNameByHandle  @00650300  body=61  c=0/4 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectInLoadStateNameByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectInLoadStateNameByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int in_stack_00000008;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,in_stack_00000008);
  if (pTVar1 == (TGameObject *)0x0) {
    gohandle = (int)_System_LStrClr((char **)gohandle);
  }
  else {
    _System_LStrAsg((char **)gohandle,*(char **)(*(int *)(pTVar1->sync_wrapper + 0x28) + 0x38));
  }
  return (char *)gohandle;
}


// --- GetGameObjectIndexByHandle  @0064e6e0  body=42  c=0/3 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _PlayerCollection_IndexOfGameObject


/* DWS-native: function GetGameObjectIndexByHandle(gohandle: Integer): Integer */

int __stdcall GetGameObjectIndexByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    iVar2 = -1;
  }
  else {
    iVar2 = _PlayerCollection_IndexOfGameObject(pTVar1->player_handle,pTVar1);
  }
  return iVar2;
}


// --- GetGameObjectIntValueByHandle  @0064c274  body=58  c=0/5 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _StateMachine_GetVariableInt, _TGameObject_GetSyncContext, _TGameObject_IsSyncContextValid


/* DWS-native: function GetGameObjectIntValueByHandle(gohandle: Integer; const key: String): Integer
    */

int __stdcall GetGameObjectIntValueByHandle(int gohandle,char *key)

{
  char cVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  undefined4 uVar3;
  int iVar4;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if ((pTVar2 != (TGameObject *)0x0) &&
     (cVar1 = _TGameObject_IsSyncContextValid(pTVar2), cVar1 != '\0')) {
    uVar3 = _TGameObject_GetSyncContext(pTVar2);
    iVar4 = _StateMachine_GetVariableInt(uVar3,key);
    return iVar4;
  }
  return 0;
}


// --- GetGameObjectIntValueIndByHandle  @0064cf34  body=58  c=0/5 ---
//   callees: FUN_008642f8, GetDMScriptRoot, ValidateGameObjectHandle, _TGameObject_GetSyncContext, _TGameObject_IsSyncContextValid


/* DWS-native: function GetGameObjectIntValueIndByHandle(gohandle: Integer; index: Integer): Integer
    */

int __stdcall GetGameObjectIntValueIndByHandle(int gohandle,int index)

{
  char cVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  undefined4 uVar3;
  int iVar4;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if ((pTVar2 != (TGameObject *)0x0) &&
     (cVar1 = _TGameObject_IsSyncContextValid(pTVar2), cVar1 != '\0')) {
    uVar3 = _TGameObject_GetSyncContext(pTVar2);
    iVar4 = FUN_008642f8(uVar3,index);
    return iVar4;
  }
  return 0;
}


// --- GetGameObjectIntervalFactorByHandle  @00655e74  body=53  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectIntervalFactorByHandle(const gohandle: Integer): Float */

float __stdcall GetGameObjectIntervalFactorByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = *(float *)(*(int *)&pTVar1->field_0xa4 + 0xf8);
  }
  return fVar2;
}


// --- GetGameObjectKeyNameIndByHandle  @0064d078  body=59  c=0/5 ---
//   callees: FUN_00864484, GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrClr, _TGameObject_GetSyncContext


/* DWS-native: function GetGameObjectKeyNameIndByHandle(gohandle: Integer; index: Integer): String
    */

char * __stdcall GetGameObjectKeyNameIndByHandle(int gohandle,int index)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  undefined4 uVar2;
  char *pcVar3;
  undefined4 in_stack_0000000c;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,index);
  if (pTVar1 == (TGameObject *)0x0) {
    pcVar3 = _System_LStrClr((char **)gohandle);
  }
  else {
    uVar2 = _TGameObject_GetSyncContext(pTVar1);
    pcVar3 = (char *)FUN_00864484(uVar2,in_stack_0000000c,gohandle);
  }
  return pcVar3;
}


// --- GetGameObjectLODActorNameByHandle  @0064be04  body=38  c=0/3 ---
//   callees: FUN_007c74c8, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectLODActorNameByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectLODActorNameByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  char *pcVar2;
  int in_stack_00000008;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,in_stack_00000008);
  pcVar2 = (char *)0x0;
  if (pTVar1 != (TGameObject *)0x0) {
    pcVar2 = (char *)FUN_007c74c8(pTVar1,gohandle);
  }
  return pcVar2;
}


// --- GetGameObjectLODActorNameExistsByHandle  @0064c09c  body=124  c=0/6 ---
//   callees: FUN_00405a04, FUN_0040bd3c, FUN_007c74c8, GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrArrayClr


/* DWS-native: function GetGameObjectLODActorNameExistsByHandle(gohandle: Integer; const inputstr:
   String): Boolean */

bool __stdcall GetGameObjectLODActorNameExistsByHandle(int gohandle,char *inputstr)

{
  undefined4 uVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  char **array_ptr;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_24;
  undefined1 *puStack_20;
  undefined1 *puStack_1c;
  char *local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  puStack_1c = &stack0xfffffffc;
  local_8 = 0;
  local_c = 0;
  local_10 = (char *)0x0;
  puStack_20 = &LAB_0064c118;
  uStack_24 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_24;
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar2 != (TGameObject *)0x0) {
    FUN_007c74c8(pTVar2,&local_c);
    FUN_0040bd3c(local_c,&local_8);
    uVar1 = local_8;
    FUN_0040bd3c(inputstr,&local_10);
    FUN_00405a04(local_10,uVar1);
  }
  *in_FS_OFFSET = uStack_24;
  puStack_1c = &LAB_0064c11f;
  array_ptr = &local_10;
  puStack_20 = (undefined1 *)0x64c117;
  _System_LStrArrayClr(array_ptr,3);
  return SUB41(array_ptr,0);
}


// --- GetGameObjectLibMaterialByHandle  @006577ac  body=39  c=0/3 ---
//   callees: FUN_007ccf9c, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectLibMaterialByHandle(const gohnd: Integer): Integer */

int __stdcall GetGameObjectLibMaterialByHandle(int gohnd)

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
    iVar2 = FUN_007ccf9c(pTVar1);
  }
  return iVar2;
}


// --- GetGameObjectListByIndex  @006b1ae0  body=48  c=0/2 ---
//   callees: GetDMScriptRoot, _Collection_GetItem


/* DWS-native: function GetGameObjectListByIndex(index: Integer): Integer */

int __stdcall GetGameObjectListByIndex(int index)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  if ((-1 < index) &&
     (pDVar1 = GetDMScriptRoot(), index < *(int *)(*(int *)&pDVar1->field_0x64 + 0xc))) {
    pDVar1 = GetDMScriptRoot();
    puVar2 = _Collection_GetItem(*(TCollection_Internal **)&pDVar1->field_0x64,index);
    return (int)puVar2;
  }
  return 0;
}


// --- GetGameObjectListCount  @006b1b10  body=12  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetGameObjectListCount(): Integer */

int __stdcall GetGameObjectListCount(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  return *(int *)(*(int *)&pDVar1->field_0x64 + 0xc);
}


// --- GetGameObjectMaterialNameByHandle  @00645f30  body=66  c=0/5 ---
//   callees: FUN_00568c70, FUN_007c7ca4, GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrClr


/* DWS-native: function GetGameObjectMaterialNameByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectMaterialNameByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  char *pcVar3;
  int in_stack_00000008;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,in_stack_00000008);
  if ((pTVar1 != (TGameObject *)0x0) &&
     (iVar2 = FUN_00568c70(*(undefined4 *)&pTVar1->field_0xa4), iVar2 != 0)) {
    pcVar3 = (char *)FUN_007c7ca4(pTVar1,gohandle);
    return pcVar3;
  }
  pcVar3 = _System_LStrClr((char **)gohandle);
  return pcVar3;
}


// --- GetGameObjectMaxFrameBlendByHandle  @00656074  body=40  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectMaxFrameBlendByHandle(const gohandle: Integer): Integer */

int __stdcall GetGameObjectMaxFrameBlendByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(*(int *)&pTVar1->field_0xa4 + 0xc0);
  }
  return iVar2;
}


// --- GetGameObjectMinFrameBlendByHandle  @006560c4  body=40  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectMinFrameBlendByHandle(const gohandle: Integer): Integer */

int __stdcall GetGameObjectMinFrameBlendByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(*(int *)&pTVar1->field_0xa4 + 0xc4);
  }
  return iVar2;
}


// --- GetGameObjectMoveRelativeQuarterByHandle  @00652ca8  body=46  c=0/3 ---
//   callees: FUN_007d5d0c, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectMoveRelativeQuarterByHandle(const gohandle: Integer): Integer
    */

int __stdcall GetGameObjectMoveRelativeQuarterByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  uint uVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    uVar2 = 0;
  }
  else {
    uVar2 = FUN_007d5d0c(*(undefined4 *)&pTVar1->field_0xcc);
    uVar2 = uVar2 & 0x7f;
  }
  return uVar2;
}


// --- GetGameObjectNearestToPlayerByHandle  @00655884  body=172  c=0/7 ---
//   callees: FUN_004a396c, FUN_004ca428, FUN_0078e3e8, FUN_0078edec, GetDMScriptRoot, ValidateGameObjectHandle, ValidatePlayerHandle


/* DWS-native: function GetGameObjectNearestToPlayerByHandle(const gohandle: Integer; toplayerhnd:
   Integer): Integer */

int __stdcall GetGameObjectNearestToPlayerByHandle(int gohandle,int toplayerhnd)

{
  DMScriptRoot *pDVar1;
  TPlayer *pTVar2;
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
  TGameObject *local_18;
  float local_14;
  float local_10;
  int local_c;
  int local_8;
  
  local_8 = 0;
  pDVar1 = GetDMScriptRoot();
  local_18 = ValidateGameObjectHandle((undefined *)pDVar1,gohandle);
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidatePlayerHandle((undefined *)pDVar1,toplayerhnd);
  if ((local_18 != (TGameObject *)0x0) && (pTVar2 != (TPlayer *)0x0)) {
    local_10 = 3.4e+38;
    iVar3 = FUN_0078edec(pTVar2);
    if (-1 < iVar3 + -1) {
      local_c = 0;
      do {
        iVar4 = FUN_0078e3e8(pTVar2,local_c);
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


// --- GetGameObjectOffsetYByHandle  @00648bf4  body=45  c=0/3 ---
//   callees: FUN_007ca844, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectOffsetYByHandle(const gohandle: Integer): Float */

float __stdcall GetGameObjectOffsetYByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = (float)FUN_007ca844();
  }
  return fVar2;
}


// --- GetGameObjectOrientationByHandle  @00655248  body=127  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GetGameObjectOrientationByHandle(gohandle: Integer; var up_x: Float; var
   up_y: Float; var up_z: Float; var dir_x: Float; var dir_y: Float; var dir_z: Float) */

void __stdcall
GetGameObjectOrientationByHandle
          (int gohandle,float *up_x,float *up_y,float *up_z,float *dir_x,float *dir_y,float *dir_z)

{
  int iVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar2 == (TGameObject *)0x0) {
    *dir_x = 1.0;
    *dir_y = 0.0;
    *dir_z = 0.0;
    *up_x = 0.0;
    *up_y = 1.0;
    *up_z = 0.0;
  }
  else {
    iVar1 = *(int *)&pTVar2->field_0x48;
    *dir_x = *(float *)(iVar1 + 0x1c);
    *dir_y = *(float *)(iVar1 + 0x20);
    *dir_z = *(float *)(iVar1 + 0x24);
    iVar1 = *(int *)&pTVar2->field_0x4c;
    *up_x = *(float *)(iVar1 + 0x1c);
    *up_y = *(float *)(iVar1 + 0x20);
    *up_z = *(float *)(iVar1 + 0x24);
  }
  return;
}


// --- GetGameObjectOrignIntervalByHandle  @00656204  body=45  c=0/3 ---
//   callees: FUN_007c76a8, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectOrignIntervalByHandle(const gohandle: Integer): Integer */

int __stdcall GetGameObjectOrignIntervalByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007c76a8(pTVar1);
    iVar2 = *(int *)(iVar2 + 0x100);
  }
  return iVar2;
}


// --- GetGameObjectParentHandle  @006552c8  body=31  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectParentHandle(gohandle: Integer): Integer */

int __stdcall GetGameObjectParentHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)&pTVar1->field_0x58;
  }
  return iVar2;
}


// --- GetGameObjectPickedByHandle  @0064b004  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectPickedByHandle(gohandle: Integer): Boolean */

bool __stdcall GetGameObjectPickedByHandle(int gohandle)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar2 == (TGameObject *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = (undefined1)pTVar2->picked_byte;
  }
  return (bool)uVar1;
}


// --- GetGameObjectPitchAngleByHandle  @00647424  body=45  c=0/3 ---
//   callees: FUN_004cb5e4, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectPitchAngleByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectPitchAngleByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = (float)FUN_004cb5e4();
  }
  return fVar2;
}


// --- GetGameObjectPlayableObjectByHandle  @0064ac80  body=33  c=0/3 ---
//   callees: FUN_007c7eac, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectPlayableObjectByHandle(gohandle: Integer): Boolean */

bool __stdcall GetGameObjectPlayableObjectByHandle(int gohandle)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar2 == (TGameObject *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_007c7eac();
  }
  return (bool)uVar1;
}


// --- GetGameObjectPlayerHandleByHandle  @0064d61c  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectPlayerHandleByHandle(gohandle: Integer): Integer */

int __stdcall GetGameObjectPlayerHandleByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = pTVar1->player_handle;
  }
  return iVar2;
}


// --- GetGameObjectPlayerNameByHandle  @00648440  body=51  c=0/4 ---
//   callees: FUN_007c7e58, GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrClr


/* DWS-native: function GetGameObjectPlayerNameByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectPlayerNameByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  char *pcVar2;
  int in_stack_00000008;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,in_stack_00000008);
  if (pTVar1 == (TGameObject *)0x0) {
    pcVar2 = _System_LStrClr((char **)gohandle);
  }
  else {
    pcVar2 = (char *)FUN_007c7e58(pTVar1,gohandle);
  }
  return pcVar2;
}


// --- GetGameObjectPositionInWaterByHandle  @0064dd4c  body=33  c=0/3 ---
//   callees: FUN_007ce60c, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectPositionInWaterByHandle(gohandle: Integer): Boolean */

bool __stdcall GetGameObjectPositionInWaterByHandle(int gohandle)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar2 == (TGameObject *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_007ce60c();
  }
  return (bool)uVar1;
}


// --- GetGameObjectPositionXByHandle  @006477dc  body=45  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectPositionXByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectPositionXByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = pTVar1->transform->position_x;
  }
  return fVar2;
}


// --- GetGameObjectPositionYByHandle  @00646abc  body=45  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectPositionYByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectPositionYByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = pTVar1->transform->position_y;
  }
  return fVar2;
}


// --- GetGameObjectPositionZByHandle  @00646aec  body=45  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectPositionZByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectPositionZByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = pTVar1->transform->position_z;
  }
  return fVar2;
}


// --- GetGameObjectPrevStatesTagByHandle  @0064f08c  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectPrevStatesTagByHandle(gohandle: Integer): Integer */

int __stdcall GetGameObjectPrevStatesTagByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)&pTVar1->field_0x18c;
  }
  return iVar2;
}


// --- GetGameObjectProgressLastTimeByHandle  @00657014  body=46  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectProgressLastTimeByHandle(const hnd: Integer): Float */

float __stdcall GetGameObjectProgressLastTimeByHandle(int hnd)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,hnd);
  if (pTVar1 == (TGameObject *)0x0) {
    pTVar1 = (TGameObject *)0x0;
  }
  return (float)pTVar1;
}


// --- GetGameObjectQuarterDistanceByHandleToPoint  @0064c3e8  body=115  c=0/6 ---
//   callees: FUN_004a5758, FUN_004a5810, FUN_004ca410, FUN_004ca428, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectQuarterDistanceByHandleToPoint(gohandle: Integer; x, y, z:
   Float): Float */

float __stdcall GetGameObjectQuarterDistanceByHandleToPoint(int gohandle,float x,float y,float z)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  float fVar2;
  undefined1 local_38 [16];
  undefined1 local_28 [16];
  float local_18;
  float local_14;
  float local_10;
  undefined4 local_c;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    fVar2 = 0.0;
  }
  else {
    FUN_004ca428(pTVar1,&local_18);
    FUN_004ca410(pTVar1,local_38);
    FUN_004a5758(&local_18,local_38,local_28);
    local_18 = x;
    local_14 = y;
    local_10 = z;
    local_c = 0;
    fVar2 = (float)FUN_004a5810(local_28,&local_18);
  }
  return fVar2;
}


// --- GetGameObjectRaceNameByHandle  @0064ef58  body=51  c=0/4 ---
//   callees: FUN_007c7df4, GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrClr


/* DWS-native: function GetGameObjectRaceNameByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectRaceNameByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  char *pcVar2;
  int in_stack_00000008;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,in_stack_00000008);
  if (pTVar1 == (TGameObject *)0x0) {
    pcVar2 = _System_LStrClr((char **)gohandle);
  }
  else {
    pcVar2 = (char *)FUN_007c7df4(pTVar1,gohandle);
  }
  return pcVar2;
}


// --- GetGameObjectRaceTag  @0065508c  body=42  c=0/3 ---
//   callees: FUN_007c73fc, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectRaceTag(gohandle: Integer): Integer */

int __stdcall GetGameObjectRaceTag(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007c73fc(pTVar1);
    iVar2 = *(int *)(iVar2 + 0xc);
  }
  return iVar2;
}


// --- GetGameObjectRelativeAngleByHandle  @0064c1b4  body=63  c=0/3 ---
//   callees: FUN_007cc6b8, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectRelativeAngleByHandle(gohandle: Integer; gohandlesecond:
   Integer): Float */

float __stdcall GetGameObjectRelativeAngleByHandle(int gohandle,int gohandlesecond)

{
  DMScriptRoot *pDVar1;
  TGameObject *pTVar2;
  TGameObject *pTVar3;
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)pDVar1,gohandle);
  pDVar1 = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle((undefined *)pDVar1,gohandlesecond);
  if ((pTVar2 != (TGameObject *)0x0) && (pTVar3 != (TGameObject *)0x0)) {
    pTVar3 = (TGameObject *)FUN_007cc6b8(pTVar2,pTVar3);
  }
  return (float)pTVar3;
}


// --- GetGameObjectRelativePositionByHandle  @0064c12c  body=66  c=0/4 ---
//   callees: FUN_007cc638, FUN_00847164, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectRelativePositionByHandle(gohandle: Integer; gohandlesecond:
   Integer): String */

char * __stdcall GetGameObjectRelativePositionByHandle(int gohandle,int gohandlesecond)

{
  DMScriptRoot *pDVar1;
  TGameObject *pTVar2;
  TGameObject *pTVar3;
  undefined4 uVar4;
  int in_stack_0000000c;
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)pDVar1,gohandlesecond);
  pDVar1 = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle((undefined *)pDVar1,in_stack_0000000c);
  if ((pTVar2 != (TGameObject *)0x0) && (pTVar3 != (TGameObject *)0x0)) {
    uVar4 = FUN_007cc638(pTVar2,pTVar3);
    pTVar3 = (TGameObject *)FUN_00847164(uVar4,gohandle);
  }
  return (char *)pTVar3;
}


// --- GetGameObjectRelativeQuarterByHandle  @0064c4ec  body=66  c=0/4 ---
//   callees: FUN_007cc714, FUN_00847184, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectRelativeQuarterByHandle(gohandle: Integer; targetgohandle:
   Integer): String */

char * __stdcall GetGameObjectRelativeQuarterByHandle(int gohandle,int targetgohandle)

{
  DMScriptRoot *pDVar1;
  TGameObject *pTVar2;
  TGameObject *pTVar3;
  undefined4 uVar4;
  int in_stack_0000000c;
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)pDVar1,targetgohandle);
  pDVar1 = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle((undefined *)pDVar1,in_stack_0000000c);
  if ((pTVar2 != (TGameObject *)0x0) && (pTVar3 != (TGameObject *)0x0)) {
    uVar4 = FUN_007cc714(pTVar2,pTVar3);
    pTVar3 = (TGameObject *)FUN_00847184(uVar4,gohandle);
  }
  return (char *)pTVar3;
}


// --- GetGameObjectRelativeQuarterExtByHandle  @0064c9a8  body=69  c=0/4 ---
//   callees: FUN_007cc808, FUN_00847184, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectRelativeQuarterExtByHandle(gohandle: Integer; targetgohandle:
   Integer; fov: Float): String */

char * __stdcall GetGameObjectRelativeQuarterExtByHandle(int gohandle,int targetgohandle,float fov)

{
  DMScriptRoot *pDVar1;
  TGameObject *pTVar2;
  TGameObject *pTVar3;
  undefined4 uVar4;
  undefined4 extraout_ECX;
  undefined4 in_stack_00000010;
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)pDVar1,targetgohandle);
  pDVar1 = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle((undefined *)pDVar1,(int)fov);
  if ((pTVar2 != (TGameObject *)0x0) && (pTVar3 != (TGameObject *)0x0)) {
    uVar4 = FUN_007cc808(pTVar2,pTVar3,extraout_ECX,in_stack_00000010);
    pTVar3 = (TGameObject *)FUN_00847184(uVar4,gohandle);
  }
  return (char *)pTVar3;
}


// --- GetGameObjectRelativeQuarterIntByHandle  @0064c530  body=67  c=0/3 ---
//   callees: FUN_007cc714, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectRelativeQuarterIntByHandle(gohandle: Integer; targetgohandle:
   Integer): Integer */

int __stdcall GetGameObjectRelativeQuarterIntByHandle(int gohandle,int targetgohandle)

{
  DMScriptRoot *pDVar1;
  TGameObject *pTVar2;
  TGameObject *pTVar3;
  uint uVar4;
  uint unaff_EDI;
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)pDVar1,gohandle);
  pDVar1 = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle((undefined *)pDVar1,targetgohandle);
  if ((pTVar2 != (TGameObject *)0x0) && (pTVar3 != (TGameObject *)0x0)) {
    uVar4 = FUN_007cc714(pTVar2,pTVar3);
    unaff_EDI = uVar4 & 0x7f;
  }
  return unaff_EDI;
}


// --- GetGameObjectRelativeQuarterIntByHandleToPoint  @0064c3b0  body=54  c=0/3 ---
//   callees: FUN_007cc928, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectRelativeQuarterIntByHandleToPoint(gohandle: Integer; x, y, z,
   fov: Float): Integer */

int __stdcall
GetGameObjectRelativeQuarterIntByHandleToPoint(int gohandle,float x,float y,float z,float fov)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  uint uVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    uVar2 = 0;
  }
  else {
    uVar2 = FUN_007cc928(pTVar1);
    uVar2 = uVar2 & 0x7f;
  }
  return uVar2;
}


// --- GetGameObjectRelativeQuarterIntExtByHandle  @0064c9f0  body=70  c=0/3 ---
//   callees: FUN_007cc808, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectRelativeQuarterIntExtByHandle(gohandle: Integer;
   targetgohandle: Integer; fov: Float): Integer */

int __stdcall GetGameObjectRelativeQuarterIntExtByHandle(int gohandle,int targetgohandle,float fov)

{
  DMScriptRoot *pDVar1;
  TGameObject *pTVar2;
  TGameObject *pTVar3;
  uint uVar4;
  undefined4 extraout_ECX;
  uint unaff_EDI;
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)pDVar1,gohandle);
  pDVar1 = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle((undefined *)pDVar1,targetgohandle);
  if ((pTVar2 != (TGameObject *)0x0) && (pTVar3 != (TGameObject *)0x0)) {
    uVar4 = FUN_007cc808(pTVar2,pTVar3,extraout_ECX,fov);
    unaff_EDI = uVar4 & 0x7f;
  }
  return unaff_EDI;
}


// --- GetGameObjectRollAngleByHandle  @006474cc  body=45  c=0/3 ---
//   callees: FUN_004cb604, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectRollAngleByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectRollAngleByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = (float)FUN_004cb604();
  }
  return fVar2;
}


// --- GetGameObjectRootHandleByHandle  @006509c0  body=37  c=0/3 ---
//   callees: FUN_00650980, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectRootHandleByHandle(gohandle: Integer): Integer */

int __stdcall GetGameObjectRootHandleByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  iVar2 = 0;
  if (pTVar1 != (TGameObject *)0x0) {
    iVar2 = FUN_00650980();
  }
  return iVar2;
}


// --- GetGameObjectRotatingTargetCoordsByHandle  @00649588  body=86  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GetGameObjectRotatingTargetCoordsByHandle(gohandle: Integer; var x: Float;
   var y: Float; var z: Float) */

void __stdcall GetGameObjectRotatingTargetCoordsByHandle(int gohandle,float *x,float *y,float *z)

{
  int iVar1;
  float fVar2;
  float fVar3;
  DMScriptRoot *root;
  TGameObject *pTVar4;
  
  root = GetDMScriptRoot();
  pTVar4 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar4 != (TGameObject *)0x0) {
    iVar1 = *(int *)&pTVar4->field_0xcc;
    fVar2 = *(float *)(iVar1 + 0x90);
    fVar3 = *(float *)(iVar1 + 0x94);
    *x = *(float *)(iVar1 + 0x8c);
    *y = fVar2;
    *z = fVar3;
  }
  return;
}


// --- GetGameObjectRotatingTargetVectorByHandle  @00649438  body=71  c=0/3 ---
//   callees: FUN_007d2404, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GetGameObjectRotatingTargetVectorByHandle(gohandle: Integer; var x: Float;
   var y: Float; var z: Float) */

void __stdcall GetGameObjectRotatingTargetVectorByHandle(int gohandle,float *x,float *y,float *z)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  float local_10;
  float local_c;
  float local_8;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_007d2404(*(undefined4 *)&pTVar1->field_0xcc,&local_10);
    *x = local_10;
    *y = local_c;
    *z = local_8;
  }
  return;
}


// --- GetGameObjectSTArrowAngleByHandle  @0064cbbc  body=45  c=0/3 ---
//   callees: FUN_007ca648, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectSTArrowAngleByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectSTArrowAngleByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = (float)FUN_007ca648();
  }
  return fVar2;
}


// --- GetGameObjectSTArrowAngleLastByteByHandle  @0064cc0c  body=33  c=0/3 ---
//   callees: FUN_007ca6c4, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectSTArrowAngleLastByteByHandle(gohandle: Integer): Byte */

byte __stdcall GetGameObjectSTArrowAngleLastByteByHandle(int gohandle)

{
  byte bVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar2 == (TGameObject *)0x0) {
    bVar1 = 0;
  }
  else {
    bVar1 = FUN_007ca6c4();
  }
  return bVar1;
}


// --- GetGameObjectSTOHandleByHandle  @0064cad8  body=63  c=0/3 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_IsClass


/* DWS-native: function GetGameObjectSTOHandleByHandle(gohandle: Integer): Integer */

int __stdcall GetGameObjectSTOHandleByHandle(int gohandle)

{
  bool bVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  int iVar3;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar2 == (TGameObject *)0x0) {
    iVar3 = 0;
  }
  else {
    bVar1 = _System_IsClass(*(undefined **)&pTVar2->field_0xb0,(undefined *)&PTR_FUN_007c31ac);
    if (bVar1) {
      iVar3 = *(int *)&pTVar2->field_0xb0;
    }
    else {
      iVar3 = 0;
    }
  }
  return iVar3;
}


// --- GetGameObjectSTOTypeByHandle  @0064cb60  body=90  c=0/3 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_IsClass


/* DWS-native: function GetGameObjectSTOTypeByHandle(gohandle: Integer): Integer */

int __stdcall GetGameObjectSTOTypeByHandle(int gohandle)

{
  undefined *obj;
  bool bVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  int iVar3;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar2 == (TGameObject *)0x0) {
    iVar3 = 0;
  }
  else {
    obj = *(undefined **)&pTVar2->field_0xb0;
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_007af634);
    if (bVar1) {
      iVar3 = 1;
    }
    else {
      bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_007c31ac);
      if (bVar1) {
        iVar3 = 2;
      }
      else {
        iVar3 = 0;
      }
    }
  }
  return iVar3;
}


// --- GetGameObjectScaleXByHandle  @0064761c  body=47  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectScaleXByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectScaleXByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = *(float *)(*(int *)&pTVar1->field_0x50 + 0x1c);
  }
  return fVar2;
}


// --- GetGameObjectScaleYByHandle  @0064767c  body=47  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectScaleYByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectScaleYByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = *(float *)(*(int *)&pTVar1->field_0x50 + 0x20);
  }
  return fVar2;
}


// --- GetGameObjectScaleZByHandle  @006476dc  body=47  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectScaleZByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectScaleZByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = *(float *)(*(int *)&pTVar1->field_0x50 + 0x24);
  }
  return fVar2;
}


// --- GetGameObjectSelectionSizeByHandle  @0064e3d0  body=82  c=0/3 ---
//   callees: FUN_00846754, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectSelectionSizeByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectSelectionSizeByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  fVar2 = 0.0;
  if (pTVar1 != (TGameObject *)0x0) {
    fVar2 = (float)FUN_00846754(pTVar1->sync_wrapper,*(undefined4 *)(pTVar1->sync_wrapper + 0x54));
    if (SUB41(fVar2,0) != '\0') {
      fVar2 = *(float *)&pTVar1->field_0x50;
    }
  }
  return fVar2;
}


// --- GetGameObjectSqrDistanceToByHandle  @0064c704  body=77  c=0/3 ---
//   callees: FUN_004ca5ac, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectSqrDistanceToByHandle(gohandle: Integer; togohandle: Integer):
   Float */

float __stdcall GetGameObjectSqrDistanceToByHandle(int gohandle,int togohandle)

{
  DMScriptRoot *pDVar1;
  TGameObject *pTVar2;
  TGameObject *pTVar3;
  float fVar4;
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)pDVar1,gohandle);
  if (pTVar2 == (TGameObject *)0x0) {
    fVar4 = 0.0;
  }
  else {
    pDVar1 = GetDMScriptRoot();
    pTVar3 = ValidateGameObjectHandle((undefined *)pDVar1,togohandle);
    if (pTVar3 == (TGameObject *)0x0) {
      fVar4 = 0.0;
    }
    else {
      fVar4 = (float)FUN_004ca5ac(pTVar2,pTVar3);
    }
  }
  return fVar4;
}


// --- GetGameObjectStartFrameBlendByHandle  @00656114  body=40  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectStartFrameBlendByHandle(const gohandle: Integer): Integer */

int __stdcall GetGameObjectStartFrameBlendByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(*(int *)&pTVar1->field_0xa4 + 200);
  }
  return iVar2;
}


// --- GetGameObjectStartFrameByHandle  @00655f24  body=33  c=0/3 ---
//   callees: FUN_007c76ec, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectStartFrameByHandle(const gohandle: Integer): Integer */

int __stdcall GetGameObjectStartFrameByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007c76ec();
  }
  return iVar2;
}


// --- GetGameObjectStringPropertyClassificationValueByIndex  @00650164  body=123  c=0/4 ---
//   callees: FUN_00427568, GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrClr


/* DWS-native: function GetGameObjectStringPropertyClassificationValueByIndex(gohandle: Integer;
   const aindex: Integer): String */

char * __stdcall GetGameObjectStringPropertyClassificationValueByIndex(int gohandle,int aindex)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  uint uVar2;
  char *pcVar3;
  uint in_stack_0000000c;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,aindex);
  if ((pTVar1 == (TGameObject *)0x0) || (*(int *)(pTVar1->sync_wrapper + 0x14) == 0)) {
LAB_006501d1:
    pcVar3 = _System_LStrClr((char **)gohandle);
  }
  else {
    uVar2 = (**(code **)(**(int **)(*(int *)(pTVar1->sync_wrapper + 0x14) + 0x14) + 0x14))();
    if ((int)uVar2 < 0) {
      if ((int)uVar2 >> 0x1f < 1) goto LAB_006501d1;
    }
    else if (uVar2 <= in_stack_0000000c) goto LAB_006501d1;
    pcVar3 = (char *)FUN_00427568(*(undefined4 *)(*(int *)(pTVar1->sync_wrapper + 0x14) + 0x14),
                                  in_stack_0000000c,gohandle);
  }
  return pcVar3;
}


// --- GetGameObjectStringPropertyClassificationValueByKey  @00650118  body=76  c=0/4 ---
//   callees: FUN_00426b24, GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrClr


/* DWS-native: function GetGameObjectStringPropertyClassificationValueByKey(gohandle: Integer; const
   akey: String): String */

char * __stdcall GetGameObjectStringPropertyClassificationValueByKey(int gohandle,char *akey)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  char *pcVar2;
  undefined4 in_stack_0000000c;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,(int)akey);
  if ((pTVar1 == (TGameObject *)0x0) || (*(int *)(pTVar1->sync_wrapper + 0x14) == 0)) {
    pcVar2 = _System_LStrClr((char **)gohandle);
  }
  else {
    pcVar2 = (char *)FUN_00426b24(*(undefined4 *)(*(int *)(pTVar1->sync_wrapper + 0x14) + 0x14),
                                  in_stack_0000000c,gohandle);
  }
  return pcVar2;
}


// --- GetGameObjectStringPropertyClassificationsCount  @006501e0  body=57  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectStringPropertyClassificationsCount(gohandle: Integer): Integer
    */

int __stdcall GetGameObjectStringPropertyClassificationsCount(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if ((pTVar1 == (TGameObject *)0x0) || (*(int *)(pTVar1->sync_wrapper + 0x14) == 0)) {
    iVar2 = 0;
  }
  else {
    iVar2 = (**(code **)(**(int **)(*(int *)(pTVar1->sync_wrapper + 0x14) + 0x14) + 0x14))();
  }
  return iVar2;
}


// --- GetGameObjectStringPropertyTag  @0065021c  body=52  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectStringPropertyTag(gohandle: Integer): Integer */

int __stdcall GetGameObjectStringPropertyTag(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if ((pTVar1 == (TGameObject *)0x0) || (*(int *)(pTVar1->sync_wrapper + 0x14) == 0)) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(*(int *)(pTVar1->sync_wrapper + 0x14) + 0x18);
  }
  return iVar2;
}


// --- GetGameObjectTLFPositionByHandle  @00646cc4  body=150  c=0/3 ---
//   callees: FUN_00553104, GetDMScriptRoot, ValidateGameObjectHandle


/* WARNING: Type propagation algorithm not settling */
/* DWS-native: procedure GetGameObjectTLFPositionByHandle(gohnd: Integer; var x, y, z: Float) */

void __stdcall GetGameObjectTLFPositionByHandle(int gohnd,float *x,float y,float z)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  undefined4 *puVar2;
  undefined4 *puVar3;
  byte bVar4;
  float afStack_17f0 [1524];
  float local_14;
  undefined4 local_10;
  undefined4 local_c;
  
  bVar4 = 0;
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (pTVar1 == (TGameObject *)0x0) {
    *x = 0.0;
    *(undefined4 *)y = 0;
    *(undefined4 *)z = 0;
  }
  else {
    if (*(char *)(*(int *)(*(int *)&pTVar1->field_0xa4 + 0xa0) + 0xec) == '\x03') {
      FUN_00553104(*(undefined4 *)(*(int *)&pTVar1->field_0xa4 + 0xa0),
                   *(undefined4 *)(*(int *)&pTVar1->field_0xa4 + 0xb4),&stack0xffffffec);
    }
    else {
      puVar2 = (undefined4 *)((int)pTVar1->transform + (uint)bVar4 * -8 + 0x20);
      local_14 = pTVar1->transform->position_x;
      puVar3 = puVar2 + (uint)bVar4 * -2 + 1;
      (&stack0xfffffff0)[(uint)bVar4 * 0xfffffffe] = *puVar2;
      *(undefined4 *)((int)&stack0xfffffff4 + (uint)bVar4 * -8 + (uint)bVar4 * -8) = *puVar3;
      ((undefined4 *)((int)&stack0xfffffff4 + (uint)bVar4 * -8 + (uint)bVar4 * -8))
      [(uint)bVar4 * -2 + 1] = puVar3[(uint)bVar4 * -2 + 1];
    }
    *x = local_14;
    *(undefined4 *)y = local_10;
    *(undefined4 *)z = local_c;
  }
  return;
}


// --- GetGameObjectTLFTransformedPositionLocalByHandle  @00646c04  body=192  c=0/5 ---
//   callees: FUN_004a4814, FUN_004cc268, FUN_00553104, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GetGameObjectTLFTransformedPositionLocalByHandle(gohnd: Integer; var x, y,
   z: Float) */

void __stdcall GetGameObjectTLFTransformedPositionLocalByHandle(int gohnd,float *x,float y,float z)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  float *pfVar2;
  float *pfVar3;
  byte bVar4;
  float afStack_1800 [1508];
  undefined1 local_64 [64];
  float local_24;
  float afStack_20 [4];
  undefined4 local_10;
  undefined4 local_c;
  
  bVar4 = 0;
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (pTVar1 == (TGameObject *)0x0) {
    *x = 0.0;
    *(undefined4 *)y = 0;
    *(undefined4 *)z = 0;
  }
  else {
    if (*(char *)(*(int *)(*(int *)&pTVar1->field_0xa4 + 0xa0) + 0xec) == '\x03') {
      FUN_00553104(*(undefined4 *)(*(int *)&pTVar1->field_0xa4 + 0xa0),
                   *(undefined4 *)(*(int *)&pTVar1->field_0xa4 + 0xb4),afStack_20 + 3);
      FUN_004cc268(pTVar1,local_64);
      FUN_004a4814(afStack_20 + 3,local_64,&local_24);
      afStack_20[3] = local_24;
      afStack_20[(uint)bVar4 * -2 + 4] = afStack_20[(uint)bVar4 * -2];
      afStack_20[(uint)bVar4 * -2 + (uint)bVar4 * -2 + 5] =
           afStack_20[(uint)bVar4 * -2 + (uint)bVar4 * -2 + 1];
      (afStack_20 + (uint)bVar4 * -2 + (uint)bVar4 * -2 + 5)[(uint)bVar4 * -2 + 1] =
           (afStack_20 + (uint)bVar4 * -2 + (uint)bVar4 * -2 + 1)[(uint)bVar4 * -2 + 1];
    }
    else {
      pfVar2 = (float *)((int)pTVar1->transform + (uint)bVar4 * -8 + 0x20);
      afStack_20[3] = pTVar1->transform->position_x;
      pfVar3 = pfVar2 + (uint)bVar4 * -2 + 1;
      afStack_20[(uint)bVar4 * -2 + 4] = *pfVar2;
      afStack_20[(uint)bVar4 * -2 + (uint)bVar4 * -2 + 5] = *pfVar3;
      (afStack_20 + (uint)bVar4 * -2 + (uint)bVar4 * -2 + 5)[(uint)bVar4 * -2 + 1] =
           pfVar3[(uint)bVar4 * -2 + 1];
    }
    *x = afStack_20[3];
    *(undefined4 *)y = local_10;
    *(undefined4 *)z = local_c;
  }
  return;
}


// --- GetGameObjectTLFTransformedPositionZByHandle  @00646b4c  body=181  c=0/6 ---
//   callees: FUN_004a4814, FUN_004ca134, FUN_004ca428, FUN_00553104, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GetGameObjectTLFTransformedPositionZByHandle(gohandle: Integer; var x, y,
   z: Float) */

void __stdcall GetGameObjectTLFTransformedPositionZByHandle(int gohandle,float *x,float y,float z)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  byte bVar2;
  float afStack_1800 [1508];
  undefined1 local_64 [64];
  float local_24;
  float afStack_20 [4];
  undefined4 local_10;
  undefined4 local_c;
  
  bVar2 = 0;
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    *x = 0.0;
    *(undefined4 *)y = 0;
    *(undefined4 *)z = 0;
  }
  else {
    if (*(char *)(*(int *)(*(int *)&pTVar1->field_0xa4 + 0xa0) + 0xec) == '\x03') {
      FUN_00553104(*(undefined4 *)(*(int *)&pTVar1->field_0xa4 + 0xa0),
                   *(undefined4 *)(*(int *)&pTVar1->field_0xa4 + 0xb4),afStack_20 + 3);
      FUN_004ca134(pTVar1,local_64);
      FUN_004a4814(afStack_20 + 3,local_64,&local_24);
      afStack_20[3] = local_24;
      afStack_20[(uint)bVar2 * -2 + 4] = afStack_20[(uint)bVar2 * -2];
      afStack_20[(uint)bVar2 * -2 + (uint)bVar2 * -2 + 5] =
           afStack_20[(uint)bVar2 * -2 + (uint)bVar2 * -2 + 1];
      (afStack_20 + (uint)bVar2 * -2 + (uint)bVar2 * -2 + 5)[(uint)bVar2 * -2 + 1] =
           (afStack_20 + (uint)bVar2 * -2 + (uint)bVar2 * -2 + 1)[(uint)bVar2 * -2 + 1];
    }
    else {
      FUN_004ca428(pTVar1,afStack_20 + 3);
    }
    *x = afStack_20[3];
    *(undefined4 *)y = local_10;
    *(undefined4 *)z = local_c;
  }
  return;
}


// --- GetGameObjectTagFloatByHandle  @006576f4  body=38  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectTagFloatByHandle(const gohnd: Integer): Float */

float __stdcall GetGameObjectTagFloatByHandle(int gohnd)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohnd);
  fVar2 = 0.0;
  if (pTVar1 != (TGameObject *)0x0) {
    fVar2 = *(float *)&pTVar1->field_0x9c;
  }
  return fVar2;
}


// --- GetGameObjectTagPathDataThread  @00653f24  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectTagPathDataThread(const gohandle: Integer): Integer */

int __stdcall GetGameObjectTagPathDataThread(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)&pTVar1->field_0x1a4;
  }
  return iVar2;
}


// --- GetGameObjectTileInPositionByHandle  @0064edc4  body=44  c=0/3 ---
//   callees: FUN_007ce6a4, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectTileInPositionByHandle(gohandle: Integer): Integer */

int __stdcall GetGameObjectTileInPositionByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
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


// --- GetGameObjectTransformedVirtualDirectionXByHandle  @0064c7a8  body=59  c=0/3 ---
//   callees: FUN_007cc45c, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectTransformedVirtualDirectionXByHandle(gohandle: Integer): Float
    */

float __stdcall GetGameObjectTransformedVirtualDirectionXByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  float local_14 [4];
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    local_14[0] = 0.0;
  }
  else {
    FUN_007cc45c(pTVar1,local_14);
  }
  return local_14[0];
}


// --- GetGameObjectTransformedVirtualDirectionYByHandle  @0064c7e4  body=59  c=0/3 ---
//   callees: FUN_007cc45c, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectTransformedVirtualDirectionYByHandle(gohandle: Integer): Float
    */

float __stdcall GetGameObjectTransformedVirtualDirectionYByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  undefined1 local_14 [4];
  float local_10;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    local_10 = 0.0;
  }
  else {
    FUN_007cc45c(pTVar1,local_14);
  }
  return local_10;
}


// --- GetGameObjectTransformedVirtualDirectionZByHandle  @0064c820  body=59  c=0/3 ---
//   callees: FUN_007cc45c, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectTransformedVirtualDirectionZByHandle(gohandle: Integer): Float
    */

float __stdcall GetGameObjectTransformedVirtualDirectionZByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  undefined1 local_14 [8];
  float local_c;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    local_c = 0.0;
  }
  else {
    FUN_007cc45c(pTVar1,local_14);
  }
  return local_c;
}


// --- GetGameObjectTransformedVirtualUpXByHandle  @0064c85c  body=59  c=0/3 ---
//   callees: FUN_007cc340, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectTransformedVirtualUpXByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectTransformedVirtualUpXByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  float local_14 [4];
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    local_14[0] = 0.0;
  }
  else {
    FUN_007cc340(pTVar1,local_14);
  }
  return local_14[0];
}


// --- GetGameObjectTransformedVirtualUpYByHandle  @0064c898  body=59  c=0/3 ---
//   callees: FUN_007cc340, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectTransformedVirtualUpYByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectTransformedVirtualUpYByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  undefined1 local_14 [4];
  float local_10;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    local_10 = 0.0;
  }
  else {
    FUN_007cc340(pTVar1,local_14);
  }
  return local_10;
}


// --- GetGameObjectTransformedVirtualUpZByHandle  @0064c8d4  body=59  c=0/3 ---
//   callees: FUN_007cc340, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectTransformedVirtualUpZByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectTransformedVirtualUpZByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  undefined1 local_14 [8];
  float local_c;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    local_c = 0.0;
  }
  else {
    FUN_007cc340(pTVar1,local_14);
  }
  return local_c;
}


// --- GetGameObjectTurnAngleByHandle  @00647574  body=45  c=0/3 ---
//   callees: FUN_004cb5f4, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectTurnAngleByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectTurnAngleByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = (float)FUN_004cb5f4();
  }
  return fVar2;
}


// --- GetGameObjectUncollideDeltaByHandle  @006526b4  body=73  c=0/3 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_IsClass


/* DWS-native: function GetGameObjectUncollideDeltaByHandle(const gohnd: Integer): Float */

float __stdcall GetGameObjectUncollideDeltaByHandle(int gohnd)

{
  bool bVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if ((pTVar2 != (TGameObject *)0x0) &&
     (bVar1 = _System_IsClass(pTVar2->collision_data,&DAT_0081eca4), bVar1)) {
    return *(float *)(pTVar2->collision_data + 0x50);
  }
  return 0.0;
}


// --- GetGameObjectUncollidedStateNameByHandle  @0064d47c  body=51  c=0/4 ---
//   callees: FUN_007ce4b0, GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrClr


/* DWS-native: function GetGameObjectUncollidedStateNameByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectUncollidedStateNameByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  char *pcVar2;
  int in_stack_00000008;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,in_stack_00000008);
  if (pTVar1 == (TGameObject *)0x0) {
    pcVar2 = _System_LStrClr((char **)gohandle);
  }
  else {
    pcVar2 = (char *)FUN_007ce4b0(pTVar1,gohandle);
  }
  return pcVar2;
}


// --- GetGameObjectUniqueIdByHandle  @0064eed0  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectUniqueIdByHandle(gohandle: Integer): Integer */

int __stdcall GetGameObjectUniqueIdByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = pTVar1->unique_id;
  }
  return iVar2;
}


// --- GetGameObjectValueByHandle  @0064ac3c  body=68  c=0/6 ---
//   callees: FUN_00863fb4, GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrClr, _TGameObject_GetSyncContext, _TGameObject_IsSyncContextValid


/* DWS-native: function GetGameObjectValueByHandle(gohandle: Integer; const key: String): String */

char * __stdcall GetGameObjectValueByHandle(int gohandle,char *key)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  char *pcVar2;
  undefined4 uVar3;
  undefined4 in_stack_0000000c;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,(int)key);
  pcVar2 = _System_LStrClr((char **)gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    pcVar2 = (char *)_TGameObject_IsSyncContextValid(pTVar1);
    if ((char)pcVar2 != '\0') {
      uVar3 = _TGameObject_GetSyncContext(pTVar1);
      pcVar2 = (char *)FUN_00863fb4(uVar3,in_stack_0000000c,gohandle);
    }
  }
  return pcVar2;
}


// --- GetGameObjectValueIndByHandle  @0064cef8  body=59  c=0/5 ---
//   callees: FUN_00864210, GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrClr, _TGameObject_GetSyncContext


/* DWS-native: function GetGameObjectValueIndByHandle(gohandle: Integer; index: Integer): String */

char * __stdcall GetGameObjectValueIndByHandle(int gohandle,int index)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  undefined4 uVar2;
  char *pcVar3;
  undefined4 in_stack_0000000c;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,index);
  if (pTVar1 == (TGameObject *)0x0) {
    pcVar3 = _System_LStrClr((char **)gohandle);
  }
  else {
    uVar2 = _TGameObject_GetSyncContext(pTVar1);
    pcVar3 = (char *)FUN_00864210(uVar2,in_stack_0000000c,gohandle);
  }
  return pcVar3;
}


// --- GetGameObjectValueIndExistedByHandle  @00652ff8  body=47  c=0/4 ---
//   callees: FUN_00864524, GetDMScriptRoot, ValidateGameObjectHandle, _TGameObject_GetSyncContext


/* DWS-native: function GetGameObjectValueIndExistedByHandle(const gohandle: Integer; index:
   Integer): Boolean */

bool __stdcall GetGameObjectValueIndExistedByHandle(int gohandle,int index)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  undefined4 uVar3;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar2 == (TGameObject *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar3 = _TGameObject_GetSyncContext(pTVar2);
    uVar1 = FUN_00864524(uVar3,index);
  }
  return (bool)uVar1;
}


// --- GetGameObjectVarsCountByHandle  @0064d570  body=44  c=0/4 ---
//   callees: FUN_008644ac, GetDMScriptRoot, ValidateGameObjectHandle, _TGameObject_GetSyncContext


/* DWS-native: function GetGameObjectVarsCountByHandle(gohandle: Integer): Integer */

int __stdcall GetGameObjectVarsCountByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    iVar2 = 0;
  }
  else {
    _TGameObject_GetSyncContext(pTVar1);
    iVar2 = FUN_008644ac();
  }
  return iVar2;
}


// --- GetGameObjectVectorTransformByHandle  @00646d5c  body=120  c=0/5 ---
//   callees: FUN_004a4910, FUN_004cc268, GetDMScriptRoot, ValidateGameObjectHandle, _Vector_Init3Reversed_Alt


/* DWS-native: procedure GetGameObjectVectorTransformByHandle(gohnd: Integer; var x, y, z: Float) */

void __stdcall GetGameObjectVectorTransformByHandle(int gohnd,float *x,float y,float z)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  undefined1 local_5c [64];
  float local_1c;
  undefined4 local_18;
  undefined4 local_14;
  undefined1 local_10 [12];
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (pTVar1 != (TGameObject *)0x0) {
    _Vector_Init3Reversed_Alt(local_10);
    FUN_004cc268(pTVar1,local_5c);
    FUN_004a4910(local_10,local_5c,&local_1c);
    *x = local_1c;
    *(undefined4 *)y = local_18;
    *(undefined4 *)z = local_14;
  }
  return;
}


// --- GetGameObjectVirtualUpXByHandle  @00647d10  body=45  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectVirtualUpXByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectVirtualUpXByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = *(float *)&pTVar1->field_0xdc;
  }
  return fVar2;
}


// --- GetGameObjectVirtualUpYByHandle  @00647d40  body=45  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectVirtualUpYByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectVirtualUpYByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = *(float *)&pTVar1->field_0xe0;
  }
  return fVar2;
}


// --- GetGameObjectVirtualUpZByHandle  @00647d70  body=45  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectVirtualUpZByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectVirtualUpZByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = *(float *)&pTVar1->field_0xe4;
  }
  return fVar2;
}


// --- GetGameObjectVisibleByHandle  @0064d718  body=31  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectVisibleByHandle(gohandle: Integer): Boolean */

bool __stdcall GetGameObjectVisibleByHandle(int gohandle)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar2 == (TGameObject *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = (undefined1)pTVar2->visible_byte;
  }
  return (bool)uVar1;
}


// --- GetGameObjectWallHandleByHandle  @00655b5c  body=124  c=0/6 ---
//   callees: FUN_00747558, FUN_007481e0, GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrClr, _TGameObject_GetCustomName


/* DWS-native: function GetGameObjectWallHandleByHandle(const wallhandle: Integer): Integer */

int __stdcall GetGameObjectWallHandleByHandle(int wallhandle)

{
  DMScriptRoot *pDVar1;
  TGameObject *pTVar2;
  undefined4 uVar3;
  char *pcVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *puStack_10;
  char *local_8;
  
  puStack_10 = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_14 = &LAB_00655bd8;
  uStack_18 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_18;
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)pDVar1,wallhandle);
  if (pTVar2 != (TGameObject *)0x0) {
    _TGameObject_GetCustomName(pTVar2,&local_8);
    pcVar4 = local_8;
    pDVar1 = GetDMScriptRoot();
    uVar3 = FUN_00747558(*(undefined4 *)&pDVar1->submanager->field_0x168,pcVar4);
    pDVar1 = GetDMScriptRoot();
    FUN_007481e0(*(undefined4 *)&pDVar1->submanager->field_0x168,uVar3);
  }
  *in_FS_OFFSET = uStack_18;
  puStack_10 = &LAB_00655bdf;
  puStack_14 = (undefined1 *)0x655bd7;
  pcVar4 = _System_LStrClr(&local_8);
  return (int)pcVar4;
}


// --- GetGameObjectWantWallCellHandleByHandle  @00655b00  body=40  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectWantWallCellHandleByHandle(const gohandle: Integer): Integer */

int __stdcall GetGameObjectWantWallCellHandleByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(*(int *)&pTVar1->field_0xcc + 0x160);
  }
  return iVar2;
}


// --- GetGameObjectWantWallHandleByHandle  @00655b28  body=51  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectWantWallHandleByHandle(const gohandle: Integer): Integer */

int __stdcall GetGameObjectWantWallHandleByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(*(int *)&pTVar1->field_0xcc + 0x160);
    if (iVar2 == 0) {
      iVar2 = 0;
    }
    else {
      iVar2 = *(int *)(iVar2 + 0x1c);
    }
  }
  return iVar2;
}


// --- IsGameObjectByHandle  @0060ddec  body=25  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function IsGameObjectByHandle(gohandle: Integer): Boolean */

bool __stdcall IsGameObjectByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  return pTVar1 != (TGameObject *)0x0;
}


// --- IsGameObjectWithTLF  @006514b0  body=67  c=0/4 ---
//   callees: FUN_004f8010, FUN_007c76a8, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function IsGameObjectWithTLF(const gohandle: Integer): Boolean */

bool __stdcall IsGameObjectWithTLF(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (((pTVar1 != (TGameObject *)0x0) && (iVar2 = FUN_007c76a8(), *(char *)(iVar2 + 0xec) == '\x03')
      ) && (iVar2 = FUN_004f8010(*(undefined4 *)(iVar2 + 0x144)), 0 < iVar2)) {
    return true;
  }
  return false;
}


// --- ResetGameObjectPrevStatesTagByHandle  @0064f170  body=32  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure ResetGameObjectPrevStatesTagByHandle(gohandle: Integer) */

void __stdcall ResetGameObjectPrevStatesTagByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    *(undefined4 *)&pTVar1->field_0x18c = 0;
  }
  return;
}


// --- SetGameObjectAbsolutePositionByHandle  @00656eb0  body=73  c=0/5 ---
//   callees: FUN_004ca428, FUN_004ca444, GetDMScriptRoot, ValidateGameObjectHandle, _Vector_Init4Reversed


/* DWS-native: procedure SetGameObjectAbsolutePositionByHandle(const gohnd: Integer; const x, y, z:
   Float) */

void __stdcall SetGameObjectAbsolutePositionByHandle(int gohnd,float x,float y,float z)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  undefined4 extraout_ECX;
  undefined1 local_24 [16];
  undefined1 local_14 [16];
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_004ca428(pTVar1,local_24,extraout_ECX,z,y,x);
    _Vector_Init4Reversed(local_14);
    FUN_004ca444(pTVar1,local_14);
  }
  return;
}


// --- SetGameObjectActorIndexByHandle  @006502e0  body=32  c=0/3 ---
//   callees: FUN_007c74ac, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectActorIndexByHandle(gohandle: Integer; aindex: Integer) */

void __stdcall SetGameObjectActorIndexByHandle(int gohandle,int aindex)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_007c74ac(pTVar1,aindex);
  }
  return;
}


// --- SetGameObjectActorNameByHandle  @00645ca0  body=32  c=0/3 ---
//   callees: FUN_007c7470, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectActorNameByHandle(gohandle: Integer; const actorname: String)
    */

void __stdcall SetGameObjectActorNameByHandle(int gohandle,char *actorname)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_007c7470(pTVar1,actorname);
  }
  return;
}


// --- SetGameObjectAlignmentToFlagmanByHandle  @006511e0  body=39  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectAlignmentToFlagmanByHandle(gohandle: Integer; aenabled:
   Boolean) */

void __stdcall SetGameObjectAlignmentToFlagmanByHandle(int gohandle,bool aenabled)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    *(bool *)(*(int *)&pTVar1->field_0xcc + 0x114) = aenabled;
  }
  return;
}


// --- SetGameObjectArrowByHandle  @00649bc4  body=190  c=0/3 ---
//   callees: FUN_00890d00, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectArrowByHandle(gohandle: Integer; startpositionx: Float;
   startpositiony: Float; startpositionz: Float; dirx: Float; diry: Float; dirz: Float; angle:
   Float; speed: Float; time: Float) */

void __stdcall
SetGameObjectArrowByHandle
          (int gohandle,float startpositionx,float startpositiony,float startpositionz,float dirx,
          float diry,float dirz,float angle,float speed,float time)

{
  int iVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  float local_10;
  float local_c;
  float local_8;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar2 != (TGameObject *)0x0) {
    local_10 = startpositionx;
    local_c = startpositiony;
    local_8 = startpositionz;
    iVar1 = *(int *)&pTVar2->field_0xcc;
    *(float *)(iVar1 + 0xa0) = startpositionx;
    *(float *)(iVar1 + 0xa4) = startpositiony;
    *(float *)(iVar1 + 0xa8) = startpositionz;
    FUN_00890d00(pTVar2->transform,&local_10);
    (*(code *)pTVar2->vtable->AfterPositionChanged)(pTVar2,pTVar2->transform);
    iVar1 = *(int *)&pTVar2->field_0xcc;
    *(float *)(iVar1 + 0xb8) = dirx;
    *(float *)(iVar1 + 0xbc) = diry;
    *(float *)(iVar1 + 0xc0) = dirz;
    *(float *)(iVar1 + 0xc4) = angle;
    *(float *)(iVar1 + 200) = speed;
    *(float *)(iVar1 + 0xd4) = time;
  }
  return;
}


// --- SetGameObjectArrowSpeedFactorByHandle  @0064c388  body=39  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectArrowSpeedFactorByHandle(gohandle: Integer; speedfactor:
   Float) */

void __stdcall SetGameObjectArrowSpeedFactorByHandle(int gohandle,float speedfactor)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    *(float *)(*(int *)&pTVar1->field_0xcc + 0xcc) = speedfactor;
  }
  return;
}


// --- SetGameObjectArrowTargetCoordsAngleByHandle  @0064a448  body=289  c=0/6 ---
//   callees: FUN_004a328c, FUN_008474b8, FUN_00890d00, GetDMScriptRoot, ValidateGameObjectHandle, _Vector_Subtract3


/* DWS-native: procedure SetGameObjectArrowTargetCoordsAngleByHandle(gohandle: Integer;
   startpositionx: Float; startpositiony: Float; startpositionz: Float; targetcoordx: Float;
   targetcoordy: Float; targetcoordz: Float; angle: Float; time: Float) */

void __stdcall
SetGameObjectArrowTargetCoordsAngleByHandle
          (int gohandle,float startpositionx,float startpositiony,float startpositionz,
          float targetcoordx,float targetcoordy,float targetcoordz,float angle,float time)

{
  int iVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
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
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar2 != (TGameObject *)0x0) {
    local_10 = startpositionx;
    local_c = startpositiony;
    local_8 = startpositionz;
    local_1c = targetcoordx;
    local_18 = targetcoordy;
    local_14 = targetcoordz;
    iVar1 = *(int *)&pTVar2->field_0xcc;
    *(float *)(iVar1 + 0xac) = targetcoordx;
    *(float *)(iVar1 + 0xb0) = targetcoordy;
    *(float *)(iVar1 + 0xb4) = targetcoordz;
    *(float *)(iVar1 + 0xa0) = startpositionx;
    *(float *)(iVar1 + 0xa4) = startpositiony;
    *(float *)(iVar1 + 0xa8) = startpositionz;
    FUN_00890d00(pTVar2->transform,&local_10);
    (*(code *)pTVar2->vtable->AfterPositionChanged)(pTVar2,pTVar2->transform);
    _Vector_Subtract3(&local_1c,&local_10,&local_28);
    local_24 = 0;
    FUN_004a328c(&local_28);
    iVar1 = *(int *)&pTVar2->field_0xcc;
    *(undefined4 *)(iVar1 + 0xb8) = local_28;
    *(undefined4 *)(iVar1 + 0xbc) = local_24;
    *(undefined4 *)(iVar1 + 0xc0) = local_20;
    *(float *)(iVar1 + 0xc4) = angle;
    FUN_008474b8(&local_10,&local_1c);
    iVar1 = *(int *)&pTVar2->field_0xcc;
    *(float *)(iVar1 + 200) = (float)in_ST0;
    *(float *)(iVar1 + 0xcc) = 7.0 / *(float *)(*(int *)&pTVar2->field_0xcc + 200);
    *(float *)(iVar1 + 0xd4) = time;
  }
  return;
}


// --- SetGameObjectArrowTargetCoordsAngleExByHandle  @0064a570  body=286  c=0/6 ---
//   callees: FUN_004a328c, FUN_008474b8, FUN_00890d00, GetDMScriptRoot, ValidateGameObjectHandle, _Vector_Subtract3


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
  DMScriptRoot *root;
  TGameObject *pTVar2;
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
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar2 != (TGameObject *)0x0) {
    local_10 = startpositionx;
    local_c = startpositiony;
    local_8 = startpositionz;
    local_1c = targetcoordx;
    local_18 = targetcoordy;
    local_14 = targetcoordz;
    iVar1 = *(int *)&pTVar2->field_0xcc;
    *(float *)(iVar1 + 0xac) = targetcoordx;
    *(float *)(iVar1 + 0xb0) = targetcoordy;
    *(float *)(iVar1 + 0xb4) = targetcoordz;
    *(float *)(iVar1 + 0xa0) = startpositionx;
    *(float *)(iVar1 + 0xa4) = startpositiony;
    *(float *)(iVar1 + 0xa8) = startpositionz;
    FUN_00890d00(pTVar2->transform,&local_10);
    (*(code *)pTVar2->vtable->AfterPositionChanged)(pTVar2,pTVar2->transform);
    _Vector_Subtract3(&local_1c,&local_10,&local_28);
    local_24 = 0;
    FUN_004a328c(&local_28);
    iVar1 = *(int *)&pTVar2->field_0xcc;
    *(undefined4 *)(iVar1 + 0xb8) = local_28;
    *(undefined4 *)(iVar1 + 0xbc) = local_24;
    *(undefined4 *)(iVar1 + 0xc0) = local_20;
    *(float *)(iVar1 + 0xc4) = angle;
    FUN_008474b8(&local_10,&local_1c);
    iVar1 = *(int *)&pTVar2->field_0xcc;
    *(float *)(iVar1 + 200) = (float)in_ST0;
    *(float *)(iVar1 + 0xcc) = visiblespeed / *(float *)(*(int *)&pTVar2->field_0xcc + 200);
    *(float *)(iVar1 + 0xd4) = time;
  }
  return;
}


// --- SetGameObjectArrowTargetCoordsByHandle  @0064a214  body=264  c=0/6 ---
//   callees: FUN_004a328c, FUN_00847314, FUN_00890d00, GetDMScriptRoot, ValidateGameObjectHandle, _Vector_Subtract3


/* DWS-native: procedure SetGameObjectArrowTargetCoordsByHandle(gohandle: Integer; startpositionx:
   Float; startpositiony: Float; startpositionz: Float; targetcoordx: Float; targetcoordy: Float;
   targetcoordz: Float; speed: Float; time: Float) */

void __stdcall
SetGameObjectArrowTargetCoordsByHandle
          (int gohandle,float startpositionx,float startpositiony,float startpositionz,
          float targetcoordx,float targetcoordy,float targetcoordz,float speed,float time)

{
  int iVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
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
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar2 != (TGameObject *)0x0) {
    local_10 = startpositionx;
    local_c = startpositiony;
    local_8 = startpositionz;
    local_1c = targetcoordx;
    local_18 = targetcoordy;
    local_14 = targetcoordz;
    iVar1 = *(int *)&pTVar2->field_0xcc;
    *(float *)(iVar1 + 0xac) = targetcoordx;
    *(float *)(iVar1 + 0xb0) = targetcoordy;
    *(float *)(iVar1 + 0xb4) = targetcoordz;
    *(float *)(iVar1 + 0xa0) = startpositionx;
    *(float *)(iVar1 + 0xa4) = startpositiony;
    *(float *)(iVar1 + 0xa8) = startpositionz;
    FUN_00890d00(pTVar2->transform,&local_10);
    (*(code *)pTVar2->vtable->AfterPositionChanged)(pTVar2,pTVar2->transform);
    _Vector_Subtract3(&local_1c,&local_10,&local_28);
    local_24 = 0;
    FUN_004a328c(&local_28);
    iVar1 = *(int *)&pTVar2->field_0xcc;
    *(undefined4 *)(iVar1 + 0xb8) = local_28;
    *(undefined4 *)(iVar1 + 0xbc) = local_24;
    *(undefined4 *)(iVar1 + 0xc0) = local_20;
    FUN_00847314(&local_10,&local_1c);
    iVar1 = *(int *)&pTVar2->field_0xcc;
    *(float *)(iVar1 + 0xc4) = (float)in_ST0;
    *(float *)(iVar1 + 200) = speed;
    *(float *)(iVar1 + 0xd4) = time;
  }
  return;
}


// --- SetGameObjectArrowTargetEpsilonDistanceByHandle  @0064a8a8  body=39  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectArrowTargetEpsilonDistanceByHandle(gohandle: Integer;
   distance: Float) */

void __stdcall SetGameObjectArrowTargetEpsilonDistanceByHandle(int gohandle,float distance)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    *(float *)(*(int *)&pTVar1->field_0xcc + 0xd8) = distance;
  }
  return;
}


// --- SetGameObjectAutoOffsetByHandle  @0064db68  body=32  c=0/3 ---
//   callees: FUN_007ca724, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectAutoOffsetByHandle(gohandle: Integer; autooffset: Boolean) */

void __stdcall SetGameObjectAutoOffsetByHandle(int gohandle,bool autooffset)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_007ca724(pTVar1,autooffset);
  }
  return;
}


// --- SetGameObjectBoolValueByHandle  @0064ce98  body=46  c=0/4 ---
//   callees: FUN_008641d8, GetDMScriptRoot, ValidateGameObjectHandle, _TGameObject_GetSyncContext


/* DWS-native: procedure SetGameObjectBoolValueByHandle(gohandle: Integer; const key: String; value:
   Boolean) */

void __stdcall SetGameObjectBoolValueByHandle(int gohandle,char *key,bool value)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  undefined4 uVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    uVar2 = _TGameObject_GetSyncContext(pTVar1);
    FUN_008641d8(uVar2,key,value);
  }
  return;
}


// --- SetGameObjectBoolValueIndByHandle  @0064d048  body=46  c=0/4 ---
//   callees: FUN_0086444c, GetDMScriptRoot, ValidateGameObjectHandle, _TGameObject_GetSyncContext


/* DWS-native: procedure SetGameObjectBoolValueIndByHandle(gohandle: Integer; index: Integer; value:
   Boolean) */

void __stdcall SetGameObjectBoolValueIndByHandle(int gohandle,int index,bool value)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  undefined4 uVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    uVar2 = _TGameObject_GetSyncContext(pTVar1);
    FUN_0086444c(uVar2,index,value);
  }
  return;
}


// --- SetGameObjectBoundingDataByHandle  @00652064  body=74  c=0/5 ---
//   callees: FUN_0081fe94, FUN_008202a0, GetDMScriptRoot, ValidateGameObjectHandle, _System_IsClass


/* DWS-native: procedure SetGameObjectBoundingDataByHandle(const gohnd: Integer; val: Integer) */

void __stdcall SetGameObjectBoundingDataByHandle(int gohnd,int val)

{
  bool bVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (pTVar2 != (TGameObject *)0x0) {
    bVar1 = _System_IsClass(pTVar2->collision_data,&DAT_0081eca4);
    if (bVar1) {
      FUN_0081fe94(pTVar2->collision_data,val & 0xff);
      FUN_008202a0(pTVar2->collision_data);
    }
  }
  return;
}


// --- SetGameObjectBoundingModeByHandle  @00651fd8  body=74  c=0/5 ---
//   callees: FUN_0081fe6c, FUN_008202a0, GetDMScriptRoot, ValidateGameObjectHandle, _System_IsClass


/* DWS-native: procedure SetGameObjectBoundingModeByHandle(const gohnd: Integer; val: Integer) */

void __stdcall SetGameObjectBoundingModeByHandle(int gohnd,int val)

{
  bool bVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (pTVar2 != (TGameObject *)0x0) {
    bVar1 = _System_IsClass(pTVar2->collision_data,&DAT_0081eca4);
    if (bVar1) {
      FUN_0081fe6c(pTVar2->collision_data,val & 0xff);
      FUN_008202a0(pTVar2->collision_data);
    }
  }
  return;
}


// --- SetGameObjectBoundingSpaceByHandle  @006520f0  body=74  c=0/5 ---
//   callees: FUN_0081febc, FUN_008202a0, GetDMScriptRoot, ValidateGameObjectHandle, _System_IsClass


/* DWS-native: procedure SetGameObjectBoundingSpaceByHandle(const gohnd: Integer; val: Integer) */

void __stdcall SetGameObjectBoundingSpaceByHandle(int gohnd,int val)

{
  bool bVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (pTVar2 != (TGameObject *)0x0) {
    bVar1 = _System_IsClass(pTVar2->collision_data,&DAT_0081eca4);
    if (bVar1) {
      FUN_0081febc(pTVar2->collision_data,val & 0xff);
      FUN_008202a0(pTVar2->collision_data);
    }
  }
  return;
}


// --- SetGameObjectColIntMaskOptionsByHandle  @0065558c  body=99  c=0/3 ---
//   callees: FUN_007cbd3c, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectColIntMaskOptionsByHandle(const gohandle: Integer; const
   optest, opwrite: Boolean) */

void __stdcall SetGameObjectColIntMaskOptionsByHandle(int gohandle,bool optest,bool opwrite)

{
  int iVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar2 != (TGameObject *)0x0) {
    iVar1 = *(int *)&pTVar2->field_0xd0;
    *(undefined1 *)(iVar1 + 0x26) = 0;
    if (optest) {
      *(byte *)(iVar1 + 0x26) = *(byte *)(*(int *)&pTVar2->field_0xd0 + 0x26) | 1;
    }
    if (opwrite) {
      *(byte *)(*(int *)&pTVar2->field_0xd0 + 0x26) =
           *(byte *)(*(int *)&pTVar2->field_0xd0 + 0x26) | 2;
    }
    FUN_007cbd3c(pTVar2);
  }
  return;
}


// --- SetGameObjectColIntMaskTestPriorityOptionByHandle  @00655648  body=73  c=0/4 ---
//   callees: FUN_007cbd3c, FUN_00895358, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectColIntMaskTestPriorityOptionByHandle(const gohandle: Integer;
   const testpriorityoption: String) */

void __stdcall
SetGameObjectColIntMaskTestPriorityOptionByHandle(int gohandle,char *testpriorityoption)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar2 != (TGameObject *)0x0) {
    uVar1 = FUN_00895358(PTR_PTR_008fbde0,7,testpriorityoption,
                         *(undefined1 *)(*(int *)&pTVar2->field_0xd0 + 0x28));
    *(undefined1 *)(*(int *)&pTVar2->field_0xd0 + 0x28) = uVar1;
    FUN_007cbd3c(pTVar2);
  }
  return;
}


// --- SetGameObjectColIntMaskTestTypeOptionByHandle  @006555fc  body=73  c=0/4 ---
//   callees: FUN_007cbd3c, FUN_00895358, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectColIntMaskTestTypeOptionByHandle(const gohandle: Integer;
   const testtypeoption: String) */

void __stdcall SetGameObjectColIntMaskTestTypeOptionByHandle(int gohandle,char *testtypeoption)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar2 != (TGameObject *)0x0) {
    uVar1 = FUN_00895358(PTR_PTR_008fca54,3,testtypeoption,
                         *(undefined1 *)(*(int *)&pTVar2->field_0xd0 + 0x27));
    *(undefined1 *)(*(int *)&pTVar2->field_0xd0 + 0x27) = uVar1;
    FUN_007cbd3c(pTVar2);
  }
  return;
}


// --- SetGameObjectCollidedStateNameByHandle  @0064d400  body=32  c=0/3 ---
//   callees: FUN_007ce44c, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectCollidedStateNameByHandle(gohandle: Integer; const statename:
   String) */

void __stdcall SetGameObjectCollidedStateNameByHandle(int gohandle,char *statename)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_007ce44c(pTVar1,statename);
  }
  return;
}


// --- SetGameObjectCollidedTagByHandle  @0064edf0  body=33  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectCollidedTagByHandle(gohandle: Integer; tag: Integer) */

void __stdcall SetGameObjectCollidedTagByHandle(int gohandle,int tag)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    *(int *)&pTVar1->field_0x170 = tag;
  }
  return;
}


// --- SetGameObjectCurrentFrameBlendByHandle  @00656028  body=75  c=0/4 ---
//   callees: FUN_007c76a8, FUN_007c775c, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectCurrentFrameBlendByHandle(const gohandle, currentframeblend:
   Integer) */

void __stdcall SetGameObjectCurrentFrameBlendByHandle(int gohandle,int currentframeblend)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_007c775c(pTVar1,currentframeblend);
    iVar2 = FUN_007c76a8(pTVar1);
    if (*(int *)(iVar2 + 0x98) == *(int *)&pTVar1->field_0xa4) {
      iVar2 = FUN_007c76a8(pTVar1);
      *(int *)(iVar2 + 0x124) = currentframeblend;
    }
  }
  return;
}


// --- SetGameObjectCurrentFrameByHandle  @00645d70  body=75  c=0/4 ---
//   callees: FUN_007c76a8, FUN_007c773c, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectCurrentFrameByHandle(gohandle: Integer; currentframe: Integer)
    */

void __stdcall SetGameObjectCurrentFrameByHandle(int gohandle,int currentframe)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_007c773c(pTVar1,currentframe);
    iVar2 = FUN_007c76a8(pTVar1);
    if (*(int *)(iVar2 + 0x98) == *(int *)&pTVar1->field_0xa4) {
      iVar2 = FUN_007c76a8(pTVar1);
      *(int *)(iVar2 + 0xf0) = currentframe;
    }
  }
  return;
}


// --- SetGameObjectCurrentFrameDeltaByHandle  @00656260  body=80  c=0/3 ---
//   callees: FUN_007c76a8, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectCurrentFrameDeltaByHandle(const gohandle: Integer; const
   delta: Float) */

void __stdcall SetGameObjectCurrentFrameDeltaByHandle(int gohandle,float delta)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    *(float *)(*(int *)&pTVar1->field_0xa4 + 0xb8) = delta;
    iVar2 = FUN_007c76a8(pTVar1);
    if (*(int *)(iVar2 + 0x98) == *(int *)&pTVar1->field_0xa4) {
      iVar2 = FUN_007c76a8(pTVar1);
      *(float *)(iVar2 + 0xf4) = delta;
    }
  }
  return;
}


// --- SetGameObjectCustomBoundingAABBByHandle  @006521d0  body=115  c=0/5 ---
//   callees: FUN_0081fee4, FUN_008202a0, GetDMScriptRoot, ValidateGameObjectHandle, _System_IsClass


/* DWS-native: procedure SetGameObjectCustomBoundingAABBByHandle(const gohnd: Integer; const minx,
   miny, minz, maxx, maxy, maxz: Float) */

void __stdcall
SetGameObjectCustomBoundingAABBByHandle
          (int gohnd,float minx,float miny,float minz,float maxx,float maxy,float maxz)

{
  bool bVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  float local_1c;
  float local_18;
  float local_14;
  float local_10;
  float local_c;
  float local_8;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (pTVar2 != (TGameObject *)0x0) {
    bVar1 = _System_IsClass(pTVar2->collision_data,&DAT_0081eca4);
    if (bVar1) {
      local_1c = minx;
      local_18 = miny;
      local_14 = minz;
      local_10 = maxx;
      local_c = maxy;
      local_8 = maxz;
      FUN_0081fee4(pTVar2->collision_data,&local_1c);
      FUN_008202a0(pTVar2->collision_data);
    }
  }
  return;
}


// --- SetGameObjectCustomBoundingSphereByHandle  @00652468  body=74  c=0/5 ---
//   callees: FUN_0081ff38, FUN_008202a0, GetDMScriptRoot, ValidateGameObjectHandle, _System_IsClass


/* DWS-native: procedure SetGameObjectCustomBoundingSphereByHandle(const gohnd: Integer; val: Float)
    */

void __stdcall SetGameObjectCustomBoundingSphereByHandle(int gohnd,float val)

{
  bool bVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (pTVar2 != (TGameObject *)0x0) {
    bVar1 = _System_IsClass(pTVar2->collision_data,&DAT_0081eca4);
    if (bVar1) {
      FUN_0081ff38(pTVar2->collision_data);
      FUN_008202a0(pTVar2->collision_data);
    }
  }
  return;
}


// --- SetGameObjectCustomNameByHandle  @006484dc  body=32  c=0/3 ---
//   callees: FUN_007c7d84, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectCustomNameByHandle(gohandle: Integer; const sname: String) */

void __stdcall SetGameObjectCustomNameByHandle(int gohandle,char *sname)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_007c7d84(pTVar1,sname);
  }
  return;
}


// --- SetGameObjectDecalHandleByHandle  @00656d64  body=119  c=0/5 ---
//   callees: FUN_00710220, FUN_0080c7d0, GetDMScriptRoot, ValidateGameObjectHandle, _System_IsClass


/* DWS-native: procedure SetGameObjectDecalHandleByHandle(const gohnd, dechnd: Integer) */

void __stdcall SetGameObjectDecalHandleByHandle(int gohnd,int dechnd)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  TGameObject *pTVar3;
  undefined4 uVar4;
  
  pDVar2 = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle((undefined *)pDVar2,gohnd);
  if (pTVar3 != (TGameObject *)0x0) {
    if (*(int *)&pTVar3->field_0xd8 != 0) {
      pDVar2 = GetDMScriptRoot();
      uVar4 = FUN_00710220(pDVar2->submanager);
      FUN_0080c7d0(uVar4,*(undefined4 *)&pTVar3->field_0xd8);
      *(undefined4 *)&pTVar3->field_0xd8 = 0;
    }
    if (dechnd != 0) {
      bVar1 = _System_IsClass((undefined *)dechnd,(undefined *)&PTR_FUN_00809788);
      if (bVar1) {
        *(int *)&pTVar3->field_0xd8 = dechnd;
        *(TGameObject **)(dechnd + 0xc) = pTVar3;
        (*(code *)pTVar3->vtable->AfterPositionChanged)(pTVar3,pTVar3->transform);
      }
    }
  }
  return;
}


// --- SetGameObjectDeferredFrameBlendByHandle  @00656534  body=39  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectDeferredFrameBlendByHandle(const gohandle: Integer; const def:
   Boolean) */

void __stdcall SetGameObjectDeferredFrameBlendByHandle(int gohandle,bool def)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    *(bool *)(*(int *)&pTVar1->field_0xa4 + 0x128) = def;
  }
  return;
}


// --- SetGameObjectDeferredFramesByHandle  @006565b8  body=57  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectDeferredFramesByHandle(const gohandle: Integer; const
   defcurrentframe, defstartframe, defendframe: Integer) */

void __stdcall
SetGameObjectDeferredFramesByHandle
          (int gohandle,int defcurrentframe,int defstartframe,int defendframe)

{
  int iVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar2 != (TGameObject *)0x0) {
    iVar1 = *(int *)&pTVar2->field_0xa4;
    *(int *)(iVar1 + 300) = defcurrentframe;
    *(int *)(iVar1 + 0x130) = defstartframe;
    *(int *)(iVar1 + 0x134) = defendframe;
  }
  return;
}


// --- SetGameObjectEndFrameBlendByHandle  @006561b4  body=80  c=0/3 ---
//   callees: FUN_007c76a8, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectEndFrameBlendByHandle(const gohandle, endframeblend: Integer)
    */

void __stdcall SetGameObjectEndFrameBlendByHandle(int gohandle,int endframeblend)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    *(int *)(*(int *)&pTVar1->field_0xa4 + 0xcc) = endframeblend;
    iVar2 = FUN_007c76a8(pTVar1);
    if (*(int *)(iVar2 + 0x98) == *(int *)&pTVar1->field_0xa4) {
      iVar2 = FUN_007c76a8(pTVar1);
      *(int *)(iVar2 + 300) = endframeblend;
    }
  }
  return;
}


// --- SetGameObjectEndFrameByHandle  @00655fb8  body=75  c=0/4 ---
//   callees: FUN_007c76a8, FUN_007c771c, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectEndFrameByHandle(const gohandle, endframe: Integer) */

void __stdcall SetGameObjectEndFrameByHandle(int gohandle,int endframe)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_007c771c(pTVar1,endframe);
    iVar2 = FUN_007c76a8(pTVar1);
    if (*(int *)(iVar2 + 0x98) == *(int *)&pTVar1->field_0xa4) {
      iVar2 = FUN_007c76a8(pTVar1);
      *(int *)(iVar2 + 0xe8) = endframe;
    }
  }
  return;
}


// --- SetGameObjectEpsilonAngleByHandle  @00648810  body=36  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectEpsilonAngleByHandle(gohandle: Integer; epsilonangle: Float)
    */

void __stdcall SetGameObjectEpsilonAngleByHandle(int gohandle,float epsilonangle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    *(float *)(*(int *)&pTVar1->field_0xcc + 0x40) = epsilonangle;
  }
  return;
}


// --- SetGameObjectEpsilonDistanceByHandle  @00648758  body=36  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectEpsilonDistanceByHandle(gohandle: Integer; epsilondistance:
   Float) */

void __stdcall SetGameObjectEpsilonDistanceByHandle(int gohandle,float epsilondistance)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    *(float *)(*(int *)&pTVar1->field_0xcc + 0x3c) = epsilondistance;
  }
  return;
}


// --- SetGameObjectExecuteStateCollidedGameObjectsByHandle  @0064e290  body=230  c=0/12 ---
//   callees: FUN_007c3328, FUN_007ca4f8, FUN_007ce3c0, FUN_007ce3cc, FUN_00863e74, GetDMScriptRoot, ValidateGameObjectHandle, _StateMachine_GetStateByName, ... +4 more


/* DWS-native: procedure SetGameObjectExecuteStateCollidedGameObjectsByHandle(gohandle: Integer;
   const state: String) */

void __stdcall SetGameObjectExecuteStateCollidedGameObjectsByHandle(int gohandle,char *state)

{
  char cVar1;
  bool bVar2;
  DMScriptRoot *root;
  TGameObject *pTVar3;
  int iVar4;
  int iVar5;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_2c;
  undefined1 *puStack_28;
  undefined1 *puStack_24;
  char *local_14;
  undefined4 local_10;
  char *local_c;
  undefined4 local_8;
  
  puStack_24 = &stack0xfffffffc;
  local_14 = (char *)0x0;
  local_c = (char *)0x0;
  puStack_28 = &LAB_0064e376;
  uStack_2c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_2c;
  root = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar3 != (TGameObject *)0x0) {
    local_10 = 0xffffffff;
    _System_IntfCopy(&local_c,state);
    iVar4 = FUN_007ce3c0(pTVar3);
    iVar4 = iVar4 + -1;
    if (-1 < iVar4) {
      do {
        iVar5 = FUN_007ce3cc(pTVar3,iVar4);
        cVar1 = _TGameObject_IsSyncContextValid(iVar5);
        if (cVar1 != '\0') {
          cVar1 = FUN_007c3328(iVar5);
          if (cVar1 != '\0') {
            local_8 = *(undefined4 *)(*(int *)(*(int *)(iVar5 + 200) + 0x28) + 0x10);
            FUN_00863e74(local_8,local_10,&local_14);
            bVar2 = _System_LStrEqu(local_14,local_c);
            if (!bVar2) {
              local_10 = _StateMachine_GetStateByName(local_8,local_c);
            }
            *(TGameObject **)(iVar5 + 0xb4) = pTVar3;
            FUN_007ca4f8(iVar5,local_10);
          }
        }
        iVar4 = iVar4 + -1;
      } while (iVar4 != -1);
    }
  }
  *in_FS_OFFSET = uStack_2c;
  puStack_24 = &LAB_0064e37d;
  puStack_28 = (undefined1 *)0x64e36d;
  _System_LStrClr(&local_14);
  puStack_28 = (undefined1 *)0x64e375;
  _System_LStrClr(&local_c);
  return;
}


// --- SetGameObjectFloatValueByHandle  @0064c2b0  body=57  c=0/5 ---
//   callees: FUN_00864040, GetDMScriptRoot, ValidateGameObjectHandle, _TGameObject_GetSyncContext, _TGameObject_IsSyncContextValid


/* DWS-native: procedure SetGameObjectFloatValueByHandle(gohandle: Integer; const key: String;
   value: Float) */

void __stdcall SetGameObjectFloatValueByHandle(int gohandle,char *key,float value)

{
  char cVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  undefined4 uVar3;
  undefined4 extraout_ECX;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar2 != (TGameObject *)0x0) {
    cVar1 = _TGameObject_IsSyncContextValid(pTVar2);
    if (cVar1 != '\0') {
      uVar3 = _TGameObject_GetSyncContext(pTVar2);
      FUN_00864040(uVar3,key,extraout_ECX,value);
    }
  }
  return;
}


// --- SetGameObjectFloatValueIndByHandle  @0064cfe8  body=46  c=0/4 ---
//   callees: FUN_0086429c, GetDMScriptRoot, ValidateGameObjectHandle, _TGameObject_GetSyncContext


/* DWS-native: procedure SetGameObjectFloatValueIndByHandle(gohandle: Integer; index: Integer;
   value: Float) */

void __stdcall SetGameObjectFloatValueIndByHandle(int gohandle,int index,float value)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  undefined4 uVar2;
  undefined4 extraout_ECX;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    uVar2 = _TGameObject_GetSyncContext(pTVar1);
    FUN_0086429c(uVar2,index,extraout_ECX,value);
  }
  return;
}


// --- SetGameObjectFlyByHandle  @00649ad0  body=44  c=0/3 ---
//   callees: FUN_007cfe74, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectFlyByHandle(gohandle: Integer; fly: Boolean) */

void __stdcall SetGameObjectFlyByHandle(int gohandle,bool fly)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    iVar2 = FUN_007cfe74(pTVar1);
    *(bool *)(iVar2 + 0x9c) = fly;
  }
  return;
}


// --- SetGameObjectFrameAnimationSynchronizeOptionByHandle  @00650288  body=51  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectFrameAnimationSynchronizeOptionByHandle(gohandle: Integer;
   option: Integer) */

void __stdcall SetGameObjectFrameAnimationSynchronizeOptionByHandle(int gohandle,int option)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if ((pTVar1 != (TGameObject *)0x0) && (*(int *)(pTVar1->sync_wrapper + 0x3c) != 0)) {
    *(undefined1 *)(*(int *)(pTVar1->sync_wrapper + 0x3c) + 0x11) = (undefined1)option;
  }
  return;
}


// --- SetGameObjectInLoadStateNameByHandle  @00650340  body=87  c=0/5 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAddRef, _System_LStrAsg, _System_LStrClr


/* DWS-native: procedure SetGameObjectInLoadStateNameByHandle(gohandle: Integer; state: String) */

void __stdcall SetGameObjectInLoadStateNameByHandle(int gohandle,char *state)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x65034c;
  _System_LStrAddRef(state);
  puStack_10 = &LAB_00650397;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    _System_LStrAsg((char **)(*(int *)(pTVar1->sync_wrapper + 0x28) + 0x38),state);
  }
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_0065039e;
  puStack_10 = (undefined1 *)0x650396;
  _System_LStrClr(&state);
  return;
}


// --- SetGameObjectIntValueByHandle  @0064c238  body=57  c=0/5 ---
//   callees: FUN_008640f4, GetDMScriptRoot, ValidateGameObjectHandle, _TGameObject_GetSyncContext, _TGameObject_IsSyncContextValid


/* DWS-native: procedure SetGameObjectIntValueByHandle(gohandle: Integer; const key: String; value:
   Integer) */

void __stdcall SetGameObjectIntValueByHandle(int gohandle,char *key,int value)

{
  char cVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  undefined4 uVar3;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar2 != (TGameObject *)0x0) {
    cVar1 = _TGameObject_IsSyncContextValid(pTVar2);
    if (cVar1 != '\0') {
      uVar3 = _TGameObject_GetSyncContext(pTVar2);
      FUN_008640f4(uVar3,key,value);
    }
  }
  return;
}


// --- SetGameObjectIntValueIndByHandle  @0064cf70  body=57  c=0/5 ---
//   callees: FUN_00864350, GetDMScriptRoot, ValidateGameObjectHandle, _TGameObject_GetSyncContext, _TGameObject_IsSyncContextValid


/* DWS-native: procedure SetGameObjectIntValueIndByHandle(gohandle: Integer; index: Integer; value:
   Integer) */

void __stdcall SetGameObjectIntValueIndByHandle(int gohandle,int index,int value)

{
  char cVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  undefined4 uVar3;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar2 != (TGameObject *)0x0) {
    cVar1 = _TGameObject_IsSyncContextValid(pTVar2);
    if (cVar1 != '\0') {
      uVar3 = _TGameObject_GetSyncContext(pTVar2);
      FUN_00864350(uVar3,index,value);
    }
  }
  return;
}


// --- SetGameObjectIntervalFactorByHandle  @00655eac  body=39  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectIntervalFactorByHandle(const gohandle: Integer; const
   intervalfactor: Float) */

void __stdcall SetGameObjectIntervalFactorByHandle(int gohandle,float intervalfactor)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    *(float *)(*(int *)&pTVar1->field_0xa4 + 0xf8) = intervalfactor;
  }
  return;
}


// --- SetGameObjectKeyNameIndByHandle  @0064d0b4  body=46  c=0/4 ---
//   callees: FUN_008644a0, GetDMScriptRoot, ValidateGameObjectHandle, _TGameObject_GetSyncContext


/* DWS-native: procedure SetGameObjectKeyNameIndByHandle(gohandle: Integer; index: Integer; const
   name: String) */

void __stdcall SetGameObjectKeyNameIndByHandle(int gohandle,int index,char *name)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  undefined4 uVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    uVar2 = _TGameObject_GetSyncContext(pTVar1);
    FUN_008644a0(uVar2,index,name);
  }
  return;
}


// --- SetGameObjectLODActorIndexByHandle  @0064e388  body=32  c=0/3 ---
//   callees: FUN_007c75c8, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectLODActorIndexByHandle(gohandle: Integer; index: Integer) */

void __stdcall SetGameObjectLODActorIndexByHandle(int gohandle,int index)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_007c75c8(pTVar1,index);
  }
  return;
}


// --- SetGameObjectLODActorNameByHandle  @0064bad4  body=32  c=0/3 ---
//   callees: FUN_007c74e8, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectLODActorNameByHandle(gohandle: Integer; const lodactorname:
   String) */

void __stdcall SetGameObjectLODActorNameByHandle(int gohandle,char *lodactorname)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_007c74e8(pTVar1,lodactorname);
  }
  return;
}


// --- SetGameObjectMaterialNameByHandle  @00645fb4  body=53  c=0/4 ---
//   callees: FUN_00568c70, FUN_007c7cbc, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectMaterialNameByHandle(gohandle: Integer; const materialname:
   String) */

void __stdcall SetGameObjectMaterialNameByHandle(int gohandle,char *materialname)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    iVar2 = FUN_00568c70(*(undefined4 *)&pTVar1->field_0xa4);
    if (iVar2 != 0) {
      FUN_007c7cbc(pTVar1,materialname);
    }
  }
  return;
}


// --- SetGameObjectMatrixByHandle  @0065362c  body=263  c=0/7 ---
//   callees: FUN_004a3858, FUN_004c9df0, FUN_007cfd08, FUN_007cfda0, FUN_00890c98, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectMatrixByHandle(const gohandle: integer; posx, posy, posz,
   dirx, diry, dirz, upx, upy, upz: Float) */

void __stdcall
SetGameObjectMatrixByHandle
          (int gohandle,float posx,float posy,float posz,float dirx,float diry,float dirz,float upx,
          float upy,float upz)

{
  TTransform *pTVar1;
  int iVar2;
  char cVar3;
  DMScriptRoot *root;
  TGameObject *pTVar4;
  undefined1 local_10 [12];
  
  root = GetDMScriptRoot();
  pTVar4 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar4 == (TGameObject *)0x0) {
    return;
  }
  pTVar1 = pTVar4->transform;
  pTVar1->position_x = posx;
  pTVar1->position_y = posy;
  pTVar1->position_z = posz;
  iVar2 = *(int *)&pTVar4->field_0x48;
  *(float *)(iVar2 + 0x1c) = dirx;
  *(float *)(iVar2 + 0x20) = diry;
  *(float *)(iVar2 + 0x24) = dirz;
  iVar2 = *(int *)&pTVar4->field_0x4c;
  *(float *)(iVar2 + 0x1c) = upx;
  *(float *)(iVar2 + 0x20) = upy;
  *(float *)(iVar2 + 0x24) = upz;
  FUN_007cfd08(pTVar4);
  FUN_00890c98(pTVar4->transform,local_10);
  cVar3 = FUN_004a3858(local_10,PTR_DAT_008fc308);
  if (cVar3 != '\0') {
    FUN_00890c98(*(undefined4 *)&pTVar4->field_0x48,local_10);
    cVar3 = FUN_004a3858(local_10,PTR_DAT_008fc358);
    if (cVar3 != '\0') {
      FUN_00890c98(*(undefined4 *)&pTVar4->field_0x4c,local_10);
      cVar3 = FUN_004a3858(local_10,PTR_DAT_008fc6bc);
      if (cVar3 != '\0') {
        FUN_00890c98(*(undefined4 *)&pTVar4->field_0x50,local_10);
        cVar3 = FUN_004a3858(local_10,PTR_DAT_008fba84);
        if (cVar3 != '\0') {
          FUN_004c9df0(pTVar4,1);
          FUN_007cfda0(pTVar4);
          goto LAB_0065371f;
        }
      }
    }
  }
  FUN_004c9df0(pTVar4,0);
LAB_0065371f:
  (*(code *)pTVar4->vtable->AfterPositionChanged)(pTVar4,*(undefined4 *)&pTVar4->field_0x4c);
  return;
}


// --- SetGameObjectMaxFrameBlendByHandle  @0065609c  body=39  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectMaxFrameBlendByHandle(const gohandle, maxframeblend: Integer)
    */

void __stdcall SetGameObjectMaxFrameBlendByHandle(int gohandle,int maxframeblend)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    *(int *)(*(int *)&pTVar1->field_0xa4 + 0xc0) = maxframeblend;
  }
  return;
}


// --- SetGameObjectMinFrameBlendByHandle  @006560ec  body=39  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectMinFrameBlendByHandle(const gohandle, minframeblend: Integer)
    */

void __stdcall SetGameObjectMinFrameBlendByHandle(int gohandle,int minframeblend)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    *(int *)(*(int *)&pTVar1->field_0xa4 + 0xc4) = minframeblend;
  }
  return;
}


// --- SetGameObjectOffsetYByHandle  @00648b9c  body=39  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectOffsetYByHandle(gohandle: Integer; y: Float) */

void __stdcall SetGameObjectOffsetYByHandle(int gohandle,float y)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    *(float *)(*(int *)(pTVar1->sync_wrapper + 0x4c) + 0x10) = y;
  }
  return;
}


// --- SetGameObjectOrientationByHandle  @00655208  body=62  c=0/3 ---
//   callees: FUN_00890c10, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectOrientationByHandle(gohandle: Integer; up_x: Float; up_y:
   Float; up_z: Float; dir_x: Float; dir_y: Float; dir_z: Float) */

void __stdcall
SetGameObjectOrientationByHandle
          (int gohandle,float up_x,float up_y,float up_z,float dir_x,float dir_y,float dir_z)

{
  int iVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar2 != (TGameObject *)0x0) {
    iVar1 = *(int *)&pTVar2->field_0x4c;
    *(float *)(iVar1 + 0x1c) = up_x;
    *(float *)(iVar1 + 0x20) = up_y;
    *(float *)(iVar1 + 0x24) = up_z;
    FUN_00890c10(*(undefined4 *)&pTVar2->field_0x48,iVar1,up_z,dir_z,dir_y,dir_x);
  }
  return;
}


// --- SetGameObjectOrignIntervalByHandle  @00656234  body=44  c=0/3 ---
//   callees: FUN_007c76a8, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectOrignIntervalByHandle(const gohandle, origninterval: Integer)
    */

void __stdcall SetGameObjectOrignIntervalByHandle(int gohandle,int origninterval)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    iVar2 = FUN_007c76a8(pTVar1);
    *(int *)(iVar2 + 0x100) = origninterval;
  }
  return;
}


// --- SetGameObjectPickedByHandle  @0064ae40  body=201  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectPickedByHandle(gohandle: Integer; picked: Boolean) */

void __stdcall SetGameObjectPickedByHandle(int gohandle,bool picked)

{
  int *piVar1;
  DMScriptRoot *pDVar2;
  TGameObject *pTVar3;
  
  pDVar2 = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle((undefined *)pDVar2,gohandle);
  if (pTVar3 != (TGameObject *)0x0) {
    *(bool *)&pTVar3->picked_byte = picked;
    if (picked) {
      pDVar2 = GetDMScriptRoot();
      if (*(int *)&pDVar2->submanager->field_0x64 != 0) {
        pDVar2 = GetDMScriptRoot();
        piVar1 = *(int **)(*(int *)&pDVar2->submanager->field_0x64 + 0x164);
        (**(code **)(*piVar1 + 4))(piVar1,pTVar3);
      }
      pDVar2 = GetDMScriptRoot();
      if (*(int *)&pDVar2->submanager->field_0x68 != 0) {
        pDVar2 = GetDMScriptRoot();
        piVar1 = *(int **)(*(int *)&pDVar2->submanager->field_0x68 + 0xf0);
        (**(code **)(*piVar1 + 4))(piVar1,pTVar3);
      }
    }
    else {
      pDVar2 = GetDMScriptRoot();
      if (*(int *)&pDVar2->submanager->field_0x64 != 0) {
        pDVar2 = GetDMScriptRoot();
        piVar1 = *(int **)(*(int *)&pDVar2->submanager->field_0x64 + 0x164);
        (**(code **)(*piVar1 + 8))(piVar1,pTVar3);
      }
      pDVar2 = GetDMScriptRoot();
      if (*(int *)&pDVar2->submanager->field_0x68 != 0) {
        pDVar2 = GetDMScriptRoot();
        piVar1 = *(int **)(*(int *)&pDVar2->submanager->field_0x68 + 0xf0);
        (**(code **)(*piVar1 + 8))(piVar1,pTVar3);
      }
    }
  }
  return;
}


// --- SetGameObjectPitchAngleByHandle  @0064747c  body=32  c=0/3 ---
//   callees: FUN_004cb1b4, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectPitchAngleByHandle(gohandle: Integer; pitchangle: Float) */

void __stdcall SetGameObjectPitchAngleByHandle(int gohandle,float pitchangle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_004cb1b4();
  }
  return;
}


// --- SetGameObjectPlayableObjectByHandle  @0064aca4  body=32  c=0/3 ---
//   callees: FUN_007c7ed8, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectPlayableObjectByHandle(gohandle: Integer; playableobject:
   Boolean) */

void __stdcall SetGameObjectPlayableObjectByHandle(int gohandle,bool playableobject)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_007c7ed8(pTVar1,playableobject);
  }
  return;
}


// --- SetGameObjectPlayerHandleByHandle  @00655ab8  body=69  c=0/4 ---
//   callees: FUN_0078ed10, GetDMScriptRoot, ValidateGameObjectHandle, ValidatePlayerHandle


/* DWS-native: procedure SetGameObjectPlayerHandleByHandle(const gohandle, newplayerhandle: Integer)
    */

void __stdcall SetGameObjectPlayerHandleByHandle(int gohandle,int newplayerhandle)

{
  DMScriptRoot *pDVar1;
  TGameObject *pTVar2;
  TPlayer *pTVar3;
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)pDVar1,gohandle);
  pDVar1 = GetDMScriptRoot();
  pTVar3 = ValidatePlayerHandle((undefined *)pDVar1,newplayerhandle);
  if (((pTVar2 != (TGameObject *)0x0) && (pTVar3 != (TPlayer *)0x0)) && (pTVar2->player_handle != 0)
     ) {
    FUN_0078ed10(pTVar2->player_handle,pTVar2,pTVar3);
  }
  return;
}


// --- SetGameObjectPlayerNameByHandle  @00648628  body=32  c=0/3 ---
//   callees: FUN_007c7e30, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectPlayerNameByHandle(gohandle: Integer; const newplayername:
   String) */

void __stdcall SetGameObjectPlayerNameByHandle(int gohandle,char *newplayername)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_007c7e30(pTVar1,newplayername);
  }
  return;
}


// --- SetGameObjectPositionByHandle  @00646edc  body=79  c=0/3 ---
//   callees: FUN_004c9f24, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectPositionByHandle(gohandle: Integer; x: Float; y: Float; z:
   Float) */

void __stdcall SetGameObjectPositionByHandle(int gohandle,float x,float y,float z)

{
  TTransform *pTVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar2 != (TGameObject *)0x0) {
    pTVar1 = pTVar2->transform;
    pTVar1->position_x = x;
    pTVar1->position_y = y;
    pTVar1->position_z = z;
    (*(code *)pTVar2->vtable->BeforePositionChanged)();
    FUN_004c9f24(pTVar2);
    (*(code *)pTVar2->vtable->AfterPositionChanged)(pTVar2,pTVar2->transform);
  }
  return;
}


// --- SetGameObjectRollAngleByHandle  @00647524  body=32  c=0/3 ---
//   callees: FUN_004cb374, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectRollAngleByHandle(gohandle: Integer; rollangle: Float) */

void __stdcall SetGameObjectRollAngleByHandle(int gohandle,float rollangle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_004cb374();
  }
  return;
}


// --- SetGameObjectRotatingTargetCoordsByHandle  @006494d8  body=80  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectRotatingTargetCoordsByHandle(gohandle: Integer; x: Float; y:
   Float; z: Float) */

void __stdcall SetGameObjectRotatingTargetCoordsByHandle(int gohandle,float x,float y,float z)

{
  int iVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar2 != (TGameObject *)0x0) {
    iVar1 = *(int *)&pTVar2->field_0xcc;
    *(float *)(iVar1 + 0x8c) = x;
    *(float *)(iVar1 + 0x90) = y;
    *(float *)(iVar1 + 0x94) = z;
  }
  return;
}


// --- SetGameObjectRotatingTargetVectorByHandle  @0064939c  body=80  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectRotatingTargetVectorByHandle(gohandle: Integer; x: Float; y:
   Float; z: Float) */

void __stdcall SetGameObjectRotatingTargetVectorByHandle(int gohandle,float x,float y,float z)

{
  int iVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar2 != (TGameObject *)0x0) {
    iVar1 = *(int *)&pTVar2->field_0xcc;
    *(float *)(iVar1 + 0x80) = x;
    *(float *)(iVar1 + 0x84) = y;
    *(float *)(iVar1 + 0x88) = z;
  }
  return;
}


// --- SetGameObjectRotationDampingByHandle  @00657670  body=46  c=0/4 ---
//   callees: FUN_005f1648, FUN_005f1868, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectRotationDampingByHandle(hnd: Integer; constant, linear,
   quadratic: Float) */

void __stdcall
SetGameObjectRotationDampingByHandle(int hnd,float constant,float linear,float quadratic)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,hnd);
  if (pTVar1 != (TGameObject *)0x0) {
    iVar2 = FUN_005f1648();
    FUN_005f1868(*(undefined4 *)(iVar2 + 0x24));
  }
  return;
}


// --- SetGameObjectRuleCollidedExecEnByHandle  @0064df80  body=58  c=0/5 ---
//   callees: FUN_007d031c, FUN_007d0344, FUN_007d0370, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectRuleCollidedExecEnByHandle(gohandle: Integer; cerq: Integer;
   fov: Float; bignoremovemode: Boolean) */

void __stdcall
SetGameObjectRuleCollidedExecEnByHandle(int gohandle,int cerq,float fov,bool bignoremovemode)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_007d031c(pTVar1,cerq & 0xff);
    FUN_007d0344(pTVar1);
    FUN_007d0370(pTVar1,bignoremovemode);
  }
  return;
}


// --- SetGameObjectRuleCollidedExecFrByHandle  @0064df44  body=58  c=0/5 ---
//   callees: FUN_007d02a8, FUN_007d02d0, FUN_007d02fc, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectRuleCollidedExecFrByHandle(gohandle: Integer; cerq: Integer;
   fov: Float; bignoremovemode: Boolean) */

void __stdcall
SetGameObjectRuleCollidedExecFrByHandle(int gohandle,int cerq,float fov,bool bignoremovemode)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_007d02a8(pTVar1,cerq & 0xff);
    FUN_007d02d0(pTVar1);
    FUN_007d02fc(pTVar1,bignoremovemode);
  }
  return;
}


// --- SetGameObjectRuleCollidedExecNlByHandle  @0064dfbc  body=58  c=0/5 ---
//   callees: FUN_007d0390, FUN_007d03b8, FUN_007d03e4, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectRuleCollidedExecNlByHandle(gohandle: Integer; cerq: Integer;
   fov: Float; bignoremovemode: Boolean) */

void __stdcall
SetGameObjectRuleCollidedExecNlByHandle(int gohandle,int cerq,float fov,bool bignoremovemode)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_007d0390(pTVar1,cerq & 0xff);
    FUN_007d03b8(pTVar1);
    FUN_007d03e4(pTVar1,bignoremovemode);
  }
  return;
}


// --- SetGameObjectRuleUnCollidedExecEnByHandle  @0064e118  body=58  c=0/5 ---
//   callees: FUN_007d0498, FUN_007d04c0, FUN_007d04ec, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectRuleUnCollidedExecEnByHandle(gohandle: Integer; cerq: Integer;
   fov: Float; bignoremovemode: Boolean) */

void __stdcall
SetGameObjectRuleUnCollidedExecEnByHandle(int gohandle,int cerq,float fov,bool bignoremovemode)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_007d0498(pTVar1,cerq & 0xff);
    FUN_007d04c0(pTVar1);
    FUN_007d04ec(pTVar1,bignoremovemode);
  }
  return;
}


// --- SetGameObjectRuleUnCollidedExecFrByHandle  @0064e0dc  body=58  c=0/5 ---
//   callees: FUN_007d0404, FUN_007d042c, FUN_007d0458, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectRuleUnCollidedExecFrByHandle(gohandle: Integer; cerq: Integer;
   fov: Float; bignoremovemode: Boolean) */

void __stdcall
SetGameObjectRuleUnCollidedExecFrByHandle(int gohandle,int cerq,float fov,bool bignoremovemode)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_007d0404(pTVar1,cerq & 0xff);
    FUN_007d042c(pTVar1);
    FUN_007d0458(pTVar1,bignoremovemode);
  }
  return;
}


// --- SetGameObjectRuleUnCollidedExecNlByHandle  @0064e154  body=58  c=0/5 ---
//   callees: FUN_007d050c, FUN_007d0534, FUN_007d0560, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectRuleUnCollidedExecNlByHandle(gohandle: Integer; cerq: Integer;
   fov: Float; bignoremovemode: Boolean) */

void __stdcall
SetGameObjectRuleUnCollidedExecNlByHandle(int gohandle,int cerq,float fov,bool bignoremovemode)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_007d050c(pTVar1,cerq & 0xff);
    FUN_007d0534(pTVar1);
    FUN_007d0560(pTVar1,bignoremovemode);
  }
  return;
}


// --- SetGameObjectSTArrowAngleByHandle  @0064cbec  body=32  c=0/3 ---
//   callees: FUN_007ca66c, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectSTArrowAngleByHandle(gohandle: Integer; angle: Float) */

void __stdcall SetGameObjectSTArrowAngleByHandle(int gohandle,float angle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_007ca66c();
  }
  return;
}


// --- SetGameObjectSTArrowAngleLastByteByHandle  @0064cc30  body=32  c=0/3 ---
//   callees: FUN_007ca6d0, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectSTArrowAngleLastByteByHandle(gohandle: Integer; b: Byte) */

void __stdcall SetGameObjectSTArrowAngleLastByteByHandle(int gohandle,byte b)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_007ca6d0(pTVar1,b);
  }
  return;
}


// --- SetGameObjectSTOHandleByHandle  @0064cb18  body=69  c=0/3 ---
//   callees: FUN_007ca548, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectSTOHandleByHandle(gohandle: Integer; stohandle: Integer) */

void __stdcall SetGameObjectSTOHandleByHandle(int gohandle,int stohandle)

{
  DMScriptRoot *pDVar1;
  TGameObject *pTVar2;
  TGameObject *pTVar3;
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)pDVar1,gohandle);
  if (pTVar2 != (TGameObject *)0x0) {
    pDVar1 = GetDMScriptRoot();
    pTVar3 = ValidateGameObjectHandle((undefined *)pDVar1,stohandle);
    if (pTVar3 == (TGameObject *)0x0) {
      FUN_007ca548(pTVar2,0);
    }
    else {
      FUN_007ca548(pTVar2,stohandle);
    }
  }
  return;
}


// --- SetGameObjectScaleByHandle  @0064773c  body=41  c=0/3 ---
//   callees: FUN_00890c10, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectScaleByHandle(gohandle: Integer; x: Float; y: Float; z: Float)
    */

void __stdcall SetGameObjectScaleByHandle(int gohandle,float x,float y,float z)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_00890c10(*(undefined4 *)&pTVar1->field_0x50);
  }
  return;
}


// --- SetGameObjectStartFrameBlendByHandle  @0065613c  body=80  c=0/3 ---
//   callees: FUN_007c76a8, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectStartFrameBlendByHandle(const gohandle, startframeblend:
   Integer) */

void __stdcall SetGameObjectStartFrameBlendByHandle(int gohandle,int startframeblend)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    *(int *)(*(int *)&pTVar1->field_0xa4 + 200) = startframeblend;
    iVar2 = FUN_007c76a8(pTVar1);
    if (*(int *)(iVar2 + 0x98) == *(int *)&pTVar1->field_0xa4) {
      iVar2 = FUN_007c76a8(pTVar1);
      *(int *)(iVar2 + 0x128) = startframeblend;
    }
  }
  return;
}


// --- SetGameObjectStartFrameByHandle  @00655f48  body=75  c=0/4 ---
//   callees: FUN_007c76a8, FUN_007c76fc, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectStartFrameByHandle(const gohandle, startframe: Integer) */

void __stdcall SetGameObjectStartFrameByHandle(int gohandle,int startframe)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_007c76fc(pTVar1,startframe);
    iVar2 = FUN_007c76a8(pTVar1);
    if (*(int *)(iVar2 + 0x98) == *(int *)&pTVar1->field_0xa4) {
      iVar2 = FUN_007c76a8(pTVar1);
      *(int *)(iVar2 + 0xe4) = startframe;
    }
  }
  return;
}


// --- SetGameObjectTagFloatByHandle  @0065771c  body=33  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectTagFloatByHandle(const gohnd: Integer; const val: Float) */

void __stdcall SetGameObjectTagFloatByHandle(int gohnd,float val)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (pTVar1 != (TGameObject *)0x0) {
    *(float *)&pTVar1->field_0x9c = val;
  }
  return;
}


// --- SetGameObjectTagPathDataThread  @00653f00  body=33  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectTagPathDataThread(const gohandle, tag: Integer) */

void __stdcall SetGameObjectTagPathDataThread(int gohandle,int tag)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    *(int *)&pTVar1->field_0x1a4 = tag;
  }
  return;
}


// --- SetGameObjectTargetObjectByHandle  @00648c78  body=50  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectTargetObjectByHandle(gohandle: Integer; targetgohandle:
   Integer) */

void __stdcall SetGameObjectTargetObjectByHandle(int gohandle,int targetgohandle)

{
  DMScriptRoot *pDVar1;
  TGameObject *pTVar2;
  TGameObject *pTVar3;
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)pDVar1,gohandle);
  pDVar1 = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle((undefined *)pDVar1,targetgohandle);
  if (pTVar2 != (TGameObject *)0x0) {
    *(TGameObject **)(*(int *)&pTVar2->field_0xcc + 0x78) = pTVar3;
  }
  return;
}


// --- SetGameObjectTargetRotatingModeByHandle  @00648ce0  body=49  c=0/4 ---
//   callees: FUN_007d2788, FUN_008470d4, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectTargetRotatingModeByHandle(gohandle: Integer; const
   rotatingmode: String) */

void __stdcall SetGameObjectTargetRotatingModeByHandle(int gohandle,char *rotatingmode)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  undefined4 uVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    uVar2 = FUN_008470d4(rotatingmode);
    FUN_007d2788(*(undefined4 *)&pTVar1->field_0xcc,uVar2);
  }
  return;
}


// --- SetGameObjectTranslationDampingByHandle  @006576a0  body=46  c=0/4 ---
//   callees: FUN_005f1648, FUN_005f1868, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectTranslationDampingByHandle(hnd: Integer; constant, linear,
   quadratic: Float) */

void __stdcall
SetGameObjectTranslationDampingByHandle(int hnd,float constant,float linear,float quadratic)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,hnd);
  if (pTVar1 != (TGameObject *)0x0) {
    iVar2 = FUN_005f1648();
    FUN_005f1868(*(undefined4 *)(iVar2 + 0x20));
  }
  return;
}


// --- SetGameObjectTurnAngleByHandle  @006475cc  body=32  c=0/3 ---
//   callees: FUN_004cb524, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectTurnAngleByHandle(gohandle: Integer; turnangle: Float) */

void __stdcall SetGameObjectTurnAngleByHandle(int gohandle,float turnangle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_004cb524();
  }
  return;
}


// --- SetGameObjectTurnSpeedByHandle  @006576d0  body=35  c=0/3 ---
//   callees: FUN_005f1648, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectTurnSpeedByHandle(hnd: Integer; speed: Float) */

void __stdcall SetGameObjectTurnSpeedByHandle(int hnd,float speed)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,hnd);
  if (pTVar1 != (TGameObject *)0x0) {
    iVar2 = FUN_005f1648();
    *(float *)(iVar2 + 0x14) = speed;
  }
  return;
}


// --- SetGameObjectUncollideDeltaByHandle  @00652700  body=61  c=0/3 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_IsClass


/* DWS-native: procedure SetGameObjectUncollideDeltaByHandle(const gohnd: Integer; val: Float) */

void __stdcall SetGameObjectUncollideDeltaByHandle(int gohnd,float val)

{
  bool bVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (pTVar2 != (TGameObject *)0x0) {
    bVar1 = _System_IsClass(pTVar2->collision_data,&DAT_0081eca4);
    if (bVar1) {
      *(float *)(pTVar2->collision_data + 0x50) = val;
    }
  }
  return;
}


// --- SetGameObjectUncollidedStateNameByHandle  @0064d4b0  body=32  c=0/3 ---
//   callees: FUN_007ce4cc, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectUncollidedStateNameByHandle(gohandle: Integer; const
   statename: String) */

void __stdcall SetGameObjectUncollidedStateNameByHandle(int gohandle,char *statename)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_007ce4cc(pTVar1,statename);
  }
  return;
}


// --- SetGameObjectValueByHandle  @0064ac00  body=57  c=0/5 ---
//   callees: FUN_00863fd0, GetDMScriptRoot, ValidateGameObjectHandle, _TGameObject_GetSyncContext, _TGameObject_IsSyncContextValid


/* DWS-native: procedure SetGameObjectValueByHandle(gohandle: Integer; const key: String; const
   value: String) */

void __stdcall SetGameObjectValueByHandle(int gohandle,char *key,char *value)

{
  char cVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  undefined4 uVar3;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar2 != (TGameObject *)0x0) {
    cVar1 = _TGameObject_IsSyncContextValid(pTVar2);
    if (cVar1 != '\0') {
      uVar3 = _TGameObject_GetSyncContext(pTVar2);
      FUN_00863fd0(uVar3,key,value);
    }
  }
  return;
}


// --- SetGameObjectValueIndByHandle  @0064cec8  body=46  c=0/4 ---
//   callees: FUN_0086422c, GetDMScriptRoot, ValidateGameObjectHandle, _TGameObject_GetSyncContext


/* DWS-native: procedure SetGameObjectValueIndByHandle(gohandle: Integer; index: Integer; const
   value: String) */

void __stdcall SetGameObjectValueIndByHandle(int gohandle,int index,char *value)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  undefined4 uVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    uVar2 = _TGameObject_GetSyncContext(pTVar1);
    FUN_0086422c(uVar2,index,value);
  }
  return;
}


// --- SetGameObjectVarsCountByHandle  @0064d5c4  body=43  c=0/4 ---
//   callees: FUN_008644b8, GetDMScriptRoot, ValidateGameObjectHandle, _TGameObject_GetSyncContext


/* DWS-native: procedure SetGameObjectVarsCountByHandle(gohandle: Integer; count: Integer) */

void __stdcall SetGameObjectVarsCountByHandle(int gohandle,int count)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  undefined4 uVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    uVar2 = _TGameObject_GetSyncContext(pTVar1);
    FUN_008644b8(uVar2,count);
  }
  return;
}


// --- SetGameObjectVirtualDirectionByHandle  @00648688  body=60  c=0/4 ---
//   callees: FUN_007cc138, GetDMScriptRoot, ValidateGameObjectHandle, _Vector_Init3Reversed


/* DWS-native: procedure SetGameObjectVirtualDirectionByHandle(gohandle: Integer; x: Float; y:
   Float; z: Float) */

void __stdcall SetGameObjectVirtualDirectionByHandle(int gohandle,float x,float y,float z)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  undefined1 local_10 [12];
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    _Vector_Init3Reversed(local_10);
    FUN_007cc138(pTVar1,local_10);
  }
  return;
}


// --- SetGameObjectVirtualUpByHandle  @00647df0  body=77  c=0/3 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _Vector_Init3Reversed


/* DWS-native: procedure SetGameObjectVirtualUpByHandle(gohandle: Integer; x: Float; y: Float; z:
   Float) */

void __stdcall SetGameObjectVirtualUpByHandle(int gohandle,float x,float y,float z)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    _Vector_Init3Reversed(&local_10);
    *(undefined4 *)&pTVar1->field_0xdc = local_10;
    *(undefined4 *)&pTVar1->field_0xe0 = local_c;
    *(undefined4 *)&pTVar1->field_0xe4 = local_8;
  }
  return;
}


// --- SetGameObjectVisibleByHandle  @0064d738  body=32  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectVisibleByHandle(gohandle: Integer; visible: Boolean) */

void __stdcall SetGameObjectVisibleByHandle(int gohandle,bool visible)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    (**(code **)&pTVar1->vtable->field_0x38)(pTVar1,visible);
  }
  return;
}


// --- SetGameObjectVisualPropertiesByHandle  @00655694  body=493  c=0/32 ---
//   callees: BehaviourListClear, FUN_004cc430, FUN_004cc458, FUN_00572df0, FUN_00573a00, FUN_00573ad8, FUN_00573f58, FUN_00710068, ... +24 more


/* DWS-native: procedure SetGameObjectVisualPropertiesByHandle(const gohandle: Integer; const
   newrace, newbase: String) */

void __stdcall SetGameObjectVisualPropertiesByHandle(int gohandle,char *newrace,char *newbase)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  TGameObject *pTVar3;
  int iVar4;
  undefined *puVar5;
  undefined4 uVar6;
  int iVar7;
  undefined4 local_2c;
  undefined4 local_28;
  undefined4 local_24;
  undefined4 local_20;
  undefined1 local_1c [12];
  undefined1 local_10 [12];
  
  pDVar2 = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle((undefined *)pDVar2,gohandle);
  if (pTVar3 != (TGameObject *)0x0) {
    if (newrace == (char *)0x0) {
      iVar4 = FUN_007c73fc(pTVar3);
    }
    else {
      pDVar2 = GetDMScriptRoot();
      uVar6 = FUN_00710068(pDVar2->submanager);
      iVar4 = FUN_00572df0(uVar6,newrace);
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
      _TTransform_CopyPositionTo(*(undefined4 *)&pTVar3->field_0x48,local_10);
      _TTransform_CopyPositionTo(*(undefined4 *)&pTVar3->field_0x4c,local_1c);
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
      FUN_007c39a0(pTVar3);
      FUN_007ced58(pTVar3);
      uVar6 = FUN_00573a00(iVar4);
      FUN_007c76b8(pTVar3,uVar6);
      iVar7 = FUN_00573ad8(iVar4);
      FUN_007c5368(pTVar3,*(undefined4 *)(iVar7 + 0x20));
      iVar7 = FUN_00573ad8(iVar4);
      FUN_007c5444(pTVar3,*(undefined4 *)(iVar7 + 0x24));
      iVar7 = FUN_00573ad8(iVar4);
      FUN_007c5958(pTVar3,*(undefined4 *)(iVar7 + 0x50));
      iVar7 = FUN_00573ad8(iVar4);
      FUN_007c5594(pTVar3,*(undefined4 *)(iVar7 + 0x40));
      iVar7 = FUN_00573ad8(iVar4);
      FUN_007c6464(pTVar3,*(undefined4 *)(iVar7 + 0x1c));
      iVar7 = FUN_00573ad8(iVar4);
      FUN_007c6368(pTVar3,*(undefined4 *)(iVar7 + 0x3c));
      iVar7 = FUN_00573ad8(iVar4);
      FUN_007c5640(pTVar3,*(undefined4 *)(iVar7 + 0x44));
      iVar7 = FUN_00573ad8(iVar4);
      FUN_007c5e44(pTVar3,*(undefined4 *)(iVar7 + 0x2c));
      iVar7 = FUN_00573ad8(iVar4);
      FUN_007c5ec8(pTVar3,*(undefined4 *)(iVar7 + 0x30));
      iVar7 = FUN_00573ad8(iVar4);
      FUN_007c5f54(pTVar3,*(undefined4 *)(iVar7 + 0x34));
      iVar7 = FUN_00573ad8(iVar4);
      FUN_007c5fe8(pTVar3,*(undefined4 *)(iVar7 + 0x38));
      iVar4 = FUN_00573ad8(iVar4);
      FUN_007c63f0(pTVar3,*(undefined4 *)(iVar4 + 0x54));
      FUN_007ced34(pTVar3);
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


