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
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    uVar3 = FUN_0078e2d4(*(undefined4 *)(iVar2 + 0xa8));
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    *(undefined4 *)(*(int *)(*(int *)(iVar2 + 0xd0) + 0xc) + 4) = uVar3;
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    uVar3 = FUN_0078e2d4(*(undefined4 *)(iVar2 + 0xa8));
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    FUN_0084dbf4(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0xd0) + 0xc) + 8),uVar3);
    GetDMScriptRoot();
    uVar3 = GetCurrentExecutionTarget();
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    *(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar2 + 0xd0) + 0xc) + 8) + 0x10) = uVar3;
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    iVar2 = FUN_007d1e20(*(undefined4 *)(iVar2 + 0xcc));
    if (iVar2 < 1) {
      GetDMScriptRoot();
      iVar2 = GetCurrentExecutionTarget();
      FUN_00890d28(*(undefined4 *)(iVar2 + 0x44),&local_18);
    }
    else {
      GetDMScriptRoot();
      iVar4 = GetCurrentExecutionTarget();
      iVar2 = FUN_007d5a2c(*(undefined4 *)(iVar4 + 0xcc),iVar2 + -1);
      local_18 = *(undefined4 *)(iVar2 + 4);
      local_10 = *(undefined4 *)(iVar2 + 0xc);
    }
    local_14 = 0;
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    FUN_007d9374(*(undefined4 *)(*(int *)(iVar2 + 0xd0) + 4),&local_18,&local_c);
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    iVar2 = *(int *)(*(int *)(iVar2 + 0xd0) + 0xc);
    *(undefined4 *)(iVar2 + 0x10) = local_c;
    *(undefined4 *)(iVar2 + 0x14) = local_8;
    FUN_004a2188(&local_18);
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    FUN_007d9374(*(undefined4 *)(*(int *)(iVar2 + 0xd0) + 4),&local_18,&local_c);
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    iVar2 = *(int *)(*(int *)(iVar2 + 0xd0) + 0xc);
    *(undefined4 *)(iVar2 + 0x18) = local_c;
    *(undefined4 *)(iVar2 + 0x1c) = local_8;
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    cVar1 = FUN_0085ddf0(*(undefined4 *)(*(int *)(iVar2 + 0xd0) + 0xc));
    if (cVar1 != '\0') {
      GetDMScriptRoot();
      iVar2 = GetCurrentExecutionTarget();
      FUN_0085f618(*(undefined4 *)(*(int *)(iVar2 + 0xd0) + 0xc));
    }
  }
  return;
}


// --- GameObjectMyCancelDelayExecuteState  @0064abe0  body=30  c=0/4 ---
//   callees: FUN_007ca4c0, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GameObjectMyCancelDelayExecuteState */

void __stdcall GameObjectMyCancelDelayExecuteState(void)

{
  char cVar1;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
    FUN_007ca4c0();
  }
  return;
}


// --- GameObjectMyChildToParent  @00651370  body=319  c=0/14 ---
//   callees: FUN_004056c0, FUN_004c9df0, FUN_007101ec, FUN_0078ec30, FUN_007c32ec, FUN_007c3328, FUN_007ca310, FUN_007ced34, ... +6 more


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
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    piVar2 = (int *)GetCurrentExecutionTarget();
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
    cVar1 = _System_IsClass(iVar3,&DAT_0081eca4);
    if (cVar1 != '\0') {
      *(int **)(iVar3 + 0x6c) = piVar2;
      *(code **)(iVar3 + 0x68) = FUN_007cef24;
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
  char cVar1;
  int iVar2;
  undefined4 uVar3;
  undefined1 local_18 [12];
  undefined4 local_c;
  undefined4 local_8;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    uVar3 = FUN_0078e2d4(*(undefined4 *)(iVar2 + 0xa8));
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    *(undefined4 *)(*(int *)(*(int *)(iVar2 + 0xd0) + 0xc) + 4) = uVar3;
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    uVar3 = FUN_0078e2d4(*(undefined4 *)(iVar2 + 0xa8));
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    FUN_0084dbf4(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0xd0) + 0xc) + 8),uVar3);
    GetDMScriptRoot();
    uVar3 = GetCurrentExecutionTarget();
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    *(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar2 + 0xd0) + 0xc) + 8) + 0x10) = uVar3;
    FUN_004a2188(local_18);
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    FUN_007d9374(*(undefined4 *)(*(int *)(iVar2 + 0xd0) + 4),local_18,&local_c);
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    iVar2 = *(int *)(*(int *)(iVar2 + 0xd0) + 0xc);
    *(undefined4 *)(iVar2 + 0x10) = local_c;
    *(undefined4 *)(iVar2 + 0x14) = local_8;
    FUN_004a2188(local_18);
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    FUN_007d9374(*(undefined4 *)(*(int *)(iVar2 + 0xd0) + 4),local_18,&local_c);
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    iVar2 = *(int *)(*(int *)(iVar2 + 0xd0) + 0xc);
    *(undefined4 *)(iVar2 + 0x18) = local_c;
    *(undefined4 *)(iVar2 + 0x1c) = local_8;
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    cVar1 = FUN_0085ddf0(*(undefined4 *)(*(int *)(iVar2 + 0xd0) + 0xc));
    if (cVar1 != '\0') {
      GetDMScriptRoot();
      iVar2 = GetCurrentExecutionTarget();
      FUN_0085f618(*(undefined4 *)(*(int *)(iVar2 + 0xd0) + 0xc));
    }
  }
  return;
}


// --- GameObjectMyDelayExecuteState  @0064ab14  body=154  c=0/8 ---
//   callees: FUN_0040be30, FUN_007c32ec, FUN_007ca418, FUN_00863e74, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrClr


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
  cVar2 = IsCurrentExecutionTargetGameObject();
  if (cVar2 != '\0') {
    GetDMScriptRoot();
    iVar3 = GetCurrentExecutionTarget();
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
  _System_LStrClr(&local_8,uStack_18,puVar1);
  return;
}


// --- GameObjectMyDoRayCastNormalize  @00650b08  body=56  c=0/5 ---
//   callees: FUN_007c772c, FUN_007cef80, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GameObjectMyDoRayCastNormalize(const useanimation: Boolean) */

void __stdcall GameObjectMyDoRayCastNormalize(bool useanimation)

{
  char cVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
    uVar2 = FUN_007c772c();
    GetDMScriptRoot();
    uVar3 = GetCurrentExecutionTarget();
    FUN_007cef80(uVar3,uVar2,useanimation);
  }
  return;
}


// --- GameObjectMyDoRayCastTerrain  @00650708  body=49  c=0/4 ---
//   callees: FUN_007cba68, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GameObjectMyDoRayCastTerrain */

void __stdcall GameObjectMyDoRayCastTerrain(void)

{
  char cVar1;
  int iVar2;
  undefined4 uVar3;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    *(undefined1 *)(iVar2 + 0x15c) = 0;
    GetDMScriptRoot();
    uVar3 = GetCurrentExecutionTarget();
    FUN_007cba68(uVar3,1);
  }
  return;
}


// --- GameObjectMyExecuteState  @0064b04c  body=84  c=0/6 ---
//   callees: FUN_00405498, FUN_007ca310, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrClr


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
  cVar2 = IsCurrentExecutionTargetGameObject();
  if (cVar2 != '\0') {
    GetDMScriptRoot();
    uVar3 = GetCurrentExecutionTarget();
    FUN_007ca310(uVar3,local_8);
  }
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_0064b0a7;
  puStack_10 = (undefined1 *)0x64b09f;
  _System_LStrClr(&local_8,uStack_14,puVar1);
  return;
}


// --- GameObjectMyFriendCollidedObjectsExecState  @0065073c  body=280  c=0/12 ---
//   callees: FUN_0040be30, FUN_0078eb78, FUN_007c7eac, FUN_007ca4f8, FUN_007ce3c0, FUN_007ce3cc, FUN_00863c3c, FUN_00863e74, ... +4 more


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
  cVar3 = IsCurrentExecutionTargetGameObject();
  if (cVar3 != '\0') {
    GetDMScriptRoot();
    iVar4 = GetCurrentExecutionTarget();
    local_c = *(int *)(iVar4 + 0xa8);
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
    iVar4 = FUN_007ce3c0();
    iVar4 = iVar4 + -1;
    if (-1 < iVar4) {
      do {
        GetDMScriptRoot();
        uVar5 = GetCurrentExecutionTarget();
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
  _System_LStrClr(&local_10,uStack_28,puVar2);
  return;
}


// --- GameObjectMyLift  @00646fbc  body=39  c=0/4 ---
//   callees: FUN_004cacac, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GameObjectMyLift(distance: Float) */

void __stdcall GameObjectMyLift(float distance)

{
  char cVar1;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
    FUN_004cacac();
  }
  return;
}


// --- GameObjectMyMove  @00647004  body=39  c=0/4 ---
//   callees: FUN_004cacd4, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GameObjectMyMove(distance: Float) */

void __stdcall GameObjectMyMove(float distance)

{
  char cVar1;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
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
  char cVar1;
  undefined4 uVar2;
  undefined4 extraout_ECX;
  undefined1 local_14 [16];
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    FUN_004a21e8(local_14);
    GetDMScriptRoot();
    uVar2 = GetCurrentExecutionTarget();
    FUN_007cca84(uVar2,local_14,extraout_ECX,turndelta,pitchdelta);
  }
  return;
}


// --- GameObjectMyParentToChild  @00652edc  body=281  c=0/13 ---
//   callees: FUN_004c9df0, FUN_0056a364, FUN_007101ec, FUN_0078ed30, FUN_007ced34, FUN_007ced58, FUN_007cfda0, FUN_0089df30, ... +5 more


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
  cVar2 = IsCurrentExecutionTargetGameObject();
  if (cVar2 != '\0') {
    GetDMScriptRoot();
    piVar3 = (int *)GetCurrentExecutionTarget();
    uVar4 = GetDMScriptRoot();
    iVar5 = ValidateGameObjectHandle(uVar4,togohandle);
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


// --- GameObjectMyPitch  @00647130  body=39  c=0/4 ---
//   callees: FUN_004cb0c8, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GameObjectMyPitch(angle: Float) */

void __stdcall GameObjectMyPitch(float angle)

{
  char cVar1;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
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
  char cVar1;
  undefined4 uVar2;
  undefined1 local_24 [16];
  undefined1 local_14 [16];
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    FUN_004a21e8(local_14);
    FUN_004a21e8(local_24);
    GetDMScriptRoot();
    uVar2 = GetCurrentExecutionTarget();
    FUN_004cb614(uVar2,local_24,local_14);
  }
  return;
}


// --- GameObjectMyResetAndPitchTurnRoll  @00647248  body=45  c=0/4 ---
//   callees: FUN_004cadb4, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GameObjectMyResetAndPitchTurnRoll(degx: Float; degy: Float; degz: Float) */

void __stdcall GameObjectMyResetAndPitchTurnRoll(float degx,float degy,float degz)

{
  char cVar1;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
    FUN_004cadb4();
  }
  return;
}


// --- GameObjectMyResetDirUp  @0065307c  body=91  c=0/5 ---
//   callees: FUN_00846754, FUN_00890cd0, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GameObjectMyResetDirUp */

void __stdcall GameObjectMyResetDirUp(void)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    cVar1 = FUN_00846754(*(int *)(iVar2 + 200),*(undefined4 *)(*(int *)(iVar2 + 200) + 0x44));
    if (cVar1 != '\0') {
      FUN_00890cd0(*(undefined4 *)(iVar2 + 0x48),*(int *)(*(int *)(iVar2 + 200) + 0x44) + 0xc);
      FUN_00890cd0(*(undefined4 *)(iVar2 + 0x4c),*(int *)(*(int *)(iVar2 + 200) + 0x44) + 0x1c);
    }
  }
  return;
}


// --- GameObjectMyResetRotations  @00647208  body=30  c=0/4 ---
//   callees: FUN_004cad30, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GameObjectMyResetRotations() */

void __stdcall GameObjectMyResetRotations(void)

{
  char cVar1;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
    FUN_004cad30();
  }
  return;
}


// --- GameObjectMyRoll  @00647178  body=39  c=0/4 ---
//   callees: FUN_004cb27c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GameObjectMyRoll(angle: Float) */

void __stdcall GameObjectMyRoll(float angle)

{
  char cVar1;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
    FUN_004cb27c();
  }
  return;
}


// --- GameObjectMyRotateAbsolute  @006472a0  body=45  c=0/4 ---
//   callees: FUN_004caf54, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GameObjectMyRotateAbsolute(rx: Float; ry: Float; rz: Float) */

void __stdcall GameObjectMyRotateAbsolute(float rx,float ry,float rz)

{
  char cVar1;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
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
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    FUN_0086fd08(*(undefined4 *)(iVar2 + 0xd4),frameanimationname);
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
  char cVar1;
  int iVar2;
  undefined4 uVar3;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    uVar3 = 1;
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    FUN_0086fcb0(*(undefined4 *)(iVar2 + 0xd4),frameanimationname,randomoffsetframeanimation,uVar3);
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
  char cVar2;
  int iVar3;
  int iVar4;
  bool bVar5;
  float10 in_ST1;
  
  bVar5 = false;
  GetDMScriptRoot();
  cVar2 = IsCurrentExecutionTargetGameObject();
  if (cVar2 != '\0') {
    GetDMScriptRoot();
    iVar3 = GetCurrentExecutionTarget();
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
        _System_LStrAsg(*(int *)(iVar3 + 0xcc) + 0x4c,sturnright);
      }
      else {
        _System_LStrAsg(*(int *)(iVar3 + 0xcc) + 0x4c,sturnleft);
      }
      _System_LStrAsg(*(int *)(iVar3 + 0xcc) + 0x50,sidle);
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
  char cVar2;
  int iVar3;
  int iVar4;
  bool bVar5;
  float10 in_ST1;
  
  bVar5 = false;
  GetDMScriptRoot();
  cVar2 = IsCurrentExecutionTargetGameObject();
  if (cVar2 != '\0') {
    GetDMScriptRoot();
    iVar3 = GetCurrentExecutionTarget();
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
        _System_LStrAsg(*(int *)(iVar3 + 0xcc) + 0x4c,sturnright);
      }
      else {
        _System_LStrAsg(*(int *)(iVar3 + 0xcc) + 0x4c,sturnleft);
      }
      _System_LStrAsg(*(int *)(iVar3 + 0xcc) + 0x50,sidle);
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


// --- GameObjectMySlide  @006472f8  body=39  c=0/4 ---
//   callees: FUN_004cacfc, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GameObjectMySlide(distance: Float) */

void __stdcall GameObjectMySlide(float distance)

{
  char cVar1;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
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
  char cVar1;
  uint uVar2;
  int iVar3;
  undefined4 uVar4;
  byte local_5;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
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
    iVar3 = GetCurrentExecutionTarget();
    FUN_0086fb08(*(undefined4 *)(iVar3 + 0xd4),name,uVar4,uVar2);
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
  char cVar4;
  int iVar5;
  undefined4 uVar6;
  undefined1 local_5;
  
  GetDMScriptRoot();
  cVar4 = IsCurrentExecutionTargetGameObject();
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
    iVar5 = GetCurrentExecutionTarget();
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
  char cVar4;
  int iVar5;
  
  GetDMScriptRoot();
  cVar4 = IsCurrentExecutionTargetGameObject();
  if (cVar4 != '\0') {
    GetDMScriptRoot();
    iVar5 = GetCurrentExecutionTarget();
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


// --- GameObjectMySwitchToAnimationCyclesDefault  @0064f700  body=49  c=0/4 ---
//   callees: FUN_0086fb08, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GameObjectMySwitchToAnimationCyclesDefault(const name: String) */

void __stdcall GameObjectMySwitchToAnimationCyclesDefault(char *name)

{
  char cVar1;
  int iVar2;
  undefined4 uVar3;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    uVar3 = 0;
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    FUN_0086fb08(*(undefined4 *)(iVar2 + 0xd4),name,0,uVar3);
  }
  return;
}


// --- GameObjectMySwitchToFBAnimationCycles  @0064f668  body=83  c=0/4 ---
//   callees: FUN_0086f770, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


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
  cVar1 = IsCurrentExecutionTargetGameObject();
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
    iVar3 = GetCurrentExecutionTarget();
    FUN_0086f770(*(undefined4 *)(iVar3 + 0xd4),name,uVar4,uVar2);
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
  char cVar4;
  int iVar5;
  undefined4 uVar6;
  undefined1 local_5;
  
  GetDMScriptRoot();
  cVar4 = IsCurrentExecutionTargetGameObject();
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
    iVar5 = GetCurrentExecutionTarget();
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
  char cVar4;
  int iVar5;
  
  GetDMScriptRoot();
  cVar4 = IsCurrentExecutionTargetGameObject();
  if (cVar4 != '\0') {
    GetDMScriptRoot();
    iVar5 = GetCurrentExecutionTarget();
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


// --- GameObjectMySwitchToFBAnimationCyclesDefault  @0064f7c8  body=49  c=0/4 ---
//   callees: FUN_0086f770, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GameObjectMySwitchToFBAnimationCyclesDefault(const name: String) */

void __stdcall GameObjectMySwitchToFBAnimationCyclesDefault(char *name)

{
  char cVar1;
  int iVar2;
  undefined4 uVar3;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    uVar3 = 0;
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    FUN_0086f770(*(undefined4 *)(iVar2 + 0xd4),name,0,uVar3);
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
  char cVar1;
  int iVar2;
  undefined4 uVar3;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    uVar3 = 1;
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    FUN_0086fc3c(*(undefined4 *)(iVar2 + 0xd4),frameanimationname,randomoffsetframeanimation,uVar3);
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
  char cVar4;
  int iVar5;
  
  GetDMScriptRoot();
  cVar4 = IsCurrentExecutionTargetGameObject();
  if (cVar4 != '\0') {
    GetDMScriptRoot();
    iVar5 = GetCurrentExecutionTarget();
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


// --- GameObjectMySwitchToState  @006480d4  body=84  c=0/6 ---
//   callees: FUN_00405498, FUN_007ca2fc, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrClr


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
  cVar2 = IsCurrentExecutionTargetGameObject();
  if (cVar2 != '\0') {
    GetDMScriptRoot();
    uVar3 = GetCurrentExecutionTarget();
    FUN_007ca2fc(uVar3,local_8);
  }
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_0064812f;
  puStack_10 = (undefined1 *)0x648127;
  _System_LStrClr(&local_8,uStack_14,puVar1);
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
  cVar1 = IsCurrentExecutionTargetGameObject();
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
    iVar5 = GetCurrentExecutionTarget();
    FUN_0086f894(*(undefined4 *)(iVar5 + 0xd4),name,uVar6,uVar4,uVar3,uVar2);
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
  char cVar4;
  int iVar5;
  undefined3 uVar6;
  undefined4 uVar7;
  undefined1 local_7;
  undefined1 local_6;
  undefined1 local_5;
  
  GetDMScriptRoot();
  cVar4 = IsCurrentExecutionTargetGameObject();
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
    iVar5 = GetCurrentExecutionTarget();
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
  char cVar4;
  int iVar5;
  
  GetDMScriptRoot();
  cVar4 = IsCurrentExecutionTargetGameObject();
  if (cVar4 != '\0') {
    GetDMScriptRoot();
    iVar5 = GetCurrentExecutionTarget();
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


// --- GameObjectMySwitchToTreeAnimationCyclesDefault  @0064f760  body=53  c=0/4 ---
//   callees: FUN_0086f894, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GameObjectMySwitchToTreeAnimationCyclesDefault(const name: String) */

void __stdcall GameObjectMySwitchToTreeAnimationCyclesDefault(char *name)

{
  char cVar1;
  int iVar2;
  undefined4 uVar3;
  undefined4 uVar4;
  undefined4 uVar5;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    uVar5 = 0;
    uVar4 = 0;
    uVar3 = 0;
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    FUN_0086f894(*(undefined4 *)(iVar2 + 0xd4),name,0,uVar3,uVar4,uVar5);
  }
  return;
}


// --- GameObjectMyTrackPointAdd  @00646828  body=90  c=0/6 ---
//   callees: FUN_004a2144, FUN_007d223c, FUN_007d5a40, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GameObjectMyTrackPointAdd(x: Float; y: Float; z: Float) */

void __stdcall GameObjectMyTrackPointAdd(float x,float y,float z)

{
  char cVar1;
  int iVar2;
  undefined1 local_10 [12];
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    FUN_004a2144(local_10);
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    FUN_007d5a40(*(undefined4 *)(iVar2 + 0xcc),local_10);
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    FUN_007d223c(*(undefined4 *)(iVar2 + 0xcc));
  }
  return;
}


// --- GameObjectMyTrackPointClear  @006467ac  body=88  c=0/5 ---
//   callees: FUN_007bfe68, FUN_007d5ac0, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GameObjectMyTrackPointClear() */

void __stdcall GameObjectMyTrackPointClear(void)

{
  char cVar1;
  int iVar2;
  undefined4 uVar3;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    if (*(int *)(iVar2 + 0xac) != 0) {
      GetDMScriptRoot();
      uVar3 = GetCurrentExecutionTarget();
      GetDMScriptRoot();
      iVar2 = GetCurrentExecutionTarget();
      FUN_007bfe68(*(undefined4 *)(iVar2 + 0xac),uVar3);
    }
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    FUN_007d5ac0(*(undefined4 *)(iVar2 + 0xcc));
  }
  return;
}


// --- GameObjectMyTrackPointInsert  @006468d0  body=93  c=0/6 ---
//   callees: FUN_004a2144, FUN_007d223c, FUN_007d5a50, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GameObjectMyTrackPointInsert(ind: Integer; x: Float; y: Float; z: Float) */

void __stdcall GameObjectMyTrackPointInsert(int ind,float x,float y,float z)

{
  char cVar1;
  int iVar2;
  undefined1 local_10 [12];
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    FUN_004a2144(local_10);
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    FUN_007d5a50(*(undefined4 *)(iVar2 + 0xcc),ind,local_10);
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    FUN_007d223c(*(undefined4 *)(iVar2 + 0xcc));
  }
  return;
}


// --- GameObjectMyTranslate  @0064704c  body=45  c=0/4 ---
//   callees: FUN_004cc4b8, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GameObjectMyTranslate(tx: Float; ty: Float; tz: Float) */

void __stdcall GameObjectMyTranslate(float tx,float ty,float tz)

{
  char cVar1;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
    FUN_004cc4b8();
  }
  return;
}


// --- GameObjectMyTurn  @006471c0  body=39  c=0/4 ---
//   callees: FUN_004cb434, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GameObjectMyTurn(angle: Float) */

void __stdcall GameObjectMyTurn(float angle)

{
  char cVar1;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
    FUN_004cb434();
  }
  return;
}


// --- GameObjectMyVirtualMove  @00646f2c  body=39  c=0/4 ---
//   callees: FUN_007cca4c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GameObjectMyVirtualMove(distance: Float) */

void __stdcall GameObjectMyVirtualMove(float distance)

{
  char cVar1;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
    FUN_007cca4c();
  }
  return;
}


// --- GameObjectMyVirtualTurn  @00646f94  body=39  c=0/4 ---
//   callees: FUN_007cca74, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GameObjectMyVirtualTurn(angle: Float) */

void __stdcall GameObjectMyVirtualTurn(float angle)

{
  char cVar1;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
    FUN_007cca74();
  }
  return;
}


// --- GetGameObjectMyAnimationControlerEnabled  @00646060  body=39  c=0/4 ---
//   callees: FUN_0086ee24, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyAnimationControlerEnabled(): Boolean */

bool __stdcall GetGameObjectMyAnimationControlerEnabled(void)

{
  char cVar1;
  undefined1 uVar2;
  int iVar3;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar3 = GetCurrentExecutionTarget();
    uVar2 = FUN_0086ee24(*(undefined4 *)(iVar3 + 0xd4));
    return (bool)uVar2;
  }
  return false;
}


// --- GetGameObjectMyAnimationCycleName  @00645fec  body=58  c=0/5 ---
//   callees: FUN_0086ee40, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrClr


/* DWS-native: function GetGameObjectMyAnimationCycleName(): String */

char * __stdcall GetGameObjectMyAnimationCycleName(void)

{
  char cVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 == '\0') {
    pcVar3 = (char *)_System_LStrClr(in_stack_00000004);
  }
  else {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    pcVar3 = (char *)FUN_0086ee40(*(undefined4 *)(iVar2 + 0xd4),in_stack_00000004);
  }
  return pcVar3;
}


// --- GetGameObjectMyAnimationCyclesMode  @00649de8  body=61  c=0/5 ---
//   callees: FUN_00846e74, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrClr


/* DWS-native: function GetGameObjectMyAnimationCyclesMode(): String */

char * __stdcall GetGameObjectMyAnimationCyclesMode(void)

{
  char cVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 == '\0') {
    pcVar3 = (char *)_System_LStrClr(in_stack_00000004);
  }
  else {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    pcVar3 = (char *)FUN_00846e74(CONCAT31((int3)((uint)*(int *)(iVar2 + 0xd4) >> 8),
                                           *(undefined1 *)(*(int *)(iVar2 + 0xd4) + 0x1c)),
                                  in_stack_00000004);
  }
  return pcVar3;
}


// --- GetGameObjectMyAnimationMode  @00645dbc  body=59  c=0/5 ---
//   callees: FUN_007c7784, FUN_00846e1c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyAnimationMode(): String */

char * __stdcall GetGameObjectMyAnimationMode(void)

{
  char cVar1;
  undefined4 uVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 == '\0') {
    pcVar3 = (char *)FUN_00846e1c(0,in_stack_00000004);
  }
  else {
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
    uVar2 = FUN_007c7784();
    pcVar3 = (char *)FUN_00846e1c(uVar2,in_stack_00000004);
  }
  return pcVar3;
}


// --- GetGameObjectMyArrowTargetEpsilonDistance  @0064a878  body=45  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyArrowTargetEpsilonDistance(): Float */

float __stdcall GetGameObjectMyArrowTargetEpsilonDistance(void)

{
  float fVar1;
  int iVar2;
  
  GetDMScriptRoot();
  fVar1 = (float)IsCurrentExecutionTargetGameObject();
  if (SUB41(fVar1,0) != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    fVar1 = *(float *)(*(int *)(iVar2 + 0xcc) + 0xd8);
  }
  return fVar1;
}


// --- GetGameObjectMyAutoOffset  @0064daf8  body=36  c=0/4 ---
//   callees: FUN_007ca824, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyAutoOffset(): Boolean */

bool __stdcall GetGameObjectMyAutoOffset(void)

{
  char cVar1;
  undefined1 unaff_BL;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
    unaff_BL = FUN_007ca824();
  }
  return (bool)unaff_BL;
}


// --- GetGameObjectMyBaseName  @0064840c  body=52  c=0/5 ---
//   callees: FUN_007c7db8, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrClr


/* DWS-native: function GetGameObjectMyBaseName(): String */

char * __stdcall GetGameObjectMyBaseName(void)

{
  char cVar1;
  undefined4 uVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 == '\0') {
    pcVar3 = (char *)_System_LStrClr(in_stack_00000004);
  }
  else {
    GetDMScriptRoot();
    uVar2 = GetCurrentExecutionTarget();
    pcVar3 = (char *)FUN_007c7db8(uVar2,in_stack_00000004);
  }
  return pcVar3;
}


// --- GetGameObjectMyBoolValue  @0064d0e4  body=48  c=0/5 ---
//   callees: FUN_007c32ec, FUN_0086414c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyBoolValue(const key: String): Boolean */

bool __stdcall GetGameObjectMyBoolValue(char *key)

{
  char cVar1;
  undefined1 uVar2;
  undefined4 uVar3;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 == '\0') {
    uVar2 = 0;
  }
  else {
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
    uVar3 = FUN_007c32ec();
    uVar2 = FUN_0086414c(uVar3,key);
  }
  return (bool)uVar2;
}


// --- GetGameObjectMyBoolValueInd  @0064d2a4  body=48  c=0/5 ---
//   callees: FUN_007c32ec, FUN_008643a8, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyBoolValueInd(index: Integer): Boolean */

bool __stdcall GetGameObjectMyBoolValueInd(int index)

{
  char cVar1;
  undefined1 uVar2;
  undefined4 uVar3;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 == '\0') {
    uVar2 = 0;
  }
  else {
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
    uVar3 = FUN_007c32ec();
    uVar2 = FUN_008643a8(uVar3,index);
  }
  return (bool)uVar2;
}


// --- GetGameObjectMyChildStrExistsBaseName  @006531ec  body=170  c=0/9 ---
//   callees: FUN_00405424, FUN_00405a04, FUN_0040bd3c, FUN_007c7db8, FUN_007ccc18, FUN_007cce00, GetCurrentExecutionTarget, GetDMScriptRoot, ... +1 more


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
  cVar3 = IsCurrentExecutionTargetGameObject();
  uVar6 = local_8;
  if (cVar3 != '\0') {
    GetDMScriptRoot();
    uVar4 = GetCurrentExecutionTarget();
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


// --- GetGameObjectMyCollidedFrontFriendsCount  @0064de3c  body=33  c=0/4 ---
//   callees: FUN_007ce6cc, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyCollidedFrontFriendsCount(): Integer */

int __stdcall GetGameObjectMyCollidedFrontFriendsCount(void)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
    iVar2 = FUN_007ce6cc();
    return iVar2;
  }
  return 0;
}


// --- GetGameObjectMyCollidedGOHandle  @0064ca80  body=43  c=0/4 ---
//   callees: FUN_007ce3cc, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyCollidedGOHandle(index: Integer): Integer */

int __stdcall GetGameObjectMyCollidedGOHandle(int index)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 == '\0') {
    iVar3 = 0;
  }
  else {
    GetDMScriptRoot();
    uVar2 = GetCurrentExecutionTarget();
    iVar3 = FUN_007ce3cc(uVar2,index);
  }
  return iVar3;
}


// --- GetGameObjectMyCollidedMySTOCount  @0064ddf4  body=33  c=0/4 ---
//   callees: FUN_007ce744, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyCollidedMySTOCount(): Integer */

int __stdcall GetGameObjectMyCollidedMySTOCount(void)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
    iVar2 = FUN_007ce744();
    return iVar2;
  }
  return 0;
}


// --- GetGameObjectMyCollidedStateName  @0064d370  body=52  c=0/5 ---
//   callees: FUN_007ce430, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrClr


/* DWS-native: function GetGameObjectMyCollidedStateName(): String */

char * __stdcall GetGameObjectMyCollidedStateName(void)

{
  char cVar1;
  undefined4 uVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 == '\0') {
    pcVar3 = (char *)_System_LStrClr(in_stack_00000004);
  }
  else {
    GetDMScriptRoot();
    uVar2 = GetCurrentExecutionTarget();
    pcVar3 = (char *)FUN_007ce430(uVar2,in_stack_00000004);
  }
  return pcVar3;
}


// --- GetGameObjectMyCollisionDetection  @0064d84c  body=37  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyCollisionDetection(): Boolean */

bool __stdcall GetGameObjectMyCollisionDetection(void)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    return (bool)*(undefined1 *)(*(int *)(iVar2 + 0x98) + 0x28);
  }
  return false;
}


// --- GetGameObjectMyCollisionExecAsFunc  @0064d4d0  body=39  c=0/4 ---
//   callees: FUN_007ce4fc, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyCollisionExecAsFunc(): boolean */

bool __stdcall GetGameObjectMyCollisionExecAsFunc(void)

{
  char cVar1;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
    cVar1 = FUN_007ce4fc();
    if (cVar1 != '\0') {
      return true;
    }
  }
  return false;
}


// --- GetGameObjectMyCollisionRadius  @0064d6b8  body=46  c=0/4 ---
//   callees: FUN_007cdacc, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyCollisionRadius(): Float */

float __stdcall GetGameObjectMyCollisionRadius(void)

{
  char cVar1;
  float fVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 == '\0') {
    fVar2 = 0.0;
  }
  else {
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
    fVar2 = (float)FUN_007cdacc();
  }
  return fVar2;
}


// --- GetGameObjectMyCountChild  @0064bc40  body=33  c=0/4 ---
//   callees: FUN_007ccc18, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyCountChild(): Integer */

int __stdcall GetGameObjectMyCountChild(void)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
    iVar2 = FUN_007ccc18();
    return iVar2;
  }
  return 0;
}


// --- GetGameObjectMyCountCollidedObjects  @0064ca38  body=33  c=0/4 ---
//   callees: FUN_007ce3c0, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyCountCollidedObjects(): Integer */

int __stdcall GetGameObjectMyCountCollidedObjects(void)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
    iVar2 = FUN_007ce3c0();
    return iVar2;
  }
  return 0;
}


// --- GetGameObjectMyCurrentFrame  @00645cc0  body=33  c=0/4 ---
//   callees: FUN_007c772c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyCurrentFrame(): Integer */

int __stdcall GetGameObjectMyCurrentFrame(void)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
    iVar2 = FUN_007c772c();
    return iVar2;
  }
  return 0;
}


// --- GetGameObjectMyCustomName  @0064613c  body=52  c=0/5 ---
//   callees: FUN_007c7d48, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrClr


/* DWS-native: function GetGameObjectMyCustomName(): String */

char * __stdcall GetGameObjectMyCustomName(void)

{
  char cVar1;
  undefined4 uVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 == '\0') {
    pcVar3 = (char *)_System_LStrClr(in_stack_00000004);
  }
  else {
    GetDMScriptRoot();
    uVar2 = GetCurrentExecutionTarget();
    pcVar3 = (char *)FUN_007c7d48(uVar2,in_stack_00000004);
  }
  return pcVar3;
}


// --- GetGameObjectMyDepthUnderWater  @0064dd70  body=48  c=0/4 ---
//   callees: FUN_007ce56c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyDepthUnderWater(): Float */

float __stdcall GetGameObjectMyDepthUnderWater(void)

{
  float fVar1;
  
  GetDMScriptRoot();
  fVar1 = (float)IsCurrentExecutionTargetGameObject();
  if (SUB41(fVar1,0) != '\0') {
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
    fVar1 = (float)FUN_007ce56c();
  }
  return fVar1;
}


// --- GetGameObjectMyDistanceTo  @0064b0ac  body=108  c=0/6 ---
//   callees: FUN_004ca604, FUN_0078f998, GetCurrentExecutionTarget, GetDMScriptRoot, GetPlayersCollection, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyDistanceTo(const toplayername: String; const tocustomname:
   String): Float */

float __stdcall GetGameObjectMyDistanceTo(char *toplayername,char *tocustomname)

{
  char cVar1;
  int iVar2;
  undefined4 uVar3;
  float fVar4;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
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
      uVar3 = GetCurrentExecutionTarget();
      fVar4 = (float)FUN_004ca604(uVar3,iVar2);
    }
  }
  return fVar4;
}


// --- GetGameObjectMyEnemyInCollisionList  @0064dce0  body=33  c=0/4 ---
//   callees: FUN_007ce51c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyEnemyInCollisionList(): Boolean */

bool __stdcall GetGameObjectMyEnemyInCollisionList(void)

{
  char cVar1;
  undefined1 uVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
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
  char cVar1;
  undefined1 uVar2;
  undefined4 uVar3;
  int iVar4;
  int iVar5;
  
  uVar3 = GetDMScriptRoot();
  iVar4 = ValidateGameObjectHandle(uVar3,enemygohandle);
  uVar2 = 0;
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if ((cVar1 != '\0') && (iVar4 != 0)) {
    GetDMScriptRoot();
    iVar5 = GetCurrentExecutionTarget();
    uVar2 = FUN_0078ebd8(*(undefined4 *)(iVar5 + 0xa8),*(undefined4 *)(iVar4 + 0xa8));
  }
  return (bool)uVar2;
}


// --- GetGameObjectMyEpsilonAngle  @0064877c  body=51  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyEpsilonAngle(): Float */

float __stdcall GetGameObjectMyEpsilonAngle(void)

{
  float fVar1;
  int iVar2;
  
  GetDMScriptRoot();
  fVar1 = (float)IsCurrentExecutionTargetGameObject();
  if (SUB41(fVar1,0) != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    fVar1 = *(float *)(*(int *)(iVar2 + 0xcc) + 0x40);
  }
  return fVar1;
}


// --- GetGameObjectMyEpsilonDistance  @006486c4  body=51  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyEpsilonDistance(): Float */

float __stdcall GetGameObjectMyEpsilonDistance(void)

{
  float fVar1;
  int iVar2;
  
  GetDMScriptRoot();
  fVar1 = (float)IsCurrentExecutionTargetGameObject();
  if (SUB41(fVar1,0) != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    fVar1 = *(float *)(*(int *)(iVar2 + 0xcc) + 0x3c);
  }
  return fVar1;
}


// --- GetGameObjectMyFBAnimationCycleName  @0064ba38  body=58  c=0/5 ---
//   callees: FUN_0086f66c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrClr


/* DWS-native: function GetGameObjectMyFBAnimationCycleName(): String */

char * __stdcall GetGameObjectMyFBAnimationCycleName(void)

{
  char cVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 == '\0') {
    pcVar3 = (char *)_System_LStrClr(in_stack_00000004);
  }
  else {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    pcVar3 = (char *)FUN_0086f66c(*(undefined4 *)(iVar2 + 0xd4),in_stack_00000004);
  }
  return pcVar3;
}


// --- GetGameObjectMyFeedBackPlayed  @0064dbe8  body=42  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyFeedBackPlayed(): Boolean */

bool __stdcall GetGameObjectMyFeedBackPlayed(void)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    if (*(int *)(*(int *)(iVar2 + 0xd4) + 0x28) != 0) {
      return true;
    }
  }
  return false;
}


// --- GetGameObjectMyFloatValueInd  @0064d238  body=60  c=0/5 ---
//   callees: FUN_007c32ec, FUN_00864238, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyFloatValueInd(index: Integer): Float */

float __stdcall GetGameObjectMyFloatValueInd(int index)

{
  char cVar1;
  undefined4 uVar2;
  float fVar3;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 == '\0') {
    fVar3 = 0.0;
  }
  else {
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
    uVar2 = FUN_007c32ec();
    fVar3 = (float)FUN_00864238(uVar2,index);
  }
  return fVar3;
}


// --- GetGameObjectMyFrameAnimationName  @00645bdc  body=52  c=0/5 ---
//   callees: FUN_007c7898, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrClr


/* DWS-native: function GetGameObjectMyFrameAnimationName(): String */

char * __stdcall GetGameObjectMyFrameAnimationName(void)

{
  char cVar1;
  undefined4 uVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 == '\0') {
    pcVar3 = (char *)_System_LStrClr(in_stack_00000004);
  }
  else {
    GetDMScriptRoot();
    uVar2 = GetCurrentExecutionTarget();
    pcVar3 = (char *)FUN_007c7898(uVar2,in_stack_00000004);
  }
  return pcVar3;
}


// --- GetGameObjectMyFromGroupDirectionX  @0064cdcc  body=50  c=0/4 ---
//   callees: FUN_007cc15c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyFromGroupDirectionX(): Float */

float __stdcall GetGameObjectMyFromGroupDirectionX(void)

{
  float fVar1;
  undefined4 uVar2;
  float local_c [3];
  
  GetDMScriptRoot();
  fVar1 = (float)IsCurrentExecutionTargetGameObject();
  if (SUB41(fVar1,0) != '\0') {
    GetDMScriptRoot();
    uVar2 = GetCurrentExecutionTarget();
    FUN_007cc15c(uVar2,local_c);
    fVar1 = local_c[0];
  }
  return fVar1;
}


// --- GetGameObjectMyFromGroupDirectionY  @0064ce00  body=50  c=0/4 ---
//   callees: FUN_007cc15c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyFromGroupDirectionY(): Float */

float __stdcall GetGameObjectMyFromGroupDirectionY(void)

{
  float fVar1;
  undefined4 uVar2;
  undefined1 local_c [4];
  float local_8;
  
  GetDMScriptRoot();
  fVar1 = (float)IsCurrentExecutionTargetGameObject();
  if (SUB41(fVar1,0) != '\0') {
    GetDMScriptRoot();
    uVar2 = GetCurrentExecutionTarget();
    FUN_007cc15c(uVar2,local_c);
    fVar1 = local_8;
  }
  return fVar1;
}


// --- GetGameObjectMyFromGroupDirectionZ  @0064ce34  body=50  c=0/4 ---
//   callees: FUN_007cc15c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyFromGroupDirectionZ(): Float */

float __stdcall GetGameObjectMyFromGroupDirectionZ(void)

{
  float fVar1;
  undefined4 uVar2;
  undefined1 local_c [8];
  float local_4;
  
  GetDMScriptRoot();
  fVar1 = (float)IsCurrentExecutionTargetGameObject();
  if (SUB41(fVar1,0) != '\0') {
    GetDMScriptRoot();
    uVar2 = GetCurrentExecutionTarget();
    FUN_007cc15c(uVar2,local_c);
    fVar1 = local_4;
  }
  return fVar1;
}


// --- GetGameObjectMyGrHandle  @0064b9f8  body=63  c=0/4 ---
//   callees: FUN_007b03c0, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyGrHandle(): Integer */

int __stdcall GetGameObjectMyGrHandle(void)

{
  char cVar1;
  int iVar2;
  int iVar3;
  
  iVar3 = 0;
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    if (*(int *)(iVar2 + 0xac) != 0) {
      GetDMScriptRoot();
      iVar3 = GetCurrentExecutionTarget();
      iVar3 = FUN_007b03c0(*(undefined4 *)(iVar3 + 0xac));
    }
  }
  return iVar3;
}


// --- GetGameObjectMyGroupName  @0064add8  body=52  c=0/5 ---
//   callees: FUN_007c73a8, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrClr


/* DWS-native: function GetGameObjectMyGroupName(): String */

char * __stdcall GetGameObjectMyGroupName(void)

{
  char cVar1;
  undefined4 uVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 == '\0') {
    pcVar3 = (char *)_System_LStrClr(in_stack_00000004);
  }
  else {
    GetDMScriptRoot();
    uVar2 = GetCurrentExecutionTarget();
    pcVar3 = (char *)FUN_007c73a8(uVar2,in_stack_00000004);
  }
  return pcVar3;
}


// --- GetGameObjectMyHandle  @00646170  body=28  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyHandle(): Integer */

int __stdcall GetGameObjectMyHandle(void)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    return iVar2;
  }
  return 0;
}


// --- GetGameObjectMyIndex  @006484fc  body=33  c=0/4 ---
//   callees: FUN_004cb730, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyIndex(): Integer */

int __stdcall GetGameObjectMyIndex(void)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
    iVar2 = FUN_004cb730();
    return iVar2;
  }
  return 0;
}


// --- GetGameObjectMyIntValueInd  @0064d1b0  body=67  c=0/6 ---
//   callees: FUN_007c32ec, FUN_007c330c, FUN_008642f8, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyIntValueInd(index: Integer): Integer */

int __stdcall GetGameObjectMyIntValueInd(int index)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
    cVar1 = FUN_007c330c();
    if (cVar1 != '\0') {
      GetDMScriptRoot();
      GetCurrentExecutionTarget();
      uVar2 = FUN_007c32ec();
      iVar3 = FUN_008642f8(uVar2,index);
      return iVar3;
    }
  }
  return 0;
}


// --- GetGameObjectMyInterval  @00649d20  body=39  c=0/4 ---
//   callees: FUN_007c76a8, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyInterval(): Integer */

int __stdcall GetGameObjectMyInterval(void)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
    iVar2 = FUN_007c76a8();
    return *(int *)(iVar2 + 0xfc);
  }
  return 0;
}


// --- GetGameObjectMyIsEndPointIndex  @0064d944  body=39  c=0/4 ---
//   callees: FUN_007d1824, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyIsEndPointIndex(): Boolean */

bool __stdcall GetGameObjectMyIsEndPointIndex(void)

{
  char cVar1;
  undefined1 uVar2;
  int iVar3;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar3 = GetCurrentExecutionTarget();
    uVar2 = FUN_007d1824(*(undefined4 *)(iVar3 + 0xcc));
    return (bool)uVar2;
  }
  return false;
}


// --- GetGameObjectMyIsGreenPointIndex  @0064dc40  body=39  c=0/4 ---
//   callees: FUN_007d1968, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyIsGreenPointIndex(): Boolean */

bool __stdcall GetGameObjectMyIsGreenPointIndex(void)

{
  char cVar1;
  undefined1 uVar2;
  int iVar3;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar3 = GetCurrentExecutionTarget();
    uVar2 = FUN_007d1968(*(undefined4 *)(iVar3 + 0xcc));
    return (bool)uVar2;
  }
  return false;
}


// --- GetGameObjectMyIsObservationRotatingEnd  @0064d8f4  body=39  c=0/4 ---
//   callees: FUN_007d2458, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyIsObservationRotatingEnd(): Boolean */

bool __stdcall GetGameObjectMyIsObservationRotatingEnd(void)

{
  char cVar1;
  undefined1 uVar2;
  int iVar3;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar3 = GetCurrentExecutionTarget();
    uVar2 = FUN_007d2458(*(undefined4 *)(iVar3 + 0xcc));
    return (bool)uVar2;
  }
  return false;
}


// --- GetGameObjectMyIsStartPointIndex  @0064dc90  body=39  c=0/4 ---
//   callees: FUN_007d1a24, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyIsStartPointIndex(): Boolean */

bool __stdcall GetGameObjectMyIsStartPointIndex(void)

{
  char cVar1;
  undefined1 uVar2;
  int iVar3;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar3 = GetCurrentExecutionTarget();
    uVar2 = FUN_007d1a24(*(undefined4 *)(iVar3 + 0xcc));
    return (bool)uVar2;
  }
  return false;
}


// --- GetGameObjectMyIsVolumeClipped  @00652cd8  body=86  c=0/4 ---
//   callees: FUN_007101ec, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyIsVolumeClipped: Boolean */

bool __stdcall GetGameObjectMyIsVolumeClipped(void)

{
  char cVar1;
  bool bVar2;
  int iVar3;
  int iVar4;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 == '\0') {
    bVar2 = false;
  }
  else {
    GetDMScriptRoot();
    iVar3 = GetCurrentExecutionTarget();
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


// --- GetGameObjectMyKeyNameInd  @0064d304  body=60  c=0/6 ---
//   callees: FUN_007c32ec, FUN_00864484, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrClr


/* DWS-native: function GetGameObjectMyKeyNameInd(index: Integer): String */

char * __stdcall GetGameObjectMyKeyNameInd(int index)

{
  char cVar1;
  undefined4 uVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 == '\0') {
    pcVar3 = (char *)_System_LStrClr(index);
  }
  else {
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
    uVar2 = FUN_007c32ec();
    pcVar3 = (char *)FUN_00864484(uVar2,in_stack_00000008,index);
  }
  return pcVar3;
}


// --- GetGameObjectMyLODActorName  @0064bddc  body=39  c=0/4 ---
//   callees: FUN_007c74c8, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyLODActorName(): String */

char * __stdcall GetGameObjectMyLODActorName(void)

{
  char *pcVar1;
  undefined4 uVar2;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  pcVar1 = (char *)IsCurrentExecutionTargetGameObject();
  if ((char)pcVar1 != '\0') {
    GetDMScriptRoot();
    uVar2 = GetCurrentExecutionTarget();
    pcVar1 = (char *)FUN_007c74c8(uVar2,in_stack_00000004);
  }
  return pcVar1;
}


// --- GetGameObjectMyLODActorNameExists  @0064c00c  body=126  c=0/7 ---
//   callees: FUN_00405424, FUN_00405a04, FUN_0040bd3c, FUN_007c74c8, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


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
  cVar2 = IsCurrentExecutionTargetGameObject();
  if (cVar2 != '\0') {
    GetDMScriptRoot();
    uVar4 = GetCurrentExecutionTarget();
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


// --- GetGameObjectMyMaterialName  @00645ee0  body=77  c=0/6 ---
//   callees: FUN_00568c70, FUN_007c7ca4, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrClr


/* DWS-native: function GetGameObjectMyMaterialName(): String */

char * __stdcall GetGameObjectMyMaterialName(void)

{
  char cVar1;
  int iVar2;
  undefined4 uVar3;
  char *pcVar4;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    iVar2 = FUN_00568c70(*(undefined4 *)(iVar2 + 0xa4));
    if (iVar2 != 0) {
      GetDMScriptRoot();
      uVar3 = GetCurrentExecutionTarget();
      pcVar4 = (char *)FUN_007c7ca4(uVar3,in_stack_00000004);
      return pcVar4;
    }
  }
  pcVar4 = (char *)_System_LStrClr(in_stack_00000004);
  return pcVar4;
}


// --- GetGameObjectMyMoveRelativeQuarter  @00652c7c  body=42  c=0/4 ---
//   callees: FUN_007d5d0c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyMoveRelativeQuarter: Integer */

int __stdcall GetGameObjectMyMoveRelativeQuarter(void)

{
  char cVar1;
  int iVar2;
  uint uVar3;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    uVar3 = FUN_007d5d0c(*(undefined4 *)(iVar2 + 0xcc));
    return uVar3 & 0x7f;
  }
  return 0;
}


// --- GetGameObjectMyOffsetY  @00648bc4  body=46  c=0/4 ---
//   callees: FUN_007ca844, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyOffsetY: Float */

float __stdcall GetGameObjectMyOffsetY(void)

{
  char cVar1;
  float fVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 == '\0') {
    fVar2 = 0.0;
  }
  else {
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
    fVar2 = (float)FUN_007ca844();
  }
  return fVar2;
}


// --- GetGameObjectMyOnStateArrowTargetReached  @0064a808  body=64  c=0/5 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectMyOnStateArrowTargetReached(): String */

char * __stdcall GetGameObjectMyOnStateArrowTargetReached(void)

{
  char cVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 == '\0') {
    pcVar3 = (char *)_System_LStrClr(in_stack_00000004);
  }
  else {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    pcVar3 = (char *)_System_LStrAsg(in_stack_00000004,
                                     *(undefined4 *)(*(int *)(iVar2 + 0xcc) + 0xe0));
  }
  return pcVar3;
}


// --- GetGameObjectMyOnStateCollectingPointReached  @0064cc50  body=61  c=0/5 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectMyOnStateCollectingPointReached(): String */

char * __stdcall GetGameObjectMyOnStateCollectingPointReached(void)

{
  char cVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 == '\0') {
    pcVar3 = (char *)_System_LStrClr(in_stack_00000004);
  }
  else {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    pcVar3 = (char *)_System_LStrAsg(in_stack_00000004,
                                     *(undefined4 *)(*(int *)(iVar2 + 0xcc) + 0x74));
  }
  return pcVar3;
}


// --- GetGameObjectMyOnStateDirectionReached  @0064a6c4  body=64  c=0/5 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectMyOnStateDirectionReached(): String */

char * __stdcall GetGameObjectMyOnStateDirectionReached(void)

{
  char cVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 == '\0') {
    pcVar3 = (char *)_System_LStrClr(in_stack_00000004);
  }
  else {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    pcVar3 = (char *)_System_LStrAsg(in_stack_00000004,
                                     *(undefined4 *)(*(int *)(iVar2 + 0xcc) + 0x98));
  }
  return pcVar3;
}


// --- GetGameObjectMyOnStateDistanceToPoint  @0064a07c  body=61  c=0/5 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectMyOnStateDistanceToPoint(): String */

char * __stdcall GetGameObjectMyOnStateDistanceToPoint(void)

{
  char cVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 == '\0') {
    pcVar3 = (char *)_System_LStrClr(in_stack_00000004);
  }
  else {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    pcVar3 = (char *)_System_LStrAsg(in_stack_00000004,*(undefined4 *)(*(int *)(iVar2 + 0xcc) + 100)
                                    );
  }
  return pcVar3;
}


// --- GetGameObjectMyOnStateEndCyclesReached  @00649ec0  body=61  c=0/5 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectMyOnStateEndCyclesReached(): String */

char * __stdcall GetGameObjectMyOnStateEndCyclesReached(void)

{
  char cVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 == '\0') {
    pcVar3 = (char *)_System_LStrClr(in_stack_00000004);
  }
  else {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    pcVar3 = (char *)_System_LStrAsg(in_stack_00000004,
                                     *(undefined4 *)(*(int *)(iVar2 + 0xd4) + 0x20));
  }
  return pcVar3;
}


// --- GetGameObjectMyOnStateEndFrameReached  @006496f4  body=58  c=0/5 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectMyOnStateEndFrameReached(): String */

char * __stdcall GetGameObjectMyOnStateEndFrameReached(void)

{
  char cVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 == '\0') {
    pcVar3 = (char *)_System_LStrClr(in_stack_00000004);
  }
  else {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    pcVar3 = (char *)_System_LStrAsg(in_stack_00000004,*(undefined4 *)(iVar2 + 300));
  }
  return pcVar3;
}


// --- GetGameObjectMyOnStateEndPointReached  @00649954  body=61  c=0/5 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectMyOnStateEndPointReached(): String */

char * __stdcall GetGameObjectMyOnStateEndPointReached(void)

{
  char cVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 == '\0') {
    pcVar3 = (char *)_System_LStrClr(in_stack_00000004);
  }
  else {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    pcVar3 = (char *)_System_LStrAsg(in_stack_00000004,
                                     *(undefined4 *)(*(int *)(iVar2 + 0xcc) + 0x5c));
  }
  return pcVar3;
}


// --- GetGameObjectMyOnStateFBEndCyclesReached  @0064c5c4  body=61  c=0/5 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectMyOnStateFBEndCyclesReached(): String */

char * __stdcall GetGameObjectMyOnStateFBEndCyclesReached(void)

{
  char cVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 == '\0') {
    pcVar3 = (char *)_System_LStrClr(in_stack_00000004);
  }
  else {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    pcVar3 = (char *)_System_LStrAsg(in_stack_00000004,
                                     *(undefined4 *)(*(int *)(iVar2 + 0xd4) + 0x34));
  }
  return pcVar3;
}


// --- GetGameObjectMyOnStateFrameChanged  @00649638  body=58  c=0/5 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectMyOnStateFrameChanged(): String */

char * __stdcall GetGameObjectMyOnStateFrameChanged(void)

{
  char cVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 == '\0') {
    pcVar3 = (char *)_System_LStrClr(in_stack_00000004);
  }
  else {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    pcVar3 = (char *)_System_LStrAsg(in_stack_00000004,*(undefined4 *)(iVar2 + 0x128));
  }
  return pcVar3;
}


// --- GetGameObjectMyOnStateObservationTargetReached  @0064ad44  body=51  c=0/4 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrAsg


/* DWS-native: function GetGameObjectMyOnStateObservationTargetReached(): String */

char * __stdcall GetGameObjectMyOnStateObservationTargetReached(void)

{
  char *pcVar1;
  int iVar2;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  pcVar1 = (char *)IsCurrentExecutionTargetGameObject();
  if ((char)pcVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    pcVar1 = (char *)_System_LStrAsg(in_stack_00000004,
                                     *(undefined4 *)(*(int *)(iVar2 + 0xcc) + 0x98));
  }
  return pcVar1;
}


// --- GetGameObjectMyOnStatePointChanged  @00649880  body=61  c=0/5 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectMyOnStatePointChanged(): String */

char * __stdcall GetGameObjectMyOnStatePointChanged(void)

{
  char cVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 == '\0') {
    pcVar3 = (char *)_System_LStrClr(in_stack_00000004);
  }
  else {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    pcVar3 = (char *)_System_LStrAsg(in_stack_00000004,
                                     *(undefined4 *)(*(int *)(iVar2 + 0xcc) + 0x58));
  }
  return pcVar3;
}


// --- GetGameObjectMyOnStateStartCyclesReached  @00649f94  body=61  c=0/5 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectMyOnStateStartCyclesReached(): String */

char * __stdcall GetGameObjectMyOnStateStartCyclesReached(void)

{
  char cVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 == '\0') {
    pcVar3 = (char *)_System_LStrClr(in_stack_00000004);
  }
  else {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    pcVar3 = (char *)_System_LStrAsg(in_stack_00000004,
                                     *(undefined4 *)(*(int *)(iVar2 + 0xd4) + 0x24));
  }
  return pcVar3;
}


// --- GetGameObjectMyOnStateStartFrameReached  @006497b0  body=58  c=0/5 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectMyOnStateStartFrameReached(): String */

char * __stdcall GetGameObjectMyOnStateStartFrameReached(void)

{
  char cVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 == '\0') {
    pcVar3 = (char *)_System_LStrClr(in_stack_00000004);
  }
  else {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    pcVar3 = (char *)_System_LStrAsg(in_stack_00000004,*(undefined4 *)(iVar2 + 0x130));
  }
  return pcVar3;
}


// --- GetGameObjectMyOnStateStartPointReached  @00649a30  body=61  c=0/5 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectMyOnStateStartPointReached(): String */

char * __stdcall GetGameObjectMyOnStateStartPointReached(void)

{
  char cVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 == '\0') {
    pcVar3 = (char *)_System_LStrClr(in_stack_00000004);
  }
  else {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    pcVar3 = (char *)_System_LStrAsg(in_stack_00000004,
                                     *(undefined4 *)(*(int *)(iVar2 + 0xcc) + 0x60));
  }
  return pcVar3;
}


// --- GetGameObjectMyPicked  @0064b028  body=34  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyPicked(): Boolean */

bool __stdcall GetGameObjectMyPicked(void)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    return (bool)*(undefined1 *)(iVar2 + 0x150);
  }
  return false;
}


// --- GetGameObjectMyPitchAngle  @006473f4  body=46  c=0/4 ---
//   callees: FUN_004cb5e4, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyPitchAngle(): Float */

float __stdcall GetGameObjectMyPitchAngle(void)

{
  char cVar1;
  float fVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 == '\0') {
    fVar2 = 0.0;
  }
  else {
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
    fVar2 = (float)FUN_004cb5e4();
  }
  return fVar2;
}


// --- GetGameObjectMyPlayableObject  @0064acc4  body=33  c=0/4 ---
//   callees: FUN_007c7eac, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyPlayableObject(): Boolean */

bool __stdcall GetGameObjectMyPlayableObject(void)

{
  char cVar1;
  undefined1 uVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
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
  char cVar1;
  undefined4 uVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 == '\0') {
    pcVar3 = (char *)_System_LStrClr(in_stack_00000004);
  }
  else {
    GetDMScriptRoot();
    uVar2 = GetCurrentExecutionTarget();
    pcVar3 = (char *)FUN_007c7e58(uVar2,in_stack_00000004);
  }
  return pcVar3;
}


// --- GetGameObjectMyPositionInWater  @0064dd28  body=33  c=0/4 ---
//   callees: FUN_007ce60c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyPositionInWater(): Boolean */

bool __stdcall GetGameObjectMyPositionInWater(void)

{
  char cVar1;
  undefined1 uVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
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
  char cVar1;
  int iVar2;
  float fVar3;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 == '\0') {
    fVar3 = 0.0;
  }
  else {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    fVar3 = *(float *)(*(int *)(iVar2 + 0x44) + 0x1c);
  }
  return fVar3;
}


// --- GetGameObjectMyPositionY  @00646a5c  body=46  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyPositionY(): Float */

float __stdcall GetGameObjectMyPositionY(void)

{
  char cVar1;
  int iVar2;
  float fVar3;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 == '\0') {
    fVar3 = 0.0;
  }
  else {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    fVar3 = *(float *)(*(int *)(iVar2 + 0x44) + 0x20);
  }
  return fVar3;
}


// --- GetGameObjectMyPositionZ  @00646a8c  body=46  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyPositionZ(): Float */

float __stdcall GetGameObjectMyPositionZ(void)

{
  char cVar1;
  int iVar2;
  float fVar3;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 == '\0') {
    fVar3 = 0.0;
  }
  else {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    fVar3 = *(float *)(*(int *)(iVar2 + 0x44) + 0x24);
  }
  return fVar3;
}


// --- GetGameObjectMyPrevStatesTag  @0064f068  body=34  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyPrevStatesTag: Integer */

int __stdcall GetGameObjectMyPrevStatesTag(void)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    return *(int *)(iVar2 + 0x18c);
  }
  return 0;
}


// --- GetGameObjectMyRayCastNormalizeFrameChanged  @00650ab0  body=39  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyRayCastNormalizeFrameChanged: Boolean */

bool __stdcall GetGameObjectMyRayCastNormalizeFrameChanged(void)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    return *(short *)(iVar2 + 0x112) != 0;
  }
  return false;
}


// --- GetGameObjectMyRelativeAngleByHandle  @0064c1f4  body=68  c=0/5 ---
//   callees: FUN_007cc6b8, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectMyRelativeAngleByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectMyRelativeAngleByHandle(int gohandle)

{
  float fVar1;
  undefined4 uVar2;
  int iVar3;
  
  GetDMScriptRoot();
  fVar1 = (float)IsCurrentExecutionTargetGameObject();
  if (SUB41(fVar1,0) != '\0') {
    uVar2 = GetDMScriptRoot();
    iVar3 = ValidateGameObjectHandle(uVar2,gohandle);
    fVar1 = 0.0;
    if (iVar3 != 0) {
      GetDMScriptRoot();
      uVar2 = GetCurrentExecutionTarget();
      fVar1 = (float)FUN_007cc6b8(uVar2,iVar3);
    }
  }
  return fVar1;
}


// --- GetGameObjectMyRelativePositionByHandle  @0064c170  body=67  c=0/6 ---
//   callees: FUN_007cc638, FUN_00847164, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectMyRelativePositionByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectMyRelativePositionByHandle(int gohandle)

{
  char *pcVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 in_stack_00000008;
  
  GetDMScriptRoot();
  pcVar1 = (char *)IsCurrentExecutionTargetGameObject();
  if ((char)pcVar1 != '\0') {
    uVar2 = GetDMScriptRoot();
    iVar3 = ValidateGameObjectHandle(uVar2,in_stack_00000008);
    pcVar1 = (char *)0x0;
    if (iVar3 != 0) {
      GetDMScriptRoot();
      uVar2 = GetCurrentExecutionTarget();
      uVar2 = FUN_007cc638(uVar2,iVar3);
      pcVar1 = (char *)FUN_00847164(uVar2,gohandle);
    }
  }
  return pcVar1;
}


// --- GetGameObjectMyRelativeQuarterByHandle  @0064c45c  body=71  c=0/6 ---
//   callees: FUN_007cc714, FUN_00847184, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectMyRelativeQuarterByHandle(targetgohandle: Integer): String */

char * __stdcall GetGameObjectMyRelativeQuarterByHandle(int targetgohandle)

{
  char *pcVar1;
  undefined4 uVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  GetDMScriptRoot();
  pcVar1 = (char *)IsCurrentExecutionTargetGameObject();
  if ((char)pcVar1 == '\0') {
    pcVar3 = (char *)0x0;
  }
  else {
    uVar2 = GetDMScriptRoot();
    pcVar1 = (char *)ValidateGameObjectHandle(uVar2,in_stack_00000008);
    pcVar3 = pcVar1;
  }
  if (pcVar3 != (char *)0x0) {
    GetDMScriptRoot();
    uVar2 = GetCurrentExecutionTarget();
    uVar2 = FUN_007cc714(uVar2,pcVar3);
    pcVar1 = (char *)FUN_00847184(uVar2,targetgohandle);
  }
  return pcVar1;
}


// --- GetGameObjectMyRelativeQuarterExtByHandle  @0064c910  body=74  c=0/6 ---
//   callees: FUN_007cc808, FUN_00847184, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, ValidateGameObjectHandle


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
  pcVar1 = (char *)IsCurrentExecutionTargetGameObject();
  if ((char)pcVar1 == '\0') {
    pcVar3 = (char *)0x0;
  }
  else {
    uVar2 = GetDMScriptRoot();
    pcVar1 = (char *)ValidateGameObjectHandle(uVar2,fov);
    pcVar3 = pcVar1;
  }
  if (pcVar3 != (char *)0x0) {
    GetDMScriptRoot();
    uVar2 = GetCurrentExecutionTarget();
    uVar2 = FUN_007cc808(uVar2,pcVar3,extraout_ECX,in_stack_0000000c);
    pcVar1 = (char *)FUN_00847184(uVar2,targetgohandle);
  }
  return pcVar1;
}


// --- GetGameObjectMyRelativeQuarterIntByHandle  @0064c4a4  body=72  c=0/5 ---
//   callees: FUN_007cc714, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, ValidateGameObjectHandle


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
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 == '\0') {
    iVar3 = 0;
  }
  else {
    uVar2 = GetDMScriptRoot();
    iVar3 = ValidateGameObjectHandle(uVar2,targetgohandle);
  }
  if (iVar3 != 0) {
    GetDMScriptRoot();
    uVar2 = GetCurrentExecutionTarget();
    uVar4 = FUN_007cc714(uVar2,iVar3);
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
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  uint uVar4;
  undefined4 extraout_ECX;
  uint unaff_ESI;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 == '\0') {
    iVar3 = 0;
  }
  else {
    uVar2 = GetDMScriptRoot();
    iVar3 = ValidateGameObjectHandle(uVar2,targetgohandle);
  }
  if (iVar3 != 0) {
    GetDMScriptRoot();
    uVar2 = GetCurrentExecutionTarget();
    uVar4 = FUN_007cc808(uVar2,iVar3,extraout_ECX,fov);
    unaff_ESI = uVar4 & 0x7f;
  }
  return unaff_ESI;
}


// --- GetGameObjectMyRollAngle  @0064749c  body=46  c=0/4 ---
//   callees: FUN_004cb604, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyRollAngle(): Float */

float __stdcall GetGameObjectMyRollAngle(void)

{
  char cVar1;
  float fVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 == '\0') {
    fVar2 = 0.0;
  }
  else {
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
    fVar2 = (float)FUN_004cb604();
  }
  return fVar2;
}


// --- GetGameObjectMyRotatingTargetCoords  @00649528  body=93  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure GetGameObjectMyRotatingTargetCoords(var x: Float;var y: Float;var  z:
   Float) */

void __stdcall GetGameObjectMyRotatingTargetCoords(float *x,float *y,float z)

{
  float fVar1;
  undefined4 uVar2;
  char cVar3;
  int iVar4;
  
  GetDMScriptRoot();
  cVar3 = IsCurrentExecutionTargetGameObject();
  if (cVar3 != '\0') {
    GetDMScriptRoot();
    iVar4 = GetCurrentExecutionTarget();
    iVar4 = *(int *)(iVar4 + 0xcc);
    fVar1 = *(float *)(iVar4 + 0x90);
    uVar2 = *(undefined4 *)(iVar4 + 0x94);
    *x = *(float *)(iVar4 + 0x8c);
    *y = fVar1;
    *(undefined4 *)z = uVar2;
  }
  return;
}


// --- GetGameObjectMyRotatingTargetVector  @006493ec  body=74  c=0/4 ---
//   callees: FUN_007d2404, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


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
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    FUN_007d2404(*(undefined4 *)(iVar2 + 0xcc),&local_10);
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
  float fVar1;
  int iVar2;
  
  GetDMScriptRoot();
  fVar1 = (float)IsCurrentExecutionTargetGameObject();
  if (SUB41(fVar1,0) != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    fVar1 = *(float *)(*(int *)(iVar2 + 0x50) + 0x1c);
  }
  return fVar1;
}


// --- GetGameObjectMyScaleY  @0064764c  body=48  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyScaleY(): Float */

float __stdcall GetGameObjectMyScaleY(void)

{
  float fVar1;
  int iVar2;
  
  GetDMScriptRoot();
  fVar1 = (float)IsCurrentExecutionTargetGameObject();
  if (SUB41(fVar1,0) != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    fVar1 = *(float *)(*(int *)(iVar2 + 0x50) + 0x20);
  }
  return fVar1;
}


// --- GetGameObjectMyScaleZ  @006476ac  body=48  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyScaleZ(): Float */

float __stdcall GetGameObjectMyScaleZ(void)

{
  float fVar1;
  int iVar2;
  
  GetDMScriptRoot();
  fVar1 = (float)IsCurrentExecutionTargetGameObject();
  if (SUB41(fVar1,0) != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    fVar1 = *(float *)(*(int *)(iVar2 + 0x50) + 0x24);
  }
  return fVar1;
}


// --- GetGameObjectMySqrDistanceTo  @0064c698  body=108  c=0/6 ---
//   callees: FUN_004ca5ac, FUN_0078f998, GetCurrentExecutionTarget, GetDMScriptRoot, GetPlayersCollection, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMySqrDistanceTo(const toplayername: String; const tocustomname:
   String): Float */

float __stdcall GetGameObjectMySqrDistanceTo(char *toplayername,char *tocustomname)

{
  char cVar1;
  int iVar2;
  undefined4 uVar3;
  float fVar4;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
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
      uVar3 = GetCurrentExecutionTarget();
      fVar4 = (float)FUN_004ca5ac(uVar3,iVar2);
    }
  }
  return fVar4;
}


// --- GetGameObjectMySqrDistanceToByHandle  @0064c754  body=82  c=0/5 ---
//   callees: FUN_004ca5ac, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectMySqrDistanceToByHandle(togohandle: Integer): Float */

float __stdcall GetGameObjectMySqrDistanceToByHandle(int togohandle)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  float fVar4;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 == '\0') {
    fVar4 = 0.0;
  }
  else {
    uVar2 = GetDMScriptRoot();
    iVar3 = ValidateGameObjectHandle(uVar2,togohandle);
    if (iVar3 == 0) {
      fVar4 = 0.0;
    }
    else {
      GetDMScriptRoot();
      uVar2 = GetCurrentExecutionTarget();
      fVar4 = (float)FUN_004ca5ac(uVar2,iVar3);
    }
  }
  return fVar4;
}


// --- GetGameObjectMyStateCollisionObject  @0064d640  body=34  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyStateCollisionObject(): Integer */

int __stdcall GetGameObjectMyStateCollisionObject(void)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    return *(int *)(iVar2 + 0xb4);
  }
  return 0;
}


// --- GetGameObjectMyStateMachineActive  @0064618c  body=33  c=0/4 ---
//   callees: FUN_007c3328, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyStateMachineActive(): Boolean */

bool __stdcall GetGameObjectMyStateMachineActive(void)

{
  char cVar1;
  undefined1 uVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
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
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
    iVar2 = FUN_007c3384();
    return iVar2;
  }
  return 0;
}


// --- GetGameObjectMyStateName  @0064806c  body=52  c=0/5 ---
//   callees: FUN_007c342c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrClr


/* DWS-native: function GetGameObjectMyStateName(): String */

char * __stdcall GetGameObjectMyStateName(void)

{
  char cVar1;
  undefined4 uVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 == '\0') {
    pcVar3 = (char *)_System_LStrClr(in_stack_00000004);
  }
  else {
    GetDMScriptRoot();
    uVar2 = GetCurrentExecutionTarget();
    pcVar3 = (char *)FUN_007c342c(uVar2,in_stack_00000004);
  }
  return pcVar3;
}


// --- GetGameObjectMyStateTargetPositionX  @00647ed0  body=46  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyStateTargetPositionX(): Float */

float __stdcall GetGameObjectMyStateTargetPositionX(void)

{
  char cVar1;
  int iVar2;
  float fVar3;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 == '\0') {
    fVar3 = 0.0;
  }
  else {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    fVar3 = *(float *)(iVar2 + 0xb8);
  }
  return fVar3;
}


// --- GetGameObjectMyStateTargetPositionY  @00647f00  body=46  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyStateTargetPositionY(): Float */

float __stdcall GetGameObjectMyStateTargetPositionY(void)

{
  char cVar1;
  int iVar2;
  float fVar3;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 == '\0') {
    fVar3 = 0.0;
  }
  else {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    fVar3 = *(float *)(iVar2 + 0xbc);
  }
  return fVar3;
}


// --- GetGameObjectMyStateTargetPositionZ  @00647f30  body=46  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyStateTargetPositionZ(): Float */

float __stdcall GetGameObjectMyStateTargetPositionZ(void)

{
  char cVar1;
  int iVar2;
  float fVar3;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 == '\0') {
    fVar3 = 0.0;
  }
  else {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    fVar3 = *(float *)(iVar2 + 0xc0);
  }
  return fVar3;
}


// --- GetGameObjectMyStatesTag  @0064f020  body=34  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyStatesTag: Integer */

int __stdcall GetGameObjectMyStatesTag(void)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    return *(int *)(iVar2 + 0x188);
  }
  return 0;
}


// --- GetGameObjectMyStatesTagForceUpdate  @0064f0b0  body=38  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyStatesTagForceUpdate: Boolean */

bool __stdcall GetGameObjectMyStatesTagForceUpdate(void)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    return (*(byte *)(iVar2 + 400) & 8) != 0;
  }
  return false;
}


// --- GetGameObjectMyTargetObjectCustomName  @0064a938  body=104  c=0/6 ---
//   callees: FUN_007c7d48, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_IsClass, _System_LStrClr


/* DWS-native: function GetGameObjectMyTargetObjectCustomName(): String */

char * __stdcall GetGameObjectMyTargetObjectCustomName(void)

{
  char cVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 == '\0') {
    pcVar3 = (char *)_System_LStrClr(in_stack_00000004);
  }
  else {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    cVar1 = _System_IsClass(*(undefined4 *)(*(int *)(iVar2 + 0xcc) + 0x78),&PTR_FUN_007c31ac);
    if (cVar1 == '\0') {
      pcVar3 = (char *)_System_LStrClr(in_stack_00000004);
    }
    else {
      GetDMScriptRoot();
      iVar2 = GetCurrentExecutionTarget();
      pcVar3 = (char *)FUN_007c7d48(*(undefined4 *)(*(int *)(iVar2 + 0xcc) + 0x78),in_stack_00000004
                                   );
    }
  }
  return pcVar3;
}


// --- GetGameObjectMyTargetObjectPlayerName  @0064a8d0  body=104  c=0/6 ---
//   callees: FUN_007c7e58, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_IsClass, _System_LStrClr


/* DWS-native: function GetGameObjectMyTargetObjectPlayerName(): String */

char * __stdcall GetGameObjectMyTargetObjectPlayerName(void)

{
  char cVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 == '\0') {
    pcVar3 = (char *)_System_LStrClr(in_stack_00000004);
  }
  else {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    cVar1 = _System_IsClass(*(undefined4 *)(*(int *)(iVar2 + 0xcc) + 0x78),&PTR_FUN_007c31ac);
    if (cVar1 == '\0') {
      pcVar3 = (char *)_System_LStrClr(in_stack_00000004);
    }
    else {
      GetDMScriptRoot();
      iVar2 = GetCurrentExecutionTarget();
      pcVar3 = (char *)FUN_007c7e58(*(undefined4 *)(*(int *)(iVar2 + 0xcc) + 0x78),in_stack_00000004
                                   );
    }
  }
  return pcVar3;
}


// --- GetGameObjectMyTileInPosition  @0064ed98  body=44  c=0/4 ---
//   callees: FUN_007ce6a4, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyTileInPosition(): Integer */

int __stdcall GetGameObjectMyTileInPosition(void)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 == '\0') {
    iVar2 = 0;
  }
  else {
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
    iVar2 = FUN_007ce6a4();
    if (iVar2 == 0) {
      return 0;
    }
    iVar2 = *(int *)(iVar2 + 8);
  }
  return iVar2;
}


// --- GetGameObjectMyTrackPointAnimationNameMove  @0064640c  body=61  c=0/5 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectMyTrackPointAnimationNameMove(): String */

char * __stdcall GetGameObjectMyTrackPointAnimationNameMove(void)

{
  char cVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 == '\0') {
    pcVar3 = (char *)_System_LStrClr(in_stack_00000004);
  }
  else {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    pcVar3 = (char *)_System_LStrAsg(in_stack_00000004,
                                     *(undefined4 *)(*(int *)(iVar2 + 0xcc) + 0x4c));
  }
  return pcVar3;
}


// --- GetGameObjectMyTrackPointAnimationNameStand  @00646514  body=61  c=0/5 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectMyTrackPointAnimationNameStand(): String */

char * __stdcall GetGameObjectMyTrackPointAnimationNameStand(void)

{
  char cVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 == '\0') {
    pcVar3 = (char *)_System_LStrClr(in_stack_00000004);
  }
  else {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    pcVar3 = (char *)_System_LStrAsg(in_stack_00000004,
                                     *(undefined4 *)(*(int *)(iVar2 + 0xcc) + 0x50));
  }
  return pcVar3;
}


// --- GetGameObjectMyTrackPointAutoChangeDirection  @0064db88  body=41  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyTrackPointAutoChangeDirection(): Boolean */

bool __stdcall GetGameObjectMyTrackPointAutoChangeDirection(void)

{
  char cVar1;
  int iVar2;
  undefined1 unaff_BL;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    unaff_BL = *(undefined1 *)(*(int *)(iVar2 + 0xcc) + 0xdc);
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
  char cVar3;
  int iVar4;
  
  GetDMScriptRoot();
  cVar3 = IsCurrentExecutionTargetGameObject();
  if ((cVar3 != '\0') && (-1 < index)) {
    GetDMScriptRoot();
    iVar4 = GetCurrentExecutionTarget();
    iVar4 = FUN_007d1e20(*(undefined4 *)(iVar4 + 0xcc));
    if (index < iVar4) {
      GetDMScriptRoot();
      iVar4 = GetCurrentExecutionTarget();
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


// --- GetGameObjectMyTrackPointCount  @0064be2c  body=39  c=0/4 ---
//   callees: FUN_007d1e20, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyTrackPointCount(): Integer */

int __stdcall GetGameObjectMyTrackPointCount(void)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    iVar2 = FUN_007d1e20(*(undefined4 *)(iVar2 + 0xcc));
    return iVar2;
  }
  return 0;
}


// --- GetGameObjectMyTrackPointCurrentPointIndex  @00646364  body=37  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyTrackPointCurrentPointIndex(): Integer */

int __stdcall GetGameObjectMyTrackPointCurrentPointIndex(void)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    return *(int *)(*(int *)(iVar2 + 0xcc) + 0x44);
  }
  return 0;
}


// --- GetGameObjectMyTrackPointEndPointIndex  @006466e0  body=39  c=0/4 ---
//   callees: FUN_007d1e2c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyTrackPointEndPointIndex(): Integer */

int __stdcall GetGameObjectMyTrackPointEndPointIndex(void)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    iVar2 = FUN_007d1e2c(*(undefined4 *)(iVar2 + 0xcc));
    return iVar2;
  }
  return 0;
}


// --- GetGameObjectMyTrackPointMoveStep  @00647838  body=49  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyTrackPointMoveStep(): Float */

float __stdcall GetGameObjectMyTrackPointMoveStep(void)

{
  char cVar1;
  int iVar2;
  float fVar3;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 == '\0') {
    fVar3 = 0.0;
  }
  else {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    fVar3 = *(float *)(*(int *)(iVar2 + 0xcc) + 0x30);
  }
  return fVar3;
}


// --- GetGameObjectMyTrackPointMoveStepInterval  @00647768  body=37  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyTrackPointMoveStepInterval(): Integer */

int __stdcall GetGameObjectMyTrackPointMoveStepInterval(void)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    return *(int *)(*(int *)(iVar2 + 0xcc) + 0x2c);
  }
  return 0;
}


// --- GetGameObjectMyTrackPointMovementMode  @0064621c  body=65  c=0/5 ---
//   callees: FUN_007d1cf8, FUN_0084707c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyTrackPointMovementMode(): String */

char * __stdcall GetGameObjectMyTrackPointMovementMode(void)

{
  char cVar1;
  int iVar2;
  undefined4 uVar3;
  char *pcVar4;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 == '\0') {
    pcVar4 = (char *)FUN_0084707c(0,in_stack_00000004);
  }
  else {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    uVar3 = FUN_007d1cf8(*(undefined4 *)(iVar2 + 0xcc));
    pcVar4 = (char *)FUN_0084707c(uVar3,in_stack_00000004);
  }
  return pcVar4;
}


// --- GetGameObjectMyTrackPointMovementModeInt  @006462a0  body=42  c=0/4 ---
//   callees: FUN_007d1cf8, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyTrackPointMovementModeInt(): Integer */

int __stdcall GetGameObjectMyTrackPointMovementModeInt(void)

{
  char cVar1;
  int iVar2;
  uint uVar3;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    uVar3 = FUN_007d1cf8(*(undefined4 *)(iVar2 + 0xcc));
    return uVar3 & 0x7f;
  }
  return 0;
}


// --- GetGameObjectMyTrackPointSkipEpsilon  @00657454  body=52  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyTrackPointSkipEpsilon: Float */

float __stdcall GetGameObjectMyTrackPointSkipEpsilon(void)

{
  char cVar1;
  int iVar2;
  float fVar3;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 == '\0') {
    fVar3 = 0.0;
  }
  else {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    fVar3 = *(float *)(*(int *)(iVar2 + 0xcc) + 0x170);
  }
  return fVar3;
}


// --- GetGameObjectMyTrackPointSkipFactor  @00657394  body=52  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyTrackPointSkipFactor: Float */

float __stdcall GetGameObjectMyTrackPointSkipFactor(void)

{
  char cVar1;
  int iVar2;
  float fVar3;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 == '\0') {
    fVar3 = 0.0;
  }
  else {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    fVar3 = *(float *)(*(int *)(iVar2 + 0xcc) + 0x16c);
  }
  return fVar3;
}


// --- GetGameObjectMyTrackPointSkipPoints  @006572ec  body=40  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyTrackPointSkipPoints: Boolean */

bool __stdcall GetGameObjectMyTrackPointSkipPoints(void)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    return (bool)*(undefined1 *)(*(int *)(iVar2 + 0xcc) + 0x168);
  }
  return false;
}


// --- GetGameObjectMyTrackPointSkipQuadTree  @00657514  body=40  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyTrackPointSkipQuadTree: Integer */

int __stdcall GetGameObjectMyTrackPointSkipQuadTree(void)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    return *(int *)(*(int *)(iVar2 + 0xcc) + 0x174);
  }
  return 0;
}


// --- GetGameObjectMyTrackPointStartPointIndex  @00646690  body=39  c=0/4 ---
//   callees: FUN_007d1e28, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyTrackPointStartPointIndex(): Integer */

int __stdcall GetGameObjectMyTrackPointStartPointIndex(void)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    iVar2 = FUN_007d1e28(*(undefined4 *)(iVar2 + 0xcc));
    return iVar2;
  }
  return 0;
}


// --- GetGameObjectMyTrackPointTurnStep  @00647994  body=49  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyTrackPointTurnStep(): Float */

float __stdcall GetGameObjectMyTrackPointTurnStep(void)

{
  char cVar1;
  int iVar2;
  float fVar3;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 == '\0') {
    fVar3 = 0.0;
  }
  else {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    fVar3 = *(float *)(*(int *)(iVar2 + 0xcc) + 0x38);
  }
  return fVar3;
}


// --- GetGameObjectMyTrackPointTurnStepInterval  @006478f4  body=37  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyTrackPointTurnStepInterval(): Integer */

int __stdcall GetGameObjectMyTrackPointTurnStepInterval(void)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    return *(int *)(*(int *)(iVar2 + 0xcc) + 0x34);
  }
  return 0;
}


// --- GetGameObjectMyTrackPointUseAnimationCycles  @00646590  body=41  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyTrackPointUseAnimationCycles(): Boolean */

bool __stdcall GetGameObjectMyTrackPointUseAnimationCycles(void)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    return (*(byte *)(*(int *)(iVar2 + 0xcc) + 0x49) & 1) != 0;
  }
  return false;
}


// --- GetGameObjectMyTransformedVirtualDirectionX  @00649c84  body=50  c=0/4 ---
//   callees: FUN_007cc45c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyTransformedVirtualDirectionX(): Float */

float __stdcall GetGameObjectMyTransformedVirtualDirectionX(void)

{
  float fVar1;
  undefined4 uVar2;
  float local_c [3];
  
  GetDMScriptRoot();
  fVar1 = (float)IsCurrentExecutionTargetGameObject();
  if (SUB41(fVar1,0) != '\0') {
    GetDMScriptRoot();
    uVar2 = GetCurrentExecutionTarget();
    FUN_007cc45c(uVar2,local_c);
    fVar1 = local_c[0];
  }
  return fVar1;
}


// --- GetGameObjectMyTransformedVirtualDirectionY  @00649cb8  body=50  c=0/4 ---
//   callees: FUN_007cc45c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyTransformedVirtualDirectionY(): Float */

float __stdcall GetGameObjectMyTransformedVirtualDirectionY(void)

{
  float fVar1;
  undefined4 uVar2;
  undefined1 local_c [4];
  float local_8;
  
  GetDMScriptRoot();
  fVar1 = (float)IsCurrentExecutionTargetGameObject();
  if (SUB41(fVar1,0) != '\0') {
    GetDMScriptRoot();
    uVar2 = GetCurrentExecutionTarget();
    FUN_007cc45c(uVar2,local_c);
    fVar1 = local_8;
  }
  return fVar1;
}


// --- GetGameObjectMyTransformedVirtualDirectionZ  @00649cec  body=50  c=0/4 ---
//   callees: FUN_007cc45c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyTransformedVirtualDirectionZ(): Float */

float __stdcall GetGameObjectMyTransformedVirtualDirectionZ(void)

{
  float fVar1;
  undefined4 uVar2;
  undefined1 local_c [8];
  float local_4;
  
  GetDMScriptRoot();
  fVar1 = (float)IsCurrentExecutionTargetGameObject();
  if (SUB41(fVar1,0) != '\0') {
    GetDMScriptRoot();
    uVar2 = GetCurrentExecutionTarget();
    FUN_007cc45c(uVar2,local_c);
    fVar1 = local_4;
  }
  return fVar1;
}


// --- GetGameObjectMyTurnAngle  @00647544  body=46  c=0/4 ---
//   callees: FUN_004cb5f4, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyTurnAngle(): Float */

float __stdcall GetGameObjectMyTurnAngle(void)

{
  char cVar1;
  float fVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 == '\0') {
    fVar2 = 0.0;
  }
  else {
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
    fVar2 = (float)FUN_004cb5f4();
  }
  return fVar2;
}


// --- GetGameObjectMyUncollidedStateName  @0064d420  body=52  c=0/5 ---
//   callees: FUN_007ce4b0, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrClr


/* DWS-native: function GetGameObjectMyUncollidedStateName(): String */

char * __stdcall GetGameObjectMyUncollidedStateName(void)

{
  char cVar1;
  undefined4 uVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 == '\0') {
    pcVar3 = (char *)_System_LStrClr(in_stack_00000004);
  }
  else {
    GetDMScriptRoot();
    uVar2 = GetCurrentExecutionTarget();
    pcVar3 = (char *)FUN_007ce4b0(uVar2,in_stack_00000004);
  }
  return pcVar3;
}


// --- GetGameObjectMyValueInd  @0064d174  body=60  c=0/6 ---
//   callees: FUN_007c32ec, FUN_00864210, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrClr


/* DWS-native: function GetGameObjectMyValueInd(index: Integer): String */

char * __stdcall GetGameObjectMyValueInd(int index)

{
  char cVar1;
  undefined4 uVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 == '\0') {
    pcVar3 = (char *)_System_LStrClr(index);
  }
  else {
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
    uVar2 = FUN_007c32ec();
    pcVar3 = (char *)FUN_00864210(uVar2,in_stack_00000008,index);
  }
  return pcVar3;
}


// --- GetGameObjectMyValueIndExisted  @00653028  body=48  c=0/5 ---
//   callees: FUN_007c32ec, FUN_00864524, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyValueIndExisted(const index: Integer): Boolean */

bool __stdcall GetGameObjectMyValueIndExisted(int index)

{
  char cVar1;
  undefined1 uVar2;
  undefined4 uVar3;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 == '\0') {
    uVar2 = 0;
  }
  else {
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
    uVar3 = FUN_007c32ec();
    uVar2 = FUN_00864524(uVar3,index);
  }
  return (bool)uVar2;
}


// --- GetGameObjectMyVarsCount  @0064d59c  body=38  c=0/5 ---
//   callees: FUN_007c32ec, FUN_008644ac, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyVarsCount(): Integer */

int __stdcall GetGameObjectMyVarsCount(void)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
    FUN_007c32ec();
    iVar2 = FUN_008644ac();
    return iVar2;
  }
  return 0;
}


// --- GetGameObjectMyVirtualUpX  @00647c80  body=46  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyVirtualUpX(): Float */

float __stdcall GetGameObjectMyVirtualUpX(void)

{
  char cVar1;
  int iVar2;
  float fVar3;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 == '\0') {
    fVar3 = 0.0;
  }
  else {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    fVar3 = *(float *)(iVar2 + 0xdc);
  }
  return fVar3;
}


// --- GetGameObjectMyVirtualUpY  @00647cb0  body=46  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyVirtualUpY(): Float */

float __stdcall GetGameObjectMyVirtualUpY(void)

{
  char cVar1;
  int iVar2;
  float fVar3;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 == '\0') {
    fVar3 = 0.0;
  }
  else {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    fVar3 = *(float *)(iVar2 + 0xe0);
  }
  return fVar3;
}


// --- GetGameObjectMyVirtualUpZ  @00647ce0  body=46  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyVirtualUpZ(): Float */

float __stdcall GetGameObjectMyVirtualUpZ(void)

{
  char cVar1;
  int iVar2;
  float fVar3;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 == '\0') {
    fVar3 = 0.0;
  }
  else {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    fVar3 = *(float *)(iVar2 + 0xe4);
  }
  return fVar3;
}


// --- GetGameObjectMyVisible  @0064d82c  body=31  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function GetGameObjectMyVisible(): Boolean */

bool __stdcall GetGameObjectMyVisible(void)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    return (bool)*(undefined1 *)(iVar2 + 100);
  }
  return false;
}


// --- SetGameObjectMyActorName  @00645c78  body=39  c=0/4 ---
//   callees: FUN_007c7470, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyActorName(const actorname: String) */

void __stdcall SetGameObjectMyActorName(char *actorname)

{
  char cVar1;
  undefined1 uVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    uVar2 = GetCurrentExecutionTarget();
    FUN_007c7470(uVar2,actorname);
  }
  return;
}


// --- SetGameObjectMyAnimationControlerEnabled  @006460b0  body=45  c=0/4 ---
//   callees: FUN_0086ee2c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyAnimationControlerEnabled(enabled: Boolean) */

void __stdcall SetGameObjectMyAnimationControlerEnabled(bool enabled)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    FUN_0086ee2c(*(undefined4 *)(iVar2 + 0xd4),enabled);
  }
  return;
}


// --- SetGameObjectMyAnimationCyclesMode  @00649e28  body=52  c=0/5 ---
//   callees: FUN_00846e94, FUN_0086f168, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyAnimationCyclesMode(const animationcyclesmode: String) */

void __stdcall SetGameObjectMyAnimationCyclesMode(char *animationcyclesmode)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    uVar2 = FUN_00846e94(animationcyclesmode);
    GetDMScriptRoot();
    iVar3 = GetCurrentExecutionTarget();
    FUN_0086f168(*(undefined4 *)(iVar3 + 0xd4),uVar2);
  }
  return;
}


// --- SetGameObjectMyAnimationMode  @00645e34  body=46  c=0/5 ---
//   callees: FUN_007c7794, FUN_00846e3c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyAnimationMode(const animationmode: String) */

void __stdcall SetGameObjectMyAnimationMode(char *animationmode)

{
  char cVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    uVar2 = FUN_00846e3c(animationmode);
    GetDMScriptRoot();
    uVar3 = GetCurrentExecutionTarget();
    FUN_007c7794(uVar3,uVar2);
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
  char cVar2;
  int *piVar3;
  float local_10;
  float local_c;
  float local_8;
  
  GetDMScriptRoot();
  cVar2 = IsCurrentExecutionTargetGameObject();
  if (cVar2 != '\0') {
    GetDMScriptRoot();
    piVar3 = (int *)GetCurrentExecutionTarget();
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


// --- SetGameObjectMyArrowAutoChangeDir  @0064dbb4  body=50  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function SetGameObjectMyArrowAutoChangeDir(arrowautochangedir: Boolean): Boolean */

bool __stdcall SetGameObjectMyArrowAutoChangeDir(bool arrowautochangedir)

{
  char cVar1;
  int iVar2;
  undefined1 unaff_BL;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    *(bool *)(*(int *)(iVar2 + 0xcc) + 0xdc) = arrowautochangedir;
  }
  return (bool)unaff_BL;
}


// --- SetGameObjectMyArrowSpeedFactor  @0064c358  body=46  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyArrowSpeedFactor(speedfactor: Float) */

void __stdcall SetGameObjectMyArrowSpeedFactor(float speedfactor)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    *(float *)(*(int *)(iVar2 + 0xcc) + 0xcc) = speedfactor;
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
  cVar2 = IsCurrentExecutionTargetGameObject();
  if (cVar2 != '\0') {
    GetDMScriptRoot();
    piVar3 = (int *)GetCurrentExecutionTarget();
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
  cVar2 = IsCurrentExecutionTargetGameObject();
  if (cVar2 != '\0') {
    GetDMScriptRoot();
    piVar3 = (int *)GetCurrentExecutionTarget();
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


// --- SetGameObjectMyArrowTargetEpsilonDistance  @0064a848  body=46  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyArrowTargetEpsilonDistance(distance: Float) */

void __stdcall SetGameObjectMyArrowTargetEpsilonDistance(float distance)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    *(float *)(*(int *)(iVar2 + 0xcc) + 0xd8) = distance;
  }
  return;
}


// --- SetGameObjectMyAutoOffset  @0064db1c  body=39  c=0/4 ---
//   callees: FUN_007ca724, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyAutoOffset(autooffset: Boolean) */

void __stdcall SetGameObjectMyAutoOffset(bool autooffset)

{
  char cVar1;
  undefined1 uVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    uVar2 = GetCurrentExecutionTarget();
    FUN_007ca724(uVar2,autooffset);
  }
  return;
}


// --- SetGameObjectMyBoolValue  @0064d114  body=47  c=0/5 ---
//   callees: FUN_007c32ec, FUN_008641d8, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyBoolValue(const key: String; value: Boolean) */

void __stdcall SetGameObjectMyBoolValue(char *key,bool value)

{
  char cVar1;
  undefined1 uVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
    uVar2 = FUN_007c32ec();
    FUN_008641d8(uVar2,key,value);
  }
  return;
}


// --- SetGameObjectMyBoolValueInd  @0064d2d4  body=47  c=0/5 ---
//   callees: FUN_007c32ec, FUN_0086444c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyBoolValueInd(index: Integer; value: Boolean) */

void __stdcall SetGameObjectMyBoolValueInd(int index,bool value)

{
  char cVar1;
  undefined1 uVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
    uVar2 = FUN_007c32ec();
    FUN_0086444c(uVar2,index,value);
  }
  return;
}


// --- SetGameObjectMyChildVisibleByBaseName  @0064d758  body=156  c=0/8 ---
//   callees: FUN_0040be30, FUN_007c7db8, FUN_007ccc18, FUN_007cce00, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrClr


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
  cVar2 = IsCurrentExecutionTargetGameObject();
  if (cVar2 != '\0') {
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
    iVar3 = FUN_007ccc18();
    if (-1 < iVar3 + -1) {
      iVar6 = 0;
      do {
        GetDMScriptRoot();
        uVar4 = GetCurrentExecutionTarget();
        uVar4 = FUN_007cce00(uVar4,iVar6);
        FUN_007c7db8(uVar4,&local_8);
        cVar2 = FUN_0040be30(local_8,basename);
        if (cVar2 != '\0') {
          GetDMScriptRoot();
          uVar4 = GetCurrentExecutionTarget();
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
  _System_LStrClr(&local_8,uStack_20,puVar1);
  return;
}


// --- SetGameObjectMyCollidedStateName  @0064d3a4  body=39  c=0/4 ---
//   callees: FUN_007ce44c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyCollidedStateName(const statename: String) */

void __stdcall SetGameObjectMyCollidedStateName(char *statename)

{
  char cVar1;
  undefined1 uVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    uVar2 = GetCurrentExecutionTarget();
    FUN_007ce44c(uVar2,statename);
  }
  return;
}


// --- SetGameObjectMyCollisionDetection  @0064d874  body=45  c=0/4 ---
//   callees: FUN_0081fdcc, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyCollisionDetection(collisiondetection: Boolean) */

void __stdcall SetGameObjectMyCollisionDetection(bool collisiondetection)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    FUN_0081fdcc(*(undefined4 *)(iVar2 + 0x98),collisiondetection);
  }
  return;
}


// --- SetGameObjectMyCollisionExecAsFunc  @0064d4f8  body=39  c=0/4 ---
//   callees: FUN_007ce50c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyCollisionExecAsFunc(val: boolean) */

void __stdcall SetGameObjectMyCollisionExecAsFunc(bool val)

{
  char cVar1;
  undefined1 uVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    uVar2 = GetCurrentExecutionTarget();
    FUN_007ce50c(uVar2,val);
  }
  return;
}


// --- SetGameObjectMyCollisionRadius  @0064d9b8  body=44  c=0/4 ---
//   callees: FUN_007cdaf8, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: function SetGameObjectMyCollisionRadius(r: Float): Float */

float __stdcall SetGameObjectMyCollisionRadius(float r)

{
  float fVar1;
  
  GetDMScriptRoot();
  fVar1 = (float)IsCurrentExecutionTargetGameObject();
  if (SUB41(fVar1,0) != '\0') {
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
    fVar1 = (float)FUN_007cdaf8();
  }
  return fVar1;
}


// --- SetGameObjectMyCurrentFrame  @00645d08  body=104  c=0/5 ---
//   callees: FUN_007c76a8, FUN_007c773c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyCurrentFrame(currentframe: Integer) */

void __stdcall SetGameObjectMyCurrentFrame(int currentframe)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    uVar2 = GetCurrentExecutionTarget();
    FUN_007c773c(uVar2,currentframe);
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
    iVar3 = FUN_007c76a8();
    iVar3 = *(int *)(iVar3 + 0x98);
    GetDMScriptRoot();
    iVar4 = GetCurrentExecutionTarget();
    if (iVar3 == *(int *)(iVar4 + 0xa4)) {
      GetDMScriptRoot();
      GetCurrentExecutionTarget();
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
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    *(float *)(*(int *)(iVar2 + 0xcc) + 0x40) = epsilonangle;
  }
  return;
}


// --- SetGameObjectMyEpsilonDistance  @0064872c  body=43  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyEpsilonDistance(epsilondistance: Float) */

void __stdcall SetGameObjectMyEpsilonDistance(float epsilondistance)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    *(float *)(*(int *)(iVar2 + 0xcc) + 0x3c) = epsilondistance;
  }
  return;
}


// --- SetGameObjectMyExecuteStateCollidedGameObjects  @0064e190  body=237  c=0/13 ---
//   callees: FUN_00405498, FUN_0040be30, FUN_007c330c, FUN_007c3328, FUN_007ca4f8, FUN_007ce3c0, FUN_007ce3cc, FUN_00863c3c, ... +5 more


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
  uVar3 = GetCurrentExecutionTarget();
  GetDMScriptRoot();
  cVar2 = IsCurrentExecutionTargetGameObject();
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
  _System_LStrClr(&local_14,uStack_2c,puVar1);
  puStack_28 = (undefined1 *)0x64e27c;
  _System_LStrClr(&local_c);
  return;
}


// --- SetGameObjectMyFloatValueInd  @0064d274  body=47  c=0/5 ---
//   callees: FUN_007c32ec, FUN_0086429c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyFloatValueInd(index: Integer; value: Float) */

void __stdcall SetGameObjectMyFloatValueInd(int index,float value)

{
  char cVar1;
  undefined1 uVar2;
  undefined4 extraout_ECX;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
    uVar2 = FUN_007c32ec();
    FUN_0086429c(uVar2,index,extraout_ECX,value);
  }
  return;
}


// --- SetGameObjectMyFly  @00649aa0  body=45  c=0/4 ---
//   callees: FUN_007cfe74, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyFly(fly: Boolean) */

void __stdcall SetGameObjectMyFly(bool fly)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
    iVar2 = FUN_007cfe74();
    *(bool *)(iVar2 + 0x9c) = fly;
  }
  return;
}


// --- SetGameObjectMyIntValueInd  @0064d1f4  body=66  c=0/6 ---
//   callees: FUN_007c32ec, FUN_007c330c, FUN_00864350, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyIntValueInd(index: Integer; value: Integer) */

void __stdcall SetGameObjectMyIntValueInd(int index,int value)

{
  char cVar1;
  undefined1 uVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
    cVar1 = FUN_007c330c();
    if (cVar1 != '\0') {
      GetDMScriptRoot();
      GetCurrentExecutionTarget();
      uVar2 = FUN_007c32ec();
      FUN_00864350(uVar2,index,value);
    }
  }
  return;
}


// --- SetGameObjectMyInterval  @00649d48  body=45  c=0/4 ---
//   callees: FUN_007c76a8, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyInterval(interval: Integer) */

void __stdcall SetGameObjectMyInterval(int interval)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
    iVar2 = FUN_007c76a8();
    *(int *)(iVar2 + 0xfc) = interval;
  }
  return;
}


// --- SetGameObjectMyKeyNameInd  @0064d340  body=47  c=0/5 ---
//   callees: FUN_007c32ec, FUN_008644a0, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyKeyNameInd(index: Integer; const name: String) */

void __stdcall SetGameObjectMyKeyNameInd(int index,char *name)

{
  char cVar1;
  undefined1 uVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
    uVar2 = FUN_007c32ec();
    FUN_008644a0(uVar2,index,name);
  }
  return;
}


// --- SetGameObjectMyLODActorIndex  @0064e3a8  body=40  c=0/4 ---
//   callees: FUN_007c75c8, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyLODActorIndex(index: Integer) */

void __stdcall SetGameObjectMyLODActorIndex(int index)

{
  char cVar1;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
    FUN_007c75c8();
  }
  return;
}


// --- SetGameObjectMyLODActorName  @0064baac  body=39  c=0/4 ---
//   callees: FUN_007c74e8, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyLODActorName(const lodactorname: String) */

void __stdcall SetGameObjectMyLODActorName(char *lodactorname)

{
  char cVar1;
  undefined1 uVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    uVar2 = GetCurrentExecutionTarget();
    FUN_007c74e8(uVar2,lodactorname);
  }
  return;
}


// --- SetGameObjectMyMaterialName  @00645f74  body=64  c=0/5 ---
//   callees: FUN_00568c70, FUN_007c7cbc, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyMaterialName(const materialname: String) */

void __stdcall SetGameObjectMyMaterialName(char *materialname)

{
  char cVar1;
  int iVar2;
  undefined4 uVar3;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    iVar2 = FUN_00568c70(*(undefined4 *)(iVar2 + 0xa4));
    if (iVar2 != 0) {
      GetDMScriptRoot();
      uVar3 = GetCurrentExecutionTarget();
      FUN_007c7cbc(uVar3,materialname);
    }
  }
  return;
}


// --- SetGameObjectMyOffsetY  @00648b6c  body=46  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyOffsetY(y: Float) */

void __stdcall SetGameObjectMyOffsetY(float y)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    *(float *)(*(int *)(*(int *)(iVar2 + 200) + 0x4c) + 0x10) = y;
  }
  return;
}


// --- SetGameObjectMyOnStateArrowTargetReached  @0064a774  body=50  c=0/4 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrAsg


/* DWS-native: procedure SetGameObjectMyOnStateArrowTargetReached(const state: String) */

void __stdcall SetGameObjectMyOnStateArrowTargetReached(char *state)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    _System_LStrAsg(*(int *)(iVar2 + 0xcc) + 0xe0,state);
  }
  return;
}


// --- SetGameObjectMyOnStateCollectingPointReached  @0064cc90  body=45  c=0/4 ---
//   callees: FUN_007d208c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyOnStateCollectingPointReached(const state: String) */

void __stdcall SetGameObjectMyOnStateCollectingPointReached(char *state)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    FUN_007d208c(*(undefined4 *)(iVar2 + 0xcc),state);
  }
  return;
}


// --- SetGameObjectMyOnStateDirectionReached  @0064a690  body=50  c=0/4 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrAsg


/* DWS-native: procedure SetGameObjectMyOnStateDirectionReached(const state: String) */

void __stdcall SetGameObjectMyOnStateDirectionReached(char *state)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    _System_LStrAsg(*(int *)(iVar2 + 0xcc) + 0x98,state);
  }
  return;
}


// --- SetGameObjectMyOnStateDistanceToPoint  @0064a0bc  body=70  c=0/4 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrAsg


/* DWS-native: procedure SetGameObjectMyOnStateDistanceToPoint(const state: String; distance: Float)
    */

void __stdcall SetGameObjectMyOnStateDistanceToPoint(char *state,float distance)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    _System_LStrAsg(*(int *)(iVar2 + 0xcc) + 100,state);
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    *(float *)(*(int *)(iVar2 + 0xcc) + 0x54) = distance;
  }
  return;
}


// --- SetGameObjectMyOnStateEndCyclesReached  @00649f00  body=45  c=0/4 ---
//   callees: FUN_0086f3f8, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyOnStateEndCyclesReached(const state: String) */

void __stdcall SetGameObjectMyOnStateEndCyclesReached(char *state)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    FUN_0086f3f8(*(undefined4 *)(iVar2 + 0xd4),state);
  }
  return;
}


// --- SetGameObjectMyOnStateEndFrameReached  @00649730  body=39  c=0/4 ---
//   callees: FUN_007d05a4, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyOnStateEndFrameReached(const state: String) */

void __stdcall SetGameObjectMyOnStateEndFrameReached(char *state)

{
  char cVar1;
  undefined1 uVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    uVar2 = GetCurrentExecutionTarget();
    FUN_007d05a4(uVar2,state);
  }
  return;
}


// --- SetGameObjectMyOnStateEndPointReached  @00649994  body=45  c=0/4 ---
//   callees: FUN_007d2070, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyOnStateEndPointReached(const state: String) */

void __stdcall SetGameObjectMyOnStateEndPointReached(char *state)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    FUN_007d2070(*(undefined4 *)(iVar2 + 0xcc),state);
  }
  return;
}


// --- SetGameObjectMyOnStateFBEndCyclesReached  @0064c604  body=45  c=0/4 ---
//   callees: FUN_0086f448, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyOnStateFBEndCyclesReached(const state: String) */

void __stdcall SetGameObjectMyOnStateFBEndCyclesReached(char *state)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    FUN_0086f448(*(undefined4 *)(iVar2 + 0xd4),state);
  }
  return;
}


// --- SetGameObjectMyOnStateFrameChanged  @00649674  body=39  c=0/4 ---
//   callees: FUN_007d0570, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyOnStateFrameChanged(const state: String) */

void __stdcall SetGameObjectMyOnStateFrameChanged(char *state)

{
  char cVar1;
  undefined1 uVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    uVar2 = GetCurrentExecutionTarget();
    FUN_007d0570(uVar2,state);
  }
  return;
}


// --- SetGameObjectMyOnStateObservationTargetReached  @0064ad10  body=50  c=0/4 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrAsg


/* DWS-native: procedure SetGameObjectMyOnStateObservationTargetReached(const state: String) */

void __stdcall SetGameObjectMyOnStateObservationTargetReached(char *state)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    _System_LStrAsg(*(int *)(iVar2 + 0xcc) + 0x98,state);
  }
  return;
}


// --- SetGameObjectMyOnStatePointChanged  @006498c0  body=48  c=0/4 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrAsg


/* DWS-native: procedure SetGameObjectMyOnStatePointChanged(const state: String) */

void __stdcall SetGameObjectMyOnStatePointChanged(char *state)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    _System_LStrAsg(*(int *)(iVar2 + 0xcc) + 0x58,state);
  }
  return;
}


// --- SetGameObjectMyOnStateStartCyclesReached  @00649fd4  body=45  c=0/4 ---
//   callees: FUN_0086f420, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyOnStateStartCyclesReached(const state: String) */

void __stdcall SetGameObjectMyOnStateStartCyclesReached(char *state)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    FUN_0086f420(*(undefined4 *)(iVar2 + 0xd4),state);
  }
  return;
}


// --- SetGameObjectMyOnStateStartFrameReached  @006497ec  body=39  c=0/4 ---
//   callees: FUN_007d05d8, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyOnStateStartFrameReached(const state: String) */

void __stdcall SetGameObjectMyOnStateStartFrameReached(char *state)

{
  char cVar1;
  undefined1 uVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    uVar2 = GetCurrentExecutionTarget();
    FUN_007d05d8(uVar2,state);
  }
  return;
}


// --- SetGameObjectMyOnStateStartPointReached  @00649a70  body=48  c=0/4 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_LStrAsg


/* DWS-native: procedure SetGameObjectMyOnStateStartPointReached(const state: String) */

void __stdcall SetGameObjectMyOnStateStartPointReached(char *state)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    _System_LStrAsg(*(int *)(iVar2 + 0xcc) + 0x60,state);
  }
  return;
}


// --- SetGameObjectMyPicked  @0064af0c  body=248  c=0/5 ---
//   callees: FUN_0075e72c, FUN_0075e734, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyPicked(picked: Boolean) */

void __stdcall SetGameObjectMyPicked(bool picked)

{
  int *piVar1;
  char cVar2;
  int iVar3;
  undefined4 uVar4;
  
  GetDMScriptRoot();
  cVar2 = IsCurrentExecutionTargetGameObject();
  if (cVar2 != '\0') {
    GetDMScriptRoot();
    iVar3 = GetCurrentExecutionTarget();
    *(bool *)(iVar3 + 0x150) = picked;
    if (picked) {
      iVar3 = GetDMScriptRoot();
      if (*(int *)(*(int *)(iVar3 + 0x4c) + 100) != 0) {
        GetDMScriptRoot();
        uVar4 = GetCurrentExecutionTarget();
        iVar3 = GetDMScriptRoot();
        piVar1 = *(int **)(*(int *)(*(int *)(iVar3 + 0x4c) + 100) + 0x164);
        (**(code **)(*piVar1 + 4))(piVar1,uVar4);
      }
      iVar3 = GetDMScriptRoot();
      if (*(int *)(*(int *)(iVar3 + 0x4c) + 0x68) != 0) {
        GetDMScriptRoot();
        uVar4 = GetCurrentExecutionTarget();
        iVar3 = GetDMScriptRoot();
        FUN_0075e72c(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x68) + 0xf0),uVar4);
      }
    }
    else {
      iVar3 = GetDMScriptRoot();
      if (*(int *)(*(int *)(iVar3 + 0x4c) + 100) != 0) {
        GetDMScriptRoot();
        uVar4 = GetCurrentExecutionTarget();
        iVar3 = GetDMScriptRoot();
        piVar1 = *(int **)(*(int *)(*(int *)(iVar3 + 0x4c) + 100) + 0x164);
        (**(code **)(*piVar1 + 8))(piVar1,uVar4);
      }
      iVar3 = GetDMScriptRoot();
      if (*(int *)(*(int *)(iVar3 + 0x4c) + 0x68) != 0) {
        GetDMScriptRoot();
        uVar4 = GetCurrentExecutionTarget();
        iVar3 = GetDMScriptRoot();
        FUN_0075e734(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x68) + 0xf0),uVar4);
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
  char cVar1;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
    FUN_004cb1b4();
  }
  return;
}


// --- SetGameObjectMyPlayableObject  @0064ace8  body=39  c=0/4 ---
//   callees: FUN_007c7ed8, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyPlayableObject(playableobject: Boolean) */

void __stdcall SetGameObjectMyPlayableObject(bool playableobject)

{
  char cVar1;
  undefined1 uVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    uVar2 = GetCurrentExecutionTarget();
    FUN_007c7ed8(uVar2,playableobject);
  }
  return;
}


// --- SetGameObjectMyPlayerName  @00648600  body=39  c=0/4 ---
//   callees: FUN_007c7e30, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyPlayerName(const newplayername: String) */

void __stdcall SetGameObjectMyPlayerName(char *newplayername)

{
  char cVar1;
  undefined1 uVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    uVar2 = GetCurrentExecutionTarget();
    FUN_007c7e30(uVar2,newplayername);
  }
  return;
}


// --- SetGameObjectMyPosition  @00646e4c  body=144  c=0/4 ---
//   callees: FUN_004c9f24, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyPosition(x: Float; y: Float; z: Float) */

void __stdcall SetGameObjectMyPosition(float x,float y,float z)

{
  undefined4 uVar1;
  char cVar2;
  int iVar3;
  int *piVar4;
  
  GetDMScriptRoot();
  cVar2 = IsCurrentExecutionTargetGameObject();
  if (cVar2 != '\0') {
    GetDMScriptRoot();
    iVar3 = GetCurrentExecutionTarget();
    *(float *)(*(int *)(iVar3 + 0x44) + 0x1c) = x;
    GetDMScriptRoot();
    iVar3 = GetCurrentExecutionTarget();
    *(float *)(*(int *)(iVar3 + 0x44) + 0x20) = y;
    GetDMScriptRoot();
    iVar3 = GetCurrentExecutionTarget();
    *(float *)(*(int *)(iVar3 + 0x44) + 0x24) = z;
    GetDMScriptRoot();
    piVar4 = (int *)GetCurrentExecutionTarget();
    (**(code **)(*piVar4 + 0xa8))();
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
    FUN_004c9f24();
    GetDMScriptRoot();
    iVar3 = GetCurrentExecutionTarget();
    uVar1 = *(undefined4 *)(iVar3 + 0x44);
    GetDMScriptRoot();
    piVar4 = (int *)GetCurrentExecutionTarget();
    (**(code **)(*piVar4 + 0xa4))(piVar4,uVar1);
  }
  return;
}


// --- SetGameObjectMyRayCastNormalizeFrameChanged  @00650a28  body=93  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyRayCastNormalizeFrameChanged(mode: Boolean) */

void __stdcall SetGameObjectMyRayCastNormalizeFrameChanged(bool mode)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    if (mode) {
      GetDMScriptRoot();
      uVar2 = GetCurrentExecutionTarget();
      GetDMScriptRoot();
      iVar3 = GetCurrentExecutionTarget();
      *(undefined4 *)(iVar3 + 0x114) = uVar2;
      *(code **)(iVar3 + 0x110) = FUN_007cf4dc;
    }
    else {
      GetDMScriptRoot();
      iVar3 = GetCurrentExecutionTarget();
      *(undefined4 *)(iVar3 + 0x110) = 0;
      *(undefined4 *)(iVar3 + 0x114) = 0;
    }
  }
  return;
}


// --- SetGameObjectMyRollAngle  @006474fc  body=39  c=0/4 ---
//   callees: FUN_004cb374, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyRollAngle(rollangle: Float) */

void __stdcall SetGameObjectMyRollAngle(float rollangle)

{
  char cVar1;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
    FUN_004cb374();
  }
  return;
}


// --- SetGameObjectMyRotatingTargetCoords  @00649480  body=87  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyRotatingTargetCoords(x: Float; y: Float; z: Float) */

void __stdcall SetGameObjectMyRotatingTargetCoords(float x,float y,float z)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    iVar2 = *(int *)(iVar2 + 0xcc);
    *(float *)(iVar2 + 0x8c) = x;
    *(float *)(iVar2 + 0x90) = y;
    *(float *)(iVar2 + 0x94) = z;
  }
  return;
}


// --- SetGameObjectMyRotatingTargetVector  @00649344  body=87  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyRotatingTargetVector(x: Float; y: Float; z: Float) */

void __stdcall SetGameObjectMyRotatingTargetVector(float x,float y,float z)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    iVar2 = *(int *)(iVar2 + 0xcc);
    *(float *)(iVar2 + 0x80) = x;
    *(float *)(iVar2 + 0x84) = y;
    *(float *)(iVar2 + 0x88) = z;
  }
  return;
}


// --- SetGameObjectMyRuleCollidedExecEn  @0064deac  body=75  c=0/6 ---
//   callees: FUN_007d031c, FUN_007d0344, FUN_007d0370, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyRuleCollidedExecEn(cerq: Integer; fov: Float;
   bignoremovemode: Boolean) */

void __stdcall SetGameObjectMyRuleCollidedExecEn(int cerq,float fov,bool bignoremovemode)

{
  char cVar1;
  undefined1 uVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    uVar2 = GetCurrentExecutionTarget();
    FUN_007d031c(uVar2,(undefined1)cerq);
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
    FUN_007d0344();
    GetDMScriptRoot();
    uVar2 = GetCurrentExecutionTarget();
    FUN_007d0370(uVar2,bignoremovemode);
  }
  return;
}


// --- SetGameObjectMyRuleCollidedExecFr  @0064de60  body=75  c=0/6 ---
//   callees: FUN_007d02a8, FUN_007d02d0, FUN_007d02fc, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyRuleCollidedExecFr(cerq: Integer; fov: Float;
   bignoremovemode: Boolean) */

void __stdcall SetGameObjectMyRuleCollidedExecFr(int cerq,float fov,bool bignoremovemode)

{
  char cVar1;
  undefined1 uVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    uVar2 = GetCurrentExecutionTarget();
    FUN_007d02a8(uVar2,(undefined1)cerq);
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
    FUN_007d02d0();
    GetDMScriptRoot();
    uVar2 = GetCurrentExecutionTarget();
    FUN_007d02fc(uVar2,bignoremovemode);
  }
  return;
}


// --- SetGameObjectMyRuleCollidedExecNl  @0064def8  body=75  c=0/6 ---
//   callees: FUN_007d0390, FUN_007d03b8, FUN_007d03e4, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyRuleCollidedExecNl(cerq: Integer; fov: Float;
   bignoremovemode: Boolean) */

void __stdcall SetGameObjectMyRuleCollidedExecNl(int cerq,float fov,bool bignoremovemode)

{
  char cVar1;
  undefined1 uVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    uVar2 = GetCurrentExecutionTarget();
    FUN_007d0390(uVar2,(undefined1)cerq);
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
    FUN_007d03b8();
    GetDMScriptRoot();
    uVar2 = GetCurrentExecutionTarget();
    FUN_007d03e4(uVar2,bignoremovemode);
  }
  return;
}


// --- SetGameObjectMyRuleUnCollidedExecEn  @0064e044  body=75  c=0/6 ---
//   callees: FUN_007d0498, FUN_007d04c0, FUN_007d04ec, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyRuleUnCollidedExecEn(cerq: Integer; fov: Float;
   bignoremovemode: Boolean) */

void __stdcall SetGameObjectMyRuleUnCollidedExecEn(int cerq,float fov,bool bignoremovemode)

{
  char cVar1;
  undefined1 uVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    uVar2 = GetCurrentExecutionTarget();
    FUN_007d0498(uVar2,(undefined1)cerq);
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
    FUN_007d04c0();
    GetDMScriptRoot();
    uVar2 = GetCurrentExecutionTarget();
    FUN_007d04ec(uVar2,bignoremovemode);
  }
  return;
}


// --- SetGameObjectMyRuleUnCollidedExecFr  @0064dff8  body=75  c=0/6 ---
//   callees: FUN_007d0404, FUN_007d042c, FUN_007d0458, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyRuleUnCollidedExecFr(cerq: Integer; fov: Float;
   bignoremovemode: Boolean) */

void __stdcall SetGameObjectMyRuleUnCollidedExecFr(int cerq,float fov,bool bignoremovemode)

{
  char cVar1;
  undefined1 uVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    uVar2 = GetCurrentExecutionTarget();
    FUN_007d0404(uVar2,(undefined1)cerq);
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
    FUN_007d042c();
    GetDMScriptRoot();
    uVar2 = GetCurrentExecutionTarget();
    FUN_007d0458(uVar2,bignoremovemode);
  }
  return;
}


// --- SetGameObjectMyRuleUnCollidedExecNl  @0064e090  body=75  c=0/6 ---
//   callees: FUN_007d050c, FUN_007d0534, FUN_007d0560, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyRuleUnCollidedExecNl(cerq: Integer; fov: Float;
   bignoremovemode: Boolean) */

void __stdcall SetGameObjectMyRuleUnCollidedExecNl(int cerq,float fov,bool bignoremovemode)

{
  char cVar1;
  undefined1 uVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    uVar2 = GetCurrentExecutionTarget();
    FUN_007d050c(uVar2,(undefined1)cerq);
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
    FUN_007d0534();
    GetDMScriptRoot();
    uVar2 = GetCurrentExecutionTarget();
    FUN_007d0560(uVar2,bignoremovemode);
  }
  return;
}


// --- SetGameObjectMyScale  @0064770c  body=48  c=0/4 ---
//   callees: FUN_00890c10, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyScale(x: Float; y: Float; z: Float) */

void __stdcall SetGameObjectMyScale(float x,float y,float z)

{
  char cVar1;
  int iVar2;
  undefined4 extraout_ECX;
  undefined4 extraout_EDX;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    FUN_00890c10(*(undefined4 *)(iVar2 + 0x50),extraout_EDX,extraout_ECX,z,y,x);
  }
  return;
}


// --- SetGameObjectMyStateMachineActive  @006461d4  body=39  c=0/4 ---
//   callees: FUN_007c3338, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyStateMachineActive(active: Boolean) */

void __stdcall SetGameObjectMyStateMachineActive(bool active)

{
  char cVar1;
  undefined1 uVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    uVar2 = GetCurrentExecutionTarget();
    FUN_007c3338(uVar2,active);
  }
  return;
}


// --- SetGameObjectMyStateMachineInterval  @00648024  body=39  c=0/4 ---
//   callees: FUN_007c33e0, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyStateMachineInterval(interval: Integer) */

void __stdcall SetGameObjectMyStateMachineInterval(int interval)

{
  char cVar1;
  undefined1 uVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    uVar2 = GetCurrentExecutionTarget();
    FUN_007c33e0(uVar2,interval);
  }
  return;
}


// --- SetGameObjectMyStateTargetPosition  @00647f60  body=63  c=0/5 ---
//   callees: FUN_004a2144, FUN_007ca574, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyStateTargetPosition(x: Float; y: Float; z: Float) */

void __stdcall SetGameObjectMyStateTargetPosition(float x,float y,float z)

{
  char cVar1;
  undefined4 uVar2;
  undefined1 local_10 [12];
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    FUN_004a2144(local_10);
    GetDMScriptRoot();
    uVar2 = GetCurrentExecutionTarget();
    FUN_007ca574(uVar2,local_10);
  }
  return;
}


// --- SetGameObjectMyStatesTag  @0064ef8c  body=39  c=0/4 ---
//   callees: FUN_007cee7c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyStatesTag(astatestag: Integer) */

void __stdcall SetGameObjectMyStatesTag(int astatestag)

{
  char cVar1;
  undefined1 uVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    uVar2 = GetCurrentExecutionTarget();
    FUN_007cee7c(uVar2,astatestag);
  }
  return;
}


// --- SetGameObjectMyStatesTagDirect  @0064efd4  body=40  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyStatesTagDirect(statestag: Integer) */

void __stdcall SetGameObjectMyStatesTagDirect(int statestag)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    *(int *)(iVar2 + 0x188) = statestag;
  }
  return;
}


// --- SetGameObjectMyStatesTagForceUpdate  @0064f100  body=55  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyStatesTagForceUpdate */

void __stdcall SetGameObjectMyStatesTagForceUpdate(void)

{
  byte bVar1;
  char cVar2;
  int iVar3;
  
  GetDMScriptRoot();
  cVar2 = IsCurrentExecutionTargetGameObject();
  if (cVar2 != '\0') {
    GetDMScriptRoot();
    iVar3 = GetCurrentExecutionTarget();
    bVar1 = *(byte *)(iVar3 + 400);
    GetDMScriptRoot();
    iVar3 = GetCurrentExecutionTarget();
    *(byte *)(iVar3 + 400) = bVar1 | 8;
  }
  return;
}


// --- SetGameObjectMyTargetObjectByHandle  @00648c24  body=84  c=0/4 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectMyTargetObjectByHandle(gohandle: Integer) */

void __stdcall SetGameObjectMyTargetObjectByHandle(int gohandle)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    uVar2 = GetDMScriptRoot();
    iVar3 = ValidateGameObjectHandle(uVar2,gohandle);
    if (iVar3 == 0) {
      GetDMScriptRoot();
      iVar3 = GetCurrentExecutionTarget();
      *(undefined4 *)(*(int *)(iVar3 + 0xcc) + 0x78) = 0;
    }
    else {
      GetDMScriptRoot();
      iVar4 = GetCurrentExecutionTarget();
      *(int *)(*(int *)(iVar4 + 0xcc) + 0x78) = iVar3;
    }
  }
  return;
}


// --- SetGameObjectMyTargetRotatingMode  @00648cac  body=52  c=0/5 ---
//   callees: FUN_007d2788, FUN_008470d4, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyTargetRotatingMode(const rotatingmode: String) */

void __stdcall SetGameObjectMyTargetRotatingMode(char *rotatingmode)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    uVar2 = FUN_008470d4(rotatingmode);
    GetDMScriptRoot();
    iVar3 = GetCurrentExecutionTarget();
    FUN_007d2788(*(undefined4 *)(iVar3 + 0xcc),uVar2);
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
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    _System_LStrAsg(*(int *)(iVar2 + 0xcc) + 0x4c,animationnamemove);
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    _System_LStrAsg(*(int *)(iVar2 + 0xcc) + 0x50,animationnamestand);
  }
  return;
}


// --- SetGameObjectMyTrackPointCurrentPointIndex  @006463b4  body=45  c=0/4 ---
//   callees: FUN_007d1d34, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyTrackPointCurrentPointIndex(currentpointindex: Integer) */

void __stdcall SetGameObjectMyTrackPointCurrentPointIndex(int currentpointindex)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    FUN_007d1d34(*(undefined4 *)(iVar2 + 0xcc),currentpointindex);
  }
  return;
}


// --- SetGameObjectMyTrackPointMoveStep  @0064789c  body=45  c=0/4 ---
//   callees: FUN_007d5cf4, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyTrackPointMoveStep(movestep: Float) */

void __stdcall SetGameObjectMyTrackPointMoveStep(float movestep)

{
  char cVar1;
  int iVar2;
  undefined4 extraout_ECX;
  undefined4 extraout_EDX;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    FUN_007d5cf4(*(undefined4 *)(iVar2 + 0xcc),extraout_EDX,extraout_ECX,movestep);
  }
  return;
}


// --- SetGameObjectMyTrackPointMoveStepInterval  @0064780c  body=43  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyTrackPointMoveStepInterval(movestepinterval: Integer) */

void __stdcall SetGameObjectMyTrackPointMoveStepInterval(int movestepinterval)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    *(int *)(*(int *)(iVar2 + 0xcc) + 0x2c) = movestepinterval;
  }
  return;
}


// --- SetGameObjectMyTrackPointMovementMode  @006462fc  body=52  c=0/5 ---
//   callees: FUN_007d1aa0, FUN_0084709c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyTrackPointMovementMode(const movementmode: String) */

void __stdcall SetGameObjectMyTrackPointMovementMode(char *movementmode)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    uVar2 = FUN_0084709c(movementmode);
    GetDMScriptRoot();
    iVar3 = GetCurrentExecutionTarget();
    FUN_007d1aa0(*(undefined4 *)(iVar3 + 0xcc),uVar2);
  }
  return;
}


// --- SetGameObjectMyTrackPointSkipEpsilon  @00657488  body=46  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyTrackPointSkipEpsilon(const val: Float) */

void __stdcall SetGameObjectMyTrackPointSkipEpsilon(float val)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    *(float *)(*(int *)(iVar2 + 0xcc) + 0x170) = val;
  }
  return;
}


// --- SetGameObjectMyTrackPointSkipFactor  @006573c8  body=46  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyTrackPointSkipFactor(const val: Float) */

void __stdcall SetGameObjectMyTrackPointSkipFactor(float val)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    *(float *)(*(int *)(iVar2 + 0xcc) + 0x16c) = val;
  }
  return;
}


// --- SetGameObjectMyTrackPointSkipPoints  @00657314  body=46  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyTrackPointSkipPoints(const val: Boolean) */

void __stdcall SetGameObjectMyTrackPointSkipPoints(bool val)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    *(bool *)(*(int *)(iVar2 + 0xcc) + 0x168) = val;
  }
  return;
}


// --- SetGameObjectMyTrackPointSkipQuadTree  @0065753c  body=46  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyTrackPointSkipQuadTree(const val: Integer) */

void __stdcall SetGameObjectMyTrackPointSkipQuadTree(int val)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    *(int *)(*(int *)(iVar2 + 0xcc) + 0x174) = val;
  }
  return;
}


// --- SetGameObjectMyTrackPointTurnStep  @006479f8  body=43  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyTrackPointTurnStep(turnstep: Float) */

void __stdcall SetGameObjectMyTrackPointTurnStep(float turnstep)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    *(float *)(*(int *)(iVar2 + 0xcc) + 0x38) = turnstep;
  }
  return;
}


// --- SetGameObjectMyTrackPointTurnStepInterval  @00647944  body=43  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyTrackPointTurnStepInterval(turnstepinterval: Integer) */

void __stdcall SetGameObjectMyTrackPointTurnStepInterval(int turnstepinterval)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    *(int *)(*(int *)(iVar2 + 0xcc) + 0x34) = turnstepinterval;
  }
  return;
}


// --- SetGameObjectMyTrackPointUseAnimationCycles  @006465e8  body=82  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyTrackPointUseAnimationCycles(useanimationcycles: Boolean) */

void __stdcall SetGameObjectMyTrackPointUseAnimationCycles(bool useanimationcycles)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    if (useanimationcycles) {
      *(byte *)(*(int *)(iVar2 + 0xcc) + 0x49) = *(byte *)(*(int *)(iVar2 + 0xcc) + 0x49) | 1;
    }
    else {
      *(byte *)(*(int *)(iVar2 + 0xcc) + 0x49) = *(byte *)(*(int *)(iVar2 + 0xcc) + 0x49) & 0xfe;
    }
  }
  return;
}


// --- SetGameObjectMyTurnAngle  @006475a4  body=39  c=0/4 ---
//   callees: FUN_004cb524, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyTurnAngle(turnangle: Float) */

void __stdcall SetGameObjectMyTurnAngle(float turnangle)

{
  char cVar1;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
    FUN_004cb524();
  }
  return;
}


// --- SetGameObjectMyUncollidedStateName  @0064d454  body=39  c=0/4 ---
//   callees: FUN_007ce4cc, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyUncollidedStateName(const statename: String) */

void __stdcall SetGameObjectMyUncollidedStateName(char *statename)

{
  char cVar1;
  undefined1 uVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    uVar2 = GetCurrentExecutionTarget();
    FUN_007ce4cc(uVar2,statename);
  }
  return;
}


// --- SetGameObjectMyUniform1f  @00651610  body=202  c=0/8 ---
//   callees: FUN_004c9d70, FUN_004c9d90, FUN_00858db0, FUN_008590e0, FUN_00859110, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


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
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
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


// --- SetGameObjectMyUniform4f  @006517ac  body=222  c=0/9 ---
//   callees: FUN_004a21e8, FUN_004c9d70, FUN_004c9d90, FUN_00858dd4, FUN_008590e0, FUN_00859110, GetCurrentExecutionTarget, GetDMScriptRoot, ... +1 more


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
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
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


// --- SetGameObjectMyValueInd  @0064d144  body=47  c=0/5 ---
//   callees: FUN_007c32ec, FUN_0086422c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyValueInd(index: Integer; const value: String) */

void __stdcall SetGameObjectMyValueInd(int index,char *value)

{
  char cVar1;
  undefined1 uVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
    uVar2 = FUN_007c32ec();
    FUN_0086422c(uVar2,index,value);
  }
  return;
}


// --- SetGameObjectMyVarsCount  @0064d5f0  body=44  c=0/5 ---
//   callees: FUN_007c32ec, FUN_008644b8, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyVarsCount(count: Integer) */

void __stdcall SetGameObjectMyVarsCount(int count)

{
  char cVar1;
  undefined1 uVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    GetCurrentExecutionTarget();
    uVar2 = FUN_007c32ec();
    FUN_008644b8(uVar2,count);
  }
  return;
}


// --- SetGameObjectMyVirtualDirection  @00648648  body=63  c=0/5 ---
//   callees: FUN_004a2144, FUN_007cc138, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyVirtualDirection(x: Float; y: Float; z: Float) */

void __stdcall SetGameObjectMyVirtualDirection(float x,float y,float z)

{
  char cVar1;
  undefined4 uVar2;
  undefined1 local_10 [12];
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    FUN_004a2144(local_10);
    GetDMScriptRoot();
    uVar2 = GetCurrentExecutionTarget();
    FUN_007cc138(uVar2,local_10);
  }
  return;
}


// --- SetGameObjectMyVirtualUp  @00647da0  body=80  c=0/4 ---
//   callees: FUN_004a2144, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyVirtualUp(x: Float; y: Float; z: Float) */

void __stdcall SetGameObjectMyVirtualUp(float x,float y,float z)

{
  char cVar1;
  int iVar2;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    FUN_004a2144(&local_10);
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    *(undefined4 *)(iVar2 + 0xdc) = local_10;
    *(undefined4 *)(iVar2 + 0xe0) = local_c;
    *(undefined4 *)(iVar2 + 0xe4) = local_8;
  }
  return;
}


// --- SetGameObjectMyVisible  @0064d804  body=39  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure SetGameObjectMyVisible(visible: Boolean) */

void __stdcall SetGameObjectMyVisible(bool visible)

{
  char cVar1;
  int *piVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetGameObject();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    piVar2 = (int *)GetCurrentExecutionTarget();
    (**(code **)(*piVar2 + 0x38))(piVar2,visible);
  }
  return;
}


