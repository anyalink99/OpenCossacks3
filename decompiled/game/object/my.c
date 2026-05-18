// =============================================================== //
// Bucket: game/object/my
// Functions: 269
// =============================================================== //
//
// Table of contents:
//   GameObjectMyAddPath                                          @ 006489a8  body=451, c=0/12
//   GameObjectMyCancelDelayExecuteState                          @ 0064abe0  body=30, c=0/4
//   GameObjectMyChildToParent                                    @ 00651370  body=319, c=0/14
//   GameObjectMyCreatePath                                       @ 00648834  body=370, c=0/9
//   GameObjectMyDelayExecuteState                                @ 0064ab14  body=154, c=0/8
//   GameObjectMyDoRayCastNormalize                               @ 00650b08  body=56, c=0/5
//   GameObjectMyDoRayCastTerrain                                 @ 00650708  body=49, c=0/4
//   GameObjectMyExecuteState                                     @ 0064b04c  body=84, c=0/6
//   GameObjectMyFriendCollidedObjectsExecState                   @ 0065073c  body=280, c=0/12
//   GameObjectMyLift                                             @ 00646fbc  body=39, c=0/4
//   GameObjectMyMove                                             @ 00647004  body=39, c=0/4
//   GameObjectMyMoveAround                                       @ 006470a4  body=71, c=0/5
//   GameObjectMyParentToChild                                    @ 00652edc  body=281, c=0/13
//   GameObjectMyPitch                                            @ 00647130  body=39, c=0/4
//   GameObjectMyPointTo                                          @ 00647340  body=89, c=0/5
//   GameObjectMyResetAndPitchTurnRoll                            @ 00647248  body=45, c=0/4
//   GameObjectMyResetDirUp                                       @ 0065307c  body=91, c=0/5
//   GameObjectMyResetRotations                                   @ 00647208  body=30, c=0/4
//   GameObjectMyRoll                                             @ 00647178  body=39, c=0/4
//   GameObjectMyRotateAbsolute                                   @ 006472a0  body=45, c=0/4
//   GameObjectMySetFBFrameAnimation                              @ 0064f434  body=45, c=0/4
//   GameObjectMySetFrameAnimation                                @ 0064f3d4  body=50, c=0/4
//   GameObjectMySetupRotatingToDirection                         @ 00648d14  body=386, c=0/9
//   GameObjectMySetupRotatingToTarget                            @ 00648ea4  body=386, c=0/9
//   GameObjectMySlide                                            @ 006472f8  body=39, c=0/4
//   GameObjectMySwitchToAnimationCycles                          @ 0064f4ec  body=83, c=0/4
//   GameObjectMySwitchToAnimationCyclesBlend                     @ 0064f910  body=156, c=0/4
//   GameObjectMySwitchToAnimationCyclesBlendDefault              @ 0064fcec  body=117, c=0/4
//   GameObjectMySwitchToAnimationCyclesDefault                   @ 0064f700  body=49, c=0/4
//   GameObjectMySwitchToFBAnimationCycles                        @ 0064f668  body=83, c=0/4
//   GameObjectMySwitchToFBAnimationCyclesBlend                   @ 0064fa3c  body=156, c=0/4
//   GameObjectMySwitchToFBAnimationCyclesBlendDefault            @ 0064fdd4  body=117, c=0/4
//   GameObjectMySwitchToFBAnimationCyclesDefault                 @ 0064f7c8  body=49, c=0/4
//   GameObjectMySwitchToFrameAnimation                           @ 0064f48c  body=50, c=0/4
//   GameObjectMySwitchToFrameAnimationBlend                      @ 0064f824  body=120, c=0/4
//   GameObjectMySwitchToState                                    @ 006480d4  body=84, c=0/6
//   GameObjectMySwitchToTreeAnimationCycles                      @ 0064f584  body=123, c=0/4
//   GameObjectMySwitchToTreeAnimationCyclesBlend                 @ 0064fb68  body=200, c=0/4
//   GameObjectMySwitchToTreeAnimationCyclesBlendDefault          @ 0064febc  body=121, c=0/4
//   GameObjectMySwitchToTreeAnimationCyclesDefault               @ 0064f760  body=53, c=0/4
//   GameObjectMyTrackPointAdd                                    @ 00646828  body=90, c=0/6
//   GameObjectMyTrackPointClear                                  @ 006467ac  body=88, c=0/5
//   GameObjectMyTrackPointInsert                                 @ 006468d0  body=93, c=0/6
//   GameObjectMyTranslate                                        @ 0064704c  body=45, c=0/4
//   GameObjectMyTurn                                             @ 006471c0  body=39, c=0/4
//   GameObjectMyVirtualMove                                      @ 00646f2c  body=39, c=0/4
//   GameObjectMyVirtualTurn                                      @ 00646f94  body=39, c=0/4
//   GetGameObjectMyAnimationControlerEnabled                     @ 00646060  body=39, c=0/4
//   GetGameObjectMyAnimationCycleName                            @ 00645fec  body=58, c=0/5
//   GetGameObjectMyAnimationCyclesMode                           @ 00649de8  body=61, c=0/5
//   GetGameObjectMyAnimationMode                                 @ 00645dbc  body=59, c=0/5
//   GetGameObjectMyArrowTargetEpsilonDistance                    @ 0064a878  body=45, c=0/3
//   GetGameObjectMyAutoOffset                                    @ 0064daf8  body=36, c=0/4
//   GetGameObjectMyBaseName                                      @ 0064840c  body=52, c=0/5
//   GetGameObjectMyBoolValue                                     @ 0064d0e4  body=48, c=0/5
//   GetGameObjectMyBoolValueInd                                  @ 0064d2a4  body=48, c=0/5
//   GetGameObjectMyChildStrExistsBaseName                        @ 006531ec  body=170, c=0/9
//   GetGameObjectMyCollidedFrontFriendsCount                     @ 0064de3c  body=33, c=0/4
//   GetGameObjectMyCollidedGOHandle                              @ 0064ca80  body=43, c=0/4
//   GetGameObjectMyCollidedMySTOCount                            @ 0064ddf4  body=33, c=0/4
//   GetGameObjectMyCollidedStateName                             @ 0064d370  body=52, c=0/5
//   GetGameObjectMyCollisionDetection                            @ 0064d84c  body=37, c=0/3
//   GetGameObjectMyCollisionExecAsFunc                           @ 0064d4d0  body=39, c=0/4
//   GetGameObjectMyCollisionRadius                               @ 0064d6b8  body=46, c=0/4
//   GetGameObjectMyCountChild                                    @ 0064bc40  body=33, c=0/4
//   GetGameObjectMyCountCollidedObjects                          @ 0064ca38  body=33, c=0/4
//   GetGameObjectMyCurrentFrame                                  @ 00645cc0  body=33, c=0/4
//   GetGameObjectMyCustomName                                    @ 0064613c  body=52, c=0/5
//   GetGameObjectMyDepthUnderWater                               @ 0064dd70  body=48, c=0/4
//   GetGameObjectMyDistanceTo                                    @ 0064b0ac  body=108, c=0/6
//   GetGameObjectMyEnemyInCollisionList                          @ 0064dce0  body=33, c=0/4
//   GetGameObjectMyEnemyUnit                                     @ 0064c574  body=77, c=0/5
//   GetGameObjectMyEpsilonAngle                                  @ 0064877c  body=51, c=0/3
//   GetGameObjectMyEpsilonDistance                               @ 006486c4  body=51, c=0/3
//   GetGameObjectMyFBAnimationCycleName                          @ 0064ba38  body=58, c=0/5
//   GetGameObjectMyFeedBackPlayed                                @ 0064dbe8  body=42, c=0/3
//   GetGameObjectMyFloatValueInd                                 @ 0064d238  body=60, c=0/5
//   GetGameObjectMyFrameAnimationName                            @ 00645bdc  body=52, c=0/5
//   GetGameObjectMyFromGroupDirectionX                           @ 0064cdcc  body=50, c=0/4
//   GetGameObjectMyFromGroupDirectionY                           @ 0064ce00  body=50, c=0/4
//   GetGameObjectMyFromGroupDirectionZ                           @ 0064ce34  body=50, c=0/4
//   GetGameObjectMyGrHandle                                      @ 0064b9f8  body=63, c=0/4
//   GetGameObjectMyGroupName                                     @ 0064add8  body=52, c=0/5
//   GetGameObjectMyHandle                                        @ 00646170  body=28, c=0/3
//   GetGameObjectMyIndex                                         @ 006484fc  body=33, c=0/4
//   GetGameObjectMyIntValueInd                                   @ 0064d1b0  body=67, c=0/6
//   GetGameObjectMyInterval                                      @ 00649d20  body=39, c=0/4
//   GetGameObjectMyIsEndPointIndex                               @ 0064d944  body=39, c=0/4
//   GetGameObjectMyIsGreenPointIndex                             @ 0064dc40  body=39, c=0/4
//   GetGameObjectMyIsObservationRotatingEnd                      @ 0064d8f4  body=39, c=0/4
//   GetGameObjectMyIsStartPointIndex                             @ 0064dc90  body=39, c=0/4
//   GetGameObjectMyIsVolumeClipped                               @ 00652cd8  body=86, c=0/4
//   GetGameObjectMyKeyNameInd                                    @ 0064d304  body=60, c=0/6
//   GetGameObjectMyLODActorName                                  @ 0064bddc  body=39, c=0/4
//   GetGameObjectMyLODActorNameExists                            @ 0064c00c  body=126, c=0/7
//   GetGameObjectMyMaterialName                                  @ 00645ee0  body=77, c=0/6
//   GetGameObjectMyMoveRelativeQuarter                           @ 00652c7c  body=42, c=0/4
//   GetGameObjectMyOffsetY                                       @ 00648bc4  body=46, c=0/4
//   GetGameObjectMyOnStateArrowTargetReached                     @ 0064a808  body=64, c=0/5
//   GetGameObjectMyOnStateCollectingPointReached                 @ 0064cc50  body=61, c=0/5
//   GetGameObjectMyOnStateDirectionReached                       @ 0064a6c4  body=64, c=0/5
//   GetGameObjectMyOnStateDistanceToPoint                        @ 0064a07c  body=61, c=0/5
//   GetGameObjectMyOnStateEndCyclesReached                       @ 00649ec0  body=61, c=0/5
//   GetGameObjectMyOnStateEndFrameReached                        @ 006496f4  body=58, c=0/5
//   GetGameObjectMyOnStateEndPointReached                        @ 00649954  body=61, c=0/5
//   GetGameObjectMyOnStateFBEndCyclesReached                     @ 0064c5c4  body=61, c=0/5
//   GetGameObjectMyOnStateFrameChanged                           @ 00649638  body=58, c=0/5
//   GetGameObjectMyOnStateObservationTargetReached               @ 0064ad44  body=51, c=0/4
//   GetGameObjectMyOnStatePointChanged                           @ 00649880  body=61, c=0/5
//   GetGameObjectMyOnStateStartCyclesReached                     @ 00649f94  body=61, c=0/5
//   GetGameObjectMyOnStateStartFrameReached                      @ 006497b0  body=58, c=0/5
//   GetGameObjectMyOnStateStartPointReached                      @ 00649a30  body=61, c=0/5
//   GetGameObjectMyPicked                                        @ 0064b028  body=34, c=0/3
//   GetGameObjectMyPitchAngle                                    @ 006473f4  body=46, c=0/4
//   GetGameObjectMyPlayableObject                                @ 0064acc4  body=33, c=0/4
//   GetGameObjectMyPlayerName                                    @ 00646108  body=52, c=0/5
//   GetGameObjectMyPositionInWater                               @ 0064dd28  body=33, c=0/4
//   GetGameObjectMyPositionX                                     @ 00646a2c  body=46, c=0/3
//   GetGameObjectMyPositionY                                     @ 00646a5c  body=46, c=0/3
//   GetGameObjectMyPositionZ                                     @ 00646a8c  body=46, c=0/3
//   GetGameObjectMyPrevStatesTag                                 @ 0064f068  body=34, c=0/3
//   GetGameObjectMyRayCastNormalizeFrameChanged                  @ 00650ab0  body=39, c=0/3
//   GetGameObjectMyRelativeAngleByHandle                         @ 0064c1f4  body=68, c=0/5
//   GetGameObjectMyRelativePositionByHandle                      @ 0064c170  body=67, c=0/6
//   GetGameObjectMyRelativeQuarterByHandle                       @ 0064c45c  body=71, c=0/6
//   GetGameObjectMyRelativeQuarterExtByHandle                    @ 0064c910  body=74, c=0/6
//   GetGameObjectMyRelativeQuarterIntByHandle                    @ 0064c4a4  body=72, c=0/5
//   GetGameObjectMyRelativeQuarterIntExtByHandle                 @ 0064c95c  body=75, c=0/5
//   GetGameObjectMyRollAngle                                     @ 0064749c  body=46, c=0/4
//   GetGameObjectMyRotatingTargetCoords                          @ 00649528  body=93, c=0/3
//   GetGameObjectMyRotatingTargetVector                          @ 006493ec  body=74, c=0/4
//   GetGameObjectMyScaleX                                        @ 006475ec  body=48, c=0/3
//   GetGameObjectMyScaleY                                        @ 0064764c  body=48, c=0/3
//   GetGameObjectMyScaleZ                                        @ 006476ac  body=48, c=0/3
//   GetGameObjectMySqrDistanceTo                                 @ 0064c698  body=108, c=0/6
//   GetGameObjectMySqrDistanceToByHandle                         @ 0064c754  body=82, c=0/5
//   GetGameObjectMyStateCollisionObject                          @ 0064d640  body=34, c=0/3
//   GetGameObjectMyStateMachineActive                            @ 0064618c  body=33, c=0/4
//   GetGameObjectMyStateMachineInterval                          @ 00647fdc  body=33, c=0/4
//   GetGameObjectMyStateName                                     @ 0064806c  body=52, c=0/5
//   GetGameObjectMyStateTargetPositionX                          @ 00647ed0  body=46, c=0/3
//   GetGameObjectMyStateTargetPositionY                          @ 00647f00  body=46, c=0/3
//   GetGameObjectMyStateTargetPositionZ                          @ 00647f30  body=46, c=0/3
//   GetGameObjectMyStatesTag                                     @ 0064f020  body=34, c=0/3
//   GetGameObjectMyStatesTagForceUpdate                          @ 0064f0b0  body=38, c=0/3
//   GetGameObjectMyTargetObjectCustomName                        @ 0064a938  body=104, c=0/6
//   GetGameObjectMyTargetObjectPlayerName                        @ 0064a8d0  body=104, c=0/6
//   GetGameObjectMyTileInPosition                                @ 0064ed98  body=44, c=0/4
//   GetGameObjectMyTrackPointAnimationNameMove                   @ 0064640c  body=61, c=0/5
//   GetGameObjectMyTrackPointAnimationNameStand                  @ 00646514  body=61, c=0/5
//   GetGameObjectMyTrackPointAutoChangeDirection                 @ 0064db88  body=41, c=0/3
//   GetGameObjectMyTrackPointCoordsByIndex                       @ 0064da78  body=126, c=0/5
//   GetGameObjectMyTrackPointCount                               @ 0064be2c  body=39, c=0/4
//   GetGameObjectMyTrackPointCurrentPointIndex                   @ 00646364  body=37, c=0/3
//   GetGameObjectMyTrackPointEndPointIndex                       @ 006466e0  body=39, c=0/4
//   GetGameObjectMyTrackPointMoveStep                            @ 00647838  body=49, c=0/3
//   GetGameObjectMyTrackPointMoveStepInterval                    @ 00647768  body=37, c=0/3
//   GetGameObjectMyTrackPointMovementMode                        @ 0064621c  body=65, c=0/5
//   GetGameObjectMyTrackPointMovementModeInt                     @ 006462a0  body=42, c=0/4
//   GetGameObjectMyTrackPointSkipEpsilon                         @ 00657454  body=52, c=0/3
//   GetGameObjectMyTrackPointSkipFactor                          @ 00657394  body=52, c=0/3
//   GetGameObjectMyTrackPointSkipPoints                          @ 006572ec  body=40, c=0/3
//   GetGameObjectMyTrackPointSkipQuadTree                        @ 00657514  body=40, c=0/3
//   GetGameObjectMyTrackPointStartPointIndex                     @ 00646690  body=39, c=0/4
//   GetGameObjectMyTrackPointTurnStep                            @ 00647994  body=49, c=0/3
//   GetGameObjectMyTrackPointTurnStepInterval                    @ 006478f4  body=37, c=0/3
//   GetGameObjectMyTrackPointUseAnimationCycles                  @ 00646590  body=41, c=0/3
//   GetGameObjectMyTransformedVirtualDirectionX                  @ 00649c84  body=50, c=0/4
//   GetGameObjectMyTransformedVirtualDirectionY                  @ 00649cb8  body=50, c=0/4
//   GetGameObjectMyTransformedVirtualDirectionZ                  @ 00649cec  body=50, c=0/4
//   GetGameObjectMyTurnAngle                                     @ 00647544  body=46, c=0/4
//   GetGameObjectMyUncollidedStateName                           @ 0064d420  body=52, c=0/5
//   GetGameObjectMyValueInd                                      @ 0064d174  body=60, c=0/6
//   GetGameObjectMyValueIndExisted                               @ 00653028  body=48, c=0/5
//   GetGameObjectMyVarsCount                                     @ 0064d59c  body=38, c=0/5
//   GetGameObjectMyVirtualUpX                                    @ 00647c80  body=46, c=0/3
//   GetGameObjectMyVirtualUpY                                    @ 00647cb0  body=46, c=0/3
//   GetGameObjectMyVirtualUpZ                                    @ 00647ce0  body=46, c=0/3
//   GetGameObjectMyVisible                                       @ 0064d82c  body=31, c=0/3
//   SetGameObjectMyActorName                                     @ 00645c78  body=39, c=0/4
//   SetGameObjectMyAnimationControlerEnabled                     @ 006460b0  body=45, c=0/4
//   SetGameObjectMyAnimationCyclesMode                           @ 00649e28  body=52, c=0/5
//   SetGameObjectMyAnimationMode                                 @ 00645e34  body=46, c=0/5
//   SetGameObjectMyArrow                                         @ 00649afc  body=197, c=0/4
//   SetGameObjectMyArrowAutoChangeDir                            @ 0064dbb4  body=50, c=0/3
//   SetGameObjectMyArrowSpeedFactor                              @ 0064c358  body=46, c=0/3
//   SetGameObjectMyArrowTargetCoords                             @ 0064a104  body=271, c=0/7
//   SetGameObjectMyArrowTargetCoordsAngle                        @ 0064a31c  body=296, c=0/7
//   SetGameObjectMyArrowTargetEpsilonDistance                    @ 0064a848  body=46, c=0/3
//   SetGameObjectMyAutoOffset                                    @ 0064db1c  body=39, c=0/4
//   SetGameObjectMyBoolValue                                     @ 0064d114  body=47, c=0/5
//   SetGameObjectMyBoolValueInd                                  @ 0064d2d4  body=47, c=0/5
//   SetGameObjectMyChildVisibleByBaseName                        @ 0064d758  body=156, c=0/8
//   SetGameObjectMyCollidedStateName                             @ 0064d3a4  body=39, c=0/4
//   SetGameObjectMyCollisionDetection                            @ 0064d874  body=45, c=0/4
//   SetGameObjectMyCollisionExecAsFunc                           @ 0064d4f8  body=39, c=0/4
//   SetGameObjectMyCollisionRadius                               @ 0064d9b8  body=44, c=0/4
//   SetGameObjectMyCurrentFrame                                  @ 00645d08  body=104, c=0/5
//   SetGameObjectMyEpsilonAngle                                  @ 006487e4  body=43, c=0/3
//   SetGameObjectMyEpsilonDistance                               @ 0064872c  body=43, c=0/3
//   SetGameObjectMyExecuteStateCollidedGameObjects               @ 0064e190  body=237, c=0/13
//   SetGameObjectMyFloatValueInd                                 @ 0064d274  body=47, c=0/5
//   SetGameObjectMyFly                                           @ 00649aa0  body=45, c=0/4
//   SetGameObjectMyIntValueInd                                   @ 0064d1f4  body=66, c=0/6
//   SetGameObjectMyInterval                                      @ 00649d48  body=45, c=0/4
//   SetGameObjectMyKeyNameInd                                    @ 0064d340  body=47, c=0/5
//   SetGameObjectMyLODActorIndex                                 @ 0064e3a8  body=40, c=0/4
//   SetGameObjectMyLODActorName                                  @ 0064baac  body=39, c=0/4
//   SetGameObjectMyMaterialName                                  @ 00645f74  body=64, c=0/5
//   SetGameObjectMyOffsetY                                       @ 00648b6c  body=46, c=0/3
//   SetGameObjectMyOnStateArrowTargetReached                     @ 0064a774  body=50, c=0/4
//   SetGameObjectMyOnStateCollectingPointReached                 @ 0064cc90  body=45, c=0/4
//   SetGameObjectMyOnStateDirectionReached                       @ 0064a690  body=50, c=0/4
//   SetGameObjectMyOnStateDistanceToPoint                        @ 0064a0bc  body=70, c=0/4
//   SetGameObjectMyOnStateEndCyclesReached                       @ 00649f00  body=45, c=0/4
//   SetGameObjectMyOnStateEndFrameReached                        @ 00649730  body=39, c=0/4
//   SetGameObjectMyOnStateEndPointReached                        @ 00649994  body=45, c=0/4
//   SetGameObjectMyOnStateFBEndCyclesReached                     @ 0064c604  body=45, c=0/4
//   SetGameObjectMyOnStateFrameChanged                           @ 00649674  body=39, c=0/4
//   SetGameObjectMyOnStateObservationTargetReached               @ 0064ad10  body=50, c=0/4
//   SetGameObjectMyOnStatePointChanged                           @ 006498c0  body=48, c=0/4
//   SetGameObjectMyOnStateStartCyclesReached                     @ 00649fd4  body=45, c=0/4
//   SetGameObjectMyOnStateStartFrameReached                      @ 006497ec  body=39, c=0/4
//   SetGameObjectMyOnStateStartPointReached                      @ 00649a70  body=48, c=0/4
//   SetGameObjectMyPicked                                        @ 0064af0c  body=248, c=0/5
//   SetGameObjectMyPitchAngle                                    @ 00647454  body=39, c=0/4
//   SetGameObjectMyPlayableObject                                @ 0064ace8  body=39, c=0/4
//   SetGameObjectMyPlayerName                                    @ 00648600  body=39, c=0/4
//   SetGameObjectMyPosition                                      @ 00646e4c  body=144, c=0/4
//   SetGameObjectMyRayCastNormalizeFrameChanged                  @ 00650a28  body=93, c=0/3
//   SetGameObjectMyRollAngle                                     @ 006474fc  body=39, c=0/4
//   SetGameObjectMyRotatingTargetCoords                          @ 00649480  body=87, c=0/3
//   SetGameObjectMyRotatingTargetVector                          @ 00649344  body=87, c=0/3
//   SetGameObjectMyRuleCollidedExecEn                            @ 0064deac  body=75, c=0/6
//   SetGameObjectMyRuleCollidedExecFr                            @ 0064de60  body=75, c=0/6
//   SetGameObjectMyRuleCollidedExecNl                            @ 0064def8  body=75, c=0/6
//   SetGameObjectMyRuleUnCollidedExecEn                          @ 0064e044  body=75, c=0/6
//   SetGameObjectMyRuleUnCollidedExecFr                          @ 0064dff8  body=75, c=0/6
//   SetGameObjectMyRuleUnCollidedExecNl                          @ 0064e090  body=75, c=0/6
//   SetGameObjectMyScale                                         @ 0064770c  body=48, c=0/4
//   SetGameObjectMyStateMachineActive                            @ 006461d4  body=39, c=0/4
//   SetGameObjectMyStateMachineInterval                          @ 00648024  body=39, c=0/4
//   SetGameObjectMyStateTargetPosition                           @ 00647f60  body=63, c=0/5
//   SetGameObjectMyStatesTag                                     @ 0064ef8c  body=39, c=0/4
//   SetGameObjectMyStatesTagDirect                               @ 0064efd4  body=40, c=0/3
//   SetGameObjectMyStatesTagForceUpdate                          @ 0064f100  body=55, c=0/3
//   SetGameObjectMyTargetObjectByHandle                          @ 00648c24  body=84, c=0/4
//   SetGameObjectMyTargetRotatingMode                            @ 00648cac  body=52, c=0/5
//   SetGameObjectMyTrackPointAnimationNames                      @ 00646488  body=75, c=0/4
//   SetGameObjectMyTrackPointCurrentPointIndex                   @ 006463b4  body=45, c=0/4
//   SetGameObjectMyTrackPointMoveStep                            @ 0064789c  body=45, c=0/4
//   SetGameObjectMyTrackPointMoveStepInterval                    @ 0064780c  body=43, c=0/3
//   SetGameObjectMyTrackPointMovementMode                        @ 006462fc  body=52, c=0/5
//   SetGameObjectMyTrackPointSkipEpsilon                         @ 00657488  body=46, c=0/3
//   SetGameObjectMyTrackPointSkipFactor                          @ 006573c8  body=46, c=0/3
//   SetGameObjectMyTrackPointSkipPoints                          @ 00657314  body=46, c=0/3
//   SetGameObjectMyTrackPointSkipQuadTree                        @ 0065753c  body=46, c=0/3
//   SetGameObjectMyTrackPointTurnStep                            @ 006479f8  body=43, c=0/3
//   SetGameObjectMyTrackPointTurnStepInterval                    @ 00647944  body=43, c=0/3
//   SetGameObjectMyTrackPointUseAnimationCycles                  @ 006465e8  body=82, c=0/3
//   SetGameObjectMyTurnAngle                                     @ 006475a4  body=39, c=0/4
//   SetGameObjectMyUncollidedStateName                           @ 0064d454  body=39, c=0/4
//   SetGameObjectMyUniform1f                                     @ 00651610  body=202, c=0/8
//   SetGameObjectMyUniform4f                                     @ 006517ac  body=222, c=0/9
//   SetGameObjectMyValueInd                                      @ 0064d144  body=47, c=0/5
//   SetGameObjectMyVarsCount                                     @ 0064d5f0  body=44, c=0/5
//   SetGameObjectMyVirtualDirection                              @ 00648648  body=63, c=0/5
//   SetGameObjectMyVirtualUp                                     @ 00647da0  body=80, c=0/4
//   SetGameObjectMyVisible                                       @ 0064d804  body=39, c=0/3
//
// =============================================================== //

// --- GameObjectMyAddPath  @006489a8  body=451  c=0/12 ---
//   callees: FUN_004a2188, FUN_0078e2d4, FUN_007d1e20, FUN_007d5a2c, FUN_007d9374, FUN_0084dbf4, FUN_0085ddf0, FUN_0085f618, ... +4 more


/* DWS-native: procedure GameObjectMyAddPath(endx: Float; endy: Float; endz: Float) */

void __stdcall GameObjectMyAddPath(float endx,float endy,float endz)

{
  bool bVar1;
  char cVar2;
  undefined *puVar3;
  undefined4 uVar4;
  undefined *puVar5;
  int iVar6;
  undefined4 local_18;
  undefined4 local_14;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  puVar3 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar3);
  if (bVar1) {
    puVar3 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget(puVar3);
    uVar4 = FUN_0078e2d4(*(undefined4 *)(puVar3 + 0xa8));
    puVar3 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget(puVar3);
    *(undefined4 *)(*(int *)(*(int *)(puVar3 + 0xd0) + 0xc) + 4) = uVar4;
    puVar3 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget(puVar3);
    uVar4 = FUN_0078e2d4(*(undefined4 *)(puVar3 + 0xa8));
    puVar3 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget(puVar3);
    FUN_0084dbf4(*(undefined4 *)(*(int *)(*(int *)(puVar3 + 0xd0) + 0xc) + 8),uVar4);
    puVar3 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget(puVar3);
    puVar5 = GetDMScriptRoot();
    puVar5 = GetCurrentExecutionTarget(puVar5);
    *(undefined **)(*(int *)(*(int *)(*(int *)(puVar5 + 0xd0) + 0xc) + 8) + 0x10) = puVar3;
    puVar3 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget(puVar3);
    iVar6 = FUN_007d1e20(*(undefined4 *)(puVar3 + 0xcc));
    if (iVar6 < 1) {
      puVar3 = GetDMScriptRoot();
      puVar3 = GetCurrentExecutionTarget(puVar3);
      FUN_00890d28(*(undefined4 *)(puVar3 + 0x44),&local_18);
    }
    else {
      puVar3 = GetDMScriptRoot();
      puVar3 = GetCurrentExecutionTarget(puVar3);
      iVar6 = FUN_007d5a2c(*(undefined4 *)(puVar3 + 0xcc),iVar6 + -1);
      local_18 = *(undefined4 *)(iVar6 + 4);
      local_10 = *(undefined4 *)(iVar6 + 0xc);
    }
    local_14 = 0;
    puVar3 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget(puVar3);
    FUN_007d9374(*(undefined4 *)(*(int *)(puVar3 + 0xd0) + 4),&local_18,&local_c);
    puVar3 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget(puVar3);
    iVar6 = *(int *)(*(int *)(puVar3 + 0xd0) + 0xc);
    *(undefined4 *)(iVar6 + 0x10) = local_c;
    *(undefined4 *)(iVar6 + 0x14) = local_8;
    FUN_004a2188(&local_18);
    puVar3 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget(puVar3);
    FUN_007d9374(*(undefined4 *)(*(int *)(puVar3 + 0xd0) + 4),&local_18,&local_c);
    puVar3 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget(puVar3);
    iVar6 = *(int *)(*(int *)(puVar3 + 0xd0) + 0xc);
    *(undefined4 *)(iVar6 + 0x18) = local_c;
    *(undefined4 *)(iVar6 + 0x1c) = local_8;
    puVar3 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget(puVar3);
    cVar2 = FUN_0085ddf0(*(undefined4 *)(*(int *)(puVar3 + 0xd0) + 0xc));
    if (cVar2 != '\0') {
      puVar3 = GetDMScriptRoot();
      puVar3 = GetCurrentExecutionTarget(puVar3);
      FUN_0085f618(*(undefined4 *)(*(int *)(puVar3 + 0xd0) + 0xc));
    }
  }
  return;
}


// --- GameObjectMyCancelDelayExecuteState  @0064abe0  body=30  c=0/4 ---
//   callees: FUN_007ca4c0, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GameObjectMyCancelDelayExecuteState */

void __stdcall GameObjectMyCancelDelayExecuteState(void)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar2);
    FUN_007ca4c0();
  }
  return;
}


// --- GameObjectMyChildToParent  @00651370  body=319  c=0/14 ---
//   callees: FUN_004056c0, FUN_004c9df0, FUN_007101ec, FUN_0078ec30, FUN_007c3328, FUN_007ca310, FUN_007ced34, FUN_007ced58, ... +6 more


/* DWS-native: procedure GameObjectMyChildToParent */

void __stdcall GameObjectMyChildToParent(void)

{
  bool bVar1;
  char cVar2;
  undefined *puVar3;
  int *piVar4;
  int iVar5;
  undefined4 *puVar6;
  undefined4 *puVar7;
  undefined4 *puVar8;
  undefined4 *puVar9;
  byte bVar10;
  
  bVar10 = 0;
  puVar3 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar3);
  if (bVar1) {
    puVar3 = GetDMScriptRoot();
    piVar4 = (int *)GetCurrentExecutionTarget(puVar3);
    FUN_007ced58(piVar4);
    puVar8 = (undefined4 *)(piVar4[0x11] + 0x20 + (uint)bVar10 * -8);
    puVar6 = (undefined4 *)(*(int *)(piVar4[0x16] + 0x44) + 0x20 + (uint)bVar10 * -8);
    *(undefined4 *)(piVar4[0x11] + 0x1c) = *(undefined4 *)(*(int *)(piVar4[0x16] + 0x44) + 0x1c);
    puVar9 = puVar8 + (uint)bVar10 * -2 + 1;
    puVar7 = puVar6 + (uint)bVar10 * -2 + 1;
    *puVar8 = *puVar6;
    *puVar9 = *puVar7;
    puVar9[(uint)bVar10 * -2 + 1] = puVar7[(uint)bVar10 * -2 + 1];
    puVar8 = (undefined4 *)(piVar4[0x12] + 0x20 + (uint)bVar10 * -8);
    puVar6 = (undefined4 *)(*(int *)(piVar4[0x16] + 0x48) + 0x20 + (uint)bVar10 * -8);
    *(undefined4 *)(piVar4[0x12] + 0x1c) = *(undefined4 *)(*(int *)(piVar4[0x16] + 0x48) + 0x1c);
    puVar9 = puVar8 + (uint)bVar10 * -2 + 1;
    puVar7 = puVar6 + (uint)bVar10 * -2 + 1;
    *puVar8 = *puVar6;
    *puVar9 = *puVar7;
    puVar9[(uint)bVar10 * -2 + 1] = puVar7[(uint)bVar10 * -2 + 1];
    puVar8 = (undefined4 *)(piVar4[0x13] + 0x20 + (uint)bVar10 * -8);
    puVar6 = (undefined4 *)(*(int *)(piVar4[0x16] + 0x4c) + 0x20 + (uint)bVar10 * -8);
    *(undefined4 *)(piVar4[0x13] + 0x1c) = *(undefined4 *)(*(int *)(piVar4[0x16] + 0x4c) + 0x1c);
    puVar9 = puVar8 + (uint)bVar10 * -2 + 1;
    puVar7 = puVar6 + (uint)bVar10 * -2 + 1;
    *puVar8 = *puVar6;
    *puVar9 = *puVar7;
    puVar9[(uint)bVar10 * -2 + 1] = puVar7[(uint)bVar10 * -2 + 1];
    puVar8 = (undefined4 *)(piVar4[0x14] + 0x20 + (uint)bVar10 * -8);
    puVar6 = (undefined4 *)(*(int *)(piVar4[0x16] + 0x50) + 0x20 + (uint)bVar10 * -8);
    *(undefined4 *)(piVar4[0x14] + 0x1c) = *(undefined4 *)(*(int *)(piVar4[0x16] + 0x50) + 0x1c);
    puVar9 = puVar8 + (uint)bVar10 * -2 + 1;
    puVar7 = puVar6 + (uint)bVar10 * -2 + 1;
    *puVar8 = *puVar6;
    *puVar9 = *puVar7;
    puVar9[(uint)bVar10 * -2 + 1] = puVar7[(uint)bVar10 * -2 + 1];
    FUN_004c9df0(piVar4,0);
    puVar3 = GetDMScriptRoot();
    iVar5 = FUN_007101ec(*(undefined4 *)(puVar3 + 0x4c));
    (**(code **)(*piVar4 + 0x84))(piVar4,*(undefined4 *)(*(int *)(iVar5 + 0x34) + 0xb0));
    *(undefined1 *)(piVar4 + 0x28) = 1;
    *(undefined1 *)(piVar4 + 0x43) = 1;
    (**(code **)(*piVar4 + 0xa4))(piVar4,piVar4[0x11]);
    cVar2 = FUN_007c3328(piVar4);
    if (cVar2 != '\0') {
      iVar5 = _TGameObject_GetSyncContext(piVar4);
      if (iVar5 != 0) {
        _TGameObject_GetSyncContext(piVar4);
        FUN_00863a64();
      }
      iVar5 = FUN_004056c0(*(undefined4 *)(*(int *)(piVar4[0x32] + 0x28) + 0x14));
      if (0 < iVar5) {
        FUN_007ca310(piVar4,*(undefined4 *)(*(int *)(piVar4[0x32] + 0x28) + 0x14));
      }
    }
    if (piVar4[0x2a] != 0) {
      FUN_0078ec30(piVar4[0x2a],piVar4);
    }
    FUN_007ced34(piVar4);
    puVar3 = (undefined *)piVar4[0x26];
    bVar1 = _System_IsClass(puVar3,&DAT_0081eca4);
    if (bVar1) {
      *(int **)(puVar3 + 0x6c) = piVar4;
      *(code **)(puVar3 + 0x68) = FUN_007cef24;
    }
  }
  return;
}


// --- GameObjectMyCreatePath  @00648834  body=370  c=0/9 ---
//   callees: FUN_004a2188, FUN_0078e2d4, FUN_007d9374, FUN_0084dbf4, FUN_0085ddf0, FUN_0085f618, GetCurrentExecutionTarget, GetDMScriptRoot, ... +1 more


/* DWS-native: procedure GameObjectMyCreatePath(startx: Float; starty: Float; startz: Float; endx:
   Float; endy: Float; endz: Float) */

void __stdcall
GameObjectMyCreatePath(float startx,float starty,float startz,float endx,float endy,float endz)

{
  int iVar1;
  bool bVar2;
  char cVar3;
  undefined *puVar4;
  undefined4 uVar5;
  undefined *puVar6;
  undefined1 local_18 [12];
  undefined4 local_c;
  undefined4 local_8;
  
  puVar4 = GetDMScriptRoot();
  bVar2 = IsCurrentExecutionTargetGameObject(puVar4);
  if (bVar2) {
    puVar4 = GetDMScriptRoot();
    puVar4 = GetCurrentExecutionTarget(puVar4);
    uVar5 = FUN_0078e2d4(*(undefined4 *)(puVar4 + 0xa8));
    puVar4 = GetDMScriptRoot();
    puVar4 = GetCurrentExecutionTarget(puVar4);
    *(undefined4 *)(*(int *)(*(int *)(puVar4 + 0xd0) + 0xc) + 4) = uVar5;
    puVar4 = GetDMScriptRoot();
    puVar4 = GetCurrentExecutionTarget(puVar4);
    uVar5 = FUN_0078e2d4(*(undefined4 *)(puVar4 + 0xa8));
    puVar4 = GetDMScriptRoot();
    puVar4 = GetCurrentExecutionTarget(puVar4);
    FUN_0084dbf4(*(undefined4 *)(*(int *)(*(int *)(puVar4 + 0xd0) + 0xc) + 8),uVar5);
    puVar4 = GetDMScriptRoot();
    puVar4 = GetCurrentExecutionTarget(puVar4);
    puVar6 = GetDMScriptRoot();
    puVar6 = GetCurrentExecutionTarget(puVar6);
    *(undefined **)(*(int *)(*(int *)(*(int *)(puVar6 + 0xd0) + 0xc) + 8) + 0x10) = puVar4;
    FUN_004a2188(local_18);
    puVar4 = GetDMScriptRoot();
    puVar4 = GetCurrentExecutionTarget(puVar4);
    FUN_007d9374(*(undefined4 *)(*(int *)(puVar4 + 0xd0) + 4),local_18,&local_c);
    puVar4 = GetDMScriptRoot();
    puVar4 = GetCurrentExecutionTarget(puVar4);
    iVar1 = *(int *)(*(int *)(puVar4 + 0xd0) + 0xc);
    *(undefined4 *)(iVar1 + 0x10) = local_c;
    *(undefined4 *)(iVar1 + 0x14) = local_8;
    FUN_004a2188(local_18);
    puVar4 = GetDMScriptRoot();
    puVar4 = GetCurrentExecutionTarget(puVar4);
    FUN_007d9374(*(undefined4 *)(*(int *)(puVar4 + 0xd0) + 4),local_18,&local_c);
    puVar4 = GetDMScriptRoot();
    puVar4 = GetCurrentExecutionTarget(puVar4);
    iVar1 = *(int *)(*(int *)(puVar4 + 0xd0) + 0xc);
    *(undefined4 *)(iVar1 + 0x18) = local_c;
    *(undefined4 *)(iVar1 + 0x1c) = local_8;
    puVar4 = GetDMScriptRoot();
    puVar4 = GetCurrentExecutionTarget(puVar4);
    cVar3 = FUN_0085ddf0(*(undefined4 *)(*(int *)(puVar4 + 0xd0) + 0xc));
    if (cVar3 != '\0') {
      puVar4 = GetDMScriptRoot();
      puVar4 = GetCurrentExecutionTarget(puVar4);
      FUN_0085f618(*(undefined4 *)(*(int *)(puVar4 + 0xd0) + 0xc));
    }
  }
  return;
}


// --- GameObjectMyDelayExecuteState  @0064ab14  body=154  c=0/8 ---
//   callees: FUN_007ca418, FUN_00863e74, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrClr, _System_LStrEqu, _TGameObject_GetSyncContext


/* DWS-native: procedure GameObjectMyDelayExecuteState(const state: String; ftime: Float) */

void __stdcall GameObjectMyDelayExecuteState(char *state,float ftime)

{
  bool bVar1;
  undefined *puVar2;
  undefined4 uVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *puStack_10;
  char *local_8;
  
  puStack_10 = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_14 = &LAB_0064abae;
  uStack_18 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_18;
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    if (puVar2 != (undefined *)0x0) {
      if (*(float *)(puVar2 + 0x178) < 0.0) {
        FUN_007ca418(puVar2,state);
      }
      else {
        uVar3 = _TGameObject_GetSyncContext(puVar2);
        FUN_00863e74(uVar3,*(int *)(puVar2 + 0x17c) + -1,&local_8);
        bVar1 = _System_LStrEqu(local_8,state);
        if (!bVar1) {
          FUN_007ca418(puVar2,state);
        }
      }
    }
  }
  *in_FS_OFFSET = uStack_18;
  puStack_10 = &LAB_0064abb5;
  puStack_14 = (undefined1 *)0x64abad;
  _System_LStrClr(&local_8);
  return;
}


// --- GameObjectMyDoRayCastNormalize  @00650b08  body=56  c=0/5 ---
//   callees: FUN_007c772c, FUN_007cef80, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GameObjectMyDoRayCastNormalize(const useanimation: Boolean) */

void __stdcall GameObjectMyDoRayCastNormalize(bool useanimation)

{
  bool bVar1;
  undefined *puVar2;
  undefined4 uVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar2);
    uVar3 = FUN_007c772c();
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_007cef80(puVar2,uVar3,useanimation);
  }
  return;
}


// --- GameObjectMyDoRayCastTerrain  @00650708  body=49  c=0/4 ---
//   callees: FUN_007cba68, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GameObjectMyDoRayCastTerrain */

void __stdcall GameObjectMyDoRayCastTerrain(void)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    puVar2[0x15c] = 0;
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_007cba68(puVar2,1);
  }
  return;
}


// --- GameObjectMyExecuteState  @0064b04c  body=84  c=0/6 ---
//   callees: FUN_00405498, FUN_007ca310, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrClr


/* DWS-native: procedure GameObjectMyExecuteState(const state: String) */

void __stdcall GameObjectMyExecuteState(char *state)

{
  bool bVar1;
  undefined *puVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  char *local_8;
  
  puStack_c = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_10 = &LAB_0064b0a0;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  FUN_00405498(&local_8,state);
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_007ca310(puVar2,local_8);
  }
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_0064b0a7;
  puStack_10 = (undefined1 *)0x64b09f;
  _System_LStrClr(&local_8);
  return;
}


// --- GameObjectMyFriendCollidedObjectsExecState  @0065073c  body=280  c=0/12 ---
//   callees: FUN_0078eb78, FUN_007c7eac, FUN_007ca4f8, FUN_007ce3c0, FUN_007ce3cc, FUN_00863e74, GetCurrentExecutionTarget, GetDMScriptRoot, ... +4 more


/* DWS-native: procedure GameObjectMyFriendCollidedObjectsExecState(collidedtag: Integer; const
   state: String) */

void __stdcall GameObjectMyFriendCollidedObjectsExecState(int collidedtag,char *state)

{
  int iVar1;
  bool bVar2;
  char cVar3;
  undefined *puVar4;
  int iVar5;
  int iVar6;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_28;
  undefined1 *puStack_24;
  undefined1 *puStack_20;
  char *local_10;
  int local_c;
  undefined4 local_8;
  
  puStack_20 = &stack0xfffffffc;
  local_10 = (char *)0x0;
  puStack_24 = &LAB_00650854;
  uStack_28 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_28;
  local_8 = 0xffffffff;
  puVar4 = GetDMScriptRoot();
  bVar2 = IsCurrentExecutionTargetGameObject(puVar4);
  if (bVar2) {
    puVar4 = GetDMScriptRoot();
    puVar4 = GetCurrentExecutionTarget(puVar4);
    local_c = *(int *)(puVar4 + 0xa8);
    puVar4 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar4);
    iVar5 = FUN_007ce3c0();
    iVar5 = iVar5 + -1;
    if (-1 < iVar5) {
      do {
        puVar4 = GetDMScriptRoot();
        puVar4 = GetCurrentExecutionTarget(puVar4);
        iVar6 = FUN_007ce3cc(puVar4,iVar5);
        iVar1 = *(int *)(iVar6 + 0xa8);
        cVar3 = FUN_007c7eac(iVar6);
        if ((cVar3 != '\0') && (*(int *)(iVar6 + 0x170) == collidedtag)) {
          if (iVar1 != local_c) {
            cVar3 = FUN_0078eb78(local_c,iVar1);
            if (cVar3 == '\0') goto LAB_00650834;
          }
          FUN_00863e74(*(undefined4 *)(*(int *)(*(int *)(iVar6 + 200) + 0x28) + 0x10),local_8,
                       &local_10);
          bVar2 = _System_LStrEqu(local_10,state);
          if (bVar2) {
            FUN_007ca4f8(iVar6,local_8);
          }
          else {
            local_8 = _StateMachine_GetStateByName
                                (*(undefined4 *)(*(int *)(*(int *)(iVar6 + 200) + 0x28) + 0x10),
                                 state);
            FUN_007ca4f8(iVar6,local_8);
          }
        }
LAB_00650834:
        iVar5 = iVar5 + -1;
      } while (iVar5 != -1);
    }
  }
  *in_FS_OFFSET = uStack_28;
  puStack_20 = &LAB_0065085b;
  puStack_24 = (undefined1 *)0x650853;
  _System_LStrClr(&local_10);
  return;
}


// --- GameObjectMyLift  @00646fbc  body=39  c=0/4 ---
//   callees: FUN_004cacac, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GameObjectMyLift(distance: Float) */

void __stdcall GameObjectMyLift(float distance)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar2);
    FUN_004cacac();
  }
  return;
}


// --- GameObjectMyMove  @00647004  body=39  c=0/4 ---
//   callees: FUN_004cacd4, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GameObjectMyMove(distance: Float) */

void __stdcall GameObjectMyMove(float distance)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar2);
    FUN_004cacd4();
  }
  return;
}


// --- GameObjectMyMoveAround  @006470a4  body=71  c=0/5 ---
//   callees: FUN_004a21e8, FUN_007cca84, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GameObjectMyMoveAround(pitchdelta: Float; turndelta: Float; anx: Float;
   any: Float; anz: Float) */

void __stdcall
GameObjectMyMoveAround(float pitchdelta,float turndelta,float anx,float any,float anz)

{
  bool bVar1;
  undefined *puVar2;
  undefined4 extraout_ECX;
  undefined1 local_14 [16];
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    FUN_004a21e8(local_14);
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_007cca84(puVar2,local_14,extraout_ECX,turndelta,pitchdelta);
  }
  return;
}


// --- GameObjectMyParentToChild  @00652edc  body=281  c=0/13 ---
//   callees: FUN_004c9df0, FUN_0056a364, FUN_007101ec, FUN_0078ed30, FUN_007ced34, FUN_007ced58, FUN_007cfda0, FUN_0089df30, ... +5 more


/* DWS-native: procedure GameObjectMyParentToChild(const togohandle: Integer) */

void __stdcall GameObjectMyParentToChild(int togohandle)

{
  int iVar1;
  bool bVar2;
  undefined *puVar3;
  int *piVar4;
  TGameObject *pTVar5;
  int iVar6;
  int iVar7;
  
  puVar3 = GetDMScriptRoot();
  bVar2 = IsCurrentExecutionTargetGameObject(puVar3);
  if (bVar2) {
    puVar3 = GetDMScriptRoot();
    piVar4 = (int *)GetCurrentExecutionTarget(puVar3);
    puVar3 = GetDMScriptRoot();
    pTVar5 = ValidateGameObjectHandle(puVar3,togohandle);
    if ((piVar4 != (int *)0x0) && (pTVar5 != (TGameObject *)0x0)) {
      FUN_007ced58(piVar4);
      iVar1 = piVar4[0x5d];
      (**(code **)(*piVar4 + 0x84))(piVar4,pTVar5);
      puVar3 = GetDMScriptRoot();
      iVar6 = FUN_007101ec(*(undefined4 *)(puVar3 + 0x4c));
      iVar6 = *(int *)(*(int *)(*(int *)(iVar6 + 0x34) + 0xb0) + 400);
      if ((0 < iVar1) && (iVar1 < *(int *)(iVar6 + 0xc))) {
        iVar7 = FUN_0089df30(iVar6,iVar1);
        if (iVar7 == 0) {
          FUN_0089e030(iVar6,iVar1,piVar4);
          piVar4[0x5d] = iVar1;
        }
      }
      *(undefined1 *)(piVar4 + 0x28) = 0;
      *(undefined1 *)(piVar4 + 0x43) = 1;
      if (piVar4[0x2a] != 0) {
        FUN_0078ed30(piVar4[0x2a],piVar4);
      }
      piVar4[0x26] = 0;
      FUN_007ced34(piVar4);
      if (*(int *)(*(int *)(*(int *)&pTVar5->field_0xa4 + 0xa0) + 0x1b8) !=
          *(int *)(*(int *)(piVar4[0x29] + 0xa0) + 0x1b8)) {
        FUN_0056a364();
      }
      FUN_004c9df0(piVar4,1);
      FUN_007cfda0(pTVar5);
    }
  }
  return;
}


// --- GameObjectMyPitch  @00647130  body=39  c=0/4 ---
//   callees: FUN_004cb0c8, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GameObjectMyPitch(angle: Float) */

void __stdcall GameObjectMyPitch(float angle)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar2);
    FUN_004cb0c8();
  }
  return;
}


// --- GameObjectMyPointTo  @00647340  body=89  c=0/5 ---
//   callees: FUN_004a21e8, FUN_004cb614, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GameObjectMyPointTo(px: Float; py: Float; pz: Float; upx: Float; upy:
   Float; upz: Float) */

void __stdcall GameObjectMyPointTo(float px,float py,float pz,float upx,float upy,float upz)

{
  bool bVar1;
  undefined *puVar2;
  undefined1 local_24 [16];
  undefined1 local_14 [16];
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    FUN_004a21e8(local_14);
    FUN_004a21e8(local_24);
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_004cb614(puVar2,local_24,local_14);
  }
  return;
}


// --- GameObjectMyResetAndPitchTurnRoll  @00647248  body=45  c=0/4 ---
//   callees: FUN_004cadb4, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GameObjectMyResetAndPitchTurnRoll(degx: Float; degy: Float; degz: Float) */

void __stdcall GameObjectMyResetAndPitchTurnRoll(float degx,float degy,float degz)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar2);
    FUN_004cadb4();
  }
  return;
}


// --- GameObjectMyResetDirUp  @0065307c  body=91  c=0/5 ---
//   callees: FUN_00846754, FUN_00890cd0, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GameObjectMyResetDirUp */

void __stdcall GameObjectMyResetDirUp(void)

{
  bool bVar1;
  char cVar2;
  undefined *puVar3;
  
  puVar3 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar3);
  if (bVar1) {
    puVar3 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget(puVar3);
    cVar2 = FUN_00846754(*(int *)(puVar3 + 200),*(undefined4 *)(*(int *)(puVar3 + 200) + 0x44));
    if (cVar2 != '\0') {
      FUN_00890cd0(*(undefined4 *)(puVar3 + 0x48),*(int *)(*(int *)(puVar3 + 200) + 0x44) + 0xc);
      FUN_00890cd0(*(undefined4 *)(puVar3 + 0x4c),*(int *)(*(int *)(puVar3 + 200) + 0x44) + 0x1c);
    }
  }
  return;
}


// --- GameObjectMyResetRotations  @00647208  body=30  c=0/4 ---
//   callees: FUN_004cad30, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GameObjectMyResetRotations() */

void __stdcall GameObjectMyResetRotations(void)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar2);
    FUN_004cad30();
  }
  return;
}


// --- GameObjectMyRoll  @00647178  body=39  c=0/4 ---
//   callees: FUN_004cb27c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GameObjectMyRoll(angle: Float) */

void __stdcall GameObjectMyRoll(float angle)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar2);
    FUN_004cb27c();
  }
  return;
}


// --- GameObjectMyRotateAbsolute  @006472a0  body=45  c=0/4 ---
//   callees: FUN_004caf54, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GameObjectMyRotateAbsolute(rx: Float; ry: Float; rz: Float) */

void __stdcall GameObjectMyRotateAbsolute(float rx,float ry,float rz)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar2);
    FUN_004caf54();
  }
  return;
}


// --- GameObjectMySetFBFrameAnimation  @0064f434  body=45  c=0/4 ---
//   callees: FUN_0086fd08, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GameObjectMySetFBFrameAnimation(const frameanimationname: String;
   randomoffsetframeanimation: Boolean) */

void __stdcall
GameObjectMySetFBFrameAnimation(char *frameanimationname,bool randomoffsetframeanimation)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_0086fd08(*(undefined4 *)(puVar2 + 0xd4),frameanimationname);
  }
  return;
}


// --- GameObjectMySetFrameAnimation  @0064f3d4  body=50  c=0/4 ---
//   callees: FUN_0086fcb0, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GameObjectMySetFrameAnimation(const frameanimationname: String;
   randomoffsetframeanimation: Boolean) */

void __stdcall
GameObjectMySetFrameAnimation(char *frameanimationname,bool randomoffsetframeanimation)

{
  bool bVar1;
  undefined *puVar2;
  undefined4 uVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    uVar3 = 1;
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_0086fcb0(*(undefined4 *)(puVar2 + 0xd4),frameanimationname,randomoffsetframeanimation,uVar3)
    ;
  }
  return;
}


// --- GameObjectMySetupRotatingToDirection  @00648d14  body=386  c=0/9 ---
//   callees: FUN_004a67b8, FUN_004a6a6c, FUN_007d2570, FUN_007d2678, FUN_007d2788, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, ... +1 more


/* DWS-native: function GameObjectMySetupRotatingToDirection(dirx, diry, dirz: Float; const
   sturnleft: String; const sturnright: String; const sidle: String; fanimangle: Float;
   animtimeinterval: Integer; fminturnangle: Float; busecycles: Boolean): Boolean */

bool __stdcall
GameObjectMySetupRotatingToDirection
          (float dirx,float diry,float dirz,char *sturnleft,char *sturnright,char *sidle,
          float fanimangle,int animtimeinterval,float fminturnangle,bool busecycles)

{
  float fVar1;
  int iVar2;
  bool bVar3;
  char cVar4;
  undefined *puVar5;
  int iVar6;
  bool bVar7;
  float10 in_ST1;
  
  bVar7 = false;
  puVar5 = GetDMScriptRoot();
  bVar3 = IsCurrentExecutionTargetGameObject(puVar5);
  if (bVar3) {
    puVar5 = GetDMScriptRoot();
    puVar5 = GetCurrentExecutionTarget(puVar5);
    iVar6 = *(int *)(puVar5 + 0xcc);
    *(float *)(iVar6 + 0x80) = dirx;
    *(float *)(iVar6 + 0x84) = diry;
    *(float *)(iVar6 + 0x88) = dirz;
    FUN_007d2570(iVar6,3);
    FUN_004a67b8();
    fVar1 = *(float *)PTR_DAT_008fcb40;
    bVar7 = fminturnangle <= (float)(in_ST1 * (float10)fVar1);
    if (bVar7) {
      cVar4 = FUN_007d2678(*(undefined4 *)(puVar5 + 0xcc),3);
      if (cVar4 == '\0') {
        _System_LStrAsg((char **)(*(int *)(puVar5 + 0xcc) + 0x4c),sturnright);
      }
      else {
        _System_LStrAsg((char **)(*(int *)(puVar5 + 0xcc) + 0x4c),sturnleft);
      }
      _System_LStrAsg((char **)(*(int *)(puVar5 + 0xcc) + 0x50),sidle);
      if (busecycles) {
        *(byte *)(*(int *)(puVar5 + 0xcc) + 0x49) = *(byte *)(*(int *)(puVar5 + 0xcc) + 0x49) | 1;
      }
      else {
        *(byte *)(*(int *)(puVar5 + 0xcc) + 0x49) = *(byte *)(*(int *)(puVar5 + 0xcc) + 0x49) & 0xfe
        ;
      }
      if (animtimeinterval < 1) {
        animtimeinterval = 1000;
      }
      iVar6 = FUN_004a6a6c();
      iVar6 = iVar6 + -1;
      if (iVar6 < 1) {
        iVar6 = 1;
      }
      iVar2 = *(int *)(puVar5 + 0xcc);
      *(float *)(iVar2 + 0x38) =
           ((float)*(int *)(iVar2 + 0x34) * (float)(in_ST1 * (float10)fVar1)) /
           (float)(animtimeinterval * iVar6);
      *(int *)(iVar2 + 0x128) = iVar6;
      FUN_007d2788(iVar2,CONCAT31((int3)((uint)iVar2 >> 8),3));
    }
  }
  return bVar7;
}


// --- GameObjectMySetupRotatingToTarget  @00648ea4  body=386  c=0/9 ---
//   callees: FUN_004a67b8, FUN_004a6a6c, FUN_007d2570, FUN_007d2678, FUN_007d2788, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, ... +1 more


/* DWS-native: function GameObjectMySetupRotatingToTarget(posx, posy, posz: Float; const sturnleft:
   String; const sturnright: String; const sidle: String; fanimangle: Float; animtimeinterval:
   Integer; fminturnangle: Float; busecycles: Boolean): Boolean */

bool __stdcall
GameObjectMySetupRotatingToTarget
          (float posx,float posy,float posz,char *sturnleft,char *sturnright,char *sidle,
          float fanimangle,int animtimeinterval,float fminturnangle,bool busecycles)

{
  float fVar1;
  int iVar2;
  bool bVar3;
  char cVar4;
  undefined *puVar5;
  int iVar6;
  bool bVar7;
  float10 in_ST1;
  
  bVar7 = false;
  puVar5 = GetDMScriptRoot();
  bVar3 = IsCurrentExecutionTargetGameObject(puVar5);
  if (bVar3) {
    puVar5 = GetDMScriptRoot();
    puVar5 = GetCurrentExecutionTarget(puVar5);
    iVar6 = *(int *)(puVar5 + 0xcc);
    *(float *)(iVar6 + 0x8c) = posx;
    *(float *)(iVar6 + 0x90) = posy;
    *(float *)(iVar6 + 0x94) = posz;
    FUN_007d2570(iVar6,2);
    FUN_004a67b8();
    fVar1 = *(float *)PTR_DAT_008fcb40;
    bVar7 = fminturnangle <= (float)(in_ST1 * (float10)fVar1);
    if (bVar7) {
      cVar4 = FUN_007d2678(*(undefined4 *)(puVar5 + 0xcc),2);
      if (cVar4 == '\0') {
        _System_LStrAsg((char **)(*(int *)(puVar5 + 0xcc) + 0x4c),sturnright);
      }
      else {
        _System_LStrAsg((char **)(*(int *)(puVar5 + 0xcc) + 0x4c),sturnleft);
      }
      _System_LStrAsg((char **)(*(int *)(puVar5 + 0xcc) + 0x50),sidle);
      if (busecycles) {
        *(byte *)(*(int *)(puVar5 + 0xcc) + 0x49) = *(byte *)(*(int *)(puVar5 + 0xcc) + 0x49) | 1;
      }
      else {
        *(byte *)(*(int *)(puVar5 + 0xcc) + 0x49) = *(byte *)(*(int *)(puVar5 + 0xcc) + 0x49) & 0xfe
        ;
      }
      if (animtimeinterval < 1) {
        animtimeinterval = 1000;
      }
      iVar6 = FUN_004a6a6c();
      iVar6 = iVar6 + -1;
      if (iVar6 < 1) {
        iVar6 = 1;
      }
      iVar2 = *(int *)(puVar5 + 0xcc);
      *(float *)(iVar2 + 0x38) =
           ((float)*(int *)(iVar2 + 0x34) * (float)(in_ST1 * (float10)fVar1)) /
           (float)(animtimeinterval * iVar6);
      *(int *)(iVar2 + 0x128) = iVar6;
      FUN_007d2788(iVar2,CONCAT31((int3)((uint)iVar2 >> 8),2));
    }
  }
  return bVar7;
}


// --- GameObjectMySlide  @006472f8  body=39  c=0/4 ---
//   callees: FUN_004cacfc, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GameObjectMySlide(distance: Float) */

void __stdcall GameObjectMySlide(float distance)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar2);
    FUN_004cacfc();
  }
  return;
}


// --- GameObjectMySwitchToAnimationCycles  @0064f4ec  body=83  c=0/4 ---
//   callees: FUN_0086fb08, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GameObjectMySwitchToAnimationCycles(const name: String; randomcycles:
   Boolean; randomframe: Boolean) */

void __stdcall GameObjectMySwitchToAnimationCycles(char *name,bool randomcycles,bool randomframe)

{
  bool bVar1;
  undefined *puVar2;
  undefined3 extraout_var;
  undefined4 uVar3;
  undefined4 uVar4;
  undefined1 local_5;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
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
    uVar3 = CONCAT31(extraout_var,local_5);
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_0086fb08(*(undefined4 *)(puVar2 + 0xd4),name,uVar4,uVar3);
  }
  return;
}


// --- GameObjectMySwitchToAnimationCyclesBlend  @0064f910  body=156  c=0/4 ---
//   callees: FUN_0086fb08, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GameObjectMySwitchToAnimationCyclesBlend(const name: String; const
   randomcycles, randomframe: Boolean; const minframeblend, maxframeblend: Integer) */

void __stdcall
GameObjectMySwitchToAnimationCyclesBlend
          (char *name,bool randomcycles,bool randomframe,int minframeblend,int maxframeblend)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  bool bVar4;
  undefined *puVar5;
  undefined4 uVar6;
  undefined1 local_5;
  
  puVar5 = GetDMScriptRoot();
  bVar4 = IsCurrentExecutionTargetGameObject(puVar5);
  if (bVar4) {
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
    puVar5 = GetDMScriptRoot();
    puVar5 = GetCurrentExecutionTarget(puVar5);
    iVar1 = *(int *)(puVar5 + 0xa4);
    uVar2 = *(undefined4 *)(iVar1 + 0xc4);
    uVar3 = *(undefined4 *)(iVar1 + 0xc0);
    *(int *)(iVar1 + 0xc4) = minframeblend;
    *(int *)(iVar1 + 0xc0) = maxframeblend;
    FUN_0086fb08(*(undefined4 *)(puVar5 + 0xd4),name,uVar6,
                 CONCAT31((int3)((uint)iVar1 >> 8),local_5));
    iVar1 = *(int *)(puVar5 + 0xa4);
    *(undefined4 *)(iVar1 + 0xc4) = uVar2;
    *(undefined4 *)(iVar1 + 0xc0) = uVar3;
  }
  return;
}


// --- GameObjectMySwitchToAnimationCyclesBlendDefault  @0064fcec  body=117  c=0/4 ---
//   callees: FUN_0086fb08, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GameObjectMySwitchToAnimationCyclesBlendDefault(const name: String; const
   minframeblend, maxframeblend: Integer) */

void __stdcall
GameObjectMySwitchToAnimationCyclesBlendDefault(char *name,int minframeblend,int maxframeblend)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  bool bVar4;
  undefined *puVar5;
  
  puVar5 = GetDMScriptRoot();
  bVar4 = IsCurrentExecutionTargetGameObject(puVar5);
  if (bVar4) {
    puVar5 = GetDMScriptRoot();
    puVar5 = GetCurrentExecutionTarget(puVar5);
    iVar1 = *(int *)(puVar5 + 0xa4);
    uVar2 = *(undefined4 *)(iVar1 + 0xc4);
    uVar3 = *(undefined4 *)(iVar1 + 0xc0);
    *(int *)(iVar1 + 0xc4) = minframeblend;
    *(int *)(iVar1 + 0xc0) = maxframeblend;
    FUN_0086fb08(*(undefined4 *)(puVar5 + 0xd4),name,0,0);
    iVar1 = *(int *)(puVar5 + 0xa4);
    *(undefined4 *)(iVar1 + 0xc4) = uVar2;
    *(undefined4 *)(iVar1 + 0xc0) = uVar3;
  }
  return;
}


// --- GameObjectMySwitchToAnimationCyclesDefault  @0064f700  body=49  c=0/4 ---
//   callees: FUN_0086fb08, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GameObjectMySwitchToAnimationCyclesDefault(const name: String) */

void __stdcall GameObjectMySwitchToAnimationCyclesDefault(char *name)

{
  bool bVar1;
  undefined *puVar2;
  undefined4 uVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    uVar3 = 0;
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_0086fb08(*(undefined4 *)(puVar2 + 0xd4),name,0,uVar3);
  }
  return;
}


// --- GameObjectMySwitchToFBAnimationCycles  @0064f668  body=83  c=0/4 ---
//   callees: FUN_0086f770, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GameObjectMySwitchToFBAnimationCycles(const name: String; randomcycles:
   Boolean; randomframe: Boolean) */

void __stdcall GameObjectMySwitchToFBAnimationCycles(char *name,bool randomcycles,bool randomframe)

{
  bool bVar1;
  undefined *puVar2;
  undefined3 extraout_var;
  undefined4 uVar3;
  undefined4 uVar4;
  undefined1 local_5;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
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
    uVar3 = CONCAT31(extraout_var,local_5);
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_0086f770(*(undefined4 *)(puVar2 + 0xd4),name,uVar4,uVar3);
  }
  return;
}


// --- GameObjectMySwitchToFBAnimationCyclesBlend  @0064fa3c  body=156  c=0/4 ---
//   callees: FUN_0086f770, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GameObjectMySwitchToFBAnimationCyclesBlend(const name: String; const
   randomcycles, randomframe: Boolean; const minframeblend, maxframeblend: Integer) */

void __stdcall
GameObjectMySwitchToFBAnimationCyclesBlend
          (char *name,bool randomcycles,bool randomframe,int minframeblend,int maxframeblend)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  bool bVar4;
  undefined *puVar5;
  undefined4 uVar6;
  undefined1 local_5;
  
  puVar5 = GetDMScriptRoot();
  bVar4 = IsCurrentExecutionTargetGameObject(puVar5);
  if (bVar4) {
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
    puVar5 = GetDMScriptRoot();
    puVar5 = GetCurrentExecutionTarget(puVar5);
    iVar1 = *(int *)(puVar5 + 0xa4);
    uVar2 = *(undefined4 *)(iVar1 + 0xc4);
    uVar3 = *(undefined4 *)(iVar1 + 0xc0);
    *(int *)(iVar1 + 0xc4) = minframeblend;
    *(int *)(iVar1 + 0xc0) = maxframeblend;
    FUN_0086f770(*(undefined4 *)(puVar5 + 0xd4),name,uVar6,
                 CONCAT31((int3)((uint)iVar1 >> 8),local_5));
    iVar1 = *(int *)(puVar5 + 0xa4);
    *(undefined4 *)(iVar1 + 0xc4) = uVar2;
    *(undefined4 *)(iVar1 + 0xc0) = uVar3;
  }
  return;
}


// --- GameObjectMySwitchToFBAnimationCyclesBlendDefault  @0064fdd4  body=117  c=0/4 ---
//   callees: FUN_0086f770, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GameObjectMySwitchToFBAnimationCyclesBlendDefault(const name: String; const
   minframeblend, maxframeblend: Integer) */

void __stdcall
GameObjectMySwitchToFBAnimationCyclesBlendDefault(char *name,int minframeblend,int maxframeblend)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  bool bVar4;
  undefined *puVar5;
  
  puVar5 = GetDMScriptRoot();
  bVar4 = IsCurrentExecutionTargetGameObject(puVar5);
  if (bVar4) {
    puVar5 = GetDMScriptRoot();
    puVar5 = GetCurrentExecutionTarget(puVar5);
    iVar1 = *(int *)(puVar5 + 0xa4);
    uVar2 = *(undefined4 *)(iVar1 + 0xc4);
    uVar3 = *(undefined4 *)(iVar1 + 0xc0);
    *(int *)(iVar1 + 0xc4) = minframeblend;
    *(int *)(iVar1 + 0xc0) = maxframeblend;
    FUN_0086f770(*(undefined4 *)(puVar5 + 0xd4),name,0,0);
    iVar1 = *(int *)(puVar5 + 0xa4);
    *(undefined4 *)(iVar1 + 0xc4) = uVar2;
    *(undefined4 *)(iVar1 + 0xc0) = uVar3;
  }
  return;
}


// --- GameObjectMySwitchToFBAnimationCyclesDefault  @0064f7c8  body=49  c=0/4 ---
//   callees: FUN_0086f770, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GameObjectMySwitchToFBAnimationCyclesDefault(const name: String) */

void __stdcall GameObjectMySwitchToFBAnimationCyclesDefault(char *name)

{
  bool bVar1;
  undefined *puVar2;
  undefined4 uVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    uVar3 = 0;
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_0086f770(*(undefined4 *)(puVar2 + 0xd4),name,0,uVar3);
  }
  return;
}


// --- GameObjectMySwitchToFrameAnimation  @0064f48c  body=50  c=0/4 ---
//   callees: FUN_0086fc3c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GameObjectMySwitchToFrameAnimation(const frameanimationname: String;
   randomoffsetframeanimation: Boolean) */

void __stdcall
GameObjectMySwitchToFrameAnimation(char *frameanimationname,bool randomoffsetframeanimation)

{
  bool bVar1;
  undefined *puVar2;
  undefined4 uVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    uVar3 = 1;
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_0086fc3c(*(undefined4 *)(puVar2 + 0xd4),frameanimationname,randomoffsetframeanimation,uVar3)
    ;
  }
  return;
}


// --- GameObjectMySwitchToFrameAnimationBlend  @0064f824  body=120  c=0/4 ---
//   callees: FUN_0086fc3c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GameObjectMySwitchToFrameAnimationBlend(const name: String; const
   randomframe, smooth: Boolean; const minframeblend, maxframeblend: Integer) */

void __stdcall
GameObjectMySwitchToFrameAnimationBlend
          (char *name,bool randomframe,bool smooth,int minframeblend,int maxframeblend)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  bool bVar4;
  undefined *puVar5;
  
  puVar5 = GetDMScriptRoot();
  bVar4 = IsCurrentExecutionTargetGameObject(puVar5);
  if (bVar4) {
    puVar5 = GetDMScriptRoot();
    puVar5 = GetCurrentExecutionTarget(puVar5);
    iVar1 = *(int *)(puVar5 + 0xa4);
    uVar2 = *(undefined4 *)(iVar1 + 0xc4);
    uVar3 = *(undefined4 *)(iVar1 + 0xc0);
    *(int *)(iVar1 + 0xc4) = minframeblend;
    *(int *)(iVar1 + 0xc0) = maxframeblend;
    FUN_0086fc3c(*(undefined4 *)(puVar5 + 0xd4),name,randomframe,
                 CONCAT31((int3)((uint)iVar1 >> 8),smooth));
    iVar1 = *(int *)(puVar5 + 0xa4);
    *(undefined4 *)(iVar1 + 0xc4) = uVar2;
    *(undefined4 *)(iVar1 + 0xc0) = uVar3;
  }
  return;
}


// --- GameObjectMySwitchToState  @006480d4  body=84  c=0/6 ---
//   callees: FUN_00405498, FUN_007ca2fc, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrClr


/* DWS-native: procedure GameObjectMySwitchToState(const statename: String) */

void __stdcall GameObjectMySwitchToState(char *statename)

{
  bool bVar1;
  undefined *puVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  char *local_8;
  
  puStack_c = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_10 = &LAB_00648128;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  FUN_00405498(&local_8,statename);
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_007ca2fc(puVar2,local_8);
  }
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_0064812f;
  puStack_10 = (undefined1 *)0x648127;
  _System_LStrClr(&local_8);
  return;
}


// --- GameObjectMySwitchToTreeAnimationCycles  @0064f584  body=123  c=0/4 ---
//   callees: FUN_0086f894, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GameObjectMySwitchToTreeAnimationCycles(const name: String; randomcycles:
   Boolean; randomframe: Boolean; randomfbcycles: Boolean; randomfbframe: Boolean) */

void __stdcall
GameObjectMySwitchToTreeAnimationCycles
          (char *name,bool randomcycles,bool randomframe,bool randomfbcycles,bool randomfbframe)

{
  bool bVar1;
  undefined *puVar2;
  undefined3 extraout_var;
  undefined4 uVar3;
  undefined4 uVar4;
  undefined4 uVar5;
  undefined4 uVar6;
  undefined1 local_7;
  undefined1 local_6;
  undefined1 local_5;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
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
    uVar3 = CONCAT31(extraout_var,local_5);
    uVar4 = CONCAT31(extraout_var,local_6);
    uVar5 = CONCAT31(extraout_var,local_7);
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_0086f894(*(undefined4 *)(puVar2 + 0xd4),name,uVar6,uVar5,uVar4,uVar3);
  }
  return;
}


// --- GameObjectMySwitchToTreeAnimationCyclesBlend  @0064fb68  body=200  c=0/4 ---
//   callees: FUN_0086f894, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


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
  bool bVar4;
  undefined *puVar5;
  undefined3 uVar6;
  undefined4 uVar7;
  undefined1 local_7;
  undefined1 local_6;
  undefined1 local_5;
  
  puVar5 = GetDMScriptRoot();
  bVar4 = IsCurrentExecutionTargetGameObject(puVar5);
  if (bVar4) {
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
    puVar5 = GetDMScriptRoot();
    puVar5 = GetCurrentExecutionTarget(puVar5);
    iVar1 = *(int *)(puVar5 + 0xa4);
    uVar2 = *(undefined4 *)(iVar1 + 0xc4);
    uVar3 = *(undefined4 *)(iVar1 + 0xc0);
    *(int *)(iVar1 + 0xc4) = minframeblend;
    *(int *)(iVar1 + 0xc0) = maxframeblend;
    uVar6 = (undefined3)((uint)iVar1 >> 8);
    FUN_0086f894(*(undefined4 *)(puVar5 + 0xd4),name,uVar7,CONCAT31(uVar6,local_7),
                 CONCAT31(uVar6,local_6),CONCAT31(uVar6,local_5));
    iVar1 = *(int *)(puVar5 + 0xa4);
    *(undefined4 *)(iVar1 + 0xc4) = uVar2;
    *(undefined4 *)(iVar1 + 0xc0) = uVar3;
  }
  return;
}


// --- GameObjectMySwitchToTreeAnimationCyclesBlendDefault  @0064febc  body=121  c=0/4 ---
//   callees: FUN_0086f894, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GameObjectMySwitchToTreeAnimationCyclesBlendDefault(const name: String;
   const minframeblend, maxframeblend: Integer) */

void __stdcall
GameObjectMySwitchToTreeAnimationCyclesBlendDefault(char *name,int minframeblend,int maxframeblend)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  bool bVar4;
  undefined *puVar5;
  
  puVar5 = GetDMScriptRoot();
  bVar4 = IsCurrentExecutionTargetGameObject(puVar5);
  if (bVar4) {
    puVar5 = GetDMScriptRoot();
    puVar5 = GetCurrentExecutionTarget(puVar5);
    iVar1 = *(int *)(puVar5 + 0xa4);
    uVar2 = *(undefined4 *)(iVar1 + 0xc4);
    uVar3 = *(undefined4 *)(iVar1 + 0xc0);
    *(int *)(iVar1 + 0xc4) = minframeblend;
    *(int *)(iVar1 + 0xc0) = maxframeblend;
    FUN_0086f894(*(undefined4 *)(puVar5 + 0xd4),name,0,0,0,0);
    iVar1 = *(int *)(puVar5 + 0xa4);
    *(undefined4 *)(iVar1 + 0xc4) = uVar2;
    *(undefined4 *)(iVar1 + 0xc0) = uVar3;
  }
  return;
}


// --- GameObjectMySwitchToTreeAnimationCyclesDefault  @0064f760  body=53  c=0/4 ---
//   callees: FUN_0086f894, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GameObjectMySwitchToTreeAnimationCyclesDefault(const name: String) */

void __stdcall GameObjectMySwitchToTreeAnimationCyclesDefault(char *name)

{
  bool bVar1;
  undefined *puVar2;
  undefined4 uVar3;
  undefined4 uVar4;
  undefined4 uVar5;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    uVar5 = 0;
    uVar4 = 0;
    uVar3 = 0;
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_0086f894(*(undefined4 *)(puVar2 + 0xd4),name,0,uVar3,uVar4,uVar5);
  }
  return;
}


// --- GameObjectMyTrackPointAdd  @00646828  body=90  c=0/6 ---
//   callees: FUN_004a2144, FUN_007d223c, FUN_007d5a40, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GameObjectMyTrackPointAdd(x: Float; y: Float; z: Float) */

void __stdcall GameObjectMyTrackPointAdd(float x,float y,float z)

{
  bool bVar1;
  undefined *puVar2;
  undefined1 local_10 [12];
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    FUN_004a2144(local_10);
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_007d5a40(*(undefined4 *)(puVar2 + 0xcc),local_10);
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_007d223c(*(undefined4 *)(puVar2 + 0xcc));
  }
  return;
}


// --- GameObjectMyTrackPointClear  @006467ac  body=88  c=0/5 ---
//   callees: FUN_007bfe68, FUN_007d5ac0, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GameObjectMyTrackPointClear() */

void __stdcall GameObjectMyTrackPointClear(void)

{
  bool bVar1;
  undefined *puVar2;
  undefined *puVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    if (*(int *)(puVar2 + 0xac) != 0) {
      puVar2 = GetDMScriptRoot();
      puVar2 = GetCurrentExecutionTarget(puVar2);
      puVar3 = GetDMScriptRoot();
      puVar3 = GetCurrentExecutionTarget(puVar3);
      FUN_007bfe68(*(undefined4 *)(puVar3 + 0xac),puVar2);
    }
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_007d5ac0(*(undefined4 *)(puVar2 + 0xcc));
  }
  return;
}


// --- GameObjectMyTrackPointInsert  @006468d0  body=93  c=0/6 ---
//   callees: FUN_004a2144, FUN_007d223c, FUN_007d5a50, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GameObjectMyTrackPointInsert(ind: Integer; x: Float; y: Float; z: Float) */

void __stdcall GameObjectMyTrackPointInsert(int ind,float x,float y,float z)

{
  bool bVar1;
  undefined *puVar2;
  undefined1 local_10 [12];
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    FUN_004a2144(local_10);
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_007d5a50(*(undefined4 *)(puVar2 + 0xcc),ind,local_10);
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_007d223c(*(undefined4 *)(puVar2 + 0xcc));
  }
  return;
}


// --- GameObjectMyTranslate  @0064704c  body=45  c=0/4 ---
//   callees: FUN_004cc4b8, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GameObjectMyTranslate(tx: Float; ty: Float; tz: Float) */

void __stdcall GameObjectMyTranslate(float tx,float ty,float tz)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar2);
    FUN_004cc4b8();
  }
  return;
}


// --- GameObjectMyTurn  @006471c0  body=39  c=0/4 ---
//   callees: FUN_004cb434, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GameObjectMyTurn(angle: Float) */

void __stdcall GameObjectMyTurn(float angle)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar2);
    FUN_004cb434();
  }
  return;
}


// --- GameObjectMyVirtualMove  @00646f2c  body=39  c=0/4 ---
//   callees: FUN_007cca4c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GameObjectMyVirtualMove(distance: Float) */

void __stdcall GameObjectMyVirtualMove(float distance)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar2);
    FUN_007cca4c();
  }
  return;
}


// --- GameObjectMyVirtualTurn  @00646f94  body=39  c=0/4 ---
//   callees: FUN_007cca74, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GameObjectMyVirtualTurn(angle: Float) */

void __stdcall GameObjectMyVirtualTurn(float angle)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar2);
    FUN_007cca74();
  }
  return;
}


// --- GetGameObjectMyAnimationControlerEnabled  @00646060  body=39  c=0/4 ---
//   callees: FUN_0086ee24, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyAnimationControlerEnabled(): Boolean */

bool __stdcall GetGameObjectMyAnimationControlerEnabled(void)

{
  bool bVar1;
  undefined1 uVar2;
  undefined *puVar3;
  
  puVar3 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar3);
  if (bVar1) {
    puVar3 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget(puVar3);
    uVar2 = FUN_0086ee24(*(undefined4 *)(puVar3 + 0xd4));
    return (bool)uVar2;
  }
  return false;
}


// --- GetGameObjectMyAnimationCycleName  @00645fec  body=58  c=0/5 ---
//   callees: FUN_0086ee40, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrClr


/* DWS-native: function GetGameObjectMyAnimationCycleName(): String */

char * __stdcall GetGameObjectMyAnimationCycleName(void)

{
  bool bVar1;
  undefined *puVar2;
  char *pcVar3;
  char **in_stack_00000004;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    pcVar3 = (char *)FUN_0086ee40(*(undefined4 *)(puVar2 + 0xd4),in_stack_00000004);
  }
  else {
    pcVar3 = _System_LStrClr(in_stack_00000004);
  }
  return pcVar3;
}


// --- GetGameObjectMyAnimationCyclesMode  @00649de8  body=61  c=0/5 ---
//   callees: FUN_00846e74, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrClr


/* DWS-native: function GetGameObjectMyAnimationCyclesMode(): String */

char * __stdcall GetGameObjectMyAnimationCyclesMode(void)

{
  bool bVar1;
  undefined *puVar2;
  char *pcVar3;
  char **in_stack_00000004;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    pcVar3 = (char *)FUN_00846e74(CONCAT31((int3)((uint)*(int *)(puVar2 + 0xd4) >> 8),
                                           *(undefined1 *)(*(int *)(puVar2 + 0xd4) + 0x1c)),
                                  in_stack_00000004);
  }
  else {
    pcVar3 = _System_LStrClr(in_stack_00000004);
  }
  return pcVar3;
}


// --- GetGameObjectMyAnimationMode  @00645dbc  body=59  c=0/5 ---
//   callees: FUN_007c7784, FUN_00846e1c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyAnimationMode(): String */

char * __stdcall GetGameObjectMyAnimationMode(void)

{
  bool bVar1;
  undefined *puVar2;
  undefined4 uVar3;
  char *pcVar4;
  undefined4 in_stack_00000004;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar2);
    uVar3 = FUN_007c7784();
    pcVar4 = (char *)FUN_00846e1c(uVar3,in_stack_00000004);
  }
  else {
    pcVar4 = (char *)FUN_00846e1c(0,in_stack_00000004);
  }
  return pcVar4;
}


// --- GetGameObjectMyArrowTargetEpsilonDistance  @0064a878  body=45  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyArrowTargetEpsilonDistance(): Float */

float __stdcall GetGameObjectMyArrowTargetEpsilonDistance(void)

{
  bool bVar1;
  undefined *puVar2;
  undefined3 extraout_var;
  float fVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  fVar3 = (float)CONCAT31(extraout_var,bVar1);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    fVar3 = *(float *)(*(int *)(puVar2 + 0xcc) + 0xd8);
  }
  return fVar3;
}


// --- GetGameObjectMyAutoOffset  @0064daf8  body=36  c=0/4 ---
//   callees: FUN_007ca824, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyAutoOffset(): Boolean */

bool __stdcall GetGameObjectMyAutoOffset(void)

{
  bool bVar1;
  undefined *puVar2;
  undefined1 unaff_BL;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar2);
    unaff_BL = FUN_007ca824();
  }
  return (bool)unaff_BL;
}


// --- GetGameObjectMyBaseName  @0064840c  body=52  c=0/5 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrClr, _TGameObject_GetBaseName


/* DWS-native: function GetGameObjectMyBaseName(): String */

char * __stdcall GetGameObjectMyBaseName(void)

{
  bool bVar1;
  undefined *puVar2;
  char *pcVar3;
  char **in_stack_00000004;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    pcVar3 = (char *)_TGameObject_GetBaseName(puVar2,in_stack_00000004);
  }
  else {
    pcVar3 = _System_LStrClr(in_stack_00000004);
  }
  return pcVar3;
}


// --- GetGameObjectMyBoolValue  @0064d0e4  body=48  c=0/5 ---
//   callees: FUN_0086414c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _TGameObject_GetSyncContext


/* DWS-native: function GetGameObjectMyBoolValue(const key: String): Boolean */

bool __stdcall GetGameObjectMyBoolValue(char *key)

{
  bool bVar1;
  undefined1 uVar2;
  undefined *puVar3;
  undefined4 uVar4;
  
  puVar3 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar3);
  if (bVar1) {
    puVar3 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar3);
    uVar4 = _TGameObject_GetSyncContext();
    uVar2 = FUN_0086414c(uVar4,key);
  }
  else {
    uVar2 = 0;
  }
  return (bool)uVar2;
}


// --- GetGameObjectMyBoolValueInd  @0064d2a4  body=48  c=0/5 ---
//   callees: FUN_008643a8, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _TGameObject_GetSyncContext


/* DWS-native: function GetGameObjectMyBoolValueInd(index: Integer): Boolean */

bool __stdcall GetGameObjectMyBoolValueInd(int index)

{
  bool bVar1;
  undefined1 uVar2;
  undefined *puVar3;
  undefined4 uVar4;
  
  puVar3 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar3);
  if (bVar1) {
    puVar3 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar3);
    uVar4 = _TGameObject_GetSyncContext();
    uVar2 = FUN_008643a8(uVar4,index);
  }
  else {
    uVar2 = 0;
  }
  return (bool)uVar2;
}


// --- GetGameObjectMyChildStrExistsBaseName  @006531ec  body=170  c=0/9 ---
//   callees: FUN_00405a04, FUN_0040bd3c, FUN_007ccc18, FUN_007cce00, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrArrayClr, ... +1 more


/* DWS-native: function GetGameObjectMyChildStrExistsBaseName(const csubbasename: String): Integer
    */

int __stdcall GetGameObjectMyChildStrExistsBaseName(char *csubbasename)

{
  undefined4 uVar1;
  bool bVar2;
  undefined *puVar3;
  int iVar4;
  undefined4 uVar5;
  int iVar6;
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
  local_c = 0;
  local_10 = 0;
  local_14 = (char *)0x0;
  puStack_28 = &LAB_00653296;
  uStack_2c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_2c;
  local_8 = 0;
  puVar3 = GetDMScriptRoot();
  bVar2 = IsCurrentExecutionTargetGameObject(puVar3);
  uVar5 = local_8;
  if (bVar2) {
    puVar3 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget(puVar3);
    iVar4 = FUN_007ccc18(puVar3);
    iVar4 = iVar4 + -1;
    uVar5 = local_8;
    if (-1 < iVar4) {
      do {
        uVar5 = FUN_007cce00(puVar3,iVar4);
        _TGameObject_GetBaseName(uVar5,&local_10);
        FUN_0040bd3c(local_10,&local_c);
        uVar1 = local_c;
        FUN_0040bd3c(csubbasename,&local_14);
        iVar6 = FUN_00405a04(local_14,uVar1);
        if (0 < iVar6) break;
        iVar4 = iVar4 + -1;
        uVar5 = local_8;
      } while (iVar4 != -1);
    }
  }
  local_8 = uVar5;
  *in_FS_OFFSET = uStack_2c;
  puStack_24 = &LAB_0065329d;
  array_ptr = &local_14;
  puStack_28 = (undefined1 *)0x653295;
  _System_LStrArrayClr(array_ptr,3);
  return (int)array_ptr;
}


// --- GetGameObjectMyCollidedFrontFriendsCount  @0064de3c  body=33  c=0/4 ---
//   callees: FUN_007ce6cc, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyCollidedFrontFriendsCount(): Integer */

int __stdcall GetGameObjectMyCollidedFrontFriendsCount(void)

{
  bool bVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar2);
    iVar3 = FUN_007ce6cc();
    return iVar3;
  }
  return 0;
}


// --- GetGameObjectMyCollidedGOHandle  @0064ca80  body=43  c=0/4 ---
//   callees: FUN_007ce3cc, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyCollidedGOHandle(index: Integer): Integer */

int __stdcall GetGameObjectMyCollidedGOHandle(int index)

{
  bool bVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    iVar3 = FUN_007ce3cc(puVar2,index);
  }
  else {
    iVar3 = 0;
  }
  return iVar3;
}


// --- GetGameObjectMyCollidedMySTOCount  @0064ddf4  body=33  c=0/4 ---
//   callees: FUN_007ce744, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyCollidedMySTOCount(): Integer */

int __stdcall GetGameObjectMyCollidedMySTOCount(void)

{
  bool bVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar2);
    iVar3 = FUN_007ce744();
    return iVar3;
  }
  return 0;
}


// --- GetGameObjectMyCollidedStateName  @0064d370  body=52  c=0/5 ---
//   callees: FUN_007ce430, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrClr


/* DWS-native: function GetGameObjectMyCollidedStateName(): String */

char * __stdcall GetGameObjectMyCollidedStateName(void)

{
  bool bVar1;
  undefined *puVar2;
  char *pcVar3;
  char **in_stack_00000004;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    pcVar3 = (char *)FUN_007ce430(puVar2,in_stack_00000004);
  }
  else {
    pcVar3 = _System_LStrClr(in_stack_00000004);
  }
  return pcVar3;
}


// --- GetGameObjectMyCollisionDetection  @0064d84c  body=37  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyCollisionDetection(): Boolean */

bool __stdcall GetGameObjectMyCollisionDetection(void)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    return (bool)*(undefined1 *)(*(int *)(puVar2 + 0x98) + 0x28);
  }
  return false;
}


// --- GetGameObjectMyCollisionExecAsFunc  @0064d4d0  body=39  c=0/4 ---
//   callees: FUN_007ce4fc, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyCollisionExecAsFunc(): boolean */

bool __stdcall GetGameObjectMyCollisionExecAsFunc(void)

{
  bool bVar1;
  char cVar2;
  undefined *puVar3;
  
  puVar3 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar3);
  if (bVar1) {
    puVar3 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar3);
    cVar2 = FUN_007ce4fc();
    if (cVar2 != '\0') {
      return true;
    }
  }
  return false;
}


// --- GetGameObjectMyCollisionRadius  @0064d6b8  body=46  c=0/4 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _TGameObject_GetCollisionRadius


/* DWS-native: function GetGameObjectMyCollisionRadius(): Float */

float __stdcall GetGameObjectMyCollisionRadius(void)

{
  bool bVar1;
  undefined *puVar2;
  float fVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar2);
    fVar3 = (float)_TGameObject_GetCollisionRadius();
  }
  else {
    fVar3 = 0.0;
  }
  return fVar3;
}


// --- GetGameObjectMyCountChild  @0064bc40  body=33  c=0/4 ---
//   callees: FUN_007ccc18, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyCountChild(): Integer */

int __stdcall GetGameObjectMyCountChild(void)

{
  bool bVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar2);
    iVar3 = FUN_007ccc18();
    return iVar3;
  }
  return 0;
}


// --- GetGameObjectMyCountCollidedObjects  @0064ca38  body=33  c=0/4 ---
//   callees: FUN_007ce3c0, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyCountCollidedObjects(): Integer */

int __stdcall GetGameObjectMyCountCollidedObjects(void)

{
  bool bVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar2);
    iVar3 = FUN_007ce3c0();
    return iVar3;
  }
  return 0;
}


// --- GetGameObjectMyCurrentFrame  @00645cc0  body=33  c=0/4 ---
//   callees: FUN_007c772c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyCurrentFrame(): Integer */

int __stdcall GetGameObjectMyCurrentFrame(void)

{
  bool bVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar2);
    iVar3 = FUN_007c772c();
    return iVar3;
  }
  return 0;
}


// --- GetGameObjectMyCustomName  @0064613c  body=52  c=0/5 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrClr, _TGameObject_GetCustomName


/* DWS-native: function GetGameObjectMyCustomName(): String */

char * __stdcall GetGameObjectMyCustomName(void)

{
  bool bVar1;
  undefined *puVar2;
  char *pcVar3;
  char **in_stack_00000004;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    pcVar3 = (char *)_TGameObject_GetCustomName(puVar2,in_stack_00000004);
  }
  else {
    pcVar3 = _System_LStrClr(in_stack_00000004);
  }
  return pcVar3;
}


// --- GetGameObjectMyDepthUnderWater  @0064dd70  body=48  c=0/4 ---
//   callees: FUN_007ce56c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyDepthUnderWater(): Float */

float __stdcall GetGameObjectMyDepthUnderWater(void)

{
  bool bVar1;
  undefined *puVar2;
  undefined3 extraout_var;
  float fVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  fVar3 = (float)CONCAT31(extraout_var,bVar1);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar2);
    fVar3 = (float)FUN_007ce56c();
  }
  return fVar3;
}


// --- GetGameObjectMyDistanceTo  @0064b0ac  body=108  c=0/6 ---
//   callees: FUN_004ca604, FUN_0078f998, GetCurrentExecutionTarget, GetDMScriptRoot, GetPlayersCollection, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyDistanceTo(const toplayername: String; const tocustomname:
   String): Float */

float __stdcall GetGameObjectMyDistanceTo(char *toplayername,char *tocustomname)

{
  bool bVar1;
  undefined *puVar2;
  int iVar3;
  float fVar4;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetPlayersCollection(puVar2);
    if (puVar2 == (undefined *)0x0) {
      iVar3 = 0;
    }
    else {
      puVar2 = GetDMScriptRoot();
      puVar2 = GetPlayersCollection(puVar2);
      iVar3 = FUN_0078f998(puVar2,toplayername,tocustomname);
    }
    if (iVar3 == 0) {
      fVar4 = 0.0;
    }
    else {
      puVar2 = GetDMScriptRoot();
      puVar2 = GetCurrentExecutionTarget(puVar2);
      fVar4 = (float)FUN_004ca604(puVar2,iVar3);
    }
  }
  else {
    fVar4 = 0.0;
  }
  return fVar4;
}


// --- GetGameObjectMyEnemyInCollisionList  @0064dce0  body=33  c=0/4 ---
//   callees: FUN_007ce51c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyEnemyInCollisionList(): Boolean */

bool __stdcall GetGameObjectMyEnemyInCollisionList(void)

{
  bool bVar1;
  undefined1 uVar2;
  undefined *puVar3;
  
  puVar3 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar3);
  if (bVar1) {
    puVar3 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar3);
    uVar2 = FUN_007ce51c();
    return (bool)uVar2;
  }
  return false;
}


// --- GetGameObjectMyEnemyUnit  @0064c574  body=77  c=0/5 ---
//   callees: FUN_0078ebd8, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectMyEnemyUnit(enemygohandle: Integer): Boolean */

bool __stdcall GetGameObjectMyEnemyUnit(int enemygohandle)

{
  bool bVar1;
  undefined1 uVar2;
  undefined *puVar3;
  TGameObject *pTVar4;
  
  puVar3 = GetDMScriptRoot();
  pTVar4 = ValidateGameObjectHandle(puVar3,enemygohandle);
  uVar2 = 0;
  puVar3 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar3);
  if ((bVar1) && (pTVar4 != (TGameObject *)0x0)) {
    puVar3 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget(puVar3);
    uVar2 = FUN_0078ebd8(*(undefined4 *)(puVar3 + 0xa8),pTVar4->player_handle);
  }
  return (bool)uVar2;
}


// --- GetGameObjectMyEpsilonAngle  @0064877c  body=51  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyEpsilonAngle(): Float */

float __stdcall GetGameObjectMyEpsilonAngle(void)

{
  bool bVar1;
  undefined *puVar2;
  undefined3 extraout_var;
  float fVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  fVar3 = (float)CONCAT31(extraout_var,bVar1);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    fVar3 = *(float *)(*(int *)(puVar2 + 0xcc) + 0x40);
  }
  return fVar3;
}


// --- GetGameObjectMyEpsilonDistance  @006486c4  body=51  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyEpsilonDistance(): Float */

float __stdcall GetGameObjectMyEpsilonDistance(void)

{
  bool bVar1;
  undefined *puVar2;
  undefined3 extraout_var;
  float fVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  fVar3 = (float)CONCAT31(extraout_var,bVar1);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    fVar3 = *(float *)(*(int *)(puVar2 + 0xcc) + 0x3c);
  }
  return fVar3;
}


// --- GetGameObjectMyFBAnimationCycleName  @0064ba38  body=58  c=0/5 ---
//   callees: FUN_0086f66c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrClr


/* DWS-native: function GetGameObjectMyFBAnimationCycleName(): String */

char * __stdcall GetGameObjectMyFBAnimationCycleName(void)

{
  bool bVar1;
  undefined *puVar2;
  char *pcVar3;
  char **in_stack_00000004;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    pcVar3 = (char *)FUN_0086f66c(*(undefined4 *)(puVar2 + 0xd4),in_stack_00000004);
  }
  else {
    pcVar3 = _System_LStrClr(in_stack_00000004);
  }
  return pcVar3;
}


// --- GetGameObjectMyFeedBackPlayed  @0064dbe8  body=42  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyFeedBackPlayed(): Boolean */

bool __stdcall GetGameObjectMyFeedBackPlayed(void)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    if (*(int *)(*(int *)(puVar2 + 0xd4) + 0x28) != 0) {
      return true;
    }
  }
  return false;
}


// --- GetGameObjectMyFloatValueInd  @0064d238  body=60  c=0/5 ---
//   callees: FUN_00864238, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _TGameObject_GetSyncContext


/* DWS-native: function GetGameObjectMyFloatValueInd(index: Integer): Float */

float __stdcall GetGameObjectMyFloatValueInd(int index)

{
  bool bVar1;
  undefined *puVar2;
  undefined4 uVar3;
  float fVar4;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar2);
    uVar3 = _TGameObject_GetSyncContext();
    fVar4 = (float)FUN_00864238(uVar3,index);
  }
  else {
    fVar4 = 0.0;
  }
  return fVar4;
}


// --- GetGameObjectMyFrameAnimationName  @00645bdc  body=52  c=0/5 ---
//   callees: FUN_007c7898, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrClr


/* DWS-native: function GetGameObjectMyFrameAnimationName(): String */

char * __stdcall GetGameObjectMyFrameAnimationName(void)

{
  bool bVar1;
  undefined *puVar2;
  char *pcVar3;
  char **in_stack_00000004;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    pcVar3 = (char *)FUN_007c7898(puVar2,in_stack_00000004);
  }
  else {
    pcVar3 = _System_LStrClr(in_stack_00000004);
  }
  return pcVar3;
}


// --- GetGameObjectMyFromGroupDirectionX  @0064cdcc  body=50  c=0/4 ---
//   callees: FUN_007cc15c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyFromGroupDirectionX(): Float */

float __stdcall GetGameObjectMyFromGroupDirectionX(void)

{
  bool bVar1;
  undefined *puVar2;
  undefined3 extraout_var;
  float fVar3;
  float local_c [3];
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  fVar3 = (float)CONCAT31(extraout_var,bVar1);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_007cc15c(puVar2,local_c);
    fVar3 = local_c[0];
  }
  return fVar3;
}


// --- GetGameObjectMyFromGroupDirectionY  @0064ce00  body=50  c=0/4 ---
//   callees: FUN_007cc15c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyFromGroupDirectionY(): Float */

float __stdcall GetGameObjectMyFromGroupDirectionY(void)

{
  bool bVar1;
  undefined *puVar2;
  undefined3 extraout_var;
  float fVar3;
  undefined1 local_c [4];
  float local_8;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  fVar3 = (float)CONCAT31(extraout_var,bVar1);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_007cc15c(puVar2,local_c);
    fVar3 = local_8;
  }
  return fVar3;
}


// --- GetGameObjectMyFromGroupDirectionZ  @0064ce34  body=50  c=0/4 ---
//   callees: FUN_007cc15c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyFromGroupDirectionZ(): Float */

float __stdcall GetGameObjectMyFromGroupDirectionZ(void)

{
  bool bVar1;
  undefined *puVar2;
  undefined3 extraout_var;
  float fVar3;
  undefined1 local_c [8];
  float local_4;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  fVar3 = (float)CONCAT31(extraout_var,bVar1);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_007cc15c(puVar2,local_c);
    fVar3 = local_4;
  }
  return fVar3;
}


// --- GetGameObjectMyGrHandle  @0064b9f8  body=63  c=0/4 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _GroupStruct_GetHandle


/* DWS-native: function GetGameObjectMyGrHandle(): Integer */

int __stdcall GetGameObjectMyGrHandle(void)

{
  bool bVar1;
  undefined *puVar2;
  int iVar3;
  
  iVar3 = 0;
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    if (*(int *)(puVar2 + 0xac) != 0) {
      puVar2 = GetDMScriptRoot();
      puVar2 = GetCurrentExecutionTarget(puVar2);
      iVar3 = _GroupStruct_GetHandle(*(undefined4 *)(puVar2 + 0xac));
    }
  }
  return iVar3;
}


// --- GetGameObjectMyGroupName  @0064add8  body=52  c=0/5 ---
//   callees: FUN_007c73a8, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrClr


/* DWS-native: function GetGameObjectMyGroupName(): String */

char * __stdcall GetGameObjectMyGroupName(void)

{
  bool bVar1;
  undefined *puVar2;
  char *pcVar3;
  char **in_stack_00000004;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    pcVar3 = (char *)FUN_007c73a8(puVar2,in_stack_00000004);
  }
  else {
    pcVar3 = _System_LStrClr(in_stack_00000004);
  }
  return pcVar3;
}


// --- GetGameObjectMyHandle  @00646170  body=28  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyHandle(): Integer */

int __stdcall GetGameObjectMyHandle(void)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    return (int)puVar2;
  }
  return 0;
}


// --- GetGameObjectMyIndex  @006484fc  body=33  c=0/4 ---
//   callees: FUN_004cb730, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyIndex(): Integer */

int __stdcall GetGameObjectMyIndex(void)

{
  bool bVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar2);
    iVar3 = FUN_004cb730();
    return iVar3;
  }
  return 0;
}


// --- GetGameObjectMyIntValueInd  @0064d1b0  body=67  c=0/6 ---
//   callees: FUN_008642f8, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _TGameObject_GetSyncContext, _TGameObject_IsSyncContextValid


/* DWS-native: function GetGameObjectMyIntValueInd(index: Integer): Integer */

int __stdcall GetGameObjectMyIntValueInd(int index)

{
  bool bVar1;
  char cVar2;
  undefined *puVar3;
  undefined4 uVar4;
  int iVar5;
  
  puVar3 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar3);
  if (bVar1) {
    puVar3 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar3);
    cVar2 = _TGameObject_IsSyncContextValid();
    if (cVar2 != '\0') {
      puVar3 = GetDMScriptRoot();
      GetCurrentExecutionTarget(puVar3);
      uVar4 = _TGameObject_GetSyncContext();
      iVar5 = FUN_008642f8(uVar4,index);
      return iVar5;
    }
  }
  return 0;
}


// --- GetGameObjectMyInterval  @00649d20  body=39  c=0/4 ---
//   callees: FUN_007c76a8, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyInterval(): Integer */

int __stdcall GetGameObjectMyInterval(void)

{
  bool bVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar2);
    iVar3 = FUN_007c76a8();
    return *(int *)(iVar3 + 0xfc);
  }
  return 0;
}


// --- GetGameObjectMyIsEndPointIndex  @0064d944  body=39  c=0/4 ---
//   callees: FUN_007d1824, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyIsEndPointIndex(): Boolean */

bool __stdcall GetGameObjectMyIsEndPointIndex(void)

{
  bool bVar1;
  undefined1 uVar2;
  undefined *puVar3;
  
  puVar3 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar3);
  if (bVar1) {
    puVar3 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget(puVar3);
    uVar2 = FUN_007d1824(*(undefined4 *)(puVar3 + 0xcc));
    return (bool)uVar2;
  }
  return false;
}


// --- GetGameObjectMyIsGreenPointIndex  @0064dc40  body=39  c=0/4 ---
//   callees: FUN_007d1968, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyIsGreenPointIndex(): Boolean */

bool __stdcall GetGameObjectMyIsGreenPointIndex(void)

{
  bool bVar1;
  undefined1 uVar2;
  undefined *puVar3;
  
  puVar3 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar3);
  if (bVar1) {
    puVar3 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget(puVar3);
    uVar2 = FUN_007d1968(*(undefined4 *)(puVar3 + 0xcc));
    return (bool)uVar2;
  }
  return false;
}


// --- GetGameObjectMyIsObservationRotatingEnd  @0064d8f4  body=39  c=0/4 ---
//   callees: FUN_007d2458, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyIsObservationRotatingEnd(): Boolean */

bool __stdcall GetGameObjectMyIsObservationRotatingEnd(void)

{
  bool bVar1;
  undefined1 uVar2;
  undefined *puVar3;
  
  puVar3 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar3);
  if (bVar1) {
    puVar3 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget(puVar3);
    uVar2 = FUN_007d2458(*(undefined4 *)(puVar3 + 0xcc));
    return (bool)uVar2;
  }
  return false;
}


// --- GetGameObjectMyIsStartPointIndex  @0064dc90  body=39  c=0/4 ---
//   callees: FUN_007d1a24, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyIsStartPointIndex(): Boolean */

bool __stdcall GetGameObjectMyIsStartPointIndex(void)

{
  bool bVar1;
  undefined1 uVar2;
  undefined *puVar3;
  
  puVar3 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar3);
  if (bVar1) {
    puVar3 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget(puVar3);
    uVar2 = FUN_007d1a24(*(undefined4 *)(puVar3 + 0xcc));
    return (bool)uVar2;
  }
  return false;
}


// --- GetGameObjectMyIsVolumeClipped  @00652cd8  body=86  c=0/4 ---
//   callees: FUN_007101ec, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyIsVolumeClipped: Boolean */

bool __stdcall GetGameObjectMyIsVolumeClipped(void)

{
  bool bVar1;
  undefined *puVar2;
  undefined *puVar3;
  int iVar4;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    if (puVar2[0xa0] == '\0') {
      return false;
    }
    puVar3 = GetDMScriptRoot();
    iVar4 = FUN_007101ec(*(undefined4 *)(puVar3 + 0x4c));
    bVar1 = *(int *)(*(int *)(*(int *)(iVar4 + 0x34) + 0xb0) + 0x150) <=
            *(int *)(*(int *)(puVar2 + 0x98) + 0x10);
  }
  else {
    bVar1 = false;
  }
  return bVar1;
}


// --- GetGameObjectMyKeyNameInd  @0064d304  body=60  c=0/6 ---
//   callees: FUN_00864484, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrClr, _TGameObject_GetSyncContext


/* DWS-native: function GetGameObjectMyKeyNameInd(index: Integer): String */

char * __stdcall GetGameObjectMyKeyNameInd(int index)

{
  bool bVar1;
  undefined *puVar2;
  undefined4 uVar3;
  char *pcVar4;
  undefined4 in_stack_00000008;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar2);
    uVar3 = _TGameObject_GetSyncContext();
    pcVar4 = (char *)FUN_00864484(uVar3,in_stack_00000008,index);
  }
  else {
    pcVar4 = _System_LStrClr((char **)index);
  }
  return pcVar4;
}


// --- GetGameObjectMyLODActorName  @0064bddc  body=39  c=0/4 ---
//   callees: FUN_007c74c8, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyLODActorName(): String */

char * __stdcall GetGameObjectMyLODActorName(void)

{
  bool bVar1;
  undefined *puVar2;
  undefined3 extraout_var;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  pcVar3 = (char *)CONCAT31(extraout_var,bVar1);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    pcVar3 = (char *)FUN_007c74c8(puVar2,in_stack_00000004);
  }
  return pcVar3;
}


// --- GetGameObjectMyLODActorNameExists  @0064c00c  body=126  c=0/7 ---
//   callees: FUN_00405a04, FUN_0040bd3c, FUN_007c74c8, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrArrayClr


/* DWS-native: function GetGameObjectMyLODActorNameExists(const inputstr: String): Boolean */

bool __stdcall GetGameObjectMyLODActorNameExists(char *inputstr)

{
  undefined4 uVar1;
  bool bVar2;
  undefined *puVar3;
  char **array_ptr;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  char *local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  puStack_18 = &stack0xfffffffc;
  local_8 = 0;
  local_c = 0;
  local_10 = (char *)0x0;
  puStack_1c = &LAB_0064c08a;
  uStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_20;
  puVar3 = GetDMScriptRoot();
  bVar2 = IsCurrentExecutionTargetGameObject(puVar3);
  if (bVar2) {
    puVar3 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget(puVar3);
    FUN_007c74c8(puVar3,&local_c);
    FUN_0040bd3c(local_c,&local_8);
    uVar1 = local_8;
    FUN_0040bd3c(inputstr,&local_10);
    FUN_00405a04(local_10,uVar1);
  }
  *in_FS_OFFSET = uStack_20;
  puStack_18 = &LAB_0064c091;
  array_ptr = &local_10;
  puStack_1c = (undefined1 *)0x64c089;
  _System_LStrArrayClr(array_ptr,3);
  return SUB41(array_ptr,0);
}


// --- GetGameObjectMyMaterialName  @00645ee0  body=77  c=0/6 ---
//   callees: FUN_00568c70, FUN_007c7ca4, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrClr


/* DWS-native: function GetGameObjectMyMaterialName(): String */

char * __stdcall GetGameObjectMyMaterialName(void)

{
  bool bVar1;
  undefined *puVar2;
  int iVar3;
  char *pcVar4;
  char **in_stack_00000004;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    iVar3 = FUN_00568c70(*(undefined4 *)(puVar2 + 0xa4));
    if (iVar3 != 0) {
      puVar2 = GetDMScriptRoot();
      puVar2 = GetCurrentExecutionTarget(puVar2);
      pcVar4 = (char *)FUN_007c7ca4(puVar2,in_stack_00000004);
      return pcVar4;
    }
  }
  pcVar4 = _System_LStrClr(in_stack_00000004);
  return pcVar4;
}


// --- GetGameObjectMyMoveRelativeQuarter  @00652c7c  body=42  c=0/4 ---
//   callees: FUN_007d5d0c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyMoveRelativeQuarter: Integer */

int __stdcall GetGameObjectMyMoveRelativeQuarter(void)

{
  bool bVar1;
  undefined *puVar2;
  uint uVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    uVar3 = FUN_007d5d0c(*(undefined4 *)(puVar2 + 0xcc));
    return uVar3 & 0x7f;
  }
  return 0;
}


// --- GetGameObjectMyOffsetY  @00648bc4  body=46  c=0/4 ---
//   callees: FUN_007ca844, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyOffsetY: Float */

float __stdcall GetGameObjectMyOffsetY(void)

{
  bool bVar1;
  undefined *puVar2;
  float fVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar2);
    fVar3 = (float)FUN_007ca844();
  }
  else {
    fVar3 = 0.0;
  }
  return fVar3;
}


// --- GetGameObjectMyOnStateArrowTargetReached  @0064a808  body=64  c=0/5 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectMyOnStateArrowTargetReached(): String */

char * __stdcall GetGameObjectMyOnStateArrowTargetReached(void)

{
  bool bVar1;
  undefined *puVar2;
  char **in_stack_00000004;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    _System_LStrAsg(in_stack_00000004,*(char **)(*(int *)(puVar2 + 0xcc) + 0xe0));
  }
  else {
    in_stack_00000004 = (char **)_System_LStrClr(in_stack_00000004);
  }
  return (char *)in_stack_00000004;
}


// --- GetGameObjectMyOnStateCollectingPointReached  @0064cc50  body=61  c=0/5 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectMyOnStateCollectingPointReached(): String */

char * __stdcall GetGameObjectMyOnStateCollectingPointReached(void)

{
  bool bVar1;
  undefined *puVar2;
  char **in_stack_00000004;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    _System_LStrAsg(in_stack_00000004,*(char **)(*(int *)(puVar2 + 0xcc) + 0x74));
  }
  else {
    in_stack_00000004 = (char **)_System_LStrClr(in_stack_00000004);
  }
  return (char *)in_stack_00000004;
}


// --- GetGameObjectMyOnStateDirectionReached  @0064a6c4  body=64  c=0/5 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectMyOnStateDirectionReached(): String */

char * __stdcall GetGameObjectMyOnStateDirectionReached(void)

{
  bool bVar1;
  undefined *puVar2;
  char **in_stack_00000004;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    _System_LStrAsg(in_stack_00000004,*(char **)(*(int *)(puVar2 + 0xcc) + 0x98));
  }
  else {
    in_stack_00000004 = (char **)_System_LStrClr(in_stack_00000004);
  }
  return (char *)in_stack_00000004;
}


// --- GetGameObjectMyOnStateDistanceToPoint  @0064a07c  body=61  c=0/5 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectMyOnStateDistanceToPoint(): String */

char * __stdcall GetGameObjectMyOnStateDistanceToPoint(void)

{
  bool bVar1;
  undefined *puVar2;
  char **in_stack_00000004;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    _System_LStrAsg(in_stack_00000004,*(char **)(*(int *)(puVar2 + 0xcc) + 100));
  }
  else {
    in_stack_00000004 = (char **)_System_LStrClr(in_stack_00000004);
  }
  return (char *)in_stack_00000004;
}


// --- GetGameObjectMyOnStateEndCyclesReached  @00649ec0  body=61  c=0/5 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectMyOnStateEndCyclesReached(): String */

char * __stdcall GetGameObjectMyOnStateEndCyclesReached(void)

{
  bool bVar1;
  undefined *puVar2;
  char **in_stack_00000004;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    _System_LStrAsg(in_stack_00000004,*(char **)(*(int *)(puVar2 + 0xd4) + 0x20));
  }
  else {
    in_stack_00000004 = (char **)_System_LStrClr(in_stack_00000004);
  }
  return (char *)in_stack_00000004;
}


// --- GetGameObjectMyOnStateEndFrameReached  @006496f4  body=58  c=0/5 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectMyOnStateEndFrameReached(): String */

char * __stdcall GetGameObjectMyOnStateEndFrameReached(void)

{
  bool bVar1;
  undefined *puVar2;
  char **in_stack_00000004;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    _System_LStrAsg(in_stack_00000004,*(char **)(puVar2 + 300));
  }
  else {
    in_stack_00000004 = (char **)_System_LStrClr(in_stack_00000004);
  }
  return (char *)in_stack_00000004;
}


// --- GetGameObjectMyOnStateEndPointReached  @00649954  body=61  c=0/5 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectMyOnStateEndPointReached(): String */

char * __stdcall GetGameObjectMyOnStateEndPointReached(void)

{
  bool bVar1;
  undefined *puVar2;
  char **in_stack_00000004;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    _System_LStrAsg(in_stack_00000004,*(char **)(*(int *)(puVar2 + 0xcc) + 0x5c));
  }
  else {
    in_stack_00000004 = (char **)_System_LStrClr(in_stack_00000004);
  }
  return (char *)in_stack_00000004;
}


// --- GetGameObjectMyOnStateFBEndCyclesReached  @0064c5c4  body=61  c=0/5 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectMyOnStateFBEndCyclesReached(): String */

char * __stdcall GetGameObjectMyOnStateFBEndCyclesReached(void)

{
  bool bVar1;
  undefined *puVar2;
  char **in_stack_00000004;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    _System_LStrAsg(in_stack_00000004,*(char **)(*(int *)(puVar2 + 0xd4) + 0x34));
  }
  else {
    in_stack_00000004 = (char **)_System_LStrClr(in_stack_00000004);
  }
  return (char *)in_stack_00000004;
}


// --- GetGameObjectMyOnStateFrameChanged  @00649638  body=58  c=0/5 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectMyOnStateFrameChanged(): String */

char * __stdcall GetGameObjectMyOnStateFrameChanged(void)

{
  bool bVar1;
  undefined *puVar2;
  char **in_stack_00000004;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    _System_LStrAsg(in_stack_00000004,*(char **)(puVar2 + 0x128));
  }
  else {
    in_stack_00000004 = (char **)_System_LStrClr(in_stack_00000004);
  }
  return (char *)in_stack_00000004;
}


// --- GetGameObjectMyOnStateObservationTargetReached  @0064ad44  body=51  c=0/4 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrAsg


/* DWS-native: function GetGameObjectMyOnStateObservationTargetReached(): String */

char * __stdcall GetGameObjectMyOnStateObservationTargetReached(void)

{
  bool bVar1;
  undefined *puVar2;
  undefined3 extraout_var;
  char **ppcVar3;
  char **in_stack_00000004;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  ppcVar3 = (char **)CONCAT31(extraout_var,bVar1);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    _System_LStrAsg(in_stack_00000004,*(char **)(*(int *)(puVar2 + 0xcc) + 0x98));
    ppcVar3 = in_stack_00000004;
  }
  return (char *)ppcVar3;
}


// --- GetGameObjectMyOnStatePointChanged  @00649880  body=61  c=0/5 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectMyOnStatePointChanged(): String */

char * __stdcall GetGameObjectMyOnStatePointChanged(void)

{
  bool bVar1;
  undefined *puVar2;
  char **in_stack_00000004;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    _System_LStrAsg(in_stack_00000004,*(char **)(*(int *)(puVar2 + 0xcc) + 0x58));
  }
  else {
    in_stack_00000004 = (char **)_System_LStrClr(in_stack_00000004);
  }
  return (char *)in_stack_00000004;
}


// --- GetGameObjectMyOnStateStartCyclesReached  @00649f94  body=61  c=0/5 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectMyOnStateStartCyclesReached(): String */

char * __stdcall GetGameObjectMyOnStateStartCyclesReached(void)

{
  bool bVar1;
  undefined *puVar2;
  char **in_stack_00000004;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    _System_LStrAsg(in_stack_00000004,*(char **)(*(int *)(puVar2 + 0xd4) + 0x24));
  }
  else {
    in_stack_00000004 = (char **)_System_LStrClr(in_stack_00000004);
  }
  return (char *)in_stack_00000004;
}


// --- GetGameObjectMyOnStateStartFrameReached  @006497b0  body=58  c=0/5 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectMyOnStateStartFrameReached(): String */

char * __stdcall GetGameObjectMyOnStateStartFrameReached(void)

{
  bool bVar1;
  undefined *puVar2;
  char **in_stack_00000004;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    _System_LStrAsg(in_stack_00000004,*(char **)(puVar2 + 0x130));
  }
  else {
    in_stack_00000004 = (char **)_System_LStrClr(in_stack_00000004);
  }
  return (char *)in_stack_00000004;
}


// --- GetGameObjectMyOnStateStartPointReached  @00649a30  body=61  c=0/5 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectMyOnStateStartPointReached(): String */

char * __stdcall GetGameObjectMyOnStateStartPointReached(void)

{
  bool bVar1;
  undefined *puVar2;
  char **in_stack_00000004;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    _System_LStrAsg(in_stack_00000004,*(char **)(*(int *)(puVar2 + 0xcc) + 0x60));
  }
  else {
    in_stack_00000004 = (char **)_System_LStrClr(in_stack_00000004);
  }
  return (char *)in_stack_00000004;
}


// --- GetGameObjectMyPicked  @0064b028  body=34  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyPicked(): Boolean */

bool __stdcall GetGameObjectMyPicked(void)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    return (bool)puVar2[0x150];
  }
  return false;
}


// --- GetGameObjectMyPitchAngle  @006473f4  body=46  c=0/4 ---
//   callees: FUN_004cb5e4, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyPitchAngle(): Float */

float __stdcall GetGameObjectMyPitchAngle(void)

{
  bool bVar1;
  undefined *puVar2;
  float fVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar2);
    fVar3 = (float)FUN_004cb5e4();
  }
  else {
    fVar3 = 0.0;
  }
  return fVar3;
}


// --- GetGameObjectMyPlayableObject  @0064acc4  body=33  c=0/4 ---
//   callees: FUN_007c7eac, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyPlayableObject(): Boolean */

bool __stdcall GetGameObjectMyPlayableObject(void)

{
  bool bVar1;
  undefined1 uVar2;
  undefined *puVar3;
  
  puVar3 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar3);
  if (bVar1) {
    puVar3 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar3);
    uVar2 = FUN_007c7eac();
    return (bool)uVar2;
  }
  return false;
}


// --- GetGameObjectMyPlayerName  @00646108  body=52  c=0/5 ---
//   callees: FUN_007c7e58, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrClr


/* DWS-native: function GetGameObjectMyPlayerName(): String */

char * __stdcall GetGameObjectMyPlayerName(void)

{
  bool bVar1;
  undefined *puVar2;
  char *pcVar3;
  char **in_stack_00000004;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    pcVar3 = (char *)FUN_007c7e58(puVar2,in_stack_00000004);
  }
  else {
    pcVar3 = _System_LStrClr(in_stack_00000004);
  }
  return pcVar3;
}


// --- GetGameObjectMyPositionInWater  @0064dd28  body=33  c=0/4 ---
//   callees: FUN_007ce60c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyPositionInWater(): Boolean */

bool __stdcall GetGameObjectMyPositionInWater(void)

{
  bool bVar1;
  undefined1 uVar2;
  undefined *puVar3;
  
  puVar3 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar3);
  if (bVar1) {
    puVar3 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar3);
    uVar2 = FUN_007ce60c();
    return (bool)uVar2;
  }
  return false;
}


// --- GetGameObjectMyPositionX  @00646a2c  body=46  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyPositionX(): Float */

float __stdcall GetGameObjectMyPositionX(void)

{
  bool bVar1;
  undefined *puVar2;
  float fVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    fVar3 = *(float *)(*(int *)(puVar2 + 0x44) + 0x1c);
  }
  else {
    fVar3 = 0.0;
  }
  return fVar3;
}


// --- GetGameObjectMyPositionY  @00646a5c  body=46  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyPositionY(): Float */

float __stdcall GetGameObjectMyPositionY(void)

{
  bool bVar1;
  undefined *puVar2;
  float fVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    fVar3 = *(float *)(*(int *)(puVar2 + 0x44) + 0x20);
  }
  else {
    fVar3 = 0.0;
  }
  return fVar3;
}


// --- GetGameObjectMyPositionZ  @00646a8c  body=46  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyPositionZ(): Float */

float __stdcall GetGameObjectMyPositionZ(void)

{
  bool bVar1;
  undefined *puVar2;
  float fVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    fVar3 = *(float *)(*(int *)(puVar2 + 0x44) + 0x24);
  }
  else {
    fVar3 = 0.0;
  }
  return fVar3;
}


// --- GetGameObjectMyPrevStatesTag  @0064f068  body=34  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyPrevStatesTag: Integer */

int __stdcall GetGameObjectMyPrevStatesTag(void)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    return *(int *)(puVar2 + 0x18c);
  }
  return 0;
}


// --- GetGameObjectMyRayCastNormalizeFrameChanged  @00650ab0  body=39  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyRayCastNormalizeFrameChanged: Boolean */

bool __stdcall GetGameObjectMyRayCastNormalizeFrameChanged(void)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    return *(short *)(puVar2 + 0x112) != 0;
  }
  return false;
}


// --- GetGameObjectMyRelativeAngleByHandle  @0064c1f4  body=68  c=0/5 ---
//   callees: FUN_007cc6b8, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectMyRelativeAngleByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectMyRelativeAngleByHandle(int gohandle)

{
  bool bVar1;
  undefined *puVar2;
  undefined3 extraout_var;
  TGameObject *pTVar3;
  float fVar4;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  fVar4 = (float)CONCAT31(extraout_var,bVar1);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    pTVar3 = ValidateGameObjectHandle(puVar2,gohandle);
    fVar4 = 0.0;
    if (pTVar3 != (TGameObject *)0x0) {
      puVar2 = GetDMScriptRoot();
      puVar2 = GetCurrentExecutionTarget(puVar2);
      fVar4 = (float)FUN_007cc6b8(puVar2,pTVar3);
    }
  }
  return fVar4;
}


// --- GetGameObjectMyRelativePositionByHandle  @0064c170  body=67  c=0/6 ---
//   callees: FUN_007cc638, FUN_00847164, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectMyRelativePositionByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectMyRelativePositionByHandle(int gohandle)

{
  bool bVar1;
  undefined *puVar2;
  undefined3 extraout_var;
  TGameObject *pTVar3;
  undefined4 uVar4;
  char *pcVar5;
  int in_stack_00000008;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  pcVar5 = (char *)CONCAT31(extraout_var,bVar1);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    pTVar3 = ValidateGameObjectHandle(puVar2,in_stack_00000008);
    pcVar5 = (char *)0x0;
    if (pTVar3 != (TGameObject *)0x0) {
      puVar2 = GetDMScriptRoot();
      puVar2 = GetCurrentExecutionTarget(puVar2);
      uVar4 = FUN_007cc638(puVar2,pTVar3);
      pcVar5 = (char *)FUN_00847164(uVar4,gohandle);
    }
  }
  return pcVar5;
}


// --- GetGameObjectMyRelativeQuarterByHandle  @0064c45c  body=71  c=0/6 ---
//   callees: FUN_007cc714, FUN_00847184, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectMyRelativeQuarterByHandle(targetgohandle: Integer): String */

char * __stdcall GetGameObjectMyRelativeQuarterByHandle(int targetgohandle)

{
  bool bVar1;
  undefined *puVar2;
  undefined3 extraout_var;
  TGameObject *pTVar3;
  undefined4 uVar4;
  TGameObject *pTVar5;
  int in_stack_00000008;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  pTVar3 = (TGameObject *)CONCAT31(extraout_var,bVar1);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    pTVar3 = ValidateGameObjectHandle(puVar2,in_stack_00000008);
    pTVar5 = pTVar3;
  }
  else {
    pTVar5 = (TGameObject *)0x0;
  }
  if (pTVar5 != (TGameObject *)0x0) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    uVar4 = FUN_007cc714(puVar2,pTVar5);
    pTVar3 = (TGameObject *)FUN_00847184(uVar4,targetgohandle);
  }
  return (char *)pTVar3;
}


// --- GetGameObjectMyRelativeQuarterExtByHandle  @0064c910  body=74  c=0/6 ---
//   callees: FUN_007cc808, FUN_00847184, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectMyRelativeQuarterExtByHandle(targetgohandle: Integer; fov:
   Float): String */

char * __stdcall GetGameObjectMyRelativeQuarterExtByHandle(int targetgohandle,float fov)

{
  bool bVar1;
  undefined *puVar2;
  undefined3 extraout_var;
  TGameObject *pTVar3;
  undefined4 uVar4;
  undefined4 extraout_ECX;
  TGameObject *pTVar5;
  undefined4 in_stack_0000000c;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  pTVar3 = (TGameObject *)CONCAT31(extraout_var,bVar1);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    pTVar3 = ValidateGameObjectHandle(puVar2,(int)fov);
    pTVar5 = pTVar3;
  }
  else {
    pTVar5 = (TGameObject *)0x0;
  }
  if (pTVar5 != (TGameObject *)0x0) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    uVar4 = FUN_007cc808(puVar2,pTVar5,extraout_ECX,in_stack_0000000c);
    pTVar3 = (TGameObject *)FUN_00847184(uVar4,targetgohandle);
  }
  return (char *)pTVar3;
}


// --- GetGameObjectMyRelativeQuarterIntByHandle  @0064c4a4  body=72  c=0/5 ---
//   callees: FUN_007cc714, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectMyRelativeQuarterIntByHandle(targetgohandle: Integer): Integer
    */

int __stdcall GetGameObjectMyRelativeQuarterIntByHandle(int targetgohandle)

{
  bool bVar1;
  undefined *puVar2;
  TGameObject *pTVar3;
  uint uVar4;
  uint unaff_ESI;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    pTVar3 = ValidateGameObjectHandle(puVar2,targetgohandle);
  }
  else {
    pTVar3 = (TGameObject *)0x0;
  }
  if (pTVar3 != (TGameObject *)0x0) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    uVar4 = FUN_007cc714(puVar2,pTVar3);
    unaff_ESI = uVar4 & 0x7f;
  }
  return unaff_ESI;
}


// --- GetGameObjectMyRelativeQuarterIntExtByHandle  @0064c95c  body=75  c=0/5 ---
//   callees: FUN_007cc808, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectMyRelativeQuarterIntExtByHandle(targetgohandle: Integer; fov:
   Float): Integer */

int __stdcall GetGameObjectMyRelativeQuarterIntExtByHandle(int targetgohandle,float fov)

{
  bool bVar1;
  undefined *puVar2;
  TGameObject *pTVar3;
  uint uVar4;
  undefined4 extraout_ECX;
  uint unaff_ESI;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    pTVar3 = ValidateGameObjectHandle(puVar2,targetgohandle);
  }
  else {
    pTVar3 = (TGameObject *)0x0;
  }
  if (pTVar3 != (TGameObject *)0x0) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    uVar4 = FUN_007cc808(puVar2,pTVar3,extraout_ECX,fov);
    unaff_ESI = uVar4 & 0x7f;
  }
  return unaff_ESI;
}


// --- GetGameObjectMyRollAngle  @0064749c  body=46  c=0/4 ---
//   callees: FUN_004cb604, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyRollAngle(): Float */

float __stdcall GetGameObjectMyRollAngle(void)

{
  bool bVar1;
  undefined *puVar2;
  float fVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar2);
    fVar3 = (float)FUN_004cb604();
  }
  else {
    fVar3 = 0.0;
  }
  return fVar3;
}


// --- GetGameObjectMyRotatingTargetCoords  @00649528  body=93  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GetGameObjectMyRotatingTargetCoords(var x: Float;var y: Float;var  z:
   Float) */

void __stdcall GetGameObjectMyRotatingTargetCoords(float *x,float *y,float z)

{
  int iVar1;
  float fVar2;
  undefined4 uVar3;
  bool bVar4;
  undefined *puVar5;
  
  puVar5 = GetDMScriptRoot();
  bVar4 = IsCurrentExecutionTargetGameObject(puVar5);
  if (bVar4) {
    puVar5 = GetDMScriptRoot();
    puVar5 = GetCurrentExecutionTarget(puVar5);
    iVar1 = *(int *)(puVar5 + 0xcc);
    fVar2 = *(float *)(iVar1 + 0x90);
    uVar3 = *(undefined4 *)(iVar1 + 0x94);
    *x = *(float *)(iVar1 + 0x8c);
    *y = fVar2;
    *(undefined4 *)z = uVar3;
  }
  return;
}


// --- GetGameObjectMyRotatingTargetVector  @006493ec  body=74  c=0/4 ---
//   callees: FUN_007d2404, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GetGameObjectMyRotatingTargetVector(var x: Float; var y: Float; var z:
   Float) */

void __stdcall GetGameObjectMyRotatingTargetVector(float *x,float *y,float *z)

{
  bool bVar1;
  undefined *puVar2;
  float local_10;
  float local_c;
  float local_8;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_007d2404(*(undefined4 *)(puVar2 + 0xcc),&local_10);
    *x = local_10;
    *y = local_c;
    *z = local_8;
  }
  return;
}


// --- GetGameObjectMyScaleX  @006475ec  body=48  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyScaleX(): Float */

float __stdcall GetGameObjectMyScaleX(void)

{
  bool bVar1;
  undefined *puVar2;
  undefined3 extraout_var;
  float fVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  fVar3 = (float)CONCAT31(extraout_var,bVar1);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    fVar3 = *(float *)(*(int *)(puVar2 + 0x50) + 0x1c);
  }
  return fVar3;
}


// --- GetGameObjectMyScaleY  @0064764c  body=48  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyScaleY(): Float */

float __stdcall GetGameObjectMyScaleY(void)

{
  bool bVar1;
  undefined *puVar2;
  undefined3 extraout_var;
  float fVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  fVar3 = (float)CONCAT31(extraout_var,bVar1);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    fVar3 = *(float *)(*(int *)(puVar2 + 0x50) + 0x20);
  }
  return fVar3;
}


// --- GetGameObjectMyScaleZ  @006476ac  body=48  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyScaleZ(): Float */

float __stdcall GetGameObjectMyScaleZ(void)

{
  bool bVar1;
  undefined *puVar2;
  undefined3 extraout_var;
  float fVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  fVar3 = (float)CONCAT31(extraout_var,bVar1);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    fVar3 = *(float *)(*(int *)(puVar2 + 0x50) + 0x24);
  }
  return fVar3;
}


// --- GetGameObjectMySqrDistanceTo  @0064c698  body=108  c=0/6 ---
//   callees: FUN_004ca5ac, FUN_0078f998, GetCurrentExecutionTarget, GetDMScriptRoot, GetPlayersCollection, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMySqrDistanceTo(const toplayername: String; const tocustomname:
   String): Float */

float __stdcall GetGameObjectMySqrDistanceTo(char *toplayername,char *tocustomname)

{
  bool bVar1;
  undefined *puVar2;
  int iVar3;
  float fVar4;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetPlayersCollection(puVar2);
    if (puVar2 == (undefined *)0x0) {
      iVar3 = 0;
    }
    else {
      puVar2 = GetDMScriptRoot();
      puVar2 = GetPlayersCollection(puVar2);
      iVar3 = FUN_0078f998(puVar2,toplayername,tocustomname);
    }
    if (iVar3 == 0) {
      fVar4 = 0.0;
    }
    else {
      puVar2 = GetDMScriptRoot();
      puVar2 = GetCurrentExecutionTarget(puVar2);
      fVar4 = (float)FUN_004ca5ac(puVar2,iVar3);
    }
  }
  else {
    fVar4 = 0.0;
  }
  return fVar4;
}


// --- GetGameObjectMySqrDistanceToByHandle  @0064c754  body=82  c=0/5 ---
//   callees: FUN_004ca5ac, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectMySqrDistanceToByHandle(togohandle: Integer): Float */

float __stdcall GetGameObjectMySqrDistanceToByHandle(int togohandle)

{
  bool bVar1;
  undefined *puVar2;
  TGameObject *pTVar3;
  float fVar4;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    pTVar3 = ValidateGameObjectHandle(puVar2,togohandle);
    if (pTVar3 == (TGameObject *)0x0) {
      fVar4 = 0.0;
    }
    else {
      puVar2 = GetDMScriptRoot();
      puVar2 = GetCurrentExecutionTarget(puVar2);
      fVar4 = (float)FUN_004ca5ac(puVar2,pTVar3);
    }
  }
  else {
    fVar4 = 0.0;
  }
  return fVar4;
}


// --- GetGameObjectMyStateCollisionObject  @0064d640  body=34  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyStateCollisionObject(): Integer */

int __stdcall GetGameObjectMyStateCollisionObject(void)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    return *(int *)(puVar2 + 0xb4);
  }
  return 0;
}


// --- GetGameObjectMyStateMachineActive  @0064618c  body=33  c=0/4 ---
//   callees: FUN_007c3328, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyStateMachineActive(): Boolean */

bool __stdcall GetGameObjectMyStateMachineActive(void)

{
  bool bVar1;
  undefined1 uVar2;
  undefined *puVar3;
  
  puVar3 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar3);
  if (bVar1) {
    puVar3 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar3);
    uVar2 = FUN_007c3328();
    return (bool)uVar2;
  }
  return false;
}


// --- GetGameObjectMyStateMachineInterval  @00647fdc  body=33  c=0/4 ---
//   callees: FUN_007c3384, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyStateMachineInterval(): Integer */

int __stdcall GetGameObjectMyStateMachineInterval(void)

{
  bool bVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar2);
    iVar3 = FUN_007c3384();
    return iVar3;
  }
  return 0;
}


// --- GetGameObjectMyStateName  @0064806c  body=52  c=0/5 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrClr, _TGameObject_GetStateName


/* DWS-native: function GetGameObjectMyStateName(): String */

char * __stdcall GetGameObjectMyStateName(void)

{
  bool bVar1;
  undefined *puVar2;
  char *pcVar3;
  char **in_stack_00000004;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    pcVar3 = (char *)_TGameObject_GetStateName(puVar2,in_stack_00000004);
  }
  else {
    pcVar3 = _System_LStrClr(in_stack_00000004);
  }
  return pcVar3;
}


// --- GetGameObjectMyStateTargetPositionX  @00647ed0  body=46  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyStateTargetPositionX(): Float */

float __stdcall GetGameObjectMyStateTargetPositionX(void)

{
  bool bVar1;
  undefined *puVar2;
  float fVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    fVar3 = *(float *)(puVar2 + 0xb8);
  }
  else {
    fVar3 = 0.0;
  }
  return fVar3;
}


// --- GetGameObjectMyStateTargetPositionY  @00647f00  body=46  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyStateTargetPositionY(): Float */

float __stdcall GetGameObjectMyStateTargetPositionY(void)

{
  bool bVar1;
  undefined *puVar2;
  float fVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    fVar3 = *(float *)(puVar2 + 0xbc);
  }
  else {
    fVar3 = 0.0;
  }
  return fVar3;
}


// --- GetGameObjectMyStateTargetPositionZ  @00647f30  body=46  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyStateTargetPositionZ(): Float */

float __stdcall GetGameObjectMyStateTargetPositionZ(void)

{
  bool bVar1;
  undefined *puVar2;
  float fVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    fVar3 = *(float *)(puVar2 + 0xc0);
  }
  else {
    fVar3 = 0.0;
  }
  return fVar3;
}


// --- GetGameObjectMyStatesTag  @0064f020  body=34  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyStatesTag: Integer */

int __stdcall GetGameObjectMyStatesTag(void)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    return *(int *)(puVar2 + 0x188);
  }
  return 0;
}


// --- GetGameObjectMyStatesTagForceUpdate  @0064f0b0  body=38  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyStatesTagForceUpdate: Boolean */

bool __stdcall GetGameObjectMyStatesTagForceUpdate(void)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    return (puVar2[400] & 8) != 0;
  }
  return false;
}


// --- GetGameObjectMyTargetObjectCustomName  @0064a938  body=104  c=0/6 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_IsClass, _System_LStrClr, _TGameObject_GetCustomName


/* DWS-native: function GetGameObjectMyTargetObjectCustomName(): String */

char * __stdcall GetGameObjectMyTargetObjectCustomName(void)

{
  bool bVar1;
  undefined *puVar2;
  char *pcVar3;
  char **in_stack_00000004;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    bVar1 = _System_IsClass(*(undefined **)(*(int *)(puVar2 + 0xcc) + 0x78),
                            (undefined *)&PTR_FUN_007c31ac);
    if (bVar1) {
      puVar2 = GetDMScriptRoot();
      puVar2 = GetCurrentExecutionTarget(puVar2);
      pcVar3 = (char *)_TGameObject_GetCustomName
                                 (*(undefined4 *)(*(int *)(puVar2 + 0xcc) + 0x78),in_stack_00000004)
      ;
    }
    else {
      pcVar3 = _System_LStrClr(in_stack_00000004);
    }
  }
  else {
    pcVar3 = _System_LStrClr(in_stack_00000004);
  }
  return pcVar3;
}


// --- GetGameObjectMyTargetObjectPlayerName  @0064a8d0  body=104  c=0/6 ---
//   callees: FUN_007c7e58, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_IsClass, _System_LStrClr


/* DWS-native: function GetGameObjectMyTargetObjectPlayerName(): String */

char * __stdcall GetGameObjectMyTargetObjectPlayerName(void)

{
  bool bVar1;
  undefined *puVar2;
  char *pcVar3;
  char **in_stack_00000004;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    bVar1 = _System_IsClass(*(undefined **)(*(int *)(puVar2 + 0xcc) + 0x78),
                            (undefined *)&PTR_FUN_007c31ac);
    if (bVar1) {
      puVar2 = GetDMScriptRoot();
      puVar2 = GetCurrentExecutionTarget(puVar2);
      pcVar3 = (char *)FUN_007c7e58(*(undefined4 *)(*(int *)(puVar2 + 0xcc) + 0x78),
                                    in_stack_00000004);
    }
    else {
      pcVar3 = _System_LStrClr(in_stack_00000004);
    }
  }
  else {
    pcVar3 = _System_LStrClr(in_stack_00000004);
  }
  return pcVar3;
}


// --- GetGameObjectMyTileInPosition  @0064ed98  body=44  c=0/4 ---
//   callees: FUN_007ce6a4, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyTileInPosition(): Integer */

int __stdcall GetGameObjectMyTileInPosition(void)

{
  bool bVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar2);
    iVar3 = FUN_007ce6a4();
    if (iVar3 == 0) {
      return 0;
    }
    iVar3 = *(int *)(iVar3 + 8);
  }
  else {
    iVar3 = 0;
  }
  return iVar3;
}


// --- GetGameObjectMyTrackPointAnimationNameMove  @0064640c  body=61  c=0/5 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectMyTrackPointAnimationNameMove(): String */

char * __stdcall GetGameObjectMyTrackPointAnimationNameMove(void)

{
  bool bVar1;
  undefined *puVar2;
  char **in_stack_00000004;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    _System_LStrAsg(in_stack_00000004,*(char **)(*(int *)(puVar2 + 0xcc) + 0x4c));
  }
  else {
    in_stack_00000004 = (char **)_System_LStrClr(in_stack_00000004);
  }
  return (char *)in_stack_00000004;
}


// --- GetGameObjectMyTrackPointAnimationNameStand  @00646514  body=61  c=0/5 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectMyTrackPointAnimationNameStand(): String */

char * __stdcall GetGameObjectMyTrackPointAnimationNameStand(void)

{
  bool bVar1;
  undefined *puVar2;
  char **in_stack_00000004;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    _System_LStrAsg(in_stack_00000004,*(char **)(*(int *)(puVar2 + 0xcc) + 0x50));
  }
  else {
    in_stack_00000004 = (char **)_System_LStrClr(in_stack_00000004);
  }
  return (char *)in_stack_00000004;
}


// --- GetGameObjectMyTrackPointAutoChangeDirection  @0064db88  body=41  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyTrackPointAutoChangeDirection(): Boolean */

bool __stdcall GetGameObjectMyTrackPointAutoChangeDirection(void)

{
  bool bVar1;
  undefined *puVar2;
  undefined1 unaff_BL;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    unaff_BL = *(undefined1 *)(*(int *)(puVar2 + 0xcc) + 0xdc);
  }
  return (bool)unaff_BL;
}


// --- GetGameObjectMyTrackPointCoordsByIndex  @0064da78  body=126  c=0/5 ---
//   callees: FUN_007d1e20, FUN_007d5a2c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GetGameObjectMyTrackPointCoordsByIndex(index: Integer; var x: Float; var y:
   Float; var z: Float) */

void __stdcall GetGameObjectMyTrackPointCoordsByIndex(int index,float *x,float *y,float *z)

{
  float fVar1;
  float fVar2;
  bool bVar3;
  undefined *puVar4;
  int iVar5;
  
  puVar4 = GetDMScriptRoot();
  bVar3 = IsCurrentExecutionTargetGameObject(puVar4);
  if ((bVar3) && (-1 < index)) {
    puVar4 = GetDMScriptRoot();
    puVar4 = GetCurrentExecutionTarget(puVar4);
    iVar5 = FUN_007d1e20(*(undefined4 *)(puVar4 + 0xcc));
    if (index < iVar5) {
      puVar4 = GetDMScriptRoot();
      puVar4 = GetCurrentExecutionTarget(puVar4);
      iVar5 = FUN_007d5a2c(*(undefined4 *)(puVar4 + 0xcc),index);
      fVar1 = *(float *)(iVar5 + 8);
      fVar2 = *(float *)(iVar5 + 0xc);
      *x = *(float *)(iVar5 + 4);
      *y = fVar1;
      *z = fVar2;
    }
  }
  return;
}


// --- GetGameObjectMyTrackPointCount  @0064be2c  body=39  c=0/4 ---
//   callees: FUN_007d1e20, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyTrackPointCount(): Integer */

int __stdcall GetGameObjectMyTrackPointCount(void)

{
  bool bVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    iVar3 = FUN_007d1e20(*(undefined4 *)(puVar2 + 0xcc));
    return iVar3;
  }
  return 0;
}


// --- GetGameObjectMyTrackPointCurrentPointIndex  @00646364  body=37  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyTrackPointCurrentPointIndex(): Integer */

int __stdcall GetGameObjectMyTrackPointCurrentPointIndex(void)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    return *(int *)(*(int *)(puVar2 + 0xcc) + 0x44);
  }
  return 0;
}


// --- GetGameObjectMyTrackPointEndPointIndex  @006466e0  body=39  c=0/4 ---
//   callees: FUN_007d1e2c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyTrackPointEndPointIndex(): Integer */

int __stdcall GetGameObjectMyTrackPointEndPointIndex(void)

{
  bool bVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    iVar3 = FUN_007d1e2c(*(undefined4 *)(puVar2 + 0xcc));
    return iVar3;
  }
  return 0;
}


// --- GetGameObjectMyTrackPointMoveStep  @00647838  body=49  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyTrackPointMoveStep(): Float */

float __stdcall GetGameObjectMyTrackPointMoveStep(void)

{
  bool bVar1;
  undefined *puVar2;
  float fVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    fVar3 = *(float *)(*(int *)(puVar2 + 0xcc) + 0x30);
  }
  else {
    fVar3 = 0.0;
  }
  return fVar3;
}


// --- GetGameObjectMyTrackPointMoveStepInterval  @00647768  body=37  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyTrackPointMoveStepInterval(): Integer */

int __stdcall GetGameObjectMyTrackPointMoveStepInterval(void)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    return *(int *)(*(int *)(puVar2 + 0xcc) + 0x2c);
  }
  return 0;
}


// --- GetGameObjectMyTrackPointMovementMode  @0064621c  body=65  c=0/5 ---
//   callees: FUN_007d1cf8, FUN_0084707c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyTrackPointMovementMode(): String */

char * __stdcall GetGameObjectMyTrackPointMovementMode(void)

{
  bool bVar1;
  undefined *puVar2;
  undefined4 uVar3;
  char *pcVar4;
  undefined4 in_stack_00000004;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    uVar3 = FUN_007d1cf8(*(undefined4 *)(puVar2 + 0xcc));
    pcVar4 = (char *)FUN_0084707c(uVar3,in_stack_00000004);
  }
  else {
    pcVar4 = (char *)FUN_0084707c(0,in_stack_00000004);
  }
  return pcVar4;
}


// --- GetGameObjectMyTrackPointMovementModeInt  @006462a0  body=42  c=0/4 ---
//   callees: FUN_007d1cf8, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyTrackPointMovementModeInt(): Integer */

int __stdcall GetGameObjectMyTrackPointMovementModeInt(void)

{
  bool bVar1;
  undefined *puVar2;
  uint uVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    uVar3 = FUN_007d1cf8(*(undefined4 *)(puVar2 + 0xcc));
    return uVar3 & 0x7f;
  }
  return 0;
}


// --- GetGameObjectMyTrackPointSkipEpsilon  @00657454  body=52  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyTrackPointSkipEpsilon: Float */

float __stdcall GetGameObjectMyTrackPointSkipEpsilon(void)

{
  bool bVar1;
  undefined *puVar2;
  float fVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    fVar3 = *(float *)(*(int *)(puVar2 + 0xcc) + 0x170);
  }
  else {
    fVar3 = 0.0;
  }
  return fVar3;
}


// --- GetGameObjectMyTrackPointSkipFactor  @00657394  body=52  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyTrackPointSkipFactor: Float */

float __stdcall GetGameObjectMyTrackPointSkipFactor(void)

{
  bool bVar1;
  undefined *puVar2;
  float fVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    fVar3 = *(float *)(*(int *)(puVar2 + 0xcc) + 0x16c);
  }
  else {
    fVar3 = 0.0;
  }
  return fVar3;
}


// --- GetGameObjectMyTrackPointSkipPoints  @006572ec  body=40  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyTrackPointSkipPoints: Boolean */

bool __stdcall GetGameObjectMyTrackPointSkipPoints(void)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    return (bool)*(undefined1 *)(*(int *)(puVar2 + 0xcc) + 0x168);
  }
  return false;
}


// --- GetGameObjectMyTrackPointSkipQuadTree  @00657514  body=40  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyTrackPointSkipQuadTree: Integer */

int __stdcall GetGameObjectMyTrackPointSkipQuadTree(void)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    return *(int *)(*(int *)(puVar2 + 0xcc) + 0x174);
  }
  return 0;
}


// --- GetGameObjectMyTrackPointStartPointIndex  @00646690  body=39  c=0/4 ---
//   callees: FUN_007d1e28, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyTrackPointStartPointIndex(): Integer */

int __stdcall GetGameObjectMyTrackPointStartPointIndex(void)

{
  bool bVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    iVar3 = FUN_007d1e28(*(undefined4 *)(puVar2 + 0xcc));
    return iVar3;
  }
  return 0;
}


// --- GetGameObjectMyTrackPointTurnStep  @00647994  body=49  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyTrackPointTurnStep(): Float */

float __stdcall GetGameObjectMyTrackPointTurnStep(void)

{
  bool bVar1;
  undefined *puVar2;
  float fVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    fVar3 = *(float *)(*(int *)(puVar2 + 0xcc) + 0x38);
  }
  else {
    fVar3 = 0.0;
  }
  return fVar3;
}


// --- GetGameObjectMyTrackPointTurnStepInterval  @006478f4  body=37  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyTrackPointTurnStepInterval(): Integer */

int __stdcall GetGameObjectMyTrackPointTurnStepInterval(void)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    return *(int *)(*(int *)(puVar2 + 0xcc) + 0x34);
  }
  return 0;
}


// --- GetGameObjectMyTrackPointUseAnimationCycles  @00646590  body=41  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyTrackPointUseAnimationCycles(): Boolean */

bool __stdcall GetGameObjectMyTrackPointUseAnimationCycles(void)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    return (*(byte *)(*(int *)(puVar2 + 0xcc) + 0x49) & 1) != 0;
  }
  return false;
}


// --- GetGameObjectMyTransformedVirtualDirectionX  @00649c84  body=50  c=0/4 ---
//   callees: FUN_007cc45c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyTransformedVirtualDirectionX(): Float */

float __stdcall GetGameObjectMyTransformedVirtualDirectionX(void)

{
  bool bVar1;
  undefined *puVar2;
  undefined3 extraout_var;
  float fVar3;
  float local_c [3];
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  fVar3 = (float)CONCAT31(extraout_var,bVar1);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_007cc45c(puVar2,local_c);
    fVar3 = local_c[0];
  }
  return fVar3;
}


// --- GetGameObjectMyTransformedVirtualDirectionY  @00649cb8  body=50  c=0/4 ---
//   callees: FUN_007cc45c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyTransformedVirtualDirectionY(): Float */

float __stdcall GetGameObjectMyTransformedVirtualDirectionY(void)

{
  bool bVar1;
  undefined *puVar2;
  undefined3 extraout_var;
  float fVar3;
  undefined1 local_c [4];
  float local_8;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  fVar3 = (float)CONCAT31(extraout_var,bVar1);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_007cc45c(puVar2,local_c);
    fVar3 = local_8;
  }
  return fVar3;
}


// --- GetGameObjectMyTransformedVirtualDirectionZ  @00649cec  body=50  c=0/4 ---
//   callees: FUN_007cc45c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyTransformedVirtualDirectionZ(): Float */

float __stdcall GetGameObjectMyTransformedVirtualDirectionZ(void)

{
  bool bVar1;
  undefined *puVar2;
  undefined3 extraout_var;
  float fVar3;
  undefined1 local_c [8];
  float local_4;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  fVar3 = (float)CONCAT31(extraout_var,bVar1);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_007cc45c(puVar2,local_c);
    fVar3 = local_4;
  }
  return fVar3;
}


// --- GetGameObjectMyTurnAngle  @00647544  body=46  c=0/4 ---
//   callees: FUN_004cb5f4, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyTurnAngle(): Float */

float __stdcall GetGameObjectMyTurnAngle(void)

{
  bool bVar1;
  undefined *puVar2;
  float fVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar2);
    fVar3 = (float)FUN_004cb5f4();
  }
  else {
    fVar3 = 0.0;
  }
  return fVar3;
}


// --- GetGameObjectMyUncollidedStateName  @0064d420  body=52  c=0/5 ---
//   callees: FUN_007ce4b0, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrClr


/* DWS-native: function GetGameObjectMyUncollidedStateName(): String */

char * __stdcall GetGameObjectMyUncollidedStateName(void)

{
  bool bVar1;
  undefined *puVar2;
  char *pcVar3;
  char **in_stack_00000004;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    pcVar3 = (char *)FUN_007ce4b0(puVar2,in_stack_00000004);
  }
  else {
    pcVar3 = _System_LStrClr(in_stack_00000004);
  }
  return pcVar3;
}


// --- GetGameObjectMyValueInd  @0064d174  body=60  c=0/6 ---
//   callees: FUN_00864210, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrClr, _TGameObject_GetSyncContext


/* DWS-native: function GetGameObjectMyValueInd(index: Integer): String */

char * __stdcall GetGameObjectMyValueInd(int index)

{
  bool bVar1;
  undefined *puVar2;
  undefined4 uVar3;
  char *pcVar4;
  undefined4 in_stack_00000008;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar2);
    uVar3 = _TGameObject_GetSyncContext();
    pcVar4 = (char *)FUN_00864210(uVar3,in_stack_00000008,index);
  }
  else {
    pcVar4 = _System_LStrClr((char **)index);
  }
  return pcVar4;
}


// --- GetGameObjectMyValueIndExisted  @00653028  body=48  c=0/5 ---
//   callees: FUN_00864524, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _TGameObject_GetSyncContext


/* DWS-native: function GetGameObjectMyValueIndExisted(const index: Integer): Boolean */

bool __stdcall GetGameObjectMyValueIndExisted(int index)

{
  bool bVar1;
  undefined1 uVar2;
  undefined *puVar3;
  undefined4 uVar4;
  
  puVar3 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar3);
  if (bVar1) {
    puVar3 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar3);
    uVar4 = _TGameObject_GetSyncContext();
    uVar2 = FUN_00864524(uVar4,index);
  }
  else {
    uVar2 = 0;
  }
  return (bool)uVar2;
}


// --- GetGameObjectMyVarsCount  @0064d59c  body=38  c=0/5 ---
//   callees: FUN_008644ac, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _TGameObject_GetSyncContext


/* DWS-native: function GetGameObjectMyVarsCount(): Integer */

int __stdcall GetGameObjectMyVarsCount(void)

{
  bool bVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar2);
    _TGameObject_GetSyncContext();
    iVar3 = FUN_008644ac();
    return iVar3;
  }
  return 0;
}


// --- GetGameObjectMyVirtualUpX  @00647c80  body=46  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyVirtualUpX(): Float */

float __stdcall GetGameObjectMyVirtualUpX(void)

{
  bool bVar1;
  undefined *puVar2;
  float fVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    fVar3 = *(float *)(puVar2 + 0xdc);
  }
  else {
    fVar3 = 0.0;
  }
  return fVar3;
}


// --- GetGameObjectMyVirtualUpY  @00647cb0  body=46  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyVirtualUpY(): Float */

float __stdcall GetGameObjectMyVirtualUpY(void)

{
  bool bVar1;
  undefined *puVar2;
  float fVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    fVar3 = *(float *)(puVar2 + 0xe0);
  }
  else {
    fVar3 = 0.0;
  }
  return fVar3;
}


// --- GetGameObjectMyVirtualUpZ  @00647ce0  body=46  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyVirtualUpZ(): Float */

float __stdcall GetGameObjectMyVirtualUpZ(void)

{
  bool bVar1;
  undefined *puVar2;
  float fVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    fVar3 = *(float *)(puVar2 + 0xe4);
  }
  else {
    fVar3 = 0.0;
  }
  return fVar3;
}


// --- GetGameObjectMyVisible  @0064d82c  body=31  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyVisible(): Boolean */

bool __stdcall GetGameObjectMyVisible(void)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    return (bool)puVar2[100];
  }
  return false;
}


// --- SetGameObjectMyActorName  @00645c78  body=39  c=0/4 ---
//   callees: FUN_007c7470, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyActorName(const actorname: String) */

void __stdcall SetGameObjectMyActorName(char *actorname)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_007c7470(puVar2,actorname);
  }
  return;
}


// --- SetGameObjectMyAnimationControlerEnabled  @006460b0  body=45  c=0/4 ---
//   callees: FUN_0086ee2c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyAnimationControlerEnabled(enabled: Boolean) */

void __stdcall SetGameObjectMyAnimationControlerEnabled(bool enabled)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_0086ee2c(*(undefined4 *)(puVar2 + 0xd4),enabled);
  }
  return;
}


// --- SetGameObjectMyAnimationCyclesMode  @00649e28  body=52  c=0/5 ---
//   callees: FUN_00846e94, FUN_0086f168, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyAnimationCyclesMode(const animationcyclesmode: String) */

void __stdcall SetGameObjectMyAnimationCyclesMode(char *animationcyclesmode)

{
  bool bVar1;
  undefined *puVar2;
  undefined4 uVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    uVar3 = FUN_00846e94(animationcyclesmode);
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_0086f168(*(undefined4 *)(puVar2 + 0xd4),uVar3);
  }
  return;
}


// --- SetGameObjectMyAnimationMode  @00645e34  body=46  c=0/5 ---
//   callees: FUN_007c7794, FUN_00846e3c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyAnimationMode(const animationmode: String) */

void __stdcall SetGameObjectMyAnimationMode(char *animationmode)

{
  bool bVar1;
  undefined *puVar2;
  undefined4 uVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    uVar3 = FUN_00846e3c(animationmode);
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_007c7794(puVar2,uVar3);
  }
  return;
}


// --- SetGameObjectMyArrow  @00649afc  body=197  c=0/4 ---
//   callees: FUN_00890d00, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyArrow(startpositionx: Float; startpositiony: Float;
   startpositionz: Float; dirx: Float; diry: Float; dirz: Float; angle: Float; speed: Float; time:
   Float) */

void __stdcall
SetGameObjectMyArrow
          (float startpositionx,float startpositiony,float startpositionz,float dirx,float diry,
          float dirz,float angle,float speed,float time)

{
  int iVar1;
  bool bVar2;
  undefined *puVar3;
  int *piVar4;
  float local_10;
  float local_c;
  float local_8;
  
  puVar3 = GetDMScriptRoot();
  bVar2 = IsCurrentExecutionTargetGameObject(puVar3);
  if (bVar2) {
    puVar3 = GetDMScriptRoot();
    piVar4 = (int *)GetCurrentExecutionTarget(puVar3);
    local_10 = startpositionx;
    local_c = startpositiony;
    local_8 = startpositionz;
    iVar1 = piVar4[0x33];
    *(float *)(iVar1 + 0xa0) = startpositionx;
    *(float *)(iVar1 + 0xa4) = startpositiony;
    *(float *)(iVar1 + 0xa8) = startpositionz;
    FUN_00890d00(piVar4[0x11],&local_10);
    (**(code **)(*piVar4 + 0xa4))(piVar4,piVar4[0x11]);
    iVar1 = piVar4[0x33];
    *(float *)(iVar1 + 0xb8) = dirx;
    *(float *)(iVar1 + 0xbc) = diry;
    *(float *)(iVar1 + 0xc0) = dirz;
    *(float *)(iVar1 + 0xc4) = angle;
    *(float *)(iVar1 + 200) = speed;
    *(float *)(iVar1 + 0xd4) = time;
  }
  return;
}


// --- SetGameObjectMyArrowAutoChangeDir  @0064dbb4  body=50  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function SetGameObjectMyArrowAutoChangeDir(arrowautochangedir: Boolean): Boolean */

bool __stdcall SetGameObjectMyArrowAutoChangeDir(bool arrowautochangedir)

{
  bool bVar1;
  undefined *puVar2;
  undefined1 unaff_BL;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    *(bool *)(*(int *)(puVar2 + 0xcc) + 0xdc) = arrowautochangedir;
  }
  return (bool)unaff_BL;
}


// --- SetGameObjectMyArrowSpeedFactor  @0064c358  body=46  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyArrowSpeedFactor(speedfactor: Float) */

void __stdcall SetGameObjectMyArrowSpeedFactor(float speedfactor)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    *(float *)(*(int *)(puVar2 + 0xcc) + 0xcc) = speedfactor;
  }
  return;
}


// --- SetGameObjectMyArrowTargetCoords  @0064a104  body=271  c=0/7 ---
//   callees: FUN_004a2504, FUN_004a328c, FUN_00847314, FUN_00890d00, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyArrowTargetCoords(startpositionx: Float; startpositiony:
   Float; startpositionz: Float; targetcoordx: Float; targetcoordy: Float; targetcoordz: Float;
   speed: Float; time: Float) */

void __stdcall
SetGameObjectMyArrowTargetCoords
          (float startpositionx,float startpositiony,float startpositionz,float targetcoordx,
          float targetcoordy,float targetcoordz,float speed,float time)

{
  int iVar1;
  bool bVar2;
  undefined *puVar3;
  int *piVar4;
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
  
  puVar3 = GetDMScriptRoot();
  bVar2 = IsCurrentExecutionTargetGameObject(puVar3);
  if (bVar2) {
    puVar3 = GetDMScriptRoot();
    piVar4 = (int *)GetCurrentExecutionTarget(puVar3);
    local_10 = startpositionx;
    local_c = startpositiony;
    local_8 = startpositionz;
    local_1c = targetcoordx;
    local_18 = targetcoordy;
    local_14 = targetcoordz;
    iVar1 = piVar4[0x33];
    *(float *)(iVar1 + 0xac) = targetcoordx;
    *(float *)(iVar1 + 0xb0) = targetcoordy;
    *(float *)(iVar1 + 0xb4) = targetcoordz;
    *(float *)(iVar1 + 0xa0) = startpositionx;
    *(float *)(iVar1 + 0xa4) = startpositiony;
    *(float *)(iVar1 + 0xa8) = startpositionz;
    FUN_00890d00(piVar4[0x11],&local_10);
    (**(code **)(*piVar4 + 0xa4))(piVar4,piVar4[0x11]);
    FUN_004a2504(&local_1c,&local_10,&local_28);
    local_24 = 0;
    FUN_004a328c(&local_28);
    iVar1 = piVar4[0x33];
    *(undefined4 *)(iVar1 + 0xb8) = local_28;
    *(undefined4 *)(iVar1 + 0xbc) = local_24;
    *(undefined4 *)(iVar1 + 0xc0) = local_20;
    FUN_00847314(&local_10,&local_1c);
    iVar1 = piVar4[0x33];
    *(float *)(iVar1 + 0xc4) = (float)in_ST0;
    *(float *)(iVar1 + 200) = speed;
    *(float *)(iVar1 + 0xd4) = time;
  }
  return;
}


// --- SetGameObjectMyArrowTargetCoordsAngle  @0064a31c  body=296  c=0/7 ---
//   callees: FUN_004a2504, FUN_004a328c, FUN_008474b8, FUN_00890d00, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyArrowTargetCoordsAngle(startpositionx: Float;
   startpositiony: Float; startpositionz: Float; targetcoordx: Float; targetcoordy: Float;
   targetcoordz: Float; angle: Float; time: Float) */

void __stdcall
SetGameObjectMyArrowTargetCoordsAngle
          (float startpositionx,float startpositiony,float startpositionz,float targetcoordx,
          float targetcoordy,float targetcoordz,float angle,float time)

{
  int iVar1;
  bool bVar2;
  undefined *puVar3;
  int *piVar4;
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
  
  puVar3 = GetDMScriptRoot();
  bVar2 = IsCurrentExecutionTargetGameObject(puVar3);
  if (bVar2) {
    puVar3 = GetDMScriptRoot();
    piVar4 = (int *)GetCurrentExecutionTarget(puVar3);
    local_10 = startpositionx;
    local_c = startpositiony;
    local_8 = startpositionz;
    local_1c = targetcoordx;
    local_18 = targetcoordy;
    local_14 = targetcoordz;
    iVar1 = piVar4[0x33];
    *(float *)(iVar1 + 0xac) = targetcoordx;
    *(float *)(iVar1 + 0xb0) = targetcoordy;
    *(float *)(iVar1 + 0xb4) = targetcoordz;
    *(float *)(iVar1 + 0xa0) = startpositionx;
    *(float *)(iVar1 + 0xa4) = startpositiony;
    *(float *)(iVar1 + 0xa8) = startpositionz;
    FUN_00890d00(piVar4[0x11],&local_10);
    (**(code **)(*piVar4 + 0xa4))(piVar4,piVar4[0x11]);
    FUN_004a2504(&local_1c,&local_10,&local_28);
    local_24 = 0;
    FUN_004a328c(&local_28);
    iVar1 = piVar4[0x33];
    *(undefined4 *)(iVar1 + 0xb8) = local_28;
    *(undefined4 *)(iVar1 + 0xbc) = local_24;
    *(undefined4 *)(iVar1 + 0xc0) = local_20;
    *(float *)(iVar1 + 0xc4) = angle;
    FUN_008474b8(&local_10,&local_1c);
    iVar1 = piVar4[0x33];
    *(float *)(iVar1 + 200) = (float)in_ST0;
    *(float *)(iVar1 + 0xcc) = 7.0 / *(float *)(piVar4[0x33] + 200);
    *(float *)(iVar1 + 0xd4) = time;
  }
  return;
}


// --- SetGameObjectMyArrowTargetEpsilonDistance  @0064a848  body=46  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyArrowTargetEpsilonDistance(distance: Float) */

void __stdcall SetGameObjectMyArrowTargetEpsilonDistance(float distance)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    *(float *)(*(int *)(puVar2 + 0xcc) + 0xd8) = distance;
  }
  return;
}


// --- SetGameObjectMyAutoOffset  @0064db1c  body=39  c=0/4 ---
//   callees: FUN_007ca724, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyAutoOffset(autooffset: Boolean) */

void __stdcall SetGameObjectMyAutoOffset(bool autooffset)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_007ca724(puVar2,autooffset);
  }
  return;
}


// --- SetGameObjectMyBoolValue  @0064d114  body=47  c=0/5 ---
//   callees: FUN_008641d8, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _TGameObject_GetSyncContext


/* DWS-native: procedure SetGameObjectMyBoolValue(const key: String; value: Boolean) */

void __stdcall SetGameObjectMyBoolValue(char *key,bool value)

{
  bool bVar1;
  undefined *puVar2;
  undefined4 uVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar2);
    uVar3 = _TGameObject_GetSyncContext();
    FUN_008641d8(uVar3,key,value);
  }
  return;
}


// --- SetGameObjectMyBoolValueInd  @0064d2d4  body=47  c=0/5 ---
//   callees: FUN_0086444c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _TGameObject_GetSyncContext


/* DWS-native: procedure SetGameObjectMyBoolValueInd(index: Integer; value: Boolean) */

void __stdcall SetGameObjectMyBoolValueInd(int index,bool value)

{
  bool bVar1;
  undefined *puVar2;
  undefined4 uVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar2);
    uVar3 = _TGameObject_GetSyncContext();
    FUN_0086444c(uVar3,index,value);
  }
  return;
}


// --- SetGameObjectMyChildVisibleByBaseName  @0064d758  body=156  c=0/8 ---
//   callees: FUN_007ccc18, FUN_007cce00, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrClr, _System_LStrEqu, _TGameObject_GetBaseName


/* DWS-native: procedure SetGameObjectMyChildVisibleByBaseName(const basename: String; visible:
   Boolean) */

void __stdcall SetGameObjectMyChildVisibleByBaseName(char *basename,bool visible)

{
  bool bVar1;
  undefined *puVar2;
  int iVar3;
  undefined4 uVar4;
  int *piVar5;
  int iVar6;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  char *local_8;
  
  puStack_18 = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_1c = &LAB_0064d7f4;
  uStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_20;
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar2);
    iVar3 = FUN_007ccc18();
    if (-1 < iVar3 + -1) {
      iVar6 = 0;
      do {
        puVar2 = GetDMScriptRoot();
        puVar2 = GetCurrentExecutionTarget(puVar2);
        uVar4 = FUN_007cce00(puVar2,iVar6);
        _TGameObject_GetBaseName(uVar4,&local_8);
        bVar1 = _System_LStrEqu(local_8,basename);
        if (bVar1) {
          puVar2 = GetDMScriptRoot();
          puVar2 = GetCurrentExecutionTarget(puVar2);
          piVar5 = (int *)FUN_007cce00(puVar2,iVar6);
          (**(code **)(*piVar5 + 0x38))(piVar5,visible);
          break;
        }
        iVar6 = iVar6 + 1;
        iVar3 = iVar3 + -1;
      } while (iVar3 != 0);
    }
  }
  *in_FS_OFFSET = uStack_20;
  puStack_18 = &LAB_0064d7fb;
  puStack_1c = (undefined1 *)0x64d7f3;
  _System_LStrClr(&local_8);
  return;
}


// --- SetGameObjectMyCollidedStateName  @0064d3a4  body=39  c=0/4 ---
//   callees: FUN_007ce44c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyCollidedStateName(const statename: String) */

void __stdcall SetGameObjectMyCollidedStateName(char *statename)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_007ce44c(puVar2,statename);
  }
  return;
}


// --- SetGameObjectMyCollisionDetection  @0064d874  body=45  c=0/4 ---
//   callees: FUN_0081fdcc, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyCollisionDetection(collisiondetection: Boolean) */

void __stdcall SetGameObjectMyCollisionDetection(bool collisiondetection)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_0081fdcc(*(undefined4 *)(puVar2 + 0x98),collisiondetection);
  }
  return;
}


// --- SetGameObjectMyCollisionExecAsFunc  @0064d4f8  body=39  c=0/4 ---
//   callees: FUN_007ce50c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyCollisionExecAsFunc(val: boolean) */

void __stdcall SetGameObjectMyCollisionExecAsFunc(bool val)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_007ce50c(puVar2,val);
  }
  return;
}


// --- SetGameObjectMyCollisionRadius  @0064d9b8  body=44  c=0/4 ---
//   callees: FUN_007cdaf8, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function SetGameObjectMyCollisionRadius(r: Float): Float */

float __stdcall SetGameObjectMyCollisionRadius(float r)

{
  bool bVar1;
  undefined *puVar2;
  undefined3 extraout_var;
  float fVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  fVar3 = (float)CONCAT31(extraout_var,bVar1);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar2);
    fVar3 = (float)FUN_007cdaf8();
  }
  return fVar3;
}


// --- SetGameObjectMyCurrentFrame  @00645d08  body=104  c=0/5 ---
//   callees: FUN_007c76a8, FUN_007c773c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyCurrentFrame(currentframe: Integer) */

void __stdcall SetGameObjectMyCurrentFrame(int currentframe)

{
  bool bVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_007c773c(puVar2,currentframe);
    puVar2 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar2);
    iVar3 = FUN_007c76a8();
    iVar3 = *(int *)(iVar3 + 0x98);
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    if (iVar3 == *(int *)(puVar2 + 0xa4)) {
      puVar2 = GetDMScriptRoot();
      GetCurrentExecutionTarget(puVar2);
      iVar3 = FUN_007c76a8();
      *(int *)(iVar3 + 0xf0) = currentframe;
    }
  }
  return;
}


// --- SetGameObjectMyEpsilonAngle  @006487e4  body=43  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyEpsilonAngle(epsilonangle: Float) */

void __stdcall SetGameObjectMyEpsilonAngle(float epsilonangle)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    *(float *)(*(int *)(puVar2 + 0xcc) + 0x40) = epsilonangle;
  }
  return;
}


// --- SetGameObjectMyEpsilonDistance  @0064872c  body=43  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyEpsilonDistance(epsilondistance: Float) */

void __stdcall SetGameObjectMyEpsilonDistance(float epsilondistance)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    *(float *)(*(int *)(puVar2 + 0xcc) + 0x3c) = epsilondistance;
  }
  return;
}


// --- SetGameObjectMyExecuteStateCollidedGameObjects  @0064e190  body=237  c=0/13 ---
//   callees: FUN_00405498, FUN_007c3328, FUN_007ca4f8, FUN_007ce3c0, FUN_007ce3cc, FUN_00863e74, GetCurrentExecutionTarget, GetDMScriptRoot, ... +5 more


/* DWS-native: procedure SetGameObjectMyExecuteStateCollidedGameObjects(const state: String) */

void __stdcall SetGameObjectMyExecuteStateCollidedGameObjects(char *state)

{
  bool bVar1;
  char cVar2;
  undefined *puVar3;
  undefined *root;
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
  puStack_28 = &LAB_0064e27d;
  uStack_2c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_2c;
  puVar3 = GetDMScriptRoot();
  puVar3 = GetCurrentExecutionTarget(puVar3);
  root = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(root);
  if (bVar1) {
    local_10 = 0xffffffff;
    FUN_00405498(&local_c,state);
    iVar4 = FUN_007ce3c0(puVar3);
    iVar4 = iVar4 + -1;
    if (-1 < iVar4) {
      do {
        iVar5 = FUN_007ce3cc(puVar3,iVar4);
        cVar2 = _TGameObject_IsSyncContextValid(iVar5);
        if (cVar2 != '\0') {
          cVar2 = FUN_007c3328(iVar5);
          if (cVar2 != '\0') {
            local_8 = *(undefined4 *)(*(int *)(*(int *)(iVar5 + 200) + 0x28) + 0x10);
            FUN_00863e74(local_8,local_10,&local_14);
            bVar1 = _System_LStrEqu(local_14,local_c);
            if (!bVar1) {
              local_10 = _StateMachine_GetStateByName(local_8,local_c);
            }
            *(undefined **)(iVar5 + 0xb4) = puVar3;
            FUN_007ca4f8(iVar5,local_10);
          }
        }
        iVar4 = iVar4 + -1;
      } while (iVar4 != -1);
    }
  }
  *in_FS_OFFSET = uStack_2c;
  puStack_24 = &LAB_0064e284;
  puStack_28 = (undefined1 *)0x64e274;
  _System_LStrClr(&local_14);
  puStack_28 = (undefined1 *)0x64e27c;
  _System_LStrClr(&local_c);
  return;
}


// --- SetGameObjectMyFloatValueInd  @0064d274  body=47  c=0/5 ---
//   callees: FUN_0086429c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _TGameObject_GetSyncContext


/* DWS-native: procedure SetGameObjectMyFloatValueInd(index: Integer; value: Float) */

void __stdcall SetGameObjectMyFloatValueInd(int index,float value)

{
  bool bVar1;
  undefined *puVar2;
  undefined4 uVar3;
  undefined4 extraout_ECX;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar2);
    uVar3 = _TGameObject_GetSyncContext();
    FUN_0086429c(uVar3,index,extraout_ECX,value);
  }
  return;
}


// --- SetGameObjectMyFly  @00649aa0  body=45  c=0/4 ---
//   callees: FUN_007cfe74, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyFly(fly: Boolean) */

void __stdcall SetGameObjectMyFly(bool fly)

{
  bool bVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar2);
    iVar3 = FUN_007cfe74();
    *(bool *)(iVar3 + 0x9c) = fly;
  }
  return;
}


// --- SetGameObjectMyIntValueInd  @0064d1f4  body=66  c=0/6 ---
//   callees: FUN_00864350, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _TGameObject_GetSyncContext, _TGameObject_IsSyncContextValid


/* DWS-native: procedure SetGameObjectMyIntValueInd(index: Integer; value: Integer) */

void __stdcall SetGameObjectMyIntValueInd(int index,int value)

{
  bool bVar1;
  char cVar2;
  undefined *puVar3;
  undefined4 uVar4;
  
  puVar3 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar3);
  if (bVar1) {
    puVar3 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar3);
    cVar2 = _TGameObject_IsSyncContextValid();
    if (cVar2 != '\0') {
      puVar3 = GetDMScriptRoot();
      GetCurrentExecutionTarget(puVar3);
      uVar4 = _TGameObject_GetSyncContext();
      FUN_00864350(uVar4,index,value);
    }
  }
  return;
}


// --- SetGameObjectMyInterval  @00649d48  body=45  c=0/4 ---
//   callees: FUN_007c76a8, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyInterval(interval: Integer) */

void __stdcall SetGameObjectMyInterval(int interval)

{
  bool bVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar2);
    iVar3 = FUN_007c76a8();
    *(int *)(iVar3 + 0xfc) = interval;
  }
  return;
}


// --- SetGameObjectMyKeyNameInd  @0064d340  body=47  c=0/5 ---
//   callees: FUN_008644a0, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _TGameObject_GetSyncContext


/* DWS-native: procedure SetGameObjectMyKeyNameInd(index: Integer; const name: String) */

void __stdcall SetGameObjectMyKeyNameInd(int index,char *name)

{
  bool bVar1;
  undefined *puVar2;
  undefined4 uVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar2);
    uVar3 = _TGameObject_GetSyncContext();
    FUN_008644a0(uVar3,index,name);
  }
  return;
}


// --- SetGameObjectMyLODActorIndex  @0064e3a8  body=40  c=0/4 ---
//   callees: FUN_007c75c8, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyLODActorIndex(index: Integer) */

void __stdcall SetGameObjectMyLODActorIndex(int index)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar2);
    FUN_007c75c8();
  }
  return;
}


// --- SetGameObjectMyLODActorName  @0064baac  body=39  c=0/4 ---
//   callees: FUN_007c74e8, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyLODActorName(const lodactorname: String) */

void __stdcall SetGameObjectMyLODActorName(char *lodactorname)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_007c74e8(puVar2,lodactorname);
  }
  return;
}


// --- SetGameObjectMyMaterialName  @00645f74  body=64  c=0/5 ---
//   callees: FUN_00568c70, FUN_007c7cbc, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyMaterialName(const materialname: String) */

void __stdcall SetGameObjectMyMaterialName(char *materialname)

{
  bool bVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    iVar3 = FUN_00568c70(*(undefined4 *)(puVar2 + 0xa4));
    if (iVar3 != 0) {
      puVar2 = GetDMScriptRoot();
      puVar2 = GetCurrentExecutionTarget(puVar2);
      FUN_007c7cbc(puVar2,materialname);
    }
  }
  return;
}


// --- SetGameObjectMyOffsetY  @00648b6c  body=46  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyOffsetY(y: Float) */

void __stdcall SetGameObjectMyOffsetY(float y)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    *(float *)(*(int *)(*(int *)(puVar2 + 200) + 0x4c) + 0x10) = y;
  }
  return;
}


// --- SetGameObjectMyOnStateArrowTargetReached  @0064a774  body=50  c=0/4 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrAsg


/* DWS-native: procedure SetGameObjectMyOnStateArrowTargetReached(const state: String) */

void __stdcall SetGameObjectMyOnStateArrowTargetReached(char *state)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    _System_LStrAsg((char **)(*(int *)(puVar2 + 0xcc) + 0xe0),state);
  }
  return;
}


// --- SetGameObjectMyOnStateCollectingPointReached  @0064cc90  body=45  c=0/4 ---
//   callees: FUN_007d208c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyOnStateCollectingPointReached(const state: String) */

void __stdcall SetGameObjectMyOnStateCollectingPointReached(char *state)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_007d208c(*(undefined4 *)(puVar2 + 0xcc),state);
  }
  return;
}


// --- SetGameObjectMyOnStateDirectionReached  @0064a690  body=50  c=0/4 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrAsg


/* DWS-native: procedure SetGameObjectMyOnStateDirectionReached(const state: String) */

void __stdcall SetGameObjectMyOnStateDirectionReached(char *state)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    _System_LStrAsg((char **)(*(int *)(puVar2 + 0xcc) + 0x98),state);
  }
  return;
}


// --- SetGameObjectMyOnStateDistanceToPoint  @0064a0bc  body=70  c=0/4 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrAsg


/* DWS-native: procedure SetGameObjectMyOnStateDistanceToPoint(const state: String; distance: Float)
    */

void __stdcall SetGameObjectMyOnStateDistanceToPoint(char *state,float distance)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    _System_LStrAsg((char **)(*(int *)(puVar2 + 0xcc) + 100),state);
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    *(float *)(*(int *)(puVar2 + 0xcc) + 0x54) = distance;
  }
  return;
}


// --- SetGameObjectMyOnStateEndCyclesReached  @00649f00  body=45  c=0/4 ---
//   callees: FUN_0086f3f8, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyOnStateEndCyclesReached(const state: String) */

void __stdcall SetGameObjectMyOnStateEndCyclesReached(char *state)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_0086f3f8(*(undefined4 *)(puVar2 + 0xd4),state);
  }
  return;
}


// --- SetGameObjectMyOnStateEndFrameReached  @00649730  body=39  c=0/4 ---
//   callees: FUN_007d05a4, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyOnStateEndFrameReached(const state: String) */

void __stdcall SetGameObjectMyOnStateEndFrameReached(char *state)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_007d05a4(puVar2,state);
  }
  return;
}


// --- SetGameObjectMyOnStateEndPointReached  @00649994  body=45  c=0/4 ---
//   callees: FUN_007d2070, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyOnStateEndPointReached(const state: String) */

void __stdcall SetGameObjectMyOnStateEndPointReached(char *state)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_007d2070(*(undefined4 *)(puVar2 + 0xcc),state);
  }
  return;
}


// --- SetGameObjectMyOnStateFBEndCyclesReached  @0064c604  body=45  c=0/4 ---
//   callees: FUN_0086f448, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyOnStateFBEndCyclesReached(const state: String) */

void __stdcall SetGameObjectMyOnStateFBEndCyclesReached(char *state)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_0086f448(*(undefined4 *)(puVar2 + 0xd4),state);
  }
  return;
}


// --- SetGameObjectMyOnStateFrameChanged  @00649674  body=39  c=0/4 ---
//   callees: FUN_007d0570, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyOnStateFrameChanged(const state: String) */

void __stdcall SetGameObjectMyOnStateFrameChanged(char *state)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_007d0570(puVar2,state);
  }
  return;
}


// --- SetGameObjectMyOnStateObservationTargetReached  @0064ad10  body=50  c=0/4 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrAsg


/* DWS-native: procedure SetGameObjectMyOnStateObservationTargetReached(const state: String) */

void __stdcall SetGameObjectMyOnStateObservationTargetReached(char *state)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    _System_LStrAsg((char **)(*(int *)(puVar2 + 0xcc) + 0x98),state);
  }
  return;
}


// --- SetGameObjectMyOnStatePointChanged  @006498c0  body=48  c=0/4 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrAsg


/* DWS-native: procedure SetGameObjectMyOnStatePointChanged(const state: String) */

void __stdcall SetGameObjectMyOnStatePointChanged(char *state)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    _System_LStrAsg((char **)(*(int *)(puVar2 + 0xcc) + 0x58),state);
  }
  return;
}


// --- SetGameObjectMyOnStateStartCyclesReached  @00649fd4  body=45  c=0/4 ---
//   callees: FUN_0086f420, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyOnStateStartCyclesReached(const state: String) */

void __stdcall SetGameObjectMyOnStateStartCyclesReached(char *state)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_0086f420(*(undefined4 *)(puVar2 + 0xd4),state);
  }
  return;
}


// --- SetGameObjectMyOnStateStartFrameReached  @006497ec  body=39  c=0/4 ---
//   callees: FUN_007d05d8, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyOnStateStartFrameReached(const state: String) */

void __stdcall SetGameObjectMyOnStateStartFrameReached(char *state)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_007d05d8(puVar2,state);
  }
  return;
}


// --- SetGameObjectMyOnStateStartPointReached  @00649a70  body=48  c=0/4 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrAsg


/* DWS-native: procedure SetGameObjectMyOnStateStartPointReached(const state: String) */

void __stdcall SetGameObjectMyOnStateStartPointReached(char *state)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    _System_LStrAsg((char **)(*(int *)(puVar2 + 0xcc) + 0x60),state);
  }
  return;
}


// --- SetGameObjectMyPicked  @0064af0c  body=248  c=0/5 ---
//   callees: FUN_0075e72c, FUN_0075e734, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyPicked(picked: Boolean) */

void __stdcall SetGameObjectMyPicked(bool picked)

{
  int *piVar1;
  bool bVar2;
  undefined *puVar3;
  undefined *puVar4;
  
  puVar3 = GetDMScriptRoot();
  bVar2 = IsCurrentExecutionTargetGameObject(puVar3);
  if (bVar2) {
    puVar3 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget(puVar3);
    puVar3[0x150] = picked;
    if (picked) {
      puVar3 = GetDMScriptRoot();
      if (*(int *)(*(int *)(puVar3 + 0x4c) + 100) != 0) {
        puVar3 = GetDMScriptRoot();
        puVar3 = GetCurrentExecutionTarget(puVar3);
        puVar4 = GetDMScriptRoot();
        piVar1 = *(int **)(*(int *)(*(int *)(puVar4 + 0x4c) + 100) + 0x164);
        (**(code **)(*piVar1 + 4))(piVar1,puVar3);
      }
      puVar3 = GetDMScriptRoot();
      if (*(int *)(*(int *)(puVar3 + 0x4c) + 0x68) != 0) {
        puVar3 = GetDMScriptRoot();
        puVar3 = GetCurrentExecutionTarget(puVar3);
        puVar4 = GetDMScriptRoot();
        FUN_0075e72c(*(undefined4 *)(*(int *)(*(int *)(puVar4 + 0x4c) + 0x68) + 0xf0),puVar3);
      }
    }
    else {
      puVar3 = GetDMScriptRoot();
      if (*(int *)(*(int *)(puVar3 + 0x4c) + 100) != 0) {
        puVar3 = GetDMScriptRoot();
        puVar3 = GetCurrentExecutionTarget(puVar3);
        puVar4 = GetDMScriptRoot();
        piVar1 = *(int **)(*(int *)(*(int *)(puVar4 + 0x4c) + 100) + 0x164);
        (**(code **)(*piVar1 + 8))(piVar1,puVar3);
      }
      puVar3 = GetDMScriptRoot();
      if (*(int *)(*(int *)(puVar3 + 0x4c) + 0x68) != 0) {
        puVar3 = GetDMScriptRoot();
        puVar3 = GetCurrentExecutionTarget(puVar3);
        puVar4 = GetDMScriptRoot();
        FUN_0075e734(*(undefined4 *)(*(int *)(*(int *)(puVar4 + 0x4c) + 0x68) + 0xf0),puVar3);
      }
    }
  }
  return;
}


// --- SetGameObjectMyPitchAngle  @00647454  body=39  c=0/4 ---
//   callees: FUN_004cb1b4, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyPitchAngle(pitchangle: Float) */

void __stdcall SetGameObjectMyPitchAngle(float pitchangle)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar2);
    FUN_004cb1b4();
  }
  return;
}


// --- SetGameObjectMyPlayableObject  @0064ace8  body=39  c=0/4 ---
//   callees: FUN_007c7ed8, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyPlayableObject(playableobject: Boolean) */

void __stdcall SetGameObjectMyPlayableObject(bool playableobject)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_007c7ed8(puVar2,playableobject);
  }
  return;
}


// --- SetGameObjectMyPlayerName  @00648600  body=39  c=0/4 ---
//   callees: FUN_007c7e30, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyPlayerName(const newplayername: String) */

void __stdcall SetGameObjectMyPlayerName(char *newplayername)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_007c7e30(puVar2,newplayername);
  }
  return;
}


// --- SetGameObjectMyPosition  @00646e4c  body=144  c=0/4 ---
//   callees: FUN_004c9f24, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyPosition(x: Float; y: Float; z: Float) */

void __stdcall SetGameObjectMyPosition(float x,float y,float z)

{
  undefined4 uVar1;
  bool bVar2;
  undefined *puVar3;
  int *piVar4;
  
  puVar3 = GetDMScriptRoot();
  bVar2 = IsCurrentExecutionTargetGameObject(puVar3);
  if (bVar2) {
    puVar3 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget(puVar3);
    *(float *)(*(int *)(puVar3 + 0x44) + 0x1c) = x;
    puVar3 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget(puVar3);
    *(float *)(*(int *)(puVar3 + 0x44) + 0x20) = y;
    puVar3 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget(puVar3);
    *(float *)(*(int *)(puVar3 + 0x44) + 0x24) = z;
    puVar3 = GetDMScriptRoot();
    piVar4 = (int *)GetCurrentExecutionTarget(puVar3);
    (**(code **)(*piVar4 + 0xa8))();
    puVar3 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar3);
    FUN_004c9f24();
    puVar3 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget(puVar3);
    uVar1 = *(undefined4 *)(puVar3 + 0x44);
    puVar3 = GetDMScriptRoot();
    piVar4 = (int *)GetCurrentExecutionTarget(puVar3);
    (**(code **)(*piVar4 + 0xa4))(piVar4,uVar1);
  }
  return;
}


// --- SetGameObjectMyRayCastNormalizeFrameChanged  @00650a28  body=93  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyRayCastNormalizeFrameChanged(mode: Boolean) */

void __stdcall SetGameObjectMyRayCastNormalizeFrameChanged(bool mode)

{
  bool bVar1;
  undefined *puVar2;
  undefined *puVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    if (mode) {
      puVar2 = GetDMScriptRoot();
      puVar2 = GetCurrentExecutionTarget(puVar2);
      puVar3 = GetDMScriptRoot();
      puVar3 = GetCurrentExecutionTarget(puVar3);
      *(undefined **)(puVar3 + 0x114) = puVar2;
      *(code **)(puVar3 + 0x110) = FUN_007cf4dc;
    }
    else {
      puVar2 = GetDMScriptRoot();
      puVar2 = GetCurrentExecutionTarget(puVar2);
      *(undefined4 *)(puVar2 + 0x110) = 0;
      *(undefined4 *)(puVar2 + 0x114) = 0;
    }
  }
  return;
}


// --- SetGameObjectMyRollAngle  @006474fc  body=39  c=0/4 ---
//   callees: FUN_004cb374, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyRollAngle(rollangle: Float) */

void __stdcall SetGameObjectMyRollAngle(float rollangle)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar2);
    FUN_004cb374();
  }
  return;
}


// --- SetGameObjectMyRotatingTargetCoords  @00649480  body=87  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyRotatingTargetCoords(x: Float; y: Float; z: Float) */

void __stdcall SetGameObjectMyRotatingTargetCoords(float x,float y,float z)

{
  int iVar1;
  bool bVar2;
  undefined *puVar3;
  
  puVar3 = GetDMScriptRoot();
  bVar2 = IsCurrentExecutionTargetGameObject(puVar3);
  if (bVar2) {
    puVar3 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget(puVar3);
    iVar1 = *(int *)(puVar3 + 0xcc);
    *(float *)(iVar1 + 0x8c) = x;
    *(float *)(iVar1 + 0x90) = y;
    *(float *)(iVar1 + 0x94) = z;
  }
  return;
}


// --- SetGameObjectMyRotatingTargetVector  @00649344  body=87  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyRotatingTargetVector(x: Float; y: Float; z: Float) */

void __stdcall SetGameObjectMyRotatingTargetVector(float x,float y,float z)

{
  int iVar1;
  bool bVar2;
  undefined *puVar3;
  
  puVar3 = GetDMScriptRoot();
  bVar2 = IsCurrentExecutionTargetGameObject(puVar3);
  if (bVar2) {
    puVar3 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget(puVar3);
    iVar1 = *(int *)(puVar3 + 0xcc);
    *(float *)(iVar1 + 0x80) = x;
    *(float *)(iVar1 + 0x84) = y;
    *(float *)(iVar1 + 0x88) = z;
  }
  return;
}


// --- SetGameObjectMyRuleCollidedExecEn  @0064deac  body=75  c=0/6 ---
//   callees: FUN_007d031c, FUN_007d0344, FUN_007d0370, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyRuleCollidedExecEn(cerq: Integer; fov: Float;
   bignoremovemode: Boolean) */

void __stdcall SetGameObjectMyRuleCollidedExecEn(int cerq,float fov,bool bignoremovemode)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_007d031c(puVar2,(undefined1)cerq);
    puVar2 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar2);
    FUN_007d0344();
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_007d0370(puVar2,bignoremovemode);
  }
  return;
}


// --- SetGameObjectMyRuleCollidedExecFr  @0064de60  body=75  c=0/6 ---
//   callees: FUN_007d02a8, FUN_007d02d0, FUN_007d02fc, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyRuleCollidedExecFr(cerq: Integer; fov: Float;
   bignoremovemode: Boolean) */

void __stdcall SetGameObjectMyRuleCollidedExecFr(int cerq,float fov,bool bignoremovemode)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_007d02a8(puVar2,(undefined1)cerq);
    puVar2 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar2);
    FUN_007d02d0();
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_007d02fc(puVar2,bignoremovemode);
  }
  return;
}


// --- SetGameObjectMyRuleCollidedExecNl  @0064def8  body=75  c=0/6 ---
//   callees: FUN_007d0390, FUN_007d03b8, FUN_007d03e4, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyRuleCollidedExecNl(cerq: Integer; fov: Float;
   bignoremovemode: Boolean) */

void __stdcall SetGameObjectMyRuleCollidedExecNl(int cerq,float fov,bool bignoremovemode)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_007d0390(puVar2,(undefined1)cerq);
    puVar2 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar2);
    FUN_007d03b8();
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_007d03e4(puVar2,bignoremovemode);
  }
  return;
}


// --- SetGameObjectMyRuleUnCollidedExecEn  @0064e044  body=75  c=0/6 ---
//   callees: FUN_007d0498, FUN_007d04c0, FUN_007d04ec, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyRuleUnCollidedExecEn(cerq: Integer; fov: Float;
   bignoremovemode: Boolean) */

void __stdcall SetGameObjectMyRuleUnCollidedExecEn(int cerq,float fov,bool bignoremovemode)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_007d0498(puVar2,(undefined1)cerq);
    puVar2 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar2);
    FUN_007d04c0();
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_007d04ec(puVar2,bignoremovemode);
  }
  return;
}


// --- SetGameObjectMyRuleUnCollidedExecFr  @0064dff8  body=75  c=0/6 ---
//   callees: FUN_007d0404, FUN_007d042c, FUN_007d0458, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyRuleUnCollidedExecFr(cerq: Integer; fov: Float;
   bignoremovemode: Boolean) */

void __stdcall SetGameObjectMyRuleUnCollidedExecFr(int cerq,float fov,bool bignoremovemode)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_007d0404(puVar2,(undefined1)cerq);
    puVar2 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar2);
    FUN_007d042c();
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_007d0458(puVar2,bignoremovemode);
  }
  return;
}


// --- SetGameObjectMyRuleUnCollidedExecNl  @0064e090  body=75  c=0/6 ---
//   callees: FUN_007d050c, FUN_007d0534, FUN_007d0560, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyRuleUnCollidedExecNl(cerq: Integer; fov: Float;
   bignoremovemode: Boolean) */

void __stdcall SetGameObjectMyRuleUnCollidedExecNl(int cerq,float fov,bool bignoremovemode)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_007d050c(puVar2,(undefined1)cerq);
    puVar2 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar2);
    FUN_007d0534();
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_007d0560(puVar2,bignoremovemode);
  }
  return;
}


// --- SetGameObjectMyScale  @0064770c  body=48  c=0/4 ---
//   callees: FUN_00890c10, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyScale(x: Float; y: Float; z: Float) */

void __stdcall SetGameObjectMyScale(float x,float y,float z)

{
  bool bVar1;
  undefined *puVar2;
  undefined4 extraout_ECX;
  undefined4 extraout_EDX;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_00890c10(*(undefined4 *)(puVar2 + 0x50),extraout_EDX,extraout_ECX,z,y,x);
  }
  return;
}


// --- SetGameObjectMyStateMachineActive  @006461d4  body=39  c=0/4 ---
//   callees: FUN_007c3338, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyStateMachineActive(active: Boolean) */

void __stdcall SetGameObjectMyStateMachineActive(bool active)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_007c3338(puVar2,active);
  }
  return;
}


// --- SetGameObjectMyStateMachineInterval  @00648024  body=39  c=0/4 ---
//   callees: FUN_007c33e0, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyStateMachineInterval(interval: Integer) */

void __stdcall SetGameObjectMyStateMachineInterval(int interval)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_007c33e0(puVar2,interval);
  }
  return;
}


// --- SetGameObjectMyStateTargetPosition  @00647f60  body=63  c=0/5 ---
//   callees: FUN_004a2144, FUN_007ca574, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyStateTargetPosition(x: Float; y: Float; z: Float) */

void __stdcall SetGameObjectMyStateTargetPosition(float x,float y,float z)

{
  bool bVar1;
  undefined *puVar2;
  undefined1 local_10 [12];
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    FUN_004a2144(local_10);
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_007ca574(puVar2,local_10);
  }
  return;
}


// --- SetGameObjectMyStatesTag  @0064ef8c  body=39  c=0/4 ---
//   callees: FUN_007cee7c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyStatesTag(astatestag: Integer) */

void __stdcall SetGameObjectMyStatesTag(int astatestag)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_007cee7c(puVar2,astatestag);
  }
  return;
}


// --- SetGameObjectMyStatesTagDirect  @0064efd4  body=40  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyStatesTagDirect(statestag: Integer) */

void __stdcall SetGameObjectMyStatesTagDirect(int statestag)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    *(int *)(puVar2 + 0x188) = statestag;
  }
  return;
}


// --- SetGameObjectMyStatesTagForceUpdate  @0064f100  body=55  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyStatesTagForceUpdate */

void __stdcall SetGameObjectMyStatesTagForceUpdate(void)

{
  byte bVar1;
  bool bVar2;
  undefined *puVar3;
  
  puVar3 = GetDMScriptRoot();
  bVar2 = IsCurrentExecutionTargetGameObject(puVar3);
  if (bVar2) {
    puVar3 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget(puVar3);
    bVar1 = puVar3[400];
    puVar3 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget(puVar3);
    puVar3[400] = bVar1 | 8;
  }
  return;
}


// --- SetGameObjectMyTargetObjectByHandle  @00648c24  body=84  c=0/4 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectMyTargetObjectByHandle(gohandle: Integer) */

void __stdcall SetGameObjectMyTargetObjectByHandle(int gohandle)

{
  bool bVar1;
  undefined *puVar2;
  TGameObject *pTVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    pTVar3 = ValidateGameObjectHandle(puVar2,gohandle);
    if (pTVar3 == (TGameObject *)0x0) {
      puVar2 = GetDMScriptRoot();
      puVar2 = GetCurrentExecutionTarget(puVar2);
      *(undefined4 *)(*(int *)(puVar2 + 0xcc) + 0x78) = 0;
    }
    else {
      puVar2 = GetDMScriptRoot();
      puVar2 = GetCurrentExecutionTarget(puVar2);
      *(TGameObject **)(*(int *)(puVar2 + 0xcc) + 0x78) = pTVar3;
    }
  }
  return;
}


// --- SetGameObjectMyTargetRotatingMode  @00648cac  body=52  c=0/5 ---
//   callees: FUN_007d2788, FUN_008470d4, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyTargetRotatingMode(const rotatingmode: String) */

void __stdcall SetGameObjectMyTargetRotatingMode(char *rotatingmode)

{
  bool bVar1;
  undefined *puVar2;
  undefined4 uVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    uVar3 = FUN_008470d4(rotatingmode);
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_007d2788(*(undefined4 *)(puVar2 + 0xcc),uVar3);
  }
  return;
}


// --- SetGameObjectMyTrackPointAnimationNames  @00646488  body=75  c=0/4 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrAsg


/* DWS-native: procedure SetGameObjectMyTrackPointAnimationNames(const animationnamemove: String;
   const animationnamestand: String) */

void __stdcall
SetGameObjectMyTrackPointAnimationNames(char *animationnamemove,char *animationnamestand)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    _System_LStrAsg((char **)(*(int *)(puVar2 + 0xcc) + 0x4c),animationnamemove);
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    _System_LStrAsg((char **)(*(int *)(puVar2 + 0xcc) + 0x50),animationnamestand);
  }
  return;
}


// --- SetGameObjectMyTrackPointCurrentPointIndex  @006463b4  body=45  c=0/4 ---
//   callees: FUN_007d1d34, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyTrackPointCurrentPointIndex(currentpointindex: Integer) */

void __stdcall SetGameObjectMyTrackPointCurrentPointIndex(int currentpointindex)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_007d1d34(*(undefined4 *)(puVar2 + 0xcc),currentpointindex);
  }
  return;
}


// --- SetGameObjectMyTrackPointMoveStep  @0064789c  body=45  c=0/4 ---
//   callees: FUN_007d5cf4, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyTrackPointMoveStep(movestep: Float) */

void __stdcall SetGameObjectMyTrackPointMoveStep(float movestep)

{
  bool bVar1;
  undefined *puVar2;
  undefined4 extraout_ECX;
  undefined4 extraout_EDX;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_007d5cf4(*(undefined4 *)(puVar2 + 0xcc),extraout_EDX,extraout_ECX,movestep);
  }
  return;
}


// --- SetGameObjectMyTrackPointMoveStepInterval  @0064780c  body=43  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyTrackPointMoveStepInterval(movestepinterval: Integer) */

void __stdcall SetGameObjectMyTrackPointMoveStepInterval(int movestepinterval)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    *(int *)(*(int *)(puVar2 + 0xcc) + 0x2c) = movestepinterval;
  }
  return;
}


// --- SetGameObjectMyTrackPointMovementMode  @006462fc  body=52  c=0/5 ---
//   callees: FUN_007d1aa0, FUN_0084709c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyTrackPointMovementMode(const movementmode: String) */

void __stdcall SetGameObjectMyTrackPointMovementMode(char *movementmode)

{
  bool bVar1;
  undefined *puVar2;
  undefined4 uVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    uVar3 = FUN_0084709c(movementmode);
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_007d1aa0(*(undefined4 *)(puVar2 + 0xcc),uVar3);
  }
  return;
}


// --- SetGameObjectMyTrackPointSkipEpsilon  @00657488  body=46  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyTrackPointSkipEpsilon(const val: Float) */

void __stdcall SetGameObjectMyTrackPointSkipEpsilon(float val)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    *(float *)(*(int *)(puVar2 + 0xcc) + 0x170) = val;
  }
  return;
}


// --- SetGameObjectMyTrackPointSkipFactor  @006573c8  body=46  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyTrackPointSkipFactor(const val: Float) */

void __stdcall SetGameObjectMyTrackPointSkipFactor(float val)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    *(float *)(*(int *)(puVar2 + 0xcc) + 0x16c) = val;
  }
  return;
}


// --- SetGameObjectMyTrackPointSkipPoints  @00657314  body=46  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyTrackPointSkipPoints(const val: Boolean) */

void __stdcall SetGameObjectMyTrackPointSkipPoints(bool val)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    *(bool *)(*(int *)(puVar2 + 0xcc) + 0x168) = val;
  }
  return;
}


// --- SetGameObjectMyTrackPointSkipQuadTree  @0065753c  body=46  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyTrackPointSkipQuadTree(const val: Integer) */

void __stdcall SetGameObjectMyTrackPointSkipQuadTree(int val)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    *(int *)(*(int *)(puVar2 + 0xcc) + 0x174) = val;
  }
  return;
}


// --- SetGameObjectMyTrackPointTurnStep  @006479f8  body=43  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyTrackPointTurnStep(turnstep: Float) */

void __stdcall SetGameObjectMyTrackPointTurnStep(float turnstep)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    *(float *)(*(int *)(puVar2 + 0xcc) + 0x38) = turnstep;
  }
  return;
}


// --- SetGameObjectMyTrackPointTurnStepInterval  @00647944  body=43  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyTrackPointTurnStepInterval(turnstepinterval: Integer) */

void __stdcall SetGameObjectMyTrackPointTurnStepInterval(int turnstepinterval)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    *(int *)(*(int *)(puVar2 + 0xcc) + 0x34) = turnstepinterval;
  }
  return;
}


// --- SetGameObjectMyTrackPointUseAnimationCycles  @006465e8  body=82  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyTrackPointUseAnimationCycles(useanimationcycles: Boolean) */

void __stdcall SetGameObjectMyTrackPointUseAnimationCycles(bool useanimationcycles)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    if (useanimationcycles) {
      *(byte *)(*(int *)(puVar2 + 0xcc) + 0x49) = *(byte *)(*(int *)(puVar2 + 0xcc) + 0x49) | 1;
    }
    else {
      *(byte *)(*(int *)(puVar2 + 0xcc) + 0x49) = *(byte *)(*(int *)(puVar2 + 0xcc) + 0x49) & 0xfe;
    }
  }
  return;
}


// --- SetGameObjectMyTurnAngle  @006475a4  body=39  c=0/4 ---
//   callees: FUN_004cb524, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyTurnAngle(turnangle: Float) */

void __stdcall SetGameObjectMyTurnAngle(float turnangle)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar2);
    FUN_004cb524();
  }
  return;
}


// --- SetGameObjectMyUncollidedStateName  @0064d454  body=39  c=0/4 ---
//   callees: FUN_007ce4cc, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyUncollidedStateName(const statename: String) */

void __stdcall SetGameObjectMyUncollidedStateName(char *statename)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_007ce4cc(puVar2,statename);
  }
  return;
}


// --- SetGameObjectMyUniform1f  @00651610  body=202  c=0/8 ---
//   callees: FUN_004c9d70, FUN_004c9d90, FUN_00858db0, FUN_008590e0, FUN_00859110, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyUniform1f(const i: Integer; f: Float; children: Boolean) */

void __stdcall SetGameObjectMyUniform1f(int i,float f,bool children)

{
  bool bVar1;
  undefined *puVar2;
  int iVar3;
  int iVar4;
  int local_c;
  int local_8;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    if (puVar2 != (undefined *)0x0) {
      if ((*(int *)(puVar2 + 0x194) != 0) && (-1 < i)) {
        iVar3 = FUN_00859110(*(int *)(puVar2 + 0x194));
        if (i < iVar3) {
          FUN_008590e0(*(undefined4 *)(puVar2 + 0x194),i);
          FUN_00858db0();
        }
      }
      if (children) {
        local_c = FUN_004c9d90(puVar2);
        local_c = local_c + -1;
        if (0 < local_c) {
          local_8 = 1;
          do {
            iVar3 = FUN_004c9d70(puVar2,local_8);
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


// --- SetGameObjectMyUniform4f  @006517ac  body=222  c=0/9 ---
//   callees: FUN_004a21e8, FUN_004c9d70, FUN_004c9d90, FUN_00858dd4, FUN_008590e0, FUN_00859110, GetCurrentExecutionTarget, GetDMScriptRoot, ... +1 more


/* DWS-native: procedure SetGameObjectMyUniform4f(const i: Integer; x, y, z, w: Float; children:
   Boolean) */

void __stdcall SetGameObjectMyUniform4f(int i,float x,float y,float z,float w,bool children)

{
  bool bVar1;
  undefined *puVar2;
  int iVar3;
  undefined4 uVar4;
  int iVar5;
  undefined1 local_1c [16];
  int local_c;
  int local_8;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    if (puVar2 != (undefined *)0x0) {
      FUN_004a21e8(local_1c);
      if ((*(int *)(puVar2 + 0x194) != 0) && (-1 < i)) {
        iVar3 = FUN_00859110(*(int *)(puVar2 + 0x194));
        if (i < iVar3) {
          uVar4 = FUN_008590e0(*(undefined4 *)(puVar2 + 0x194),i);
          FUN_00858dd4(uVar4,local_1c);
        }
      }
      if (children) {
        local_c = FUN_004c9d90(puVar2);
        local_c = local_c + -1;
        if (0 < local_c) {
          local_8 = 1;
          do {
            iVar3 = FUN_004c9d70(puVar2,local_8);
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


// --- SetGameObjectMyValueInd  @0064d144  body=47  c=0/5 ---
//   callees: FUN_0086422c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _TGameObject_GetSyncContext


/* DWS-native: procedure SetGameObjectMyValueInd(index: Integer; const value: String) */

void __stdcall SetGameObjectMyValueInd(int index,char *value)

{
  bool bVar1;
  undefined *puVar2;
  undefined4 uVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar2);
    uVar3 = _TGameObject_GetSyncContext();
    FUN_0086422c(uVar3,index,value);
  }
  return;
}


// --- SetGameObjectMyVarsCount  @0064d5f0  body=44  c=0/5 ---
//   callees: FUN_008644b8, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _TGameObject_GetSyncContext


/* DWS-native: procedure SetGameObjectMyVarsCount(count: Integer) */

void __stdcall SetGameObjectMyVarsCount(int count)

{
  bool bVar1;
  undefined *puVar2;
  undefined4 uVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    GetCurrentExecutionTarget(puVar2);
    uVar3 = _TGameObject_GetSyncContext();
    FUN_008644b8(uVar3,count);
  }
  return;
}


// --- SetGameObjectMyVirtualDirection  @00648648  body=63  c=0/5 ---
//   callees: FUN_004a2144, FUN_007cc138, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyVirtualDirection(x: Float; y: Float; z: Float) */

void __stdcall SetGameObjectMyVirtualDirection(float x,float y,float z)

{
  bool bVar1;
  undefined *puVar2;
  undefined1 local_10 [12];
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    FUN_004a2144(local_10);
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    FUN_007cc138(puVar2,local_10);
  }
  return;
}


// --- SetGameObjectMyVirtualUp  @00647da0  body=80  c=0/4 ---
//   callees: FUN_004a2144, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyVirtualUp(x: Float; y: Float; z: Float) */

void __stdcall SetGameObjectMyVirtualUp(float x,float y,float z)

{
  bool bVar1;
  undefined *puVar2;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    FUN_004a2144(&local_10);
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    *(undefined4 *)(puVar2 + 0xdc) = local_10;
    *(undefined4 *)(puVar2 + 0xe0) = local_c;
    *(undefined4 *)(puVar2 + 0xe4) = local_8;
  }
  return;
}


// --- SetGameObjectMyVisible  @0064d804  body=39  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyVisible(visible: Boolean) */

void __stdcall SetGameObjectMyVisible(bool visible)

{
  bool bVar1;
  undefined *puVar2;
  int *piVar3;
  
  puVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject(puVar2);
  if (bVar1) {
    puVar2 = GetDMScriptRoot();
    piVar3 = (int *)GetCurrentExecutionTarget(puVar2);
    (**(code **)(*piVar3 + 0x38))(piVar3,visible);
  }
  return;
}


