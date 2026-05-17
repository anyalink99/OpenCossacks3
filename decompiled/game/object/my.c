// =============================================================== //
// Bucket: game/object/my
// Functions: 269
// =============================================================== //
//
// Table of contents:
//   GameObjectMyAddPath                                          @ 006489a8  body=451, callers=0
//   GameObjectMyCancelDelayExecuteState                          @ 0064abe0  body=30, callers=0
//   GameObjectMyChildToParent                                    @ 00651370  body=319, callers=0
//   GameObjectMyCreatePath                                       @ 00648834  body=370, callers=0
//   GameObjectMyDelayExecuteState                                @ 0064ab14  body=154, callers=0
//   GameObjectMyDoRayCastNormalize                               @ 00650b08  body=56, callers=0
//   GameObjectMyDoRayCastTerrain                                 @ 00650708  body=49, callers=0
//   GameObjectMyExecuteState                                     @ 0064b04c  body=84, callers=0
//   GameObjectMyFriendCollidedObjectsExecState                   @ 0065073c  body=280, callers=0
//   GameObjectMyLift                                             @ 00646fbc  body=39, callers=0
//   GameObjectMyMove                                             @ 00647004  body=39, callers=0
//   GameObjectMyMoveAround                                       @ 006470a4  body=71, callers=0
//   GameObjectMyParentToChild                                    @ 00652edc  body=281, callers=0
//   GameObjectMyPitch                                            @ 00647130  body=39, callers=0
//   GameObjectMyPointTo                                          @ 00647340  body=89, callers=0
//   GameObjectMyResetAndPitchTurnRoll                            @ 00647248  body=45, callers=0
//   GameObjectMyResetDirUp                                       @ 0065307c  body=91, callers=0
//   GameObjectMyResetRotations                                   @ 00647208  body=30, callers=0
//   GameObjectMyRoll                                             @ 00647178  body=39, callers=0
//   GameObjectMyRotateAbsolute                                   @ 006472a0  body=45, callers=0
//   GameObjectMySetFBFrameAnimation                              @ 0064f434  body=45, callers=0
//   GameObjectMySetFrameAnimation                                @ 0064f3d4  body=50, callers=0
//   GameObjectMySetupRotatingToDirection                         @ 00648d14  body=386, callers=0
//   GameObjectMySetupRotatingToTarget                            @ 00648ea4  body=386, callers=0
//   GameObjectMySlide                                            @ 006472f8  body=39, callers=0
//   GameObjectMySwitchToAnimationCycles                          @ 0064f4ec  body=83, callers=0
//   GameObjectMySwitchToAnimationCyclesBlend                     @ 0064f910  body=156, callers=0
//   GameObjectMySwitchToAnimationCyclesBlendDefault              @ 0064fcec  body=117, callers=0
//   GameObjectMySwitchToAnimationCyclesDefault                   @ 0064f700  body=49, callers=0
//   GameObjectMySwitchToFBAnimationCycles                        @ 0064f668  body=83, callers=0
//   GameObjectMySwitchToFBAnimationCyclesBlend                   @ 0064fa3c  body=156, callers=0
//   GameObjectMySwitchToFBAnimationCyclesBlendDefault            @ 0064fdd4  body=117, callers=0
//   GameObjectMySwitchToFBAnimationCyclesDefault                 @ 0064f7c8  body=49, callers=0
//   GameObjectMySwitchToFrameAnimation                           @ 0064f48c  body=50, callers=0
//   GameObjectMySwitchToFrameAnimationBlend                      @ 0064f824  body=120, callers=0
//   GameObjectMySwitchToState                                    @ 006480d4  body=84, callers=0
//   GameObjectMySwitchToTreeAnimationCycles                      @ 0064f584  body=123, callers=0
//   GameObjectMySwitchToTreeAnimationCyclesBlend                 @ 0064fb68  body=200, callers=0
//   GameObjectMySwitchToTreeAnimationCyclesBlendDefault          @ 0064febc  body=121, callers=0
//   GameObjectMySwitchToTreeAnimationCyclesDefault               @ 0064f760  body=53, callers=0
//   GameObjectMyTrackPointAdd                                    @ 00646828  body=90, callers=0
//   GameObjectMyTrackPointClear                                  @ 006467ac  body=88, callers=0
//   GameObjectMyTrackPointInsert                                 @ 006468d0  body=93, callers=0
//   GameObjectMyTranslate                                        @ 0064704c  body=45, callers=0
//   GameObjectMyTurn                                             @ 006471c0  body=39, callers=0
//   GameObjectMyVirtualMove                                      @ 00646f2c  body=39, callers=0
//   GameObjectMyVirtualTurn                                      @ 00646f94  body=39, callers=0
//   GetGameObjectMyAnimationControlerEnabled                     @ 00646060  body=39, callers=0
//   GetGameObjectMyAnimationCycleName                            @ 00645fec  body=58, callers=0
//   GetGameObjectMyAnimationCyclesMode                           @ 00649de8  body=61, callers=0
//   GetGameObjectMyAnimationMode                                 @ 00645dbc  body=59, callers=0
//   GetGameObjectMyArrowTargetEpsilonDistance                    @ 0064a878  body=45, callers=0
//   GetGameObjectMyAutoOffset                                    @ 0064daf8  body=36, callers=0
//   GetGameObjectMyBaseName                                      @ 0064840c  body=52, callers=0
//   GetGameObjectMyBoolValue                                     @ 0064d0e4  body=48, callers=0
//   GetGameObjectMyBoolValueInd                                  @ 0064d2a4  body=48, callers=0
//   GetGameObjectMyChildStrExistsBaseName                        @ 006531ec  body=170, callers=0
//   GetGameObjectMyCollidedFrontFriendsCount                     @ 0064de3c  body=33, callers=0
//   GetGameObjectMyCollidedGOHandle                              @ 0064ca80  body=43, callers=0
//   GetGameObjectMyCollidedMySTOCount                            @ 0064ddf4  body=33, callers=0
//   GetGameObjectMyCollidedStateName                             @ 0064d370  body=52, callers=0
//   GetGameObjectMyCollisionDetection                            @ 0064d84c  body=37, callers=0
//   GetGameObjectMyCollisionExecAsFunc                           @ 0064d4d0  body=39, callers=0
//   GetGameObjectMyCollisionRadius                               @ 0064d6b8  body=46, callers=0
//   GetGameObjectMyCountChild                                    @ 0064bc40  body=33, callers=0
//   GetGameObjectMyCountCollidedObjects                          @ 0064ca38  body=33, callers=0
//   GetGameObjectMyCurrentFrame                                  @ 00645cc0  body=33, callers=0
//   GetGameObjectMyCustomName                                    @ 0064613c  body=52, callers=0
//   GetGameObjectMyDepthUnderWater                               @ 0064dd70  body=48, callers=0
//   GetGameObjectMyDistanceTo                                    @ 0064b0ac  body=108, callers=0
//   GetGameObjectMyEnemyInCollisionList                          @ 0064dce0  body=33, callers=0
//   GetGameObjectMyEnemyUnit                                     @ 0064c574  body=77, callers=0
//   GetGameObjectMyEpsilonAngle                                  @ 0064877c  body=51, callers=0
//   GetGameObjectMyEpsilonDistance                               @ 006486c4  body=51, callers=0
//   GetGameObjectMyFBAnimationCycleName                          @ 0064ba38  body=58, callers=0
//   GetGameObjectMyFeedBackPlayed                                @ 0064dbe8  body=42, callers=0
//   GetGameObjectMyFloatValueInd                                 @ 0064d238  body=60, callers=0
//   GetGameObjectMyFrameAnimationName                            @ 00645bdc  body=52, callers=0
//   GetGameObjectMyFromGroupDirectionX                           @ 0064cdcc  body=50, callers=0
//   GetGameObjectMyFromGroupDirectionY                           @ 0064ce00  body=50, callers=0
//   GetGameObjectMyFromGroupDirectionZ                           @ 0064ce34  body=50, callers=0
//   GetGameObjectMyGrHandle                                      @ 0064b9f8  body=63, callers=0
//   GetGameObjectMyGroupName                                     @ 0064add8  body=52, callers=0
//   GetGameObjectMyHandle                                        @ 00646170  body=28, callers=0
//   GetGameObjectMyIndex                                         @ 006484fc  body=33, callers=0
//   GetGameObjectMyIntValueInd                                   @ 0064d1b0  body=67, callers=0
//   GetGameObjectMyInterval                                      @ 00649d20  body=39, callers=0
//   GetGameObjectMyIsEndPointIndex                               @ 0064d944  body=39, callers=0
//   GetGameObjectMyIsGreenPointIndex                             @ 0064dc40  body=39, callers=0
//   GetGameObjectMyIsObservationRotatingEnd                      @ 0064d8f4  body=39, callers=0
//   GetGameObjectMyIsStartPointIndex                             @ 0064dc90  body=39, callers=0
//   GetGameObjectMyIsVolumeClipped                               @ 00652cd8  body=86, callers=0
//   GetGameObjectMyKeyNameInd                                    @ 0064d304  body=60, callers=0
//   GetGameObjectMyLODActorName                                  @ 0064bddc  body=39, callers=0
//   GetGameObjectMyLODActorNameExists                            @ 0064c00c  body=126, callers=0
//   GetGameObjectMyMaterialName                                  @ 00645ee0  body=77, callers=0
//   GetGameObjectMyMoveRelativeQuarter                           @ 00652c7c  body=42, callers=0
//   GetGameObjectMyOffsetY                                       @ 00648bc4  body=46, callers=0
//   GetGameObjectMyOnStateArrowTargetReached                     @ 0064a808  body=64, callers=0
//   GetGameObjectMyOnStateCollectingPointReached                 @ 0064cc50  body=61, callers=0
//   GetGameObjectMyOnStateDirectionReached                       @ 0064a6c4  body=64, callers=0
//   GetGameObjectMyOnStateDistanceToPoint                        @ 0064a07c  body=61, callers=0
//   GetGameObjectMyOnStateEndCyclesReached                       @ 00649ec0  body=61, callers=0
//   GetGameObjectMyOnStateEndFrameReached                        @ 006496f4  body=58, callers=0
//   GetGameObjectMyOnStateEndPointReached                        @ 00649954  body=61, callers=0
//   GetGameObjectMyOnStateFBEndCyclesReached                     @ 0064c5c4  body=61, callers=0
//   GetGameObjectMyOnStateFrameChanged                           @ 00649638  body=58, callers=0
//   GetGameObjectMyOnStateObservationTargetReached               @ 0064ad44  body=51, callers=0
//   GetGameObjectMyOnStatePointChanged                           @ 00649880  body=61, callers=0
//   GetGameObjectMyOnStateStartCyclesReached                     @ 00649f94  body=61, callers=0
//   GetGameObjectMyOnStateStartFrameReached                      @ 006497b0  body=58, callers=0
//   GetGameObjectMyOnStateStartPointReached                      @ 00649a30  body=61, callers=0
//   GetGameObjectMyPicked                                        @ 0064b028  body=34, callers=0
//   GetGameObjectMyPitchAngle                                    @ 006473f4  body=46, callers=0
//   GetGameObjectMyPlayableObject                                @ 0064acc4  body=33, callers=0
//   GetGameObjectMyPlayerName                                    @ 00646108  body=52, callers=0
//   GetGameObjectMyPositionInWater                               @ 0064dd28  body=33, callers=0
//   GetGameObjectMyPositionX                                     @ 00646a2c  body=46, callers=0
//   GetGameObjectMyPositionY                                     @ 00646a5c  body=46, callers=0
//   GetGameObjectMyPositionZ                                     @ 00646a8c  body=46, callers=0
//   GetGameObjectMyPrevStatesTag                                 @ 0064f068  body=34, callers=0
//   GetGameObjectMyRayCastNormalizeFrameChanged                  @ 00650ab0  body=39, callers=0
//   GetGameObjectMyRelativeAngleByHandle                         @ 0064c1f4  body=68, callers=0
//   GetGameObjectMyRelativePositionByHandle                      @ 0064c170  body=67, callers=0
//   GetGameObjectMyRelativeQuarterByHandle                       @ 0064c45c  body=71, callers=0
//   GetGameObjectMyRelativeQuarterExtByHandle                    @ 0064c910  body=74, callers=0
//   GetGameObjectMyRelativeQuarterIntByHandle                    @ 0064c4a4  body=72, callers=0
//   GetGameObjectMyRelativeQuarterIntExtByHandle                 @ 0064c95c  body=75, callers=0
//   GetGameObjectMyRollAngle                                     @ 0064749c  body=46, callers=0
//   GetGameObjectMyRotatingTargetCoords                          @ 00649528  body=93, callers=0
//   GetGameObjectMyRotatingTargetVector                          @ 006493ec  body=74, callers=0
//   GetGameObjectMyScaleX                                        @ 006475ec  body=48, callers=0
//   GetGameObjectMyScaleY                                        @ 0064764c  body=48, callers=0
//   GetGameObjectMyScaleZ                                        @ 006476ac  body=48, callers=0
//   GetGameObjectMySqrDistanceTo                                 @ 0064c698  body=108, callers=0
//   GetGameObjectMySqrDistanceToByHandle                         @ 0064c754  body=82, callers=0
//   GetGameObjectMyStateCollisionObject                          @ 0064d640  body=34, callers=0
//   GetGameObjectMyStateMachineActive                            @ 0064618c  body=33, callers=0
//   GetGameObjectMyStateMachineInterval                          @ 00647fdc  body=33, callers=0
//   GetGameObjectMyStateName                                     @ 0064806c  body=52, callers=0
//   GetGameObjectMyStateTargetPositionX                          @ 00647ed0  body=46, callers=0
//   GetGameObjectMyStateTargetPositionY                          @ 00647f00  body=46, callers=0
//   GetGameObjectMyStateTargetPositionZ                          @ 00647f30  body=46, callers=0
//   GetGameObjectMyStatesTag                                     @ 0064f020  body=34, callers=0
//   GetGameObjectMyStatesTagForceUpdate                          @ 0064f0b0  body=38, callers=0
//   GetGameObjectMyTargetObjectCustomName                        @ 0064a938  body=104, callers=0
//   GetGameObjectMyTargetObjectPlayerName                        @ 0064a8d0  body=104, callers=0
//   GetGameObjectMyTileInPosition                                @ 0064ed98  body=44, callers=0
//   GetGameObjectMyTrackPointAnimationNameMove                   @ 0064640c  body=61, callers=0
//   GetGameObjectMyTrackPointAnimationNameStand                  @ 00646514  body=61, callers=0
//   GetGameObjectMyTrackPointAutoChangeDirection                 @ 0064db88  body=41, callers=0
//   GetGameObjectMyTrackPointCoordsByIndex                       @ 0064da78  body=126, callers=0
//   GetGameObjectMyTrackPointCount                               @ 0064be2c  body=39, callers=0
//   GetGameObjectMyTrackPointCurrentPointIndex                   @ 00646364  body=37, callers=0
//   GetGameObjectMyTrackPointEndPointIndex                       @ 006466e0  body=39, callers=0
//   GetGameObjectMyTrackPointMoveStep                            @ 00647838  body=49, callers=0
//   GetGameObjectMyTrackPointMoveStepInterval                    @ 00647768  body=37, callers=0
//   GetGameObjectMyTrackPointMovementMode                        @ 0064621c  body=65, callers=0
//   GetGameObjectMyTrackPointMovementModeInt                     @ 006462a0  body=42, callers=0
//   GetGameObjectMyTrackPointSkipEpsilon                         @ 00657454  body=52, callers=0
//   GetGameObjectMyTrackPointSkipFactor                          @ 00657394  body=52, callers=0
//   GetGameObjectMyTrackPointSkipPoints                          @ 006572ec  body=40, callers=0
//   GetGameObjectMyTrackPointSkipQuadTree                        @ 00657514  body=40, callers=0
//   GetGameObjectMyTrackPointStartPointIndex                     @ 00646690  body=39, callers=0
//   GetGameObjectMyTrackPointTurnStep                            @ 00647994  body=49, callers=0
//   GetGameObjectMyTrackPointTurnStepInterval                    @ 006478f4  body=37, callers=0
//   GetGameObjectMyTrackPointUseAnimationCycles                  @ 00646590  body=41, callers=0
//   GetGameObjectMyTransformedVirtualDirectionX                  @ 00649c84  body=50, callers=0
//   GetGameObjectMyTransformedVirtualDirectionY                  @ 00649cb8  body=50, callers=0
//   GetGameObjectMyTransformedVirtualDirectionZ                  @ 00649cec  body=50, callers=0
//   GetGameObjectMyTurnAngle                                     @ 00647544  body=46, callers=0
//   GetGameObjectMyUncollidedStateName                           @ 0064d420  body=52, callers=0
//   GetGameObjectMyValueInd                                      @ 0064d174  body=60, callers=0
//   GetGameObjectMyValueIndExisted                               @ 00653028  body=48, callers=0
//   GetGameObjectMyVarsCount                                     @ 0064d59c  body=38, callers=0
//   GetGameObjectMyVirtualUpX                                    @ 00647c80  body=46, callers=0
//   GetGameObjectMyVirtualUpY                                    @ 00647cb0  body=46, callers=0
//   GetGameObjectMyVirtualUpZ                                    @ 00647ce0  body=46, callers=0
//   GetGameObjectMyVisible                                       @ 0064d82c  body=31, callers=0
//   SetGameObjectMyActorName                                     @ 00645c78  body=39, callers=0
//   SetGameObjectMyAnimationControlerEnabled                     @ 006460b0  body=45, callers=0
//   SetGameObjectMyAnimationCyclesMode                           @ 00649e28  body=52, callers=0
//   SetGameObjectMyAnimationMode                                 @ 00645e34  body=46, callers=0
//   SetGameObjectMyArrow                                         @ 00649afc  body=197, callers=0
//   SetGameObjectMyArrowAutoChangeDir                            @ 0064dbb4  body=50, callers=0
//   SetGameObjectMyArrowSpeedFactor                              @ 0064c358  body=46, callers=0
//   SetGameObjectMyArrowTargetCoords                             @ 0064a104  body=271, callers=0
//   SetGameObjectMyArrowTargetCoordsAngle                        @ 0064a31c  body=296, callers=0
//   SetGameObjectMyArrowTargetEpsilonDistance                    @ 0064a848  body=46, callers=0
//   SetGameObjectMyAutoOffset                                    @ 0064db1c  body=39, callers=0
//   SetGameObjectMyBoolValue                                     @ 0064d114  body=47, callers=0
//   SetGameObjectMyBoolValueInd                                  @ 0064d2d4  body=47, callers=0
//   SetGameObjectMyChildVisibleByBaseName                        @ 0064d758  body=156, callers=0
//   SetGameObjectMyCollidedStateName                             @ 0064d3a4  body=39, callers=0
//   SetGameObjectMyCollisionDetection                            @ 0064d874  body=45, callers=0
//   SetGameObjectMyCollisionExecAsFunc                           @ 0064d4f8  body=39, callers=0
//   SetGameObjectMyCollisionRadius                               @ 0064d9b8  body=44, callers=0
//   SetGameObjectMyCurrentFrame                                  @ 00645d08  body=104, callers=0
//   SetGameObjectMyEpsilonAngle                                  @ 006487e4  body=43, callers=0
//   SetGameObjectMyEpsilonDistance                               @ 0064872c  body=43, callers=0
//   SetGameObjectMyExecuteStateCollidedGameObjects               @ 0064e190  body=237, callers=0
//   SetGameObjectMyFloatValueInd                                 @ 0064d274  body=47, callers=0
//   SetGameObjectMyFly                                           @ 00649aa0  body=45, callers=0
//   SetGameObjectMyIntValueInd                                   @ 0064d1f4  body=66, callers=0
//   SetGameObjectMyInterval                                      @ 00649d48  body=45, callers=0
//   SetGameObjectMyKeyNameInd                                    @ 0064d340  body=47, callers=0
//   SetGameObjectMyLODActorIndex                                 @ 0064e3a8  body=40, callers=0
//   SetGameObjectMyLODActorName                                  @ 0064baac  body=39, callers=0
//   SetGameObjectMyMaterialName                                  @ 00645f74  body=64, callers=0
//   SetGameObjectMyOffsetY                                       @ 00648b6c  body=46, callers=0
//   SetGameObjectMyOnStateArrowTargetReached                     @ 0064a774  body=50, callers=0
//   SetGameObjectMyOnStateCollectingPointReached                 @ 0064cc90  body=45, callers=0
//   SetGameObjectMyOnStateDirectionReached                       @ 0064a690  body=50, callers=0
//   SetGameObjectMyOnStateDistanceToPoint                        @ 0064a0bc  body=70, callers=0
//   SetGameObjectMyOnStateEndCyclesReached                       @ 00649f00  body=45, callers=0
//   SetGameObjectMyOnStateEndFrameReached                        @ 00649730  body=39, callers=0
//   SetGameObjectMyOnStateEndPointReached                        @ 00649994  body=45, callers=0
//   SetGameObjectMyOnStateFBEndCyclesReached                     @ 0064c604  body=45, callers=0
//   SetGameObjectMyOnStateFrameChanged                           @ 00649674  body=39, callers=0
//   SetGameObjectMyOnStateObservationTargetReached               @ 0064ad10  body=50, callers=0
//   SetGameObjectMyOnStatePointChanged                           @ 006498c0  body=48, callers=0
//   SetGameObjectMyOnStateStartCyclesReached                     @ 00649fd4  body=45, callers=0
//   SetGameObjectMyOnStateStartFrameReached                      @ 006497ec  body=39, callers=0
//   SetGameObjectMyOnStateStartPointReached                      @ 00649a70  body=48, callers=0
//   SetGameObjectMyPicked                                        @ 0064af0c  body=248, callers=0
//   SetGameObjectMyPitchAngle                                    @ 00647454  body=39, callers=0
//   SetGameObjectMyPlayableObject                                @ 0064ace8  body=39, callers=0
//   SetGameObjectMyPlayerName                                    @ 00648600  body=39, callers=0
//   SetGameObjectMyPosition                                      @ 00646e4c  body=144, callers=0
//   SetGameObjectMyRayCastNormalizeFrameChanged                  @ 00650a28  body=93, callers=0
//   SetGameObjectMyRollAngle                                     @ 006474fc  body=39, callers=0
//   SetGameObjectMyRotatingTargetCoords                          @ 00649480  body=87, callers=0
//   SetGameObjectMyRotatingTargetVector                          @ 00649344  body=87, callers=0
//   SetGameObjectMyRuleCollidedExecEn                            @ 0064deac  body=75, callers=0
//   SetGameObjectMyRuleCollidedExecFr                            @ 0064de60  body=75, callers=0
//   SetGameObjectMyRuleCollidedExecNl                            @ 0064def8  body=75, callers=0
//   SetGameObjectMyRuleUnCollidedExecEn                          @ 0064e044  body=75, callers=0
//   SetGameObjectMyRuleUnCollidedExecFr                          @ 0064dff8  body=75, callers=0
//   SetGameObjectMyRuleUnCollidedExecNl                          @ 0064e090  body=75, callers=0
//   SetGameObjectMyScale                                         @ 0064770c  body=48, callers=0
//   SetGameObjectMyStateMachineActive                            @ 006461d4  body=39, callers=0
//   SetGameObjectMyStateMachineInterval                          @ 00648024  body=39, callers=0
//   SetGameObjectMyStateTargetPosition                           @ 00647f60  body=63, callers=0
//   SetGameObjectMyStatesTag                                     @ 0064ef8c  body=39, callers=0
//   SetGameObjectMyStatesTagDirect                               @ 0064efd4  body=40, callers=0
//   SetGameObjectMyStatesTagForceUpdate                          @ 0064f100  body=55, callers=0
//   SetGameObjectMyTargetObjectByHandle                          @ 00648c24  body=84, callers=0
//   SetGameObjectMyTargetRotatingMode                            @ 00648cac  body=52, callers=0
//   SetGameObjectMyTrackPointAnimationNames                      @ 00646488  body=75, callers=0
//   SetGameObjectMyTrackPointCurrentPointIndex                   @ 006463b4  body=45, callers=0
//   SetGameObjectMyTrackPointMoveStep                            @ 0064789c  body=45, callers=0
//   SetGameObjectMyTrackPointMoveStepInterval                    @ 0064780c  body=43, callers=0
//   SetGameObjectMyTrackPointMovementMode                        @ 006462fc  body=52, callers=0
//   SetGameObjectMyTrackPointSkipEpsilon                         @ 00657488  body=46, callers=0
//   SetGameObjectMyTrackPointSkipFactor                          @ 006573c8  body=46, callers=0
//   SetGameObjectMyTrackPointSkipPoints                          @ 00657314  body=46, callers=0
//   SetGameObjectMyTrackPointSkipQuadTree                        @ 0065753c  body=46, callers=0
//   SetGameObjectMyTrackPointTurnStep                            @ 006479f8  body=43, callers=0
//   SetGameObjectMyTrackPointTurnStepInterval                    @ 00647944  body=43, callers=0
//   SetGameObjectMyTrackPointUseAnimationCycles                  @ 006465e8  body=82, callers=0
//   SetGameObjectMyTurnAngle                                     @ 006475a4  body=39, callers=0
//   SetGameObjectMyUncollidedStateName                           @ 0064d454  body=39, callers=0
//   SetGameObjectMyUniform1f                                     @ 00651610  body=202, callers=0
//   SetGameObjectMyUniform4f                                     @ 006517ac  body=222, callers=0
//   SetGameObjectMyValueInd                                      @ 0064d144  body=47, callers=0
//   SetGameObjectMyVarsCount                                     @ 0064d5f0  body=44, callers=0
//   SetGameObjectMyVirtualDirection                              @ 00648648  body=63, callers=0
//   SetGameObjectMyVirtualUp                                     @ 00647da0  body=80, callers=0
//   SetGameObjectMyVisible                                       @ 0064d804  body=39, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006489a8
// name:      GameObjectMyAddPath
// signature: DWS-native: procedure GameObjectMyAddPath(endx: Float; endy: Float; endz: Float)
// body_size: 451
// callers (0): (none)
// callees (12): FUN_004a2188, FUN_00705d38, FUN_00705d48, FUN_0078e2d4, FUN_007d1e20, FUN_007d5a2c, FUN_007d9374, FUN_0084dbf4, ... +4 more
// ====================================================================== //


/* DWS-native: procedure GameObjectMyAddPath(endx: Float; endy: Float; endz: Float) */

void __stdcall GameObjectMyAddPath(float endx,float endy,float endz)

{
  char cVar1;
  int iVar2;
  undefined4 uVar3;
  int iVar4;
  undefined4 local_18;
  undefined4 local_14;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    uVar3 = FUN_0078e2d4(*(undefined4 *)(iVar2 + 0xa8));
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    *(undefined4 *)(*(int *)(*(int *)(iVar2 + 0xd0) + 0xc) + 4) = uVar3;
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    uVar3 = FUN_0078e2d4(*(undefined4 *)(iVar2 + 0xa8));
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    FUN_0084dbf4(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0xd0) + 0xc) + 8),uVar3);
    GetDMScriptRoot();
    uVar3 = FUN_00705d38();
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    *(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar2 + 0xd0) + 0xc) + 8) + 0x10) = uVar3;
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    iVar2 = FUN_007d1e20(*(undefined4 *)(iVar2 + 0xcc));
    if (iVar2 < 1) {
      GetDMScriptRoot();
      iVar2 = FUN_00705d38();
      FUN_00890d28(*(undefined4 *)(iVar2 + 0x44),&local_18);
    }
    else {
      GetDMScriptRoot();
      iVar4 = FUN_00705d38();
      iVar2 = FUN_007d5a2c(*(undefined4 *)(iVar4 + 0xcc),iVar2 + -1);
      local_18 = *(undefined4 *)(iVar2 + 4);
      local_10 = *(undefined4 *)(iVar2 + 0xc);
    }
    local_14 = 0;
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    FUN_007d9374(*(undefined4 *)(*(int *)(iVar2 + 0xd0) + 4),&local_18,&local_c);
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    iVar2 = *(int *)(*(int *)(iVar2 + 0xd0) + 0xc);
    *(undefined4 *)(iVar2 + 0x10) = local_c;
    *(undefined4 *)(iVar2 + 0x14) = local_8;
    FUN_004a2188(&local_18);
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    FUN_007d9374(*(undefined4 *)(*(int *)(iVar2 + 0xd0) + 4),&local_18,&local_c);
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    iVar2 = *(int *)(*(int *)(iVar2 + 0xd0) + 0xc);
    *(undefined4 *)(iVar2 + 0x18) = local_c;
    *(undefined4 *)(iVar2 + 0x1c) = local_8;
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    cVar1 = FUN_0085ddf0(*(undefined4 *)(*(int *)(iVar2 + 0xd0) + 0xc));
    if (cVar1 != '\0') {
      GetDMScriptRoot();
      iVar2 = FUN_00705d38();
      FUN_0085f618(*(undefined4 *)(*(int *)(iVar2 + 0xd0) + 0xc));
    }
  }
  return;
}


// ====================================================================== //
// addr:      0064abe0
// name:      GameObjectMyCancelDelayExecuteState
// signature: DWS-native: procedure GameObjectMyCancelDelayExecuteState
// body_size: 30
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007ca4c0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectMyCancelDelayExecuteState */

void __stdcall GameObjectMyCancelDelayExecuteState(void)

{
  char cVar1;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    FUN_00705d38();
    FUN_007ca4c0();
  }
  return;
}


// ====================================================================== //
// addr:      00651370
// name:      GameObjectMyChildToParent
// signature: DWS-native: procedure GameObjectMyChildToParent
// body_size: 319
// callers (0): (none)
// callees (14): FUN_0040470c, FUN_004056c0, FUN_004c9df0, FUN_00705d38, FUN_00705d48, FUN_007101ec, FUN_0078ec30, FUN_007c32ec, ... +6 more
// ====================================================================== //


/* DWS-native: procedure GameObjectMyChildToParent */

void __stdcall GameObjectMyChildToParent(void)

{
  char cVar1;
  int *piVar2;
  int iVar3;
  undefined4 *puVar4;
  undefined4 *puVar5;
  undefined4 *puVar6;
  undefined4 *puVar7;
  byte bVar8;
  
  bVar8 = 0;
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    piVar2 = (int *)FUN_00705d38();
    FUN_007ced58(piVar2);
    puVar6 = (undefined4 *)(piVar2[0x11] + 0x20 + (uint)bVar8 * -8);
    puVar4 = (undefined4 *)(*(int *)(piVar2[0x16] + 0x44) + 0x20 + (uint)bVar8 * -8);
    *(undefined4 *)(piVar2[0x11] + 0x1c) = *(undefined4 *)(*(int *)(piVar2[0x16] + 0x44) + 0x1c);
    puVar7 = puVar6 + (uint)bVar8 * -2 + 1;
    puVar5 = puVar4 + (uint)bVar8 * -2 + 1;
    *puVar6 = *puVar4;
    *puVar7 = *puVar5;
    puVar7[(uint)bVar8 * -2 + 1] = puVar5[(uint)bVar8 * -2 + 1];
    puVar6 = (undefined4 *)(piVar2[0x12] + 0x20 + (uint)bVar8 * -8);
    puVar4 = (undefined4 *)(*(int *)(piVar2[0x16] + 0x48) + 0x20 + (uint)bVar8 * -8);
    *(undefined4 *)(piVar2[0x12] + 0x1c) = *(undefined4 *)(*(int *)(piVar2[0x16] + 0x48) + 0x1c);
    puVar7 = puVar6 + (uint)bVar8 * -2 + 1;
    puVar5 = puVar4 + (uint)bVar8 * -2 + 1;
    *puVar6 = *puVar4;
    *puVar7 = *puVar5;
    puVar7[(uint)bVar8 * -2 + 1] = puVar5[(uint)bVar8 * -2 + 1];
    puVar6 = (undefined4 *)(piVar2[0x13] + 0x20 + (uint)bVar8 * -8);
    puVar4 = (undefined4 *)(*(int *)(piVar2[0x16] + 0x4c) + 0x20 + (uint)bVar8 * -8);
    *(undefined4 *)(piVar2[0x13] + 0x1c) = *(undefined4 *)(*(int *)(piVar2[0x16] + 0x4c) + 0x1c);
    puVar7 = puVar6 + (uint)bVar8 * -2 + 1;
    puVar5 = puVar4 + (uint)bVar8 * -2 + 1;
    *puVar6 = *puVar4;
    *puVar7 = *puVar5;
    puVar7[(uint)bVar8 * -2 + 1] = puVar5[(uint)bVar8 * -2 + 1];
    puVar6 = (undefined4 *)(piVar2[0x14] + 0x20 + (uint)bVar8 * -8);
    puVar4 = (undefined4 *)(*(int *)(piVar2[0x16] + 0x50) + 0x20 + (uint)bVar8 * -8);
    *(undefined4 *)(piVar2[0x14] + 0x1c) = *(undefined4 *)(*(int *)(piVar2[0x16] + 0x50) + 0x1c);
    puVar7 = puVar6 + (uint)bVar8 * -2 + 1;
    puVar5 = puVar4 + (uint)bVar8 * -2 + 1;
    *puVar6 = *puVar4;
    *puVar7 = *puVar5;
    puVar7[(uint)bVar8 * -2 + 1] = puVar5[(uint)bVar8 * -2 + 1];
    FUN_004c9df0(piVar2,0);
    iVar3 = GetDMScriptRoot();
    iVar3 = FUN_007101ec(*(undefined4 *)(iVar3 + 0x4c));
    (**(code **)(*piVar2 + 0x84))(piVar2,*(undefined4 *)(*(int *)(iVar3 + 0x34) + 0xb0));
    *(undefined1 *)(piVar2 + 0x28) = 1;
    *(undefined1 *)(piVar2 + 0x43) = 1;
    (**(code **)(*piVar2 + 0xa4))(piVar2,piVar2[0x11]);
    cVar1 = FUN_007c3328(piVar2);
    if (cVar1 != '\0') {
      iVar3 = FUN_007c32ec(piVar2);
      if (iVar3 != 0) {
        FUN_007c32ec(piVar2);
        FUN_00863a64();
      }
      iVar3 = FUN_004056c0(*(undefined4 *)(*(int *)(piVar2[0x32] + 0x28) + 0x14));
      if (0 < iVar3) {
        FUN_007ca310(piVar2,*(undefined4 *)(*(int *)(piVar2[0x32] + 0x28) + 0x14));
      }
    }
    if (piVar2[0x2a] != 0) {
      FUN_0078ec30(piVar2[0x2a],piVar2);
    }
    FUN_007ced34(piVar2);
    iVar3 = piVar2[0x26];
    cVar1 = FUN_0040470c(iVar3,&DAT_0081eca4);
    if (cVar1 != '\0') {
      *(int **)(iVar3 + 0x6c) = piVar2;
      *(code **)(iVar3 + 0x68) = FUN_007cef24;
    }
  }
  return;
}


// ====================================================================== //
// addr:      00648834
// name:      GameObjectMyCreatePath
// signature: DWS-native: procedure GameObjectMyCreatePath(startx: Float; starty: Float; startz: Float; endx: Float; endy: Float; endz: Float)
// body_size: 370
// callers (0): (none)
// callees (9): FUN_004a2188, FUN_00705d38, FUN_00705d48, FUN_0078e2d4, FUN_007d9374, FUN_0084dbf4, FUN_0085ddf0, FUN_0085f618, ... +1 more
// ====================================================================== //


/* DWS-native: procedure GameObjectMyCreatePath(startx: Float; starty: Float; startz: Float; endx:
   Float; endy: Float; endz: Float) */

void __stdcall
GameObjectMyCreatePath(float startx,float starty,float startz,float endx,float endy,float endz)

{
  char cVar1;
  int iVar2;
  undefined4 uVar3;
  undefined1 local_18 [12];
  undefined4 local_c;
  undefined4 local_8;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    uVar3 = FUN_0078e2d4(*(undefined4 *)(iVar2 + 0xa8));
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    *(undefined4 *)(*(int *)(*(int *)(iVar2 + 0xd0) + 0xc) + 4) = uVar3;
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    uVar3 = FUN_0078e2d4(*(undefined4 *)(iVar2 + 0xa8));
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    FUN_0084dbf4(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0xd0) + 0xc) + 8),uVar3);
    GetDMScriptRoot();
    uVar3 = FUN_00705d38();
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    *(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar2 + 0xd0) + 0xc) + 8) + 0x10) = uVar3;
    FUN_004a2188(local_18);
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    FUN_007d9374(*(undefined4 *)(*(int *)(iVar2 + 0xd0) + 4),local_18,&local_c);
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    iVar2 = *(int *)(*(int *)(iVar2 + 0xd0) + 0xc);
    *(undefined4 *)(iVar2 + 0x10) = local_c;
    *(undefined4 *)(iVar2 + 0x14) = local_8;
    FUN_004a2188(local_18);
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    FUN_007d9374(*(undefined4 *)(*(int *)(iVar2 + 0xd0) + 4),local_18,&local_c);
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    iVar2 = *(int *)(*(int *)(iVar2 + 0xd0) + 0xc);
    *(undefined4 *)(iVar2 + 0x18) = local_c;
    *(undefined4 *)(iVar2 + 0x1c) = local_8;
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    cVar1 = FUN_0085ddf0(*(undefined4 *)(*(int *)(iVar2 + 0xd0) + 0xc));
    if (cVar1 != '\0') {
      GetDMScriptRoot();
      iVar2 = FUN_00705d38();
      FUN_0085f618(*(undefined4 *)(*(int *)(iVar2 + 0xd0) + 0xc));
    }
  }
  return;
}


// ====================================================================== //
// addr:      0064ab14
// name:      GameObjectMyDelayExecuteState
// signature: DWS-native: procedure GameObjectMyDelayExecuteState(const state: String; ftime: Float)
// body_size: 154
// callers (0): (none)
// callees (8): FUN_00405400, FUN_0040be30, FUN_00705d38, FUN_00705d48, FUN_007c32ec, FUN_007ca418, FUN_00863e74, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectMyDelayExecuteState(const state: String; ftime: Float) */

void __stdcall GameObjectMyDelayExecuteState(char *state,float ftime)

{
  undefined1 *puVar1;
  char cVar2;
  int iVar3;
  undefined4 uVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *puStack_10;
  undefined4 local_8;
  
  puStack_10 = &stack0xfffffffc;
  local_8 = 0;
  puStack_14 = &LAB_0064abae;
  uStack_18 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_18;
  GetDMScriptRoot();
  cVar2 = FUN_00705d48();
  if (cVar2 != '\0') {
    GetDMScriptRoot();
    iVar3 = FUN_00705d38();
    if (iVar3 != 0) {
      if (*(float *)(iVar3 + 0x178) < 0.0) {
        FUN_007ca418(iVar3,state);
      }
      else {
        uVar4 = FUN_007c32ec(iVar3);
        FUN_00863e74(uVar4,*(int *)(iVar3 + 0x17c) + -1,&local_8);
        cVar2 = FUN_0040be30(local_8,state);
        if (cVar2 == '\0') {
          FUN_007ca418(iVar3,state);
        }
      }
    }
  }
  puVar1 = puStack_10;
  *in_FS_OFFSET = uStack_18;
  puStack_10 = &LAB_0064abb5;
  puStack_14 = (undefined1 *)0x64abad;
  FUN_00405400(&local_8,uStack_18,puVar1);
  return;
}


// ====================================================================== //
// addr:      00650b08
// name:      GameObjectMyDoRayCastNormalize
// signature: DWS-native: procedure GameObjectMyDoRayCastNormalize(const useanimation: Boolean)
// body_size: 56
// callers (0): (none)
// callees (5): FUN_00705d38, FUN_00705d48, FUN_007c772c, FUN_007cef80, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectMyDoRayCastNormalize(const useanimation: Boolean) */

void __stdcall GameObjectMyDoRayCastNormalize(bool useanimation)

{
  char cVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    FUN_00705d38();
    uVar2 = FUN_007c772c();
    GetDMScriptRoot();
    uVar3 = FUN_00705d38();
    FUN_007cef80(uVar3,uVar2,useanimation);
  }
  return;
}


// ====================================================================== //
// addr:      00650708
// name:      GameObjectMyDoRayCastTerrain
// signature: DWS-native: procedure GameObjectMyDoRayCastTerrain
// body_size: 49
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007cba68, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectMyDoRayCastTerrain */

void __stdcall GameObjectMyDoRayCastTerrain(void)

{
  char cVar1;
  int iVar2;
  undefined4 uVar3;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    *(undefined1 *)(iVar2 + 0x15c) = 0;
    GetDMScriptRoot();
    uVar3 = FUN_00705d38();
    FUN_007cba68(uVar3,1);
  }
  return;
}


// ====================================================================== //
// addr:      0064b04c
// name:      GameObjectMyExecuteState
// signature: DWS-native: procedure GameObjectMyExecuteState(const state: String)
// body_size: 84
// callers (0): (none)
// callees (6): FUN_00405400, FUN_00405498, FUN_00705d38, FUN_00705d48, FUN_007ca310, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectMyExecuteState(const state: String) */

void __stdcall GameObjectMyExecuteState(char *state)

{
  undefined1 *puVar1;
  char cVar2;
  undefined4 uVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  puStack_c = &stack0xfffffffc;
  local_8 = 0;
  puStack_10 = &LAB_0064b0a0;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  FUN_00405498(&local_8,state);
  GetDMScriptRoot();
  cVar2 = FUN_00705d48();
  if (cVar2 != '\0') {
    GetDMScriptRoot();
    uVar3 = FUN_00705d38();
    FUN_007ca310(uVar3,local_8);
  }
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_0064b0a7;
  puStack_10 = (undefined1 *)0x64b09f;
  FUN_00405400(&local_8,uStack_14,puVar1);
  return;
}


// ====================================================================== //
// addr:      0065073c
// name:      GameObjectMyFriendCollidedObjectsExecState
// signature: DWS-native: procedure GameObjectMyFriendCollidedObjectsExecState(collidedtag: Integer; const state: String)
// body_size: 280
// callers (0): (none)
// callees (12): FUN_00405400, FUN_0040be30, FUN_00705d38, FUN_00705d48, FUN_0078eb78, FUN_007c7eac, FUN_007ca4f8, FUN_007ce3c0, ... +4 more
// ====================================================================== //


/* DWS-native: procedure GameObjectMyFriendCollidedObjectsExecState(collidedtag: Integer; const
   state: String) */

void __stdcall GameObjectMyFriendCollidedObjectsExecState(int collidedtag,char *state)

{
  int iVar1;
  undefined1 *puVar2;
  char cVar3;
  int iVar4;
  undefined4 uVar5;
  int iVar6;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_28;
  undefined1 *puStack_24;
  undefined1 *puStack_20;
  undefined4 local_10;
  int local_c;
  undefined4 local_8;
  
  puStack_20 = &stack0xfffffffc;
  local_10 = 0;
  puStack_24 = &LAB_00650854;
  uStack_28 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_28;
  local_8 = 0xffffffff;
  GetDMScriptRoot();
  cVar3 = FUN_00705d48();
  if (cVar3 != '\0') {
    GetDMScriptRoot();
    iVar4 = FUN_00705d38();
    local_c = *(int *)(iVar4 + 0xa8);
    GetDMScriptRoot();
    FUN_00705d38();
    iVar4 = FUN_007ce3c0();
    iVar4 = iVar4 + -1;
    if (-1 < iVar4) {
      do {
        GetDMScriptRoot();
        uVar5 = FUN_00705d38();
        iVar6 = FUN_007ce3cc(uVar5,iVar4);
        iVar1 = *(int *)(iVar6 + 0xa8);
        cVar3 = FUN_007c7eac(iVar6);
        if ((cVar3 != '\0') && (*(int *)(iVar6 + 0x170) == collidedtag)) {
          if (iVar1 != local_c) {
            cVar3 = FUN_0078eb78(local_c,iVar1);
            if (cVar3 == '\0') goto LAB_00650834;
          }
          FUN_00863e74(*(undefined4 *)(*(int *)(*(int *)(iVar6 + 200) + 0x28) + 0x10),local_8,
                       &local_10);
          cVar3 = FUN_0040be30(local_10,state);
          if (cVar3 == '\0') {
            local_8 = FUN_00863c3c(*(undefined4 *)(*(int *)(*(int *)(iVar6 + 200) + 0x28) + 0x10),
                                   state);
            FUN_007ca4f8(iVar6,local_8);
          }
          else {
            FUN_007ca4f8(iVar6,local_8);
          }
        }
LAB_00650834:
        iVar4 = iVar4 + -1;
      } while (iVar4 != -1);
    }
  }
  puVar2 = puStack_20;
  *in_FS_OFFSET = uStack_28;
  puStack_20 = &LAB_0065085b;
  puStack_24 = (undefined1 *)0x650853;
  FUN_00405400(&local_10,uStack_28,puVar2);
  return;
}


// ====================================================================== //
// addr:      00646fbc
// name:      GameObjectMyLift
// signature: DWS-native: procedure GameObjectMyLift(distance: Float)
// body_size: 39
// callers (0): (none)
// callees (4): FUN_004cacac, FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectMyLift(distance: Float) */

void __stdcall GameObjectMyLift(float distance)

{
  char cVar1;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    FUN_00705d38();
    FUN_004cacac();
  }
  return;
}


// ====================================================================== //
// addr:      00647004
// name:      GameObjectMyMove
// signature: DWS-native: procedure GameObjectMyMove(distance: Float)
// body_size: 39
// callers (0): (none)
// callees (4): FUN_004cacd4, FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectMyMove(distance: Float) */

void __stdcall GameObjectMyMove(float distance)

{
  char cVar1;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    FUN_00705d38();
    FUN_004cacd4();
  }
  return;
}


// ====================================================================== //
// addr:      006470a4
// name:      GameObjectMyMoveAround
// signature: DWS-native: procedure GameObjectMyMoveAround(pitchdelta: Float; turndelta: Float; anx: Float; any: Float; anz: Float)
// body_size: 71
// callers (0): (none)
// callees (5): FUN_004a21e8, FUN_00705d38, FUN_00705d48, FUN_007cca84, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectMyMoveAround(pitchdelta: Float; turndelta: Float; anx: Float;
   any: Float; anz: Float) */

void __stdcall
GameObjectMyMoveAround(float pitchdelta,float turndelta,float anx,float any,float anz)

{
  char cVar1;
  undefined4 uVar2;
  undefined4 extraout_ECX;
  undefined1 local_14 [16];
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    FUN_004a21e8(local_14);
    GetDMScriptRoot();
    uVar2 = FUN_00705d38();
    FUN_007cca84(uVar2,local_14,extraout_ECX,turndelta,pitchdelta);
  }
  return;
}


// ====================================================================== //
// addr:      00652edc
// name:      GameObjectMyParentToChild
// signature: DWS-native: procedure GameObjectMyParentToChild(const togohandle: Integer)
// body_size: 281
// callers (0): (none)
// callees (13): FUN_004c9df0, FUN_0056a364, FUN_00705d38, FUN_00705d48, FUN_00706090, FUN_007101ec, FUN_0078ed30, FUN_007ced34, ... +5 more
// ====================================================================== //


/* DWS-native: procedure GameObjectMyParentToChild(const togohandle: Integer) */

void __stdcall GameObjectMyParentToChild(int togohandle)

{
  int iVar1;
  char cVar2;
  int *piVar3;
  undefined4 uVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  
  GetDMScriptRoot();
  cVar2 = FUN_00705d48();
  if (cVar2 != '\0') {
    GetDMScriptRoot();
    piVar3 = (int *)FUN_00705d38();
    uVar4 = GetDMScriptRoot();
    iVar5 = FUN_00706090(uVar4,togohandle);
    if ((piVar3 != (int *)0x0) && (iVar5 != 0)) {
      FUN_007ced58(piVar3);
      iVar1 = piVar3[0x5d];
      (**(code **)(*piVar3 + 0x84))(piVar3,iVar5);
      iVar6 = GetDMScriptRoot();
      iVar6 = FUN_007101ec(*(undefined4 *)(iVar6 + 0x4c));
      iVar6 = *(int *)(*(int *)(*(int *)(iVar6 + 0x34) + 0xb0) + 400);
      if ((0 < iVar1) && (iVar1 < *(int *)(iVar6 + 0xc))) {
        iVar7 = FUN_0089df30(iVar6,iVar1);
        if (iVar7 == 0) {
          FUN_0089e030(iVar6,iVar1,piVar3);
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
      if (*(int *)(*(int *)(*(int *)(iVar5 + 0xa4) + 0xa0) + 0x1b8) !=
          *(int *)(*(int *)(piVar3[0x29] + 0xa0) + 0x1b8)) {
        FUN_0056a364();
      }
      FUN_004c9df0(piVar3,1);
      FUN_007cfda0(iVar5);
    }
  }
  return;
}


// ====================================================================== //
// addr:      00647130
// name:      GameObjectMyPitch
// signature: DWS-native: procedure GameObjectMyPitch(angle: Float)
// body_size: 39
// callers (0): (none)
// callees (4): FUN_004cb0c8, FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectMyPitch(angle: Float) */

void __stdcall GameObjectMyPitch(float angle)

{
  char cVar1;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    FUN_00705d38();
    FUN_004cb0c8();
  }
  return;
}


// ====================================================================== //
// addr:      00647340
// name:      GameObjectMyPointTo
// signature: DWS-native: procedure GameObjectMyPointTo(px: Float; py: Float; pz: Float; upx: Float; upy: Float; upz: Float)
// body_size: 89
// callers (0): (none)
// callees (5): FUN_004a21e8, FUN_004cb614, FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectMyPointTo(px: Float; py: Float; pz: Float; upx: Float; upy:
   Float; upz: Float) */

void __stdcall GameObjectMyPointTo(float px,float py,float pz,float upx,float upy,float upz)

{
  char cVar1;
  undefined4 uVar2;
  undefined1 local_24 [16];
  undefined1 local_14 [16];
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    FUN_004a21e8(local_14);
    FUN_004a21e8(local_24);
    GetDMScriptRoot();
    uVar2 = FUN_00705d38();
    FUN_004cb614(uVar2,local_24,local_14);
  }
  return;
}


// ====================================================================== //
// addr:      00647248
// name:      GameObjectMyResetAndPitchTurnRoll
// signature: DWS-native: procedure GameObjectMyResetAndPitchTurnRoll(degx: Float; degy: Float; degz: Float)
// body_size: 45
// callers (0): (none)
// callees (4): FUN_004cadb4, FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectMyResetAndPitchTurnRoll(degx: Float; degy: Float; degz: Float) */

void __stdcall GameObjectMyResetAndPitchTurnRoll(float degx,float degy,float degz)

{
  char cVar1;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    FUN_00705d38();
    FUN_004cadb4();
  }
  return;
}


// ====================================================================== //
// addr:      0065307c
// name:      GameObjectMyResetDirUp
// signature: DWS-native: procedure GameObjectMyResetDirUp
// body_size: 91
// callers (0): (none)
// callees (5): FUN_00705d38, FUN_00705d48, FUN_00846754, FUN_00890cd0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectMyResetDirUp */

void __stdcall GameObjectMyResetDirUp(void)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    cVar1 = FUN_00846754(*(int *)(iVar2 + 200),*(undefined4 *)(*(int *)(iVar2 + 200) + 0x44));
    if (cVar1 != '\0') {
      FUN_00890cd0(*(undefined4 *)(iVar2 + 0x48),*(int *)(*(int *)(iVar2 + 200) + 0x44) + 0xc);
      FUN_00890cd0(*(undefined4 *)(iVar2 + 0x4c),*(int *)(*(int *)(iVar2 + 200) + 0x44) + 0x1c);
    }
  }
  return;
}


// ====================================================================== //
// addr:      00647208
// name:      GameObjectMyResetRotations
// signature: DWS-native: procedure GameObjectMyResetRotations()
// body_size: 30
// callers (0): (none)
// callees (4): FUN_004cad30, FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectMyResetRotations() */

void __stdcall GameObjectMyResetRotations(void)

{
  char cVar1;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    FUN_00705d38();
    FUN_004cad30();
  }
  return;
}


// ====================================================================== //
// addr:      00647178
// name:      GameObjectMyRoll
// signature: DWS-native: procedure GameObjectMyRoll(angle: Float)
// body_size: 39
// callers (0): (none)
// callees (4): FUN_004cb27c, FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectMyRoll(angle: Float) */

void __stdcall GameObjectMyRoll(float angle)

{
  char cVar1;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    FUN_00705d38();
    FUN_004cb27c();
  }
  return;
}


// ====================================================================== //
// addr:      006472a0
// name:      GameObjectMyRotateAbsolute
// signature: DWS-native: procedure GameObjectMyRotateAbsolute(rx: Float; ry: Float; rz: Float)
// body_size: 45
// callers (0): (none)
// callees (4): FUN_004caf54, FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectMyRotateAbsolute(rx: Float; ry: Float; rz: Float) */

void __stdcall GameObjectMyRotateAbsolute(float rx,float ry,float rz)

{
  char cVar1;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    FUN_00705d38();
    FUN_004caf54();
  }
  return;
}


// ====================================================================== //
// addr:      0064f434
// name:      GameObjectMySetFBFrameAnimation
// signature: DWS-native: procedure GameObjectMySetFBFrameAnimation(const frameanimationname: String; randomoffsetframeanimation: Boolean)
// body_size: 45
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_0086fd08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectMySetFBFrameAnimation(const frameanimationname: String;
   randomoffsetframeanimation: Boolean) */

void __stdcall
GameObjectMySetFBFrameAnimation(char *frameanimationname,bool randomoffsetframeanimation)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    FUN_0086fd08(*(undefined4 *)(iVar2 + 0xd4),frameanimationname);
  }
  return;
}


// ====================================================================== //
// addr:      0064f3d4
// name:      GameObjectMySetFrameAnimation
// signature: DWS-native: procedure GameObjectMySetFrameAnimation(const frameanimationname: String; randomoffsetframeanimation: Boolean)
// body_size: 50
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_0086fcb0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectMySetFrameAnimation(const frameanimationname: String;
   randomoffsetframeanimation: Boolean) */

void __stdcall
GameObjectMySetFrameAnimation(char *frameanimationname,bool randomoffsetframeanimation)

{
  char cVar1;
  int iVar2;
  undefined4 uVar3;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    uVar3 = 1;
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    FUN_0086fcb0(*(undefined4 *)(iVar2 + 0xd4),frameanimationname,randomoffsetframeanimation,uVar3);
  }
  return;
}


// ====================================================================== //
// addr:      00648d14
// name:      GameObjectMySetupRotatingToDirection
// signature: DWS-native: function GameObjectMySetupRotatingToDirection(dirx, diry, dirz: Float; const sturnleft: String; const sturnright: String; const sidle: String; fanimangle: Float; animtimeinterval: Integer; fminturnangle: Float; busecycles: Boolean): Boolean
// body_size: 386
// callers (0): (none)
// callees (9): FUN_00405454, FUN_004a67b8, FUN_004a6a6c, FUN_00705d38, FUN_00705d48, FUN_007d2570, FUN_007d2678, FUN_007d2788, ... +1 more
// ====================================================================== //


/* DWS-native: function GameObjectMySetupRotatingToDirection(dirx, diry, dirz: Float; const
   sturnleft: String; const sturnright: String; const sidle: String; fanimangle: Float;
   animtimeinterval: Integer; fminturnangle: Float; busecycles: Boolean): Boolean */

bool __stdcall
GameObjectMySetupRotatingToDirection
          (float dirx,float diry,float dirz,char *sturnleft,char *sturnright,char *sidle,
          float fanimangle,int animtimeinterval,float fminturnangle,bool busecycles)

{
  float fVar1;
  char cVar2;
  int iVar3;
  int iVar4;
  bool bVar5;
  float10 in_ST1;
  
  bVar5 = false;
  GetDMScriptRoot();
  cVar2 = FUN_00705d48();
  if (cVar2 != '\0') {
    GetDMScriptRoot();
    iVar3 = FUN_00705d38();
    iVar4 = *(int *)(iVar3 + 0xcc);
    *(float *)(iVar4 + 0x80) = dirx;
    *(float *)(iVar4 + 0x84) = diry;
    *(float *)(iVar4 + 0x88) = dirz;
    FUN_007d2570(iVar4,3);
    FUN_004a67b8();
    fVar1 = *(float *)PTR_DAT_008fcb40;
    bVar5 = fminturnangle <= (float)(in_ST1 * (float10)fVar1);
    if (bVar5) {
      cVar2 = FUN_007d2678(*(undefined4 *)(iVar3 + 0xcc),3);
      if (cVar2 == '\0') {
        FUN_00405454(*(int *)(iVar3 + 0xcc) + 0x4c,sturnright);
      }
      else {
        FUN_00405454(*(int *)(iVar3 + 0xcc) + 0x4c,sturnleft);
      }
      FUN_00405454(*(int *)(iVar3 + 0xcc) + 0x50,sidle);
      if (busecycles) {
        *(byte *)(*(int *)(iVar3 + 0xcc) + 0x49) = *(byte *)(*(int *)(iVar3 + 0xcc) + 0x49) | 1;
      }
      else {
        *(byte *)(*(int *)(iVar3 + 0xcc) + 0x49) = *(byte *)(*(int *)(iVar3 + 0xcc) + 0x49) & 0xfe;
      }
      if (animtimeinterval < 1) {
        animtimeinterval = 1000;
      }
      iVar4 = FUN_004a6a6c();
      iVar4 = iVar4 + -1;
      if (iVar4 < 1) {
        iVar4 = 1;
      }
      iVar3 = *(int *)(iVar3 + 0xcc);
      *(float *)(iVar3 + 0x38) =
           ((float)*(int *)(iVar3 + 0x34) * (float)(in_ST1 * (float10)fVar1)) /
           (float)(animtimeinterval * iVar4);
      *(int *)(iVar3 + 0x128) = iVar4;
      FUN_007d2788(iVar3,CONCAT31((int3)((uint)iVar3 >> 8),3));
    }
  }
  return bVar5;
}


// ====================================================================== //
// addr:      00648ea4
// name:      GameObjectMySetupRotatingToTarget
// signature: DWS-native: function GameObjectMySetupRotatingToTarget(posx, posy, posz: Float; const sturnleft: String; const sturnright: String; const sidle: String; fanimangle: Float; animtimeinterval: Integer; fminturnangle: Float; busecycles: Boolean): Boolean
// body_size: 386
// callers (0): (none)
// callees (9): FUN_00405454, FUN_004a67b8, FUN_004a6a6c, FUN_00705d38, FUN_00705d48, FUN_007d2570, FUN_007d2678, FUN_007d2788, ... +1 more
// ====================================================================== //


/* DWS-native: function GameObjectMySetupRotatingToTarget(posx, posy, posz: Float; const sturnleft:
   String; const sturnright: String; const sidle: String; fanimangle: Float; animtimeinterval:
   Integer; fminturnangle: Float; busecycles: Boolean): Boolean */

bool __stdcall
GameObjectMySetupRotatingToTarget
          (float posx,float posy,float posz,char *sturnleft,char *sturnright,char *sidle,
          float fanimangle,int animtimeinterval,float fminturnangle,bool busecycles)

{
  float fVar1;
  char cVar2;
  int iVar3;
  int iVar4;
  bool bVar5;
  float10 in_ST1;
  
  bVar5 = false;
  GetDMScriptRoot();
  cVar2 = FUN_00705d48();
  if (cVar2 != '\0') {
    GetDMScriptRoot();
    iVar3 = FUN_00705d38();
    iVar4 = *(int *)(iVar3 + 0xcc);
    *(float *)(iVar4 + 0x8c) = posx;
    *(float *)(iVar4 + 0x90) = posy;
    *(float *)(iVar4 + 0x94) = posz;
    FUN_007d2570(iVar4,2);
    FUN_004a67b8();
    fVar1 = *(float *)PTR_DAT_008fcb40;
    bVar5 = fminturnangle <= (float)(in_ST1 * (float10)fVar1);
    if (bVar5) {
      cVar2 = FUN_007d2678(*(undefined4 *)(iVar3 + 0xcc),2);
      if (cVar2 == '\0') {
        FUN_00405454(*(int *)(iVar3 + 0xcc) + 0x4c,sturnright);
      }
      else {
        FUN_00405454(*(int *)(iVar3 + 0xcc) + 0x4c,sturnleft);
      }
      FUN_00405454(*(int *)(iVar3 + 0xcc) + 0x50,sidle);
      if (busecycles) {
        *(byte *)(*(int *)(iVar3 + 0xcc) + 0x49) = *(byte *)(*(int *)(iVar3 + 0xcc) + 0x49) | 1;
      }
      else {
        *(byte *)(*(int *)(iVar3 + 0xcc) + 0x49) = *(byte *)(*(int *)(iVar3 + 0xcc) + 0x49) & 0xfe;
      }
      if (animtimeinterval < 1) {
        animtimeinterval = 1000;
      }
      iVar4 = FUN_004a6a6c();
      iVar4 = iVar4 + -1;
      if (iVar4 < 1) {
        iVar4 = 1;
      }
      iVar3 = *(int *)(iVar3 + 0xcc);
      *(float *)(iVar3 + 0x38) =
           ((float)*(int *)(iVar3 + 0x34) * (float)(in_ST1 * (float10)fVar1)) /
           (float)(animtimeinterval * iVar4);
      *(int *)(iVar3 + 0x128) = iVar4;
      FUN_007d2788(iVar3,CONCAT31((int3)((uint)iVar3 >> 8),2));
    }
  }
  return bVar5;
}


// ====================================================================== //
// addr:      006472f8
// name:      GameObjectMySlide
// signature: DWS-native: procedure GameObjectMySlide(distance: Float)
// body_size: 39
// callers (0): (none)
// callees (4): FUN_004cacfc, FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectMySlide(distance: Float) */

void __stdcall GameObjectMySlide(float distance)

{
  char cVar1;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    FUN_00705d38();
    FUN_004cacfc();
  }
  return;
}


// ====================================================================== //
// addr:      0064f4ec
// name:      GameObjectMySwitchToAnimationCycles
// signature: DWS-native: procedure GameObjectMySwitchToAnimationCycles(const name: String; randomcycles: Boolean; randomframe: Boolean)
// body_size: 83
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_0086fb08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectMySwitchToAnimationCycles(const name: String; randomcycles:
   Boolean; randomframe: Boolean) */

void __stdcall GameObjectMySwitchToAnimationCycles(char *name,bool randomcycles,bool randomframe)

{
  char cVar1;
  uint uVar2;
  int iVar3;
  undefined4 uVar4;
  byte local_5;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    if (randomcycles) {
      uVar4 = 2;
    }
    else {
      uVar4 = 1;
    }
    if (randomframe) {
      local_5 = 2;
    }
    else {
      local_5 = 1;
    }
    uVar2 = (uint)local_5;
    GetDMScriptRoot();
    iVar3 = FUN_00705d38();
    FUN_0086fb08(*(undefined4 *)(iVar3 + 0xd4),name,uVar4,uVar2);
  }
  return;
}


// ====================================================================== //
// addr:      0064f910
// name:      GameObjectMySwitchToAnimationCyclesBlend
// signature: DWS-native: procedure GameObjectMySwitchToAnimationCyclesBlend(const name: String; const randomcycles, randomframe: Boolean; const minframeblend, maxframeblend: Integer)
// body_size: 156
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_0086fb08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectMySwitchToAnimationCyclesBlend(const name: String; const
   randomcycles, randomframe: Boolean; const minframeblend, maxframeblend: Integer) */

void __stdcall
GameObjectMySwitchToAnimationCyclesBlend
          (char *name,bool randomcycles,bool randomframe,int minframeblend,int maxframeblend)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  char cVar4;
  int iVar5;
  undefined4 uVar6;
  undefined1 local_5;
  
  GetDMScriptRoot();
  cVar4 = FUN_00705d48();
  if (cVar4 != '\0') {
    if (randomcycles) {
      uVar6 = 2;
    }
    else {
      uVar6 = 1;
    }
    if (randomframe) {
      local_5 = 2;
    }
    else {
      local_5 = 1;
    }
    GetDMScriptRoot();
    iVar5 = FUN_00705d38();
    iVar1 = *(int *)(iVar5 + 0xa4);
    uVar2 = *(undefined4 *)(iVar1 + 0xc4);
    uVar3 = *(undefined4 *)(iVar1 + 0xc0);
    *(int *)(iVar1 + 0xc4) = minframeblend;
    *(int *)(iVar1 + 0xc0) = maxframeblend;
    FUN_0086fb08(*(undefined4 *)(iVar5 + 0xd4),name,uVar6,CONCAT31((int3)((uint)iVar1 >> 8),local_5)
                );
    iVar1 = *(int *)(iVar5 + 0xa4);
    *(undefined4 *)(iVar1 + 0xc4) = uVar2;
    *(undefined4 *)(iVar1 + 0xc0) = uVar3;
  }
  return;
}


// ====================================================================== //
// addr:      0064fcec
// name:      GameObjectMySwitchToAnimationCyclesBlendDefault
// signature: DWS-native: procedure GameObjectMySwitchToAnimationCyclesBlendDefault(const name: String; const minframeblend, maxframeblend: Integer)
// body_size: 117
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_0086fb08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectMySwitchToAnimationCyclesBlendDefault(const name: String; const
   minframeblend, maxframeblend: Integer) */

void __stdcall
GameObjectMySwitchToAnimationCyclesBlendDefault(char *name,int minframeblend,int maxframeblend)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  char cVar4;
  int iVar5;
  
  GetDMScriptRoot();
  cVar4 = FUN_00705d48();
  if (cVar4 != '\0') {
    GetDMScriptRoot();
    iVar5 = FUN_00705d38();
    iVar1 = *(int *)(iVar5 + 0xa4);
    uVar2 = *(undefined4 *)(iVar1 + 0xc4);
    uVar3 = *(undefined4 *)(iVar1 + 0xc0);
    *(int *)(iVar1 + 0xc4) = minframeblend;
    *(int *)(iVar1 + 0xc0) = maxframeblend;
    FUN_0086fb08(*(undefined4 *)(iVar5 + 0xd4),name,0,0);
    iVar1 = *(int *)(iVar5 + 0xa4);
    *(undefined4 *)(iVar1 + 0xc4) = uVar2;
    *(undefined4 *)(iVar1 + 0xc0) = uVar3;
  }
  return;
}


// ====================================================================== //
// addr:      0064f700
// name:      GameObjectMySwitchToAnimationCyclesDefault
// signature: DWS-native: procedure GameObjectMySwitchToAnimationCyclesDefault(const name: String)
// body_size: 49
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_0086fb08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectMySwitchToAnimationCyclesDefault(const name: String) */

void __stdcall GameObjectMySwitchToAnimationCyclesDefault(char *name)

{
  char cVar1;
  int iVar2;
  undefined4 uVar3;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    uVar3 = 0;
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    FUN_0086fb08(*(undefined4 *)(iVar2 + 0xd4),name,0,uVar3);
  }
  return;
}


// ====================================================================== //
// addr:      0064f668
// name:      GameObjectMySwitchToFBAnimationCycles
// signature: DWS-native: procedure GameObjectMySwitchToFBAnimationCycles(const name: String; randomcycles: Boolean; randomframe: Boolean)
// body_size: 83
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_0086f770, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectMySwitchToFBAnimationCycles(const name: String; randomcycles:
   Boolean; randomframe: Boolean) */

void __stdcall GameObjectMySwitchToFBAnimationCycles(char *name,bool randomcycles,bool randomframe)

{
  char cVar1;
  uint uVar2;
  int iVar3;
  undefined4 uVar4;
  byte local_5;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    if (randomcycles) {
      uVar4 = 2;
    }
    else {
      uVar4 = 1;
    }
    if (randomframe) {
      local_5 = 2;
    }
    else {
      local_5 = 1;
    }
    uVar2 = (uint)local_5;
    GetDMScriptRoot();
    iVar3 = FUN_00705d38();
    FUN_0086f770(*(undefined4 *)(iVar3 + 0xd4),name,uVar4,uVar2);
  }
  return;
}


// ====================================================================== //
// addr:      0064fa3c
// name:      GameObjectMySwitchToFBAnimationCyclesBlend
// signature: DWS-native: procedure GameObjectMySwitchToFBAnimationCyclesBlend(const name: String; const randomcycles, randomframe: Boolean; const minframeblend, maxframeblend: Integer)
// body_size: 156
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_0086f770, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectMySwitchToFBAnimationCyclesBlend(const name: String; const
   randomcycles, randomframe: Boolean; const minframeblend, maxframeblend: Integer) */

void __stdcall
GameObjectMySwitchToFBAnimationCyclesBlend
          (char *name,bool randomcycles,bool randomframe,int minframeblend,int maxframeblend)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  char cVar4;
  int iVar5;
  undefined4 uVar6;
  undefined1 local_5;
  
  GetDMScriptRoot();
  cVar4 = FUN_00705d48();
  if (cVar4 != '\0') {
    if (randomcycles) {
      uVar6 = 2;
    }
    else {
      uVar6 = 1;
    }
    if (randomframe) {
      local_5 = 2;
    }
    else {
      local_5 = 1;
    }
    GetDMScriptRoot();
    iVar5 = FUN_00705d38();
    iVar1 = *(int *)(iVar5 + 0xa4);
    uVar2 = *(undefined4 *)(iVar1 + 0xc4);
    uVar3 = *(undefined4 *)(iVar1 + 0xc0);
    *(int *)(iVar1 + 0xc4) = minframeblend;
    *(int *)(iVar1 + 0xc0) = maxframeblend;
    FUN_0086f770(*(undefined4 *)(iVar5 + 0xd4),name,uVar6,CONCAT31((int3)((uint)iVar1 >> 8),local_5)
                );
    iVar1 = *(int *)(iVar5 + 0xa4);
    *(undefined4 *)(iVar1 + 0xc4) = uVar2;
    *(undefined4 *)(iVar1 + 0xc0) = uVar3;
  }
  return;
}


// ====================================================================== //
// addr:      0064fdd4
// name:      GameObjectMySwitchToFBAnimationCyclesBlendDefault
// signature: DWS-native: procedure GameObjectMySwitchToFBAnimationCyclesBlendDefault(const name: String; const minframeblend, maxframeblend: Integer)
// body_size: 117
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_0086f770, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectMySwitchToFBAnimationCyclesBlendDefault(const name: String; const
   minframeblend, maxframeblend: Integer) */

void __stdcall
GameObjectMySwitchToFBAnimationCyclesBlendDefault(char *name,int minframeblend,int maxframeblend)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  char cVar4;
  int iVar5;
  
  GetDMScriptRoot();
  cVar4 = FUN_00705d48();
  if (cVar4 != '\0') {
    GetDMScriptRoot();
    iVar5 = FUN_00705d38();
    iVar1 = *(int *)(iVar5 + 0xa4);
    uVar2 = *(undefined4 *)(iVar1 + 0xc4);
    uVar3 = *(undefined4 *)(iVar1 + 0xc0);
    *(int *)(iVar1 + 0xc4) = minframeblend;
    *(int *)(iVar1 + 0xc0) = maxframeblend;
    FUN_0086f770(*(undefined4 *)(iVar5 + 0xd4),name,0,0);
    iVar1 = *(int *)(iVar5 + 0xa4);
    *(undefined4 *)(iVar1 + 0xc4) = uVar2;
    *(undefined4 *)(iVar1 + 0xc0) = uVar3;
  }
  return;
}


// ====================================================================== //
// addr:      0064f7c8
// name:      GameObjectMySwitchToFBAnimationCyclesDefault
// signature: DWS-native: procedure GameObjectMySwitchToFBAnimationCyclesDefault(const name: String)
// body_size: 49
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_0086f770, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectMySwitchToFBAnimationCyclesDefault(const name: String) */

void __stdcall GameObjectMySwitchToFBAnimationCyclesDefault(char *name)

{
  char cVar1;
  int iVar2;
  undefined4 uVar3;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    uVar3 = 0;
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    FUN_0086f770(*(undefined4 *)(iVar2 + 0xd4),name,0,uVar3);
  }
  return;
}


// ====================================================================== //
// addr:      0064f48c
// name:      GameObjectMySwitchToFrameAnimation
// signature: DWS-native: procedure GameObjectMySwitchToFrameAnimation(const frameanimationname: String; randomoffsetframeanimation: Boolean)
// body_size: 50
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_0086fc3c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectMySwitchToFrameAnimation(const frameanimationname: String;
   randomoffsetframeanimation: Boolean) */

void __stdcall
GameObjectMySwitchToFrameAnimation(char *frameanimationname,bool randomoffsetframeanimation)

{
  char cVar1;
  int iVar2;
  undefined4 uVar3;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    uVar3 = 1;
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    FUN_0086fc3c(*(undefined4 *)(iVar2 + 0xd4),frameanimationname,randomoffsetframeanimation,uVar3);
  }
  return;
}


// ====================================================================== //
// addr:      0064f824
// name:      GameObjectMySwitchToFrameAnimationBlend
// signature: DWS-native: procedure GameObjectMySwitchToFrameAnimationBlend(const name: String; const randomframe, smooth: Boolean; const minframeblend, maxframeblend: Integer)
// body_size: 120
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_0086fc3c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectMySwitchToFrameAnimationBlend(const name: String; const
   randomframe, smooth: Boolean; const minframeblend, maxframeblend: Integer) */

void __stdcall
GameObjectMySwitchToFrameAnimationBlend
          (char *name,bool randomframe,bool smooth,int minframeblend,int maxframeblend)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  char cVar4;
  int iVar5;
  
  GetDMScriptRoot();
  cVar4 = FUN_00705d48();
  if (cVar4 != '\0') {
    GetDMScriptRoot();
    iVar5 = FUN_00705d38();
    iVar1 = *(int *)(iVar5 + 0xa4);
    uVar2 = *(undefined4 *)(iVar1 + 0xc4);
    uVar3 = *(undefined4 *)(iVar1 + 0xc0);
    *(int *)(iVar1 + 0xc4) = minframeblend;
    *(int *)(iVar1 + 0xc0) = maxframeblend;
    FUN_0086fc3c(*(undefined4 *)(iVar5 + 0xd4),name,randomframe,
                 CONCAT31((int3)((uint)iVar1 >> 8),smooth));
    iVar1 = *(int *)(iVar5 + 0xa4);
    *(undefined4 *)(iVar1 + 0xc4) = uVar2;
    *(undefined4 *)(iVar1 + 0xc0) = uVar3;
  }
  return;
}


// ====================================================================== //
// addr:      006480d4
// name:      GameObjectMySwitchToState
// signature: DWS-native: procedure GameObjectMySwitchToState(const statename: String)
// body_size: 84
// callers (0): (none)
// callees (6): FUN_00405400, FUN_00405498, FUN_00705d38, FUN_00705d48, FUN_007ca2fc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectMySwitchToState(const statename: String) */

void __stdcall GameObjectMySwitchToState(char *statename)

{
  undefined1 *puVar1;
  char cVar2;
  undefined4 uVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  puStack_c = &stack0xfffffffc;
  local_8 = 0;
  puStack_10 = &LAB_00648128;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  FUN_00405498(&local_8,statename);
  GetDMScriptRoot();
  cVar2 = FUN_00705d48();
  if (cVar2 != '\0') {
    GetDMScriptRoot();
    uVar3 = FUN_00705d38();
    FUN_007ca2fc(uVar3,local_8);
  }
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_0064812f;
  puStack_10 = (undefined1 *)0x648127;
  FUN_00405400(&local_8,uStack_14,puVar1);
  return;
}


// ====================================================================== //
// addr:      0064f584
// name:      GameObjectMySwitchToTreeAnimationCycles
// signature: DWS-native: procedure GameObjectMySwitchToTreeAnimationCycles(const name: String; randomcycles: Boolean; randomframe: Boolean; randomfbcycles: Boolean; randomfbframe: Boolean)
// body_size: 123
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_0086f894, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectMySwitchToTreeAnimationCycles(const name: String; randomcycles:
   Boolean; randomframe: Boolean; randomfbcycles: Boolean; randomfbframe: Boolean) */

void __stdcall
GameObjectMySwitchToTreeAnimationCycles
          (char *name,bool randomcycles,bool randomframe,bool randomfbcycles,bool randomfbframe)

{
  char cVar1;
  uint uVar2;
  uint uVar3;
  uint uVar4;
  int iVar5;
  undefined4 uVar6;
  byte local_7;
  byte local_6;
  byte local_5;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    if (randomcycles) {
      uVar6 = 2;
    }
    else {
      uVar6 = 1;
    }
    if (randomframe) {
      local_5 = 2;
    }
    else {
      local_5 = 1;
    }
    if (randomfbcycles) {
      local_6 = 2;
    }
    else {
      local_6 = 1;
    }
    if (randomfbframe) {
      local_7 = 2;
    }
    else {
      local_7 = 1;
    }
    uVar2 = (uint)local_5;
    uVar3 = (uint)local_6;
    uVar4 = (uint)local_7;
    GetDMScriptRoot();
    iVar5 = FUN_00705d38();
    FUN_0086f894(*(undefined4 *)(iVar5 + 0xd4),name,uVar6,uVar4,uVar3,uVar2);
  }
  return;
}


// ====================================================================== //
// addr:      0064fb68
// name:      GameObjectMySwitchToTreeAnimationCyclesBlend
// signature: DWS-native: procedure GameObjectMySwitchToTreeAnimationCyclesBlend(const name: String; const randomcycles, randomframe, randomfbcycles, randomfbframe: Boolean; const minframeblend, maxframeblend: Integer)
// body_size: 200
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_0086f894, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectMySwitchToTreeAnimationCyclesBlend(const name: String; const
   randomcycles, randomframe, randomfbcycles, randomfbframe: Boolean; const minframeblend,
   maxframeblend: Integer) */

void __stdcall
GameObjectMySwitchToTreeAnimationCyclesBlend
          (char *name,bool randomcycles,bool randomframe,bool randomfbcycles,bool randomfbframe,
          int minframeblend,int maxframeblend)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  char cVar4;
  int iVar5;
  undefined3 uVar6;
  undefined4 uVar7;
  undefined1 local_7;
  undefined1 local_6;
  undefined1 local_5;
  
  GetDMScriptRoot();
  cVar4 = FUN_00705d48();
  if (cVar4 != '\0') {
    if (randomcycles) {
      uVar7 = 2;
    }
    else {
      uVar7 = 1;
    }
    if (randomframe) {
      local_5 = 2;
    }
    else {
      local_5 = 1;
    }
    if (randomfbcycles) {
      local_6 = 2;
    }
    else {
      local_6 = 1;
    }
    if (randomfbframe) {
      local_7 = 2;
    }
    else {
      local_7 = 1;
    }
    GetDMScriptRoot();
    iVar5 = FUN_00705d38();
    iVar1 = *(int *)(iVar5 + 0xa4);
    uVar2 = *(undefined4 *)(iVar1 + 0xc4);
    uVar3 = *(undefined4 *)(iVar1 + 0xc0);
    *(int *)(iVar1 + 0xc4) = minframeblend;
    *(int *)(iVar1 + 0xc0) = maxframeblend;
    uVar6 = (undefined3)((uint)iVar1 >> 8);
    FUN_0086f894(*(undefined4 *)(iVar5 + 0xd4),name,uVar7,CONCAT31(uVar6,local_7),
                 CONCAT31(uVar6,local_6),CONCAT31(uVar6,local_5));
    iVar1 = *(int *)(iVar5 + 0xa4);
    *(undefined4 *)(iVar1 + 0xc4) = uVar2;
    *(undefined4 *)(iVar1 + 0xc0) = uVar3;
  }
  return;
}


// ====================================================================== //
// addr:      0064febc
// name:      GameObjectMySwitchToTreeAnimationCyclesBlendDefault
// signature: DWS-native: procedure GameObjectMySwitchToTreeAnimationCyclesBlendDefault(const name: String; const minframeblend, maxframeblend: Integer)
// body_size: 121
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_0086f894, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectMySwitchToTreeAnimationCyclesBlendDefault(const name: String;
   const minframeblend, maxframeblend: Integer) */

void __stdcall
GameObjectMySwitchToTreeAnimationCyclesBlendDefault(char *name,int minframeblend,int maxframeblend)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  char cVar4;
  int iVar5;
  
  GetDMScriptRoot();
  cVar4 = FUN_00705d48();
  if (cVar4 != '\0') {
    GetDMScriptRoot();
    iVar5 = FUN_00705d38();
    iVar1 = *(int *)(iVar5 + 0xa4);
    uVar2 = *(undefined4 *)(iVar1 + 0xc4);
    uVar3 = *(undefined4 *)(iVar1 + 0xc0);
    *(int *)(iVar1 + 0xc4) = minframeblend;
    *(int *)(iVar1 + 0xc0) = maxframeblend;
    FUN_0086f894(*(undefined4 *)(iVar5 + 0xd4),name,0,0,0,0);
    iVar1 = *(int *)(iVar5 + 0xa4);
    *(undefined4 *)(iVar1 + 0xc4) = uVar2;
    *(undefined4 *)(iVar1 + 0xc0) = uVar3;
  }
  return;
}


// ====================================================================== //
// addr:      0064f760
// name:      GameObjectMySwitchToTreeAnimationCyclesDefault
// signature: DWS-native: procedure GameObjectMySwitchToTreeAnimationCyclesDefault(const name: String)
// body_size: 53
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_0086f894, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectMySwitchToTreeAnimationCyclesDefault(const name: String) */

void __stdcall GameObjectMySwitchToTreeAnimationCyclesDefault(char *name)

{
  char cVar1;
  int iVar2;
  undefined4 uVar3;
  undefined4 uVar4;
  undefined4 uVar5;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    uVar5 = 0;
    uVar4 = 0;
    uVar3 = 0;
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    FUN_0086f894(*(undefined4 *)(iVar2 + 0xd4),name,0,uVar3,uVar4,uVar5);
  }
  return;
}


// ====================================================================== //
// addr:      00646828
// name:      GameObjectMyTrackPointAdd
// signature: DWS-native: procedure GameObjectMyTrackPointAdd(x: Float; y: Float; z: Float)
// body_size: 90
// callers (0): (none)
// callees (6): FUN_004a2144, FUN_00705d38, FUN_00705d48, FUN_007d223c, FUN_007d5a40, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectMyTrackPointAdd(x: Float; y: Float; z: Float) */

void __stdcall GameObjectMyTrackPointAdd(float x,float y,float z)

{
  char cVar1;
  int iVar2;
  undefined1 local_10 [12];
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    FUN_004a2144(local_10);
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    FUN_007d5a40(*(undefined4 *)(iVar2 + 0xcc),local_10);
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    FUN_007d223c(*(undefined4 *)(iVar2 + 0xcc));
  }
  return;
}


// ====================================================================== //
// addr:      006467ac
// name:      GameObjectMyTrackPointClear
// signature: DWS-native: procedure GameObjectMyTrackPointClear()
// body_size: 88
// callers (0): (none)
// callees (5): FUN_00705d38, FUN_00705d48, FUN_007bfe68, FUN_007d5ac0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectMyTrackPointClear() */

void __stdcall GameObjectMyTrackPointClear(void)

{
  char cVar1;
  int iVar2;
  undefined4 uVar3;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    if (*(int *)(iVar2 + 0xac) != 0) {
      GetDMScriptRoot();
      uVar3 = FUN_00705d38();
      GetDMScriptRoot();
      iVar2 = FUN_00705d38();
      FUN_007bfe68(*(undefined4 *)(iVar2 + 0xac),uVar3);
    }
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    FUN_007d5ac0(*(undefined4 *)(iVar2 + 0xcc));
  }
  return;
}


// ====================================================================== //
// addr:      006468d0
// name:      GameObjectMyTrackPointInsert
// signature: DWS-native: procedure GameObjectMyTrackPointInsert(ind: Integer; x: Float; y: Float; z: Float)
// body_size: 93
// callers (0): (none)
// callees (6): FUN_004a2144, FUN_00705d38, FUN_00705d48, FUN_007d223c, FUN_007d5a50, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectMyTrackPointInsert(ind: Integer; x: Float; y: Float; z: Float) */

void __stdcall GameObjectMyTrackPointInsert(int ind,float x,float y,float z)

{
  char cVar1;
  int iVar2;
  undefined1 local_10 [12];
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    FUN_004a2144(local_10);
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    FUN_007d5a50(*(undefined4 *)(iVar2 + 0xcc),ind,local_10);
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    FUN_007d223c(*(undefined4 *)(iVar2 + 0xcc));
  }
  return;
}


// ====================================================================== //
// addr:      0064704c
// name:      GameObjectMyTranslate
// signature: DWS-native: procedure GameObjectMyTranslate(tx: Float; ty: Float; tz: Float)
// body_size: 45
// callers (0): (none)
// callees (4): FUN_004cc4b8, FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectMyTranslate(tx: Float; ty: Float; tz: Float) */

void __stdcall GameObjectMyTranslate(float tx,float ty,float tz)

{
  char cVar1;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    FUN_00705d38();
    FUN_004cc4b8();
  }
  return;
}


// ====================================================================== //
// addr:      006471c0
// name:      GameObjectMyTurn
// signature: DWS-native: procedure GameObjectMyTurn(angle: Float)
// body_size: 39
// callers (0): (none)
// callees (4): FUN_004cb434, FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectMyTurn(angle: Float) */

void __stdcall GameObjectMyTurn(float angle)

{
  char cVar1;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    FUN_00705d38();
    FUN_004cb434();
  }
  return;
}


// ====================================================================== //
// addr:      00646f2c
// name:      GameObjectMyVirtualMove
// signature: DWS-native: procedure GameObjectMyVirtualMove(distance: Float)
// body_size: 39
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007cca4c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectMyVirtualMove(distance: Float) */

void __stdcall GameObjectMyVirtualMove(float distance)

{
  char cVar1;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    FUN_00705d38();
    FUN_007cca4c();
  }
  return;
}


// ====================================================================== //
// addr:      00646f94
// name:      GameObjectMyVirtualTurn
// signature: DWS-native: procedure GameObjectMyVirtualTurn(angle: Float)
// body_size: 39
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007cca74, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectMyVirtualTurn(angle: Float) */

void __stdcall GameObjectMyVirtualTurn(float angle)

{
  char cVar1;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    FUN_00705d38();
    FUN_007cca74();
  }
  return;
}


// ====================================================================== //
// addr:      00646060
// name:      GetGameObjectMyAnimationControlerEnabled
// signature: DWS-native: function GetGameObjectMyAnimationControlerEnabled(): Boolean
// body_size: 39
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_0086ee24, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyAnimationControlerEnabled(): Boolean */

bool __stdcall GetGameObjectMyAnimationControlerEnabled(void)

{
  char cVar1;
  undefined1 uVar2;
  int iVar3;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar3 = FUN_00705d38();
    uVar2 = FUN_0086ee24(*(undefined4 *)(iVar3 + 0xd4));
    return (bool)uVar2;
  }
  return false;
}


// ====================================================================== //
// addr:      00645fec
// name:      GetGameObjectMyAnimationCycleName
// signature: DWS-native: function GetGameObjectMyAnimationCycleName(): String
// body_size: 58
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00705d38, FUN_00705d48, FUN_0086ee40, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyAnimationCycleName(): String */

char * __stdcall GetGameObjectMyAnimationCycleName(void)

{
  char cVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 == '\0') {
    pcVar3 = (char *)FUN_00405400(in_stack_00000004);
  }
  else {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    pcVar3 = (char *)FUN_0086ee40(*(undefined4 *)(iVar2 + 0xd4),in_stack_00000004);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      00649de8
// name:      GetGameObjectMyAnimationCyclesMode
// signature: DWS-native: function GetGameObjectMyAnimationCyclesMode(): String
// body_size: 61
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00705d38, FUN_00705d48, FUN_00846e74, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyAnimationCyclesMode(): String */

char * __stdcall GetGameObjectMyAnimationCyclesMode(void)

{
  char cVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 == '\0') {
    pcVar3 = (char *)FUN_00405400(in_stack_00000004);
  }
  else {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    pcVar3 = (char *)FUN_00846e74(CONCAT31((int3)((uint)*(int *)(iVar2 + 0xd4) >> 8),
                                           *(undefined1 *)(*(int *)(iVar2 + 0xd4) + 0x1c)),
                                  in_stack_00000004);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      00645dbc
// name:      GetGameObjectMyAnimationMode
// signature: DWS-native: function GetGameObjectMyAnimationMode(): String
// body_size: 59
// callers (0): (none)
// callees (5): FUN_00705d38, FUN_00705d48, FUN_007c7784, FUN_00846e1c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyAnimationMode(): String */

char * __stdcall GetGameObjectMyAnimationMode(void)

{
  char cVar1;
  undefined4 uVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 == '\0') {
    pcVar3 = (char *)FUN_00846e1c(0,in_stack_00000004);
  }
  else {
    GetDMScriptRoot();
    FUN_00705d38();
    uVar2 = FUN_007c7784();
    pcVar3 = (char *)FUN_00846e1c(uVar2,in_stack_00000004);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      0064a878
// name:      GetGameObjectMyArrowTargetEpsilonDistance
// signature: DWS-native: function GetGameObjectMyArrowTargetEpsilonDistance(): Float
// body_size: 45
// callers (0): (none)
// callees (3): FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyArrowTargetEpsilonDistance(): Float */

float __stdcall GetGameObjectMyArrowTargetEpsilonDistance(void)

{
  float fVar1;
  int iVar2;
  
  GetDMScriptRoot();
  fVar1 = (float)FUN_00705d48();
  if (SUB41(fVar1,0) != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    fVar1 = *(float *)(*(int *)(iVar2 + 0xcc) + 0xd8);
  }
  return fVar1;
}


// ====================================================================== //
// addr:      0064daf8
// name:      GetGameObjectMyAutoOffset
// signature: DWS-native: function GetGameObjectMyAutoOffset(): Boolean
// body_size: 36
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007ca824, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyAutoOffset(): Boolean */

bool __stdcall GetGameObjectMyAutoOffset(void)

{
  char cVar1;
  undefined1 unaff_BL;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    FUN_00705d38();
    unaff_BL = FUN_007ca824();
  }
  return (bool)unaff_BL;
}


// ====================================================================== //
// addr:      0064840c
// name:      GetGameObjectMyBaseName
// signature: DWS-native: function GetGameObjectMyBaseName(): String
// body_size: 52
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00705d38, FUN_00705d48, FUN_007c7db8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyBaseName(): String */

char * __stdcall GetGameObjectMyBaseName(void)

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
    pcVar3 = (char *)FUN_007c7db8(uVar2,in_stack_00000004);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      0064d0e4
// name:      GetGameObjectMyBoolValue
// signature: DWS-native: function GetGameObjectMyBoolValue(const key: String): Boolean
// body_size: 48
// callers (0): (none)
// callees (5): FUN_00705d38, FUN_00705d48, FUN_007c32ec, FUN_0086414c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyBoolValue(const key: String): Boolean */

bool __stdcall GetGameObjectMyBoolValue(char *key)

{
  char cVar1;
  undefined1 uVar2;
  undefined4 uVar3;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 == '\0') {
    uVar2 = 0;
  }
  else {
    GetDMScriptRoot();
    FUN_00705d38();
    uVar3 = FUN_007c32ec();
    uVar2 = FUN_0086414c(uVar3,key);
  }
  return (bool)uVar2;
}


// ====================================================================== //
// addr:      0064d2a4
// name:      GetGameObjectMyBoolValueInd
// signature: DWS-native: function GetGameObjectMyBoolValueInd(index: Integer): Boolean
// body_size: 48
// callers (0): (none)
// callees (5): FUN_00705d38, FUN_00705d48, FUN_007c32ec, FUN_008643a8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyBoolValueInd(index: Integer): Boolean */

bool __stdcall GetGameObjectMyBoolValueInd(int index)

{
  char cVar1;
  undefined1 uVar2;
  undefined4 uVar3;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 == '\0') {
    uVar2 = 0;
  }
  else {
    GetDMScriptRoot();
    FUN_00705d38();
    uVar3 = FUN_007c32ec();
    uVar2 = FUN_008643a8(uVar3,index);
  }
  return (bool)uVar2;
}


// ====================================================================== //
// addr:      006531ec
// name:      GetGameObjectMyChildStrExistsBaseName
// signature: DWS-native: function GetGameObjectMyChildStrExistsBaseName(const csubbasename: String): Integer
// body_size: 170
// callers (0): (none)
// callees (9): FUN_00405424, FUN_00405a04, FUN_0040bd3c, FUN_00705d38, FUN_00705d48, FUN_007c7db8, FUN_007ccc18, FUN_007cce00, ... +1 more
// ====================================================================== //


/* DWS-native: function GetGameObjectMyChildStrExistsBaseName(const csubbasename: String): Integer
    */

int __stdcall GetGameObjectMyChildStrExistsBaseName(char *csubbasename)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  char cVar3;
  undefined4 uVar4;
  int iVar5;
  undefined4 uVar6;
  int iVar7;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_2c;
  undefined1 *puStack_28;
  undefined1 *puStack_24;
  undefined4 local_14;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  puStack_24 = &stack0xfffffffc;
  local_c = 0;
  local_10 = 0;
  local_14 = 0;
  puStack_28 = &LAB_00653296;
  uStack_2c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_2c;
  local_8 = 0;
  GetDMScriptRoot();
  cVar3 = FUN_00705d48();
  uVar6 = local_8;
  if (cVar3 != '\0') {
    GetDMScriptRoot();
    uVar4 = FUN_00705d38();
    iVar5 = FUN_007ccc18(uVar4);
    iVar5 = iVar5 + -1;
    uVar6 = local_8;
    if (-1 < iVar5) {
      do {
        uVar6 = FUN_007cce00(uVar4,iVar5);
        FUN_007c7db8(uVar6,&local_10);
        FUN_0040bd3c(local_10,&local_c);
        uVar2 = local_c;
        FUN_0040bd3c(csubbasename,&local_14);
        iVar7 = FUN_00405a04(local_14,uVar2);
        if (0 < iVar7) break;
        iVar5 = iVar5 + -1;
        uVar6 = local_8;
      } while (iVar5 != -1);
    }
  }
  local_8 = uVar6;
  puVar1 = puStack_24;
  *in_FS_OFFSET = uStack_2c;
  puStack_24 = &LAB_0065329d;
  puStack_28 = (undefined1 *)0x653295;
  iVar5 = FUN_00405424(&local_14,3,puVar1);
  return iVar5;
}


// ====================================================================== //
// addr:      0064de3c
// name:      GetGameObjectMyCollidedFrontFriendsCount
// signature: DWS-native: function GetGameObjectMyCollidedFrontFriendsCount(): Integer
// body_size: 33
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007ce6cc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyCollidedFrontFriendsCount(): Integer */

int __stdcall GetGameObjectMyCollidedFrontFriendsCount(void)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    FUN_00705d38();
    iVar2 = FUN_007ce6cc();
    return iVar2;
  }
  return 0;
}


// ====================================================================== //
// addr:      0064ca80
// name:      GetGameObjectMyCollidedGOHandle
// signature: DWS-native: function GetGameObjectMyCollidedGOHandle(index: Integer): Integer
// body_size: 43
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007ce3cc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyCollidedGOHandle(index: Integer): Integer */

int __stdcall GetGameObjectMyCollidedGOHandle(int index)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 == '\0') {
    iVar3 = 0;
  }
  else {
    GetDMScriptRoot();
    uVar2 = FUN_00705d38();
    iVar3 = FUN_007ce3cc(uVar2,index);
  }
  return iVar3;
}


// ====================================================================== //
// addr:      0064ddf4
// name:      GetGameObjectMyCollidedMySTOCount
// signature: DWS-native: function GetGameObjectMyCollidedMySTOCount(): Integer
// body_size: 33
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007ce744, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyCollidedMySTOCount(): Integer */

int __stdcall GetGameObjectMyCollidedMySTOCount(void)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    FUN_00705d38();
    iVar2 = FUN_007ce744();
    return iVar2;
  }
  return 0;
}


// ====================================================================== //
// addr:      0064d370
// name:      GetGameObjectMyCollidedStateName
// signature: DWS-native: function GetGameObjectMyCollidedStateName(): String
// body_size: 52
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00705d38, FUN_00705d48, FUN_007ce430, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyCollidedStateName(): String */

char * __stdcall GetGameObjectMyCollidedStateName(void)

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
    pcVar3 = (char *)FUN_007ce430(uVar2,in_stack_00000004);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      0064d84c
// name:      GetGameObjectMyCollisionDetection
// signature: DWS-native: function GetGameObjectMyCollisionDetection(): Boolean
// body_size: 37
// callers (0): (none)
// callees (3): FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyCollisionDetection(): Boolean */

bool __stdcall GetGameObjectMyCollisionDetection(void)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    return (bool)*(undefined1 *)(*(int *)(iVar2 + 0x98) + 0x28);
  }
  return false;
}


// ====================================================================== //
// addr:      0064d4d0
// name:      GetGameObjectMyCollisionExecAsFunc
// signature: DWS-native: function GetGameObjectMyCollisionExecAsFunc(): boolean
// body_size: 39
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007ce4fc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyCollisionExecAsFunc(): boolean */

bool __stdcall GetGameObjectMyCollisionExecAsFunc(void)

{
  char cVar1;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    FUN_00705d38();
    cVar1 = FUN_007ce4fc();
    if (cVar1 != '\0') {
      return true;
    }
  }
  return false;
}


// ====================================================================== //
// addr:      0064d6b8
// name:      GetGameObjectMyCollisionRadius
// signature: DWS-native: function GetGameObjectMyCollisionRadius(): Float
// body_size: 46
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007cdacc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyCollisionRadius(): Float */

float __stdcall GetGameObjectMyCollisionRadius(void)

{
  char cVar1;
  float fVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 == '\0') {
    fVar2 = 0.0;
  }
  else {
    GetDMScriptRoot();
    FUN_00705d38();
    fVar2 = (float)FUN_007cdacc();
  }
  return fVar2;
}


// ====================================================================== //
// addr:      0064bc40
// name:      GetGameObjectMyCountChild
// signature: DWS-native: function GetGameObjectMyCountChild(): Integer
// body_size: 33
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007ccc18, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyCountChild(): Integer */

int __stdcall GetGameObjectMyCountChild(void)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    FUN_00705d38();
    iVar2 = FUN_007ccc18();
    return iVar2;
  }
  return 0;
}


// ====================================================================== //
// addr:      0064ca38
// name:      GetGameObjectMyCountCollidedObjects
// signature: DWS-native: function GetGameObjectMyCountCollidedObjects(): Integer
// body_size: 33
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007ce3c0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyCountCollidedObjects(): Integer */

int __stdcall GetGameObjectMyCountCollidedObjects(void)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    FUN_00705d38();
    iVar2 = FUN_007ce3c0();
    return iVar2;
  }
  return 0;
}


// ====================================================================== //
// addr:      00645cc0
// name:      GetGameObjectMyCurrentFrame
// signature: DWS-native: function GetGameObjectMyCurrentFrame(): Integer
// body_size: 33
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007c772c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyCurrentFrame(): Integer */

int __stdcall GetGameObjectMyCurrentFrame(void)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    FUN_00705d38();
    iVar2 = FUN_007c772c();
    return iVar2;
  }
  return 0;
}


// ====================================================================== //
// addr:      0064613c
// name:      GetGameObjectMyCustomName
// signature: DWS-native: function GetGameObjectMyCustomName(): String
// body_size: 52
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00705d38, FUN_00705d48, FUN_007c7d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyCustomName(): String */

char * __stdcall GetGameObjectMyCustomName(void)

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
    pcVar3 = (char *)FUN_007c7d48(uVar2,in_stack_00000004);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      0064dd70
// name:      GetGameObjectMyDepthUnderWater
// signature: DWS-native: function GetGameObjectMyDepthUnderWater(): Float
// body_size: 48
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007ce56c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyDepthUnderWater(): Float */

float __stdcall GetGameObjectMyDepthUnderWater(void)

{
  float fVar1;
  
  GetDMScriptRoot();
  fVar1 = (float)FUN_00705d48();
  if (SUB41(fVar1,0) != '\0') {
    GetDMScriptRoot();
    FUN_00705d38();
    fVar1 = (float)FUN_007ce56c();
  }
  return fVar1;
}


// ====================================================================== //
// addr:      0064b0ac
// name:      GetGameObjectMyDistanceTo
// signature: DWS-native: function GetGameObjectMyDistanceTo(const toplayername: String; const tocustomname: String): Float
// body_size: 108
// callers (0): (none)
// callees (6): FUN_004ca604, FUN_00705d38, FUN_00705d48, FUN_0078f998, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function GetGameObjectMyDistanceTo(const toplayername: String; const tocustomname:
   String): Float */

float __stdcall GetGameObjectMyDistanceTo(char *toplayername,char *tocustomname)

{
  char cVar1;
  int iVar2;
  undefined4 uVar3;
  float fVar4;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 == '\0') {
    fVar4 = 0.0;
  }
  else {
    GetDMScriptRoot();
    iVar2 = GetPlayersCollection();
    if (iVar2 == 0) {
      iVar2 = 0;
    }
    else {
      GetDMScriptRoot();
      uVar3 = GetPlayersCollection();
      iVar2 = FUN_0078f998(uVar3,toplayername,tocustomname);
    }
    if (iVar2 == 0) {
      fVar4 = 0.0;
    }
    else {
      GetDMScriptRoot();
      uVar3 = FUN_00705d38();
      fVar4 = (float)FUN_004ca604(uVar3,iVar2);
    }
  }
  return fVar4;
}


// ====================================================================== //
// addr:      0064dce0
// name:      GetGameObjectMyEnemyInCollisionList
// signature: DWS-native: function GetGameObjectMyEnemyInCollisionList(): Boolean
// body_size: 33
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007ce51c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyEnemyInCollisionList(): Boolean */

bool __stdcall GetGameObjectMyEnemyInCollisionList(void)

{
  char cVar1;
  undefined1 uVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    FUN_00705d38();
    uVar2 = FUN_007ce51c();
    return (bool)uVar2;
  }
  return false;
}


// ====================================================================== //
// addr:      0064c574
// name:      GetGameObjectMyEnemyUnit
// signature: DWS-native: function GetGameObjectMyEnemyUnit(enemygohandle: Integer): Boolean
// body_size: 77
// callers (0): (none)
// callees (5): FUN_00705d38, FUN_00705d48, FUN_00706090, FUN_0078ebd8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyEnemyUnit(enemygohandle: Integer): Boolean */

bool __stdcall GetGameObjectMyEnemyUnit(int enemygohandle)

{
  char cVar1;
  undefined1 uVar2;
  undefined4 uVar3;
  int iVar4;
  int iVar5;
  
  uVar3 = GetDMScriptRoot();
  iVar4 = FUN_00706090(uVar3,enemygohandle);
  uVar2 = 0;
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if ((cVar1 != '\0') && (iVar4 != 0)) {
    GetDMScriptRoot();
    iVar5 = FUN_00705d38();
    uVar2 = FUN_0078ebd8(*(undefined4 *)(iVar5 + 0xa8),*(undefined4 *)(iVar4 + 0xa8));
  }
  return (bool)uVar2;
}


// ====================================================================== //
// addr:      0064877c
// name:      GetGameObjectMyEpsilonAngle
// signature: DWS-native: function GetGameObjectMyEpsilonAngle(): Float
// body_size: 51
// callers (0): (none)
// callees (3): FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyEpsilonAngle(): Float */

float __stdcall GetGameObjectMyEpsilonAngle(void)

{
  float fVar1;
  int iVar2;
  
  GetDMScriptRoot();
  fVar1 = (float)FUN_00705d48();
  if (SUB41(fVar1,0) != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    fVar1 = *(float *)(*(int *)(iVar2 + 0xcc) + 0x40);
  }
  return fVar1;
}


// ====================================================================== //
// addr:      006486c4
// name:      GetGameObjectMyEpsilonDistance
// signature: DWS-native: function GetGameObjectMyEpsilonDistance(): Float
// body_size: 51
// callers (0): (none)
// callees (3): FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyEpsilonDistance(): Float */

float __stdcall GetGameObjectMyEpsilonDistance(void)

{
  float fVar1;
  int iVar2;
  
  GetDMScriptRoot();
  fVar1 = (float)FUN_00705d48();
  if (SUB41(fVar1,0) != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    fVar1 = *(float *)(*(int *)(iVar2 + 0xcc) + 0x3c);
  }
  return fVar1;
}


// ====================================================================== //
// addr:      0064ba38
// name:      GetGameObjectMyFBAnimationCycleName
// signature: DWS-native: function GetGameObjectMyFBAnimationCycleName(): String
// body_size: 58
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00705d38, FUN_00705d48, FUN_0086f66c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyFBAnimationCycleName(): String */

char * __stdcall GetGameObjectMyFBAnimationCycleName(void)

{
  char cVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 == '\0') {
    pcVar3 = (char *)FUN_00405400(in_stack_00000004);
  }
  else {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    pcVar3 = (char *)FUN_0086f66c(*(undefined4 *)(iVar2 + 0xd4),in_stack_00000004);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      0064dbe8
// name:      GetGameObjectMyFeedBackPlayed
// signature: DWS-native: function GetGameObjectMyFeedBackPlayed(): Boolean
// body_size: 42
// callers (0): (none)
// callees (3): FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyFeedBackPlayed(): Boolean */

bool __stdcall GetGameObjectMyFeedBackPlayed(void)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    if (*(int *)(*(int *)(iVar2 + 0xd4) + 0x28) != 0) {
      return true;
    }
  }
  return false;
}


// ====================================================================== //
// addr:      0064d238
// name:      GetGameObjectMyFloatValueInd
// signature: DWS-native: function GetGameObjectMyFloatValueInd(index: Integer): Float
// body_size: 60
// callers (0): (none)
// callees (5): FUN_00705d38, FUN_00705d48, FUN_007c32ec, FUN_00864238, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyFloatValueInd(index: Integer): Float */

float __stdcall GetGameObjectMyFloatValueInd(int index)

{
  char cVar1;
  undefined4 uVar2;
  float fVar3;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 == '\0') {
    fVar3 = 0.0;
  }
  else {
    GetDMScriptRoot();
    FUN_00705d38();
    uVar2 = FUN_007c32ec();
    fVar3 = (float)FUN_00864238(uVar2,index);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00645bdc
// name:      GetGameObjectMyFrameAnimationName
// signature: DWS-native: function GetGameObjectMyFrameAnimationName(): String
// body_size: 52
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00705d38, FUN_00705d48, FUN_007c7898, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyFrameAnimationName(): String */

char * __stdcall GetGameObjectMyFrameAnimationName(void)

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
    pcVar3 = (char *)FUN_007c7898(uVar2,in_stack_00000004);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      0064cdcc
// name:      GetGameObjectMyFromGroupDirectionX
// signature: DWS-native: function GetGameObjectMyFromGroupDirectionX(): Float
// body_size: 50
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007cc15c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyFromGroupDirectionX(): Float */

float __stdcall GetGameObjectMyFromGroupDirectionX(void)

{
  float fVar1;
  undefined4 uVar2;
  float local_c [3];
  
  GetDMScriptRoot();
  fVar1 = (float)FUN_00705d48();
  if (SUB41(fVar1,0) != '\0') {
    GetDMScriptRoot();
    uVar2 = FUN_00705d38();
    FUN_007cc15c(uVar2,local_c);
    fVar1 = local_c[0];
  }
  return fVar1;
}


// ====================================================================== //
// addr:      0064ce00
// name:      GetGameObjectMyFromGroupDirectionY
// signature: DWS-native: function GetGameObjectMyFromGroupDirectionY(): Float
// body_size: 50
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007cc15c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyFromGroupDirectionY(): Float */

float __stdcall GetGameObjectMyFromGroupDirectionY(void)

{
  float fVar1;
  undefined4 uVar2;
  undefined1 local_c [4];
  float local_8;
  
  GetDMScriptRoot();
  fVar1 = (float)FUN_00705d48();
  if (SUB41(fVar1,0) != '\0') {
    GetDMScriptRoot();
    uVar2 = FUN_00705d38();
    FUN_007cc15c(uVar2,local_c);
    fVar1 = local_8;
  }
  return fVar1;
}


// ====================================================================== //
// addr:      0064ce34
// name:      GetGameObjectMyFromGroupDirectionZ
// signature: DWS-native: function GetGameObjectMyFromGroupDirectionZ(): Float
// body_size: 50
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007cc15c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyFromGroupDirectionZ(): Float */

float __stdcall GetGameObjectMyFromGroupDirectionZ(void)

{
  float fVar1;
  undefined4 uVar2;
  undefined1 local_c [8];
  float local_4;
  
  GetDMScriptRoot();
  fVar1 = (float)FUN_00705d48();
  if (SUB41(fVar1,0) != '\0') {
    GetDMScriptRoot();
    uVar2 = FUN_00705d38();
    FUN_007cc15c(uVar2,local_c);
    fVar1 = local_4;
  }
  return fVar1;
}


// ====================================================================== //
// addr:      0064b9f8
// name:      GetGameObjectMyGrHandle
// signature: DWS-native: function GetGameObjectMyGrHandle(): Integer
// body_size: 63
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007b03c0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyGrHandle(): Integer */

int __stdcall GetGameObjectMyGrHandle(void)

{
  char cVar1;
  int iVar2;
  int iVar3;
  
  iVar3 = 0;
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    if (*(int *)(iVar2 + 0xac) != 0) {
      GetDMScriptRoot();
      iVar3 = FUN_00705d38();
      iVar3 = FUN_007b03c0(*(undefined4 *)(iVar3 + 0xac));
    }
  }
  return iVar3;
}


// ====================================================================== //
// addr:      0064add8
// name:      GetGameObjectMyGroupName
// signature: DWS-native: function GetGameObjectMyGroupName(): String
// body_size: 52
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00705d38, FUN_00705d48, FUN_007c73a8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyGroupName(): String */

char * __stdcall GetGameObjectMyGroupName(void)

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
    pcVar3 = (char *)FUN_007c73a8(uVar2,in_stack_00000004);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      00646170
// name:      GetGameObjectMyHandle
// signature: DWS-native: function GetGameObjectMyHandle(): Integer
// body_size: 28
// callers (0): (none)
// callees (3): FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyHandle(): Integer */

int __stdcall GetGameObjectMyHandle(void)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    return iVar2;
  }
  return 0;
}


// ====================================================================== //
// addr:      006484fc
// name:      GetGameObjectMyIndex
// signature: DWS-native: function GetGameObjectMyIndex(): Integer
// body_size: 33
// callers (0): (none)
// callees (4): FUN_004cb730, FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyIndex(): Integer */

int __stdcall GetGameObjectMyIndex(void)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    FUN_00705d38();
    iVar2 = FUN_004cb730();
    return iVar2;
  }
  return 0;
}


// ====================================================================== //
// addr:      0064d1b0
// name:      GetGameObjectMyIntValueInd
// signature: DWS-native: function GetGameObjectMyIntValueInd(index: Integer): Integer
// body_size: 67
// callers (0): (none)
// callees (6): FUN_00705d38, FUN_00705d48, FUN_007c32ec, FUN_007c330c, FUN_008642f8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyIntValueInd(index: Integer): Integer */

int __stdcall GetGameObjectMyIntValueInd(int index)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    FUN_00705d38();
    cVar1 = FUN_007c330c();
    if (cVar1 != '\0') {
      GetDMScriptRoot();
      FUN_00705d38();
      uVar2 = FUN_007c32ec();
      iVar3 = FUN_008642f8(uVar2,index);
      return iVar3;
    }
  }
  return 0;
}


// ====================================================================== //
// addr:      00649d20
// name:      GetGameObjectMyInterval
// signature: DWS-native: function GetGameObjectMyInterval(): Integer
// body_size: 39
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007c76a8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyInterval(): Integer */

int __stdcall GetGameObjectMyInterval(void)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    FUN_00705d38();
    iVar2 = FUN_007c76a8();
    return *(int *)(iVar2 + 0xfc);
  }
  return 0;
}


// ====================================================================== //
// addr:      0064d944
// name:      GetGameObjectMyIsEndPointIndex
// signature: DWS-native: function GetGameObjectMyIsEndPointIndex(): Boolean
// body_size: 39
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007d1824, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyIsEndPointIndex(): Boolean */

bool __stdcall GetGameObjectMyIsEndPointIndex(void)

{
  char cVar1;
  undefined1 uVar2;
  int iVar3;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar3 = FUN_00705d38();
    uVar2 = FUN_007d1824(*(undefined4 *)(iVar3 + 0xcc));
    return (bool)uVar2;
  }
  return false;
}


// ====================================================================== //
// addr:      0064dc40
// name:      GetGameObjectMyIsGreenPointIndex
// signature: DWS-native: function GetGameObjectMyIsGreenPointIndex(): Boolean
// body_size: 39
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007d1968, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyIsGreenPointIndex(): Boolean */

bool __stdcall GetGameObjectMyIsGreenPointIndex(void)

{
  char cVar1;
  undefined1 uVar2;
  int iVar3;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar3 = FUN_00705d38();
    uVar2 = FUN_007d1968(*(undefined4 *)(iVar3 + 0xcc));
    return (bool)uVar2;
  }
  return false;
}


// ====================================================================== //
// addr:      0064d8f4
// name:      GetGameObjectMyIsObservationRotatingEnd
// signature: DWS-native: function GetGameObjectMyIsObservationRotatingEnd(): Boolean
// body_size: 39
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007d2458, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyIsObservationRotatingEnd(): Boolean */

bool __stdcall GetGameObjectMyIsObservationRotatingEnd(void)

{
  char cVar1;
  undefined1 uVar2;
  int iVar3;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar3 = FUN_00705d38();
    uVar2 = FUN_007d2458(*(undefined4 *)(iVar3 + 0xcc));
    return (bool)uVar2;
  }
  return false;
}


// ====================================================================== //
// addr:      0064dc90
// name:      GetGameObjectMyIsStartPointIndex
// signature: DWS-native: function GetGameObjectMyIsStartPointIndex(): Boolean
// body_size: 39
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007d1a24, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyIsStartPointIndex(): Boolean */

bool __stdcall GetGameObjectMyIsStartPointIndex(void)

{
  char cVar1;
  undefined1 uVar2;
  int iVar3;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar3 = FUN_00705d38();
    uVar2 = FUN_007d1a24(*(undefined4 *)(iVar3 + 0xcc));
    return (bool)uVar2;
  }
  return false;
}


// ====================================================================== //
// addr:      00652cd8
// name:      GetGameObjectMyIsVolumeClipped
// signature: DWS-native: function GetGameObjectMyIsVolumeClipped: Boolean
// body_size: 86
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007101ec, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyIsVolumeClipped: Boolean */

bool __stdcall GetGameObjectMyIsVolumeClipped(void)

{
  char cVar1;
  bool bVar2;
  int iVar3;
  int iVar4;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 == '\0') {
    bVar2 = false;
  }
  else {
    GetDMScriptRoot();
    iVar3 = FUN_00705d38();
    if (*(char *)(iVar3 + 0xa0) == '\0') {
      return false;
    }
    iVar4 = GetDMScriptRoot();
    iVar4 = FUN_007101ec(*(undefined4 *)(iVar4 + 0x4c));
    bVar2 = *(int *)(*(int *)(*(int *)(iVar4 + 0x34) + 0xb0) + 0x150) <=
            *(int *)(*(int *)(iVar3 + 0x98) + 0x10);
  }
  return bVar2;
}


// ====================================================================== //
// addr:      0064d304
// name:      GetGameObjectMyKeyNameInd
// signature: DWS-native: function GetGameObjectMyKeyNameInd(index: Integer): String
// body_size: 60
// callers (0): (none)
// callees (6): FUN_00405400, FUN_00705d38, FUN_00705d48, FUN_007c32ec, FUN_00864484, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyKeyNameInd(index: Integer): String */

char * __stdcall GetGameObjectMyKeyNameInd(int index)

{
  char cVar1;
  undefined4 uVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 == '\0') {
    pcVar3 = (char *)FUN_00405400(index);
  }
  else {
    GetDMScriptRoot();
    FUN_00705d38();
    uVar2 = FUN_007c32ec();
    pcVar3 = (char *)FUN_00864484(uVar2,in_stack_00000008,index);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      0064bddc
// name:      GetGameObjectMyLODActorName
// signature: DWS-native: function GetGameObjectMyLODActorName(): String
// body_size: 39
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007c74c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyLODActorName(): String */

char * __stdcall GetGameObjectMyLODActorName(void)

{
  char *pcVar1;
  undefined4 uVar2;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  pcVar1 = (char *)FUN_00705d48();
  if ((char)pcVar1 != '\0') {
    GetDMScriptRoot();
    uVar2 = FUN_00705d38();
    pcVar1 = (char *)FUN_007c74c8(uVar2,in_stack_00000004);
  }
  return pcVar1;
}


// ====================================================================== //
// addr:      0064c00c
// name:      GetGameObjectMyLODActorNameExists
// signature: DWS-native: function GetGameObjectMyLODActorNameExists(const inputstr: String): Boolean
// body_size: 126
// callers (0): (none)
// callees (7): FUN_00405424, FUN_00405a04, FUN_0040bd3c, FUN_00705d38, FUN_00705d48, FUN_007c74c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyLODActorNameExists(const inputstr: String): Boolean */

bool __stdcall GetGameObjectMyLODActorNameExists(char *inputstr)

{
  undefined1 *puVar1;
  char cVar2;
  undefined1 uVar3;
  undefined4 uVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  puStack_18 = &stack0xfffffffc;
  local_8 = 0;
  local_c = 0;
  local_10 = 0;
  puStack_1c = &LAB_0064c08a;
  uStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_20;
  GetDMScriptRoot();
  cVar2 = FUN_00705d48();
  if (cVar2 != '\0') {
    GetDMScriptRoot();
    uVar4 = FUN_00705d38();
    FUN_007c74c8(uVar4,&local_c);
    FUN_0040bd3c(local_c,&local_8);
    uVar4 = local_8;
    FUN_0040bd3c(inputstr,&local_10);
    FUN_00405a04(local_10,uVar4);
  }
  puVar1 = puStack_18;
  *in_FS_OFFSET = uStack_20;
  puStack_18 = &LAB_0064c091;
  puStack_1c = (undefined1 *)0x64c089;
  uVar3 = FUN_00405424(&local_10,3,puVar1);
  return (bool)uVar3;
}


// ====================================================================== //
// addr:      00645ee0
// name:      GetGameObjectMyMaterialName
// signature: DWS-native: function GetGameObjectMyMaterialName(): String
// body_size: 77
// callers (0): (none)
// callees (6): FUN_00405400, FUN_00568c70, FUN_00705d38, FUN_00705d48, FUN_007c7ca4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyMaterialName(): String */

char * __stdcall GetGameObjectMyMaterialName(void)

{
  char cVar1;
  int iVar2;
  undefined4 uVar3;
  char *pcVar4;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    iVar2 = FUN_00568c70(*(undefined4 *)(iVar2 + 0xa4));
    if (iVar2 != 0) {
      GetDMScriptRoot();
      uVar3 = FUN_00705d38();
      pcVar4 = (char *)FUN_007c7ca4(uVar3,in_stack_00000004);
      return pcVar4;
    }
  }
  pcVar4 = (char *)FUN_00405400(in_stack_00000004);
  return pcVar4;
}


// ====================================================================== //
// addr:      00652c7c
// name:      GetGameObjectMyMoveRelativeQuarter
// signature: DWS-native: function GetGameObjectMyMoveRelativeQuarter: Integer
// body_size: 42
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007d5d0c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyMoveRelativeQuarter: Integer */

int __stdcall GetGameObjectMyMoveRelativeQuarter(void)

{
  char cVar1;
  int iVar2;
  uint uVar3;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    uVar3 = FUN_007d5d0c(*(undefined4 *)(iVar2 + 0xcc));
    return uVar3 & 0x7f;
  }
  return 0;
}


// ====================================================================== //
// addr:      00648bc4
// name:      GetGameObjectMyOffsetY
// signature: DWS-native: function GetGameObjectMyOffsetY: Float
// body_size: 46
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007ca844, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyOffsetY: Float */

float __stdcall GetGameObjectMyOffsetY(void)

{
  char cVar1;
  float fVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 == '\0') {
    fVar2 = 0.0;
  }
  else {
    GetDMScriptRoot();
    FUN_00705d38();
    fVar2 = (float)FUN_007ca844();
  }
  return fVar2;
}


// ====================================================================== //
// addr:      0064a808
// name:      GetGameObjectMyOnStateArrowTargetReached
// signature: DWS-native: function GetGameObjectMyOnStateArrowTargetReached(): String
// body_size: 64
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00405454, FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyOnStateArrowTargetReached(): String */

char * __stdcall GetGameObjectMyOnStateArrowTargetReached(void)

{
  char cVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 == '\0') {
    pcVar3 = (char *)FUN_00405400(in_stack_00000004);
  }
  else {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    pcVar3 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(*(int *)(iVar2 + 0xcc) + 0xe0));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      0064cc50
// name:      GetGameObjectMyOnStateCollectingPointReached
// signature: DWS-native: function GetGameObjectMyOnStateCollectingPointReached(): String
// body_size: 61
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00405454, FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyOnStateCollectingPointReached(): String */

char * __stdcall GetGameObjectMyOnStateCollectingPointReached(void)

{
  char cVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 == '\0') {
    pcVar3 = (char *)FUN_00405400(in_stack_00000004);
  }
  else {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    pcVar3 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(*(int *)(iVar2 + 0xcc) + 0x74));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      0064a6c4
// name:      GetGameObjectMyOnStateDirectionReached
// signature: DWS-native: function GetGameObjectMyOnStateDirectionReached(): String
// body_size: 64
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00405454, FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyOnStateDirectionReached(): String */

char * __stdcall GetGameObjectMyOnStateDirectionReached(void)

{
  char cVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 == '\0') {
    pcVar3 = (char *)FUN_00405400(in_stack_00000004);
  }
  else {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    pcVar3 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(*(int *)(iVar2 + 0xcc) + 0x98));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      0064a07c
// name:      GetGameObjectMyOnStateDistanceToPoint
// signature: DWS-native: function GetGameObjectMyOnStateDistanceToPoint(): String
// body_size: 61
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00405454, FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyOnStateDistanceToPoint(): String */

char * __stdcall GetGameObjectMyOnStateDistanceToPoint(void)

{
  char cVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 == '\0') {
    pcVar3 = (char *)FUN_00405400(in_stack_00000004);
  }
  else {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    pcVar3 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(*(int *)(iVar2 + 0xcc) + 100));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      00649ec0
// name:      GetGameObjectMyOnStateEndCyclesReached
// signature: DWS-native: function GetGameObjectMyOnStateEndCyclesReached(): String
// body_size: 61
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00405454, FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyOnStateEndCyclesReached(): String */

char * __stdcall GetGameObjectMyOnStateEndCyclesReached(void)

{
  char cVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 == '\0') {
    pcVar3 = (char *)FUN_00405400(in_stack_00000004);
  }
  else {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    pcVar3 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(*(int *)(iVar2 + 0xd4) + 0x20));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006496f4
// name:      GetGameObjectMyOnStateEndFrameReached
// signature: DWS-native: function GetGameObjectMyOnStateEndFrameReached(): String
// body_size: 58
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00405454, FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyOnStateEndFrameReached(): String */

char * __stdcall GetGameObjectMyOnStateEndFrameReached(void)

{
  char cVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 == '\0') {
    pcVar3 = (char *)FUN_00405400(in_stack_00000004);
  }
  else {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    pcVar3 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(iVar2 + 300));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      00649954
// name:      GetGameObjectMyOnStateEndPointReached
// signature: DWS-native: function GetGameObjectMyOnStateEndPointReached(): String
// body_size: 61
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00405454, FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyOnStateEndPointReached(): String */

char * __stdcall GetGameObjectMyOnStateEndPointReached(void)

{
  char cVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 == '\0') {
    pcVar3 = (char *)FUN_00405400(in_stack_00000004);
  }
  else {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    pcVar3 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(*(int *)(iVar2 + 0xcc) + 0x5c));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      0064c5c4
// name:      GetGameObjectMyOnStateFBEndCyclesReached
// signature: DWS-native: function GetGameObjectMyOnStateFBEndCyclesReached(): String
// body_size: 61
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00405454, FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyOnStateFBEndCyclesReached(): String */

char * __stdcall GetGameObjectMyOnStateFBEndCyclesReached(void)

{
  char cVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 == '\0') {
    pcVar3 = (char *)FUN_00405400(in_stack_00000004);
  }
  else {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    pcVar3 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(*(int *)(iVar2 + 0xd4) + 0x34));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      00649638
// name:      GetGameObjectMyOnStateFrameChanged
// signature: DWS-native: function GetGameObjectMyOnStateFrameChanged(): String
// body_size: 58
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00405454, FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyOnStateFrameChanged(): String */

char * __stdcall GetGameObjectMyOnStateFrameChanged(void)

{
  char cVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 == '\0') {
    pcVar3 = (char *)FUN_00405400(in_stack_00000004);
  }
  else {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    pcVar3 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(iVar2 + 0x128));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      0064ad44
// name:      GetGameObjectMyOnStateObservationTargetReached
// signature: DWS-native: function GetGameObjectMyOnStateObservationTargetReached(): String
// body_size: 51
// callers (0): (none)
// callees (4): FUN_00405454, FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyOnStateObservationTargetReached(): String */

char * __stdcall GetGameObjectMyOnStateObservationTargetReached(void)

{
  char *pcVar1;
  int iVar2;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  pcVar1 = (char *)FUN_00705d48();
  if ((char)pcVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    pcVar1 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(*(int *)(iVar2 + 0xcc) + 0x98));
  }
  return pcVar1;
}


// ====================================================================== //
// addr:      00649880
// name:      GetGameObjectMyOnStatePointChanged
// signature: DWS-native: function GetGameObjectMyOnStatePointChanged(): String
// body_size: 61
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00405454, FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyOnStatePointChanged(): String */

char * __stdcall GetGameObjectMyOnStatePointChanged(void)

{
  char cVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 == '\0') {
    pcVar3 = (char *)FUN_00405400(in_stack_00000004);
  }
  else {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    pcVar3 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(*(int *)(iVar2 + 0xcc) + 0x58));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      00649f94
// name:      GetGameObjectMyOnStateStartCyclesReached
// signature: DWS-native: function GetGameObjectMyOnStateStartCyclesReached(): String
// body_size: 61
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00405454, FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyOnStateStartCyclesReached(): String */

char * __stdcall GetGameObjectMyOnStateStartCyclesReached(void)

{
  char cVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 == '\0') {
    pcVar3 = (char *)FUN_00405400(in_stack_00000004);
  }
  else {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    pcVar3 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(*(int *)(iVar2 + 0xd4) + 0x24));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006497b0
// name:      GetGameObjectMyOnStateStartFrameReached
// signature: DWS-native: function GetGameObjectMyOnStateStartFrameReached(): String
// body_size: 58
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00405454, FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyOnStateStartFrameReached(): String */

char * __stdcall GetGameObjectMyOnStateStartFrameReached(void)

{
  char cVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 == '\0') {
    pcVar3 = (char *)FUN_00405400(in_stack_00000004);
  }
  else {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    pcVar3 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(iVar2 + 0x130));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      00649a30
// name:      GetGameObjectMyOnStateStartPointReached
// signature: DWS-native: function GetGameObjectMyOnStateStartPointReached(): String
// body_size: 61
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00405454, FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyOnStateStartPointReached(): String */

char * __stdcall GetGameObjectMyOnStateStartPointReached(void)

{
  char cVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 == '\0') {
    pcVar3 = (char *)FUN_00405400(in_stack_00000004);
  }
  else {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    pcVar3 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(*(int *)(iVar2 + 0xcc) + 0x60));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      0064b028
// name:      GetGameObjectMyPicked
// signature: DWS-native: function GetGameObjectMyPicked(): Boolean
// body_size: 34
// callers (0): (none)
// callees (3): FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyPicked(): Boolean */

bool __stdcall GetGameObjectMyPicked(void)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    return (bool)*(undefined1 *)(iVar2 + 0x150);
  }
  return false;
}


// ====================================================================== //
// addr:      006473f4
// name:      GetGameObjectMyPitchAngle
// signature: DWS-native: function GetGameObjectMyPitchAngle(): Float
// body_size: 46
// callers (0): (none)
// callees (4): FUN_004cb5e4, FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyPitchAngle(): Float */

float __stdcall GetGameObjectMyPitchAngle(void)

{
  char cVar1;
  float fVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 == '\0') {
    fVar2 = 0.0;
  }
  else {
    GetDMScriptRoot();
    FUN_00705d38();
    fVar2 = (float)FUN_004cb5e4();
  }
  return fVar2;
}


// ====================================================================== //
// addr:      0064acc4
// name:      GetGameObjectMyPlayableObject
// signature: DWS-native: function GetGameObjectMyPlayableObject(): Boolean
// body_size: 33
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007c7eac, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyPlayableObject(): Boolean */

bool __stdcall GetGameObjectMyPlayableObject(void)

{
  char cVar1;
  undefined1 uVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    FUN_00705d38();
    uVar2 = FUN_007c7eac();
    return (bool)uVar2;
  }
  return false;
}


// ====================================================================== //
// addr:      00646108
// name:      GetGameObjectMyPlayerName
// signature: DWS-native: function GetGameObjectMyPlayerName(): String
// body_size: 52
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00705d38, FUN_00705d48, FUN_007c7e58, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyPlayerName(): String */

char * __stdcall GetGameObjectMyPlayerName(void)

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
    pcVar3 = (char *)FUN_007c7e58(uVar2,in_stack_00000004);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      0064dd28
// name:      GetGameObjectMyPositionInWater
// signature: DWS-native: function GetGameObjectMyPositionInWater(): Boolean
// body_size: 33
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007ce60c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyPositionInWater(): Boolean */

bool __stdcall GetGameObjectMyPositionInWater(void)

{
  char cVar1;
  undefined1 uVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    FUN_00705d38();
    uVar2 = FUN_007ce60c();
    return (bool)uVar2;
  }
  return false;
}


// ====================================================================== //
// addr:      00646a2c
// name:      GetGameObjectMyPositionX
// signature: DWS-native: function GetGameObjectMyPositionX(): Float
// body_size: 46
// callers (0): (none)
// callees (3): FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyPositionX(): Float */

float __stdcall GetGameObjectMyPositionX(void)

{
  char cVar1;
  int iVar2;
  float fVar3;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 == '\0') {
    fVar3 = 0.0;
  }
  else {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    fVar3 = *(float *)(*(int *)(iVar2 + 0x44) + 0x1c);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00646a5c
// name:      GetGameObjectMyPositionY
// signature: DWS-native: function GetGameObjectMyPositionY(): Float
// body_size: 46
// callers (0): (none)
// callees (3): FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyPositionY(): Float */

float __stdcall GetGameObjectMyPositionY(void)

{
  char cVar1;
  int iVar2;
  float fVar3;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 == '\0') {
    fVar3 = 0.0;
  }
  else {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    fVar3 = *(float *)(*(int *)(iVar2 + 0x44) + 0x20);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00646a8c
// name:      GetGameObjectMyPositionZ
// signature: DWS-native: function GetGameObjectMyPositionZ(): Float
// body_size: 46
// callers (0): (none)
// callees (3): FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyPositionZ(): Float */

float __stdcall GetGameObjectMyPositionZ(void)

{
  char cVar1;
  int iVar2;
  float fVar3;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 == '\0') {
    fVar3 = 0.0;
  }
  else {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    fVar3 = *(float *)(*(int *)(iVar2 + 0x44) + 0x24);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      0064f068
// name:      GetGameObjectMyPrevStatesTag
// signature: DWS-native: function GetGameObjectMyPrevStatesTag: Integer
// body_size: 34
// callers (0): (none)
// callees (3): FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyPrevStatesTag: Integer */

int __stdcall GetGameObjectMyPrevStatesTag(void)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    return *(int *)(iVar2 + 0x18c);
  }
  return 0;
}


// ====================================================================== //
// addr:      00650ab0
// name:      GetGameObjectMyRayCastNormalizeFrameChanged
// signature: DWS-native: function GetGameObjectMyRayCastNormalizeFrameChanged: Boolean
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyRayCastNormalizeFrameChanged: Boolean */

bool __stdcall GetGameObjectMyRayCastNormalizeFrameChanged(void)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    return *(short *)(iVar2 + 0x112) != 0;
  }
  return false;
}


// ====================================================================== //
// addr:      0064c1f4
// name:      GetGameObjectMyRelativeAngleByHandle
// signature: DWS-native: function GetGameObjectMyRelativeAngleByHandle(gohandle: Integer): Float
// body_size: 68
// callers (0): (none)
// callees (5): FUN_00705d38, FUN_00705d48, FUN_00706090, FUN_007cc6b8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyRelativeAngleByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectMyRelativeAngleByHandle(int gohandle)

{
  float fVar1;
  undefined4 uVar2;
  int iVar3;
  
  GetDMScriptRoot();
  fVar1 = (float)FUN_00705d48();
  if (SUB41(fVar1,0) != '\0') {
    uVar2 = GetDMScriptRoot();
    iVar3 = FUN_00706090(uVar2,gohandle);
    fVar1 = 0.0;
    if (iVar3 != 0) {
      GetDMScriptRoot();
      uVar2 = FUN_00705d38();
      fVar1 = (float)FUN_007cc6b8(uVar2,iVar3);
    }
  }
  return fVar1;
}


// ====================================================================== //
// addr:      0064c170
// name:      GetGameObjectMyRelativePositionByHandle
// signature: DWS-native: function GetGameObjectMyRelativePositionByHandle(gohandle: Integer): String
// body_size: 67
// callers (0): (none)
// callees (6): FUN_00705d38, FUN_00705d48, FUN_00706090, FUN_007cc638, FUN_00847164, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyRelativePositionByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectMyRelativePositionByHandle(int gohandle)

{
  char *pcVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 in_stack_00000008;
  
  GetDMScriptRoot();
  pcVar1 = (char *)FUN_00705d48();
  if ((char)pcVar1 != '\0') {
    uVar2 = GetDMScriptRoot();
    iVar3 = FUN_00706090(uVar2,in_stack_00000008);
    pcVar1 = (char *)0x0;
    if (iVar3 != 0) {
      GetDMScriptRoot();
      uVar2 = FUN_00705d38();
      uVar2 = FUN_007cc638(uVar2,iVar3);
      pcVar1 = (char *)FUN_00847164(uVar2,gohandle);
    }
  }
  return pcVar1;
}


// ====================================================================== //
// addr:      0064c45c
// name:      GetGameObjectMyRelativeQuarterByHandle
// signature: DWS-native: function GetGameObjectMyRelativeQuarterByHandle(targetgohandle: Integer): String
// body_size: 71
// callers (0): (none)
// callees (6): FUN_00705d38, FUN_00705d48, FUN_00706090, FUN_007cc714, FUN_00847184, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyRelativeQuarterByHandle(targetgohandle: Integer): String */

char * __stdcall GetGameObjectMyRelativeQuarterByHandle(int targetgohandle)

{
  char *pcVar1;
  undefined4 uVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  GetDMScriptRoot();
  pcVar1 = (char *)FUN_00705d48();
  if ((char)pcVar1 == '\0') {
    pcVar3 = (char *)0x0;
  }
  else {
    uVar2 = GetDMScriptRoot();
    pcVar1 = (char *)FUN_00706090(uVar2,in_stack_00000008);
    pcVar3 = pcVar1;
  }
  if (pcVar3 != (char *)0x0) {
    GetDMScriptRoot();
    uVar2 = FUN_00705d38();
    uVar2 = FUN_007cc714(uVar2,pcVar3);
    pcVar1 = (char *)FUN_00847184(uVar2,targetgohandle);
  }
  return pcVar1;
}


// ====================================================================== //
// addr:      0064c910
// name:      GetGameObjectMyRelativeQuarterExtByHandle
// signature: DWS-native: function GetGameObjectMyRelativeQuarterExtByHandle(targetgohandle: Integer; fov: Float): String
// body_size: 74
// callers (0): (none)
// callees (6): FUN_00705d38, FUN_00705d48, FUN_00706090, FUN_007cc808, FUN_00847184, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyRelativeQuarterExtByHandle(targetgohandle: Integer; fov:
   Float): String */

char * __stdcall GetGameObjectMyRelativeQuarterExtByHandle(int targetgohandle,float fov)

{
  char *pcVar1;
  undefined4 uVar2;
  undefined4 extraout_ECX;
  char *pcVar3;
  undefined4 in_stack_0000000c;
  
  GetDMScriptRoot();
  pcVar1 = (char *)FUN_00705d48();
  if ((char)pcVar1 == '\0') {
    pcVar3 = (char *)0x0;
  }
  else {
    uVar2 = GetDMScriptRoot();
    pcVar1 = (char *)FUN_00706090(uVar2,fov);
    pcVar3 = pcVar1;
  }
  if (pcVar3 != (char *)0x0) {
    GetDMScriptRoot();
    uVar2 = FUN_00705d38();
    uVar2 = FUN_007cc808(uVar2,pcVar3,extraout_ECX,in_stack_0000000c);
    pcVar1 = (char *)FUN_00847184(uVar2,targetgohandle);
  }
  return pcVar1;
}


// ====================================================================== //
// addr:      0064c4a4
// name:      GetGameObjectMyRelativeQuarterIntByHandle
// signature: DWS-native: function GetGameObjectMyRelativeQuarterIntByHandle(targetgohandle: Integer): Integer
// body_size: 72
// callers (0): (none)
// callees (5): FUN_00705d38, FUN_00705d48, FUN_00706090, FUN_007cc714, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyRelativeQuarterIntByHandle(targetgohandle: Integer): Integer
    */

int __stdcall GetGameObjectMyRelativeQuarterIntByHandle(int targetgohandle)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  uint uVar4;
  uint unaff_ESI;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 == '\0') {
    iVar3 = 0;
  }
  else {
    uVar2 = GetDMScriptRoot();
    iVar3 = FUN_00706090(uVar2,targetgohandle);
  }
  if (iVar3 != 0) {
    GetDMScriptRoot();
    uVar2 = FUN_00705d38();
    uVar4 = FUN_007cc714(uVar2,iVar3);
    unaff_ESI = uVar4 & 0x7f;
  }
  return unaff_ESI;
}


// ====================================================================== //
// addr:      0064c95c
// name:      GetGameObjectMyRelativeQuarterIntExtByHandle
// signature: DWS-native: function GetGameObjectMyRelativeQuarterIntExtByHandle(targetgohandle: Integer; fov: Float): Integer
// body_size: 75
// callers (0): (none)
// callees (5): FUN_00705d38, FUN_00705d48, FUN_00706090, FUN_007cc808, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyRelativeQuarterIntExtByHandle(targetgohandle: Integer; fov:
   Float): Integer */

int __stdcall GetGameObjectMyRelativeQuarterIntExtByHandle(int targetgohandle,float fov)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  uint uVar4;
  undefined4 extraout_ECX;
  uint unaff_ESI;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 == '\0') {
    iVar3 = 0;
  }
  else {
    uVar2 = GetDMScriptRoot();
    iVar3 = FUN_00706090(uVar2,targetgohandle);
  }
  if (iVar3 != 0) {
    GetDMScriptRoot();
    uVar2 = FUN_00705d38();
    uVar4 = FUN_007cc808(uVar2,iVar3,extraout_ECX,fov);
    unaff_ESI = uVar4 & 0x7f;
  }
  return unaff_ESI;
}


// ====================================================================== //
// addr:      0064749c
// name:      GetGameObjectMyRollAngle
// signature: DWS-native: function GetGameObjectMyRollAngle(): Float
// body_size: 46
// callers (0): (none)
// callees (4): FUN_004cb604, FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyRollAngle(): Float */

float __stdcall GetGameObjectMyRollAngle(void)

{
  char cVar1;
  float fVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 == '\0') {
    fVar2 = 0.0;
  }
  else {
    GetDMScriptRoot();
    FUN_00705d38();
    fVar2 = (float)FUN_004cb604();
  }
  return fVar2;
}


// ====================================================================== //
// addr:      00649528
// name:      GetGameObjectMyRotatingTargetCoords
// signature: DWS-native: procedure GetGameObjectMyRotatingTargetCoords(var x: Float;var y: Float;var  z: Float)
// body_size: 93
// callers (0): (none)
// callees (3): FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetGameObjectMyRotatingTargetCoords(var x: Float;var y: Float;var  z:
   Float) */

void __stdcall GetGameObjectMyRotatingTargetCoords(float *x,float *y,float z)

{
  float fVar1;
  undefined4 uVar2;
  char cVar3;
  int iVar4;
  
  GetDMScriptRoot();
  cVar3 = FUN_00705d48();
  if (cVar3 != '\0') {
    GetDMScriptRoot();
    iVar4 = FUN_00705d38();
    iVar4 = *(int *)(iVar4 + 0xcc);
    fVar1 = *(float *)(iVar4 + 0x90);
    uVar2 = *(undefined4 *)(iVar4 + 0x94);
    *x = *(float *)(iVar4 + 0x8c);
    *y = fVar1;
    *(undefined4 *)z = uVar2;
  }
  return;
}


// ====================================================================== //
// addr:      006493ec
// name:      GetGameObjectMyRotatingTargetVector
// signature: DWS-native: procedure GetGameObjectMyRotatingTargetVector(var x: Float; var y: Float; var z: Float)
// body_size: 74
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007d2404, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetGameObjectMyRotatingTargetVector(var x: Float; var y: Float; var z:
   Float) */

void __stdcall GetGameObjectMyRotatingTargetVector(float *x,float *y,float *z)

{
  char cVar1;
  int iVar2;
  float local_10;
  float local_c;
  float local_8;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    FUN_007d2404(*(undefined4 *)(iVar2 + 0xcc),&local_10);
    *x = local_10;
    *y = local_c;
    *z = local_8;
  }
  return;
}


// ====================================================================== //
// addr:      006475ec
// name:      GetGameObjectMyScaleX
// signature: DWS-native: function GetGameObjectMyScaleX(): Float
// body_size: 48
// callers (0): (none)
// callees (3): FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyScaleX(): Float */

float __stdcall GetGameObjectMyScaleX(void)

{
  float fVar1;
  int iVar2;
  
  GetDMScriptRoot();
  fVar1 = (float)FUN_00705d48();
  if (SUB41(fVar1,0) != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    fVar1 = *(float *)(*(int *)(iVar2 + 0x50) + 0x1c);
  }
  return fVar1;
}


// ====================================================================== //
// addr:      0064764c
// name:      GetGameObjectMyScaleY
// signature: DWS-native: function GetGameObjectMyScaleY(): Float
// body_size: 48
// callers (0): (none)
// callees (3): FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyScaleY(): Float */

float __stdcall GetGameObjectMyScaleY(void)

{
  float fVar1;
  int iVar2;
  
  GetDMScriptRoot();
  fVar1 = (float)FUN_00705d48();
  if (SUB41(fVar1,0) != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    fVar1 = *(float *)(*(int *)(iVar2 + 0x50) + 0x20);
  }
  return fVar1;
}


// ====================================================================== //
// addr:      006476ac
// name:      GetGameObjectMyScaleZ
// signature: DWS-native: function GetGameObjectMyScaleZ(): Float
// body_size: 48
// callers (0): (none)
// callees (3): FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyScaleZ(): Float */

float __stdcall GetGameObjectMyScaleZ(void)

{
  float fVar1;
  int iVar2;
  
  GetDMScriptRoot();
  fVar1 = (float)FUN_00705d48();
  if (SUB41(fVar1,0) != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    fVar1 = *(float *)(*(int *)(iVar2 + 0x50) + 0x24);
  }
  return fVar1;
}


// ====================================================================== //
// addr:      0064c698
// name:      GetGameObjectMySqrDistanceTo
// signature: DWS-native: function GetGameObjectMySqrDistanceTo(const toplayername: String; const tocustomname: String): Float
// body_size: 108
// callers (0): (none)
// callees (6): FUN_004ca5ac, FUN_00705d38, FUN_00705d48, FUN_0078f998, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function GetGameObjectMySqrDistanceTo(const toplayername: String; const tocustomname:
   String): Float */

float __stdcall GetGameObjectMySqrDistanceTo(char *toplayername,char *tocustomname)

{
  char cVar1;
  int iVar2;
  undefined4 uVar3;
  float fVar4;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 == '\0') {
    fVar4 = 0.0;
  }
  else {
    GetDMScriptRoot();
    iVar2 = GetPlayersCollection();
    if (iVar2 == 0) {
      iVar2 = 0;
    }
    else {
      GetDMScriptRoot();
      uVar3 = GetPlayersCollection();
      iVar2 = FUN_0078f998(uVar3,toplayername,tocustomname);
    }
    if (iVar2 == 0) {
      fVar4 = 0.0;
    }
    else {
      GetDMScriptRoot();
      uVar3 = FUN_00705d38();
      fVar4 = (float)FUN_004ca5ac(uVar3,iVar2);
    }
  }
  return fVar4;
}


// ====================================================================== //
// addr:      0064c754
// name:      GetGameObjectMySqrDistanceToByHandle
// signature: DWS-native: function GetGameObjectMySqrDistanceToByHandle(togohandle: Integer): Float
// body_size: 82
// callers (0): (none)
// callees (5): FUN_004ca5ac, FUN_00705d38, FUN_00705d48, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMySqrDistanceToByHandle(togohandle: Integer): Float */

float __stdcall GetGameObjectMySqrDistanceToByHandle(int togohandle)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  float fVar4;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 == '\0') {
    fVar4 = 0.0;
  }
  else {
    uVar2 = GetDMScriptRoot();
    iVar3 = FUN_00706090(uVar2,togohandle);
    if (iVar3 == 0) {
      fVar4 = 0.0;
    }
    else {
      GetDMScriptRoot();
      uVar2 = FUN_00705d38();
      fVar4 = (float)FUN_004ca5ac(uVar2,iVar3);
    }
  }
  return fVar4;
}


// ====================================================================== //
// addr:      0064d640
// name:      GetGameObjectMyStateCollisionObject
// signature: DWS-native: function GetGameObjectMyStateCollisionObject(): Integer
// body_size: 34
// callers (0): (none)
// callees (3): FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyStateCollisionObject(): Integer */

int __stdcall GetGameObjectMyStateCollisionObject(void)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    return *(int *)(iVar2 + 0xb4);
  }
  return 0;
}


// ====================================================================== //
// addr:      0064618c
// name:      GetGameObjectMyStateMachineActive
// signature: DWS-native: function GetGameObjectMyStateMachineActive(): Boolean
// body_size: 33
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007c3328, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyStateMachineActive(): Boolean */

bool __stdcall GetGameObjectMyStateMachineActive(void)

{
  char cVar1;
  undefined1 uVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    FUN_00705d38();
    uVar2 = FUN_007c3328();
    return (bool)uVar2;
  }
  return false;
}


// ====================================================================== //
// addr:      00647fdc
// name:      GetGameObjectMyStateMachineInterval
// signature: DWS-native: function GetGameObjectMyStateMachineInterval(): Integer
// body_size: 33
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007c3384, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyStateMachineInterval(): Integer */

int __stdcall GetGameObjectMyStateMachineInterval(void)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    FUN_00705d38();
    iVar2 = FUN_007c3384();
    return iVar2;
  }
  return 0;
}


// ====================================================================== //
// addr:      0064806c
// name:      GetGameObjectMyStateName
// signature: DWS-native: function GetGameObjectMyStateName(): String
// body_size: 52
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00705d38, FUN_00705d48, FUN_007c342c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyStateName(): String */

char * __stdcall GetGameObjectMyStateName(void)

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
    pcVar3 = (char *)FUN_007c342c(uVar2,in_stack_00000004);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      00647ed0
// name:      GetGameObjectMyStateTargetPositionX
// signature: DWS-native: function GetGameObjectMyStateTargetPositionX(): Float
// body_size: 46
// callers (0): (none)
// callees (3): FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyStateTargetPositionX(): Float */

float __stdcall GetGameObjectMyStateTargetPositionX(void)

{
  char cVar1;
  int iVar2;
  float fVar3;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 == '\0') {
    fVar3 = 0.0;
  }
  else {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    fVar3 = *(float *)(iVar2 + 0xb8);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00647f00
// name:      GetGameObjectMyStateTargetPositionY
// signature: DWS-native: function GetGameObjectMyStateTargetPositionY(): Float
// body_size: 46
// callers (0): (none)
// callees (3): FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyStateTargetPositionY(): Float */

float __stdcall GetGameObjectMyStateTargetPositionY(void)

{
  char cVar1;
  int iVar2;
  float fVar3;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 == '\0') {
    fVar3 = 0.0;
  }
  else {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    fVar3 = *(float *)(iVar2 + 0xbc);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00647f30
// name:      GetGameObjectMyStateTargetPositionZ
// signature: DWS-native: function GetGameObjectMyStateTargetPositionZ(): Float
// body_size: 46
// callers (0): (none)
// callees (3): FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyStateTargetPositionZ(): Float */

float __stdcall GetGameObjectMyStateTargetPositionZ(void)

{
  char cVar1;
  int iVar2;
  float fVar3;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 == '\0') {
    fVar3 = 0.0;
  }
  else {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    fVar3 = *(float *)(iVar2 + 0xc0);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      0064f020
// name:      GetGameObjectMyStatesTag
// signature: DWS-native: function GetGameObjectMyStatesTag: Integer
// body_size: 34
// callers (0): (none)
// callees (3): FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyStatesTag: Integer */

int __stdcall GetGameObjectMyStatesTag(void)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    return *(int *)(iVar2 + 0x188);
  }
  return 0;
}


// ====================================================================== //
// addr:      0064f0b0
// name:      GetGameObjectMyStatesTagForceUpdate
// signature: DWS-native: function GetGameObjectMyStatesTagForceUpdate: Boolean
// body_size: 38
// callers (0): (none)
// callees (3): FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyStatesTagForceUpdate: Boolean */

bool __stdcall GetGameObjectMyStatesTagForceUpdate(void)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    return (*(byte *)(iVar2 + 400) & 8) != 0;
  }
  return false;
}


// ====================================================================== //
// addr:      0064a938
// name:      GetGameObjectMyTargetObjectCustomName
// signature: DWS-native: function GetGameObjectMyTargetObjectCustomName(): String
// body_size: 104
// callers (0): (none)
// callees (6): FUN_0040470c, FUN_00405400, FUN_00705d38, FUN_00705d48, FUN_007c7d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyTargetObjectCustomName(): String */

char * __stdcall GetGameObjectMyTargetObjectCustomName(void)

{
  char cVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 == '\0') {
    pcVar3 = (char *)FUN_00405400(in_stack_00000004);
  }
  else {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    cVar1 = FUN_0040470c(*(undefined4 *)(*(int *)(iVar2 + 0xcc) + 0x78),&PTR_FUN_007c31ac);
    if (cVar1 == '\0') {
      pcVar3 = (char *)FUN_00405400(in_stack_00000004);
    }
    else {
      GetDMScriptRoot();
      iVar2 = FUN_00705d38();
      pcVar3 = (char *)FUN_007c7d48(*(undefined4 *)(*(int *)(iVar2 + 0xcc) + 0x78),in_stack_00000004
                                   );
    }
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      0064a8d0
// name:      GetGameObjectMyTargetObjectPlayerName
// signature: DWS-native: function GetGameObjectMyTargetObjectPlayerName(): String
// body_size: 104
// callers (0): (none)
// callees (6): FUN_0040470c, FUN_00405400, FUN_00705d38, FUN_00705d48, FUN_007c7e58, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyTargetObjectPlayerName(): String */

char * __stdcall GetGameObjectMyTargetObjectPlayerName(void)

{
  char cVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 == '\0') {
    pcVar3 = (char *)FUN_00405400(in_stack_00000004);
  }
  else {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    cVar1 = FUN_0040470c(*(undefined4 *)(*(int *)(iVar2 + 0xcc) + 0x78),&PTR_FUN_007c31ac);
    if (cVar1 == '\0') {
      pcVar3 = (char *)FUN_00405400(in_stack_00000004);
    }
    else {
      GetDMScriptRoot();
      iVar2 = FUN_00705d38();
      pcVar3 = (char *)FUN_007c7e58(*(undefined4 *)(*(int *)(iVar2 + 0xcc) + 0x78),in_stack_00000004
                                   );
    }
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      0064ed98
// name:      GetGameObjectMyTileInPosition
// signature: DWS-native: function GetGameObjectMyTileInPosition(): Integer
// body_size: 44
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007ce6a4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyTileInPosition(): Integer */

int __stdcall GetGameObjectMyTileInPosition(void)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 == '\0') {
    iVar2 = 0;
  }
  else {
    GetDMScriptRoot();
    FUN_00705d38();
    iVar2 = FUN_007ce6a4();
    if (iVar2 == 0) {
      return 0;
    }
    iVar2 = *(int *)(iVar2 + 8);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      0064640c
// name:      GetGameObjectMyTrackPointAnimationNameMove
// signature: DWS-native: function GetGameObjectMyTrackPointAnimationNameMove(): String
// body_size: 61
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00405454, FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyTrackPointAnimationNameMove(): String */

char * __stdcall GetGameObjectMyTrackPointAnimationNameMove(void)

{
  char cVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 == '\0') {
    pcVar3 = (char *)FUN_00405400(in_stack_00000004);
  }
  else {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    pcVar3 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(*(int *)(iVar2 + 0xcc) + 0x4c));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      00646514
// name:      GetGameObjectMyTrackPointAnimationNameStand
// signature: DWS-native: function GetGameObjectMyTrackPointAnimationNameStand(): String
// body_size: 61
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00405454, FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyTrackPointAnimationNameStand(): String */

char * __stdcall GetGameObjectMyTrackPointAnimationNameStand(void)

{
  char cVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 == '\0') {
    pcVar3 = (char *)FUN_00405400(in_stack_00000004);
  }
  else {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    pcVar3 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(*(int *)(iVar2 + 0xcc) + 0x50));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      0064db88
// name:      GetGameObjectMyTrackPointAutoChangeDirection
// signature: DWS-native: function GetGameObjectMyTrackPointAutoChangeDirection(): Boolean
// body_size: 41
// callers (0): (none)
// callees (3): FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyTrackPointAutoChangeDirection(): Boolean */

bool __stdcall GetGameObjectMyTrackPointAutoChangeDirection(void)

{
  char cVar1;
  int iVar2;
  undefined1 unaff_BL;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    unaff_BL = *(undefined1 *)(*(int *)(iVar2 + 0xcc) + 0xdc);
  }
  return (bool)unaff_BL;
}


// ====================================================================== //
// addr:      0064da78
// name:      GetGameObjectMyTrackPointCoordsByIndex
// signature: DWS-native: procedure GetGameObjectMyTrackPointCoordsByIndex(index: Integer; var x: Float; var y: Float; var z: Float)
// body_size: 126
// callers (0): (none)
// callees (5): FUN_00705d38, FUN_00705d48, FUN_007d1e20, FUN_007d5a2c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetGameObjectMyTrackPointCoordsByIndex(index: Integer; var x: Float; var y:
   Float; var z: Float) */

void __stdcall GetGameObjectMyTrackPointCoordsByIndex(int index,float *x,float *y,float *z)

{
  float fVar1;
  float fVar2;
  char cVar3;
  int iVar4;
  
  GetDMScriptRoot();
  cVar3 = FUN_00705d48();
  if ((cVar3 != '\0') && (-1 < index)) {
    GetDMScriptRoot();
    iVar4 = FUN_00705d38();
    iVar4 = FUN_007d1e20(*(undefined4 *)(iVar4 + 0xcc));
    if (index < iVar4) {
      GetDMScriptRoot();
      iVar4 = FUN_00705d38();
      iVar4 = FUN_007d5a2c(*(undefined4 *)(iVar4 + 0xcc),index);
      fVar1 = *(float *)(iVar4 + 8);
      fVar2 = *(float *)(iVar4 + 0xc);
      *x = *(float *)(iVar4 + 4);
      *y = fVar1;
      *z = fVar2;
    }
  }
  return;
}


// ====================================================================== //
// addr:      0064be2c
// name:      GetGameObjectMyTrackPointCount
// signature: DWS-native: function GetGameObjectMyTrackPointCount(): Integer
// body_size: 39
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007d1e20, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyTrackPointCount(): Integer */

int __stdcall GetGameObjectMyTrackPointCount(void)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    iVar2 = FUN_007d1e20(*(undefined4 *)(iVar2 + 0xcc));
    return iVar2;
  }
  return 0;
}


// ====================================================================== //
// addr:      00646364
// name:      GetGameObjectMyTrackPointCurrentPointIndex
// signature: DWS-native: function GetGameObjectMyTrackPointCurrentPointIndex(): Integer
// body_size: 37
// callers (0): (none)
// callees (3): FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyTrackPointCurrentPointIndex(): Integer */

int __stdcall GetGameObjectMyTrackPointCurrentPointIndex(void)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    return *(int *)(*(int *)(iVar2 + 0xcc) + 0x44);
  }
  return 0;
}


// ====================================================================== //
// addr:      006466e0
// name:      GetGameObjectMyTrackPointEndPointIndex
// signature: DWS-native: function GetGameObjectMyTrackPointEndPointIndex(): Integer
// body_size: 39
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007d1e2c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyTrackPointEndPointIndex(): Integer */

int __stdcall GetGameObjectMyTrackPointEndPointIndex(void)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    iVar2 = FUN_007d1e2c(*(undefined4 *)(iVar2 + 0xcc));
    return iVar2;
  }
  return 0;
}


// ====================================================================== //
// addr:      00647838
// name:      GetGameObjectMyTrackPointMoveStep
// signature: DWS-native: function GetGameObjectMyTrackPointMoveStep(): Float
// body_size: 49
// callers (0): (none)
// callees (3): FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyTrackPointMoveStep(): Float */

float __stdcall GetGameObjectMyTrackPointMoveStep(void)

{
  char cVar1;
  int iVar2;
  float fVar3;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 == '\0') {
    fVar3 = 0.0;
  }
  else {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    fVar3 = *(float *)(*(int *)(iVar2 + 0xcc) + 0x30);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00647768
// name:      GetGameObjectMyTrackPointMoveStepInterval
// signature: DWS-native: function GetGameObjectMyTrackPointMoveStepInterval(): Integer
// body_size: 37
// callers (0): (none)
// callees (3): FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyTrackPointMoveStepInterval(): Integer */

int __stdcall GetGameObjectMyTrackPointMoveStepInterval(void)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    return *(int *)(*(int *)(iVar2 + 0xcc) + 0x2c);
  }
  return 0;
}


// ====================================================================== //
// addr:      0064621c
// name:      GetGameObjectMyTrackPointMovementMode
// signature: DWS-native: function GetGameObjectMyTrackPointMovementMode(): String
// body_size: 65
// callers (0): (none)
// callees (5): FUN_00705d38, FUN_00705d48, FUN_007d1cf8, FUN_0084707c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyTrackPointMovementMode(): String */

char * __stdcall GetGameObjectMyTrackPointMovementMode(void)

{
  char cVar1;
  int iVar2;
  undefined4 uVar3;
  char *pcVar4;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 == '\0') {
    pcVar4 = (char *)FUN_0084707c(0,in_stack_00000004);
  }
  else {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    uVar3 = FUN_007d1cf8(*(undefined4 *)(iVar2 + 0xcc));
    pcVar4 = (char *)FUN_0084707c(uVar3,in_stack_00000004);
  }
  return pcVar4;
}


// ====================================================================== //
// addr:      006462a0
// name:      GetGameObjectMyTrackPointMovementModeInt
// signature: DWS-native: function GetGameObjectMyTrackPointMovementModeInt(): Integer
// body_size: 42
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007d1cf8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyTrackPointMovementModeInt(): Integer */

int __stdcall GetGameObjectMyTrackPointMovementModeInt(void)

{
  char cVar1;
  int iVar2;
  uint uVar3;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    uVar3 = FUN_007d1cf8(*(undefined4 *)(iVar2 + 0xcc));
    return uVar3 & 0x7f;
  }
  return 0;
}


// ====================================================================== //
// addr:      00657454
// name:      GetGameObjectMyTrackPointSkipEpsilon
// signature: DWS-native: function GetGameObjectMyTrackPointSkipEpsilon: Float
// body_size: 52
// callers (0): (none)
// callees (3): FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyTrackPointSkipEpsilon: Float */

float __stdcall GetGameObjectMyTrackPointSkipEpsilon(void)

{
  char cVar1;
  int iVar2;
  float fVar3;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 == '\0') {
    fVar3 = 0.0;
  }
  else {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    fVar3 = *(float *)(*(int *)(iVar2 + 0xcc) + 0x170);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00657394
// name:      GetGameObjectMyTrackPointSkipFactor
// signature: DWS-native: function GetGameObjectMyTrackPointSkipFactor: Float
// body_size: 52
// callers (0): (none)
// callees (3): FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyTrackPointSkipFactor: Float */

float __stdcall GetGameObjectMyTrackPointSkipFactor(void)

{
  char cVar1;
  int iVar2;
  float fVar3;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 == '\0') {
    fVar3 = 0.0;
  }
  else {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    fVar3 = *(float *)(*(int *)(iVar2 + 0xcc) + 0x16c);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      006572ec
// name:      GetGameObjectMyTrackPointSkipPoints
// signature: DWS-native: function GetGameObjectMyTrackPointSkipPoints: Boolean
// body_size: 40
// callers (0): (none)
// callees (3): FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyTrackPointSkipPoints: Boolean */

bool __stdcall GetGameObjectMyTrackPointSkipPoints(void)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    return (bool)*(undefined1 *)(*(int *)(iVar2 + 0xcc) + 0x168);
  }
  return false;
}


// ====================================================================== //
// addr:      00657514
// name:      GetGameObjectMyTrackPointSkipQuadTree
// signature: DWS-native: function GetGameObjectMyTrackPointSkipQuadTree: Integer
// body_size: 40
// callers (0): (none)
// callees (3): FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyTrackPointSkipQuadTree: Integer */

int __stdcall GetGameObjectMyTrackPointSkipQuadTree(void)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    return *(int *)(*(int *)(iVar2 + 0xcc) + 0x174);
  }
  return 0;
}


// ====================================================================== //
// addr:      00646690
// name:      GetGameObjectMyTrackPointStartPointIndex
// signature: DWS-native: function GetGameObjectMyTrackPointStartPointIndex(): Integer
// body_size: 39
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007d1e28, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyTrackPointStartPointIndex(): Integer */

int __stdcall GetGameObjectMyTrackPointStartPointIndex(void)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    iVar2 = FUN_007d1e28(*(undefined4 *)(iVar2 + 0xcc));
    return iVar2;
  }
  return 0;
}


// ====================================================================== //
// addr:      00647994
// name:      GetGameObjectMyTrackPointTurnStep
// signature: DWS-native: function GetGameObjectMyTrackPointTurnStep(): Float
// body_size: 49
// callers (0): (none)
// callees (3): FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyTrackPointTurnStep(): Float */

float __stdcall GetGameObjectMyTrackPointTurnStep(void)

{
  char cVar1;
  int iVar2;
  float fVar3;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 == '\0') {
    fVar3 = 0.0;
  }
  else {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    fVar3 = *(float *)(*(int *)(iVar2 + 0xcc) + 0x38);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      006478f4
// name:      GetGameObjectMyTrackPointTurnStepInterval
// signature: DWS-native: function GetGameObjectMyTrackPointTurnStepInterval(): Integer
// body_size: 37
// callers (0): (none)
// callees (3): FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyTrackPointTurnStepInterval(): Integer */

int __stdcall GetGameObjectMyTrackPointTurnStepInterval(void)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    return *(int *)(*(int *)(iVar2 + 0xcc) + 0x34);
  }
  return 0;
}


// ====================================================================== //
// addr:      00646590
// name:      GetGameObjectMyTrackPointUseAnimationCycles
// signature: DWS-native: function GetGameObjectMyTrackPointUseAnimationCycles(): Boolean
// body_size: 41
// callers (0): (none)
// callees (3): FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyTrackPointUseAnimationCycles(): Boolean */

bool __stdcall GetGameObjectMyTrackPointUseAnimationCycles(void)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    return (*(byte *)(*(int *)(iVar2 + 0xcc) + 0x49) & 1) != 0;
  }
  return false;
}


// ====================================================================== //
// addr:      00649c84
// name:      GetGameObjectMyTransformedVirtualDirectionX
// signature: DWS-native: function GetGameObjectMyTransformedVirtualDirectionX(): Float
// body_size: 50
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007cc45c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyTransformedVirtualDirectionX(): Float */

float __stdcall GetGameObjectMyTransformedVirtualDirectionX(void)

{
  float fVar1;
  undefined4 uVar2;
  float local_c [3];
  
  GetDMScriptRoot();
  fVar1 = (float)FUN_00705d48();
  if (SUB41(fVar1,0) != '\0') {
    GetDMScriptRoot();
    uVar2 = FUN_00705d38();
    FUN_007cc45c(uVar2,local_c);
    fVar1 = local_c[0];
  }
  return fVar1;
}


// ====================================================================== //
// addr:      00649cb8
// name:      GetGameObjectMyTransformedVirtualDirectionY
// signature: DWS-native: function GetGameObjectMyTransformedVirtualDirectionY(): Float
// body_size: 50
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007cc45c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyTransformedVirtualDirectionY(): Float */

float __stdcall GetGameObjectMyTransformedVirtualDirectionY(void)

{
  float fVar1;
  undefined4 uVar2;
  undefined1 local_c [4];
  float local_8;
  
  GetDMScriptRoot();
  fVar1 = (float)FUN_00705d48();
  if (SUB41(fVar1,0) != '\0') {
    GetDMScriptRoot();
    uVar2 = FUN_00705d38();
    FUN_007cc45c(uVar2,local_c);
    fVar1 = local_8;
  }
  return fVar1;
}


// ====================================================================== //
// addr:      00649cec
// name:      GetGameObjectMyTransformedVirtualDirectionZ
// signature: DWS-native: function GetGameObjectMyTransformedVirtualDirectionZ(): Float
// body_size: 50
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007cc45c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyTransformedVirtualDirectionZ(): Float */

float __stdcall GetGameObjectMyTransformedVirtualDirectionZ(void)

{
  float fVar1;
  undefined4 uVar2;
  undefined1 local_c [8];
  float local_4;
  
  GetDMScriptRoot();
  fVar1 = (float)FUN_00705d48();
  if (SUB41(fVar1,0) != '\0') {
    GetDMScriptRoot();
    uVar2 = FUN_00705d38();
    FUN_007cc45c(uVar2,local_c);
    fVar1 = local_4;
  }
  return fVar1;
}


// ====================================================================== //
// addr:      00647544
// name:      GetGameObjectMyTurnAngle
// signature: DWS-native: function GetGameObjectMyTurnAngle(): Float
// body_size: 46
// callers (0): (none)
// callees (4): FUN_004cb5f4, FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyTurnAngle(): Float */

float __stdcall GetGameObjectMyTurnAngle(void)

{
  char cVar1;
  float fVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 == '\0') {
    fVar2 = 0.0;
  }
  else {
    GetDMScriptRoot();
    FUN_00705d38();
    fVar2 = (float)FUN_004cb5f4();
  }
  return fVar2;
}


// ====================================================================== //
// addr:      0064d420
// name:      GetGameObjectMyUncollidedStateName
// signature: DWS-native: function GetGameObjectMyUncollidedStateName(): String
// body_size: 52
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00705d38, FUN_00705d48, FUN_007ce4b0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyUncollidedStateName(): String */

char * __stdcall GetGameObjectMyUncollidedStateName(void)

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
    pcVar3 = (char *)FUN_007ce4b0(uVar2,in_stack_00000004);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      0064d174
// name:      GetGameObjectMyValueInd
// signature: DWS-native: function GetGameObjectMyValueInd(index: Integer): String
// body_size: 60
// callers (0): (none)
// callees (6): FUN_00405400, FUN_00705d38, FUN_00705d48, FUN_007c32ec, FUN_00864210, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyValueInd(index: Integer): String */

char * __stdcall GetGameObjectMyValueInd(int index)

{
  char cVar1;
  undefined4 uVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 == '\0') {
    pcVar3 = (char *)FUN_00405400(index);
  }
  else {
    GetDMScriptRoot();
    FUN_00705d38();
    uVar2 = FUN_007c32ec();
    pcVar3 = (char *)FUN_00864210(uVar2,in_stack_00000008,index);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      00653028
// name:      GetGameObjectMyValueIndExisted
// signature: DWS-native: function GetGameObjectMyValueIndExisted(const index: Integer): Boolean
// body_size: 48
// callers (0): (none)
// callees (5): FUN_00705d38, FUN_00705d48, FUN_007c32ec, FUN_00864524, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyValueIndExisted(const index: Integer): Boolean */

bool __stdcall GetGameObjectMyValueIndExisted(int index)

{
  char cVar1;
  undefined1 uVar2;
  undefined4 uVar3;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 == '\0') {
    uVar2 = 0;
  }
  else {
    GetDMScriptRoot();
    FUN_00705d38();
    uVar3 = FUN_007c32ec();
    uVar2 = FUN_00864524(uVar3,index);
  }
  return (bool)uVar2;
}


// ====================================================================== //
// addr:      0064d59c
// name:      GetGameObjectMyVarsCount
// signature: DWS-native: function GetGameObjectMyVarsCount(): Integer
// body_size: 38
// callers (0): (none)
// callees (5): FUN_00705d38, FUN_00705d48, FUN_007c32ec, FUN_008644ac, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyVarsCount(): Integer */

int __stdcall GetGameObjectMyVarsCount(void)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    FUN_00705d38();
    FUN_007c32ec();
    iVar2 = FUN_008644ac();
    return iVar2;
  }
  return 0;
}


// ====================================================================== //
// addr:      00647c80
// name:      GetGameObjectMyVirtualUpX
// signature: DWS-native: function GetGameObjectMyVirtualUpX(): Float
// body_size: 46
// callers (0): (none)
// callees (3): FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyVirtualUpX(): Float */

float __stdcall GetGameObjectMyVirtualUpX(void)

{
  char cVar1;
  int iVar2;
  float fVar3;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 == '\0') {
    fVar3 = 0.0;
  }
  else {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    fVar3 = *(float *)(iVar2 + 0xdc);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00647cb0
// name:      GetGameObjectMyVirtualUpY
// signature: DWS-native: function GetGameObjectMyVirtualUpY(): Float
// body_size: 46
// callers (0): (none)
// callees (3): FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyVirtualUpY(): Float */

float __stdcall GetGameObjectMyVirtualUpY(void)

{
  char cVar1;
  int iVar2;
  float fVar3;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 == '\0') {
    fVar3 = 0.0;
  }
  else {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    fVar3 = *(float *)(iVar2 + 0xe0);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00647ce0
// name:      GetGameObjectMyVirtualUpZ
// signature: DWS-native: function GetGameObjectMyVirtualUpZ(): Float
// body_size: 46
// callers (0): (none)
// callees (3): FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyVirtualUpZ(): Float */

float __stdcall GetGameObjectMyVirtualUpZ(void)

{
  char cVar1;
  int iVar2;
  float fVar3;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 == '\0') {
    fVar3 = 0.0;
  }
  else {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    fVar3 = *(float *)(iVar2 + 0xe4);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      0064d82c
// name:      GetGameObjectMyVisible
// signature: DWS-native: function GetGameObjectMyVisible(): Boolean
// body_size: 31
// callers (0): (none)
// callees (3): FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectMyVisible(): Boolean */

bool __stdcall GetGameObjectMyVisible(void)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    return (bool)*(undefined1 *)(iVar2 + 100);
  }
  return false;
}


// ====================================================================== //
// addr:      00645c78
// name:      SetGameObjectMyActorName
// signature: DWS-native: procedure SetGameObjectMyActorName(const actorname: String)
// body_size: 39
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007c7470, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyActorName(const actorname: String) */

void __stdcall SetGameObjectMyActorName(char *actorname)

{
  char cVar1;
  undefined1 uVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    uVar2 = FUN_00705d38();
    FUN_007c7470(uVar2,actorname);
  }
  return;
}


// ====================================================================== //
// addr:      006460b0
// name:      SetGameObjectMyAnimationControlerEnabled
// signature: DWS-native: procedure SetGameObjectMyAnimationControlerEnabled(enabled: Boolean)
// body_size: 45
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_0086ee2c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyAnimationControlerEnabled(enabled: Boolean) */

void __stdcall SetGameObjectMyAnimationControlerEnabled(bool enabled)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    FUN_0086ee2c(*(undefined4 *)(iVar2 + 0xd4),enabled);
  }
  return;
}


// ====================================================================== //
// addr:      00649e28
// name:      SetGameObjectMyAnimationCyclesMode
// signature: DWS-native: procedure SetGameObjectMyAnimationCyclesMode(const animationcyclesmode: String)
// body_size: 52
// callers (0): (none)
// callees (5): FUN_00705d38, FUN_00705d48, FUN_00846e94, FUN_0086f168, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyAnimationCyclesMode(const animationcyclesmode: String) */

void __stdcall SetGameObjectMyAnimationCyclesMode(char *animationcyclesmode)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    uVar2 = FUN_00846e94(animationcyclesmode);
    GetDMScriptRoot();
    iVar3 = FUN_00705d38();
    FUN_0086f168(*(undefined4 *)(iVar3 + 0xd4),uVar2);
  }
  return;
}


// ====================================================================== //
// addr:      00645e34
// name:      SetGameObjectMyAnimationMode
// signature: DWS-native: procedure SetGameObjectMyAnimationMode(const animationmode: String)
// body_size: 46
// callers (0): (none)
// callees (5): FUN_00705d38, FUN_00705d48, FUN_007c7794, FUN_00846e3c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyAnimationMode(const animationmode: String) */

void __stdcall SetGameObjectMyAnimationMode(char *animationmode)

{
  char cVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    uVar2 = FUN_00846e3c(animationmode);
    GetDMScriptRoot();
    uVar3 = FUN_00705d38();
    FUN_007c7794(uVar3,uVar2);
  }
  return;
}


// ====================================================================== //
// addr:      00649afc
// name:      SetGameObjectMyArrow
// signature: DWS-native: procedure SetGameObjectMyArrow(startpositionx: Float; startpositiony: Float; startpositionz: Float; dirx: Float; diry: Float; dirz: Float; angle: Float; speed: Float; time: Float)
// body_size: 197
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_00890d00, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyArrow(startpositionx: Float; startpositiony: Float;
   startpositionz: Float; dirx: Float; diry: Float; dirz: Float; angle: Float; speed: Float; time:
   Float) */

void __stdcall
SetGameObjectMyArrow
          (float startpositionx,float startpositiony,float startpositionz,float dirx,float diry,
          float dirz,float angle,float speed,float time)

{
  int iVar1;
  char cVar2;
  int *piVar3;
  float local_10;
  float local_c;
  float local_8;
  
  GetDMScriptRoot();
  cVar2 = FUN_00705d48();
  if (cVar2 != '\0') {
    GetDMScriptRoot();
    piVar3 = (int *)FUN_00705d38();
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
// addr:      0064dbb4
// name:      SetGameObjectMyArrowAutoChangeDir
// signature: DWS-native: function SetGameObjectMyArrowAutoChangeDir(arrowautochangedir: Boolean): Boolean
// body_size: 50
// callers (0): (none)
// callees (3): FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function SetGameObjectMyArrowAutoChangeDir(arrowautochangedir: Boolean): Boolean */

bool __stdcall SetGameObjectMyArrowAutoChangeDir(bool arrowautochangedir)

{
  char cVar1;
  int iVar2;
  undefined1 unaff_BL;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    *(bool *)(*(int *)(iVar2 + 0xcc) + 0xdc) = arrowautochangedir;
  }
  return (bool)unaff_BL;
}


// ====================================================================== //
// addr:      0064c358
// name:      SetGameObjectMyArrowSpeedFactor
// signature: DWS-native: procedure SetGameObjectMyArrowSpeedFactor(speedfactor: Float)
// body_size: 46
// callers (0): (none)
// callees (3): FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyArrowSpeedFactor(speedfactor: Float) */

void __stdcall SetGameObjectMyArrowSpeedFactor(float speedfactor)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    *(float *)(*(int *)(iVar2 + 0xcc) + 0xcc) = speedfactor;
  }
  return;
}


// ====================================================================== //
// addr:      0064a104
// name:      SetGameObjectMyArrowTargetCoords
// signature: DWS-native: procedure SetGameObjectMyArrowTargetCoords(startpositionx: Float; startpositiony: Float; startpositionz: Float; targetcoordx: Float; targetcoordy: Float; targetcoordz: Float; speed: Float; time: Float)
// body_size: 271
// callers (0): (none)
// callees (7): FUN_004a2504, FUN_004a328c, FUN_00705d38, FUN_00705d48, FUN_00847314, FUN_00890d00, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyArrowTargetCoords(startpositionx: Float; startpositiony:
   Float; startpositionz: Float; targetcoordx: Float; targetcoordy: Float; targetcoordz: Float;
   speed: Float; time: Float) */

void __stdcall
SetGameObjectMyArrowTargetCoords
          (float startpositionx,float startpositiony,float startpositionz,float targetcoordx,
          float targetcoordy,float targetcoordz,float speed,float time)

{
  int iVar1;
  char cVar2;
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
  
  GetDMScriptRoot();
  cVar2 = FUN_00705d48();
  if (cVar2 != '\0') {
    GetDMScriptRoot();
    piVar3 = (int *)FUN_00705d38();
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
// addr:      0064a31c
// name:      SetGameObjectMyArrowTargetCoordsAngle
// signature: DWS-native: procedure SetGameObjectMyArrowTargetCoordsAngle(startpositionx: Float; startpositiony: Float; startpositionz: Float; targetcoordx: Float; targetcoordy: Float; targetcoordz: Float; angle: Float; time: Float)
// body_size: 296
// callers (0): (none)
// callees (7): FUN_004a2504, FUN_004a328c, FUN_00705d38, FUN_00705d48, FUN_008474b8, FUN_00890d00, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyArrowTargetCoordsAngle(startpositionx: Float;
   startpositiony: Float; startpositionz: Float; targetcoordx: Float; targetcoordy: Float;
   targetcoordz: Float; angle: Float; time: Float) */

void __stdcall
SetGameObjectMyArrowTargetCoordsAngle
          (float startpositionx,float startpositiony,float startpositionz,float targetcoordx,
          float targetcoordy,float targetcoordz,float angle,float time)

{
  int iVar1;
  char cVar2;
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
  
  GetDMScriptRoot();
  cVar2 = FUN_00705d48();
  if (cVar2 != '\0') {
    GetDMScriptRoot();
    piVar3 = (int *)FUN_00705d38();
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
// addr:      0064a848
// name:      SetGameObjectMyArrowTargetEpsilonDistance
// signature: DWS-native: procedure SetGameObjectMyArrowTargetEpsilonDistance(distance: Float)
// body_size: 46
// callers (0): (none)
// callees (3): FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyArrowTargetEpsilonDistance(distance: Float) */

void __stdcall SetGameObjectMyArrowTargetEpsilonDistance(float distance)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    *(float *)(*(int *)(iVar2 + 0xcc) + 0xd8) = distance;
  }
  return;
}


// ====================================================================== //
// addr:      0064db1c
// name:      SetGameObjectMyAutoOffset
// signature: DWS-native: procedure SetGameObjectMyAutoOffset(autooffset: Boolean)
// body_size: 39
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007ca724, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyAutoOffset(autooffset: Boolean) */

void __stdcall SetGameObjectMyAutoOffset(bool autooffset)

{
  char cVar1;
  undefined1 uVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    uVar2 = FUN_00705d38();
    FUN_007ca724(uVar2,autooffset);
  }
  return;
}


// ====================================================================== //
// addr:      0064d114
// name:      SetGameObjectMyBoolValue
// signature: DWS-native: procedure SetGameObjectMyBoolValue(const key: String; value: Boolean)
// body_size: 47
// callers (0): (none)
// callees (5): FUN_00705d38, FUN_00705d48, FUN_007c32ec, FUN_008641d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyBoolValue(const key: String; value: Boolean) */

void __stdcall SetGameObjectMyBoolValue(char *key,bool value)

{
  char cVar1;
  undefined1 uVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    FUN_00705d38();
    uVar2 = FUN_007c32ec();
    FUN_008641d8(uVar2,key,value);
  }
  return;
}


// ====================================================================== //
// addr:      0064d2d4
// name:      SetGameObjectMyBoolValueInd
// signature: DWS-native: procedure SetGameObjectMyBoolValueInd(index: Integer; value: Boolean)
// body_size: 47
// callers (0): (none)
// callees (5): FUN_00705d38, FUN_00705d48, FUN_007c32ec, FUN_0086444c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyBoolValueInd(index: Integer; value: Boolean) */

void __stdcall SetGameObjectMyBoolValueInd(int index,bool value)

{
  char cVar1;
  undefined1 uVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    FUN_00705d38();
    uVar2 = FUN_007c32ec();
    FUN_0086444c(uVar2,index,value);
  }
  return;
}


// ====================================================================== //
// addr:      0064d758
// name:      SetGameObjectMyChildVisibleByBaseName
// signature: DWS-native: procedure SetGameObjectMyChildVisibleByBaseName(const basename: String; visible: Boolean)
// body_size: 156
// callers (0): (none)
// callees (8): FUN_00405400, FUN_0040be30, FUN_00705d38, FUN_00705d48, FUN_007c7db8, FUN_007ccc18, FUN_007cce00, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyChildVisibleByBaseName(const basename: String; visible:
   Boolean) */

void __stdcall SetGameObjectMyChildVisibleByBaseName(char *basename,bool visible)

{
  undefined1 *puVar1;
  char cVar2;
  int iVar3;
  undefined4 uVar4;
  int *piVar5;
  int iVar6;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  undefined4 local_8;
  
  puStack_18 = &stack0xfffffffc;
  local_8 = 0;
  puStack_1c = &LAB_0064d7f4;
  uStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_20;
  GetDMScriptRoot();
  cVar2 = FUN_00705d48();
  if (cVar2 != '\0') {
    GetDMScriptRoot();
    FUN_00705d38();
    iVar3 = FUN_007ccc18();
    if (-1 < iVar3 + -1) {
      iVar6 = 0;
      do {
        GetDMScriptRoot();
        uVar4 = FUN_00705d38();
        uVar4 = FUN_007cce00(uVar4,iVar6);
        FUN_007c7db8(uVar4,&local_8);
        cVar2 = FUN_0040be30(local_8,basename);
        if (cVar2 != '\0') {
          GetDMScriptRoot();
          uVar4 = FUN_00705d38();
          piVar5 = (int *)FUN_007cce00(uVar4,iVar6);
          (**(code **)(*piVar5 + 0x38))(piVar5,visible);
          break;
        }
        iVar6 = iVar6 + 1;
        iVar3 = iVar3 + -1;
      } while (iVar3 != 0);
    }
  }
  puVar1 = puStack_18;
  *in_FS_OFFSET = uStack_20;
  puStack_18 = &LAB_0064d7fb;
  puStack_1c = (undefined1 *)0x64d7f3;
  FUN_00405400(&local_8,uStack_20,puVar1);
  return;
}


// ====================================================================== //
// addr:      0064d3a4
// name:      SetGameObjectMyCollidedStateName
// signature: DWS-native: procedure SetGameObjectMyCollidedStateName(const statename: String)
// body_size: 39
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007ce44c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyCollidedStateName(const statename: String) */

void __stdcall SetGameObjectMyCollidedStateName(char *statename)

{
  char cVar1;
  undefined1 uVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    uVar2 = FUN_00705d38();
    FUN_007ce44c(uVar2,statename);
  }
  return;
}


// ====================================================================== //
// addr:      0064d874
// name:      SetGameObjectMyCollisionDetection
// signature: DWS-native: procedure SetGameObjectMyCollisionDetection(collisiondetection: Boolean)
// body_size: 45
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_0081fdcc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyCollisionDetection(collisiondetection: Boolean) */

void __stdcall SetGameObjectMyCollisionDetection(bool collisiondetection)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    FUN_0081fdcc(*(undefined4 *)(iVar2 + 0x98),collisiondetection);
  }
  return;
}


// ====================================================================== //
// addr:      0064d4f8
// name:      SetGameObjectMyCollisionExecAsFunc
// signature: DWS-native: procedure SetGameObjectMyCollisionExecAsFunc(val: boolean)
// body_size: 39
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007ce50c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyCollisionExecAsFunc(val: boolean) */

void __stdcall SetGameObjectMyCollisionExecAsFunc(bool val)

{
  char cVar1;
  undefined1 uVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    uVar2 = FUN_00705d38();
    FUN_007ce50c(uVar2,val);
  }
  return;
}


// ====================================================================== //
// addr:      0064d9b8
// name:      SetGameObjectMyCollisionRadius
// signature: DWS-native: function SetGameObjectMyCollisionRadius(r: Float): Float
// body_size: 44
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007cdaf8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function SetGameObjectMyCollisionRadius(r: Float): Float */

float __stdcall SetGameObjectMyCollisionRadius(float r)

{
  float fVar1;
  
  GetDMScriptRoot();
  fVar1 = (float)FUN_00705d48();
  if (SUB41(fVar1,0) != '\0') {
    GetDMScriptRoot();
    FUN_00705d38();
    fVar1 = (float)FUN_007cdaf8();
  }
  return fVar1;
}


// ====================================================================== //
// addr:      00645d08
// name:      SetGameObjectMyCurrentFrame
// signature: DWS-native: procedure SetGameObjectMyCurrentFrame(currentframe: Integer)
// body_size: 104
// callers (0): (none)
// callees (5): FUN_00705d38, FUN_00705d48, FUN_007c76a8, FUN_007c773c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyCurrentFrame(currentframe: Integer) */

void __stdcall SetGameObjectMyCurrentFrame(int currentframe)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    uVar2 = FUN_00705d38();
    FUN_007c773c(uVar2,currentframe);
    GetDMScriptRoot();
    FUN_00705d38();
    iVar3 = FUN_007c76a8();
    iVar3 = *(int *)(iVar3 + 0x98);
    GetDMScriptRoot();
    iVar4 = FUN_00705d38();
    if (iVar3 == *(int *)(iVar4 + 0xa4)) {
      GetDMScriptRoot();
      FUN_00705d38();
      iVar3 = FUN_007c76a8();
      *(int *)(iVar3 + 0xf0) = currentframe;
    }
  }
  return;
}


// ====================================================================== //
// addr:      006487e4
// name:      SetGameObjectMyEpsilonAngle
// signature: DWS-native: procedure SetGameObjectMyEpsilonAngle(epsilonangle: Float)
// body_size: 43
// callers (0): (none)
// callees (3): FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyEpsilonAngle(epsilonangle: Float) */

void __stdcall SetGameObjectMyEpsilonAngle(float epsilonangle)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    *(float *)(*(int *)(iVar2 + 0xcc) + 0x40) = epsilonangle;
  }
  return;
}


// ====================================================================== //
// addr:      0064872c
// name:      SetGameObjectMyEpsilonDistance
// signature: DWS-native: procedure SetGameObjectMyEpsilonDistance(epsilondistance: Float)
// body_size: 43
// callers (0): (none)
// callees (3): FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyEpsilonDistance(epsilondistance: Float) */

void __stdcall SetGameObjectMyEpsilonDistance(float epsilondistance)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    *(float *)(*(int *)(iVar2 + 0xcc) + 0x3c) = epsilondistance;
  }
  return;
}


// ====================================================================== //
// addr:      0064e190
// name:      SetGameObjectMyExecuteStateCollidedGameObjects
// signature: DWS-native: procedure SetGameObjectMyExecuteStateCollidedGameObjects(const state: String)
// body_size: 237
// callers (0): (none)
// callees (13): FUN_00405400, FUN_00405498, FUN_0040be30, FUN_00705d38, FUN_00705d48, FUN_007c330c, FUN_007c3328, FUN_007ca4f8, ... +5 more
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyExecuteStateCollidedGameObjects(const state: String) */

void __stdcall SetGameObjectMyExecuteStateCollidedGameObjects(char *state)

{
  undefined1 *puVar1;
  char cVar2;
  undefined4 uVar3;
  int iVar4;
  int iVar5;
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
  puStack_28 = &LAB_0064e27d;
  uStack_2c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_2c;
  GetDMScriptRoot();
  uVar3 = FUN_00705d38();
  GetDMScriptRoot();
  cVar2 = FUN_00705d48();
  if (cVar2 != '\0') {
    local_10 = 0xffffffff;
    FUN_00405498(&local_c,state);
    iVar4 = FUN_007ce3c0(uVar3);
    iVar4 = iVar4 + -1;
    if (-1 < iVar4) {
      do {
        iVar5 = FUN_007ce3cc(uVar3,iVar4);
        cVar2 = FUN_007c330c(iVar5);
        if (cVar2 != '\0') {
          cVar2 = FUN_007c3328(iVar5);
          if (cVar2 != '\0') {
            local_8 = *(undefined4 *)(*(int *)(*(int *)(iVar5 + 200) + 0x28) + 0x10);
            FUN_00863e74(local_8,local_10,&local_14);
            cVar2 = FUN_0040be30(local_14,local_c);
            if (cVar2 == '\0') {
              local_10 = FUN_00863c3c(local_8,local_c);
            }
            *(undefined4 *)(iVar5 + 0xb4) = uVar3;
            FUN_007ca4f8(iVar5,local_10);
          }
        }
        iVar4 = iVar4 + -1;
      } while (iVar4 != -1);
    }
  }
  puVar1 = puStack_24;
  *in_FS_OFFSET = uStack_2c;
  puStack_24 = &LAB_0064e284;
  puStack_28 = (undefined1 *)0x64e274;
  FUN_00405400(&local_14,uStack_2c,puVar1);
  puStack_28 = (undefined1 *)0x64e27c;
  FUN_00405400(&local_c);
  return;
}


// ====================================================================== //
// addr:      0064d274
// name:      SetGameObjectMyFloatValueInd
// signature: DWS-native: procedure SetGameObjectMyFloatValueInd(index: Integer; value: Float)
// body_size: 47
// callers (0): (none)
// callees (5): FUN_00705d38, FUN_00705d48, FUN_007c32ec, FUN_0086429c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyFloatValueInd(index: Integer; value: Float) */

void __stdcall SetGameObjectMyFloatValueInd(int index,float value)

{
  char cVar1;
  undefined1 uVar2;
  undefined4 extraout_ECX;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    FUN_00705d38();
    uVar2 = FUN_007c32ec();
    FUN_0086429c(uVar2,index,extraout_ECX,value);
  }
  return;
}


// ====================================================================== //
// addr:      00649aa0
// name:      SetGameObjectMyFly
// signature: DWS-native: procedure SetGameObjectMyFly(fly: Boolean)
// body_size: 45
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007cfe74, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyFly(fly: Boolean) */

void __stdcall SetGameObjectMyFly(bool fly)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    FUN_00705d38();
    iVar2 = FUN_007cfe74();
    *(bool *)(iVar2 + 0x9c) = fly;
  }
  return;
}


// ====================================================================== //
// addr:      0064d1f4
// name:      SetGameObjectMyIntValueInd
// signature: DWS-native: procedure SetGameObjectMyIntValueInd(index: Integer; value: Integer)
// body_size: 66
// callers (0): (none)
// callees (6): FUN_00705d38, FUN_00705d48, FUN_007c32ec, FUN_007c330c, FUN_00864350, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyIntValueInd(index: Integer; value: Integer) */

void __stdcall SetGameObjectMyIntValueInd(int index,int value)

{
  char cVar1;
  undefined1 uVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    FUN_00705d38();
    cVar1 = FUN_007c330c();
    if (cVar1 != '\0') {
      GetDMScriptRoot();
      FUN_00705d38();
      uVar2 = FUN_007c32ec();
      FUN_00864350(uVar2,index,value);
    }
  }
  return;
}


// ====================================================================== //
// addr:      00649d48
// name:      SetGameObjectMyInterval
// signature: DWS-native: procedure SetGameObjectMyInterval(interval: Integer)
// body_size: 45
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007c76a8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyInterval(interval: Integer) */

void __stdcall SetGameObjectMyInterval(int interval)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    FUN_00705d38();
    iVar2 = FUN_007c76a8();
    *(int *)(iVar2 + 0xfc) = interval;
  }
  return;
}


// ====================================================================== //
// addr:      0064d340
// name:      SetGameObjectMyKeyNameInd
// signature: DWS-native: procedure SetGameObjectMyKeyNameInd(index: Integer; const name: String)
// body_size: 47
// callers (0): (none)
// callees (5): FUN_00705d38, FUN_00705d48, FUN_007c32ec, FUN_008644a0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyKeyNameInd(index: Integer; const name: String) */

void __stdcall SetGameObjectMyKeyNameInd(int index,char *name)

{
  char cVar1;
  undefined1 uVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    FUN_00705d38();
    uVar2 = FUN_007c32ec();
    FUN_008644a0(uVar2,index,name);
  }
  return;
}


// ====================================================================== //
// addr:      0064e3a8
// name:      SetGameObjectMyLODActorIndex
// signature: DWS-native: procedure SetGameObjectMyLODActorIndex(index: Integer)
// body_size: 40
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007c75c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyLODActorIndex(index: Integer) */

void __stdcall SetGameObjectMyLODActorIndex(int index)

{
  char cVar1;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    FUN_00705d38();
    FUN_007c75c8();
  }
  return;
}


// ====================================================================== //
// addr:      0064baac
// name:      SetGameObjectMyLODActorName
// signature: DWS-native: procedure SetGameObjectMyLODActorName(const lodactorname: String)
// body_size: 39
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007c74e8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyLODActorName(const lodactorname: String) */

void __stdcall SetGameObjectMyLODActorName(char *lodactorname)

{
  char cVar1;
  undefined1 uVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    uVar2 = FUN_00705d38();
    FUN_007c74e8(uVar2,lodactorname);
  }
  return;
}


// ====================================================================== //
// addr:      00645f74
// name:      SetGameObjectMyMaterialName
// signature: DWS-native: procedure SetGameObjectMyMaterialName(const materialname: String)
// body_size: 64
// callers (0): (none)
// callees (5): FUN_00568c70, FUN_00705d38, FUN_00705d48, FUN_007c7cbc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyMaterialName(const materialname: String) */

void __stdcall SetGameObjectMyMaterialName(char *materialname)

{
  char cVar1;
  int iVar2;
  undefined4 uVar3;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    iVar2 = FUN_00568c70(*(undefined4 *)(iVar2 + 0xa4));
    if (iVar2 != 0) {
      GetDMScriptRoot();
      uVar3 = FUN_00705d38();
      FUN_007c7cbc(uVar3,materialname);
    }
  }
  return;
}


// ====================================================================== //
// addr:      00648b6c
// name:      SetGameObjectMyOffsetY
// signature: DWS-native: procedure SetGameObjectMyOffsetY(y: Float)
// body_size: 46
// callers (0): (none)
// callees (3): FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyOffsetY(y: Float) */

void __stdcall SetGameObjectMyOffsetY(float y)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    *(float *)(*(int *)(*(int *)(iVar2 + 200) + 0x4c) + 0x10) = y;
  }
  return;
}


// ====================================================================== //
// addr:      0064a774
// name:      SetGameObjectMyOnStateArrowTargetReached
// signature: DWS-native: procedure SetGameObjectMyOnStateArrowTargetReached(const state: String)
// body_size: 50
// callers (0): (none)
// callees (4): FUN_00405454, FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyOnStateArrowTargetReached(const state: String) */

void __stdcall SetGameObjectMyOnStateArrowTargetReached(char *state)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    FUN_00405454(*(int *)(iVar2 + 0xcc) + 0xe0,state);
  }
  return;
}


// ====================================================================== //
// addr:      0064cc90
// name:      SetGameObjectMyOnStateCollectingPointReached
// signature: DWS-native: procedure SetGameObjectMyOnStateCollectingPointReached(const state: String)
// body_size: 45
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007d208c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyOnStateCollectingPointReached(const state: String) */

void __stdcall SetGameObjectMyOnStateCollectingPointReached(char *state)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    FUN_007d208c(*(undefined4 *)(iVar2 + 0xcc),state);
  }
  return;
}


// ====================================================================== //
// addr:      0064a690
// name:      SetGameObjectMyOnStateDirectionReached
// signature: DWS-native: procedure SetGameObjectMyOnStateDirectionReached(const state: String)
// body_size: 50
// callers (0): (none)
// callees (4): FUN_00405454, FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyOnStateDirectionReached(const state: String) */

void __stdcall SetGameObjectMyOnStateDirectionReached(char *state)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    FUN_00405454(*(int *)(iVar2 + 0xcc) + 0x98,state);
  }
  return;
}


// ====================================================================== //
// addr:      0064a0bc
// name:      SetGameObjectMyOnStateDistanceToPoint
// signature: DWS-native: procedure SetGameObjectMyOnStateDistanceToPoint(const state: String; distance: Float)
// body_size: 70
// callers (0): (none)
// callees (4): FUN_00405454, FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyOnStateDistanceToPoint(const state: String; distance: Float)
    */

void __stdcall SetGameObjectMyOnStateDistanceToPoint(char *state,float distance)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    FUN_00405454(*(int *)(iVar2 + 0xcc) + 100,state);
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    *(float *)(*(int *)(iVar2 + 0xcc) + 0x54) = distance;
  }
  return;
}


// ====================================================================== //
// addr:      00649f00
// name:      SetGameObjectMyOnStateEndCyclesReached
// signature: DWS-native: procedure SetGameObjectMyOnStateEndCyclesReached(const state: String)
// body_size: 45
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_0086f3f8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyOnStateEndCyclesReached(const state: String) */

void __stdcall SetGameObjectMyOnStateEndCyclesReached(char *state)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    FUN_0086f3f8(*(undefined4 *)(iVar2 + 0xd4),state);
  }
  return;
}


// ====================================================================== //
// addr:      00649730
// name:      SetGameObjectMyOnStateEndFrameReached
// signature: DWS-native: procedure SetGameObjectMyOnStateEndFrameReached(const state: String)
// body_size: 39
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007d05a4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyOnStateEndFrameReached(const state: String) */

void __stdcall SetGameObjectMyOnStateEndFrameReached(char *state)

{
  char cVar1;
  undefined1 uVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    uVar2 = FUN_00705d38();
    FUN_007d05a4(uVar2,state);
  }
  return;
}


// ====================================================================== //
// addr:      00649994
// name:      SetGameObjectMyOnStateEndPointReached
// signature: DWS-native: procedure SetGameObjectMyOnStateEndPointReached(const state: String)
// body_size: 45
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007d2070, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyOnStateEndPointReached(const state: String) */

void __stdcall SetGameObjectMyOnStateEndPointReached(char *state)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    FUN_007d2070(*(undefined4 *)(iVar2 + 0xcc),state);
  }
  return;
}


// ====================================================================== //
// addr:      0064c604
// name:      SetGameObjectMyOnStateFBEndCyclesReached
// signature: DWS-native: procedure SetGameObjectMyOnStateFBEndCyclesReached(const state: String)
// body_size: 45
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_0086f448, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyOnStateFBEndCyclesReached(const state: String) */

void __stdcall SetGameObjectMyOnStateFBEndCyclesReached(char *state)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    FUN_0086f448(*(undefined4 *)(iVar2 + 0xd4),state);
  }
  return;
}


// ====================================================================== //
// addr:      00649674
// name:      SetGameObjectMyOnStateFrameChanged
// signature: DWS-native: procedure SetGameObjectMyOnStateFrameChanged(const state: String)
// body_size: 39
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007d0570, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyOnStateFrameChanged(const state: String) */

void __stdcall SetGameObjectMyOnStateFrameChanged(char *state)

{
  char cVar1;
  undefined1 uVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    uVar2 = FUN_00705d38();
    FUN_007d0570(uVar2,state);
  }
  return;
}


// ====================================================================== //
// addr:      0064ad10
// name:      SetGameObjectMyOnStateObservationTargetReached
// signature: DWS-native: procedure SetGameObjectMyOnStateObservationTargetReached(const state: String)
// body_size: 50
// callers (0): (none)
// callees (4): FUN_00405454, FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyOnStateObservationTargetReached(const state: String) */

void __stdcall SetGameObjectMyOnStateObservationTargetReached(char *state)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    FUN_00405454(*(int *)(iVar2 + 0xcc) + 0x98,state);
  }
  return;
}


// ====================================================================== //
// addr:      006498c0
// name:      SetGameObjectMyOnStatePointChanged
// signature: DWS-native: procedure SetGameObjectMyOnStatePointChanged(const state: String)
// body_size: 48
// callers (0): (none)
// callees (4): FUN_00405454, FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyOnStatePointChanged(const state: String) */

void __stdcall SetGameObjectMyOnStatePointChanged(char *state)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    FUN_00405454(*(int *)(iVar2 + 0xcc) + 0x58,state);
  }
  return;
}


// ====================================================================== //
// addr:      00649fd4
// name:      SetGameObjectMyOnStateStartCyclesReached
// signature: DWS-native: procedure SetGameObjectMyOnStateStartCyclesReached(const state: String)
// body_size: 45
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_0086f420, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyOnStateStartCyclesReached(const state: String) */

void __stdcall SetGameObjectMyOnStateStartCyclesReached(char *state)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    FUN_0086f420(*(undefined4 *)(iVar2 + 0xd4),state);
  }
  return;
}


// ====================================================================== //
// addr:      006497ec
// name:      SetGameObjectMyOnStateStartFrameReached
// signature: DWS-native: procedure SetGameObjectMyOnStateStartFrameReached(const state: String)
// body_size: 39
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007d05d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyOnStateStartFrameReached(const state: String) */

void __stdcall SetGameObjectMyOnStateStartFrameReached(char *state)

{
  char cVar1;
  undefined1 uVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    uVar2 = FUN_00705d38();
    FUN_007d05d8(uVar2,state);
  }
  return;
}


// ====================================================================== //
// addr:      00649a70
// name:      SetGameObjectMyOnStateStartPointReached
// signature: DWS-native: procedure SetGameObjectMyOnStateStartPointReached(const state: String)
// body_size: 48
// callers (0): (none)
// callees (4): FUN_00405454, FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyOnStateStartPointReached(const state: String) */

void __stdcall SetGameObjectMyOnStateStartPointReached(char *state)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    FUN_00405454(*(int *)(iVar2 + 0xcc) + 0x60,state);
  }
  return;
}


// ====================================================================== //
// addr:      0064af0c
// name:      SetGameObjectMyPicked
// signature: DWS-native: procedure SetGameObjectMyPicked(picked: Boolean)
// body_size: 248
// callers (0): (none)
// callees (5): FUN_00705d38, FUN_00705d48, FUN_0075e72c, FUN_0075e734, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyPicked(picked: Boolean) */

void __stdcall SetGameObjectMyPicked(bool picked)

{
  int *piVar1;
  char cVar2;
  int iVar3;
  undefined4 uVar4;
  
  GetDMScriptRoot();
  cVar2 = FUN_00705d48();
  if (cVar2 != '\0') {
    GetDMScriptRoot();
    iVar3 = FUN_00705d38();
    *(bool *)(iVar3 + 0x150) = picked;
    if (picked) {
      iVar3 = GetDMScriptRoot();
      if (*(int *)(*(int *)(iVar3 + 0x4c) + 100) != 0) {
        GetDMScriptRoot();
        uVar4 = FUN_00705d38();
        iVar3 = GetDMScriptRoot();
        piVar1 = *(int **)(*(int *)(*(int *)(iVar3 + 0x4c) + 100) + 0x164);
        (**(code **)(*piVar1 + 4))(piVar1,uVar4);
      }
      iVar3 = GetDMScriptRoot();
      if (*(int *)(*(int *)(iVar3 + 0x4c) + 0x68) != 0) {
        GetDMScriptRoot();
        uVar4 = FUN_00705d38();
        iVar3 = GetDMScriptRoot();
        FUN_0075e72c(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x68) + 0xf0),uVar4);
      }
    }
    else {
      iVar3 = GetDMScriptRoot();
      if (*(int *)(*(int *)(iVar3 + 0x4c) + 100) != 0) {
        GetDMScriptRoot();
        uVar4 = FUN_00705d38();
        iVar3 = GetDMScriptRoot();
        piVar1 = *(int **)(*(int *)(*(int *)(iVar3 + 0x4c) + 100) + 0x164);
        (**(code **)(*piVar1 + 8))(piVar1,uVar4);
      }
      iVar3 = GetDMScriptRoot();
      if (*(int *)(*(int *)(iVar3 + 0x4c) + 0x68) != 0) {
        GetDMScriptRoot();
        uVar4 = FUN_00705d38();
        iVar3 = GetDMScriptRoot();
        FUN_0075e734(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x68) + 0xf0),uVar4);
      }
    }
  }
  return;
}


// ====================================================================== //
// addr:      00647454
// name:      SetGameObjectMyPitchAngle
// signature: DWS-native: procedure SetGameObjectMyPitchAngle(pitchangle: Float)
// body_size: 39
// callers (0): (none)
// callees (4): FUN_004cb1b4, FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyPitchAngle(pitchangle: Float) */

void __stdcall SetGameObjectMyPitchAngle(float pitchangle)

{
  char cVar1;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    FUN_00705d38();
    FUN_004cb1b4();
  }
  return;
}


// ====================================================================== //
// addr:      0064ace8
// name:      SetGameObjectMyPlayableObject
// signature: DWS-native: procedure SetGameObjectMyPlayableObject(playableobject: Boolean)
// body_size: 39
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007c7ed8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyPlayableObject(playableobject: Boolean) */

void __stdcall SetGameObjectMyPlayableObject(bool playableobject)

{
  char cVar1;
  undefined1 uVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    uVar2 = FUN_00705d38();
    FUN_007c7ed8(uVar2,playableobject);
  }
  return;
}


// ====================================================================== //
// addr:      00648600
// name:      SetGameObjectMyPlayerName
// signature: DWS-native: procedure SetGameObjectMyPlayerName(const newplayername: String)
// body_size: 39
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007c7e30, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyPlayerName(const newplayername: String) */

void __stdcall SetGameObjectMyPlayerName(char *newplayername)

{
  char cVar1;
  undefined1 uVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    uVar2 = FUN_00705d38();
    FUN_007c7e30(uVar2,newplayername);
  }
  return;
}


// ====================================================================== //
// addr:      00646e4c
// name:      SetGameObjectMyPosition
// signature: DWS-native: procedure SetGameObjectMyPosition(x: Float; y: Float; z: Float)
// body_size: 144
// callers (0): (none)
// callees (4): FUN_004c9f24, FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyPosition(x: Float; y: Float; z: Float) */

void __stdcall SetGameObjectMyPosition(float x,float y,float z)

{
  undefined4 uVar1;
  char cVar2;
  int iVar3;
  int *piVar4;
  
  GetDMScriptRoot();
  cVar2 = FUN_00705d48();
  if (cVar2 != '\0') {
    GetDMScriptRoot();
    iVar3 = FUN_00705d38();
    *(float *)(*(int *)(iVar3 + 0x44) + 0x1c) = x;
    GetDMScriptRoot();
    iVar3 = FUN_00705d38();
    *(float *)(*(int *)(iVar3 + 0x44) + 0x20) = y;
    GetDMScriptRoot();
    iVar3 = FUN_00705d38();
    *(float *)(*(int *)(iVar3 + 0x44) + 0x24) = z;
    GetDMScriptRoot();
    piVar4 = (int *)FUN_00705d38();
    (**(code **)(*piVar4 + 0xa8))();
    GetDMScriptRoot();
    FUN_00705d38();
    FUN_004c9f24();
    GetDMScriptRoot();
    iVar3 = FUN_00705d38();
    uVar1 = *(undefined4 *)(iVar3 + 0x44);
    GetDMScriptRoot();
    piVar4 = (int *)FUN_00705d38();
    (**(code **)(*piVar4 + 0xa4))(piVar4,uVar1);
  }
  return;
}


// ====================================================================== //
// addr:      00650a28
// name:      SetGameObjectMyRayCastNormalizeFrameChanged
// signature: DWS-native: procedure SetGameObjectMyRayCastNormalizeFrameChanged(mode: Boolean)
// body_size: 93
// callers (0): (none)
// callees (3): FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyRayCastNormalizeFrameChanged(mode: Boolean) */

void __stdcall SetGameObjectMyRayCastNormalizeFrameChanged(bool mode)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    if (mode) {
      GetDMScriptRoot();
      uVar2 = FUN_00705d38();
      GetDMScriptRoot();
      iVar3 = FUN_00705d38();
      *(undefined4 *)(iVar3 + 0x114) = uVar2;
      *(code **)(iVar3 + 0x110) = FUN_007cf4dc;
    }
    else {
      GetDMScriptRoot();
      iVar3 = FUN_00705d38();
      *(undefined4 *)(iVar3 + 0x110) = 0;
      *(undefined4 *)(iVar3 + 0x114) = 0;
    }
  }
  return;
}


// ====================================================================== //
// addr:      006474fc
// name:      SetGameObjectMyRollAngle
// signature: DWS-native: procedure SetGameObjectMyRollAngle(rollangle: Float)
// body_size: 39
// callers (0): (none)
// callees (4): FUN_004cb374, FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyRollAngle(rollangle: Float) */

void __stdcall SetGameObjectMyRollAngle(float rollangle)

{
  char cVar1;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    FUN_00705d38();
    FUN_004cb374();
  }
  return;
}


// ====================================================================== //
// addr:      00649480
// name:      SetGameObjectMyRotatingTargetCoords
// signature: DWS-native: procedure SetGameObjectMyRotatingTargetCoords(x: Float; y: Float; z: Float)
// body_size: 87
// callers (0): (none)
// callees (3): FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyRotatingTargetCoords(x: Float; y: Float; z: Float) */

void __stdcall SetGameObjectMyRotatingTargetCoords(float x,float y,float z)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    iVar2 = *(int *)(iVar2 + 0xcc);
    *(float *)(iVar2 + 0x8c) = x;
    *(float *)(iVar2 + 0x90) = y;
    *(float *)(iVar2 + 0x94) = z;
  }
  return;
}


// ====================================================================== //
// addr:      00649344
// name:      SetGameObjectMyRotatingTargetVector
// signature: DWS-native: procedure SetGameObjectMyRotatingTargetVector(x: Float; y: Float; z: Float)
// body_size: 87
// callers (0): (none)
// callees (3): FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyRotatingTargetVector(x: Float; y: Float; z: Float) */

void __stdcall SetGameObjectMyRotatingTargetVector(float x,float y,float z)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    iVar2 = *(int *)(iVar2 + 0xcc);
    *(float *)(iVar2 + 0x80) = x;
    *(float *)(iVar2 + 0x84) = y;
    *(float *)(iVar2 + 0x88) = z;
  }
  return;
}


// ====================================================================== //
// addr:      0064deac
// name:      SetGameObjectMyRuleCollidedExecEn
// signature: DWS-native: procedure SetGameObjectMyRuleCollidedExecEn(cerq: Integer; fov: Float; bignoremovemode: Boolean)
// body_size: 75
// callers (0): (none)
// callees (6): FUN_00705d38, FUN_00705d48, FUN_007d031c, FUN_007d0344, FUN_007d0370, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyRuleCollidedExecEn(cerq: Integer; fov: Float;
   bignoremovemode: Boolean) */

void __stdcall SetGameObjectMyRuleCollidedExecEn(int cerq,float fov,bool bignoremovemode)

{
  char cVar1;
  undefined1 uVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    uVar2 = FUN_00705d38();
    FUN_007d031c(uVar2,(undefined1)cerq);
    GetDMScriptRoot();
    FUN_00705d38();
    FUN_007d0344();
    GetDMScriptRoot();
    uVar2 = FUN_00705d38();
    FUN_007d0370(uVar2,bignoremovemode);
  }
  return;
}


// ====================================================================== //
// addr:      0064de60
// name:      SetGameObjectMyRuleCollidedExecFr
// signature: DWS-native: procedure SetGameObjectMyRuleCollidedExecFr(cerq: Integer; fov: Float; bignoremovemode: Boolean)
// body_size: 75
// callers (0): (none)
// callees (6): FUN_00705d38, FUN_00705d48, FUN_007d02a8, FUN_007d02d0, FUN_007d02fc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyRuleCollidedExecFr(cerq: Integer; fov: Float;
   bignoremovemode: Boolean) */

void __stdcall SetGameObjectMyRuleCollidedExecFr(int cerq,float fov,bool bignoremovemode)

{
  char cVar1;
  undefined1 uVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    uVar2 = FUN_00705d38();
    FUN_007d02a8(uVar2,(undefined1)cerq);
    GetDMScriptRoot();
    FUN_00705d38();
    FUN_007d02d0();
    GetDMScriptRoot();
    uVar2 = FUN_00705d38();
    FUN_007d02fc(uVar2,bignoremovemode);
  }
  return;
}


// ====================================================================== //
// addr:      0064def8
// name:      SetGameObjectMyRuleCollidedExecNl
// signature: DWS-native: procedure SetGameObjectMyRuleCollidedExecNl(cerq: Integer; fov: Float; bignoremovemode: Boolean)
// body_size: 75
// callers (0): (none)
// callees (6): FUN_00705d38, FUN_00705d48, FUN_007d0390, FUN_007d03b8, FUN_007d03e4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyRuleCollidedExecNl(cerq: Integer; fov: Float;
   bignoremovemode: Boolean) */

void __stdcall SetGameObjectMyRuleCollidedExecNl(int cerq,float fov,bool bignoremovemode)

{
  char cVar1;
  undefined1 uVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    uVar2 = FUN_00705d38();
    FUN_007d0390(uVar2,(undefined1)cerq);
    GetDMScriptRoot();
    FUN_00705d38();
    FUN_007d03b8();
    GetDMScriptRoot();
    uVar2 = FUN_00705d38();
    FUN_007d03e4(uVar2,bignoremovemode);
  }
  return;
}


// ====================================================================== //
// addr:      0064e044
// name:      SetGameObjectMyRuleUnCollidedExecEn
// signature: DWS-native: procedure SetGameObjectMyRuleUnCollidedExecEn(cerq: Integer; fov: Float; bignoremovemode: Boolean)
// body_size: 75
// callers (0): (none)
// callees (6): FUN_00705d38, FUN_00705d48, FUN_007d0498, FUN_007d04c0, FUN_007d04ec, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyRuleUnCollidedExecEn(cerq: Integer; fov: Float;
   bignoremovemode: Boolean) */

void __stdcall SetGameObjectMyRuleUnCollidedExecEn(int cerq,float fov,bool bignoremovemode)

{
  char cVar1;
  undefined1 uVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    uVar2 = FUN_00705d38();
    FUN_007d0498(uVar2,(undefined1)cerq);
    GetDMScriptRoot();
    FUN_00705d38();
    FUN_007d04c0();
    GetDMScriptRoot();
    uVar2 = FUN_00705d38();
    FUN_007d04ec(uVar2,bignoremovemode);
  }
  return;
}


// ====================================================================== //
// addr:      0064dff8
// name:      SetGameObjectMyRuleUnCollidedExecFr
// signature: DWS-native: procedure SetGameObjectMyRuleUnCollidedExecFr(cerq: Integer; fov: Float; bignoremovemode: Boolean)
// body_size: 75
// callers (0): (none)
// callees (6): FUN_00705d38, FUN_00705d48, FUN_007d0404, FUN_007d042c, FUN_007d0458, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyRuleUnCollidedExecFr(cerq: Integer; fov: Float;
   bignoremovemode: Boolean) */

void __stdcall SetGameObjectMyRuleUnCollidedExecFr(int cerq,float fov,bool bignoremovemode)

{
  char cVar1;
  undefined1 uVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    uVar2 = FUN_00705d38();
    FUN_007d0404(uVar2,(undefined1)cerq);
    GetDMScriptRoot();
    FUN_00705d38();
    FUN_007d042c();
    GetDMScriptRoot();
    uVar2 = FUN_00705d38();
    FUN_007d0458(uVar2,bignoremovemode);
  }
  return;
}


// ====================================================================== //
// addr:      0064e090
// name:      SetGameObjectMyRuleUnCollidedExecNl
// signature: DWS-native: procedure SetGameObjectMyRuleUnCollidedExecNl(cerq: Integer; fov: Float; bignoremovemode: Boolean)
// body_size: 75
// callers (0): (none)
// callees (6): FUN_00705d38, FUN_00705d48, FUN_007d050c, FUN_007d0534, FUN_007d0560, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyRuleUnCollidedExecNl(cerq: Integer; fov: Float;
   bignoremovemode: Boolean) */

void __stdcall SetGameObjectMyRuleUnCollidedExecNl(int cerq,float fov,bool bignoremovemode)

{
  char cVar1;
  undefined1 uVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    uVar2 = FUN_00705d38();
    FUN_007d050c(uVar2,(undefined1)cerq);
    GetDMScriptRoot();
    FUN_00705d38();
    FUN_007d0534();
    GetDMScriptRoot();
    uVar2 = FUN_00705d38();
    FUN_007d0560(uVar2,bignoremovemode);
  }
  return;
}


// ====================================================================== //
// addr:      0064770c
// name:      SetGameObjectMyScale
// signature: DWS-native: procedure SetGameObjectMyScale(x: Float; y: Float; z: Float)
// body_size: 48
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_00890c10, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyScale(x: Float; y: Float; z: Float) */

void __stdcall SetGameObjectMyScale(float x,float y,float z)

{
  char cVar1;
  int iVar2;
  undefined4 extraout_ECX;
  undefined4 extraout_EDX;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    FUN_00890c10(*(undefined4 *)(iVar2 + 0x50),extraout_EDX,extraout_ECX,z,y,x);
  }
  return;
}


// ====================================================================== //
// addr:      006461d4
// name:      SetGameObjectMyStateMachineActive
// signature: DWS-native: procedure SetGameObjectMyStateMachineActive(active: Boolean)
// body_size: 39
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007c3338, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyStateMachineActive(active: Boolean) */

void __stdcall SetGameObjectMyStateMachineActive(bool active)

{
  char cVar1;
  undefined1 uVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    uVar2 = FUN_00705d38();
    FUN_007c3338(uVar2,active);
  }
  return;
}


// ====================================================================== //
// addr:      00648024
// name:      SetGameObjectMyStateMachineInterval
// signature: DWS-native: procedure SetGameObjectMyStateMachineInterval(interval: Integer)
// body_size: 39
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007c33e0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyStateMachineInterval(interval: Integer) */

void __stdcall SetGameObjectMyStateMachineInterval(int interval)

{
  char cVar1;
  undefined1 uVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    uVar2 = FUN_00705d38();
    FUN_007c33e0(uVar2,interval);
  }
  return;
}


// ====================================================================== //
// addr:      00647f60
// name:      SetGameObjectMyStateTargetPosition
// signature: DWS-native: procedure SetGameObjectMyStateTargetPosition(x: Float; y: Float; z: Float)
// body_size: 63
// callers (0): (none)
// callees (5): FUN_004a2144, FUN_00705d38, FUN_00705d48, FUN_007ca574, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyStateTargetPosition(x: Float; y: Float; z: Float) */

void __stdcall SetGameObjectMyStateTargetPosition(float x,float y,float z)

{
  char cVar1;
  undefined4 uVar2;
  undefined1 local_10 [12];
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    FUN_004a2144(local_10);
    GetDMScriptRoot();
    uVar2 = FUN_00705d38();
    FUN_007ca574(uVar2,local_10);
  }
  return;
}


// ====================================================================== //
// addr:      0064ef8c
// name:      SetGameObjectMyStatesTag
// signature: DWS-native: procedure SetGameObjectMyStatesTag(astatestag: Integer)
// body_size: 39
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007cee7c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyStatesTag(astatestag: Integer) */

void __stdcall SetGameObjectMyStatesTag(int astatestag)

{
  char cVar1;
  undefined1 uVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    uVar2 = FUN_00705d38();
    FUN_007cee7c(uVar2,astatestag);
  }
  return;
}


// ====================================================================== //
// addr:      0064efd4
// name:      SetGameObjectMyStatesTagDirect
// signature: DWS-native: procedure SetGameObjectMyStatesTagDirect(statestag: Integer)
// body_size: 40
// callers (0): (none)
// callees (3): FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyStatesTagDirect(statestag: Integer) */

void __stdcall SetGameObjectMyStatesTagDirect(int statestag)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    *(int *)(iVar2 + 0x188) = statestag;
  }
  return;
}


// ====================================================================== //
// addr:      0064f100
// name:      SetGameObjectMyStatesTagForceUpdate
// signature: DWS-native: procedure SetGameObjectMyStatesTagForceUpdate
// body_size: 55
// callers (0): (none)
// callees (3): FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyStatesTagForceUpdate */

void __stdcall SetGameObjectMyStatesTagForceUpdate(void)

{
  byte bVar1;
  char cVar2;
  int iVar3;
  
  GetDMScriptRoot();
  cVar2 = FUN_00705d48();
  if (cVar2 != '\0') {
    GetDMScriptRoot();
    iVar3 = FUN_00705d38();
    bVar1 = *(byte *)(iVar3 + 400);
    GetDMScriptRoot();
    iVar3 = FUN_00705d38();
    *(byte *)(iVar3 + 400) = bVar1 | 8;
  }
  return;
}


// ====================================================================== //
// addr:      00648c24
// name:      SetGameObjectMyTargetObjectByHandle
// signature: DWS-native: procedure SetGameObjectMyTargetObjectByHandle(gohandle: Integer)
// body_size: 84
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyTargetObjectByHandle(gohandle: Integer) */

void __stdcall SetGameObjectMyTargetObjectByHandle(int gohandle)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    uVar2 = GetDMScriptRoot();
    iVar3 = FUN_00706090(uVar2,gohandle);
    if (iVar3 == 0) {
      GetDMScriptRoot();
      iVar3 = FUN_00705d38();
      *(undefined4 *)(*(int *)(iVar3 + 0xcc) + 0x78) = 0;
    }
    else {
      GetDMScriptRoot();
      iVar4 = FUN_00705d38();
      *(int *)(*(int *)(iVar4 + 0xcc) + 0x78) = iVar3;
    }
  }
  return;
}


// ====================================================================== //
// addr:      00648cac
// name:      SetGameObjectMyTargetRotatingMode
// signature: DWS-native: procedure SetGameObjectMyTargetRotatingMode(const rotatingmode: String)
// body_size: 52
// callers (0): (none)
// callees (5): FUN_00705d38, FUN_00705d48, FUN_007d2788, FUN_008470d4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyTargetRotatingMode(const rotatingmode: String) */

void __stdcall SetGameObjectMyTargetRotatingMode(char *rotatingmode)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    uVar2 = FUN_008470d4(rotatingmode);
    GetDMScriptRoot();
    iVar3 = FUN_00705d38();
    FUN_007d2788(*(undefined4 *)(iVar3 + 0xcc),uVar2);
  }
  return;
}


// ====================================================================== //
// addr:      00646488
// name:      SetGameObjectMyTrackPointAnimationNames
// signature: DWS-native: procedure SetGameObjectMyTrackPointAnimationNames(const animationnamemove: String; const animationnamestand: String)
// body_size: 75
// callers (0): (none)
// callees (4): FUN_00405454, FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyTrackPointAnimationNames(const animationnamemove: String;
   const animationnamestand: String) */

void __stdcall
SetGameObjectMyTrackPointAnimationNames(char *animationnamemove,char *animationnamestand)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    FUN_00405454(*(int *)(iVar2 + 0xcc) + 0x4c,animationnamemove);
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    FUN_00405454(*(int *)(iVar2 + 0xcc) + 0x50,animationnamestand);
  }
  return;
}


// ====================================================================== //
// addr:      006463b4
// name:      SetGameObjectMyTrackPointCurrentPointIndex
// signature: DWS-native: procedure SetGameObjectMyTrackPointCurrentPointIndex(currentpointindex: Integer)
// body_size: 45
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007d1d34, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyTrackPointCurrentPointIndex(currentpointindex: Integer) */

void __stdcall SetGameObjectMyTrackPointCurrentPointIndex(int currentpointindex)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    FUN_007d1d34(*(undefined4 *)(iVar2 + 0xcc),currentpointindex);
  }
  return;
}


// ====================================================================== //
// addr:      0064789c
// name:      SetGameObjectMyTrackPointMoveStep
// signature: DWS-native: procedure SetGameObjectMyTrackPointMoveStep(movestep: Float)
// body_size: 45
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007d5cf4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyTrackPointMoveStep(movestep: Float) */

void __stdcall SetGameObjectMyTrackPointMoveStep(float movestep)

{
  char cVar1;
  int iVar2;
  undefined4 extraout_ECX;
  undefined4 extraout_EDX;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    FUN_007d5cf4(*(undefined4 *)(iVar2 + 0xcc),extraout_EDX,extraout_ECX,movestep);
  }
  return;
}


// ====================================================================== //
// addr:      0064780c
// name:      SetGameObjectMyTrackPointMoveStepInterval
// signature: DWS-native: procedure SetGameObjectMyTrackPointMoveStepInterval(movestepinterval: Integer)
// body_size: 43
// callers (0): (none)
// callees (3): FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyTrackPointMoveStepInterval(movestepinterval: Integer) */

void __stdcall SetGameObjectMyTrackPointMoveStepInterval(int movestepinterval)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    *(int *)(*(int *)(iVar2 + 0xcc) + 0x2c) = movestepinterval;
  }
  return;
}


// ====================================================================== //
// addr:      006462fc
// name:      SetGameObjectMyTrackPointMovementMode
// signature: DWS-native: procedure SetGameObjectMyTrackPointMovementMode(const movementmode: String)
// body_size: 52
// callers (0): (none)
// callees (5): FUN_00705d38, FUN_00705d48, FUN_007d1aa0, FUN_0084709c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyTrackPointMovementMode(const movementmode: String) */

void __stdcall SetGameObjectMyTrackPointMovementMode(char *movementmode)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    uVar2 = FUN_0084709c(movementmode);
    GetDMScriptRoot();
    iVar3 = FUN_00705d38();
    FUN_007d1aa0(*(undefined4 *)(iVar3 + 0xcc),uVar2);
  }
  return;
}


// ====================================================================== //
// addr:      00657488
// name:      SetGameObjectMyTrackPointSkipEpsilon
// signature: DWS-native: procedure SetGameObjectMyTrackPointSkipEpsilon(const val: Float)
// body_size: 46
// callers (0): (none)
// callees (3): FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyTrackPointSkipEpsilon(const val: Float) */

void __stdcall SetGameObjectMyTrackPointSkipEpsilon(float val)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    *(float *)(*(int *)(iVar2 + 0xcc) + 0x170) = val;
  }
  return;
}


// ====================================================================== //
// addr:      006573c8
// name:      SetGameObjectMyTrackPointSkipFactor
// signature: DWS-native: procedure SetGameObjectMyTrackPointSkipFactor(const val: Float)
// body_size: 46
// callers (0): (none)
// callees (3): FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyTrackPointSkipFactor(const val: Float) */

void __stdcall SetGameObjectMyTrackPointSkipFactor(float val)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    *(float *)(*(int *)(iVar2 + 0xcc) + 0x16c) = val;
  }
  return;
}


// ====================================================================== //
// addr:      00657314
// name:      SetGameObjectMyTrackPointSkipPoints
// signature: DWS-native: procedure SetGameObjectMyTrackPointSkipPoints(const val: Boolean)
// body_size: 46
// callers (0): (none)
// callees (3): FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyTrackPointSkipPoints(const val: Boolean) */

void __stdcall SetGameObjectMyTrackPointSkipPoints(bool val)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    *(bool *)(*(int *)(iVar2 + 0xcc) + 0x168) = val;
  }
  return;
}


// ====================================================================== //
// addr:      0065753c
// name:      SetGameObjectMyTrackPointSkipQuadTree
// signature: DWS-native: procedure SetGameObjectMyTrackPointSkipQuadTree(const val: Integer)
// body_size: 46
// callers (0): (none)
// callees (3): FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyTrackPointSkipQuadTree(const val: Integer) */

void __stdcall SetGameObjectMyTrackPointSkipQuadTree(int val)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    *(int *)(*(int *)(iVar2 + 0xcc) + 0x174) = val;
  }
  return;
}


// ====================================================================== //
// addr:      006479f8
// name:      SetGameObjectMyTrackPointTurnStep
// signature: DWS-native: procedure SetGameObjectMyTrackPointTurnStep(turnstep: Float)
// body_size: 43
// callers (0): (none)
// callees (3): FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyTrackPointTurnStep(turnstep: Float) */

void __stdcall SetGameObjectMyTrackPointTurnStep(float turnstep)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    *(float *)(*(int *)(iVar2 + 0xcc) + 0x38) = turnstep;
  }
  return;
}


// ====================================================================== //
// addr:      00647944
// name:      SetGameObjectMyTrackPointTurnStepInterval
// signature: DWS-native: procedure SetGameObjectMyTrackPointTurnStepInterval(turnstepinterval: Integer)
// body_size: 43
// callers (0): (none)
// callees (3): FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyTrackPointTurnStepInterval(turnstepinterval: Integer) */

void __stdcall SetGameObjectMyTrackPointTurnStepInterval(int turnstepinterval)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    *(int *)(*(int *)(iVar2 + 0xcc) + 0x34) = turnstepinterval;
  }
  return;
}


// ====================================================================== //
// addr:      006465e8
// name:      SetGameObjectMyTrackPointUseAnimationCycles
// signature: DWS-native: procedure SetGameObjectMyTrackPointUseAnimationCycles(useanimationcycles: Boolean)
// body_size: 82
// callers (0): (none)
// callees (3): FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyTrackPointUseAnimationCycles(useanimationcycles: Boolean) */

void __stdcall SetGameObjectMyTrackPointUseAnimationCycles(bool useanimationcycles)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    if (useanimationcycles) {
      *(byte *)(*(int *)(iVar2 + 0xcc) + 0x49) = *(byte *)(*(int *)(iVar2 + 0xcc) + 0x49) | 1;
    }
    else {
      *(byte *)(*(int *)(iVar2 + 0xcc) + 0x49) = *(byte *)(*(int *)(iVar2 + 0xcc) + 0x49) & 0xfe;
    }
  }
  return;
}


// ====================================================================== //
// addr:      006475a4
// name:      SetGameObjectMyTurnAngle
// signature: DWS-native: procedure SetGameObjectMyTurnAngle(turnangle: Float)
// body_size: 39
// callers (0): (none)
// callees (4): FUN_004cb524, FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyTurnAngle(turnangle: Float) */

void __stdcall SetGameObjectMyTurnAngle(float turnangle)

{
  char cVar1;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    FUN_00705d38();
    FUN_004cb524();
  }
  return;
}


// ====================================================================== //
// addr:      0064d454
// name:      SetGameObjectMyUncollidedStateName
// signature: DWS-native: procedure SetGameObjectMyUncollidedStateName(const statename: String)
// body_size: 39
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007ce4cc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyUncollidedStateName(const statename: String) */

void __stdcall SetGameObjectMyUncollidedStateName(char *statename)

{
  char cVar1;
  undefined1 uVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    uVar2 = FUN_00705d38();
    FUN_007ce4cc(uVar2,statename);
  }
  return;
}


// ====================================================================== //
// addr:      00651610
// name:      SetGameObjectMyUniform1f
// signature: DWS-native: procedure SetGameObjectMyUniform1f(const i: Integer; f: Float; children: Boolean)
// body_size: 202
// callers (0): (none)
// callees (8): FUN_004c9d70, FUN_004c9d90, FUN_00705d38, FUN_00705d48, FUN_00858db0, FUN_008590e0, FUN_00859110, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyUniform1f(const i: Integer; f: Float; children: Boolean) */

void __stdcall SetGameObjectMyUniform1f(int i,float f,bool children)

{
  char cVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  undefined4 local_c;
  undefined4 local_8;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    if (iVar2 != 0) {
      if ((*(int *)(iVar2 + 0x194) != 0) && (-1 < i)) {
        iVar3 = FUN_00859110(*(int *)(iVar2 + 0x194));
        if (i < iVar3) {
          FUN_008590e0(*(undefined4 *)(iVar2 + 0x194),i);
          FUN_00858db0();
        }
      }
      if (children) {
        local_c = FUN_004c9d90(iVar2);
        local_c = local_c + -1;
        if (0 < local_c) {
          local_8 = 1;
          do {
            iVar3 = FUN_004c9d70(iVar2,local_8);
            if ((*(int *)(iVar3 + 0x194) != 0) && (-1 < i)) {
              iVar4 = FUN_00859110(*(undefined4 *)(iVar3 + 0x194));
              if (i < iVar4) {
                FUN_008590e0(*(undefined4 *)(iVar3 + 0x194),i);
                FUN_00858db0();
              }
            }
            local_8 = local_8 + 1;
            local_c = local_c + -1;
          } while (local_c != 0);
        }
      }
    }
  }
  return;
}


// ====================================================================== //
// addr:      006517ac
// name:      SetGameObjectMyUniform4f
// signature: DWS-native: procedure SetGameObjectMyUniform4f(const i: Integer; x, y, z, w: Float; children: Boolean)
// body_size: 222
// callers (0): (none)
// callees (9): FUN_004a21e8, FUN_004c9d70, FUN_004c9d90, FUN_00705d38, FUN_00705d48, FUN_00858dd4, FUN_008590e0, FUN_00859110, ... +1 more
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyUniform4f(const i: Integer; x, y, z, w: Float; children:
   Boolean) */

void __stdcall SetGameObjectMyUniform4f(int i,float x,float y,float z,float w,bool children)

{
  char cVar1;
  int iVar2;
  int iVar3;
  undefined4 uVar4;
  int iVar5;
  undefined1 local_1c [16];
  int local_c;
  int local_8;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    if (iVar2 != 0) {
      FUN_004a21e8(local_1c);
      if ((*(int *)(iVar2 + 0x194) != 0) && (-1 < i)) {
        iVar3 = FUN_00859110(*(int *)(iVar2 + 0x194));
        if (i < iVar3) {
          uVar4 = FUN_008590e0(*(undefined4 *)(iVar2 + 0x194),i);
          FUN_00858dd4(uVar4,local_1c);
        }
      }
      if (children) {
        local_c = FUN_004c9d90(iVar2);
        local_c = local_c + -1;
        if (0 < local_c) {
          local_8 = 1;
          do {
            iVar3 = FUN_004c9d70(iVar2,local_8);
            if ((*(int *)(iVar3 + 0x194) != 0) && (-1 < i)) {
              iVar5 = FUN_00859110(*(undefined4 *)(iVar3 + 0x194));
              if (i < iVar5) {
                uVar4 = FUN_008590e0(*(undefined4 *)(iVar3 + 0x194),i);
                FUN_00858dd4(uVar4,local_1c);
              }
            }
            local_8 = local_8 + 1;
            local_c = local_c + -1;
          } while (local_c != 0);
        }
      }
    }
  }
  return;
}


// ====================================================================== //
// addr:      0064d144
// name:      SetGameObjectMyValueInd
// signature: DWS-native: procedure SetGameObjectMyValueInd(index: Integer; const value: String)
// body_size: 47
// callers (0): (none)
// callees (5): FUN_00705d38, FUN_00705d48, FUN_007c32ec, FUN_0086422c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyValueInd(index: Integer; const value: String) */

void __stdcall SetGameObjectMyValueInd(int index,char *value)

{
  char cVar1;
  undefined1 uVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    FUN_00705d38();
    uVar2 = FUN_007c32ec();
    FUN_0086422c(uVar2,index,value);
  }
  return;
}


// ====================================================================== //
// addr:      0064d5f0
// name:      SetGameObjectMyVarsCount
// signature: DWS-native: procedure SetGameObjectMyVarsCount(count: Integer)
// body_size: 44
// callers (0): (none)
// callees (5): FUN_00705d38, FUN_00705d48, FUN_007c32ec, FUN_008644b8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyVarsCount(count: Integer) */

void __stdcall SetGameObjectMyVarsCount(int count)

{
  char cVar1;
  undefined1 uVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    FUN_00705d38();
    uVar2 = FUN_007c32ec();
    FUN_008644b8(uVar2,count);
  }
  return;
}


// ====================================================================== //
// addr:      00648648
// name:      SetGameObjectMyVirtualDirection
// signature: DWS-native: procedure SetGameObjectMyVirtualDirection(x: Float; y: Float; z: Float)
// body_size: 63
// callers (0): (none)
// callees (5): FUN_004a2144, FUN_00705d38, FUN_00705d48, FUN_007cc138, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyVirtualDirection(x: Float; y: Float; z: Float) */

void __stdcall SetGameObjectMyVirtualDirection(float x,float y,float z)

{
  char cVar1;
  undefined4 uVar2;
  undefined1 local_10 [12];
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    FUN_004a2144(local_10);
    GetDMScriptRoot();
    uVar2 = FUN_00705d38();
    FUN_007cc138(uVar2,local_10);
  }
  return;
}


// ====================================================================== //
// addr:      00647da0
// name:      SetGameObjectMyVirtualUp
// signature: DWS-native: procedure SetGameObjectMyVirtualUp(x: Float; y: Float; z: Float)
// body_size: 80
// callers (0): (none)
// callees (4): FUN_004a2144, FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyVirtualUp(x: Float; y: Float; z: Float) */

void __stdcall SetGameObjectMyVirtualUp(float x,float y,float z)

{
  char cVar1;
  int iVar2;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    FUN_004a2144(&local_10);
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    *(undefined4 *)(iVar2 + 0xdc) = local_10;
    *(undefined4 *)(iVar2 + 0xe0) = local_c;
    *(undefined4 *)(iVar2 + 0xe4) = local_8;
  }
  return;
}


// ====================================================================== //
// addr:      0064d804
// name:      SetGameObjectMyVisible
// signature: DWS-native: procedure SetGameObjectMyVisible(visible: Boolean)
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectMyVisible(visible: Boolean) */

void __stdcall SetGameObjectMyVisible(bool visible)

{
  char cVar1;
  int *piVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    piVar2 = (int *)FUN_00705d38();
    (**(code **)(*piVar2 + 0x38))(piVar2,visible);
  }
  return;
}


