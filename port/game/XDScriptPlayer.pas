unit XDScriptPlayer;
{$I oc3.inc}

{ Script API of the players: the native unit XDScriptPlayer (code 0x0068B7D8..0x0069A70C). RegisterUnit
  (0x0068B7D8) registers 309 native functions with the script unit; the script engine calls each DScript*
  function (stdcall). Names of the functions are those of the game's Linux build; declarations are the strings the
  game registers. Translated from this repository's decomp/ recovery and the disassembly of the game binary.
  PORT: script handles are object references kept in a script Integer, exactly as in the 32-bit original
  (HandleOf; the owning units convert a handle back). Quirks of the original (missing nil tests, results left
  undefined) are kept and marked. }

interface

uses Classes, SysUtils, dsUnit;

function RegisterUnit(AUnit: TDSUnit): Boolean;
function Sub_0068B7D8(AUnit: TDSUnit): Boolean; inline;

function DScriptGetPlayerEnabled(const playername: AnsiString): Boolean; stdcall;
procedure DScriptSetPlayerEnabled(const playername: AnsiString; enabled: Boolean); stdcall;
function DScriptGetPlayerStatic(const playername: AnsiString): Boolean; stdcall;
procedure DScriptSetPlayerStatic(const playername: AnsiString; Static: Boolean); stdcall;
procedure DScriptSetPlayerValueByHandle(plhandle: Integer; const key: AnsiString; const value: AnsiString); stdcall;
function DScriptGetPlayerValueByHandle(plhandle: Integer; const key: AnsiString): AnsiString; stdcall;
procedure DScriptSetPlayerIntValueByHandle(plhandle: Integer; const key: AnsiString; value: Integer); stdcall;
function DScriptGetPlayerIntValueByHandle(plhandle: Integer; const key: AnsiString): Integer; stdcall;
procedure DScriptSetPlayerFloatValueByHandle(plhandle: Integer; const key: AnsiString; value: Single); stdcall;
function DScriptGetPlayerFloatValueByHandle(plhandle: Integer; const key: AnsiString): Single; stdcall;
function DScriptGetPlayerBoolValueByHandle(plhandle: Integer; const key: AnsiString): Boolean; stdcall;
procedure DScriptSetPlayerBoolValueByHandle(plhandle: Integer; const key: AnsiString; value: Boolean); stdcall;
procedure DScriptSetPlayerValueIndByHandle(plhandle: Integer; index: Integer; const value: AnsiString); stdcall;
function DScriptGetPlayerValueIndByHandle(plhandle: Integer; index: Integer): AnsiString; stdcall;
function DScriptGetPlayerIntValueIndByHandle(plhandle: Integer; index: Integer): Integer; stdcall;
procedure DScriptSetPlayerIntValueIndByHandle(plhandle: Integer; index: Integer; value: Integer); stdcall;
function DScriptGetPlayerFloatValueIndByHandle(plhandle: Integer; index: Integer): Single; stdcall;
procedure DScriptSetPlayerFloatValueIndByHandle(plhandle: Integer; index: Integer; value: Single); stdcall;
function DScriptGetPlayerBoolValueIndByHandle(plhandle: Integer; index: Integer): Boolean; stdcall;
procedure DScriptSetPlayerBoolValueIndByHandle(plhandle: Integer; index: Integer; value: Boolean); stdcall;
procedure DScriptPlayerExecuteStateByHandle(plhandle: Integer; const state: AnsiString); stdcall;
function DScriptGetPlayerControlMode(const playername: AnsiString): AnsiString; stdcall;
procedure DScriptSetPlayerControlMode(const playername: AnsiString; const controlmode: AnsiString); stdcall;
function DScriptGetPlayerControlModeByHandle(plhandle: Integer): AnsiString; stdcall;
procedure DScriptSetPlayerControlModeByHandle(plhandle: Integer; const controlmode: AnsiString); stdcall;
function DScriptGetPlayerControlModeIntByHandle(plhandle: Integer): Integer; stdcall;
procedure DScriptSetPlayerControlModeIntByHandle(plhandle: Integer; controlmode: Integer); stdcall;
procedure DScriptPlayerGameObjectsSwitchToState(const playername: AnsiString; const statename: AnsiString); stdcall;
procedure DScriptPlayerGameObjectByBaseNameSwitchToState(const playername: AnsiString; const basename: AnsiString; const statename: AnsiString); stdcall;
function DScriptGetPlayerCountOfGameObjects(const playername: AnsiString): Integer; stdcall;
function DScriptCreatePlayerGameObject(const playername: AnsiString; const racename: AnsiString; const basename: AnsiString; positionx: Single; positiony: Single; positionz: Single): AnsiString; stdcall;
function DScriptGetPlayerNameByIndex(playerindex: Integer): AnsiString; stdcall;
procedure DScriptSetPlayerNameByIndex(playerindex: Integer; const newplayername: AnsiString); stdcall;
function DScriptGetPlayerHandleByIndex(playerindex: Integer): Integer; stdcall;
function DScriptGetPlayerControlModeByIndex(playerindex: Integer): AnsiString; stdcall;
function DScriptGetCountOfPlayers: Integer; stdcall;
function DScriptGetPlayerNameByControlMode(const controlmode: AnsiString): AnsiString; stdcall;
function DScriptGetPlayerNameInterfaceIO: AnsiString; stdcall;
function DScriptGetPlayerHandleInterfaceIO: Integer; stdcall;
function DScriptGetPlayerIndexInterfaceIO: Integer; stdcall;
procedure DScriptSetPlayerHandleInterfaceIO(const plhandle: Integer); stdcall;
function DScriptCreatePlayer(const playername, racename, controlmode: AnsiString): Integer; stdcall;
function DScriptCreatePlayerFirst(const playername, racename, controlmode: AnsiString): Integer; stdcall;
function DScriptCreatePlayerInsert(const playername, racename, controlmode: AnsiString; const index: Integer): Integer; stdcall;
procedure DScriptExchangePlayerIndex(const index1, index2: Integer); stdcall;
function DScriptCreatePlayerGameObject2(const playername: AnsiString; const racename: AnsiString; const basename: AnsiString; const meshname: AnsiString; const materialname: AnsiString; positionx: Single; positiony: Single; positionz: Single): AnsiString; stdcall;
procedure DScriptClearPlayers; stdcall;
function DScriptGetIsEnemyPlayers(const playername1: AnsiString; const playername2: AnsiString): Boolean; stdcall;
function DScriptGetIsFriendPlayers(const playername1: AnsiString; const playername2: AnsiString): Boolean; stdcall;
function DScriptGetIsFriendPlayersByHandle(playerhandle1: Integer; playerhandle2: Integer): Boolean; stdcall;
function DScriptGetIsEnemyPlayersByHandle(playerhandle1: Integer; playerhandle2: Integer): Boolean; stdcall;
function DScriptCreatePlayerGameObjectHandle(const playername: AnsiString; const racename: AnsiString; const basename: AnsiString; positionx: Single; positiony: Single; positionz: Single): Integer; stdcall;
function DScriptCreatePlayerGameObjectHandleByHandle(const playerhandle: Integer; const racename: AnsiString; const basename: AnsiString; positionx: Single; positiony: Single; positionz: Single): Integer; stdcall;
function DScriptGetCurrentPlayerName: AnsiString; stdcall;
function DScriptGetPlayerCountOfEnemyPlayers(const playername: AnsiString): Integer; stdcall;
function DScriptGetPlayerCountOfEnemyPlayersByHandle(playerhandle: Integer): Integer; stdcall;
function DScriptGetEnemyPlayerNameByIndex(const playername: AnsiString; index: Integer): AnsiString; stdcall;
function DScriptGetEnemyPlayerHandleByIndex(playerhandle: Integer; index: Integer): Integer; stdcall;
function DScriptGetPlayerCountOfFriendPlayersByHandle(playerhandle: Integer): Integer; stdcall;
function DScriptGetFriendPlayerHandleByIndex(playerhandle: Integer; index: Integer): Integer; stdcall;
function DScriptGetPlayerHandleByName(const playername: AnsiString): Integer; stdcall;
procedure DScriptSetPlayerStretchBrushRowsCount(plhandle: Integer; count: Integer); stdcall;
function DScriptGetPlayerStretchBrushRowsCount(plhandle: Integer): Integer; stdcall;
procedure DScriptSetPlayerStretchBrushRowPriority(plhandle: Integer; row: Integer; priority: Integer); stdcall;
procedure DScriptAddPlayerStretchBrushGroupHandle(grhandle: Integer); stdcall;
procedure DScriptSetPlayerStretchBrushGroupHandle(grhandle: Integer); stdcall;
procedure DScriptClearPlayerStretchBrushGroups(plhandle: Integer); stdcall;
procedure DScriptApplyPlayerStretchBrush(plhandle: Integer); stdcall;
procedure DScriptApplyGroupStretchBrush(grhandle: Integer); stdcall;
procedure DScriptSetPlayerStretchBrushCompleted(plhandle: Integer; value: Boolean); stdcall;
procedure DScriptPlayerStretchBrushRayTrace(plhandle: Integer); stdcall;
function DScriptGetPlayerStretchBrushGroupHandleByIndex(plhandle: Integer; index: Integer): Integer; stdcall;
function DScriptGetPlayerStretchBrushCompleted(plhandle: Integer): Boolean; stdcall;
function DScriptGetPlayerStretchBrushGroupsCount(plhandle: Integer): Integer; stdcall;
function DScriptGetPlayerStretchBrushGroupCols(grhandle: Integer): Integer; stdcall;
function DScriptGetPlayerStretchBrushGroupRows(grhandle: Integer): Integer; stdcall;
function DScriptGetPlayerStretchBrushGroupTargetAngle(grhandle: Integer): Single; stdcall;
function DScriptGetPlayerStretchBrushGroupTargetPositionX(grhandle: Integer): Single; stdcall;
function DScriptGetPlayerStretchBrushGroupTargetPositionY(grhandle: Integer): Single; stdcall;
procedure DScriptSetPlayerStretchBrushGroupCols(grhandle: Integer; cols: Integer); stdcall;
procedure DScriptSetPlayerStretchBrushGroupTargetAngle(grhandle: Integer; angle: Single); stdcall;
procedure DScriptSetPlayerStretchBrushGroupTargetPosition(grhandle: Integer; x: Single; z: Single); stdcall;
procedure DScriptSetPlayerStretchBrushGroupWallMode(grhandle: Integer; aval: Boolean); stdcall;
function DScriptGetPlayerStretchBrushGroupWallMode(grhandle: Integer): Boolean; stdcall;
procedure DScriptSetPlayerStretchBrushAdditiveMode(plhandle: Integer; aval: Boolean); stdcall;
function DScriptGetPlayerStretchBrushAdditiveMode(plhandle: Integer): Boolean; stdcall;
function DScriptProcessPlayerSLogicFrmClassicDefence(plhandle: Integer; posx: Single; posy: Single; usedirection: Boolean; dirx: Single; diry: Single): Boolean; stdcall;
function DScriptProcessPlayerSLogicFrmClassicAttack(plhandle: Integer; posx: Single; posy: Single; usedirection: Boolean; dirx: Single; diry: Single): Boolean; stdcall;
function DScriptProcessPlayerSLogicFrmDeepDefence(plhandle: Integer; posx: Single; posy: Single; usedirection: Boolean; dirx: Single; diry: Single): Boolean; stdcall;
function DScriptProcessPlayerSLogicFrmDeepAttack(plhandle: Integer; posx: Single; posy: Single; usedirection: Boolean; dirx: Single; diry: Single): Boolean; stdcall;
function DScriptProcessPlayerSLogicFrmRightFlankDefence(plhandle: Integer; posx: Single; posy: Single; usedirection: Boolean; dirx: Single; diry: Single): Boolean; stdcall;
function DScriptProcessPlayerSLogicFrmRightFlankAttack(plhandle: Integer; posx: Single; posy: Single; usedirection: Boolean; dirx: Single; diry: Single): Boolean; stdcall;
function DScriptProcessPlayerSLogicFrmLeftFlankDefence(plhandle: Integer; posx: Single; posy: Single; usedirection: Boolean; dirx: Single; diry: Single): Boolean; stdcall;
function DScriptProcessPlayerSLogicFrmLeftFlankAttack(plhandle: Integer; posx: Single; posy: Single; usedirection: Boolean; dirx: Single; diry: Single): Boolean; stdcall;
function DScriptProcessPlayerSLogicFrmLine(plhandle: Integer; posx: Single; posy: Single; usedirection: Boolean; dirx: Single; diry: Single): Boolean; stdcall;
function DScriptProcessPlayerSLogicFrmPoint(plhandle: Integer; posx: Single; posy: Single; usedirection: Boolean; dirx: Single; diry: Single): Boolean; stdcall;
function DScriptProcessPlayerSLogicFrmPointDot(plhandle: Integer; posx: Single; posy: Single): Boolean; stdcall;
function DScriptProcessPlayerSLogicFrmAntiCover(plhandle: Integer): Boolean; stdcall;
function DScriptProcessPlayerStretchBrushLogicLines(plhandle: Integer; fromx: Single; fromy: Single; tox: Single; toy: Single): Boolean; stdcall;
procedure DScriptProcessPlayerSLogicFrmRotate(plhandle: Integer; posx: Single; posy: Single; dirx: Single; diry: Single; changepos: Boolean); stdcall;
procedure DScriptSetPlayersStretchBrushesMinDistance(mindistance: Single); stdcall;
procedure DScriptPlayerCastCubes2d6ByHandle(playerhandle: Integer); stdcall;
function DScriptGetPlayerFirstCubeByHandle(playerhandle: Integer): Integer; stdcall;
function DScriptGetPlayerSecondCubeByHandle(playerhandle: Integer): Integer; stdcall;
function DScriptGetPlayerCubeRandomValue(playerhandle: Integer): Single; stdcall;
function DScriptGetPlayerGameObjectsCountByHandle(playerhandle: Integer): Integer; stdcall;
function DScriptGetPlayerNameByHandle(plhandle: Integer): AnsiString; stdcall;
function DScriptGetPlayerIndexByHandle(plhandle: Integer): Integer; stdcall;
procedure DScriptPlayerCalcGroupsInArmiesByHandle(plhandle: Integer; enemyarmies: Boolean); stdcall;
procedure DScriptPlayerCalcRectanglesInArmiesByHandle(plhandle: Integer; enemyarmies: Boolean); stdcall;
procedure DScriptPlayerCalcRectangleInArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean); stdcall;
procedure DScriptPlayerCalcRectanglesInArmiesExtByHandle(plhandle: Integer; enemyarmies: Boolean; usedirection: Boolean); stdcall;
procedure DScriptPlayerCalcRectangleInArmyExtByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; usedirection: Boolean); stdcall;
function DScriptGetPlayerArmyDistanceByHandle(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer): Single; stdcall;
function DScriptGetPlayerArmyRelativeQuarterByHandle(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer; fov: Single): Integer; stdcall;
function DScriptGetPlayerArmyRelativeQuarterToGroupByHandle(plhandle: Integer; armyindex: Integer; togrhandle: Integer; fov: Single; enemyarmy: Boolean): Integer; stdcall;
function DScriptGetPlayerArmyIndexOfNameByHandle(plhandle: Integer; const name: AnsiString; enemyarmy: Boolean): Integer; stdcall;
function DScriptGetPlayerArmyNameOfIndex(plhandle, armyindex: Integer; enemyarmy: Boolean): AnsiString; stdcall;
function DScriptGetPlayerArmiesCountByHandle(plhandle: Integer; enemyarmies: Boolean): Integer; stdcall;
function DScriptGetPlayerGroupsCountInArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean): Integer; stdcall;
function DScriptGetPlayerGRHandleInArmyByHandle(plhandle: Integer; armyindex: Integer; groupindex: Integer; enemyarmy: Boolean): Integer; stdcall;
procedure DScriptPlayerRemoveGroupFromArmyByHandle(plhandle: Integer; armyindex: Integer; groupindex: Integer; enemyarmy: Boolean); stdcall;
procedure DScriptGetPlayerArmyDirectionToArmyByHandle(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer; var dirx: Single; var diry: Single; var angle: Single); stdcall;
procedure DScriptGetPlayerArmyDirectionToGroupByHandle(plhandle: Integer; armyindex: Integer; togrhandle: Integer; enemyarmy: Boolean; var dirx: Single; var diry: Single; var angle: Single); stdcall;
procedure DScriptGetPlayerArmyPositionByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; var posx: Single; var posy: Single); stdcall;
function DScriptGetPlayerArmyWidthByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean): Single; stdcall;
function DScriptGetPlayerArmyHeightByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean): Single; stdcall;
procedure DScriptGetPlayerArmyDirectionByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; var dirx: Single; var diry: Single); stdcall;
function DScriptGetPlayerArmyValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const name: AnsiString): AnsiString; stdcall;
procedure DScriptSetPlayerArmyValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const name: AnsiString; const value: AnsiString); stdcall;
function DScriptGetPlayerArmyIntValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const name: AnsiString): Integer; stdcall;
procedure DScriptSetPlayerArmyIntValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const name: AnsiString; value: Integer); stdcall;
function DScriptGetPlayerArmyFloatValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const name: AnsiString): Single; stdcall;
procedure DScriptSetPlayerArmyFloatValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const name: AnsiString; value: Single); stdcall;
procedure DScriptSetPlayerArmyValueIndByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer; const value: AnsiString); stdcall;
function DScriptGetPlayerArmyValueIndByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer): AnsiString; stdcall;
function DScriptGetPlayerArmyIntValueIndByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer): Integer; stdcall;
procedure DScriptSetPlayerArmyIntValueIndByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer; value: Integer); stdcall;
function DScriptGetPlayerArmyFloatValueIndByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer): Single; stdcall;
procedure DScriptSetPlayerArmyFloatValueIndByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer; value: Single); stdcall;
function DScriptGetPlayerArmyDirectPathToArmy(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer): Boolean; stdcall;
function DScriptGetPlayerCurrentPlHandle: Integer; stdcall;
function DScriptGetPlayersInitialArmyDist: Single; stdcall;
procedure DScriptSetPlayersInitialArmyDist(value: Single); stdcall;
function DScriptGetPlayersDistKoef: Single; stdcall;
procedure DScriptSetPlayersDistKoef(value: Single); stdcall;
function DScriptGetPlayerGrHandle(const playername: AnsiString; const groupname: AnsiString): Integer; stdcall;
function DScriptGetPlayerGrHandleByHandle(const playerhandle: Integer; const groupname: AnsiString): Integer; stdcall;
procedure DScriptPlayerSaveCurrentArmiesRectanglesByHandle(plhandle: Integer; enemyarmies: Boolean); stdcall;
function DScriptGetPlayerArmiesCalcNeededByHandle(plhandle: Integer; enemyarmies: Boolean): Boolean; stdcall;
function DScriptGetPlayerArmyFrontCenterDistToArmyByHandle(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer): Single; stdcall;
procedure DScriptGetPlayerArmyFrontCenterByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; var posx: Single; var posz: Single); stdcall;
procedure DScriptGetPlayerArmyFrontCenterDirToArmyByHandle(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer; var dirx: Single; var diry: Single; var angle: Single); stdcall;
procedure DScriptPlayerRemoveArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean); stdcall;
function DScriptPlayerAddArmyByHandle(plhandle: Integer; enemyarmy: Boolean): Integer; stdcall;
function DScriptPlayerAddGroupToArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; grouphandle: Integer): Integer; stdcall;
procedure DScriptPlayerArmySetNameByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; name: AnsiString); stdcall;
procedure DScriptGetPlayerArmyDistAndDirToArmyByHandle(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer; var dist: Single; var dirx: Single; var diry: Single); stdcall;
function DScriptGetPlayerArmyDistToEnemyArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer): Single; stdcall;
function DScriptGetPlayerArmyRelativeQuarterToEnemyArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer; fov: Single): Integer; stdcall;
procedure DScriptGetPlayerArmyDirectionToEnemyArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer; var dirx: Single; var diry: Single; var angle: Single); stdcall;
function DScriptGetPlayerArmyDirectPathToEnemyArmy(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer): Boolean; stdcall;
function DScriptGetPlayerArmyFrontCenterDistToEnemyArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer): Single; stdcall;
procedure DScriptGetPlayerArmyFrontCenterDirToEnemyArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer; var dirx: Single; var diry: Single; var angle: Single); stdcall;
procedure DScriptGetPlayerArmyDistAndDirToEnemyArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer; var dist: Single; var dirx: Single; var diry: Single); stdcall;
procedure DScriptSetPlayerArmyStretchPosByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; posx: Single; posz: Single); stdcall;
procedure DScriptGetPlayerArmyStretchPosByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; var posx: Single; var posz: Single); stdcall;
procedure DScriptGetPlayerArmyStretchPosDistAndDirToArmy(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer; dist: Single; dirx: Single; diry: Single); stdcall;
procedure DScriptGetPlayerArmyStretchPosDistAndDirToEnemyArmy(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer; var dist: Single; var dirx: Single; var diry: Single); stdcall;
function DScriptGetPlayersLogicPointMaxDistance: Single; stdcall;
function DScriptPlayerArmyCheckLineToEnemyArmy(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer): Boolean; stdcall;
function DScriptPlayerArmyCheckLineToPoint(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; x, y: Single): Boolean; stdcall;
function DScriptPlayerArmyCheckLinePointToPoint(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; x1, y1, x2, y2: Single): Boolean; stdcall;
function DScriptPlayerArmyTestLineToEnemyArmy(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer; var resx, resy: Single): Boolean; stdcall;
function DScriptPlayerArmyTestLineToPoint(plhandle: Integer; armyindex: Integer; x, y: Single; var resx, resy: Single): Boolean; stdcall;
function DScriptPlayerArmyGroupSideLeftRight(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; groupindex: Integer): Integer; stdcall;
procedure DScriptSetPlayersLogicPointMaxDistance(amaxdistance: Single); stdcall;
function DScriptGetPlayersLogicPointMaxAngle: Single; stdcall;
procedure DScriptSetPlayersLogicPointMaxAngle(amaxangle: Single); stdcall;
procedure DScriptDeletePlayerByHandle(plhandle: Integer); stdcall;
procedure DScriptAddPlayerEnemyPlayerByHandle(plhandle, enemyplhandle: Integer); stdcall;
procedure DScriptAddPlayerFriendPlayerByHandle(plhandle, friendplhandle: Integer); stdcall;
procedure DScriptDeletePlayerEnemyPlayerByHandle(plhandle, enemyplhandle: Integer); stdcall;
procedure DScriptDeletePlayerFriendPlayerByHandle(plhandle, friendplhandle: Integer); stdcall;
procedure DScriptClearEnemyPlayersByHandle(plhandle: Integer); stdcall;
procedure DScriptClearFriendPlayersByHandle(plhandle: Integer); stdcall;
function DScriptGetPlayerRaceNameByHandle(plhandle: Integer): AnsiString; stdcall;
function DScriptGetPlayerRaceTagByHandle(plhandle: Integer): Integer; stdcall;
function DScriptGetPlayerRaceIndexByHandle(plhnd: Integer): Integer; stdcall;
procedure DScriptSetPlayerRaceNameByHandle(const plhnd: Integer; const racename: AnsiString); stdcall;
procedure DScriptSetPlayerRaceTagByHandle(const plhnd, racetag: Integer); stdcall;
procedure DScriptSetPlayerRaceIndexByHandle(const plhnd, raceindex: Integer); stdcall;
function DScriptGetPlayersGlobalStateMachineEnabled(plhandle: Integer): Boolean; stdcall;
procedure DScriptSetPlayersGlobalStateMachineEnabled(plhandle: Integer; enabled: Boolean); stdcall;
procedure DScriptSetPlayerStretchBrushRestrictMode(plhandle: Integer; value: Boolean); stdcall;
function DScriptGetPlayerStretchBrushRestrictMode(plhandle: Integer): Boolean; stdcall;
procedure DScriptSetPlayerStretchBrushRestrictLTPoint(plhandle: Integer; ltpointx, ltpointy: Single); stdcall;
procedure DScriptSetPlayerStretchBrushRestrictRBPoint(plhandle: Integer; rbpointx, rbpointy: Single); stdcall;
procedure DScriptGetPlayerStretchBrushRestrictLTPoint(plhandle: Integer; var ltpointx: Single; var ltpointy: Single); stdcall;
procedure DScriptGetPlayerStretchBrushRestrictRBPoint(plhandle: Integer; var rbpointx: Single; var rbpointy: Single); stdcall;
function DScriptGetPlayerArmyDistanceToPointByHandle(plhandle: Integer; armyindex: Integer; px, pz: Single): Single; stdcall;
function DScriptGetPlayerEnemyArmyDistanceToPointByHandle(plhandle: Integer; armyindex: Integer; px, pz: Single): Single; stdcall;
procedure DScriptPlayerMoveToPlayerByHandle(plhandle, toplhandle: Integer); stdcall;
function DScriptGetPlayerArmyValueIndExistedByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer): Boolean; stdcall;
function DScriptGetPlayerArmyValueKeyExistedByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const key: AnsiString): Boolean; stdcall;
procedure DScriptSetPlayersSLogicFrmPoint(mindistance, maxdistance, maxangle: Single); stdcall;
procedure DScriptGetPlayersSLogicFrmPoint(var mindistance: Single; var maxdistance: Single; var maxangle: Single); stdcall;
procedure DScriptSetPlayerStretchBrushUseOffset(plhandle: Integer; useoffset: Boolean; offsetx, offsety, offsetz: Single); stdcall;
procedure DScriptGetPlayerStretchBrushUseOffset(plhandle: Integer; var useoffset: Boolean; var offsetx: Single; var offsety: Single; var offsetz: Single); stdcall;
function DScriptGetSLogicFrmMaxWidth: Single; stdcall;
procedure DScriptSetAllFormationLogicsMaxWidth(cmaxwidth: Single); stdcall;
function DScriptGetSLogicTestLineDistance(vstartx, vstartz, vdirx, vdirz: Single): Single; stdcall;
procedure DScriptGetCastlePlayerBounds(plhandle: Integer; var minx, maxx, miny, maxy: Single); stdcall;
function DScriptGetCastlePlayerOuterBarbakanHandle(plhandle: Integer): Integer; stdcall;
function DScriptGetPlayerStretchLogicLinesGO(plhandle: Integer): Integer; stdcall;
procedure DScriptSetPlayerStretchLogicLinesGO(plhandle: Integer; gohandle: Integer); stdcall;
function DScriptGetPlayersStretchLogicLinesWallMode: Boolean; stdcall;
procedure DScriptSetPlayersStretchLogicLinesWallMode(awallmode: Boolean); stdcall;
function DScriptGetPlayersStretchTransferDist: Single; stdcall;
procedure DScriptSetPlayersStretchTransferDist(adist: Single); stdcall;
function DScriptPlayerGetArmySegmentDistanceByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; x1, z1, x2, z2: Single): Single; stdcall;
function DScriptSLogicFrmPointGetPath(const startx, starty, endx, endy: Single): Boolean; stdcall;
function DScriptSLogicGetTrackPointsCount: Integer; stdcall;
procedure DScriptSLogicGetTrackPointByIndex(const ind: Integer; var posx, posy: Single); stdcall;
function DScriptSLogicFrmRotateGetReactionRadius: Single; stdcall;
procedure DScriptSLogicFrmRotateSetReactionRadius(aradius: Single); stdcall;
function DScriptSLogicFrmRotateGetStretchRadius: Single; stdcall;
procedure DScriptSLogicFrmRotateSetStretchRadius(aradius: Single); stdcall;
function DScriptSLogicFrmRotateGetUseStretchRadius: Boolean; stdcall;
procedure DScriptSLogicFrmRotateSetUseStretchRadius(avalue: Boolean); stdcall;
function DScriptSLogicFrmRotateGetStretchResult: Integer; stdcall;
procedure DScriptSLogicFrmRotateGetPosition(var posx: Single; var posy: Single; var posz: Single); stdcall;
function DScriptSLogicFrmRotateGetAlignPosition: Boolean; stdcall;
procedure DScriptSLogicFrmRotateSetAlignPosition(avalue: Boolean); stdcall;
function DScriptSLogicFrmRotateGetAlignDefDirection: Boolean; stdcall;
procedure DScriptSLogicFrmRotateSetAlignDefDirection(avalue: Boolean); stdcall;
function DScriptSLogicFrmRotateGetBlockRadius: Single; stdcall;
procedure DScriptSLogicFrmRotateSetBlockRadius(aradius: Single); stdcall;
function DScriptSLogicFrmRotateGetSamplingDirRadius: Single; stdcall;
procedure DScriptSLogicFrmRotateSetSamplingDirRadius(aradius: Single); stdcall;
function DScriptSLogicFrmRotateGetDeltaAngle: Single; stdcall;
procedure DScriptSLogicFrmRotateSetDeltaAngle(angle: Single); stdcall;
procedure DScriptSLogicFrmRotateGetDirection(var dirx: Single; var diry: Single; var dirz: Single); stdcall;
function DScriptSLogicFrmRotateGetFindFreePosition: Boolean; stdcall;
procedure DScriptSLogicFrmRotateSetFindFreePosition(avalue: Boolean); stdcall;
function DScriptSLogicFrmRotateGetShift: Single; stdcall;
procedure DScriptSLogicFrmRotateSetShift(avalue: Single); stdcall;
function DScriptSLogicFrmRotateGetRowShift: Single; stdcall;
procedure DScriptSLogicFrmRotateSetRowShift(avalue: Single); stdcall;
function DScriptSLogicFrmRotateGetMaxWidth: Single; stdcall;
procedure DScriptSLogicFrmRotateSetMaxWidth(avalue: Single); stdcall;
function DScriptSLogicFrmRotateGetMaxGroupsDist: Single; stdcall;
procedure DScriptSLogicFrmRotateSetMaxGroupsDist(avalue: Single); stdcall;
function DScriptSLogicFrmRotateGetMaxGroupsAngle: Single; stdcall;
procedure DScriptSLogicFrmRotateSetMaxGroupsAngle(avalue: Single); stdcall;
function DScriptSLogicFrmRotateGetUseReflect: Boolean; stdcall;
procedure DScriptSLogicFrmRotateSetUseReflect(avalue: Boolean); stdcall;
function DScriptSLogicFrmRotateGetStaticDir: Boolean; stdcall;
procedure DScriptSLogicFrmRotateSetStaticDir(avalue: Boolean); stdcall;
function DScriptSLogicFrmRotateGetUsePointFormation: Boolean; stdcall;
procedure DScriptSLogicFrmRotateSetUsePointFormation(avalue: Boolean); stdcall;
function DScriptSLogicFrmRotateGetUseLinesFormation: Boolean; stdcall;
procedure DScriptSLogicFrmRotateSetUseLinesFormation(avalue: Boolean); stdcall;
procedure DScriptClearPlayerGameObjectsByHandle(plhandle: Integer); stdcall;
function DScriptGetPlayerCountOfGroupsByName(plname: AnsiString): Integer; stdcall;
function DScriptGetPlayerCountOfGroupsByHandle(plhandle: Integer): Integer; stdcall;
procedure DScriptSetPlayerArmyTagByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; ctag: AnsiString); stdcall;
function DScriptGetPlayerArmyTagByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean): AnsiString; stdcall;
function DScriptGetPlayerArmyStackCountByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean): Integer; stdcall;
procedure DScriptGetPlayerArmyStackKeyValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; stackindex: Integer; var key: AnsiString; var value: AnsiString); stdcall;
procedure DScriptFastClearPlayers(const pathdatathreadsafeclean: Boolean); stdcall;
function DScriptIsExistsGameObjectProperty(const racename: AnsiString; const basename: AnsiString): Boolean; stdcall;
function DScriptGetPlayerProgressOnLanByHandle(plhnd: Integer): Boolean; stdcall;
procedure DScriptSetPlayerProgressOnLanByHandle(plhnd: Integer; val: Boolean); stdcall;
function DScriptGetPlayerProgressOnEditByHandle(plhnd: Integer): Boolean; stdcall;
procedure DScriptSetPlayerProgressOnEditByHandle(plhnd: Integer; val: Boolean); stdcall;
function DScriptGetPlayerProgressOnceByHandle(plhnd: Integer): Boolean; stdcall;
procedure DScriptSetPlayerProgressOnceByHandle(plhnd: Integer; val: Boolean); stdcall;
function DScriptGetPlayerGlobalBeforeSaveStateName(plhnd: Integer): AnsiString; stdcall;
procedure DScriptSetPlayerGlobalBeforeSaveStateName(plhnd: Integer; state: AnsiString); stdcall;
function DScriptGetPlayerGlobalAfterLoadStateName(plhnd: Integer): AnsiString; stdcall;
procedure DScriptSetPlayerGlobalAfterLoadStateName(plhnd: Integer; state: AnsiString); stdcall;
function DScriptGetPlayerGroupsBeforeSaveStateName(plhnd: Integer): AnsiString; stdcall;
procedure DScriptSetPlayerGroupsBeforeSaveStateName(plhnd: Integer; state: AnsiString); stdcall;
function DScriptGetPlayerGroupsAfterLoadStateName(plhnd: Integer): AnsiString; stdcall;
procedure DScriptSetPlayerGroupsAfterLoadStateName(plhnd: Integer; state: AnsiString); stdcall;
function DScriptGetPlayerProgressSectionMax: Integer; stdcall;
procedure DScriptSetPlayerProgressSectionMax(val: Integer); stdcall;
function DScriptGetPlayerProgressSectionMaxByHandle(plhnd: Integer): Integer; stdcall;
procedure DScriptSetPlayerProgressSectionMaxByHandle(plhnd: Integer; val: Integer); stdcall;
function DScriptGetPlayerProgressSectionAutoClear(plhnd: Integer): Boolean; stdcall;
procedure DScriptSetPlayerProgressSectionAutoClear(plhnd: Integer; val: Boolean); stdcall;
function DScriptGetPlayerProgressSectionAutoClearInterval(plhnd: Integer): Integer; stdcall;
procedure DScriptSetPlayerProgressSectionAutoClearInterval(plhnd, val: Integer); stdcall;
function DScriptGetPlayerProgressSectionCount(plhnd: Integer): Integer; stdcall;
function DScriptGetPlayerProgressSectionIntervalByIndex(plhnd, psindex: Integer): Integer; stdcall;
function DScriptGetPlayerProgressSectionCountGOByIndex(plhnd, psindex: Integer): Integer; stdcall;
function DScriptGetPlayerProgressSectionIndexByInterval(plhnd, psinterval: Integer): Integer; stdcall;
function DScriptGetOrAddPlayerProgressSectionByInterval(plhnd, psinterval: Integer): Integer; stdcall;
procedure DScriptSetPlayerProgressSectionOnReachedFuncByIndex(plhnd, psindex: Integer; psfunc: AnsiString); stdcall;
function DScriptGetPlayerProgressSectionOnReachedFuncByIndex(plhnd, psindex: Integer): AnsiString; stdcall;
function DScriptGetPlayerProgressSectionGOHandleByIndex(plhnd, psindex, goindex: Integer): Integer; stdcall;
function DScriptGetProgressPlayersThread: Boolean; stdcall;
procedure DScriptSetProgressPlayersThread(const v: Boolean); stdcall;
function DScriptGetProgressPlayersPriority: Integer; stdcall;
procedure DScriptSetProgressPlayersPriority(const v: Integer); stdcall;
function DScriptGetProgressPlayersPerformance: Single; stdcall;
procedure DScriptSetProgressMaxDisabled(const v: Boolean); stdcall;
function DScriptGetProgressMaxDisabled: Boolean; stdcall;

implementation

uses OSWVectorTypes, OSWGeometry, OSWPersistentClasses, OSWVectorLists, OSWUtils, OSWScene, OSWMisc, XMath,
  XDMScript, XProject, XManager, XPlayer, XRace, XObjectCollection, ValueReader, XGroup, XGroupDataViewer,
  XStretchBrush, XStateMachine, XGameObject, XCollisionMask, XPath, XWorld, XMap, XCastleCollection,
  XWallConstructor;

const
  { PORT: the game's typed vector constants XVector (0x8F4A68) and NullVector (0x8F4A98), read through pointers }
  cXVector: TAffineVector = (1, 0, 0);
  cNullVector: TAffineVector = (0, 0, 0);

{ Script handles are object references stored in a script Integer, as in the original 32-bit game. }
function HandleOf(Obj: TObject): Integer; inline;
begin
  Result := Integer(PtrInt(Obj));
end;

function Script: TXDMScript; inline;
begin
  Result := XDMScript.Sub_00705944;
end;

function Project: TXProject; inline;
begin
  Result := TXProject(Script.FProject);
end;

function Players: TXPlayers; inline;
begin
  Result := Script.Sub_00705DBC;
end;

function GameManager: TXGameManager; inline;
begin
  Result := Project.FGameManager;
end;

function FindPlayer(const Name: AnsiString): TXPlayer;
begin
  if Players <> nil then Result := Players.Sub_0078F90C(Name) else Result := nil;
end;

function PlayerOf(Handle: Integer): TXPlayer; inline;
begin
  Result := Script.Sub_00706180(Handle);
end;

function GroupOf(Handle: Integer): TXGroup; inline;
begin
  Result := Script.Sub_007060D8(Handle);
end;

function GameObjectOf(Handle: Integer): TXGameObject; inline;
begin
  Result := Script.Sub_00706090(Handle);
end;

{ The formation logics of TXPlayers (fields 0x4C..0x68, 0x70, 0x74) addressed by the ProcessPlayerSLogicFrm*
  functions; Kind is the order of the fields. }
function FormationLogic(Kind: Integer): TXFormationLogicBase;
begin
  case Kind of
    0: Result := Players.FFrmClassicDefence;
    1: Result := Players.FFrmClassicAttack;
    2: Result := Players.FFrmDeepDefence;
    3: Result := Players.FFrmDeepAttack;
    4: Result := Players.FFrmRightFlankDefence;
    5: Result := Players.FFrmRightFlankAttack;
    6: Result := Players.FFrmLeftFlankDefence;
    7: Result := Players.FFrmLeftFlankAttack;
    8: Result := Players.FFrmLine;
  else
    Result := Players.FFrmPoint;
  end;
end;

{ Common body of the ten ProcessPlayerSLogicFrm*(plhandle, posx, posy, usedirection, dirx, diry) functions
  (0x6954F8..0x695DB0): they differ only in the formation logic field. }
function ProcessFormation(Kind, plhandle: Integer; posx, posy: Single; usedirection: Boolean;
  dirx, diry: Single): Boolean;
var
  P: TXPlayer;
  Saved: Boolean;
begin
  P := PlayerOf(plhandle);
  if P = nil then
  begin
    Result := False;
    Exit;
  end;
  posx := P.FStretchGroups.Sub_0079B1E0(posx);
  posy := P.FStretchGroups.Sub_0079B24C(posy);
  FormationLogic(Kind).FPosition := OSWGeometry.Sub_004A2144(posx, 0, posy);
  FormationLogic(Kind).FDirection := OSWGeometry.Sub_004A2144(dirx, 0, diry);
  Saved := FormationLogic(Kind).FUseDirection;
  FormationLogic(Kind).FUseDirection := usedirection;
  FormationLogic(Kind).Process(P.FStretchGroups);
  FormationLogic(Kind).FUseDirection := Saved;
  Result := P.FStretchGroups.Completed;
end;


{ 0x0068B7D8 }
function RegisterUnit(AUnit: TDSUnit): Boolean;
begin
  AUnit.CreateFunction(' function GetPlayerEnabled(const playername: String): Boolean', @DScriptGetPlayerEnabled);
  AUnit.CreateFunction('procedure SetPlayerEnabled(const playername: String; enabled: Boolean)', @DScriptSetPlayerEnabled);
  AUnit.CreateFunction(' function GetPlayerStatic(const playername: String): Boolean', @DScriptGetPlayerStatic);
  AUnit.CreateFunction('procedure SetPlayerStatic(const playername: String; Static: Boolean)', @DScriptSetPlayerStatic);
  AUnit.CreateFunction('procedure SetPlayerValueByHandle(plhandle: Integer; const key: String; const value: String)', @DScriptSetPlayerValueByHandle);
  AUnit.CreateFunction(' function GetPlayerValueByHandle(plhandle: Integer; const key: String): String', @DScriptGetPlayerValueByHandle);
  AUnit.CreateFunction('procedure SetPlayerIntValueByHandle(plhandle: Integer; const key: String; value: Integer)', @DScriptSetPlayerIntValueByHandle);
  AUnit.CreateFunction(' function GetPlayerIntValueByHandle(plhandle: Integer; const key: String): Integer', @DScriptGetPlayerIntValueByHandle);
  AUnit.CreateFunction('procedure SetPlayerFloatValueByHandle(plhandle: Integer; const key: String; value: Float)', @DScriptSetPlayerFloatValueByHandle);
  AUnit.CreateFunction(' function GetPlayerFloatValueByHandle(plhandle: Integer; const key: String): Float', @DScriptGetPlayerFloatValueByHandle);
  AUnit.CreateFunction(' function GetPlayerBoolValueByHandle(plhandle: Integer; const key: String): Boolean', @DScriptGetPlayerBoolValueByHandle);
  AUnit.CreateFunction('procedure SetPlayerBoolValueByHandle(plhandle: Integer; const key: String; value: Boolean)', @DScriptSetPlayerBoolValueByHandle);
  AUnit.CreateFunction('procedure SetPlayerValueIndByHandle(plhandle: Integer; index: Integer; const value: String)', @DScriptSetPlayerValueIndByHandle);
  AUnit.CreateFunction(' function GetPlayerValueIndByHandle(plhandle: Integer; index: Integer): String', @DScriptGetPlayerValueIndByHandle);
  AUnit.CreateFunction(' function GetPlayerIntValueIndByHandle(plhandle: Integer; index: Integer): Integer', @DScriptGetPlayerIntValueIndByHandle);
  AUnit.CreateFunction('procedure SetPlayerIntValueIndByHandle(plhandle: Integer; index: Integer; value: Integer)', @DScriptSetPlayerIntValueIndByHandle);
  AUnit.CreateFunction(' function GetPlayerFloatValueIndByHandle(plhandle: Integer; index: Integer): Float', @DScriptGetPlayerFloatValueIndByHandle);
  AUnit.CreateFunction('procedure SetPlayerFloatValueIndByHandle(plhandle: Integer; index: Integer; value: Float)', @DScriptSetPlayerFloatValueIndByHandle);
  AUnit.CreateFunction(' function GetPlayerBoolValueIndByHandle(plhandle: Integer; index: Integer): Boolean', @DScriptGetPlayerBoolValueIndByHandle);
  AUnit.CreateFunction('procedure SetPlayerBoolValueIndByHandle(plhandle: Integer; index: Integer; value: Boolean)', @DScriptSetPlayerBoolValueIndByHandle);
  AUnit.CreateFunction('procedure PlayerExecuteStateByHandle(plhandle: Integer; const state: String)', @DScriptPlayerExecuteStateByHandle);
  AUnit.CreateFunction(' function GetPlayerControlMode(const playername: String): String', @DScriptGetPlayerControlMode);
  AUnit.CreateFunction('procedure SetPlayerControlMode(const playername: String; const controlmode: String)', @DScriptSetPlayerControlMode);
  AUnit.CreateFunction(' function GetPlayerControlModeByHandle(plhandle: Integer): String', @DScriptGetPlayerControlModeByHandle);
  AUnit.CreateFunction('procedure SetPlayerControlModeByHandle(plhandle: Integer; const controlmode: String)', @DScriptSetPlayerControlModeByHandle);
  AUnit.CreateFunction(' function GetPlayerControlModeIntByHandle(plhandle: Integer): Integer', @DScriptGetPlayerControlModeIntByHandle);
  AUnit.CreateFunction('procedure SetPlayerControlModeIntByHandle(plhandle: Integer; controlmode: Integer)', @DScriptSetPlayerControlModeIntByHandle);
  AUnit.CreateFunction('procedure PlayerGameObjectsSwitchToState(const playername: String; const statename: String)', @DScriptPlayerGameObjectsSwitchToState);
  AUnit.CreateFunction('procedure PlayerGameObjectByBaseNameSwitchToState(const playername: String; const basename: String; const statename: String)', @DScriptPlayerGameObjectByBaseNameSwitchToState);
  AUnit.CreateFunction(' function GetPlayerCountOfGameObjects(const playername: String): Integer', @DScriptGetPlayerCountOfGameObjects);
  AUnit.CreateFunction(' function CreatePlayerGameObject(const playername: String; const racename: String; const basename: String; positionx: Float; positiony: Float; positionz: Float): String', @DScriptCreatePlayerGameObject);
  AUnit.CreateFunction(' function GetPlayerNameByIndex(playerindex: Integer): String', @DScriptGetPlayerNameByIndex);
  AUnit.CreateFunction('procedure SetPlayerNameByIndex(playerindex: Integer; const newplayername: String)', @DScriptSetPlayerNameByIndex);
  AUnit.CreateFunction(' function GetPlayerHandleByIndex(playerindex: Integer): Integer', @DScriptGetPlayerHandleByIndex);
  AUnit.CreateFunction(' function GetPlayerControlModeByIndex(playerindex: Integer): String', @DScriptGetPlayerControlModeByIndex);
  AUnit.CreateFunction(' function GetCountOfPlayers(): Integer', @DScriptGetCountOfPlayers);
  AUnit.CreateFunction(' function GetPlayerNameByControlMode(const controlmode: String): String', @DScriptGetPlayerNameByControlMode);
  AUnit.CreateFunction(' function GetPlayerNameInterfaceIO(): String', @DScriptGetPlayerNameInterfaceIO);
  AUnit.CreateFunction(' function GetPlayerHandleInterfaceIO(): Integer', @DScriptGetPlayerHandleInterfaceIO);
  AUnit.CreateFunction(' function GetPlayerIndexInterfaceIO(): Integer', @DScriptGetPlayerIndexInterfaceIO);
  AUnit.CreateFunction('procedure SetPlayerHandleInterfaceIO(const plhandle: Integer)', @DScriptSetPlayerHandleInterfaceIO);
  AUnit.CreateFunction(' function CreatePlayer(const playername, racename, controlmode: String): Integer', @DScriptCreatePlayer);
  AUnit.CreateFunction(' function CreatePlayerFirst(const playername, racename, controlmode: String): Integer', @DScriptCreatePlayerFirst);
  AUnit.CreateFunction(' function CreatePlayerInsert(const playername, racename, controlmode: String; const index: Integer): Integer', @DScriptCreatePlayerInsert);
  AUnit.CreateFunction('procedure ExchangePlayerIndex(const index1, index2: Integer)', @DScriptExchangePlayerIndex);
  AUnit.CreateFunction(' function CreatePlayerGameObject2(const playername: String; const racename: String; const basename: String; const meshname: String; const materialname: String; positionx: Float; positiony: Float; positionz: Float): String', @DScriptCreatePlayerGameObject2);
  AUnit.CreateFunction('procedure ClearPlayers()', @DScriptClearPlayers);
  AUnit.CreateFunction(' function GetIsEnemyPlayers(const playername1: String; const playername2: String): Boolean', @DScriptGetIsEnemyPlayers);
  AUnit.CreateFunction(' function GetIsFriendPlayers(const playername1: String; const playername2: String): Boolean', @DScriptGetIsFriendPlayers);
  AUnit.CreateFunction(' function GetIsFriendPlayersByHandle(playerhandle1: Integer; playerhandle2: Integer): Boolean', @DScriptGetIsFriendPlayersByHandle);
  AUnit.CreateFunction(' function GetIsEnemyPlayersByHandle(playerhandle1: Integer; playerhandle2: Integer): Boolean', @DScriptGetIsEnemyPlayersByHandle);
  AUnit.CreateFunction(' function CreatePlayerGameObjectHandle(const playername: String; const racename: String; const basename: String; positionx: Float; positiony: Float; positionz: Float): Integer', @DScriptCreatePlayerGameObjectHandle);
  AUnit.CreateFunction(' function CreatePlayerGameObjectHandleByHandle(const playerhandle: Integer; const racename: String; const basename: String; positionx: Float; positiony: Float; positionz: Float): Integer', @DScriptCreatePlayerGameObjectHandleByHandle);
  AUnit.CreateFunction(' function GetCurrentPlayerName(): String', @DScriptGetCurrentPlayerName);
  AUnit.CreateFunction(' function GetPlayerCountOfEnemyPlayers(const playername: String): Integer', @DScriptGetPlayerCountOfEnemyPlayers);
  AUnit.CreateFunction(' function GetPlayerCountOfEnemyPlayersByHandle(playerhandle: Integer): Integer', @DScriptGetPlayerCountOfEnemyPlayersByHandle);
  AUnit.CreateFunction(' function GetEnemyPlayerNameByIndex(const playername: String; index: Integer): String', @DScriptGetEnemyPlayerNameByIndex);
  AUnit.CreateFunction(' function GetEnemyPlayerHandleByIndex(playerhandle: Integer; index: Integer): Integer', @DScriptGetEnemyPlayerHandleByIndex);
  AUnit.CreateFunction(' function GetPlayerCountOfFriendPlayersByHandle(playerhandle: Integer): Integer', @DScriptGetPlayerCountOfFriendPlayersByHandle);
  AUnit.CreateFunction(' function GetFriendPlayerHandleByIndex(playerhandle: Integer; index: Integer): Integer', @DScriptGetFriendPlayerHandleByIndex);
  AUnit.CreateFunction(' function GetPlayerHandleByName(const playername: String): Integer', @DScriptGetPlayerHandleByName);
  AUnit.CreateFunction('procedure SetPlayerStretchBrushRowsCount(plhandle: Integer; count: Integer)', @DScriptSetPlayerStretchBrushRowsCount);
  AUnit.CreateFunction(' function GetPlayerStretchBrushRowsCount(plhandle: Integer): Integer', @DScriptGetPlayerStretchBrushRowsCount);
  AUnit.CreateFunction('procedure SetPlayerStretchBrushRowPriority(plhandle: Integer; row: Integer; priority: Integer)', @DScriptSetPlayerStretchBrushRowPriority);
  AUnit.CreateFunction('procedure AddPlayerStretchBrushGroupHandle(grhandle: Integer)', @DScriptAddPlayerStretchBrushGroupHandle);
  AUnit.CreateFunction('procedure SetPlayerStretchBrushGroupHandle(grhandle: Integer)', @DScriptSetPlayerStretchBrushGroupHandle);
  AUnit.CreateFunction('procedure ClearPlayerStretchBrushGroups(plhandle: Integer)', @DScriptClearPlayerStretchBrushGroups);
  AUnit.CreateFunction('procedure ApplyPlayerStretchBrush(plhandle: Integer)', @DScriptApplyPlayerStretchBrush);
  AUnit.CreateFunction('procedure ApplyGroupStretchBrush(grhandle: Integer)', @DScriptApplyGroupStretchBrush);
  AUnit.CreateFunction('procedure SetPlayerStretchBrushCompleted(plhandle: Integer; value: Boolean)', @DScriptSetPlayerStretchBrushCompleted);
  AUnit.CreateFunction('procedure PlayerStretchBrushRayTrace(plhandle: Integer)', @DScriptPlayerStretchBrushRayTrace);
  AUnit.CreateFunction(' function GetPlayerStretchBrushGroupHandleByIndex(plhandle: Integer; index: Integer): Integer', @DScriptGetPlayerStretchBrushGroupHandleByIndex);
  AUnit.CreateFunction(' function GetPlayerStretchBrushCompleted(plhandle: Integer): Boolean', @DScriptGetPlayerStretchBrushCompleted);
  AUnit.CreateFunction(' function GetPlayerStretchBrushGroupsCount(plhandle: Integer): Integer', @DScriptGetPlayerStretchBrushGroupsCount);
  AUnit.CreateFunction(' function GetPlayerStretchBrushGroupCols(grhandle: Integer): Integer', @DScriptGetPlayerStretchBrushGroupCols);
  AUnit.CreateFunction(' function GetPlayerStretchBrushGroupRows(grhandle: Integer): Integer', @DScriptGetPlayerStretchBrushGroupRows);
  AUnit.CreateFunction(' function GetPlayerStretchBrushGroupTargetAngle(grhandle: Integer): Float', @DScriptGetPlayerStretchBrushGroupTargetAngle);
  AUnit.CreateFunction(' function GetPlayerStretchBrushGroupTargetPositionX(grhandle: Integer): Float', @DScriptGetPlayerStretchBrushGroupTargetPositionX);
  AUnit.CreateFunction(' function GetPlayerStretchBrushGroupTargetPositionY(grhandle: Integer): Float', @DScriptGetPlayerStretchBrushGroupTargetPositionY);
  AUnit.CreateFunction(' function GetPlayerStretchBrushGroupWallMode(grhandle: Integer): Boolean', @DScriptGetPlayerStretchBrushGroupWallMode);
  AUnit.CreateFunction('procedure SetPlayerStretchBrushGroupCols(grhandle: Integer; cols: Integer)', @DScriptSetPlayerStretchBrushGroupCols);
  AUnit.CreateFunction('procedure SetPlayerStretchBrushGroupTargetAngle(grhandle: Integer; angle: Float)', @DScriptSetPlayerStretchBrushGroupTargetAngle);
  AUnit.CreateFunction('procedure SetPlayerStretchBrushGroupTargetPosition(grhandle: Integer; x: Float; z: Float)', @DScriptSetPlayerStretchBrushGroupTargetPosition);
  AUnit.CreateFunction('procedure SetPlayerStretchBrushGroupWallMode(grhandle: Integer; aval: Boolean)', @DScriptSetPlayerStretchBrushGroupWallMode);
  AUnit.CreateFunction('procedure SetPlayerStretchBrushAdditiveMode(plhandle: Integer; aval: Boolean)', @DScriptSetPlayerStretchBrushAdditiveMode);
  AUnit.CreateFunction(' function GetPlayerStretchBrushAdditiveMode(plhandle: Integer): Boolean', @DScriptGetPlayerStretchBrushAdditiveMode);
  AUnit.CreateFunction(' function ProcessPlayerSLogicFrmClassicDefence(plhandle: Integer; posx: Float; posy: Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean', @DScriptProcessPlayerSLogicFrmClassicDefence);
  AUnit.CreateFunction(' function ProcessPlayerSLogicFrmClassicAttack(plhandle: Integer; posx: Float; posy: Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean', @DScriptProcessPlayerSLogicFrmClassicAttack);
  AUnit.CreateFunction(' function ProcessPlayerSLogicFrmDeepDefence(plhandle: Integer; posx: Float; posy: Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean', @DScriptProcessPlayerSLogicFrmDeepDefence);
  AUnit.CreateFunction(' function ProcessPlayerSLogicFrmDeepAttack(plhandle: Integer; posx: Float; posy: Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean', @DScriptProcessPlayerSLogicFrmDeepAttack);
  AUnit.CreateFunction(' function ProcessPlayerSLogicFrmRightFlankDefence(plhandle: Integer; posx: Float; posy: Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean', @DScriptProcessPlayerSLogicFrmRightFlankDefence);
  AUnit.CreateFunction(' function ProcessPlayerSLogicFrmRightFlankAttack(plhandle: Integer; posx: Float; posy: Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean', @DScriptProcessPlayerSLogicFrmRightFlankAttack);
  AUnit.CreateFunction(' function ProcessPlayerSLogicFrmLeftFlankDefence(plhandle: Integer; posx: Float; posy: Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean', @DScriptProcessPlayerSLogicFrmLeftFlankDefence);
  AUnit.CreateFunction(' function ProcessPlayerSLogicFrmLeftFlankAttack(plhandle: Integer; posx: Float; posy: Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean', @DScriptProcessPlayerSLogicFrmLeftFlankAttack);
  AUnit.CreateFunction(' function ProcessPlayerSLogicFrmLine(plhandle: Integer; posx: Float; posy: Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean', @DScriptProcessPlayerSLogicFrmLine);
  AUnit.CreateFunction(' function ProcessPlayerSLogicFrmPoint(plhandle: Integer; posx: Float; posy: Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean', @DScriptProcessPlayerSLogicFrmPoint);
  AUnit.CreateFunction(' function ProcessPlayerSLogicFrmPointDot(plhandle: Integer; posx: Float; posy: Float): Boolean', @DScriptProcessPlayerSLogicFrmPointDot);
  AUnit.CreateFunction(' function ProcessPlayerSLogicFrmAntiCover(plhandle: Integer): Boolean', @DScriptProcessPlayerSLogicFrmAntiCover);
  AUnit.CreateFunction(' function ProcessPlayerStretchBrushLogicLines(plhandle: Integer; fromx: Float; fromy: Float; tox: Float; toy: Float): Boolean', @DScriptProcessPlayerStretchBrushLogicLines);
  AUnit.CreateFunction('procedure ProcessPlayerSLogicFrmRotate(plhandle: Integer; posx: Float; posy: Float; dirx: Float; diry: Float; changepos: Boolean)', @DScriptProcessPlayerSLogicFrmRotate);
  AUnit.CreateFunction('procedure SetPlayersStretchBrushesMinDistance(mindistance: Float)', @DScriptSetPlayersStretchBrushesMinDistance);
  AUnit.CreateFunction('procedure PlayerCastCubes2d6ByHandle(playerhandle: Integer)', @DScriptPlayerCastCubes2d6ByHandle);
  AUnit.CreateFunction(' function GetPlayerFirstCubeByHandle(playerhandle: Integer): Integer', @DScriptGetPlayerFirstCubeByHandle);
  AUnit.CreateFunction(' function GetPlayerSecondCubeByHandle(playerhandle: Integer): Integer', @DScriptGetPlayerSecondCubeByHandle);
  AUnit.CreateFunction(' function GetPlayerCubeRandomValue(playerhandle: Integer): Float', @DScriptGetPlayerCubeRandomValue);
  AUnit.CreateFunction(' function GetPlayerGameObjectsCountByHandle(playerhandle: Integer): Integer', @DScriptGetPlayerGameObjectsCountByHandle);
  AUnit.CreateFunction(' function GetPlayerNameByHandle(plhandle: Integer): String', @DScriptGetPlayerNameByHandle);
  AUnit.CreateFunction(' function GetPlayerIndexByHandle(plhandle: Integer): Integer', @DScriptGetPlayerIndexByHandle);
  AUnit.CreateFunction('procedure PlayerCalcGroupsInArmiesByHandle(plhandle: Integer; enemyarmies: Boolean)', @DScriptPlayerCalcGroupsInArmiesByHandle);
  AUnit.CreateFunction('procedure PlayerCalcRectanglesInArmiesByHandle(plhandle: Integer; enemyarmies: Boolean)', @DScriptPlayerCalcRectanglesInArmiesByHandle);
  AUnit.CreateFunction('procedure PlayerCalcRectangleInArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean)', @DScriptPlayerCalcRectangleInArmyByHandle);
  AUnit.CreateFunction('procedure PlayerCalcRectanglesInArmiesExtByHandle(plhandle: Integer; enemyarmies: Boolean; usedirection: Boolean)', @DScriptPlayerCalcRectanglesInArmiesExtByHandle);
  AUnit.CreateFunction('procedure PlayerCalcRectangleInArmyExtByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; usedirection: Boolean)', @DScriptPlayerCalcRectangleInArmyExtByHandle);
  AUnit.CreateFunction(' function GetPlayerArmyDistanceByHandle(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer): Float', @DScriptGetPlayerArmyDistanceByHandle);
  AUnit.CreateFunction(' function GetPlayerArmyRelativeQuarterByHandle(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer; fov: Float): Integer', @DScriptGetPlayerArmyRelativeQuarterByHandle);
  AUnit.CreateFunction(' function GetPlayerArmyRelativeQuarterToGroupByHandle(plhandle: Integer; armyindex: Integer; togrhandle: Integer; fov: Float; enemyarmy: Boolean): Integer', @DScriptGetPlayerArmyRelativeQuarterToGroupByHandle);
  AUnit.CreateFunction(' function GetPlayerArmyIndexOfNameByHandle(plhandle: Integer; const name: String; enemyarmy: Boolean): Integer', @DScriptGetPlayerArmyIndexOfNameByHandle);
  AUnit.CreateFunction(' function GetPlayerArmyNameOfIndex(plhandle, armyindex: Integer; enemyarmy: Boolean): String', @DScriptGetPlayerArmyNameOfIndex);
  AUnit.CreateFunction(' function GetPlayerArmiesCountByHandle(plhandle: Integer; enemyarmies: Boolean): Integer', @DScriptGetPlayerArmiesCountByHandle);
  AUnit.CreateFunction(' function GetPlayerGroupsCountInArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean): Integer', @DScriptGetPlayerGroupsCountInArmyByHandle);
  AUnit.CreateFunction(' function GetPlayerGRHandleInArmyByHandle(plhandle: Integer; armyindex: Integer; groupindex: Integer; enemyarmy: Boolean): Integer', @DScriptGetPlayerGRHandleInArmyByHandle);
  AUnit.CreateFunction('procedure PlayerRemoveGroupFromArmyByHandle(plhandle: Integer; armyindex: Integer; groupindex: Integer; enemyarmy: Boolean)', @DScriptPlayerRemoveGroupFromArmyByHandle);
  AUnit.CreateFunction('procedure GetPlayerArmyDirectionToArmyByHandle(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer; var dirx: Float; var diry: Float; var angle: Float)', @DScriptGetPlayerArmyDirectionToArmyByHandle);
  AUnit.CreateFunction('procedure GetPlayerArmyDirectionToGroupByHandle(plhandle: Integer; armyindex: Integer; togrhandle: Integer; enemyarmy: Boolean; var dirx: Float; var diry: Float; var angle: Float)', @DScriptGetPlayerArmyDirectionToGroupByHandle);
  AUnit.CreateFunction('procedure GetPlayerArmyPositionByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; var posx: Float; var posy: Float)', @DScriptGetPlayerArmyPositionByHandle);
  AUnit.CreateFunction(' function GetPlayerArmyWidthByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean): Float', @DScriptGetPlayerArmyWidthByHandle);
  AUnit.CreateFunction(' function GetPlayerArmyHeightByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean): Float', @DScriptGetPlayerArmyHeightByHandle);
  AUnit.CreateFunction('procedure GetPlayerArmyDirectionByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; var dirx: Float; var diry: Float)', @DScriptGetPlayerArmyDirectionByHandle);
  AUnit.CreateFunction(' function GetPlayerArmyValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const name: String): String', @DScriptGetPlayerArmyValueByHandle);
  AUnit.CreateFunction('procedure SetPlayerArmyValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const name: String; const value: String)', @DScriptSetPlayerArmyValueByHandle);
  AUnit.CreateFunction(' function GetPlayerArmyIntValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const name: String): Integer', @DScriptGetPlayerArmyIntValueByHandle);
  AUnit.CreateFunction('procedure SetPlayerArmyIntValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const name: String; value: Integer)', @DScriptSetPlayerArmyIntValueByHandle);
  AUnit.CreateFunction(' function GetPlayerArmyFloatValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const name: String): Float', @DScriptGetPlayerArmyFloatValueByHandle);
  AUnit.CreateFunction('procedure SetPlayerArmyFloatValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const name: String; value: Float)', @DScriptSetPlayerArmyFloatValueByHandle);
  AUnit.CreateFunction('procedure SetPlayerArmyValueIndByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer; const value: String)', @DScriptSetPlayerArmyValueIndByHandle);
  AUnit.CreateFunction(' function GetPlayerArmyValueIndByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer): String', @DScriptGetPlayerArmyValueIndByHandle);
  AUnit.CreateFunction(' function GetPlayerArmyIntValueIndByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer): Integer', @DScriptGetPlayerArmyIntValueIndByHandle);
  AUnit.CreateFunction('procedure SetPlayerArmyIntValueIndByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer; value: Integer)', @DScriptSetPlayerArmyIntValueIndByHandle);
  AUnit.CreateFunction(' function GetPlayerArmyFloatValueIndByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer): Float', @DScriptGetPlayerArmyFloatValueIndByHandle);
  AUnit.CreateFunction('procedure SetPlayerArmyFloatValueIndByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer; value: Float)', @DScriptSetPlayerArmyFloatValueIndByHandle);
  AUnit.CreateFunction(' function GetPlayerArmyDirectPathToArmy(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer): Boolean', @DScriptGetPlayerArmyDirectPathToArmy);
  AUnit.CreateFunction(' function GetPlayerCurrentPlHandle(): Integer', @DScriptGetPlayerCurrentPlHandle);
  AUnit.CreateFunction(' function GetPlayersInitialArmyDist(): Float', @DScriptGetPlayersInitialArmyDist);
  AUnit.CreateFunction('procedure SetPlayersInitialArmyDist(value: Float)', @DScriptSetPlayersInitialArmyDist);
  AUnit.CreateFunction(' function GetPlayersDistKoef(): Float', @DScriptGetPlayersDistKoef);
  AUnit.CreateFunction('procedure SetPlayersDistKoef(value: Float)', @DScriptSetPlayersDistKoef);
  AUnit.CreateFunction(' function GetPlayerGrHandle(const playername: String; const groupname: String): Integer', @DScriptGetPlayerGrHandle);
  AUnit.CreateFunction(' function GetPlayerGrHandleByHandle(const playerhandle: Integer; const groupname: String): Integer', @DScriptGetPlayerGrHandleByHandle);
  AUnit.CreateFunction('procedure PlayerSaveCurrentArmiesRectanglesByHandle(plhandle: Integer; enemyarmies: Boolean)', @DScriptPlayerSaveCurrentArmiesRectanglesByHandle);
  AUnit.CreateFunction(' function GetPlayerArmiesCalcNeededByHandle(plhandle: Integer; enemyarmies: Boolean): Boolean', @DScriptGetPlayerArmiesCalcNeededByHandle);
  AUnit.CreateFunction(' function GetPlayerArmyFrontCenterDistToArmyByHandle(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer): Float', @DScriptGetPlayerArmyFrontCenterDistToArmyByHandle);
  AUnit.CreateFunction('procedure GetPlayerArmyFrontCenterByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; var posx: Float; var posz: Float)', @DScriptGetPlayerArmyFrontCenterByHandle);
  AUnit.CreateFunction('procedure GetPlayerArmyFrontCenterDirToArmyByHandle(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer; var dirx: Float; var diry: Float; var angle: Float)', @DScriptGetPlayerArmyFrontCenterDirToArmyByHandle);
  AUnit.CreateFunction('procedure PlayerRemoveArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean)', @DScriptPlayerRemoveArmyByHandle);
  AUnit.CreateFunction(' function PlayerAddArmyByHandle(plhandle: Integer; enemyarmy: Boolean): integer', @DScriptPlayerAddArmyByHandle);
  AUnit.CreateFunction(' function PlayerAddGroupToArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; grouphandle: integer): integer', @DScriptPlayerAddGroupToArmyByHandle);
  AUnit.CreateFunction('procedure PlayerArmySetNameByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; name: string)', @DScriptPlayerArmySetNameByHandle);
  AUnit.CreateFunction('procedure GetPlayerArmyDistAndDirToArmyByHandle(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer; var dist: Float; var dirx: Float; var diry: Float)', @DScriptGetPlayerArmyDistAndDirToArmyByHandle);
  AUnit.CreateFunction(' function GetPlayerArmyDistToEnemyArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer): Float', @DScriptGetPlayerArmyDistToEnemyArmyByHandle);
  AUnit.CreateFunction(' function GetPlayerArmyRelativeQuarterToEnemyArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer; fov: Float): Integer', @DScriptGetPlayerArmyRelativeQuarterToEnemyArmyByHandle);
  AUnit.CreateFunction('procedure GetPlayerArmyDirectionToEnemyArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer; var dirx: Float; var diry: Float; var angle: Float)', @DScriptGetPlayerArmyDirectionToEnemyArmyByHandle);
  AUnit.CreateFunction(' function GetPlayerArmyDirectPathToEnemyArmy(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer): Boolean', @DScriptGetPlayerArmyDirectPathToEnemyArmy);
  AUnit.CreateFunction(' function GetPlayerArmyFrontCenterDistToEnemyArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer): Float', @DScriptGetPlayerArmyFrontCenterDistToEnemyArmyByHandle);
  AUnit.CreateFunction('procedure GetPlayerArmyFrontCenterDirToEnemyArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer; var dirx: Float; var diry: Float; var angle: Float)', @DScriptGetPlayerArmyFrontCenterDirToEnemyArmyByHandle);
  AUnit.CreateFunction('procedure GetPlayerArmyDistAndDirToEnemyArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer; var dist: Float; var dirx: Float; var diry: Float)', @DScriptGetPlayerArmyDistAndDirToEnemyArmyByHandle);
  AUnit.CreateFunction('procedure SetPlayerArmyStretchPosByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; posx: Float; posz: Float)', @DScriptSetPlayerArmyStretchPosByHandle);
  AUnit.CreateFunction('procedure GetPlayerArmyStretchPosByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; var posx: Float; var posz: Float)', @DScriptGetPlayerArmyStretchPosByHandle);
  AUnit.CreateFunction('procedure GetPlayerArmyStretchPosDistAndDirToArmy(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer; dist: Float; dirx: Float; diry: Float)', @DScriptGetPlayerArmyStretchPosDistAndDirToArmy);
  AUnit.CreateFunction('procedure GetPlayerArmyStretchPosDistAndDirToEnemyArmy(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer; var dist: Float; var dirx: Float; var diry: Float)', @DScriptGetPlayerArmyStretchPosDistAndDirToEnemyArmy);
  AUnit.CreateFunction(' function PlayerArmyCheckLineToEnemyArmy(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer): boolean', @DScriptPlayerArmyCheckLineToEnemyArmy);
  AUnit.CreateFunction(' function PlayerArmyCheckLineToPoint(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; x,y: Float): boolean', @DScriptPlayerArmyCheckLineToPoint);
  AUnit.CreateFunction(' function PlayerArmyCheckLinePointToPoint(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; x1,y1, x2,y2: Float): boolean', @DScriptPlayerArmyCheckLinePointToPoint);
  AUnit.CreateFunction(' function PlayerArmyTestLineToEnemyArmy(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer; var resx, resy: Float): boolean', @DScriptPlayerArmyTestLineToEnemyArmy);
  AUnit.CreateFunction(' function PlayerArmyTestLineToPoint(plhandle: Integer; armyindex: Integer; x, y: Float; var resx, resy: Float): boolean', @DScriptPlayerArmyTestLineToPoint);
  AUnit.CreateFunction(' function PlayerArmyGroupSideLeftRight(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; groupindex: integer): integer', @DScriptPlayerArmyGroupSideLeftRight);
  AUnit.CreateFunction(' function GetPlayersLogicPointMaxDistance: Float', @DScriptGetPlayersLogicPointMaxDistance);
  AUnit.CreateFunction('procedure SetPlayersLogicPointMaxDistance(amaxdistance: Float)', @DScriptSetPlayersLogicPointMaxDistance);
  AUnit.CreateFunction(' function GetPlayersLogicPointMaxAngle: Float', @DScriptGetPlayersLogicPointMaxAngle);
  AUnit.CreateFunction('procedure SetPlayersLogicPointMaxAngle(amaxangle: Float)', @DScriptSetPlayersLogicPointMaxAngle);
  AUnit.CreateFunction('procedure DeletePlayerByHandle(plhandle: Integer)', @DScriptDeletePlayerByHandle);
  AUnit.CreateFunction('procedure AddPlayerEnemyPlayerByHandle(plhandle, enemyplhandle: Integer)', @DScriptAddPlayerEnemyPlayerByHandle);
  AUnit.CreateFunction('procedure AddPlayerFriendPlayerByHandle(plhandle, friendplhandle: Integer)', @DScriptAddPlayerFriendPlayerByHandle);
  AUnit.CreateFunction('procedure DeletePlayerEnemyPlayerByHandle(plhandle, enemyplhandle: Integer)', @DScriptDeletePlayerEnemyPlayerByHandle);
  AUnit.CreateFunction('procedure DeletePlayerFriendPlayerByHandle(plhandle, friendplhandle: Integer)', @DScriptDeletePlayerFriendPlayerByHandle);
  AUnit.CreateFunction('procedure ClearEnemyPlayersByHandle(plhandle: Integer)', @DScriptClearEnemyPlayersByHandle);
  AUnit.CreateFunction('procedure ClearFriendPlayersByHandle(plhandle: Integer)', @DScriptClearFriendPlayersByHandle);
  AUnit.CreateFunction(' function GetPlayerRaceNameByHandle(plhandle: Integer): String', @DScriptGetPlayerRaceNameByHandle);
  AUnit.CreateFunction(' function GetPlayerRaceTagByHandle(plhandle: Integer): Integer', @DScriptGetPlayerRaceTagByHandle);
  AUnit.CreateFunction(' function GetPlayerRaceIndexByHandle(plhnd: Integer): Integer', @DScriptGetPlayerRaceIndexByHandle);
  AUnit.CreateFunction('procedure SetPlayerRaceNameByHandle(const plhnd: Integer; const racename: String)', @DScriptSetPlayerRaceNameByHandle);
  AUnit.CreateFunction('procedure SetPlayerRaceTagByHandle(const plhnd, racetag: Integer)', @DScriptSetPlayerRaceTagByHandle);
  AUnit.CreateFunction('procedure SetPlayerRaceIndexByHandle(const plhnd, raceindex: Integer)', @DScriptSetPlayerRaceIndexByHandle);
  AUnit.CreateFunction(' function GetPlayersGlobalStateMachineEnabled(plhandle: Integer): Boolean', @DScriptGetPlayersGlobalStateMachineEnabled);
  AUnit.CreateFunction('procedure SetPlayersGlobalStateMachineEnabled(plhandle: Integer; enabled: boolean)', @DScriptSetPlayersGlobalStateMachineEnabled);
  AUnit.CreateFunction('procedure SetPlayerStretchBrushRestrictMode(plhandle: Integer; value: Boolean)', @DScriptSetPlayerStretchBrushRestrictMode);
  AUnit.CreateFunction(' function GetPlayerStretchBrushRestrictMode(plhandle: Integer): Boolean', @DScriptGetPlayerStretchBrushRestrictMode);
  AUnit.CreateFunction('procedure SetPlayerStretchBrushRestrictLTPoint(plhandle: Integer; ltpointx, ltpointy: Float)', @DScriptSetPlayerStretchBrushRestrictLTPoint);
  AUnit.CreateFunction('procedure SetPlayerStretchBrushRestrictRBPoint(plhandle: Integer; rbpointx, rbpointy: Float)', @DScriptSetPlayerStretchBrushRestrictRBPoint);
  AUnit.CreateFunction('procedure GetPlayerStretchBrushRestrictLTPoint(plhandle: Integer; var ltpointx: Float; var ltpointy: Float)', @DScriptGetPlayerStretchBrushRestrictLTPoint);
  AUnit.CreateFunction('procedure GetPlayerStretchBrushRestrictRBPoint(plhandle: Integer; var rbpointx: Float; var rbpointy: Float)', @DScriptGetPlayerStretchBrushRestrictRBPoint);
  AUnit.CreateFunction(' function GetPlayerArmyDistanceToPointByHandle(plhandle: Integer; armyindex: Integer; px, pz: Float): Float', @DScriptGetPlayerArmyDistanceToPointByHandle);
  AUnit.CreateFunction(' function GetPlayerEnemyArmyDistanceToPointByHandle(plhandle: Integer; armyindex: Integer; px, pz: Float): Float', @DScriptGetPlayerEnemyArmyDistanceToPointByHandle);
  AUnit.CreateFunction('procedure PlayerMoveToPlayerByHandle(plhandle, toplhandle: Integer)', @DScriptPlayerMoveToPlayerByHandle);
  AUnit.CreateFunction(' function GetPlayerArmyValueIndExistedByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer): Boolean', @DScriptGetPlayerArmyValueIndExistedByHandle);
  AUnit.CreateFunction(' function GetPlayerArmyValueKeyExistedByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const key: String): Boolean', @DScriptGetPlayerArmyValueKeyExistedByHandle);
  AUnit.CreateFunction('procedure SetPlayersSLogicFrmPoint(mindistance, maxdistance, maxangle: Float)', @DScriptSetPlayersSLogicFrmPoint);
  AUnit.CreateFunction('procedure GetPlayersSLogicFrmPoint(var mindistance: Float; var maxdistance: Float; var maxangle: Float)', @DScriptGetPlayersSLogicFrmPoint);
  AUnit.CreateFunction('procedure SetPlayerStretchBrushUseOffset(plhandle: Integer; useoffset: Boolean; offsetx, offsety, offsetz: Float)', @DScriptSetPlayerStretchBrushUseOffset);
  AUnit.CreateFunction('procedure GetPlayerStretchBrushUseOffset(plhandle: Integer; var useoffset: Boolean; var offsetx: Float; var offsety: Float; var offsetz: Float)', @DScriptGetPlayerStretchBrushUseOffset);
  AUnit.CreateFunction(' function GetSLogicFrmMaxWidth: Float', @DScriptGetSLogicFrmMaxWidth);
  AUnit.CreateFunction('procedure SetAllFormationLogicsMaxWidth(cmaxwidth: Float)', @DScriptSetAllFormationLogicsMaxWidth);
  AUnit.CreateFunction(' function GetSLogicTestLineDistance(vstartx, vstartz, vdirx, vdirz: Float): Float', @DScriptGetSLogicTestLineDistance);
  AUnit.CreateFunction('procedure GetCastlePlayerBounds(plhandle: Integer; var minx, maxx, miny, maxy: Float)', @DScriptGetCastlePlayerBounds);
  AUnit.CreateFunction(' function GetCastlePlayerOuterBarbakanHandle(plhandle: Integer): Integer', @DScriptGetCastlePlayerOuterBarbakanHandle);
  AUnit.CreateFunction(' function GetPlayerStretchLogicLinesGO(plhandle: Integer): Integer', @DScriptGetPlayerStretchLogicLinesGO);
  AUnit.CreateFunction('procedure SetPlayerStretchLogicLinesGO(plhandle: Integer; gohandle: Integer)', @DScriptSetPlayerStretchLogicLinesGO);
  AUnit.CreateFunction(' function GetPlayersStretchLogicLinesWallMode: Boolean', @DScriptGetPlayersStretchLogicLinesWallMode);
  AUnit.CreateFunction('procedure SetPlayersStretchLogicLinesWallMode(awallmode: Boolean)', @DScriptSetPlayersStretchLogicLinesWallMode);
  AUnit.CreateFunction(' function GetPlayersStretchTransferDist: Float', @DScriptGetPlayersStretchTransferDist);
  AUnit.CreateFunction('procedure SetPlayersStretchTransferDist(adist: Float)', @DScriptSetPlayersStretchTransferDist);
  AUnit.CreateFunction(' function PlayerGetArmySegmentDistanceByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; x1, z1, x2, z2: Float): Float', @DScriptPlayerGetArmySegmentDistanceByHandle);
  AUnit.CreateFunction(' function SLogicFrmPointGetPath(const startx, starty, endx, endy: Float): Boolean', @DScriptSLogicFrmPointGetPath);
  AUnit.CreateFunction(' function SLogicGetTrackPointsCount: Integer', @DScriptSLogicGetTrackPointsCount);
  AUnit.CreateFunction('procedure SLogicGetTrackPointByIndex(const ind: Integer; var posx, posy: Float)', @DScriptSLogicGetTrackPointByIndex);
  AUnit.CreateFunction(' function SLogicFrmRotateGetReactionRadius: Float', @DScriptSLogicFrmRotateGetReactionRadius);
  AUnit.CreateFunction('procedure SLogicFrmRotateSetReactionRadius(aradius: Float)', @DScriptSLogicFrmRotateSetReactionRadius);
  AUnit.CreateFunction(' function SLogicFrmRotateGetStretchRadius: Float', @DScriptSLogicFrmRotateGetStretchRadius);
  AUnit.CreateFunction('procedure SLogicFrmRotateSetStretchRadius(aradius: Float)', @DScriptSLogicFrmRotateSetStretchRadius);
  AUnit.CreateFunction(' function SLogicFrmRotateGetUseStretchRadius: Boolean', @DScriptSLogicFrmRotateGetUseStretchRadius);
  AUnit.CreateFunction('procedure SLogicFrmRotateSetUseStretchRadius(avalue: Boolean)', @DScriptSLogicFrmRotateSetUseStretchRadius);
  AUnit.CreateFunction(' function SLogicFrmRotateGetStretchResult: Integer', @DScriptSLogicFrmRotateGetStretchResult);
  AUnit.CreateFunction('procedure SLogicFrmRotateGetPosition(var posx: Float; var posy: Float; var posz: Float)', @DScriptSLogicFrmRotateGetPosition);
  AUnit.CreateFunction(' function SLogicFrmRotateGetAlignPosition: Boolean', @DScriptSLogicFrmRotateGetAlignPosition);
  AUnit.CreateFunction('procedure SLogicFrmRotateSetAlignPosition(avalue: Boolean)', @DScriptSLogicFrmRotateSetAlignPosition);
  AUnit.CreateFunction(' function SLogicFrmRotateGetAlignDefDirection: Boolean', @DScriptSLogicFrmRotateGetAlignDefDirection);
  AUnit.CreateFunction('procedure SLogicFrmRotateSetAlignDefDirection(avalue: Boolean)', @DScriptSLogicFrmRotateSetAlignDefDirection);
  AUnit.CreateFunction(' function SLogicFrmRotateGetBlockRadius: Float', @DScriptSLogicFrmRotateGetBlockRadius);
  AUnit.CreateFunction('procedure SLogicFrmRotateSetBlockRadius(aradius: Float)', @DScriptSLogicFrmRotateSetBlockRadius);
  AUnit.CreateFunction(' function SLogicFrmRotateGetSamplingDirRadius: Float', @DScriptSLogicFrmRotateGetSamplingDirRadius);
  AUnit.CreateFunction('procedure SLogicFrmRotateSetSamplingDirRadius(aradius: Float)', @DScriptSLogicFrmRotateSetSamplingDirRadius);
  AUnit.CreateFunction(' function SLogicFrmRotateGetDeltaAngle: Float', @DScriptSLogicFrmRotateGetDeltaAngle);
  AUnit.CreateFunction('procedure SLogicFrmRotateSetDeltaAngle(angle: Float)', @DScriptSLogicFrmRotateSetDeltaAngle);
  AUnit.CreateFunction('procedure SLogicFrmRotateGetDirection(var dirx: Float; var diry: Float; var dirz: Float)', @DScriptSLogicFrmRotateGetDirection);
  AUnit.CreateFunction(' function SLogicFrmRotateGetFindFreePosition: Boolean', @DScriptSLogicFrmRotateGetFindFreePosition);
  AUnit.CreateFunction('procedure SLogicFrmRotateSetFindFreePosition(avalue: Boolean)', @DScriptSLogicFrmRotateSetFindFreePosition);
  AUnit.CreateFunction(' function SLogicFrmRotateGetShift: Float', @DScriptSLogicFrmRotateGetShift);
  AUnit.CreateFunction('procedure SLogicFrmRotateSetShift(avalue: Float)', @DScriptSLogicFrmRotateSetShift);
  AUnit.CreateFunction(' function SLogicFrmRotateGetRowShift: Float', @DScriptSLogicFrmRotateGetRowShift);
  AUnit.CreateFunction('procedure SLogicFrmRotateSetRowShift(avalue: Float)', @DScriptSLogicFrmRotateSetRowShift);
  AUnit.CreateFunction(' function SLogicFrmRotateGetMaxWidth: Float', @DScriptSLogicFrmRotateGetMaxWidth);
  AUnit.CreateFunction('procedure SLogicFrmRotateSetMaxWidth(avalue: Float)', @DScriptSLogicFrmRotateSetMaxWidth);
  AUnit.CreateFunction(' function SLogicFrmRotateGetMaxGroupsDist: Float', @DScriptSLogicFrmRotateGetMaxGroupsDist);
  AUnit.CreateFunction('procedure SLogicFrmRotateSetMaxGroupsDist(avalue: Float)', @DScriptSLogicFrmRotateSetMaxGroupsDist);
  AUnit.CreateFunction(' function SLogicFrmRotateGetMaxGroupsAngle: Float', @DScriptSLogicFrmRotateGetMaxGroupsAngle);
  AUnit.CreateFunction('procedure SLogicFrmRotateSetMaxGroupsAngle(avalue: Float)', @DScriptSLogicFrmRotateSetMaxGroupsAngle);
  AUnit.CreateFunction(' function SLogicFrmRotateGetUseReflect: Boolean', @DScriptSLogicFrmRotateGetUseReflect);
  AUnit.CreateFunction('procedure SLogicFrmRotateSetUseReflect(avalue: Boolean)', @DScriptSLogicFrmRotateSetUseReflect);
  AUnit.CreateFunction(' function SLogicFrmRotateGetStaticDir: Boolean', @DScriptSLogicFrmRotateGetStaticDir);
  AUnit.CreateFunction('procedure SLogicFrmRotateSetStaticDir(avalue: Boolean)', @DScriptSLogicFrmRotateSetStaticDir);
  AUnit.CreateFunction(' function SLogicFrmRotateGetUsePointFormation: Boolean', @DScriptSLogicFrmRotateGetUsePointFormation);
  AUnit.CreateFunction('procedure SLogicFrmRotateSetUsePointFormation(avalue: Boolean)', @DScriptSLogicFrmRotateSetUsePointFormation);
  AUnit.CreateFunction(' function SLogicFrmRotateGetUseLinesFormation: Boolean', @DScriptSLogicFrmRotateGetUseLinesFormation);
  AUnit.CreateFunction('procedure SLogicFrmRotateSetUseLinesFormation(avalue: Boolean)', @DScriptSLogicFrmRotateSetUseLinesFormation);
  AUnit.CreateFunction('procedure ClearPlayerGameObjectsByHandle(plhandle: Integer)', @DScriptClearPlayerGameObjectsByHandle);
  AUnit.CreateFunction(' function GetPlayerCountOfGroupsByName(plname: String): Integer', @DScriptGetPlayerCountOfGroupsByName);
  AUnit.CreateFunction(' function GetPlayerCountOfGroupsByHandle(plhandle: Integer): Integer', @DScriptGetPlayerCountOfGroupsByHandle);
  AUnit.CreateFunction('procedure SetPlayerArmyTagByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; ctag: String)', @DScriptSetPlayerArmyTagByHandle);
  AUnit.CreateFunction(' function GetPlayerArmyTagByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean): String', @DScriptGetPlayerArmyTagByHandle);
  AUnit.CreateFunction(' function GetPlayerArmyStackCountByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean): Integer', @DScriptGetPlayerArmyStackCountByHandle);
  AUnit.CreateFunction('procedure GetPlayerArmyStackKeyValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; stackindex: Integer; var key: String; var value: String)', @DScriptGetPlayerArmyStackKeyValueByHandle);
  AUnit.CreateFunction('procedure FastClearPlayers(const pathdatathreadsafeclean: Boolean)', @DScriptFastClearPlayers);
  AUnit.CreateFunction(' function IsExistsGameObjectProperty(const racename: String; const basename: String): Boolean', @DScriptIsExistsGameObjectProperty);
  AUnit.CreateFunction(' function GetPlayerProgressOnLanByHandle(plhnd: Integer): Boolean', @DScriptGetPlayerProgressOnLanByHandle);
  AUnit.CreateFunction('procedure SetPlayerProgressOnLanByHandle(plhnd: Integer; val: Boolean)', @DScriptSetPlayerProgressOnLanByHandle);
  AUnit.CreateFunction(' function GetPlayerProgressOnEditByHandle(plhnd: Integer): Boolean', @DScriptGetPlayerProgressOnEditByHandle);
  AUnit.CreateFunction('procedure SetPlayerProgressOnEditByHandle(plhnd: Integer; val: Boolean)', @DScriptSetPlayerProgressOnEditByHandle);
  AUnit.CreateFunction(' function GetPlayerProgressOnceByHandle(plhnd: Integer): Boolean', @DScriptGetPlayerProgressOnceByHandle);
  AUnit.CreateFunction('procedure SetPlayerProgressOnceByHandle(plhnd: Integer; val: Boolean)', @DScriptSetPlayerProgressOnceByHandle);
  AUnit.CreateFunction(' function GetPlayerGlobalBeforeSaveStateName(plhnd: Integer): String', @DScriptGetPlayerGlobalBeforeSaveStateName);
  AUnit.CreateFunction('procedure SetPlayerGlobalBeforeSaveStateName(plhnd: Integer; state: String)', @DScriptSetPlayerGlobalBeforeSaveStateName);
  AUnit.CreateFunction(' function GetPlayerGlobalAfterLoadStateName(plhnd: Integer): String', @DScriptGetPlayerGlobalAfterLoadStateName);
  AUnit.CreateFunction('procedure SetPlayerGlobalAfterLoadStateName(plhnd: Integer; state: String)', @DScriptSetPlayerGlobalAfterLoadStateName);
  AUnit.CreateFunction(' function GetPlayerGroupsBeforeSaveStateName(plhnd: Integer): String', @DScriptGetPlayerGroupsBeforeSaveStateName);
  AUnit.CreateFunction('procedure SetPlayerGroupsBeforeSaveStateName(plhnd: Integer; state: String)', @DScriptSetPlayerGroupsBeforeSaveStateName);
  AUnit.CreateFunction(' function GetPlayerGroupsAfterLoadStateName(plhnd: Integer): String', @DScriptGetPlayerGroupsAfterLoadStateName);
  AUnit.CreateFunction('procedure SetPlayerGroupsAfterLoadStateName(plhnd: Integer; state: String)', @DScriptSetPlayerGroupsAfterLoadStateName);
  AUnit.CreateFunction(' function GetPlayerProgressSectionMax: Integer', @DScriptGetPlayerProgressSectionMax);
  AUnit.CreateFunction('procedure SetPlayerProgressSectionMax(val: Integer)', @DScriptSetPlayerProgressSectionMax);
  AUnit.CreateFunction(' function GetPlayerProgressSectionMaxByHandle(plhnd: Integer): Integer', @DScriptGetPlayerProgressSectionMaxByHandle);
  AUnit.CreateFunction('procedure SetPlayerProgressSectionMaxByHandle(plhnd: Integer; val: Integer)', @DScriptSetPlayerProgressSectionMaxByHandle);
  AUnit.CreateFunction(' function GetPlayerProgressSectionAutoClear(plhnd: Integer): Boolean', @DScriptGetPlayerProgressSectionAutoClear);
  AUnit.CreateFunction('procedure SetPlayerProgressSectionAutoClear(plhnd: Integer; val: Boolean)', @DScriptSetPlayerProgressSectionAutoClear);
  AUnit.CreateFunction(' function GetPlayerProgressSectionAutoClearInterval(plhnd: Integer): Integer', @DScriptGetPlayerProgressSectionAutoClearInterval);
  AUnit.CreateFunction('procedure SetPlayerProgressSectionAutoClearInterval(plhnd, val: Integer)', @DScriptSetPlayerProgressSectionAutoClearInterval);
  AUnit.CreateFunction(' function GetPlayerProgressSectionCount(plhnd: Integer): Integer', @DScriptGetPlayerProgressSectionCount);
  AUnit.CreateFunction(' function GetPlayerProgressSectionIntervalByIndex(plhnd, psindex: Integer): Integer', @DScriptGetPlayerProgressSectionIntervalByIndex);
  AUnit.CreateFunction(' function GetPlayerProgressSectionCountGOByIndex(plhnd, psindex: Integer): Integer', @DScriptGetPlayerProgressSectionCountGOByIndex);
  AUnit.CreateFunction(' function GetPlayerProgressSectionIndexByInterval(plhnd, psinterval: Integer): Integer', @DScriptGetPlayerProgressSectionIndexByInterval);
  AUnit.CreateFunction(' function GetOrAddPlayerProgressSectionByInterval(plhnd, psinterval: Integer): Integer', @DScriptGetOrAddPlayerProgressSectionByInterval);
  AUnit.CreateFunction('procedure SetPlayerProgressSectionOnReachedFuncByIndex(plhnd, psindex: Integer; psfunc: String)', @DScriptSetPlayerProgressSectionOnReachedFuncByIndex);
  AUnit.CreateFunction(' function GetPlayerProgressSectionOnReachedFuncByIndex(plhnd, psindex: Integer): String', @DScriptGetPlayerProgressSectionOnReachedFuncByIndex);
  AUnit.CreateFunction(' function GetPlayerProgressSectionGOHandleByIndex(plhnd, psindex, goindex: Integer): Integer', @DScriptGetPlayerProgressSectionGOHandleByIndex);
  AUnit.CreateFunction(' function GetProgressPlayersThread: Boolean', @DScriptGetProgressPlayersThread);
  AUnit.CreateFunction('procedure SetProgressPlayersThread(const v: Boolean)', @DScriptSetProgressPlayersThread);
  AUnit.CreateFunction(' function GetProgressPlayersPriority: Integer', @DScriptGetProgressPlayersPriority);
  AUnit.CreateFunction('procedure SetProgressPlayersPriority(const v: Integer)', @DScriptSetProgressPlayersPriority);
  AUnit.CreateFunction(' function GetProgressPlayersPerformance: Float', @DScriptGetProgressPlayersPerformance);
  AUnit.CreateFunction('procedure SetProgressMaxDisabled(const v: Boolean)', @DScriptSetProgressMaxDisabled);
  AUnit.CreateFunction(' function GetProgressMaxDisabled: Boolean', @DScriptGetProgressMaxDisabled);
  Result := True;
end;

function Sub_0068B7D8(AUnit: TDSUnit): Boolean;
begin
  Result := RegisterUnit(AUnit);
end;

{ 0x00694108 }
function DScriptGetPlayerEnabled(const playername: AnsiString): Boolean; stdcall;
var P: TXPlayer;
begin
  P := FindPlayer(playername);
  if P <> nil then Result := P.Sub_0078E2F8 else Result := False;
end;

{ 0x00694140 }
procedure DScriptSetPlayerEnabled(const playername: AnsiString; enabled: Boolean); stdcall;
var P: TXPlayer;
begin
  P := FindPlayer(playername);
  if P <> nil then P.FEnabled := enabled;
end;

{ 0x00694178 }
function DScriptGetPlayerStatic(const playername: AnsiString): Boolean; stdcall;
var P: TXPlayer;
begin
  P := FindPlayer(playername);
  if P <> nil then Result := P.FStatic else Result := False;
end;

{ 0x006941B0 }
procedure DScriptSetPlayerStatic(const playername: AnsiString; Static: Boolean); stdcall;
var P: TXPlayer;
begin
  P := FindPlayer(playername);
  if P <> nil then P.FStatic := Static;
end;

{ 0x006941E8 }
procedure DScriptSetPlayerValueByHandle(plhandle: Integer; const key: AnsiString; const value: AnsiString); stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then P.FStateMachine.Sub_00863FD0(key, value);
end;

{ 0x00694210 }
function DScriptGetPlayerValueByHandle(plhandle: Integer; const key: AnsiString): AnsiString; stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  Result := '';
  if P <> nil then Result := P.FStateMachine.Sub_00863FB4(key);
end;

{ 0x00694248 }
procedure DScriptSetPlayerIntValueByHandle(plhandle: Integer; const key: AnsiString; value: Integer); stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then P.FStateMachine.Sub_008640F4(key, value);
end;

{ 0x00694270 }
function DScriptGetPlayerIntValueByHandle(plhandle: Integer; const key: AnsiString): Integer; stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then Result := P.FStateMachine.Sub_0086409C(key) else Result := 0;
end;

{ 0x00694298 }
procedure DScriptSetPlayerFloatValueByHandle(plhandle: Integer; const key: AnsiString; value: Single); stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then P.FStateMachine.Sub_00864040(key, value);
end;

{ 0x006942C0 }
function DScriptGetPlayerFloatValueByHandle(plhandle: Integer; const key: AnsiString): Single; stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  Result := 0;
  if P <> nil then Result := P.FStateMachine.Sub_00863FDC(key);
end;

{ 0x006942F4 }
function DScriptGetPlayerBoolValueByHandle(plhandle: Integer; const key: AnsiString): Boolean; stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then Result := P.FStateMachine.Sub_0086414C(key) else Result := False;
end;

{ 0x0069431C }
procedure DScriptSetPlayerBoolValueByHandle(plhandle: Integer; const key: AnsiString; value: Boolean); stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then P.FStateMachine.Sub_008641D8(key, value);
end;

{ 0x00694344 }
procedure DScriptSetPlayerValueIndByHandle(plhandle: Integer; index: Integer; const value: AnsiString); stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then P.FStateMachine.Sub_0086422C(index, value);
end;

{ 0x0069436C }
function DScriptGetPlayerValueIndByHandle(plhandle: Integer; index: Integer): AnsiString; stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then Result := P.FStateMachine.Sub_00864210(index) else Result := '';
end;

{ 0x006943A4 }
function DScriptGetPlayerIntValueIndByHandle(plhandle: Integer; index: Integer): Integer; stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then Result := P.FStateMachine.Sub_008642F8(index) else Result := 0;
end;

{ 0x006943CC }
procedure DScriptSetPlayerIntValueIndByHandle(plhandle: Integer; index: Integer; value: Integer); stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then P.FStateMachine.Sub_00864350(index, value);
end;

{ 0x006943F4 }
function DScriptGetPlayerFloatValueIndByHandle(plhandle: Integer; index: Integer): Single; stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then Result := P.FStateMachine.Sub_00864238(index) else Result := 0;
end;

{ 0x00694428 }
procedure DScriptSetPlayerFloatValueIndByHandle(plhandle: Integer; index: Integer; value: Single); stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then P.FStateMachine.Sub_0086429C(index, value);
end;

{ 0x00694450 }
function DScriptGetPlayerBoolValueIndByHandle(plhandle: Integer; index: Integer): Boolean; stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then Result := P.FStateMachine.Sub_008643A8(index) else Result := False;
end;

{ 0x00694478 }
procedure DScriptSetPlayerBoolValueIndByHandle(plhandle: Integer; index: Integer; value: Boolean); stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then P.FStateMachine.Sub_0086444C(index, value);
end;

{ 0x006944A0 }
procedure DScriptPlayerExecuteStateByHandle(plhandle: Integer; const state: AnsiString); stdcall;
var P: TXPlayer; S: AnsiString;
begin
  S := state;
  P := PlayerOf(plhandle);
  if P <> nil then P.FStateMachine.Sub_008638E0(S);
end;

{ 0x006944FC }
function DScriptGetPlayerControlMode(const playername: AnsiString): AnsiString; stdcall;
var P: TXPlayer;
begin
  P := FindPlayer(playername);
  if P <> nil then Result := ValueReader.Sub_00846DC4(P.FControlMode)
  else Result := ValueReader.Sub_00846DC4(0);
end;

{ 0x0069454C }
procedure DScriptSetPlayerControlMode(const playername: AnsiString; const controlmode: AnsiString); stdcall;
var P: TXPlayer;
begin
  P := FindPlayer(playername);
  if P <> nil then P.Sub_0078E444(ValueReader.Sub_00846DE4(controlmode));
end;

{ 0x00694590 }
function DScriptGetPlayerControlModeByHandle(plhandle: Integer): AnsiString; stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then Result := ValueReader.Sub_00846DC4(P.FControlMode)
  else Result := ValueReader.Sub_00846DC4(0);
end;

{ 0x006945C8 }
procedure DScriptSetPlayerControlModeByHandle(plhandle: Integer; const controlmode: AnsiString); stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then P.Sub_0078E444(ValueReader.Sub_00846DE4(controlmode));
end;

{ 0x006945F8 }
function DScriptGetPlayerControlModeIntByHandle(plhandle: Integer): Integer; stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then Result := P.FControlMode else Result := 0;
end;

{ 0x00694618 }
procedure DScriptSetPlayerControlModeIntByHandle(plhandle: Integer; controlmode: Integer); stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then P.Sub_0078E444(Byte(controlmode));
end;

{ 0x00694638 }
procedure DScriptPlayerGameObjectsSwitchToState(const playername: AnsiString; const statename: AnsiString); stdcall;
var P: TXPlayer; I: Integer;
begin
  P := FindPlayer(playername);
  if P <> nil then
    for I := 0 to P.Sub_0078EDEC - 1 do
      P.Sub_0078E3E8(I).Sub_007CA2FC(statename);
end;

{ 0x00694698 }
procedure DScriptPlayerGameObjectByBaseNameSwitchToState(const playername: AnsiString; const basename: AnsiString; const statename: AnsiString); stdcall;
var P: TXPlayer; I: Integer; Base, S: AnsiString;
begin
  Base := basename;
  P := FindPlayer(playername);
  if P <> nil then
    for I := 0 to P.Sub_0078EDEC - 1 do
    begin
      S := P.Sub_0078E3E8(I).Sub_007C7DB8;
      if SameText(S, Base) then
        P.Sub_0078E3E8(I).Sub_007CA2FC(statename);
    end;
end;

{ 0x00694758 }
function DScriptGetPlayerCountOfGameObjects(const playername: AnsiString): Integer; stdcall;
var P: TXPlayer;
begin
  P := FindPlayer(playername);
  if P <> nil then Result := P.Sub_0078EDEC else Result := 0;
end;

{ 0x00694790 }
function DScriptCreatePlayerGameObject(const playername: AnsiString; const racename: AnsiString; const basename: AnsiString; positionx: Single; positiony: Single; positionz: Single): AnsiString; stdcall;
var P: TXPlayer; G: TXGameObject; Pos: TAffineVector;
begin
  P := FindPlayer(playername);
  Result := '';
  if P <> nil then
  begin
    Pos[0] := positionx; Pos[1] := positiony; Pos[2] := positionz;
    G := P.Sub_0078EC3C(racename, basename, Pos, 0, 0, 0, 0, 0, 0, 0);
    if G <> nil then Result := G.Sub_007C7D48;
  end;
end;

{ 0x00694814 }
function DScriptGetPlayerNameByIndex(playerindex: Integer): AnsiString; stdcall;
var P: TXPlayer;
begin
  if Players <> nil then P := Players.Sub_0078F8E4(playerindex) else P := nil;
  if P <> nil then Result := P.FName else Result := '';
end;

{ 0x00694860 }
procedure DScriptSetPlayerNameByIndex(playerindex: Integer; const newplayername: AnsiString); stdcall;
var P: TXPlayer;
begin
  if Players <> nil then P := Players.Sub_0078F8E4(playerindex) else P := nil;
  if P <> nil then P.FName := newplayername;
end;

{ 0x006948A0 }
function DScriptGetPlayerHandleByIndex(playerindex: Integer): Integer; stdcall;
var P: TXPlayer;
begin
  if Players <> nil then P := Players.Sub_0078F8E4(playerindex) else P := nil;
  Result := HandleOf(P);
end;

{ 0x006948D4 }
function DScriptGetPlayerControlModeByIndex(playerindex: Integer): AnsiString; stdcall;
var P: TXPlayer;
begin
  if Players <> nil then P := Players.Sub_0078F8E4(playerindex) else P := nil;
  if P <> nil then Result := ValueReader.Sub_00846DC4(P.FControlMode) else Result := '';
end;

{ 0x00694920 }
function DScriptGetCountOfPlayers: Integer; stdcall;
begin
  if Players <> nil then Result := Players.Sub_0078FFF4 else Result := 0;
end;

{ 0x00694944 }
function DScriptGetPlayerNameByControlMode(const controlmode: AnsiString): AnsiString; stdcall;
var Mode: Byte; I: Integer;
begin
  Result := '';
  Mode := ValueReader.Sub_00846DE4(controlmode);
  if Players <> nil then
    for I := 0 to Players.Sub_0078FFF4 - 1 do
      if Players.Sub_0078F8E4(I).FControlMode = Mode then
      begin
        Result := Players.Sub_0078F8E4(I).FName;
        Exit;
      end;
end;

{ 0x006949C4 }
function DScriptGetPlayerNameInterfaceIO: AnsiString; stdcall;
begin
  if GameManager.FPlayer <> nil then Result := TXPlayer(GameManager.FPlayer).FName else Result := '';
end;

{ 0x00694A08 }
function DScriptGetPlayerHandleInterfaceIO: Integer; stdcall;
begin
  if GameManager <> nil then Result := HandleOf(GameManager.FPlayer) else Result := 0;
end;

{ 0x00694A2C }
function DScriptGetPlayerIndexInterfaceIO: Integer; stdcall;
begin
  if GameManager <> nil then Result := TXPlayer(GameManager.FPlayer).Sub_0078E2B0
  else Result := -1;
end;

{ 0x00694A58 }
procedure DScriptSetPlayerHandleInterfaceIO(const plhandle: Integer); stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then GameManager.SetDirectPlayer(P);
end;

{ 0x00694A88 }
function DScriptCreatePlayer(const playername, racename, controlmode: AnsiString): Integer; stdcall;
var P: TXPlayer;
begin
  P := Project.FPlayers.Sub_0078FE38;
  P.Sub_0078E320(Project.GetRaces.Sub_00572DF0(racename));
  P.FName := playername;
  P.Sub_0078E444(ValueReader.Sub_00846DE4(controlmode));
  Result := HandleOf(P);
end;

{ 0x00694AE0 }
function DScriptCreatePlayerFirst(const playername, racename, controlmode: AnsiString): Integer; stdcall;
var P: TXPlayer;
begin
  P := Project.FPlayers.Sub_0078FE5C;
  P.Sub_0078E320(Project.GetRaces.Sub_00572DF0(racename));
  P.FName := playername;
  P.Sub_0078E444(ValueReader.Sub_00846DE4(controlmode));
  Result := HandleOf(P);
end;

{ 0x00694B38 }
function DScriptCreatePlayerInsert(const playername, racename, controlmode: AnsiString; const index: Integer): Integer; stdcall;
var P: TXPlayer;
begin
  P := Project.FPlayers.Sub_0078FE84(index);
  if P <> nil then
  begin
    P.Sub_0078E320(Project.GetRaces.Sub_00572DF0(racename));
    P.FName := playername;
    P.Sub_0078E444(ValueReader.Sub_00846DE4(controlmode));
  end;
  Result := HandleOf(P);
end;

{ 0x00694B98 }
procedure DScriptExchangePlayerIndex(const index1, index2: Integer); stdcall;
begin
  Project.FPlayers.Sub_0078FE14(index1, index2);
end;

{ 0x00694BB8 }
function DScriptCreatePlayerGameObject2(const playername: AnsiString; const racename: AnsiString; const basename: AnsiString; const meshname: AnsiString; const materialname: AnsiString; positionx: Single; positiony: Single; positionz: Single): AnsiString; stdcall;
var P: TXPlayer; G: TXGameObject; Pos: TAffineVector;
begin
  P := FindPlayer(playername);
  Result := '';
  if P <> nil then
  begin
    Pos[0] := positionx; Pos[1] := positiony; Pos[2] := positionz;
    G := P.Sub_0078EC3C(racename, basename, Pos, 0, 0, 0, 0, 0, 0, 0);
    if G <> nil then
    begin
      Result := G.Sub_007C7D48;
      G.Sub_007C7470(meshname);
      G.Sub_007C7CBC(materialname);
    end;
  end;
end;

{ 0x00694C50 }
procedure DScriptClearPlayers; stdcall;
begin
  Project.FPlayers.Sub_0078FFB0;
end;

{ 0x00694C64 }
function DScriptGetIsEnemyPlayers(const playername1: AnsiString; const playername2: AnsiString): Boolean; stdcall;
var P1, P2: TXPlayer;
begin
  Result := False;
  if Players <> nil then
  begin
    P1 := Players.Sub_0078F90C(playername1);
    P2 := Players.Sub_0078F90C(playername2);
    if P1 <> nil then Result := P1.Sub_0078EBD8(P2);
  end;
end;

{ 0x00694CB8 }
function DScriptGetIsFriendPlayers(const playername1: AnsiString; const playername2: AnsiString): Boolean; stdcall;
var P1, P2: TXPlayer;
begin
  Result := False;
  if Players <> nil then
  begin
    P1 := Players.Sub_0078F90C(playername1);
    P2 := Players.Sub_0078F90C(playername2);
    if P1 <> nil then Result := P1.Sub_0078EB78(P2);
  end;
end;

{ 0x00694D0C }
function DScriptGetIsFriendPlayersByHandle(playerhandle1: Integer; playerhandle2: Integer): Boolean; stdcall;
var P1, P2: TXPlayer;
begin
  Result := False;
  if Players <> nil then
  begin
    P1 := PlayerOf(playerhandle1);
    P2 := PlayerOf(playerhandle2);
    if P1 <> nil then Result := P1.Sub_0078EB78(P2);
  end;
end;

{ 0x00694D54 }
function DScriptGetIsEnemyPlayersByHandle(playerhandle1: Integer; playerhandle2: Integer): Boolean; stdcall;
var P1, P2: TXPlayer;
begin
  Result := False;
  if Players <> nil then
  begin
    P1 := PlayerOf(playerhandle1);
    P2 := PlayerOf(playerhandle2);
    if P1 <> nil then Result := P1.Sub_0078EBD8(P2);
  end;
end;

{ 0x00694D9C }
function DScriptCreatePlayerGameObjectHandle(const playername: AnsiString; const racename: AnsiString; const basename: AnsiString; positionx: Single; positiony: Single; positionz: Single): Integer; stdcall;
var P: TXPlayer; G: TXGameObject; Pos: TAffineVector;
begin
  P := FindPlayer(playername);
  Result := 0;
  if P <> nil then
  begin
    Pos[0] := positionx; Pos[1] := positiony; Pos[2] := positionz;
    G := P.Sub_0078EC3C(racename, basename, Pos, 0, 0, 0, 0, 0, 0, 0);
    if G <> nil then Result := HandleOf(G);
  end;
end;

{ 0x00694E10 }
function DScriptCreatePlayerGameObjectHandleByHandle(const playerhandle: Integer; const racename: AnsiString; const basename: AnsiString; positionx: Single; positiony: Single; positionz: Single): Integer; stdcall;
var P: TXPlayer; G: TXGameObject; Pos: TAffineVector;
begin
  P := PlayerOf(playerhandle);
  Result := 0;
  if P <> nil then
  begin
    Pos[0] := positionx; Pos[1] := positiony; Pos[2] := positionz;
    G := P.Sub_0078EC3C(racename, basename, Pos, 0, 0, 0, 0, 0, 0, 0);
    if G <> nil then Result := HandleOf(G);
  end;
end;

{ 0x00694E68 }
function DScriptGetCurrentPlayerName: AnsiString; stdcall;
begin
  if Script.Sub_00705D90 then Result := TXPlayer(Script.Sub_00705D38).FName
  else Result := '';
end;

{ 0x00694EA0 }
function DScriptGetPlayerCountOfEnemyPlayers(const playername: AnsiString): Integer; stdcall;
var P: TXPlayer;
begin
  P := Players.Sub_0078F90C(playername);
  if P <> nil then Result := P.Sub_0078EBD0 else Result := 0;
end;

{ 0x00694EC8 }
function DScriptGetPlayerCountOfEnemyPlayersByHandle(playerhandle: Integer): Integer; stdcall;
var P: TXPlayer;
begin
  Result := 0;
  if Players <> nil then
  begin
    P := PlayerOf(playerhandle);
    if P <> nil then Result := P.Sub_0078EBD0;
  end;
end;

{ 0x00694EFC }
function DScriptGetEnemyPlayerNameByIndex(const playername: AnsiString; index: Integer): AnsiString; stdcall;
var P: TXPlayer;
begin
  P := Players.Sub_0078F90C(playername);
  Result := '';
  if (P <> nil) and (index >= 0) and (index < P.Sub_0078EBD0) then
    Result := P.Sub_0078E3A8(index).FName;
end;

{ 0x00694F50 }
function DScriptGetEnemyPlayerHandleByIndex(playerhandle: Integer; index: Integer): Integer; stdcall;
var P, R: TXPlayer;
begin
  R := nil;
  if Players <> nil then
  begin
    P := PlayerOf(playerhandle);
    if (P <> nil) and (index >= 0) and (index < P.Sub_0078EBD0) then
      R := Players.Sub_0078F90C(P.Sub_0078E3A8(index).FName);
  end;
  Result := HandleOf(R);
end;

{ 0x00694FB4 }
function DScriptGetPlayerCountOfFriendPlayersByHandle(playerhandle: Integer): Integer; stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(playerhandle);
  if P <> nil then Result := P.Sub_0078EB70 else Result := 0;
end;

{ 0x00694FD8 }
function DScriptGetFriendPlayerHandleByIndex(playerhandle: Integer; index: Integer): Integer; stdcall;
var P, R: TXPlayer;
begin
  R := nil;
  if Players <> nil then
  begin
    P := PlayerOf(playerhandle);
    if (P <> nil) and (index >= 0) and (index < P.Sub_0078EB70) then
      R := Players.Sub_0078F90C(P.Sub_0078E380(index).FName);
  end;
  Result := HandleOf(R);
end;

{ 0x0069503C }
function DScriptGetPlayerHandleByName(const playername: AnsiString): Integer; stdcall;
begin
  Result := HandleOf(Players.Sub_0078F90C(playername));
end;

{ 0x00695058 }
procedure DScriptSetPlayerStretchBrushRowsCount(plhandle: Integer; count: Integer); stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then P.FStretchGroups.Sub_0079AFBC(count);
end;

{ 0x0069507C }
function DScriptGetPlayerStretchBrushRowsCount(plhandle: Integer): Integer; stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then Result := P.FStretchGroups.Sub_0079AFAC else Result := 0;
end;

{ 0x006950A0 }
procedure DScriptSetPlayerStretchBrushRowPriority(plhandle: Integer; row: Integer; priority: Integer); stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then P.FStretchGroups.Sub_0079AFF4(row, priority);
end;

{ 0x006950C8 }
procedure DScriptAddPlayerStretchBrushGroupHandle(grhandle: Integer); stdcall;
var G: TXGroup;
begin
  G := GroupOf(grhandle);
  if G <> nil then
    if TXPlayer(G.GetPlayer).FStretchGroups.Sub_0079B014(G) < 0 then
      TXPlayer(G.GetPlayer).FStretchGroups.Sub_0079ADDC(G);
end;

{ 0x0069510C }
procedure DScriptSetPlayerStretchBrushGroupHandle(grhandle: Integer); stdcall;
var G: TXGroup;
begin
  G := GroupOf(grhandle);
  if G <> nil then
  begin
    TXPlayer(G.GetPlayer).FStretchGroups.Sub_0079AEA8;
    TXPlayer(G.GetPlayer).FStretchGroups.Sub_0079ADDC(G);
  end;
end;

{ 0x00695148 }
procedure DScriptClearPlayerStretchBrushGroups(plhandle: Integer); stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then P.FStretchGroups.Sub_0079AEA8;
end;

{ 0x00695168 }
procedure DScriptApplyPlayerStretchBrush(plhandle: Integer); stdcall;
var P: TXPlayer; I: Integer;
begin
  P := PlayerOf(plhandle);
  if (P <> nil) and P.FStretchGroups.Completed then
    for I := P.FStretchGroups.Sub_0079AF6C - 1 downto 0 do
      P.FStretchGroups.Sub_0079AF38(I).Sub_007B50B8;
end;

{ 0x006951B4 }
procedure DScriptApplyGroupStretchBrush(grhandle: Integer); stdcall;
var G: TXGroup;
begin
  G := GroupOf(grhandle);
  if G <> nil then G.Sub_007B50B8;
end;

{ 0x006951D4 }
procedure DScriptSetPlayerStretchBrushCompleted(plhandle: Integer; value: Boolean); stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then P.FStretchGroups.Completed := value;
end;

{ 0x006951F8 }
procedure DScriptPlayerStretchBrushRayTrace(plhandle: Integer); stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then GameManager.Sub_0073FC60(P.FStretchGroups);
end;

{ 0x00695228 }
function DScriptGetPlayerStretchBrushGroupHandleByIndex(plhandle: Integer; index: Integer): Integer; stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then
  begin
    if (index >= 0) and (index < P.FStretchGroups.Sub_0079AF6C) then
      Result := P.FStretchGroups.Sub_0079AF38(index).Sub_007B03C0
    else
      Result := 0;
  end
  else
    Result := 0;
end;

{ 0x00695270 }
function DScriptGetPlayerStretchBrushCompleted(plhandle: Integer): Boolean; stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then Result := P.FStretchGroups.Completed else Result := False;
end;

{ 0x00695294 }
function DScriptGetPlayerStretchBrushGroupsCount(plhandle: Integer): Integer; stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then Result := P.FStretchGroups.Sub_0079AF6C else Result := 0;
end;

{ 0x006952B8 }
function DScriptGetPlayerStretchBrushGroupCols(grhandle: Integer): Integer; stdcall;
var G: TXGroup;
begin
  G := GroupOf(grhandle);
  if G <> nil then Result := G.FField0819 else Result := 1;
end;

{ 0x006952E0 }
function DScriptGetPlayerStretchBrushGroupRows(grhandle: Integer): Integer; stdcall;
var G: TXGroup;
begin
  G := GroupOf(grhandle);
  if G <> nil then Result := G.Sub_007B4F2C else Result := 1;
end;

{ 0x00695304 }
function DScriptGetPlayerStretchBrushGroupTargetAngle(grhandle: Integer): Single; stdcall;
var G: TXGroup;
begin
  G := GroupOf(grhandle);
  if G <> nil then Result := G.FField0820 else Result := 0;
end;

{ 0x00695334 }
function DScriptGetPlayerStretchBrushGroupTargetPositionX(grhandle: Integer): Single; stdcall;
var G: TXGroup;
begin
  G := GroupOf(grhandle);
  if G <> nil then Result := G.FField0822[0] else Result := 1.0;
end;

{ 0x00695364 }
function DScriptGetPlayerStretchBrushGroupTargetPositionY(grhandle: Integer): Single; stdcall;
var G: TXGroup;
begin
  G := GroupOf(grhandle);
  if G <> nil then Result := G.FField0822[2] else Result := 1.0;
end;

{ 0x00695394 }
procedure DScriptSetPlayerStretchBrushGroupCols(grhandle: Integer; cols: Integer); stdcall;
var G: TXGroup;
begin
  G := GroupOf(grhandle);
  if G <> nil then G.FField0819 := cols;
end;

{ 0x006953B8 }
procedure DScriptSetPlayerStretchBrushGroupTargetAngle(grhandle: Integer; angle: Single); stdcall;
var G: TXGroup;
begin
  G := GroupOf(grhandle);
  if G <> nil then
  begin
    G.FField0820 := angle;
    G.FField0821 := XMath.Sub_00510464(G.FField0820 - 90.0);
  end;
end;

{ 0x0069541C }
procedure DScriptSetPlayerStretchBrushGroupTargetPosition(grhandle: Integer; x: Single; z: Single); stdcall;
var G: TXGroup;
begin
  G := GroupOf(grhandle);
  if G <> nil then G.FField0822 := OSWGeometry.Sub_004A2144(x, 0, z);
end;

{ 0x00695468 }
procedure DScriptSetPlayerStretchBrushGroupWallMode(grhandle: Integer; aval: Boolean); stdcall;
var G: TXGroup;
begin
  G := GroupOf(grhandle);
  if G <> nil then G.FStretchWallMode := aval;
end;

{ 0x0069548C }
function DScriptGetPlayerStretchBrushGroupWallMode(grhandle: Integer): Boolean; stdcall;
var G: TXGroup;
begin
  G := GroupOf(grhandle);
  if G <> nil then Result := G.FStretchWallMode else Result := False;
end;

{ 0x006954B0 }
procedure DScriptSetPlayerStretchBrushAdditiveMode(plhandle: Integer; aval: Boolean); stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then P.FStretchGroups.Member0004 := aval;
end;

{ 0x006954D4 }
function DScriptGetPlayerStretchBrushAdditiveMode(plhandle: Integer): Boolean; stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then Result := P.FStretchGroups.Member0004 else Result := False;
end;

{ 0x006954F8 }
function DScriptProcessPlayerSLogicFrmClassicDefence(plhandle: Integer; posx: Single; posy: Single; usedirection: Boolean; dirx: Single; diry: Single): Boolean; stdcall;
begin
  Result := ProcessFormation(0, plhandle, posx, posy, usedirection, dirx, diry);
end;

{ 0x006955F0 }
function DScriptProcessPlayerSLogicFrmClassicAttack(plhandle: Integer; posx: Single; posy: Single; usedirection: Boolean; dirx: Single; diry: Single): Boolean; stdcall;
begin
  Result := ProcessFormation(1, plhandle, posx, posy, usedirection, dirx, diry);
end;

{ 0x006956E8 }
function DScriptProcessPlayerSLogicFrmDeepDefence(plhandle: Integer; posx: Single; posy: Single; usedirection: Boolean; dirx: Single; diry: Single): Boolean; stdcall;
begin
  Result := ProcessFormation(2, plhandle, posx, posy, usedirection, dirx, diry);
end;

{ 0x006957E0 }
function DScriptProcessPlayerSLogicFrmDeepAttack(plhandle: Integer; posx: Single; posy: Single; usedirection: Boolean; dirx: Single; diry: Single): Boolean; stdcall;
begin
  Result := ProcessFormation(3, plhandle, posx, posy, usedirection, dirx, diry);
end;

{ 0x006958D8 }
function DScriptProcessPlayerSLogicFrmRightFlankDefence(plhandle: Integer; posx: Single; posy: Single; usedirection: Boolean; dirx: Single; diry: Single): Boolean; stdcall;
begin
  Result := ProcessFormation(4, plhandle, posx, posy, usedirection, dirx, diry);
end;

{ 0x006959D0 }
function DScriptProcessPlayerSLogicFrmRightFlankAttack(plhandle: Integer; posx: Single; posy: Single; usedirection: Boolean; dirx: Single; diry: Single): Boolean; stdcall;
begin
  Result := ProcessFormation(5, plhandle, posx, posy, usedirection, dirx, diry);
end;

{ 0x00695AC8 }
function DScriptProcessPlayerSLogicFrmLeftFlankDefence(plhandle: Integer; posx: Single; posy: Single; usedirection: Boolean; dirx: Single; diry: Single): Boolean; stdcall;
begin
  Result := ProcessFormation(6, plhandle, posx, posy, usedirection, dirx, diry);
end;

{ 0x00695BC0 }
function DScriptProcessPlayerSLogicFrmLeftFlankAttack(plhandle: Integer; posx: Single; posy: Single; usedirection: Boolean; dirx: Single; diry: Single): Boolean; stdcall;
begin
  Result := ProcessFormation(7, plhandle, posx, posy, usedirection, dirx, diry);
end;

{ 0x00695CB8 }
function DScriptProcessPlayerSLogicFrmLine(plhandle: Integer; posx: Single; posy: Single; usedirection: Boolean; dirx: Single; diry: Single): Boolean; stdcall;
begin
  Result := ProcessFormation(8, plhandle, posx, posy, usedirection, dirx, diry);
end;

{ 0x00695DB0 }
function DScriptProcessPlayerSLogicFrmPoint(plhandle: Integer; posx: Single; posy: Single; usedirection: Boolean; dirx: Single; diry: Single): Boolean; stdcall;
begin
  Result := ProcessFormation(9, plhandle, posx, posy, usedirection, dirx, diry);
end;

{ 0x00695EA8 }
function DScriptProcessPlayerSLogicFrmPointDot(plhandle: Integer; posx: Single; posy: Single): Boolean; stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then
  begin
    posx := P.FStretchGroups.Sub_0079B1E0(posx);
    posy := P.FStretchGroups.Sub_0079B24C(posy);
    Players.FFrmPointDot.FPosition := OSWGeometry.Sub_004A2144(posx, 0, posy);
    Players.FFrmPointDot.Process(P.FStretchGroups);
    Result := P.FStretchGroups.Completed;
  end
  else
    Result := False;
end;

{ 0x00695F38 }
function DScriptProcessPlayerSLogicFrmAntiCover(plhandle: Integer): Boolean; stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then
  begin
    Players.FFrmAntiCover.Process(P.FStretchGroups);
    Result := P.FStretchGroups.Completed;
  end
  else
    Result := False;
end;

{ 0x00695F74 }
function DScriptProcessPlayerStretchBrushLogicLines(plhandle: Integer; fromx: Single; fromy: Single; tox: Single; toy: Single): Boolean; stdcall;
var P: TXPlayer; L: TXStretchLogicLinesCollection;
begin
  P := PlayerOf(plhandle);
  if P <> nil then
  begin
    L := Players.FLogicLines;
    fromx := P.FStretchGroups.Sub_0079B1E0(fromx);
    fromy := P.FStretchGroups.Sub_0079B24C(fromy);
    tox := P.FStretchGroups.Sub_0079B1E0(tox);
    toy := P.FStretchGroups.Sub_0079B24C(toy);
    L.FStartPoint := OSWGeometry.Sub_004A2144(fromx, 0, fromy);
    L.FEndPoint := OSWGeometry.Sub_004A2144(tox, 0, toy);
    L.Process(P.FStretchGroups);
    Result := P.FStretchGroups.Completed;
  end
  else
    Result := False;
end;

{ 0x0069603C }
procedure DScriptProcessPlayerSLogicFrmRotate(plhandle: Integer; posx: Single; posy: Single; dirx: Single; diry: Single; changepos: Boolean); stdcall;
var P: TXPlayer; L: TXFormationLogicRotate;
begin
  P := PlayerOf(plhandle);
  if P <> nil then
  begin
    L := Players.FFrmRotate;
    L.FPosition := OSWGeometry.Sub_004A2144(posx, 0, posy);
    L.FDirection := OSWGeometry.Sub_004A2144(dirx, 0, diry);
    L.Sub_007A1BB0(P.FStretchGroups, changepos);
  end;
end;

{ 0x006960C0 }
procedure DScriptSetPlayersStretchBrushesMinDistance(mindistance: Single); stdcall;
begin
  Project.FPlayers.FLogicLines.FMinDistance := mindistance;
  Project.FPlayers.FFrmClassicDefence.FMinDistance := mindistance;
  Project.FPlayers.FFrmClassicAttack.FMinDistance := mindistance;
  Project.FPlayers.FFrmDeepDefence.FMinDistance := mindistance;
  Project.FPlayers.FFrmDeepAttack.FMinDistance := mindistance;
  Project.FPlayers.FFrmRightFlankDefence.FMinDistance := mindistance;
  Project.FPlayers.FFrmRightFlankAttack.FMinDistance := mindistance;
  Project.FPlayers.FFrmLeftFlankDefence.FMinDistance := mindistance;
  Project.FPlayers.FFrmLeftFlankAttack.FMinDistance := mindistance;
  Project.FPlayers.FFrmAntiCover.FMinDistance := mindistance;
  Project.FPlayers.FFrmLine.FMinDistance := mindistance;
  TXFormationLogicPoint(Project.FPlayers.FFrmPoint).FMinDistance := mindistance;
  Project.FPlayers.FFrmPointDot.FMinDistance := mindistance;
end;

{ 0x006961CC }
procedure DScriptPlayerCastCubes2d6ByHandle(playerhandle: Integer); stdcall;
var P: TXPlayer;
begin
  if Players <> nil then
  begin
    P := PlayerOf(playerhandle);
    if P <> nil then P.Sub_0078EE74;
  end;
end;

{ 0x006961F8 }
function DScriptGetPlayerFirstCubeByHandle(playerhandle: Integer): Integer; stdcall;
var P: TXPlayer;
begin
  Result := 0;
  if Players <> nil then
  begin
    P := PlayerOf(playerhandle);
    if P <> nil then Result := P.FFirstCube;
  end;
end;

{ 0x00696228 }
function DScriptGetPlayerSecondCubeByHandle(playerhandle: Integer): Integer; stdcall;
var P: TXPlayer;
begin
  Result := 0;
  if Players <> nil then
  begin
    P := PlayerOf(playerhandle);
    if P <> nil then Result := P.FSecondCube;
  end;
end;

{ 0x00696258 }
function DScriptGetPlayerCubeRandomValue(playerhandle: Integer): Single; stdcall;
var P: TXPlayer;
begin
  Result := 0;
  if Players <> nil then
  begin
    P := PlayerOf(playerhandle);
    if P <> nil then Result := P.Sub_0078E2BC;
  end;
end;

{ 0x00696294 }
function DScriptGetPlayerGameObjectsCountByHandle(playerhandle: Integer): Integer; stdcall;
var P: TXPlayer;
begin
  Result := 0;
  if Players <> nil then
  begin
    P := PlayerOf(playerhandle);
    if P <> nil then Result := P.Sub_0078EDEC;
  end;
end;

{ 0x006962C8 }
function DScriptGetPlayerNameByHandle(plhandle: Integer): AnsiString; stdcall;
var P: TXPlayer;
begin
  Result := '';
  P := PlayerOf(plhandle);
  if P <> nil then Result := P.FName;
end;

{ 0x006962FC }
function DScriptGetPlayerIndexByHandle(plhandle: Integer): Integer; stdcall;
var P: TXPlayer;
begin
  Result := -1;
  P := PlayerOf(plhandle);
  if P <> nil then Result := P.Sub_0078E2B0;
end;

{ 0x00696324 }
procedure DScriptPlayerCalcGroupsInArmiesByHandle(plhandle: Integer; enemyarmies: Boolean); stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then
    if not enemyarmies then P.FArmies.Sub_0078A43C
    else P.FEnemyArmies.Sub_0078AC34;
end;

{ 0x00696354 }
procedure DScriptPlayerCalcRectanglesInArmiesByHandle(plhandle: Integer; enemyarmies: Boolean); stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then
    if not enemyarmies then P.FArmies.Sub_0078AC04(False)
    else P.FEnemyArmies.Sub_0078AC04(False);
end;

{ 0x00696388 }
procedure DScriptPlayerCalcRectangleInArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean); stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then
    if not enemyarmy then P.FArmies.Sub_0078B8A8(armyindex, False)
    else P.FEnemyArmies.Sub_0078B8A8(armyindex, False);
end;

{ 0x006963C0 }
procedure DScriptPlayerCalcRectanglesInArmiesExtByHandle(plhandle: Integer; enemyarmies: Boolean; usedirection: Boolean); stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then
    if not enemyarmies then P.FArmies.Sub_0078AC04(usedirection)
    else P.FEnemyArmies.Sub_0078AC04(usedirection);
end;

{ 0x006963F8 }
procedure DScriptPlayerCalcRectangleInArmyExtByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; usedirection: Boolean); stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then
    if not enemyarmy then P.FArmies.Sub_0078B8A8(armyindex, usedirection)
    else P.FEnemyArmies.Sub_0078B8A8(armyindex, usedirection);
end;

{ 0x00696434 }
function DScriptGetPlayerArmyDistanceByHandle(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer): Single; stdcall;
var P, T: TXPlayer;
begin
  P := PlayerOf(plhandle);
  T := PlayerOf(toplhandle);
  if (P <> nil) and (T <> nil) then
    Result := P.FArmies.Sub_0078C578(armyindex, T, toarmyindex)
  else
    Result := 0;
end;

{ 0x00696488 }
function DScriptGetPlayerArmyRelativeQuarterByHandle(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer; fov: Single): Integer; stdcall;
var P, T: TXPlayer;
begin
  P := PlayerOf(plhandle);
  T := PlayerOf(toplhandle);
  if (P <> nil) and (T <> nil) then
    Result := P.FArmies.Sub_0078CF48(T, armyindex, toarmyindex, fov) and $7F
  else
    Result := 0;
end;

{ 0x006964D8 }
function DScriptGetPlayerArmyRelativeQuarterToGroupByHandle(plhandle: Integer; armyindex: Integer; togrhandle: Integer; fov: Single; enemyarmy: Boolean): Integer; stdcall;
var P: TXPlayer; G: TXGroup;
begin
  P := PlayerOf(plhandle);
  G := GroupOf(togrhandle);
  if (P <> nil) and (G <> nil) then
  begin
    if not enemyarmy then Result := P.FArmies.Sub_0078D138(armyindex, G, fov) and $7F
    else Result := P.FEnemyArmies.Sub_0078D138(armyindex, G, fov) and $7F;
  end
  else
    Result := 0;
end;

{ 0x00696540 }
function DScriptGetPlayerArmyIndexOfNameByHandle(plhandle: Integer; const name: AnsiString; enemyarmy: Boolean): Integer; stdcall;
var P: TXPlayer; S: AnsiString;
begin
  P := PlayerOf(plhandle);
  S := name;
  if P <> nil then
  begin
    if not enemyarmy then Result := P.FArmies.Sub_0078A37C(S)
    else Result := P.FEnemyArmies.Sub_0078A37C(S);
  end
  else
    Result := -1;
end;

{ 0x006965C0 }
function DScriptGetPlayerArmyNameOfIndex(plhandle, armyindex: Integer; enemyarmy: Boolean): AnsiString; stdcall;
var P: TXPlayer; A: TXArmy;
begin
  P := PlayerOf(plhandle);
  if P <> nil then
  begin
    if not enemyarmy then A := P.FArmies.Sub_0078A03C(armyindex)
    else A := P.FEnemyArmies.Sub_0078A03C(armyindex);
    if A <> nil then Result := A.FName else Result := '';
  end
  else
    Result := '';
end;

{ 0x00696624 }
function DScriptGetPlayerArmiesCountByHandle(plhandle: Integer; enemyarmies: Boolean): Integer; stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then
  begin
    if not enemyarmies then Result := P.FArmies.Sub_0078A374
    else Result := P.FEnemyArmies.Sub_0078A374;
  end
  else
    Result := 0;
end;

{ 0x00696658 }
function DScriptGetPlayerGroupsCountInArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean): Integer; stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then
  begin
    if not enemyarmy then Result := P.FArmies.Sub_0078A3C8(armyindex)
    else Result := P.FEnemyArmies.Sub_0078A3C8(armyindex);
  end
  else
    Result := 0;
end;

{ 0x00696690 }
function DScriptGetPlayerGRHandleInArmyByHandle(plhandle: Integer; armyindex: Integer; groupindex: Integer; enemyarmy: Boolean): Integer; stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then
  begin
    if not enemyarmy then Result := P.FArmies.Sub_0078A3F4(armyindex, groupindex).Sub_007B03C0
    else Result := P.FEnemyArmies.Sub_0078A3F4(armyindex, groupindex).Sub_007B03C0;
  end
  else
    Result := 0;
end;

{ 0x006966E4 }
procedure DScriptPlayerRemoveGroupFromArmyByHandle(plhandle: Integer; armyindex: Integer; groupindex: Integer; enemyarmy: Boolean); stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then
  begin
    if not enemyarmy then P.FArmies.Sub_0078A03C(armyindex).FGroups.Sub_0089DE54(groupindex)
    else P.FEnemyArmies.Sub_0078A03C(armyindex).FGroups.Sub_0089DE54(groupindex);
  end;
end;

{ 0x0069673C }
procedure DScriptGetPlayerArmyDirectionToArmyByHandle(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer; var dirx: Single; var diry: Single; var angle: Single); stdcall;
var P, T: TXPlayer; A, B: TXArmy; Idx: Integer; D: TAffineVector;
begin
  P := PlayerOf(plhandle);
  Idx := armyindex;
  T := PlayerOf(toplhandle);
  dirx := 0;
  diry := 1.0;
  angle := 0;
  if (P <> nil) and (T <> nil) then
  begin
    A := P.FArmies.Sub_0078A03C(Idx);
    B := T.FArmies.Sub_0078A03C(toarmyindex);
    if (A <> nil) and (B <> nil) then
    begin
      D := OSWGeometry.Sub_004A2504(B.Sub_00789CDC, A.Sub_00789CDC);
      D[1] := 0;
      if OSWGeometry.Sub_004A31FC(D) > 1E-6 then
        OSWGeometry.Sub_004A328C(D)
      else
        D := cXVector;
      dirx := D[0];
      diry := D[2];
      dirx := dirx;
      diry := diry;
      angle := OSWGeometry.Sub_004A6520(XMath.Sub_0050DBF0(dirx, diry));
    end;
  end;
end;

{ 0x00696868 }
procedure DScriptGetPlayerArmyDirectionToGroupByHandle(plhandle: Integer; armyindex: Integer; togrhandle: Integer; enemyarmy: Boolean; var dirx: Single; var diry: Single; var angle: Single); stdcall;
var P: TXPlayer; G, E: TXGroup; A: TXArmy; Idx, I: Integer; V, W, D: TAffineVector;
begin
  P := PlayerOf(plhandle);
  Idx := armyindex;
  G := GroupOf(togrhandle);
  dirx := 0;
  diry := 0;
  angle := 0;
  if (P <> nil) and (G <> nil) then
  begin
    if not enemyarmy then A := P.FArmies.Sub_0078A03C(Idx)
    else A := P.FEnemyArmies.Sub_0078A03C(Idx);
    if A <> nil then
    begin
      G.Sub_007B3C28;
      V := cNullVector;
      for I := 0 to A.FGroups.FCount - 1 do
      begin
        E := TXGroup(A.FGroups.Sub_0089DF30(I));
        E.Sub_007B3C28;
        OSWGeometry.Sub_004A23F8(V, E.Sub_007B40C4);
      end;
      if A.FGroups.FCount > 0 then
        OSWGeometry.Sub_004A35D4(V, 1.0 / A.FGroups.FCount);
      W := G.FPosition;
      D := OSWGeometry.Sub_004A2504(W, V);
      OSWGeometry.Sub_004A328C(D);
      dirx := D[0];
      diry := D[2];
      angle := OSWGeometry.Sub_004A6520(XMath.Sub_0050DBF0(dirx, diry));
    end;
  end;
end;

{ 0x006969D0 }
procedure DScriptGetPlayerArmyPositionByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; var posx: Single; var posy: Single); stdcall;
var P: TXPlayer; A: TXArmy; V: TAffineVector;
begin
  P := PlayerOf(plhandle);
  posx := 0;
  posy := 0;
  if P <> nil then
  begin
    if not enemyarmy then A := P.FArmies.Sub_0078A03C(armyindex)
    else A := P.FEnemyArmies.Sub_0078A03C(armyindex);
    if A <> nil then
    begin
      V := A.Sub_00789CDC;
      posx := V[0];
      posy := V[2];
    end;
  end;
end;

{ 0x00696A3C }
function DScriptGetPlayerArmyWidthByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean): Single; stdcall;
var P: TXPlayer; A: TXArmy;
begin
  P := PlayerOf(plhandle);
  if P <> nil then
  begin
    if not enemyarmy then A := P.FArmies.Sub_0078A03C(armyindex)
    else A := P.FEnemyArmies.Sub_0078A03C(armyindex);
    if A <> nil then
      Result := OSWGeometry.Sub_004A31FC(OSWGeometry.Sub_004A2504(A.FRect[0], A.FRect[1]))
    else
      Result := 0;
  end
  else
    Result := 0;
end;

{ 0x00696AAC }
function DScriptGetPlayerArmyHeightByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean): Single; stdcall;
var P: TXPlayer; A: TXArmy;
begin
  P := PlayerOf(plhandle);
  if P <> nil then
  begin
    if not enemyarmy then A := P.FArmies.Sub_0078A03C(armyindex)
    else A := P.FEnemyArmies.Sub_0078A03C(armyindex);
    if A <> nil then
      Result := OSWGeometry.Sub_004A31FC(OSWGeometry.Sub_004A2504(A.FRect[1], A.FRect[2]))
    else
      Result := 0;
  end
  else
    Result := 0;
end;

{ 0x00696B1C }
procedure DScriptGetPlayerArmyDirectionByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; var dirx: Single; var diry: Single); stdcall;
var P: TXPlayer; A: TXArmy;
begin
  P := PlayerOf(plhandle);
  dirx := 0;
  diry := 0;
  if P <> nil then
  begin
    if not enemyarmy then A := P.FArmies.Sub_0078A03C(armyindex)
    else A := P.FEnemyArmies.Sub_0078A03C(armyindex);
    if A <> nil then
    begin
      dirx := A.FDirection[0];
      diry := A.FDirection[2];
    end;
  end;
end;

{ 0x00696B70 }
function DScriptGetPlayerArmyValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const name: AnsiString): AnsiString; stdcall;
var P: TXPlayer; A: TXArmy; S: AnsiString;
begin
  P := PlayerOf(plhandle);
  { the original reads the player's army list before testing the player }
  if not enemyarmy then A := P.FArmies.Sub_0078A03C(armyindex)
  else A := P.FEnemyArmies.Sub_0078A03C(armyindex);
  if (P <> nil) and (A <> nil) then
  begin
    S := name;
    Result := A.FValues.Sub_008653E4(S);
  end
  else
    Result := '';
end;

{ 0x00696C0C }
procedure DScriptSetPlayerArmyValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const name: AnsiString; const value: AnsiString); stdcall;
var P: TXPlayer; A: TXArmy; S, V: AnsiString;
begin
  P := PlayerOf(plhandle);
  if not enemyarmy then A := P.FArmies.Sub_0078A03C(armyindex)
  else A := P.FEnemyArmies.Sub_0078A03C(armyindex);
  if (P <> nil) and (A <> nil) then
  begin
    S := name;
    V := value;
    A.FValues.Sub_00865458(S, V);
  end;
end;

{ 0x00696CB0 }
function DScriptGetPlayerArmyIntValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const name: AnsiString): Integer; stdcall;
var P: TXPlayer; A: TXArmy; S: AnsiString;
begin
  P := PlayerOf(plhandle);
  if not enemyarmy then A := P.FArmies.Sub_0078A03C(armyindex)
  else A := P.FEnemyArmies.Sub_0078A03C(armyindex);
  if (P <> nil) and (A <> nil) then
  begin
    S := name;
    Result := StrToIntDef(A.FValues.Sub_008653E4(S), 0);
  end
  else
    Result := 0;
end;

{ 0x00696D5C }
procedure DScriptSetPlayerArmyIntValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const name: AnsiString; value: Integer); stdcall;
var P: TXPlayer; A: TXArmy; S: AnsiString;
begin
  P := PlayerOf(plhandle);
  if not enemyarmy then A := P.FArmies.Sub_0078A03C(armyindex)
  else A := P.FEnemyArmies.Sub_0078A03C(armyindex);
  if (P <> nil) and (A <> nil) then
  begin
    S := name;
    A.FValues.Sub_00865458(S, IntToStr(value));
  end;
end;

{ 0x00696E00 }
function DScriptGetPlayerArmyFloatValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const name: AnsiString): Single; stdcall;
var P: TXPlayer; A: TXArmy; S: AnsiString;
begin
  P := PlayerOf(plhandle);
  if not enemyarmy then A := P.FArmies.Sub_0078A03C(armyindex)
  else A := P.FEnemyArmies.Sub_0078A03C(armyindex);
  if (P <> nil) and (A <> nil) then
  begin
    S := name;
    Result := OSWUtils.ReadReal(A.FValues.Sub_008653E4(S), 0);
  end
  else
    Result := 0;
end;

{ 0x00696EB8 }
procedure DScriptSetPlayerArmyFloatValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const name: AnsiString; value: Single); stdcall;
var P: TXPlayer; A: TXArmy; S: AnsiString; F: Single;
begin
  P := PlayerOf(plhandle);
  if not enemyarmy then A := P.FArmies.Sub_0078A03C(armyindex)
  else A := P.FEnemyArmies.Sub_0078A03C(armyindex);
  if (P <> nil) and (A <> nil) then
  begin
    S := name;
    F := value;
    A.FValues.Sub_00865458(S, OSWUtils.RealText(F));
  end;
end;

{ 0x00696F6C }
procedure DScriptSetPlayerArmyValueIndByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer; const value: AnsiString); stdcall;
var P: TXPlayer; A: TXArmy; V: AnsiString;
begin
  P := PlayerOf(plhandle);
  if not enemyarmy then A := P.FArmies.Sub_0078A03C(armyindex)
  else A := P.FEnemyArmies.Sub_0078A03C(armyindex);
  if (P <> nil) and (A <> nil) then
  begin
    V := value;
    A.FValues.Sub_00865418(index, V);
  end;
end;

{ 0x00697000 }
function DScriptGetPlayerArmyValueIndByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer): AnsiString; stdcall;
var P: TXPlayer; A: TXArmy;
begin
  P := PlayerOf(plhandle);
  if not enemyarmy then A := P.FArmies.Sub_0078A03C(armyindex)
  else A := P.FEnemyArmies.Sub_0078A03C(armyindex);
  if (P <> nil) and (A <> nil) then
    Result := A.FValues.Sub_008653AC(index)
  else
    Result := '';
end;

{ 0x00697064 }
function DScriptGetPlayerArmyIntValueIndByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer): Integer; stdcall;
var P: TXPlayer; A: TXArmy;
begin
  P := PlayerOf(plhandle);
  if not enemyarmy then A := P.FArmies.Sub_0078A03C(armyindex)
  else A := P.FEnemyArmies.Sub_0078A03C(armyindex);
  if (P <> nil) and (A <> nil) then
    Result := StrToIntDef(A.FValues.Sub_008653AC(index), 0)
  else
    Result := 0;
end;

{ 0x006970FC }
procedure DScriptSetPlayerArmyIntValueIndByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer; value: Integer); stdcall;
var P: TXPlayer; A: TXArmy;
begin
  P := PlayerOf(plhandle);
  if not enemyarmy then A := P.FArmies.Sub_0078A03C(armyindex)
  else A := P.FEnemyArmies.Sub_0078A03C(armyindex);
  if (P <> nil) and (A <> nil) then
    A.FValues.Sub_00865418(index, IntToStr(value));
end;

{ 0x00697194 }
function DScriptGetPlayerArmyFloatValueIndByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer): Single; stdcall;
var P: TXPlayer; A: TXArmy;
begin
  P := PlayerOf(plhandle);
  if not enemyarmy then A := P.FArmies.Sub_0078A03C(armyindex)
  else A := P.FEnemyArmies.Sub_0078A03C(armyindex);
  if (P <> nil) and (A <> nil) then
    Result := OSWUtils.ReadReal(A.FValues.Sub_008653AC(index), 0)
  else
    Result := 0;
end;

{ 0x00697240 }
procedure DScriptSetPlayerArmyFloatValueIndByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer; value: Single); stdcall;
var P: TXPlayer; A: TXArmy; F: Single;
begin
  P := PlayerOf(plhandle);
  if not enemyarmy then A := P.FArmies.Sub_0078A03C(armyindex)
  else A := P.FEnemyArmies.Sub_0078A03C(armyindex);
  if (P <> nil) and (A <> nil) then
  begin
    F := value;
    A.FValues.Sub_00865418(index, OSWUtils.RealText(F));
  end;
end;

{ 0x006972E8 }
function DScriptGetPlayerArmyDirectPathToArmy(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer): Boolean; stdcall;
var P, T: TXPlayer;
begin
  P := PlayerOf(plhandle);
  T := PlayerOf(toplhandle);
  if (P <> nil) and (T <> nil) then
    Result := P.FArmies.Sub_0078D494(armyindex, T, toarmyindex)
  else
    Result := False;
end;

{ 0x00697330 }
function DScriptGetPlayerCurrentPlHandle: Integer; stdcall;
begin
  if Script.Sub_00705D90 then Result := HandleOf(Script.Sub_00705D38)
  else Result := 0;
end;

{ 0x0069734C }
function DScriptGetPlayersInitialArmyDist: Single; stdcall;
begin
  if Players <> nil then Result := Players.FInitialArmyDist else Result := 0;
end;

{ 0x00697370 }
procedure DScriptSetPlayersInitialArmyDist(value: Single); stdcall;
begin
  if Players <> nil then Players.FInitialArmyDist := value;
end;

{ 0x00697390 }
function DScriptGetPlayersDistKoef: Single; stdcall;
begin
  if Players <> nil then Result := Players.FDistKoef else Result := 0;
end;

{ 0x006973B4 }
procedure DScriptSetPlayersDistKoef(value: Single); stdcall;
begin
  if Players <> nil then Players.FDistKoef := value;
end;

{ 0x006973D4 }
function DScriptGetPlayerGrHandle(const playername: AnsiString; const groupname: AnsiString): Integer; stdcall;
var G: TXGroup;
begin
  G := Script.Sub_00705EA4(playername, groupname);
  if G <> nil then Result := G.Sub_007B03C0 else Result := 0;
end;

{ 0x006973F8 }
function DScriptGetPlayerGrHandleByHandle(const playerhandle: Integer; const groupname: AnsiString): Integer; stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(playerhandle);
  if P = nil then Result := 0
  else Result := P.FGroups.Sub_007C0104(groupname).Sub_007B03C0;
end;

{ 0x00697428 }
procedure DScriptPlayerSaveCurrentArmiesRectanglesByHandle(plhandle: Integer; enemyarmies: Boolean); stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then
    if not enemyarmies then P.FArmies.Sub_0078D5C8
    else P.FEnemyArmies.Sub_0078D5C8;
end;

{ 0x00697458 }
function DScriptGetPlayerArmiesCalcNeededByHandle(plhandle: Integer; enemyarmies: Boolean): Boolean; stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then
  begin
    if not enemyarmies then Result := P.FArmies.Sub_0078D808
    else Result := P.FEnemyArmies.Sub_0078D808;
  end
  else
    Result := False;
end;

{ 0x0069748C }
function DScriptGetPlayerArmyFrontCenterDistToArmyByHandle(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer): Single; stdcall;
var P, T: TXPlayer;
begin
  P := PlayerOf(plhandle);
  T := PlayerOf(toplhandle);
  if (P <> nil) and (T <> nil) then
    Result := P.FArmies.Sub_0078CE5C(armyindex, T, toarmyindex)
  else
    Result := 0;
end;

{ 0x006974E0 }
procedure DScriptGetPlayerArmyFrontCenterByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; var posx: Single; var posz: Single); stdcall;
var P: TXPlayer; A: TXArmy;
begin
  posx := 0;
  posz := 0;
  P := PlayerOf(plhandle);
  if P <> nil then
  begin
    if not enemyarmy then A := P.FArmies.Sub_0078A03C(armyindex)
    else A := P.FEnemyArmies.Sub_0078A03C(armyindex);
    if A <> nil then
    begin
      posx := A.FFrontCenter[0];
      posz := A.FFrontCenter[2];
    end;
  end;
end;

{ 0x0069753C }
procedure DScriptGetPlayerArmyFrontCenterDirToArmyByHandle(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer; var dirx: Single; var diry: Single; var angle: Single); stdcall;
var P, T: TXPlayer; A, B: TXArmy; Idx: Integer; D: TAffineVector;
begin
  P := PlayerOf(plhandle);
  Idx := armyindex;
  T := PlayerOf(toplhandle);
  dirx := 0;
  diry := 1.0;
  angle := 0;
  if (P <> nil) and (T <> nil) then
  begin
    A := P.FArmies.Sub_0078A03C(Idx);
    B := T.FArmies.Sub_0078A03C(toarmyindex);
    if (A <> nil) and (B <> nil) then
    begin
      D := OSWGeometry.Sub_004A2504(A.FFrontCenter, B.Sub_00789CDC);
      D[1] := 0;
      if OSWGeometry.Sub_004A31FC(D) > 1E-6 then
        OSWGeometry.Sub_004A328C(D)
      else
        D := cXVector;
      dirx := D[0];
      diry := D[2];
      dirx := dirx;
      diry := diry;
      angle := OSWGeometry.Sub_004A6520(XMath.Sub_0050DBF0(dirx, diry));
    end;
  end;
end;

{ 0x00697660 }
procedure DScriptPlayerRemoveArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean); stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if (P <> nil) and (P.FArmies.Sub_0078A374 > armyindex) then
    if not enemyarmy then P.FArmies.Sub_0078A304(armyindex)
    else P.FEnemyArmies.Sub_0078A304(armyindex);
end;

{ 0x006976A8 }
function DScriptPlayerAddArmyByHandle(plhandle: Integer; enemyarmy: Boolean): Integer; stdcall;
var P: TXPlayer; R: Integer;
begin
  P := PlayerOf(plhandle);
  R := 0; { the original leaves the result register undefined when the player is not found }
  if P <> nil then
  begin
    if enemyarmy then
    begin
      P.FEnemyArmies.Sub_0078A27C;
      R := P.FEnemyArmies.Sub_0078A374 - 1;
    end
    else
    begin
      P.FArmies.Sub_0078A27C;
      R := P.FArmies.Sub_0078A374 - 1;
    end;
  end;
  Result := R;
end;

{ 0x006976F8 }
function DScriptPlayerAddGroupToArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; grouphandle: Integer): Integer; stdcall;
var P: TXPlayer; A: TXArmy; G: TXGroup;
begin
  P := PlayerOf(plhandle);
  Result := -1;
  if P <> nil then
  begin
    if enemyarmy then A := P.FEnemyArmies.Sub_0078A03C(armyindex)
    else A := P.FArmies.Sub_0078A03C(armyindex);
    if A <> nil then
    begin
      G := GroupOf(grouphandle);
      if G <> nil then
      begin
        if A.FGroups.Sub_0089DF38(G) = -1 then
          A.FGroups.Sub_0089DD90(G);
        if not enemyarmy then
          G.FArmyIndex := armyindex;
        Result := A.FGroups.Sub_0089DF38(G);
      end;
    end;
  end;
end;

{ 0x00697788 }
procedure DScriptPlayerArmySetNameByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; name: AnsiString); stdcall;
var P: TXPlayer; A: TXArmy;
begin
  P := PlayerOf(plhandle);
  if P <> nil then
  begin
    if enemyarmy then A := P.FEnemyArmies.Sub_0078A03C(armyindex)
    else A := P.FArmies.Sub_0078A03C(armyindex);
    if A <> nil then A.FName := name;
  end;
end;

{ 0x00697808 }
procedure DScriptGetPlayerArmyDistAndDirToArmyByHandle(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer; var dist: Single; var dirx: Single; var diry: Single); stdcall;
var P, T: TXPlayer; D: TAffineVector;
begin
  P := PlayerOf(plhandle);
  T := PlayerOf(toplhandle);
  if (P <> nil) and (T <> nil) then
  begin
    P.FArmies.Sub_0078C694(armyindex, T, toarmyindex, dist, D);
    dirx := D[0];
    diry := D[2];
  end
  else
  begin
    dist := 0;
    dirx := 1.0;
    diry := 0;
  end;
end;

{ 0x0069787C }
function DScriptGetPlayerArmyDistToEnemyArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer): Single; stdcall;
var P: TXPlayer; A, B: TXArmy;
begin
  P := PlayerOf(plhandle);
  if P <> nil then
  begin
    A := P.FArmies.Sub_0078A03C(armyindex);
    B := P.FEnemyArmies.Sub_0078A03C(enemyarmyindex);
    if (A <> nil) and (B <> nil) then
      Result := P.FArmies.Sub_0078C60C(armyindex, enemyarmyindex)
    else
      Result := 0;
  end
  else
    Result := 0;
end;

{ 0x006978E0 }
function DScriptGetPlayerArmyRelativeQuarterToEnemyArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer; fov: Single): Integer; stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then
    Result := P.FArmies.Sub_0078D2A4(armyindex, enemyarmyindex, fov) and $7F
  else
    Result := 0;
end;

{ 0x00697914 }
procedure DScriptGetPlayerArmyDirectionToEnemyArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer; var dirx: Single; var diry: Single; var angle: Single); stdcall;
var P: TXPlayer; A, B: TXArmy; D: TAffineVector;
begin
  P := PlayerOf(plhandle);
  dirx := 0;
  diry := 1.0;
  angle := 0;
  if P <> nil then
  begin
    A := P.FArmies.Sub_0078A03C(armyindex);
    B := P.FEnemyArmies.Sub_0078A03C(enemyarmyindex);
    if (A <> nil) and (B <> nil) then
    begin
      D := OSWGeometry.Sub_004A2504(B.Sub_00789CDC, A.Sub_00789CDC);
      D[1] := 0;
      if OSWGeometry.Sub_004A31FC(D) > 1E-6 then
        OSWGeometry.Sub_004A328C(D)
      else
        D := cXVector;
      dirx := D[0];
      diry := D[2];
      angle := OSWGeometry.Sub_004A6520(XMath.Sub_0050DBF0(D[0], D[2]));
    end;
  end;
end;

{ 0x00697A14 }
function DScriptGetPlayerArmyDirectPathToEnemyArmy(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer): Boolean; stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then Result := P.FArmies.Sub_0078D52C(armyindex, enemyarmyindex)
  else Result := False;
end;

{ 0x00697A40 }
function DScriptGetPlayerArmyFrontCenterDistToEnemyArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer): Single; stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then Result := P.FArmies.Sub_0078CED4(armyindex, enemyarmyindex)
  else Result := 0;
end;

{ 0x00697A78 }
procedure DScriptGetPlayerArmyFrontCenterDirToEnemyArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer; var dirx: Single; var diry: Single; var angle: Single); stdcall;
var P: TXPlayer; A, B: TXArmy; D: TAffineVector;
begin
  P := PlayerOf(plhandle);
  dirx := 0;
  diry := 1.0;
  angle := 0;
  if P <> nil then
  begin
    A := P.FArmies.Sub_0078A03C(armyindex);
    B := P.FEnemyArmies.Sub_0078A03C(enemyarmyindex);
    if (A <> nil) and (B <> nil) then
    begin
      D := OSWGeometry.Sub_004A2504(A.FFrontCenter, B.Sub_00789CDC);
      D[1] := 0;
      if OSWGeometry.Sub_004A31FC(D) > 1E-6 then
        OSWGeometry.Sub_004A328C(D)
      else
        D := cXVector;
      dirx := D[0];
      diry := D[2];
      angle := OSWGeometry.Sub_004A6520(XMath.Sub_0050DBF0(D[0], D[2]));
    end;
  end;
end;

{ 0x00697B6C }
procedure DScriptGetPlayerArmyDistAndDirToEnemyArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer; var dist: Single; var dirx: Single; var diry: Single); stdcall;
var P: TXPlayer; D: TAffineVector;
begin
  P := PlayerOf(plhandle);
  if P <> nil then
  begin
    P.FArmies.Sub_0078C888(armyindex, enemyarmyindex, dist, D);
    dirx := D[0];
    diry := D[2];
  end
  else
  begin
    dist := 0;
    dirx := 1.0;
    diry := 0;
  end;
end;

{ 0x00697BC8 }
procedure DScriptSetPlayerArmyStretchPosByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; posx: Single; posz: Single); stdcall;
var P: TXPlayer; A: TXArmy; V: TAffineVector;
begin
  P := PlayerOf(plhandle);
  if P <> nil then
  begin
    if not enemyarmy then A := P.FArmies.Sub_0078A03C(armyindex)
    else A := P.FEnemyArmies.Sub_0078A03C(armyindex);
    if A <> nil then
    begin
      V[0] := posx; V[1] := 0; V[2] := posz;
      A.FStretchPos := V;
    end;
  end;
end;

{ 0x00697C34 }
procedure DScriptGetPlayerArmyStretchPosByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; var posx: Single; var posz: Single); stdcall;
var P: TXPlayer; A: TXArmy; V: TAffineVector;
begin
  P := PlayerOf(plhandle);
  if P <> nil then
  begin
    if not enemyarmy then A := P.FArmies.Sub_0078A03C(armyindex)
    else A := P.FEnemyArmies.Sub_0078A03C(armyindex);
    if A <> nil then
    begin
      V := A.FStretchPos;
      posx := V[0];
      posz := V[2];
    end;
  end;
end;

{ 0x00697CA0 }
procedure DScriptGetPlayerArmyStretchPosDistAndDirToArmy(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer; dist: Single; dirx: Single; diry: Single); stdcall;
var P, T: TXPlayer; D: TAffineVector;
begin
  { dist, dirx and diry are value parameters in the script declaration: the results stay local, as in the original }
  P := PlayerOf(plhandle);
  T := PlayerOf(toplhandle);
  if (P <> nil) and (T <> nil) then
    P.FArmies.Sub_0078CA78(armyindex, T, toarmyindex, dist, D)
  else
    dist := 0;
end;

{ 0x00697CF4 }
procedure DScriptGetPlayerArmyStretchPosDistAndDirToEnemyArmy(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer; var dist: Single; var dirx: Single; var diry: Single); stdcall;
var P: TXPlayer; D: TAffineVector;
begin
  P := PlayerOf(plhandle);
  if P <> nil then
  begin
    P.FArmies.Sub_0078CC6C(armyindex, enemyarmyindex, dist, D);
    dirx := D[0];
    diry := D[2];
  end
  else
  begin
    dist := 0;
    dirx := 1.0;
    diry := 0;
  end;
end;

{ 0x00697D50 }
function DScriptGetPlayersLogicPointMaxDistance: Single; stdcall;
begin
  Result := Players.FFrmPoint.FMaxDistance;
end;

{ 0x00697D6C }
function DScriptPlayerArmyCheckLineToEnemyArmy(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer): Boolean; stdcall;
var P: TXPlayer; A, B: TXArmy; F, T: TAffineVector;
begin
  P := PlayerOf(plhandle);
  if P = nil then
  begin
    Result := True;
    Exit;
  end;
  A := P.FArmies.Sub_0078A03C(armyindex);
  B := P.FEnemyArmies.Sub_0078A03C(enemyarmyindex);
  Result := False; { PORT: the original returns an uninitialised stack byte when an army is missing }
  if (A <> nil) and (B <> nil) then
  begin
    if A.FGroups.FCount > 0 then
    begin
      F := A.FFrontCenter;
      T := B.Sub_00789CDC;
      Result := TXGroup(A.FGroups.Sub_0089DF30(0)).Sub_007B55D0(F, T, 0.5);
    end
    else
      Result := True;
  end;
end;

{ 0x00697E0C }
function DScriptPlayerArmyCheckLineToPoint(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; x, y: Single): Boolean; stdcall;
var P: TXPlayer; A: TXArmy; F, T: TAffineVector;
begin
  P := PlayerOf(plhandle);
  if P = nil then
  begin
    Result := True;
    Exit;
  end;
  A := P.FArmies.Sub_0078A03C(armyindex);
  Result := False; { PORT: the original returns the low byte of the player pointer when the army is missing }
  if A <> nil then
  begin
    if A.FGroups.FCount > 0 then
    begin
      F := A.Sub_00789CDC;
      T[0] := x; T[1] := 0; T[2] := y;
      Result := TXGroup(A.FGroups.Sub_0089DF30(0)).Sub_007B55D0(F, T, 0.5);
    end
    else
      Result := True;
  end;
end;

{ 0x00697E88 }
function DScriptPlayerArmyCheckLinePointToPoint(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; x1, y1, x2, y2: Single): Boolean; stdcall;
var P: TXPlayer; A: TXArmy; F, T: TAffineVector;
begin
  P := PlayerOf(plhandle);
  if P = nil then
  begin
    Result := True;
    Exit;
  end;
  A := P.FArmies.Sub_0078A03C(armyindex);
  Result := False; { PORT: the original returns the low byte of the player pointer when the army is missing }
  if A <> nil then
  begin
    if A.FGroups.FCount > 0 then
    begin
      F[0] := x1; F[1] := 0; F[2] := y1;
      T[0] := x2; T[1] := 0; T[2] := y2;
      Result := TXGroup(A.FGroups.Sub_0089DF30(0)).Sub_007B55D0(F, T, 0.5);
    end
    else
      Result := True;
  end;
end;

{ 0x00697F0C }
function DScriptPlayerArmyTestLineToEnemyArmy(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer; var resx, resy: Single): Boolean; stdcall;
var P: TXPlayer; A, B: TXArmy; F, T, R: TAffineVector;
begin
  P := PlayerOf(plhandle);
  if P = nil then
  begin
    Result := True;
    Exit;
  end;
  A := P.FArmies.Sub_0078A03C(armyindex);
  B := P.FEnemyArmies.Sub_0078A03C(enemyarmyindex);
  Result := False; { PORT: the original returns an uninitialised stack byte when an army is missing }
  if (A <> nil) and (B <> nil) then
  begin
    if A.FGroups.FCount > 0 then
    begin
      F := A.FFrontCenter;
      T := B.Sub_00789CDC;
      Result := TXGroup(A.FGroups.Sub_0089DF30(0)).Sub_007B59F8(F, T, 0.5, R);
      resx := R[0];
      resy := R[2];
    end
    else
      Result := True;
  end;
end;

{ 0x00697FC4 }
function DScriptPlayerArmyTestLineToPoint(plhandle: Integer; armyindex: Integer; x, y: Single; var resx, resy: Single): Boolean; stdcall;
var P: TXPlayer; A: TXArmy; F, T, R: TAffineVector;
begin
  P := PlayerOf(plhandle);
  Result := True;
  if P <> nil then
  begin
    A := P.FArmies.Sub_0078A03C(armyindex);
    if (A <> nil) and (A.FGroups.FCount > 0) then
    begin
      F := A.FFrontCenter;
      T := OSWGeometry.Sub_004A2188(x, 0, y);
      Result := TXGroup(A.FGroups.Sub_0089DF30(0)).Sub_007B59F8(F, T, 0.5, R);
      resx := R[0];
      resy := R[2];
    end;
  end;
end;

{ 0x00698060 }
function DScriptPlayerArmyGroupSideLeftRight(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; groupindex: Integer): Integer; stdcall;
var P: TXPlayer; A: TXArmy; G: TXGroup; AP, GP, Dir, D, C: TAffineVector;
begin
  Result := 0;
  P := PlayerOf(plhandle);
  if P <> nil then
  begin
    A := P.FArmies.Sub_0078A03C(armyindex);
    if A <> nil then
    begin
      G := TXGroup(A.FGroups.Sub_0089DF30(groupindex));
      if G <> nil then
      begin
        AP := A.Sub_00789CDC;
        GP := G.FPosition;
        Dir := A.FDirection;
        Dir[1] := 0;
        OSWGeometry.Sub_004A328C(Dir);
        D := OSWGeometry.Sub_004A2504(GP, AP);
        D[1] := 0;
        OSWGeometry.Sub_004A328C(D);
        C := OSWGeometry.Sub_004A2A60(Dir, D);
        if C[1] < 0 then Result := 1 else Result := 2;
      end;
    end;
  end;
end;

{ 0x00698134 }
procedure DScriptSetPlayersLogicPointMaxDistance(amaxdistance: Single); stdcall;
begin
  Players.FFrmPoint.FMaxDistance := amaxdistance;
end;

{ 0x00698150 }
function DScriptGetPlayersLogicPointMaxAngle: Single; stdcall;
begin
  Result := Players.FFrmPoint.FMaxAngle;
end;

{ 0x0069816C }
procedure DScriptSetPlayersLogicPointMaxAngle(amaxangle: Single); stdcall;
begin
  Players.FFrmPoint.FMaxAngle := amaxangle;
end;

{ 0x00698188 }
procedure DScriptDeletePlayerByHandle(plhandle: Integer); stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then
  begin
    TXGroupDataViewer(Project.GetRenderTree.FGroupDataViewer).Sub_005D8460;
    Project.FPlayers.Sub_0078FF98(P);
  end;
end;

{ 0x006981D0 }
procedure DScriptAddPlayerEnemyPlayerByHandle(plhandle, enemyplhandle: Integer); stdcall;
var P, E: TXPlayer;
begin
  P := PlayerOf(plhandle);
  E := PlayerOf(enemyplhandle);
  if (P <> nil) and (E <> nil) then P.Sub_0078EBA4(E);
end;

{ 0x00698208 }
procedure DScriptAddPlayerFriendPlayerByHandle(plhandle, friendplhandle: Integer); stdcall;
var P, E: TXPlayer;
begin
  P := PlayerOf(plhandle);
  E := PlayerOf(friendplhandle);
  if (P <> nil) and (E <> nil) then P.Sub_0078EB44(E);
end;

{ 0x00698240 }
procedure DScriptDeletePlayerEnemyPlayerByHandle(plhandle, enemyplhandle: Integer); stdcall;
var P, E: TXPlayer;
begin
  P := PlayerOf(plhandle);
  E := PlayerOf(enemyplhandle);
  if (P <> nil) and (E <> nil) then P.Sub_0078EBC4(E);
end;

{ 0x00698278 }
procedure DScriptDeletePlayerFriendPlayerByHandle(plhandle, friendplhandle: Integer); stdcall;
var P, E: TXPlayer;
begin
  P := PlayerOf(plhandle);
  E := PlayerOf(friendplhandle);
  if (P <> nil) and (E <> nil) then P.Sub_0078EB64(E);
end;

{ 0x006982B0 }
procedure DScriptClearEnemyPlayersByHandle(plhandle: Integer); stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then P.Sub_0078EB98;
end;

{ 0x006982D0 }
procedure DScriptClearFriendPlayersByHandle(plhandle: Integer); stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then P.Sub_0078EB38;
end;

{ 0x006982F0 }
function DScriptGetPlayerRaceNameByHandle(plhandle: Integer): AnsiString; stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then Result := P.FRace.FName else Result := '';
end;

{ 0x00698328 }
function DScriptGetPlayerRaceTagByHandle(plhandle: Integer): Integer; stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then Result := P.FRace.FTag else Result := 0;
end;

{ 0x0069834C }
function DScriptGetPlayerRaceIndexByHandle(plhnd: Integer): Integer; stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhnd);
  if P <> nil then Result := P.FRace.Index else Result := 0;
end;

{ 0x00698370 }
procedure DScriptSetPlayerRaceNameByHandle(const plhnd: Integer; const racename: AnsiString); stdcall;
var P: TXPlayer; R: TXRace;
begin
  P := PlayerOf(plhnd);
  if P <> nil then
  begin
    R := Project.GetRaces.Sub_00572DF0(racename);
    if (R <> nil) and (R <> P.FRace) then P.Sub_0078E320(R);
  end;
end;

{ 0x006983B4 }
procedure DScriptSetPlayerRaceTagByHandle(const plhnd, racetag: Integer); stdcall;
var P: TXPlayer; R: TXRace;
begin
  P := PlayerOf(plhnd);
  if P <> nil then
  begin
    R := Project.GetRaces.Sub_00572DD4(racetag);
    if (R <> nil) and (R <> P.FRace) then P.Sub_0078E320(R);
  end;
end;

{ 0x006983F8 }
procedure DScriptSetPlayerRaceIndexByHandle(const plhnd, raceindex: Integer); stdcall;
var P: TXPlayer; R: TXRace;
begin
  P := PlayerOf(plhnd);
  if P <> nil then
  begin
    if (raceindex >= 0) and (raceindex < Project.GetRaces.Count) then
      R := Project.GetRaces.Sub_00572DDC(raceindex)
    else
      R := nil;
    if (R <> nil) and (R <> P.FRace) then P.Sub_0078E320(R);
  end;
end;

{ 0x00698460 }
function DScriptGetPlayersGlobalStateMachineEnabled(plhandle: Integer): Boolean; stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then Result := P.FGlobalStateMachineEnabled else Result := False;
end;

{ 0x00698480 }
procedure DScriptSetPlayersGlobalStateMachineEnabled(plhandle: Integer; enabled: Boolean); stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then P.FGlobalStateMachineEnabled := enabled;
end;

{ 0x006984A0 }
procedure DScriptSetPlayerStretchBrushRestrictMode(plhandle: Integer; value: Boolean); stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then P.FStretchGroups.FField0824 := value;
end;

{ 0x006984C4 }
function DScriptGetPlayerStretchBrushRestrictMode(plhandle: Integer): Boolean; stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then Result := P.FStretchGroups.FField0824 else Result := False;
end;

{ 0x006984E8 }
procedure DScriptSetPlayerStretchBrushRestrictLTPoint(plhandle: Integer; ltpointx, ltpointy: Single); stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then P.FStretchGroups.Member1139 := OSWGeometry.Sub_004A2188(ltpointx, 0, ltpointy);
end;

{ 0x00698530 }
procedure DScriptSetPlayerStretchBrushRestrictRBPoint(plhandle: Integer; rbpointx, rbpointy: Single); stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then P.FStretchGroups.Member1138 := OSWGeometry.Sub_004A2188(rbpointx, 0, rbpointy);
end;

{ 0x00698578 }
procedure DScriptGetPlayerStretchBrushRestrictLTPoint(plhandle: Integer; var ltpointx: Single; var ltpointy: Single); stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then
  begin
    ltpointx := P.FStretchGroups.Member1139[0];
    ltpointy := P.FStretchGroups.Member1139[2];
  end
  else
  begin
    ltpointx := 0;
    ltpointy := 0;
  end;
end;

{ 0x006985B4 }
procedure DScriptGetPlayerStretchBrushRestrictRBPoint(plhandle: Integer; var rbpointx: Single; var rbpointy: Single); stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then
  begin
    rbpointx := P.FStretchGroups.Member1138[0];
    rbpointy := P.FStretchGroups.Member1138[2];
  end
  else
  begin
    rbpointx := 0;
    rbpointy := 0;
  end;
end;

{ 0x006985F0 }
function DScriptGetPlayerArmyDistanceToPointByHandle(plhandle: Integer; armyindex: Integer; px, pz: Single): Single; stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then Result := P.FArmies.Sub_0078C510(armyindex, px, pz)
  else Result := 0;
end;

{ 0x0069862C }
function DScriptGetPlayerEnemyArmyDistanceToPointByHandle(plhandle: Integer; armyindex: Integer; px, pz: Single): Single; stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then Result := P.FEnemyArmies.Sub_0078C510(armyindex, px, pz)
  else Result := 0;
end;

{ 0x00698668 }
procedure DScriptPlayerMoveToPlayerByHandle(plhandle, toplhandle: Integer); stdcall;
var P, T, Q: TXPlayer; I, N: Integer;
begin
  P := PlayerOf(plhandle);
  T := PlayerOf(toplhandle);
  if (P <> nil) and (T <> nil) and (T <> P) then
  begin
    P.Sub_0078F770(T);
    N := Players.Sub_0078FFF4;
    for I := 0 to N - 1 do
    begin
      Q := Players.Sub_0078F8E4(I);
      if Q.Sub_0078EBD8(T) or Players.Sub_0078F8E4(I).Sub_0078EBD8(P) then
      begin
        Players.Sub_0078F8E4(I).FEnemyArmies.Sub_0078AC34;
        Players.Sub_0078F8E4(I).FEnemyArmies.Sub_0078AC04(False);
        Players.Sub_0078F8E4(I).FEnemyArmies.Sub_0078D5C8;
      end;
    end;
  end;
end;

{ 0x00698764 }
function DScriptGetPlayerArmyValueIndExistedByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer): Boolean; stdcall;
var P: TXPlayer; A: TXArmy;
begin
  P := PlayerOf(plhandle);
  if not enemyarmy then A := P.FArmies.Sub_0078A03C(armyindex)
  else A := P.FEnemyArmies.Sub_0078A03C(armyindex);
  if (P <> nil) and (A <> nil) then Result := A.FValues.Sub_00866100(index)
  else Result := False;
end;

{ 0x006987B8 }
function DScriptGetPlayerArmyValueKeyExistedByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const key: AnsiString): Boolean; stdcall;
var P: TXPlayer; A: TXArmy;
begin
  P := PlayerOf(plhandle);
  if not enemyarmy then A := P.FArmies.Sub_0078A03C(armyindex)
  else A := P.FEnemyArmies.Sub_0078A03C(armyindex);
  if (P <> nil) and (A <> nil) then Result := A.FValues.Sub_008660E8(key)
  else Result := False;
end;

{ 0x0069880C }
procedure DScriptSetPlayersSLogicFrmPoint(mindistance, maxdistance, maxangle: Single); stdcall;
begin
  Players.FFrmPoint.FMinDistance := mindistance;
  Players.FFrmPoint.FMaxDistance := maxdistance;
  Players.FFrmPoint.FMaxAngle := maxangle;
end;

{ 0x0069884C }
procedure DScriptGetPlayersSLogicFrmPoint(var mindistance: Single; var maxdistance: Single; var maxangle: Single); stdcall;
begin
  mindistance := Players.FFrmPoint.FMinDistance;
  maxdistance := Players.FFrmPoint.FMaxDistance;
  maxangle := Players.FFrmPoint.FMaxAngle;
end;

{ 0x00698894 }
procedure DScriptSetPlayerStretchBrushUseOffset(plhandle: Integer; useoffset: Boolean; offsetx, offsety, offsetz: Single); stdcall;
var P: TXPlayer; S: TXStretchGroupCollection;
begin
  P := PlayerOf(plhandle);
  if P <> nil then
  begin
    S := P.FStretchGroups;
    S.Member1241 := useoffset;
    S.Center[0] := offsetx;
    S.Center[1] := offsety;
    S.Center[2] := offsetz;
  end;
end;

{ 0x006988C8 }
procedure DScriptGetPlayerStretchBrushUseOffset(plhandle: Integer; var useoffset: Boolean; var offsetx: Single; var offsety: Single; var offsetz: Single); stdcall;
var P: TXPlayer; S: TXStretchGroupCollection;
begin
  P := PlayerOf(plhandle);
  if P <> nil then
  begin
    S := P.FStretchGroups;
    useoffset := S.Member1241;
    offsetx := S.Center[0];
    offsety := S.Center[1];
    offsetz := S.Center[2];
  end;
end;

{ 0x00698908 }
function DScriptGetSLogicFrmMaxWidth: Single; stdcall;
begin
  Result := Players.FFrmClassicDefence.FMaxWidth;
end;

{ 0x00698924 }
procedure DScriptSetAllFormationLogicsMaxWidth(cmaxwidth: Single); stdcall;
begin
  Players.FFrmClassicDefence.FMaxWidth := cmaxwidth;
  Players.FFrmClassicAttack.FMaxWidth := cmaxwidth;
  Players.FFrmDeepDefence.FMaxWidth := cmaxwidth;
  Players.FFrmDeepAttack.FMaxWidth := cmaxwidth;
  Players.FFrmRightFlankDefence.FMaxWidth := cmaxwidth;
  Players.FFrmRightFlankAttack.FMaxWidth := cmaxwidth;
  Players.FFrmLeftFlankDefence.FMaxWidth := cmaxwidth;
  Players.FFrmLeftFlankAttack.FMaxWidth := cmaxwidth;
end;

{ 0x006989C4 }
function DScriptGetSLogicTestLineDistance(vstartx, vstartz, vdirx, vdirz: Single): Single; stdcall;
var CI: TXCollisionInterface; W: TXWorld; M: TXMap; Cell: TPoint; Distance, D1: Single;
  First, Dir, NearFwd, FarFwd, NearBack, FarBack, Origin: TAffineVector;
begin
  CI := TXCollisionInterface(Players.FFrmClassicAttack.FCollisionInterface);
  if CI.FWorld = nil then
  begin
    CI.SetWorld(Project.FMap.FWorld);
    W := TXWorld(CI.FWorld);
    CI.FPath.Sub_0085C838(0, 0, W.FHeight, W.FWidth);
    TXWorld(CI.FWorld).FPathGridDirty := False;
  end;
  M := Project.FMap;
  Distance := OSWGeometry.Sub_004A6BEC(M.FWidth, M.FHeight) * 2.0;
  First := OSWGeometry.Sub_004A2144(vstartx, 0, vstartz);
  Dir := OSWGeometry.Sub_004A2144(vdirx, 0, vdirz);
  OSWGeometry.Sub_004A328C(Dir);
  CI.Sub_0084B10C(First, Dir, Distance, NearFwd, FarFwd);
  OSWGeometry.Sub_004A359C(Dir);
  CI.Sub_0084B10C(First, Dir, Distance, NearBack, FarBack);
  TXWorld(CI.FWorld).Sub_007D9374(First, Cell);
  if CI.Sub_0084A958(Cell.X, Cell.Y) then
    Result := XMath.Sub_005103E0(NearFwd, NearBack)
  else
  begin
    D1 := XMath.Sub_005103E0(First, FarBack);
    if XMath.Sub_005103E0(First, FarFwd) > D1 then
      Origin := FarBack
    else
    begin
      Origin := FarFwd;
      OSWGeometry.Sub_004A359C(Dir);
    end;
    Origin := OSWGeometry.Sub_004A2338(Origin, OSWGeometry.Sub_004A368C(Dir, 1E-6));
    CI.Sub_0084B10C(Origin, Dir, Distance, NearFwd, FarFwd);
    Result := XMath.Sub_005103E0(Origin, NearFwd);
  end;
end;

{ 0x00698B8C }
procedure DScriptGetCastlePlayerBounds(plhandle: Integer; var minx, maxx, miny, maxy: Single); stdcall;
var P: TXPlayer; Found: Boolean; I, J: Integer; Castles: TXCastleCollection; Blocks: TXMainWallBlockCollection;
  Radius: Single; M: TXMap;
begin
  P := PlayerOf(plhandle);
  Found := False;
  if P <> nil then
  begin
    minx := 3.4E38;
    maxx := -3.4E38;
    miny := 3.4E38;
    maxy := -3.4E38;
    Castles := TXCastleCollection(Project.FWallConstructor.FCastles);
    for I := 0 to Castles.Count - 1 do
      if Castles.Sub_0074A2B8(I).FPlayerName = P.FName then
      begin
        Blocks := Castles.Sub_0074A2B8(I).FMainWallBlocks;
        if Blocks.Count > 0 then
          Radius := P.Sub_0078E3F4(Blocks.Sub_00749CEC(0).FObjectName).Sub_004CA7DC
        else
          Radius := 0;
        for J := 0 to Blocks.Count - 1 do
        begin
          if Blocks.Sub_00749CEC(J).FPosition[0] < minx then minx := Blocks.Sub_00749CEC(J).FPosition[0];
          if Blocks.Sub_00749CEC(J).FPosition[0] > maxx then maxx := Blocks.Sub_00749CEC(J).FPosition[0];
          if Blocks.Sub_00749CEC(J).FPosition[2] < miny then miny := Blocks.Sub_00749CEC(J).FPosition[2];
          if Blocks.Sub_00749CEC(J).FPosition[2] > maxy then maxy := Blocks.Sub_00749CEC(J).FPosition[2];
        end;
        minx := minx - Radius;
        maxx := maxx + Radius;
        miny := miny - Radius;
        maxy := maxy + Radius;
        Found := True;
      end;
  end;
  if not Found then
  begin
    M := Project.FMap;
    minx := -M.FWidth / 2.0;
    maxx := M.FWidth / 2.0;
    miny := -M.FHeight / 2.0;
    maxy := M.FHeight / 2.0;
  end;
end;

{ 0x00698DE8 }
function DScriptGetCastlePlayerOuterBarbakanHandle(plhandle: Integer): Integer; stdcall;
var P: TXPlayer; U, R: TXGameObject; M: TXMap; Castles: TXCastleCollection; Blocks: TXMainWallBlockCollection;
  Walls: TPersistentObjectList; E: TXCastleWall; I, J, K: Integer; Found: Boolean; X, Y, Dist, Best: Single;
  V40, P4C, P58, P64, P70: TAffineVector; C: array[0..3] of TAffineVector; T: Extended;
begin
  P := PlayerOf(plhandle);
  R := TXGameObject(TObject(P)); { the original starts with the player pointer as its result }
  if P <> nil then
  begin
    M := Project.FMap;
    C[0] := OSWGeometry.Sub_004A2188(-M.FWidth / 2.0, 0, -M.FHeight / 2.0);
    C[1] := OSWGeometry.Sub_004A2188(-M.FWidth / 2.0, 0, M.FHeight / 2.0);
    C[2] := OSWGeometry.Sub_004A2188(M.FWidth / 2.0, 0, M.FHeight / 2.0);
    C[3] := OSWGeometry.Sub_004A2188(M.FWidth / 2.0, 0, -M.FHeight / 2.0);
    Best := -1.0;
    Castles := TXCastleCollection(Project.FWallConstructor.FCastles);
    for I := 0 to Castles.Count - 1 do
      if Castles.Sub_0074A2B8(I).FPlayerName = P.FName then
      begin
        Blocks := Castles.Sub_0074A2B8(I).FMainWallBlocks;
        for J := 0 to Blocks.Count - 1 do
          if Blocks.Sub_00749CEC(J).FKind = 2 then
          begin
            Found := False;
            U := P.Sub_0078E3F4(Blocks.Sub_00749CEC(J).FObjectName);
            Walls := Project.FWallConstructor.Member0045;
            for K := 0 to Walls.FCount - 1 do
            begin
              E := TXCastleWall(Walls.Sub_0089DF30(K));
              if U.Sub_004CA7DC > XMath.Sub_005103E0(E.FStart, U.FPosition.Sub_00890D28) then Continue;
              if U.Sub_004CA7DC > XMath.Sub_005103E0(E.FEnd, U.FPosition.Sub_00890D28) then Continue;
              V40 := OSWGeometry.Sub_004A2504(E.FStart, E.FEnd);
              V40[1] := 0;
              OSWGeometry.Sub_004A328C(V40);
              P4C := OSWGeometry.Sub_004A2338(E.FStart, OSWGeometry.Sub_004A368C(V40, U.Sub_004CA7DC));
              P58 := OSWGeometry.Sub_004A2338(E.FEnd, OSWGeometry.Sub_004A368C(V40, -U.Sub_004CA7DC));
              P64 := U.FPosition.Sub_00890D28;
              V40 := OSWGeometry.Sub_004A215C(U.Sub_004CA3B8);
              OSWGeometry.Sub_004A359C(V40);
              V40[1] := 0;
              OSWGeometry.Sub_004A328C(V40);
              P70 := OSWGeometry.Sub_004A2338(P64, OSWGeometry.Sub_004A368C(V40, M.FWidth + M.FHeight));
              if XMath.Sub_0050DFF8(X, Y, P4C[0], P4C[2], P58[0], P58[2], P64[0], P64[2], P70[0], P70[2]) then
              begin
                Found := True;
                Break;
              end;
            end;
            if not Found then
            begin
              Dist := 0;
              for K := 0 to 3 do
              begin
                P4C := C[K];
                P58 := C[(K + 1) mod 4];
                if XMath.Sub_0050DFF8(X, Y, P4C[0], P4C[2], P58[0], P58[2], P64[0], P64[2], P70[0], P70[2]) then
                begin
                  T := (X - P64[0]) * (X - P64[0]);
                  Dist := Sqrt((Y - P64[2]) * (Y - P64[2]) + T);
                  Break;
                end;
              end;
              if Dist > Best then
              begin
                R := U;
                Best := Dist;
              end;
            end;
          end;
      end;
  end;
  Result := HandleOf(R);
end;

{ 0x0069929C }
function DScriptGetPlayerStretchLogicLinesGO(plhandle: Integer): Integer; stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then Result := HandleOf(Players.FLogicLines.FField1015) else Result := 0;
end;

{ 0x006992C8 }
procedure DScriptSetPlayerStretchLogicLinesGO(plhandle: Integer; gohandle: Integer); stdcall;
var P: TXPlayer; G: TObject;
begin
  P := PlayerOf(plhandle);
  if P <> nil then
  begin
    G := GameObjectOf(gohandle);
    Players.FLogicLines.FField1015 := G;
  end;
end;

{ 0x00699304 }
function DScriptGetPlayersStretchLogicLinesWallMode: Boolean; stdcall;
begin
  if Players <> nil then Result := Players.FLogicLines.FField1014 else Result := False;
end;

{ 0x00699328 }
procedure DScriptSetPlayersStretchLogicLinesWallMode(awallmode: Boolean); stdcall;
begin
  if Players <> nil then Players.FLogicLines.FField1014 := awallmode;
end;

{ 0x00699350 }
function DScriptGetPlayersStretchTransferDist: Single; stdcall;
begin
  Result := 0;
  if Players <> nil then Result := Players.FLogicLines.Sub_0079ABD4;
end;

{ 0x0069937C }
procedure DScriptSetPlayersStretchTransferDist(adist: Single); stdcall;
begin
  if Players <> nil then Players.FLogicLines.Sub_0079ABE4(adist);
end;

{ 0x006993A8 }
function DScriptPlayerGetArmySegmentDistanceByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; x1, z1, x2, z2: Single): Single; stdcall;
var P: TXPlayer; V1, V2: TAffineVector;
begin
  Result := -1.0;
  P := PlayerOf(plhandle);
  if P <> nil then
    if OSWGeometry.Sub_004A6B30(armyindex, 0, P.FArmies.Sub_0078A374 - 1) then
    begin
      V1 := OSWGeometry.Sub_004A2144(x1, 0, z1);
      V2 := OSWGeometry.Sub_004A2144(x2, 0, z2);
      Result := XMath.Sub_00510324(P.FArmies.Sub_0078A03C(armyindex).FRect, V1, V2);
    end;
end;

{ 0x0069943C }
function DScriptSLogicFrmPointGetPath(const startx, starty, endx, endy: Single): Boolean; stdcall;
var Path: TXPath; W: TXWorld; V: TAffineVector; Cell: TPoint; OutY, OutX: Integer;
begin
  if Players <> nil then
  begin
    Path := TXPath(TXCollisionInterface(Players.FFrmPoint.FCollisionInterface).FPath);
    V := OSWGeometry.Sub_004A2144(startx, 0, starty);
    Project.FMap.FWorld.Sub_007D9374(V, Cell);
    Path.Sub_0085D154(Cell.Y, Cell.X, 10, OutY, OutX);
    Path.FStart.X := OutX;
    Path.FStart.Y := OutY;
    V := OSWGeometry.Sub_004A2144(endx, 0, endy);
    Project.FMap.FWorld.Sub_007D9374(V, Cell);
    Path.Sub_0085D154(Cell.Y, Cell.X, 10, OutY, OutX);
    Path.FGoal.X := OutX;
    Path.FGoal.Y := OutY;
    Result := Path.Sub_0085DDF0;
    W := Project.FMap.FWorld;
    Path.Sub_0085F800(W.FField0309);
  end
  else
    Result := False;
end;

{ 0x00699538 }
function DScriptSLogicGetTrackPointsCount: Integer; stdcall;
begin
  if Players <> nil then Result := Project.FMap.FWorld.FField0309.FCount
  else Result := -1;
end;

{ 0x00699560 }
procedure DScriptSLogicGetTrackPointByIndex(const ind: Integer; var posx, posy: Single); stdcall;
var V: TAffineVector;
begin
  if Players <> nil then
    if OSWGeometry.Sub_004A6B30(ind, 0, Project.FMap.FWorld.FField0309.FCount - 1) then
    begin
      V := Project.FMap.FWorld.FField0309.Sub_004A9D98(ind);
      posx := V[0];
      posy := V[2];
    end;
end;

{ 0x006995E8 }
function DScriptSLogicFrmRotateGetReactionRadius: Single; stdcall;
begin
  if Players <> nil then Result := Players.FFrmRotate.FReactionRadius else Result := 0;
end;

{ 0x00699618 }
procedure DScriptSLogicFrmRotateSetReactionRadius(aradius: Single); stdcall;
begin
  if Players <> nil then Players.FFrmRotate.FReactionRadius := aradius;
end;

{ 0x00699640 }
function DScriptSLogicFrmRotateGetStretchRadius: Single; stdcall;
begin
  if Players <> nil then Result := Players.FFrmRotate.FStretchRadius else Result := 0;
end;

{ 0x00699670 }
procedure DScriptSLogicFrmRotateSetStretchRadius(aradius: Single); stdcall;
begin
  if Players <> nil then Players.FFrmRotate.FStretchRadius := aradius;
end;

{ 0x00699698 }
function DScriptSLogicFrmRotateGetUseStretchRadius: Boolean; stdcall;
begin
  if Players <> nil then Result := Players.FFrmRotate.FUseStretchRadius else Result := False;
end;

{ 0x006996BC }
procedure DScriptSLogicFrmRotateSetUseStretchRadius(avalue: Boolean); stdcall;
begin
  if Players <> nil then Players.FFrmRotate.FUseStretchRadius := avalue;
end;

{ 0x006996E4 }
function DScriptSLogicFrmRotateGetStretchResult: Integer; stdcall;
begin
  if Players <> nil then Result := Players.FFrmRotate.FStretchResult else Result := 0;
end;

{ 0x00699708 }
procedure DScriptSLogicFrmRotateGetPosition(var posx: Single; var posy: Single; var posz: Single); stdcall;
begin
  if Players <> nil then
  begin
    posx := Players.FFrmRotate.FPosition[0];
    posy := Players.FFrmRotate.FPosition[1];
    posz := Players.FFrmRotate.FPosition[2];
  end
  else
  begin
    posx := 0;
    posy := 0;
    posz := 0;
  end;
end;

{ 0x00699770 }
function DScriptSLogicFrmRotateGetAlignPosition: Boolean; stdcall;
begin
  if Players <> nil then Result := Players.FFrmRotate.FAlignPosition else Result := False;
end;

{ 0x00699794 }
procedure DScriptSLogicFrmRotateSetAlignPosition(avalue: Boolean); stdcall;
begin
  if Players <> nil then Players.FFrmRotate.FAlignPosition := avalue;
end;

{ 0x006997BC }
function DScriptSLogicFrmRotateGetAlignDefDirection: Boolean; stdcall;
begin
  if Players <> nil then Result := Players.FFrmRotate.FAlignDefDirection else Result := False;
end;

{ 0x006997E0 }
procedure DScriptSLogicFrmRotateSetAlignDefDirection(avalue: Boolean); stdcall;
begin
  if Players <> nil then Players.FFrmRotate.FAlignDefDirection := avalue;
end;

{ 0x00699808 }
function DScriptSLogicFrmRotateGetBlockRadius: Single; stdcall;
begin
  if Players <> nil then Result := Players.FFrmRotate.FBlockRadius else Result := 0;
end;

{ 0x00699838 }
procedure DScriptSLogicFrmRotateSetBlockRadius(aradius: Single); stdcall;
begin
  if Players <> nil then Players.FFrmRotate.FBlockRadius := aradius;
end;

{ 0x00699860 }
function DScriptSLogicFrmRotateGetSamplingDirRadius: Single; stdcall;
begin
  if Players <> nil then Result := Players.FFrmRotate.FSamplingDirRadius else Result := 0;
end;

{ 0x00699890 }
procedure DScriptSLogicFrmRotateSetSamplingDirRadius(aradius: Single); stdcall;
begin
  if Players <> nil then Players.FFrmRotate.FSamplingDirRadius := aradius;
end;

{ 0x006998B8 }
function DScriptSLogicFrmRotateGetDeltaAngle: Single; stdcall;
begin
  if Players <> nil then Result := Players.FFrmRotate.FDeltaAngle else Result := 0;
end;

{ 0x006998E8 }
procedure DScriptSLogicFrmRotateSetDeltaAngle(angle: Single); stdcall;
begin
  if Players <> nil then Players.FFrmRotate.FDeltaAngle := angle;
end;

{ 0x00699910 }
procedure DScriptSLogicFrmRotateGetDirection(var dirx: Single; var diry: Single; var dirz: Single); stdcall;
begin
  if Players <> nil then
  begin
    dirx := Players.FFrmRotate.FDirection[0];
    diry := Players.FFrmRotate.FDirection[1];
    dirz := Players.FFrmRotate.FDirection[2];
  end
  else
  begin
    dirx := 0;
    diry := 0;
    dirz := 0;
  end;
end;

{ 0x00699978 }
function DScriptSLogicFrmRotateGetFindFreePosition: Boolean; stdcall;
begin
  if Players <> nil then Result := Players.FFrmRotate.FFindFreePosition else Result := False;
end;

{ 0x0069999C }
procedure DScriptSLogicFrmRotateSetFindFreePosition(avalue: Boolean); stdcall;
begin
  if Players <> nil then Players.FFrmRotate.FFindFreePosition := avalue;
end;

{ 0x006999C4 }
function DScriptSLogicFrmRotateGetShift: Single; stdcall;
begin
  if Players <> nil then Result := Players.FFrmRotate.FShift else Result := 0;
end;

{ 0x006999F4 }
procedure DScriptSLogicFrmRotateSetShift(avalue: Single); stdcall;
begin
  if Players <> nil then Players.FFrmRotate.FShift := avalue;
end;

{ 0x00699A1C }
function DScriptSLogicFrmRotateGetRowShift: Single; stdcall;
begin
  if Players <> nil then Result := Players.FFrmRotate.FRowShift else Result := 0;
end;

{ 0x00699A4C }
procedure DScriptSLogicFrmRotateSetRowShift(avalue: Single); stdcall;
begin
  if Players <> nil then Players.FFrmRotate.FRowShift := avalue;
end;

{ 0x00699A74 }
function DScriptSLogicFrmRotateGetMaxWidth: Single; stdcall;
begin
  if Players <> nil then Result := Players.FFrmRotate.FMaxWidth else Result := 0;
end;

{ 0x00699AA4 }
procedure DScriptSLogicFrmRotateSetMaxWidth(avalue: Single); stdcall;
begin
  if Players <> nil then Players.FFrmRotate.FMaxWidth := avalue;
end;

{ 0x00699ACC }
function DScriptSLogicFrmRotateGetMaxGroupsDist: Single; stdcall;
begin
  if Players <> nil then Result := Players.FFrmRotate.FMaxGroupsDist else Result := 0;
end;

{ 0x00699B00 }
procedure DScriptSLogicFrmRotateSetMaxGroupsDist(avalue: Single); stdcall;
begin
  if Players <> nil then Players.FFrmRotate.FMaxGroupsDist := avalue;
end;

{ 0x00699B2C }
function DScriptSLogicFrmRotateGetMaxGroupsAngle: Single; stdcall;
begin
  if Players <> nil then Result := Players.FFrmRotate.FMaxGroupsAngle else Result := 0;
end;

{ 0x00699B60 }
procedure DScriptSLogicFrmRotateSetMaxGroupsAngle(avalue: Single); stdcall;
begin
  if Players <> nil then Players.FFrmRotate.FMaxGroupsAngle := avalue;
end;

{ 0x00699B8C }
function DScriptSLogicFrmRotateGetUseReflect: Boolean; stdcall;
begin
  if Players <> nil then Result := Players.FFrmRotate.FUseReflect else Result := False;
end;

{ 0x00699BB4 }
procedure DScriptSLogicFrmRotateSetUseReflect(avalue: Boolean); stdcall;
begin
  if Players <> nil then Players.FFrmRotate.FUseReflect := avalue;
end;

{ 0x00699BE0 }
function DScriptSLogicFrmRotateGetStaticDir: Boolean; stdcall;
begin
  if Players <> nil then Result := Players.FFrmRotate.FStaticDir else Result := False;
end;

{ 0x00699C08 }
procedure DScriptSLogicFrmRotateSetStaticDir(avalue: Boolean); stdcall;
begin
  if Players <> nil then Players.FFrmRotate.FStaticDir := avalue;
end;

{ 0x00699C34 }
function DScriptSLogicFrmRotateGetUsePointFormation: Boolean; stdcall;
begin
  if Players <> nil then Result := Players.FFrmRotate.FUsePointFormation else Result := False;
end;

{ 0x00699C58 }
procedure DScriptSLogicFrmRotateSetUsePointFormation(avalue: Boolean); stdcall;
begin
  if Players <> nil then Players.FFrmRotate.FUsePointFormation := avalue;
end;

{ 0x00699C80 }
function DScriptSLogicFrmRotateGetUseLinesFormation: Boolean; stdcall;
begin
  if Players <> nil then Result := Players.FFrmRotate.FUseLinesFormation else Result := False;
end;

{ 0x00699CA4 }
procedure DScriptSLogicFrmRotateSetUseLinesFormation(avalue: Boolean); stdcall;
begin
  if Players <> nil then Players.FFrmRotate.FUseLinesFormation := avalue;
end;

{ 0x00699CCC }
procedure DScriptClearPlayerGameObjectsByHandle(plhandle: Integer); stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhandle);
  if P <> nil then P.Sub_0078EDBC;
end;

{ 0x00699CEC }
function DScriptGetPlayerCountOfGroupsByName(plname: AnsiString): Integer; stdcall;
var P: TXPlayer;
begin
  if Players <> nil then
  begin
    P := Players.Sub_0078F90C(plname);
    if P <> nil then Result := P.FGroups.Count else Result := 0;
  end
  else
    Result := 0;
end;

{ 0x00699D60 }
function DScriptGetPlayerCountOfGroupsByHandle(plhandle: Integer): Integer; stdcall;
var P: TXPlayer;
begin
  Result := 0;
  if Players <> nil then
  begin
    P := PlayerOf(plhandle);
    if P <> nil then Result := P.FGroups.Count;
  end;
end;

{ 0x00699D98 }
procedure DScriptSetPlayerArmyTagByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; ctag: AnsiString); stdcall;
var P: TXPlayer; A: TXArmy;
begin
  P := PlayerOf(plhandle);
  if P <> nil then
  begin
    if not enemyarmy then A := P.FArmies.Sub_0078A03C(armyindex)
    else A := P.FEnemyArmies.Sub_0078A03C(armyindex);
    A.FTag := ctag; { no test of the army, as in the original }
  end;
end;

{ 0x00699E18 }
function DScriptGetPlayerArmyTagByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean): AnsiString; stdcall;
var P: TXPlayer; A: TXArmy;
begin
  P := PlayerOf(plhandle);
  Result := '';
  if P <> nil then
  begin
    if not enemyarmy then A := P.FArmies.Sub_0078A03C(armyindex)
    else A := P.FEnemyArmies.Sub_0078A03C(armyindex);
    if A <> nil then Result := A.FTag;
  end;
end;

{ 0x00699E7C }
function DScriptGetPlayerArmyStackCountByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean): Integer; stdcall;
var P: TXPlayer; A: TXArmy;
begin
  Result := 0;
  P := PlayerOf(plhandle);
  if P <> nil then
  begin
    if not enemyarmy then A := P.FArmies.Sub_0078A03C(armyindex)
    else A := P.FEnemyArmies.Sub_0078A03C(armyindex);
    if A <> nil then Result := A.FValues.Sub_00865328;
  end;
end;

{ 0x00699ECC }
procedure DScriptGetPlayerArmyStackKeyValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; stackindex: Integer; var key: AnsiString; var value: AnsiString); stdcall;
var P: TXPlayer; A: TXArmy;
begin
  P := PlayerOf(plhandle);
  if P <> nil then
  begin
    if not enemyarmy then A := P.FArmies.Sub_0078A03C(armyindex)
    else A := P.FEnemyArmies.Sub_0078A03C(armyindex);
    if (A <> nil) and A.FValues.Sub_00866100(stackindex) then
    begin
      key := A.FValues.Sub_00865374(stackindex);
      value := A.FValues.Sub_008653AC(stackindex);
    end;
  end;
end;

{ 0x00699F90 }
procedure DScriptFastClearPlayers(const pathdatathreadsafeclean: Boolean); stdcall;
begin
  if pathdatathreadsafeclean then Project.FMap.FWorld.Sub_007D75B8;
end;

{ 0x00699FB0 }
function DScriptIsExistsGameObjectProperty(const racename: AnsiString; const basename: AnsiString): Boolean; stdcall;
var R: TXRace; C: TXObjectCollection;
begin
  R := Project.GetRaces.Sub_00572DF0(racename);
  if R <> nil then C := R.FObjects else C := nil;
  if C <> nil then Result := C.Sub_00573F58(basename) <> nil
  else Result := False;
end;

{ 0x00699FF4 }
function DScriptGetPlayerProgressOnLanByHandle(plhnd: Integer): Boolean; stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhnd);
  if P <> nil then Result := P.FProgressOnLan else Result := False;
end;

{ 0x0069A014 }
procedure DScriptSetPlayerProgressOnLanByHandle(plhnd: Integer; val: Boolean); stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhnd);
  if P <> nil then P.FProgressOnLan := val;
end;

{ 0x0069A034 }
function DScriptGetPlayerProgressOnEditByHandle(plhnd: Integer): Boolean; stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhnd);
  if P <> nil then Result := P.FProgressOnEdit else Result := False;
end;

{ 0x0069A054 }
procedure DScriptSetPlayerProgressOnEditByHandle(plhnd: Integer; val: Boolean); stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhnd);
  if P <> nil then P.FProgressOnEdit := val;
end;

{ 0x0069A074 }
function DScriptGetPlayerProgressOnceByHandle(plhnd: Integer): Boolean; stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhnd);
  if P <> nil then Result := P.FProgressOnce else Result := False;
end;

{ 0x0069A094 }
procedure DScriptSetPlayerProgressOnceByHandle(plhnd: Integer; val: Boolean); stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhnd);
  if P <> nil then P.FProgressOnce := val;
end;

{ 0x0069A0B4 }
function DScriptGetPlayerGlobalBeforeSaveStateName(plhnd: Integer): AnsiString; stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhnd);
  if P <> nil then Result := P.FGlobalBeforeSaveState else Result := '';
end;

{ 0x0069A0E8 }
procedure DScriptSetPlayerGlobalBeforeSaveStateName(plhnd: Integer; state: AnsiString); stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhnd);
  if P <> nil then P.FGlobalBeforeSaveState := state;
end;

{ 0x0069A144 }
function DScriptGetPlayerGlobalAfterLoadStateName(plhnd: Integer): AnsiString; stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhnd);
  if P <> nil then Result := P.FGlobalAfterLoadState else Result := '';
end;

{ 0x0069A178 }
procedure DScriptSetPlayerGlobalAfterLoadStateName(plhnd: Integer; state: AnsiString); stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhnd);
  if P <> nil then P.FGlobalAfterLoadState := state;
end;

{ 0x0069A1D4 }
function DScriptGetPlayerGroupsBeforeSaveStateName(plhnd: Integer): AnsiString; stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhnd);
  if P <> nil then Result := P.FGroupsBeforeSaveState else Result := '';
end;

{ 0x0069A208 }
procedure DScriptSetPlayerGroupsBeforeSaveStateName(plhnd: Integer; state: AnsiString); stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhnd);
  if P <> nil then P.FGroupsBeforeSaveState := state;
end;

{ 0x0069A264 }
function DScriptGetPlayerGroupsAfterLoadStateName(plhnd: Integer): AnsiString; stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhnd);
  if P <> nil then Result := P.FGroupsAfterLoadState else Result := '';
end;

{ 0x0069A298 }
procedure DScriptSetPlayerGroupsAfterLoadStateName(plhnd: Integer; state: AnsiString); stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhnd);
  if P <> nil then P.FGroupsAfterLoadState := state;
end;

{ 0x0069A2F4 }
function DScriptGetPlayerProgressSectionMax: Integer; stdcall;
begin
  Result := XPlayer.ProgressSectionMax;
end;

{ 0x0069A2FC }
procedure DScriptSetPlayerProgressSectionMax(val: Integer); stdcall;
var I: Integer;
begin
  for I := 0 to Players.Sub_0078FFF4 - 1 do
    Players.Sub_0078F8E4(I).FProgress.FSectionMax := val;
  XPlayer.ProgressSectionMax := val;
end;

{ 0x0069A348 }
function DScriptGetPlayerProgressSectionMaxByHandle(plhnd: Integer): Integer; stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhnd);
  if P <> nil then Result := P.FProgress.FSectionMax
  else Result := XPlayer.ProgressSectionMax;
end;

{ 0x0069A370 }
procedure DScriptSetPlayerProgressSectionMaxByHandle(plhnd: Integer; val: Integer); stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhnd);
  if P <> nil then P.FProgress.FSectionMax := val;
end;

{ 0x0069A394 }
function DScriptGetPlayerProgressSectionAutoClear(plhnd: Integer): Boolean; stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhnd);
  Result := (P <> nil) and P.Sub_0078E460;
end;

{ 0x0069A3C4 }
procedure DScriptSetPlayerProgressSectionAutoClear(plhnd: Integer; val: Boolean); stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhnd);
  if P <> nil then P.Sub_0078E450(val);
end;

{ 0x0069A3E4 }
function DScriptGetPlayerProgressSectionAutoClearInterval(plhnd: Integer): Integer; stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhnd);
  if P <> nil then Result := P.Sub_0078E468 else Result := 0;
end;

{ 0x0069A408 }
procedure DScriptSetPlayerProgressSectionAutoClearInterval(plhnd, val: Integer); stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhnd);
  if P <> nil then P.Sub_0078E458(val);
end;

{ 0x0069A428 }
function DScriptGetPlayerProgressSectionCount(plhnd: Integer): Integer; stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhnd);
  if P <> nil then Result := P.FProgress.Sub_0078DEF8 else Result := 0;
end;

{ 0x0069A44C }
function DScriptGetPlayerProgressSectionIntervalByIndex(plhnd, psindex: Integer): Integer; stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhnd);
  if (P <> nil) and (P.FProgress.Sub_0078DDFC(psindex) <> nil) then
    Result := P.FProgress.Sub_0078DDFC(psindex).FInterval
  else
    Result := 0;
end;

{ 0x0069A48C }
function DScriptGetPlayerProgressSectionCountGOByIndex(plhnd, psindex: Integer): Integer; stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhnd);
  if (P <> nil) and (P.FProgress.Sub_0078DDFC(psindex) <> nil) then
    Result := P.FProgress.Sub_0078DDFC(psindex).Sub_0078DBD4
  else
    Result := 0;
end;

{ 0x0069A4D0 }
function DScriptGetPlayerProgressSectionIndexByInterval(plhnd, psinterval: Integer): Integer; stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhnd);
  if P <> nil then Result := P.FProgress.Sub_0078DE6C(psinterval) else Result := -1;
end;

{ 0x0069A4F8 }
function DScriptGetOrAddPlayerProgressSectionByInterval(plhnd, psinterval: Integer): Integer; stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhnd);
  if P <> nil then Result := P.FProgress.Sub_0078DD40(psinterval) else Result := -1;
end;

{ 0x0069A520 }
procedure DScriptSetPlayerProgressSectionOnReachedFuncByIndex(plhnd, psindex: Integer; psfunc: AnsiString); stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhnd);
  if (P <> nil) and (P.FProgress.Sub_0078DDFC(psindex) <> nil) then
    P.FProgress.Sub_0078DDFC(psindex).Sub_0078D890(psfunc);
end;

{ 0x0069A594 }
function DScriptGetPlayerProgressSectionOnReachedFuncByIndex(plhnd, psindex: Integer): AnsiString; stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhnd);
  if (P <> nil) and (P.FProgress.Sub_0078DDFC(psindex) <> nil) then
    Result := P.FProgress.Sub_0078DDFC(psindex).Sub_0078D868
  else
    Result := '';
end;

{ 0x0069A5E4 }
function DScriptGetPlayerProgressSectionGOHandleByIndex(plhnd, psindex, goindex: Integer): Integer; stdcall;
var P: TXPlayer;
begin
  P := PlayerOf(plhnd);
  if (P <> nil) and (P.FProgress.Sub_0078DDFC(psindex) <> nil) then
    Result := HandleOf(P.FProgress.Sub_0078DDFC(psindex).Sub_0078D830(goindex))
  else
    Result := 0;
end;

{ 0x0069A62C }
function DScriptGetProgressPlayersThread: Boolean; stdcall;
begin
  Result := Players.Sub_0078FAC8;
end;

{ 0x0069A63C }
procedure DScriptSetProgressPlayersThread(const v: Boolean); stdcall;
begin
  Players.Sub_0078FAB8(v);
end;

{ 0x0069A658 }
function DScriptGetProgressPlayersPriority: Integer; stdcall;
begin
  Result := Ord(Players.Sub_0078FAD4) and $7F;
end;

{ 0x0069A66C }
procedure DScriptSetProgressPlayersPriority(const v: Integer); stdcall;
begin
  Players.Sub_0078FAEC(TThreadPriority(Byte(v)));
end;

{ 0x0069A688 }
function DScriptGetProgressPlayersPerformance: Single; stdcall;
begin
  Result := Players.FPerformance;
end;

{ 0x0069A6A4 }
procedure DScriptSetProgressMaxDisabled(const v: Boolean); stdcall;
begin
  Players.FProgressMaxDisabled := v;
end;

{ 0x0069A6C0 }
function DScriptGetProgressMaxDisabled: Boolean; stdcall;
begin
  Result := Players.FProgressMaxDisabled;
end;

{ 0x0069A6D4 (finalization) and 0x0069A704 (initialization) only maintain the unit's init counter. }

end.
