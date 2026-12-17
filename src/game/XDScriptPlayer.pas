unit XDScriptPlayer;

{$IFDEF FPC}
  {$IFNDEF LINUX}
    {$DEFINE OC3_WIN64_PLAYER_OPT}
    {$IFDEF CPUX86_64}
      {$DEFINE OC3_WIN64_HANDLE_MRU}
    {$ENDIF}
  {$ENDIF}
{$ENDIF}

// Registration strings preserve the spelling and parameter names exposed to game scripts.
interface

uses dsUnit, OSWGeometry, XDMScript, XGroup, XPlayer, SysUtils, XManager, XMap, XProject, XStretchBrush, XWorld;

function RegisterUnit(ScriptUnit: TDSUnit): Boolean; // @addr $68B7D8

function DScriptGetPlayerEnabled(const playername: AnsiString): Boolean; stdcall; // @addr $694108
procedure DScriptSetPlayerEnabled(const playername: AnsiString; enabled: Boolean); stdcall; // @addr $694140
function DScriptGetPlayerStatic(const playername: AnsiString): Boolean; stdcall; // @addr $694178
procedure DScriptSetPlayerStatic(const playername: AnsiString; Static: Boolean); stdcall; // @addr $6941B0
procedure DScriptSetPlayerValueByHandle(plhandle: Integer; const key: AnsiString; const value: AnsiString); stdcall; // @addr $6941E8
function DScriptGetPlayerValueByHandle(plhandle: Integer; const key: AnsiString): AnsiString; stdcall; // @addr $694210 @ida "void __stdcall $name(char **a_Result, int a_plhandle, char * a_key);"
procedure DScriptSetPlayerIntValueByHandle(plhandle: Integer; const key: AnsiString; value: Integer); stdcall; // @addr $694248
function DScriptGetPlayerIntValueByHandle(plhandle: Integer; const key: AnsiString): Integer; stdcall; // @addr $694270
procedure DScriptSetPlayerFloatValueByHandle(plhandle: Integer; const key: AnsiString; value: Single); stdcall; // @addr $694298
function DScriptGetPlayerFloatValueByHandle(plhandle: Integer; const key: AnsiString): Single; stdcall; // @addr $6942C0
function DScriptGetPlayerBoolValueByHandle(plhandle: Integer; const key: AnsiString): Boolean; stdcall; // @addr $6942F4
procedure DScriptSetPlayerBoolValueByHandle(plhandle: Integer; const key: AnsiString; value: Boolean); stdcall; // @addr $69431C
procedure DScriptSetPlayerValueIndByHandle(plhandle: Integer; index: Integer; const value: AnsiString); stdcall; // @addr $694344
function DScriptGetPlayerValueIndByHandle(plhandle: Integer; index: Integer): AnsiString; stdcall; // @addr $69436C @ida "void __stdcall $name(char **a_Result, int a_plhandle, int a_index);"
function DScriptGetPlayerIntValueIndByHandle(plhandle: Integer; index: Integer): Integer; stdcall; // @addr $6943A4
procedure DScriptSetPlayerIntValueIndByHandle(plhandle: Integer; index: Integer; value: Integer); stdcall; // @addr $6943CC
function DScriptGetPlayerFloatValueIndByHandle(plhandle: Integer; index: Integer): Single; stdcall; // @addr $6943F4
procedure DScriptSetPlayerFloatValueIndByHandle(plhandle: Integer; index: Integer; value: Single); stdcall; // @addr $694428
function DScriptGetPlayerBoolValueIndByHandle(plhandle: Integer; index: Integer): Boolean; stdcall; // @addr $694450
procedure DScriptSetPlayerBoolValueIndByHandle(plhandle: Integer; index: Integer; value: Boolean); stdcall; // @addr $694478
procedure DScriptPlayerExecuteStateByHandle(plhandle: Integer; const state: AnsiString); stdcall; // @addr $6944A0
function DScriptGetPlayerControlMode(const playername: AnsiString): AnsiString; stdcall; // @addr $6944FC @ida "void __stdcall $name(char **a_Result, char * a_playername);"
procedure DScriptSetPlayerControlMode(const playername: AnsiString; const controlmode: AnsiString); stdcall; // @addr $69454C
function DScriptGetPlayerControlModeByHandle(plhandle: Integer): AnsiString; stdcall; // @addr $694590 @ida "void __stdcall $name(char **a_Result, int a_plhandle);"
procedure DScriptSetPlayerControlModeByHandle(plhandle: Integer; const controlmode: AnsiString); stdcall; // @addr $6945C8
function DScriptGetPlayerControlModeIntByHandle(plhandle: Integer): Integer; stdcall; // @addr $6945F8
procedure DScriptSetPlayerControlModeIntByHandle(plhandle: Integer; controlmode: Integer); stdcall; // @addr $694618
procedure DScriptPlayerGameObjectsSwitchToState(const playername: AnsiString; const statename: AnsiString); stdcall; // @addr $694638
procedure DScriptPlayerGameObjectByBaseNameSwitchToState(const playername: AnsiString; const basename: AnsiString; const statename: AnsiString); stdcall; // @addr $694698
function DScriptGetPlayerCountOfGameObjects(const playername: AnsiString): Integer; stdcall; // @addr $694758
function DScriptCreatePlayerGameObject(const playername: AnsiString; const racename: AnsiString; const basename: AnsiString; positionx: Single; positiony: Single; positionz: Single): AnsiString; stdcall; // @addr $694790 @ida "void __stdcall $name(char **a_Result, char * a_playername, char * a_racename, char * a_basename, float a_positionx, float a_positiony, float a_positionz);"
function DScriptGetPlayerNameByIndex(playerindex: Integer): AnsiString; stdcall; // @addr $694814 @ida "void __stdcall $name(char **a_Result, int a_playerindex);"
procedure DScriptSetPlayerNameByIndex(playerindex: Integer; const newplayername: AnsiString); stdcall; // @addr $694860
function DScriptGetPlayerHandleByIndex(playerindex: Integer): Integer; stdcall; // @addr $6948A0
function DScriptGetPlayerControlModeByIndex(playerindex: Integer): AnsiString; stdcall; // @addr $6948D4 @ida "void __stdcall $name(char **a_Result, int a_playerindex);"
function DScriptGetCountOfPlayers: Integer; stdcall; // @addr $694920
function DScriptGetPlayerNameByControlMode(const controlmode: AnsiString): AnsiString; stdcall; // @addr $694944 @ida "void __stdcall $name(char **a_Result, char * a_controlmode);"
function DScriptGetPlayerNameInterfaceIO: AnsiString; stdcall; // @addr $6949C4 @ida "void __stdcall $name(char **a_Result);"
function DScriptGetPlayerHandleInterfaceIO: Integer; stdcall; // @addr $694A08
function DScriptGetPlayerIndexInterfaceIO: Integer; stdcall; // @addr $694A2C
procedure DScriptSetPlayerHandleInterfaceIO(const plhandle: Integer); stdcall; // @addr $694A58
function DScriptCreatePlayer(const playername, racename, controlmode: AnsiString): Integer; stdcall; // @addr $694A88
function DScriptCreatePlayerFirst(const playername, racename, controlmode: AnsiString): Integer; stdcall; // @addr $694AE0
function DScriptCreatePlayerInsert(const playername, racename, controlmode: AnsiString; const index: Integer): Integer; stdcall; // @addr $694B38
procedure DScriptExchangePlayerIndex(const index1, index2: Integer); stdcall; // @addr $694B98
function DScriptCreatePlayerGameObject2(const playername: AnsiString; const racename: AnsiString; const basename: AnsiString; const meshname: AnsiString; const materialname: AnsiString; positionx: Single; positiony: Single; positionz: Single): AnsiString; stdcall; // @addr $694BB8 @ida "void __stdcall $name(char **a_Result, char * a_playername, char * a_racename, char * a_basename, char * a_meshname, char * a_materialname, float a_positionx, float a_positiony, float a_positionz);"
procedure DScriptClearPlayers; stdcall; // @addr $694C50
function DScriptGetIsEnemyPlayers(const playername1: AnsiString; const playername2: AnsiString): Boolean; stdcall; // @addr $694C64
function DScriptGetIsFriendPlayers(const playername1: AnsiString; const playername2: AnsiString): Boolean; stdcall; // @addr $694CB8
function DScriptGetIsFriendPlayersByHandle(playerhandle1: Integer; playerhandle2: Integer): Boolean; stdcall; // @addr $694D0C
function DScriptGetIsEnemyPlayersByHandle(playerhandle1: Integer; playerhandle2: Integer): Boolean; stdcall; // @addr $694D54
function DScriptCreatePlayerGameObjectHandle(const playername: AnsiString; const racename: AnsiString; const basename: AnsiString; positionx: Single; positiony: Single; positionz: Single): Integer; stdcall; // @addr $694D9C
function DScriptCreatePlayerGameObjectHandleByHandle(const playerhandle: Integer; const racename: AnsiString; const basename: AnsiString; positionx: Single; positiony: Single; positionz: Single): Integer; stdcall; // @addr $694E10
function DScriptGetCurrentPlayerName: AnsiString; stdcall; // @addr $694E68 @ida "void __stdcall $name(char **a_Result);"
function DScriptGetPlayerCountOfEnemyPlayers(const playername: AnsiString): Integer; stdcall; // @addr $694EA0
function DScriptGetPlayerCountOfEnemyPlayersByHandle(playerhandle: Integer): Integer; stdcall; // @addr $694EC8
function DScriptGetEnemyPlayerNameByIndex(const playername: AnsiString; index: Integer): AnsiString; stdcall; // @addr $694EFC @ida "void __stdcall $name(char **a_Result, char * a_playername, int a_index);"
function DScriptGetEnemyPlayerHandleByIndex(playerhandle: Integer; index: Integer): Integer; stdcall; // @addr $694F50
function DScriptGetPlayerCountOfFriendPlayersByHandle(playerhandle: Integer): Integer; stdcall; // @addr $694FB4
function DScriptGetFriendPlayerHandleByIndex(playerhandle: Integer; index: Integer): Integer; stdcall; // @addr $694FD8
function DScriptGetPlayerHandleByName(const playername: AnsiString): Integer; stdcall; // @addr $69503C
procedure DScriptSetPlayerStretchBrushRowsCount(plhandle: Integer; count: Integer); stdcall; // @addr $695058
function DScriptGetPlayerStretchBrushRowsCount(plhandle: Integer): Integer; stdcall; // @addr $69507C
procedure DScriptSetPlayerStretchBrushRowPriority(plhandle: Integer; row: Integer; priority: Integer); stdcall; // @addr $6950A0
procedure DScriptAddPlayerStretchBrushGroupHandle(grhandle: Integer); stdcall; // @addr $6950C8
procedure DScriptSetPlayerStretchBrushGroupHandle(grhandle: Integer); stdcall; // @addr $69510C
procedure DScriptClearPlayerStretchBrushGroups(plhandle: Integer); stdcall; // @addr $695148
procedure DScriptApplyPlayerStretchBrush(plhandle: Integer); stdcall; // @addr $695168
procedure DScriptApplyGroupStretchBrush(grhandle: Integer); stdcall; // @addr $6951B4
procedure DScriptSetPlayerStretchBrushCompleted(plhandle: Integer; value: Boolean); stdcall; // @addr $6951D4
procedure DScriptPlayerStretchBrushRayTrace(plhandle: Integer); stdcall; // @addr $6951F8
function DScriptGetPlayerStretchBrushGroupHandleByIndex(plhandle: Integer; index: Integer): Integer; stdcall; // @addr $695228
function DScriptGetPlayerStretchBrushCompleted(plhandle: Integer): Boolean; stdcall; // @addr $695270
function DScriptGetPlayerStretchBrushGroupsCount(plhandle: Integer): Integer; stdcall; // @addr $695294
function DScriptGetPlayerStretchBrushGroupCols(grhandle: Integer): Integer; stdcall; // @addr $6952B8
function DScriptGetPlayerStretchBrushGroupRows(grhandle: Integer): Integer; stdcall; // @addr $6952E0
function DScriptGetPlayerStretchBrushGroupTargetAngle(grhandle: Integer): Single; stdcall; // @addr $695304
function DScriptGetPlayerStretchBrushGroupTargetPositionX(grhandle: Integer): Single; stdcall; // @addr $695334
function DScriptGetPlayerStretchBrushGroupTargetPositionY(grhandle: Integer): Single; stdcall; // @addr $695364
function DScriptGetPlayerStretchBrushGroupWallMode(grhandle: Integer): Boolean; stdcall; // @addr $69548C
procedure DScriptSetPlayerStretchBrushGroupCols(grhandle: Integer; cols: Integer); stdcall; // @addr $695394
procedure DScriptSetPlayerStretchBrushGroupTargetAngle(grhandle: Integer; angle: Single); stdcall; // @addr $6953B8
procedure DScriptSetPlayerStretchBrushGroupTargetPosition(grhandle: Integer; x: Single; z: Single); stdcall; // @addr $69541C
procedure DScriptSetPlayerStretchBrushGroupWallMode(grhandle: Integer; aval: Boolean); stdcall; // @addr $695468
procedure DScriptSetPlayerStretchBrushAdditiveMode(plhandle: Integer; aval: Boolean); stdcall; // @addr $6954B0
function DScriptGetPlayerStretchBrushAdditiveMode(plhandle: Integer): Boolean; stdcall; // @addr $6954D4
function DScriptProcessPlayerSLogicFrmClassicDefence(plhandle: Integer; posx: Single; posy: Single; usedirection: Boolean; dirx: Single; diry: Single): Boolean; stdcall; // @addr $6954F8
function DScriptProcessPlayerSLogicFrmClassicAttack(plhandle: Integer; posx: Single; posy: Single; usedirection: Boolean; dirx: Single; diry: Single): Boolean; stdcall; // @addr $6955F0
function DScriptProcessPlayerSLogicFrmDeepDefence(plhandle: Integer; posx: Single; posy: Single; usedirection: Boolean; dirx: Single; diry: Single): Boolean; stdcall; // @addr $6956E8
function DScriptProcessPlayerSLogicFrmDeepAttack(plhandle: Integer; posx: Single; posy: Single; usedirection: Boolean; dirx: Single; diry: Single): Boolean; stdcall; // @addr $6957E0
function DScriptProcessPlayerSLogicFrmRightFlankDefence(plhandle: Integer; posx: Single; posy: Single; usedirection: Boolean; dirx: Single; diry: Single): Boolean; stdcall; // @addr $6958D8
function DScriptProcessPlayerSLogicFrmRightFlankAttack(plhandle: Integer; posx: Single; posy: Single; usedirection: Boolean; dirx: Single; diry: Single): Boolean; stdcall; // @addr $6959D0
function DScriptProcessPlayerSLogicFrmLeftFlankDefence(plhandle: Integer; posx: Single; posy: Single; usedirection: Boolean; dirx: Single; diry: Single): Boolean; stdcall; // @addr $695AC8
function DScriptProcessPlayerSLogicFrmLeftFlankAttack(plhandle: Integer; posx: Single; posy: Single; usedirection: Boolean; dirx: Single; diry: Single): Boolean; stdcall; // @addr $695BC0
function DScriptProcessPlayerSLogicFrmLine(plhandle: Integer; posx: Single; posy: Single; usedirection: Boolean; dirx: Single; diry: Single): Boolean; stdcall; // @addr $695CB8
function DScriptProcessPlayerSLogicFrmPoint(plhandle: Integer; posx: Single; posy: Single; usedirection: Boolean; dirx: Single; diry: Single): Boolean; stdcall; // @addr $695DB0
function DScriptProcessPlayerSLogicFrmPointDot(plhandle: Integer; posx: Single; posy: Single): Boolean; stdcall; // @addr $695EA8
function DScriptProcessPlayerSLogicFrmAntiCover(plhandle: Integer): Boolean; stdcall; // @addr $695F38
function DScriptProcessPlayerStretchBrushLogicLines(plhandle: Integer; fromx: Single; fromy: Single; tox: Single; toy: Single): Boolean; stdcall; // @addr $695F74
procedure DScriptProcessPlayerSLogicFrmRotate(plhandle: Integer; posx: Single; posy: Single; dirx: Single; diry: Single; changepos: Boolean); stdcall; // @addr $69603C
procedure DScriptSetPlayersStretchBrushesMinDistance(mindistance: Single); stdcall; // @addr $6960C0
procedure DScriptPlayerCastCubes2d6ByHandle(playerhandle: Integer); stdcall; // @addr $6961CC
function DScriptGetPlayerFirstCubeByHandle(playerhandle: Integer): Integer; stdcall; // @addr $6961F8
function DScriptGetPlayerSecondCubeByHandle(playerhandle: Integer): Integer; stdcall; // @addr $696228
function DScriptGetPlayerCubeRandomValue(playerhandle: Integer): Single; stdcall; // @addr $696258
function DScriptGetPlayerGameObjectsCountByHandle(playerhandle: Integer): Integer; stdcall; // @addr $696294
function DScriptGetPlayerNameByHandle(plhandle: Integer): AnsiString; stdcall; // @addr $6962C8 @ida "void __stdcall $name(char **a_Result, int a_plhandle);"
function DScriptGetPlayerIndexByHandle(plhandle: Integer): Integer; stdcall; // @addr $6962FC
procedure DScriptPlayerCalcGroupsInArmiesByHandle(plhandle: Integer; enemyarmies: Boolean); stdcall; // @addr $696324
procedure DScriptPlayerCalcRectanglesInArmiesByHandle(plhandle: Integer; enemyarmies: Boolean); stdcall; // @addr $696354
procedure DScriptPlayerCalcRectangleInArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean); stdcall; // @addr $696388
procedure DScriptPlayerCalcRectanglesInArmiesExtByHandle(plhandle: Integer; enemyarmies: Boolean; usedirection: Boolean); stdcall; // @addr $6963C0
procedure DScriptPlayerCalcRectangleInArmyExtByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; usedirection: Boolean); stdcall; // @addr $6963F8
function DScriptGetPlayerArmyDistanceByHandle(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer): Single; stdcall; // @addr $696434
function DScriptGetPlayerArmyRelativeQuarterByHandle(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer; fov: Single): Integer; stdcall; // @addr $696488
function DScriptGetPlayerArmyRelativeQuarterToGroupByHandle(plhandle: Integer; armyindex: Integer; togrhandle: Integer; fov: Single; enemyarmy: Boolean): Integer; stdcall; // @addr $6964D8
function DScriptGetPlayerArmyIndexOfNameByHandle(plhandle: Integer; const name: AnsiString; enemyarmy: Boolean): Integer; stdcall; // @addr $696540
function DScriptGetPlayerArmyNameOfIndex(plhandle, armyindex: Integer; enemyarmy: Boolean): AnsiString; stdcall; // @addr $6965C0 @ida "void __stdcall $name(char **a_Result, int a_plhandle, int a_armyindex, unsigned char a_enemyarmy);"
function DScriptGetPlayerArmiesCountByHandle(plhandle: Integer; enemyarmies: Boolean): Integer; stdcall; // @addr $696624
function DScriptGetPlayerGroupsCountInArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean): Integer; stdcall; // @addr $696658
function DScriptGetPlayerGRHandleInArmyByHandle(plhandle: Integer; armyindex: Integer; groupindex: Integer; enemyarmy: Boolean): Integer; stdcall; // @addr $696690
procedure DScriptPlayerRemoveGroupFromArmyByHandle(plhandle: Integer; armyindex: Integer; groupindex: Integer; enemyarmy: Boolean); stdcall; // @addr $6966E4
procedure DScriptGetPlayerArmyDirectionToArmyByHandle(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer; var dirx: Single; var diry: Single; var angle: Single); stdcall; // @addr $69673C
procedure DScriptGetPlayerArmyDirectionToGroupByHandle(plhandle: Integer; armyindex: Integer; togrhandle: Integer; enemyarmy: Boolean; var dirx: Single; var diry: Single; var angle: Single); stdcall; // @addr $696868
procedure DScriptGetPlayerArmyPositionByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; var posx: Single; var posy: Single); stdcall; // @addr $6969D0
function DScriptGetPlayerArmyWidthByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean): Single; stdcall; // @addr $696A3C
function DScriptGetPlayerArmyHeightByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean): Single; stdcall; // @addr $696AAC
procedure DScriptGetPlayerArmyDirectionByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; var dirx: Single; var diry: Single); stdcall; // @addr $696B1C
function DScriptGetPlayerArmyValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const name: AnsiString): AnsiString; stdcall; // @addr $696B70 @ida "void __stdcall $name(char **a_Result, int a_plhandle, int a_armyindex, unsigned char a_enemyarmy, char * a_name);"
procedure DScriptSetPlayerArmyValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const name: AnsiString; const value: AnsiString); stdcall; // @addr $696C0C
function DScriptGetPlayerArmyIntValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const name: AnsiString): Integer; stdcall; // @addr $696CB0
procedure DScriptSetPlayerArmyIntValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const name: AnsiString; value: Integer); stdcall; // @addr $696D5C
function DScriptGetPlayerArmyFloatValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const name: AnsiString): Single; stdcall; // @addr $696E00
procedure DScriptSetPlayerArmyFloatValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const name: AnsiString; value: Single); stdcall; // @addr $696EB8
procedure DScriptSetPlayerArmyValueIndByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer; const value: AnsiString); stdcall; // @addr $696F6C
function DScriptGetPlayerArmyValueIndByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer): AnsiString; stdcall; // @addr $697000 @ida "void __stdcall $name(char **a_Result, int a_plhandle, int a_armyindex, unsigned char a_enemyarmy, int a_index);"
function DScriptGetPlayerArmyIntValueIndByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer): Integer; stdcall; // @addr $697064
procedure DScriptSetPlayerArmyIntValueIndByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer; value: Integer); stdcall; // @addr $6970FC
function DScriptGetPlayerArmyFloatValueIndByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer): Single; stdcall; // @addr $697194
procedure DScriptSetPlayerArmyFloatValueIndByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer; value: Single); stdcall; // @addr $697240
function DScriptGetPlayerArmyDirectPathToArmy(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer): Boolean; stdcall; // @addr $6972E8
function DScriptGetPlayerCurrentPlHandle: Integer; stdcall; // @addr $697330
function DScriptGetPlayersInitialArmyDist: Single; stdcall; // @addr $69734C
procedure DScriptSetPlayersInitialArmyDist(value: Single); stdcall; // @addr $697370
function DScriptGetPlayersDistKoef: Single; stdcall; // @addr $697390
procedure DScriptSetPlayersDistKoef(value: Single); stdcall; // @addr $6973B4
function DScriptGetPlayerGrHandle(const playername: AnsiString; const groupname: AnsiString): Integer; stdcall; // @addr $6973D4
function DScriptGetPlayerGrHandleByHandle(const playerhandle: Integer; const groupname: AnsiString): Integer; stdcall; // @addr $6973F8
procedure DScriptPlayerSaveCurrentArmiesRectanglesByHandle(plhandle: Integer; enemyarmies: Boolean); stdcall; // @addr $697428
function DScriptGetPlayerArmiesCalcNeededByHandle(plhandle: Integer; enemyarmies: Boolean): Boolean; stdcall; // @addr $697458
function DScriptGetPlayerArmyFrontCenterDistToArmyByHandle(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer): Single; stdcall; // @addr $69748C
procedure DScriptGetPlayerArmyFrontCenterByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; var posx: Single; var posz: Single); stdcall; // @addr $6974E0
procedure DScriptGetPlayerArmyFrontCenterDirToArmyByHandle(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer; var dirx: Single; var diry: Single; var angle: Single); stdcall; // @addr $69753C
procedure DScriptPlayerRemoveArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean); stdcall; // @addr $697660
function DScriptPlayerAddArmyByHandle(plhandle: Integer; enemyarmy: Boolean): Integer; stdcall; // @addr $6976A8
function DScriptPlayerAddGroupToArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; grouphandle: Integer): Integer; stdcall; // @addr $6976F8
procedure DScriptPlayerArmySetNameByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; name: AnsiString); stdcall; // @addr $697788
procedure DScriptGetPlayerArmyDistAndDirToArmyByHandle(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer; var dist: Single; var dirx: Single; var diry: Single); stdcall; // @addr $697808
function DScriptGetPlayerArmyDistToEnemyArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer): Single; stdcall; // @addr $69787C
function DScriptGetPlayerArmyRelativeQuarterToEnemyArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer; fov: Single): Integer; stdcall; // @addr $6978E0
procedure DScriptGetPlayerArmyDirectionToEnemyArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer; var dirx: Single; var diry: Single; var angle: Single); stdcall; // @addr $697914
function DScriptGetPlayerArmyDirectPathToEnemyArmy(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer): Boolean; stdcall; // @addr $697A14
function DScriptGetPlayerArmyFrontCenterDistToEnemyArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer): Single; stdcall; // @addr $697A40
procedure DScriptGetPlayerArmyFrontCenterDirToEnemyArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer; var dirx: Single; var diry: Single; var angle: Single); stdcall; // @addr $697A78
procedure DScriptGetPlayerArmyDistAndDirToEnemyArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer; var dist: Single; var dirx: Single; var diry: Single); stdcall; // @addr $697B6C
procedure DScriptSetPlayerArmyStretchPosByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; posx: Single; posz: Single); stdcall; // @addr $697BC8
procedure DScriptGetPlayerArmyStretchPosByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; var posx: Single; var posz: Single); stdcall; // @addr $697C34
procedure DScriptGetPlayerArmyStretchPosDistAndDirToArmy(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer; dist: Single; dirx: Single; diry: Single); stdcall; // @addr $697CA0
procedure DScriptGetPlayerArmyStretchPosDistAndDirToEnemyArmy(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer; var dist: Single; var dirx: Single; var diry: Single); stdcall; // @addr $697CF4
function DScriptPlayerArmyCheckLineToEnemyArmy(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer): Boolean; stdcall; // @addr $697D6C
function DScriptPlayerArmyCheckLineToPoint(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; x, y: Single): Boolean; stdcall; // @addr $697E0C
function DScriptPlayerArmyCheckLinePointToPoint(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; x1, y1, x2, y2: Single): Boolean; stdcall; // @addr $697E88
function DScriptPlayerArmyTestLineToEnemyArmy(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer; var resx, resy: Single): Boolean; stdcall; // @addr $697F0C
function DScriptPlayerArmyTestLineToPoint(plhandle: Integer; armyindex: Integer; x, y: Single; var resx, resy: Single): Boolean; stdcall; // @addr $697FC4
function DScriptPlayerArmyGroupSideLeftRight(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; groupindex: Integer): Integer; stdcall; // @addr $698060
function DScriptGetPlayersLogicPointMaxDistance: Single; stdcall; // @addr $697D50
procedure DScriptSetPlayersLogicPointMaxDistance(amaxdistance: Single); stdcall; // @addr $698134
function DScriptGetPlayersLogicPointMaxAngle: Single; stdcall; // @addr $698150
procedure DScriptSetPlayersLogicPointMaxAngle(amaxangle: Single); stdcall; // @addr $69816C
procedure DScriptDeletePlayerByHandle(plhandle: Integer); stdcall; // @addr $698188
procedure DScriptAddPlayerEnemyPlayerByHandle(plhandle, enemyplhandle: Integer); stdcall; // @addr $6981D0
procedure DScriptAddPlayerFriendPlayerByHandle(plhandle, friendplhandle: Integer); stdcall; // @addr $698208
procedure DScriptDeletePlayerEnemyPlayerByHandle(plhandle, enemyplhandle: Integer); stdcall; // @addr $698240
procedure DScriptDeletePlayerFriendPlayerByHandle(plhandle, friendplhandle: Integer); stdcall; // @addr $698278
procedure DScriptClearEnemyPlayersByHandle(plhandle: Integer); stdcall; // @addr $6982B0
procedure DScriptClearFriendPlayersByHandle(plhandle: Integer); stdcall; // @addr $6982D0
function DScriptGetPlayerRaceNameByHandle(plhandle: Integer): AnsiString; stdcall; // @addr $6982F0 @ida "void __stdcall $name(char **a_Result, int a_plhandle);"
function DScriptGetPlayerRaceTagByHandle(plhandle: Integer): Integer; stdcall; // @addr $698328
function DScriptGetPlayerRaceIndexByHandle(plhnd: Integer): Integer; stdcall; // @addr $69834C
procedure DScriptSetPlayerRaceNameByHandle(const plhnd: Integer; const racename: AnsiString); stdcall; // @addr $698370
procedure DScriptSetPlayerRaceTagByHandle(const plhnd, racetag: Integer); stdcall; // @addr $6983B4
procedure DScriptSetPlayerRaceIndexByHandle(const plhnd, raceindex: Integer); stdcall; // @addr $6983F8
function DScriptGetPlayersGlobalStateMachineEnabled(plhandle: Integer): Boolean; stdcall; // @addr $698460
procedure DScriptSetPlayersGlobalStateMachineEnabled(plhandle: Integer; enabled: Boolean); stdcall; // @addr $698480
procedure DScriptSetPlayerStretchBrushRestrictMode(plhandle: Integer; value: Boolean); stdcall; // @addr $6984A0
function DScriptGetPlayerStretchBrushRestrictMode(plhandle: Integer): Boolean; stdcall; // @addr $6984C4
procedure DScriptSetPlayerStretchBrushRestrictLTPoint(plhandle: Integer; ltpointx, ltpointy: Single); stdcall; // @addr $6984E8
procedure DScriptSetPlayerStretchBrushRestrictRBPoint(plhandle: Integer; rbpointx, rbpointy: Single); stdcall; // @addr $698530
procedure DScriptGetPlayerStretchBrushRestrictLTPoint(plhandle: Integer; var ltpointx: Single; var ltpointy: Single); stdcall; // @addr $698578
procedure DScriptGetPlayerStretchBrushRestrictRBPoint(plhandle: Integer; var rbpointx: Single; var rbpointy: Single); stdcall; // @addr $6985B4
function DScriptGetPlayerArmyDistanceToPointByHandle(plhandle: Integer; armyindex: Integer; px, pz: Single): Single; stdcall; // @addr $6985F0
function DScriptGetPlayerEnemyArmyDistanceToPointByHandle(plhandle: Integer; armyindex: Integer; px, pz: Single): Single; stdcall; // @addr $69862C
procedure DScriptPlayerMoveToPlayerByHandle(plhandle, toplhandle: Integer); stdcall; // @addr $698668
function DScriptGetPlayerArmyValueIndExistedByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer): Boolean; stdcall; // @addr $698764
function DScriptGetPlayerArmyValueKeyExistedByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const key: AnsiString): Boolean; stdcall; // @addr $6987B8
procedure DScriptSetPlayersSLogicFrmPoint(mindistance, maxdistance, maxangle: Single); stdcall; // @addr $69880C
procedure DScriptGetPlayersSLogicFrmPoint(var mindistance: Single; var maxdistance: Single; var maxangle: Single); stdcall; // @addr $69884C
procedure DScriptSetPlayerStretchBrushUseOffset(plhandle: Integer; useoffset: Boolean; offsetx, offsety, offsetz: Single); stdcall; // @addr $698894
procedure DScriptGetPlayerStretchBrushUseOffset(plhandle: Integer; var useoffset: Boolean; var offsetx: Single; var offsety: Single; var offsetz: Single); stdcall; // @addr $6988C8
function DScriptGetSLogicFrmMaxWidth: Single; stdcall; // @addr $698908
procedure DScriptSetAllFormationLogicsMaxWidth(cmaxwidth: Single); stdcall; // @addr $698924
function DScriptGetSLogicTestLineDistance(vstartx, vstartz, vdirx, vdirz: Single): Single; stdcall; // @addr $6989C4
procedure DScriptGetCastlePlayerBounds(plhandle: Integer; var minx, maxx, miny, maxy: Single); stdcall; // @addr $698B8C
function DScriptGetCastlePlayerOuterBarbakanHandle(plhandle: Integer): Integer; stdcall; // @addr $698DE8
function DScriptGetPlayerStretchLogicLinesGO(plhandle: Integer): Integer; stdcall; // @addr $69929C
procedure DScriptSetPlayerStretchLogicLinesGO(plhandle: Integer; gohandle: Integer); stdcall; // @addr $6992C8
function DScriptGetPlayersStretchLogicLinesWallMode: Boolean; stdcall; // @addr $699304
procedure DScriptSetPlayersStretchLogicLinesWallMode(awallmode: Boolean); stdcall; // @addr $699328
function DScriptGetPlayersStretchTransferDist: Single; stdcall; // @addr $699350
procedure DScriptSetPlayersStretchTransferDist(adist: Single); stdcall; // @addr $69937C
function DScriptPlayerGetArmySegmentDistanceByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; x1, z1, x2, z2: Single): Single; stdcall; // @addr $6993A8
function DScriptSLogicFrmPointGetPath(const startx, starty, endx, endy: Single): Boolean; stdcall; // @addr $69943C
function DScriptSLogicGetTrackPointsCount: Integer; stdcall; // @addr $699538
procedure DScriptSLogicGetTrackPointByIndex(const ind: Integer; var posx, posy: Single); stdcall; // @addr $699560
function DScriptSLogicFrmRotateGetReactionRadius: Single; stdcall; // @addr $6995E8
procedure DScriptSLogicFrmRotateSetReactionRadius(aradius: Single); stdcall; // @addr $699618
function DScriptSLogicFrmRotateGetStretchRadius: Single; stdcall; // @addr $699640
procedure DScriptSLogicFrmRotateSetStretchRadius(aradius: Single); stdcall; // @addr $699670
function DScriptSLogicFrmRotateGetUseStretchRadius: Boolean; stdcall; // @addr $699698
procedure DScriptSLogicFrmRotateSetUseStretchRadius(avalue: Boolean); stdcall; // @addr $6996BC
function DScriptSLogicFrmRotateGetStretchResult: Integer; stdcall; // @addr $6996E4
procedure DScriptSLogicFrmRotateGetPosition(var posx: Single; var posy: Single; var posz: Single); stdcall; // @addr $699708
function DScriptSLogicFrmRotateGetAlignPosition: Boolean; stdcall; // @addr $699770
procedure DScriptSLogicFrmRotateSetAlignPosition(avalue: Boolean); stdcall; // @addr $699794
function DScriptSLogicFrmRotateGetAlignDefDirection: Boolean; stdcall; // @addr $6997BC
procedure DScriptSLogicFrmRotateSetAlignDefDirection(avalue: Boolean); stdcall; // @addr $6997E0
function DScriptSLogicFrmRotateGetBlockRadius: Single; stdcall; // @addr $699808
procedure DScriptSLogicFrmRotateSetBlockRadius(aradius: Single); stdcall; // @addr $699838
function DScriptSLogicFrmRotateGetSamplingDirRadius: Single; stdcall; // @addr $699860
procedure DScriptSLogicFrmRotateSetSamplingDirRadius(aradius: Single); stdcall; // @addr $699890
function DScriptSLogicFrmRotateGetDeltaAngle: Single; stdcall; // @addr $6998B8
procedure DScriptSLogicFrmRotateSetDeltaAngle(angle: Single); stdcall; // @addr $6998E8
procedure DScriptSLogicFrmRotateGetDirection(var dirx: Single; var diry: Single; var dirz: Single); stdcall; // @addr $699910
function DScriptSLogicFrmRotateGetFindFreePosition: Boolean; stdcall; // @addr $699978
procedure DScriptSLogicFrmRotateSetFindFreePosition(avalue: Boolean); stdcall; // @addr $69999C
function DScriptSLogicFrmRotateGetShift: Single; stdcall; // @addr $6999C4
procedure DScriptSLogicFrmRotateSetShift(avalue: Single); stdcall; // @addr $6999F4
function DScriptSLogicFrmRotateGetRowShift: Single; stdcall; // @addr $699A1C
procedure DScriptSLogicFrmRotateSetRowShift(avalue: Single); stdcall; // @addr $699A4C
function DScriptSLogicFrmRotateGetMaxWidth: Single; stdcall; // @addr $699A74
procedure DScriptSLogicFrmRotateSetMaxWidth(avalue: Single); stdcall; // @addr $699AA4
function DScriptSLogicFrmRotateGetMaxGroupsDist: Single; stdcall; // @addr $699ACC
procedure DScriptSLogicFrmRotateSetMaxGroupsDist(avalue: Single); stdcall; // @addr $699B00
function DScriptSLogicFrmRotateGetMaxGroupsAngle: Single; stdcall; // @addr $699B2C
procedure DScriptSLogicFrmRotateSetMaxGroupsAngle(avalue: Single); stdcall; // @addr $699B60
function DScriptSLogicFrmRotateGetUseReflect: Boolean; stdcall; // @addr $699B8C
procedure DScriptSLogicFrmRotateSetUseReflect(avalue: Boolean); stdcall; // @addr $699BB4
function DScriptSLogicFrmRotateGetStaticDir: Boolean; stdcall; // @addr $699BE0
procedure DScriptSLogicFrmRotateSetStaticDir(avalue: Boolean); stdcall; // @addr $699C08
function DScriptSLogicFrmRotateGetUsePointFormation: Boolean; stdcall; // @addr $699C34
procedure DScriptSLogicFrmRotateSetUsePointFormation(avalue: Boolean); stdcall; // @addr $699C58
function DScriptSLogicFrmRotateGetUseLinesFormation: Boolean; stdcall; // @addr $699C80
procedure DScriptSLogicFrmRotateSetUseLinesFormation(avalue: Boolean); stdcall; // @addr $699CA4
procedure DScriptClearPlayerGameObjectsByHandle(plhandle: Integer); stdcall; // @addr $699CCC
function DScriptGetPlayerCountOfGroupsByName(plname: AnsiString): Integer; stdcall; // @addr $699CEC
function DScriptGetPlayerCountOfGroupsByHandle(plhandle: Integer): Integer; stdcall; // @addr $699D60
procedure DScriptSetPlayerArmyTagByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; ctag: AnsiString); stdcall; // @addr $699D98
function DScriptGetPlayerArmyTagByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean): AnsiString; stdcall; // @addr $699E18 @ida "void __stdcall $name(char **a_Result, int a_plhandle, int a_armyindex, unsigned char a_enemyarmy);"
function DScriptGetPlayerArmyStackCountByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean): Integer; stdcall; // @addr $699E7C
procedure DScriptGetPlayerArmyStackKeyValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; stackindex: Integer; var key: AnsiString; var value: AnsiString); stdcall; // @addr $699ECC
procedure DScriptFastClearPlayers(const PathDataThreadClean: Boolean); stdcall; // @addr $699F90
function DScriptIsExistsGameObjectProperty(const racename: AnsiString; const basename: AnsiString): Boolean; stdcall; // @addr $699FB0
function DScriptGetPlayerProgressOnLanByHandle(plhnd: Integer): Boolean; stdcall; // @addr $699FF4
procedure DScriptSetPlayerProgressOnLanByHandle(plhnd: Integer; val: Boolean); stdcall; // @addr $69A014
function DScriptGetPlayerProgressOnEditByHandle(plhnd: Integer): Boolean; stdcall; // @addr $69A034
procedure DScriptSetPlayerProgressOnEditByHandle(plhnd: Integer; val: Boolean); stdcall; // @addr $69A054
function DScriptGetPlayerProgressOnceByHandle(plhnd: Integer): Boolean; stdcall; // @addr $69A074
procedure DScriptSetPlayerProgressOnceByHandle(plhnd: Integer; val: Boolean); stdcall; // @addr $69A094
function DScriptGetPlayerGlobalBeforeSaveStateName(plhnd: Integer): AnsiString; stdcall; // @addr $69A0B4 @ida "void __stdcall $name(char **a_Result, int a_plhnd);"
procedure DScriptSetPlayerGlobalBeforeSaveStateName(plhnd: Integer; state: AnsiString); stdcall; // @addr $69A0E8
function DScriptGetPlayerGlobalAfterLoadStateName(plhnd: Integer): AnsiString; stdcall; // @addr $69A144 @ida "void __stdcall $name(char **a_Result, int a_plhnd);"
procedure DScriptSetPlayerGlobalAfterLoadStateName(plhnd: Integer; state: AnsiString); stdcall; // @addr $69A178
function DScriptGetPlayerGroupsBeforeSaveStateName(plhnd: Integer): AnsiString; stdcall; // @addr $69A1D4 @ida "void __stdcall $name(char **a_Result, int a_plhnd);"
procedure DScriptSetPlayerGroupsBeforeSaveStateName(plhnd: Integer; state: AnsiString); stdcall; // @addr $69A208
function DScriptGetPlayerGroupsAfterLoadStateName(plhnd: Integer): AnsiString; stdcall; // @addr $69A264 @ida "void __stdcall $name(char **a_Result, int a_plhnd);"
procedure DScriptSetPlayerGroupsAfterLoadStateName(plhnd: Integer; state: AnsiString); stdcall; // @addr $69A298
function DScriptGetPlayerProgressSectionMax: Integer; stdcall; // @addr $69A2F4
procedure DScriptSetPlayerProgressSectionMax(val: Integer); stdcall; // @addr $69A2FC
function DScriptGetPlayerProgressSectionMaxByHandle(plhnd: Integer): Integer; stdcall; // @addr $69A348
procedure DScriptSetPlayerProgressSectionMaxByHandle(plhnd: Integer; val: Integer); stdcall; // @addr $69A370
function DScriptGetPlayerProgressSectionAutoClear(plhnd: Integer): Boolean; stdcall; // @addr $69A394
procedure DScriptSetPlayerProgressSectionAutoClear(plhnd: Integer; val: Boolean); stdcall; // @addr $69A3C4
function DScriptGetPlayerProgressSectionAutoClearInterval(plhnd: Integer): Integer; stdcall; // @addr $69A3E4
procedure DScriptSetPlayerProgressSectionAutoClearInterval(plhnd, val: Integer); stdcall; // @addr $69A408
function DScriptGetPlayerProgressSectionCount(plhnd: Integer): Integer; stdcall; // @addr $69A428
function DScriptGetPlayerProgressSectionIntervalByIndex(plhnd, psindex: Integer): Integer; stdcall; // @addr $69A44C
function DScriptGetPlayerProgressSectionCountGOByIndex(plhnd, psindex: Integer): Integer; stdcall; // @addr $69A48C
function DScriptGetPlayerProgressSectionIndexByInterval(plhnd, psinterval: Integer): Integer; stdcall; // @addr $69A4D0
function DScriptGetOrAddPlayerProgressSectionByInterval(plhnd, psinterval: Integer): Integer; stdcall; // @addr $69A4F8
procedure DScriptSetPlayerProgressSectionOnReachedFuncByIndex(plhnd, psindex: Integer; psfunc: AnsiString); stdcall; // @addr $69A520
function DScriptGetPlayerProgressSectionOnReachedFuncByIndex(plhnd, psindex: Integer): AnsiString; stdcall; // @addr $69A594 @ida "void __stdcall $name(char **a_Result, int a_plhnd, int a_psindex);"
function DScriptGetPlayerProgressSectionGOHandleByIndex(plhnd, psindex, goindex: Integer): Integer; stdcall; // @addr $69A5E4
function DScriptGetProgressPlayersThread: Boolean; stdcall; // @addr $69A62C
procedure DScriptSetProgressPlayersThread(const v: Boolean); stdcall; // @addr $69A63C
function DScriptGetProgressPlayersPriority: Integer; stdcall; // @addr $69A658
procedure DScriptSetProgressPlayersPriority(const v: Integer); stdcall; // @addr $69A66C
function DScriptGetProgressPlayersPerformance: Single; stdcall; // @addr $69A688
procedure DScriptSetProgressMaxDisabled(const v: Boolean); stdcall; // @addr $69A6A4
function DScriptGetProgressMaxDisabled: Boolean; stdcall; // @addr $69A6C0

implementation

uses Classes, XTypes, OSWVectorLists, OSWUtils, XCastleCollection, XWallConstructor, OSWScene, XCollisionMask, XPath, XMath, XGameObject, XRace, XObjectCollection, XMisc{$IFDEF OC3_WIN64_PLAYER_OPT}, OSWPersistentClasses, XStateMachine{$ENDIF}{$IFDEF CPUX86_64}{$IFDEF FPC}, XScriptHandleTable{$ENDIF}{$ENDIF};

{$IFDEF OC3_WIN64_HANDLE_MRU}
threadvar
  gLastPlayerPtr: Pointer;
  gLastPlayerHandle: Integer;
  gLastPlayerIndex: Integer;
  gLastGameObjPtr: Pointer;
  gLastGameObjHandle: Integer;
{$ENDIF}

function PlayerObjToScriptHandle(Obj: TObject): Integer; {$IFDEF FPC}inline;{$ENDIF}
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  if Obj = nil then
    Result := 0
  else
    Result := ScriptObjToHandle(Obj);
  {$ELSE}
  Result := Integer(PtrInt(Obj));
  {$ENDIF}{$ELSE}
  Result := PtrInt(Obj);
  {$ENDIF}
end;

{ Verified 1-slot thread-local MRU cache for TXPlayer -> Handle on Win64:
  validates against the O(1) generational slot table via ScriptHandleToPtr
  instead of hashing into FHashBuckets on repeated player queries. }
function PlayerObjToScriptHandleCached(Player: TXPlayer): Integer; {$IFDEF FPC}inline;{$ENDIF}
begin
  {$IFDEF OC3_WIN64_HANDLE_MRU}
  if Player = nil then
  begin
    Result := 0;
    Exit;
  end;
  if (Pointer(Player) = gLastPlayerPtr) and (gLastPlayerHandle > 0) and
     (ScriptHandleToPtr(gLastPlayerHandle) = Pointer(Player)) then
  begin
    Result := gLastPlayerHandle;
    Exit;
  end;
  Result := ScriptObjToHandle(Player);
  gLastPlayerPtr := Pointer(Player);
  gLastPlayerHandle := Result;
  {$ELSE}
  Result := PlayerObjToScriptHandle(Player);
  {$ENDIF}
end;

{ Verified 1-slot thread-local MRU cache for TXGameObject -> Handle on Win64. }
function GameObjToScriptHandleCached(Obj: TObject): Integer; {$IFDEF FPC}inline;{$ENDIF}
begin
  {$IFDEF OC3_WIN64_HANDLE_MRU}
  if Obj = nil then
  begin
    Result := 0;
    Exit;
  end;
  if (Pointer(Obj) = gLastGameObjPtr) and (gLastGameObjHandle > 0) and
     (ScriptHandleToPtr(gLastGameObjHandle) = Pointer(Obj)) then
  begin
    Result := gLastGameObjHandle;
    Exit;
  end;
  Result := ScriptObjToHandle(Obj);
  gLastGameObjPtr := Pointer(Obj);
  gLastGameObjHandle := Result;
  {$ELSE}
  Result := PlayerObjToScriptHandle(Obj);
  {$ENDIF}
end;

{ Verified 1-slot thread-local MRU cache for Handle -> TXPlayer on Win64:
  reuses the verified TXPlayer entry across consecutive player/progress/AI calls
  without cross-unit dispatch or SafeCheckObjectClass SEH overhead. }
function ResolvePlayerByHandleFast(plhandle: Integer): TXPlayer; {$IFDEF FPC}inline;{$ENDIF}
begin
  {$IFDEF OC3_WIN64_HANDLE_MRU}
  if plhandle <= 0 then
  begin
    Result := nil;
    Exit;
  end;
  if (plhandle = gLastPlayerHandle) and (gLastPlayerPtr <> nil) and
     (ScriptHandleToPtr(plhandle) = gLastPlayerPtr) then
  begin
    Result := TXPlayer(gLastPlayerPtr);
    Exit;
  end;
  Result := TXPlayer(ScriptHandleToObj(plhandle, TXPlayer));
  if Result <> nil then
  begin
    gLastPlayerPtr := Pointer(Result);
    gLastPlayerHandle := plhandle;
  end;
  {$ELSE}
  Result := DMScript.GetPlayerByHandle(plhandle);
  {$ENDIF}
end;

function GetPlayersFast: TXPlayers; {$IFDEF FPC}inline;{$ENDIF}
begin
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  if DMScript.FProject <> nil then
    Result := DMScript.FProject.FPlayers
  else
    Result := nil;
  {$ELSE}
  Result := DMScript.GetPlayers;
  {$ENDIF}
end;

function GetPlayerByIndexFast(Players: TXPlayers; Index: Integer): TXPlayer; {$IFDEF FPC}inline;{$ENDIF}
{$IFDEF OC3_WIN64_PLAYER_OPT}
var
  Items: TPersistentObjectList;
{$ENDIF}
begin
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  if Players <> nil then
  begin
    Items := Players.FItems;
    if (Index >= 0) and (Index < Items.Count) then
    begin
      Result := TXPlayer(Items.List^[Index]);
      Exit;
    end;
  end;
  Result := nil;
  {$ELSE}
  if Players <> nil then
    Result := Players.GetPlayer(Index)
  else
    Result := nil;
  {$ENDIF}
end;

function GetPlayerIndexFast(Player: TXPlayer): Integer; {$IFDEF FPC}inline;{$ENDIF}
{$IFDEF OC3_WIN64_PLAYER_OPT}
var
  Owner: TXPlayers;
  Items: TPersistentObjectList;
  ListPtr: PPointerObjectList;
  Idx, Cnt: Integer;
{$ENDIF}
begin
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Owner := Player.FOwner;
  if Owner <> nil then
  begin
    Items := Owner.FItems;
    Cnt := Items.Count;
    ListPtr := Items.List;
    {$IFDEF OC3_WIN64_HANDLE_MRU}
    Idx := gLastPlayerIndex;
    if (Idx >= 0) and (Idx < Cnt) and (ListPtr^[Idx] = Player) then
    begin
      Result := Idx;
      Exit;
    end;
    {$ENDIF}
    for Idx := 0 to Cnt - 1 do
      if ListPtr^[Idx] = Player then
      begin
        {$IFDEF OC3_WIN64_HANDLE_MRU}
        gLastPlayerIndex := Idx;
        {$ENDIF}
        Result := Idx;
        Exit;
      end;
  end;
  Result := -1;
  {$ELSE}
  Result := Player.GetPlayerIndex;
  {$ENDIF}
end;

function FindPlayerByNameFast(Players: TXPlayers; const PlayerName: AnsiString): TXPlayer; {$IFDEF FPC}inline;{$ENDIF}
{$IFDEF OC3_WIN64_PLAYER_OPT}
var
  Items: TPersistentObjectList;
  ListPtr: PPointerObjectList;
  I, Cnt: Integer;
  Candidate: TXPlayer;
{$ENDIF}
begin
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  if Players <> nil then
  begin
    Items := Players.FItems;
    Cnt := Items.Count;
    ListPtr := Items.List;
    for I := 0 to Cnt - 1 do
    begin
      Candidate := TXPlayer(ListPtr^[I]);
      if (Candidate <> nil) and SameText(Candidate.FCurrentPlayerName, PlayerName) then
      begin
        {$IFDEF OC3_WIN64_HANDLE_MRU}
        gLastPlayerIndex := I;
        {$ENDIF}
        Result := Candidate;
        Exit;
      end;
    end;
  end;
  Result := nil;
  {$ELSE}
  if Players <> nil then
    Result := Players.GetPlayerByName(PlayerName)
  else
    Result := nil;
  {$ENDIF}
end;

function GetCurrentTagPlayerFast: TXPlayer; {$IFDEF FPC}inline;{$ENDIF}
{$IFDEF OC3_WIN64_PLAYER_OPT}
var
  SM: TXStateMachine;
  Obj: TObject;
{$ENDIF}
begin
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  SM := DMScript.StateMachine;
  if SM <> nil then
    Obj := TObject(SM.FTagObjectByStateMachine)
  else
    Obj := nil;
  if Obj <> nil then
  begin
    if (PPointer(Obj)^ = Pointer(TXPlayer)) or (Obj is TXPlayer) then
      Result := TXPlayer(Obj)
    else
      Result := nil;
  end
  else
    Result := nil;
  {$ELSE}
  if DMScript.GetIsPlayerObject then
    Result := TXPlayer(DMScript.GetTagObject)
  else
    Result := nil;
  {$ENDIF}
end;

function GetProgressSectionFast(Player: TXPlayer; SectionIndex: Integer): TXProgressSection; {$IFDEF FPC}inline;{$ENDIF}
{$IFDEF OC3_WIN64_PLAYER_OPT}
var
  Sections: TPersistentObjectList;
{$ENDIF}
begin
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Sections := Player.FObjectPartition.FSections;
  if (SectionIndex >= 0) and (SectionIndex < Sections.Count) then
    Result := TXProgressSection(Sections.List^[SectionIndex])
  else
    Result := nil;
  {$ELSE}
  Result := Player.FObjectPartition.GetProgressSection(SectionIndex);
  {$ENDIF}
end;

{$IFDEF OC3_WIN64_PLAYER_OPT}
function ListContainsObjectFast(List: TPersistentObjectList; Obj: TObject): Boolean; {$IFDEF FPC}inline;{$ENDIF}
var
  ListPtr: PPointerObjectList;
  I, Cnt: Integer;
begin
  Cnt := List.Count;
  ListPtr := List.List;
  for I := 0 to Cnt - 1 do
    if ListPtr^[I] = Obj then
    begin
      Result := True;
      Exit;
    end;
  Result := False;
end;
{$ENDIF}

{$IFDEF CPUX86_64}
{$IFDEF FPC}
procedure UnregisterPlayerGameObjects(Player: TXPlayer);
var
  I: Integer;
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Objs: TPersistentObjectList;
  ListPtr: PPointerObjectList;
  {$ENDIF}
begin
  if Player = nil then Exit;
  {$IFDEF OC3_WIN64_HANDLE_MRU}
  gLastGameObjPtr := nil;
  gLastGameObjHandle := 0;
  {$ENDIF}
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Objs := Player.FObjectPartition.FObjects;
  ListPtr := Objs.List;
  for I := Objs.Count - 1 downto 0 do
    ScriptUnregisterObj(ListPtr^[I]);
  {$ELSE}
  for I := Player.CountOfGameObject - 1 downto 0 do
    ScriptUnregisterObj(Player.GetGameObject(I));
  {$ENDIF}
end;

procedure UnregisterPlayerAndObjects(Player: TXPlayer);
begin
  if Player = nil then Exit;
  {$IFDEF OC3_WIN64_HANDLE_MRU}
  if gLastPlayerPtr = Pointer(Player) then
  begin
    gLastPlayerPtr := nil;
    gLastPlayerHandle := 0;
    gLastPlayerIndex := -1;
  end;
  {$ENDIF}
  UnregisterPlayerGameObjects(Player);
  ScriptUnregisterObj(Player.FStateMachine);
  ScriptUnregisterObj(Player);
end;
{$ENDIF}
{$ENDIF}

{ @routine $68B7D8 RegisterUnit }
function RegisterUnit(ScriptUnit: TDSUnit): Boolean;
begin
  Result := False;
  ScriptUnit.CreateFunction(' function GetPlayerEnabled(const playername: String): Boolean', @DScriptGetPlayerEnabled);
  ScriptUnit.CreateFunction('procedure SetPlayerEnabled(const playername: String; enabled: Boolean)', @DScriptSetPlayerEnabled);
  ScriptUnit.CreateFunction(' function GetPlayerStatic(const playername: String): Boolean', @DScriptGetPlayerStatic);
  ScriptUnit.CreateFunction('procedure SetPlayerStatic(const playername: String; Static: Boolean)', @DScriptSetPlayerStatic);
  ScriptUnit.CreateFunction('procedure SetPlayerValueByHandle(plhandle: Integer; const key: String; const value: String)', @DScriptSetPlayerValueByHandle);
  ScriptUnit.CreateFunction(' function GetPlayerValueByHandle(plhandle: Integer; const key: String): String', @DScriptGetPlayerValueByHandle);
  ScriptUnit.CreateFunction('procedure SetPlayerIntValueByHandle(plhandle: Integer; const key: String; value: Integer)', @DScriptSetPlayerIntValueByHandle);
  ScriptUnit.CreateFunction(' function GetPlayerIntValueByHandle(plhandle: Integer; const key: String): Integer', @DScriptGetPlayerIntValueByHandle);
  ScriptUnit.CreateFunction('procedure SetPlayerFloatValueByHandle(plhandle: Integer; const key: String; value: Float)', @DScriptSetPlayerFloatValueByHandle);
  ScriptUnit.CreateFunction(' function GetPlayerFloatValueByHandle(plhandle: Integer; const key: String): Float', @DScriptGetPlayerFloatValueByHandle);
  ScriptUnit.CreateFunction(' function GetPlayerBoolValueByHandle(plhandle: Integer; const key: String): Boolean', @DScriptGetPlayerBoolValueByHandle);
  ScriptUnit.CreateFunction('procedure SetPlayerBoolValueByHandle(plhandle: Integer; const key: String; value: Boolean)', @DScriptSetPlayerBoolValueByHandle);
  ScriptUnit.CreateFunction('procedure SetPlayerValueIndByHandle(plhandle: Integer; index: Integer; const value: String)', @DScriptSetPlayerValueIndByHandle);
  ScriptUnit.CreateFunction(' function GetPlayerValueIndByHandle(plhandle: Integer; index: Integer): String', @DScriptGetPlayerValueIndByHandle);
  ScriptUnit.CreateFunction(' function GetPlayerIntValueIndByHandle(plhandle: Integer; index: Integer): Integer', @DScriptGetPlayerIntValueIndByHandle);
  ScriptUnit.CreateFunction('procedure SetPlayerIntValueIndByHandle(plhandle: Integer; index: Integer; value: Integer)', @DScriptSetPlayerIntValueIndByHandle);
  ScriptUnit.CreateFunction(' function GetPlayerFloatValueIndByHandle(plhandle: Integer; index: Integer): Float', @DScriptGetPlayerFloatValueIndByHandle);
  ScriptUnit.CreateFunction('procedure SetPlayerFloatValueIndByHandle(plhandle: Integer; index: Integer; value: Float)', @DScriptSetPlayerFloatValueIndByHandle);
  ScriptUnit.CreateFunction(' function GetPlayerBoolValueIndByHandle(plhandle: Integer; index: Integer): Boolean', @DScriptGetPlayerBoolValueIndByHandle);
  ScriptUnit.CreateFunction('procedure SetPlayerBoolValueIndByHandle(plhandle: Integer; index: Integer; value: Boolean)', @DScriptSetPlayerBoolValueIndByHandle);
  ScriptUnit.CreateFunction('procedure PlayerExecuteStateByHandle(plhandle: Integer; const state: String)', @DScriptPlayerExecuteStateByHandle);
  ScriptUnit.CreateFunction(' function GetPlayerControlMode(const playername: String): String', @DScriptGetPlayerControlMode);
  ScriptUnit.CreateFunction('procedure SetPlayerControlMode(const playername: String; const controlmode: String)', @DScriptSetPlayerControlMode);
  ScriptUnit.CreateFunction(' function GetPlayerControlModeByHandle(plhandle: Integer): String', @DScriptGetPlayerControlModeByHandle);
  ScriptUnit.CreateFunction('procedure SetPlayerControlModeByHandle(plhandle: Integer; const controlmode: String)', @DScriptSetPlayerControlModeByHandle);
  ScriptUnit.CreateFunction(' function GetPlayerControlModeIntByHandle(plhandle: Integer): Integer', @DScriptGetPlayerControlModeIntByHandle);
  ScriptUnit.CreateFunction('procedure SetPlayerControlModeIntByHandle(plhandle: Integer; controlmode: Integer)', @DScriptSetPlayerControlModeIntByHandle);
  ScriptUnit.CreateFunction('procedure PlayerGameObjectsSwitchToState(const playername: String; const statename: String)', @DScriptPlayerGameObjectsSwitchToState);
  ScriptUnit.CreateFunction('procedure PlayerGameObjectByBaseNameSwitchToState(const playername: String; const basename: String; const statename: String)', @DScriptPlayerGameObjectByBaseNameSwitchToState);
  ScriptUnit.CreateFunction(' function GetPlayerCountOfGameObjects(const playername: String): Integer', @DScriptGetPlayerCountOfGameObjects);
  ScriptUnit.CreateFunction(' function CreatePlayerGameObject(const playername: String; const racename: String; const basename: String; positionx: Float; positiony: Float; positionz: Float): String', @DScriptCreatePlayerGameObject);
  ScriptUnit.CreateFunction(' function GetPlayerNameByIndex(playerindex: Integer): String', @DScriptGetPlayerNameByIndex);
  ScriptUnit.CreateFunction('procedure SetPlayerNameByIndex(playerindex: Integer; const newplayername: String)', @DScriptSetPlayerNameByIndex);
  ScriptUnit.CreateFunction(' function GetPlayerHandleByIndex(playerindex: Integer): Integer', @DScriptGetPlayerHandleByIndex);
  ScriptUnit.CreateFunction(' function GetPlayerControlModeByIndex(playerindex: Integer): String', @DScriptGetPlayerControlModeByIndex);
  ScriptUnit.CreateFunction(' function GetCountOfPlayers(): Integer', @DScriptGetCountOfPlayers);
  ScriptUnit.CreateFunction(' function GetPlayerNameByControlMode(const controlmode: String): String', @DScriptGetPlayerNameByControlMode);
  ScriptUnit.CreateFunction(' function GetPlayerNameInterfaceIO(): String', @DScriptGetPlayerNameInterfaceIO);
  ScriptUnit.CreateFunction(' function GetPlayerHandleInterfaceIO(): Integer', @DScriptGetPlayerHandleInterfaceIO);
  ScriptUnit.CreateFunction(' function GetPlayerIndexInterfaceIO(): Integer', @DScriptGetPlayerIndexInterfaceIO);
  ScriptUnit.CreateFunction('procedure SetPlayerHandleInterfaceIO(const plhandle: Integer)', @DScriptSetPlayerHandleInterfaceIO);
  ScriptUnit.CreateFunction(' function CreatePlayer(const playername, racename, controlmode: String): Integer', @DScriptCreatePlayer);
  ScriptUnit.CreateFunction(' function CreatePlayerFirst(const playername, racename, controlmode: String): Integer', @DScriptCreatePlayerFirst);
  ScriptUnit.CreateFunction(' function CreatePlayerInsert(const playername, racename, controlmode: String; const index: Integer): Integer', @DScriptCreatePlayerInsert);
  ScriptUnit.CreateFunction('procedure ExchangePlayerIndex(const index1, index2: Integer)', @DScriptExchangePlayerIndex);
  ScriptUnit.CreateFunction(' function CreatePlayerGameObject2(const playername: String; const racename: String; const basename: String; const meshname: String; const materialname: String; positionx: Float; positiony: Float; positionz: Float): String', @DScriptCreatePlayerGameObject2);
  ScriptUnit.CreateFunction('procedure ClearPlayers()', @DScriptClearPlayers);
  ScriptUnit.CreateFunction(' function GetIsEnemyPlayers(const playername1: String; const playername2: String): Boolean', @DScriptGetIsEnemyPlayers);
  ScriptUnit.CreateFunction(' function GetIsFriendPlayers(const playername1: String; const playername2: String): Boolean', @DScriptGetIsFriendPlayers);
  ScriptUnit.CreateFunction(' function GetIsFriendPlayersByHandle(playerhandle1: Integer; playerhandle2: Integer): Boolean', @DScriptGetIsFriendPlayersByHandle);
  ScriptUnit.CreateFunction(' function GetIsEnemyPlayersByHandle(playerhandle1: Integer; playerhandle2: Integer): Boolean', @DScriptGetIsEnemyPlayersByHandle);
  ScriptUnit.CreateFunction(' function CreatePlayerGameObjectHandle(const playername: String; const racename: String; const basename: String; positionx: Float; positiony: Float; positionz: Float): Integer', @DScriptCreatePlayerGameObjectHandle);
  ScriptUnit.CreateFunction(' function CreatePlayerGameObjectHandleByHandle(const playerhandle: Integer; const racename: String; const basename: String; positionx: Float; positiony: Float; positionz: Float): Integer', @DScriptCreatePlayerGameObjectHandleByHandle);
  ScriptUnit.CreateFunction(' function GetCurrentPlayerName(): String', @DScriptGetCurrentPlayerName);
  ScriptUnit.CreateFunction(' function GetPlayerCountOfEnemyPlayers(const playername: String): Integer', @DScriptGetPlayerCountOfEnemyPlayers);
  ScriptUnit.CreateFunction(' function GetPlayerCountOfEnemyPlayersByHandle(playerhandle: Integer): Integer', @DScriptGetPlayerCountOfEnemyPlayersByHandle);
  ScriptUnit.CreateFunction(' function GetEnemyPlayerNameByIndex(const playername: String; index: Integer): String', @DScriptGetEnemyPlayerNameByIndex);
  ScriptUnit.CreateFunction(' function GetEnemyPlayerHandleByIndex(playerhandle: Integer; index: Integer): Integer', @DScriptGetEnemyPlayerHandleByIndex);
  ScriptUnit.CreateFunction(' function GetPlayerCountOfFriendPlayersByHandle(playerhandle: Integer): Integer', @DScriptGetPlayerCountOfFriendPlayersByHandle);
  ScriptUnit.CreateFunction(' function GetFriendPlayerHandleByIndex(playerhandle: Integer; index: Integer): Integer', @DScriptGetFriendPlayerHandleByIndex);
  ScriptUnit.CreateFunction(' function GetPlayerHandleByName(const playername: String): Integer', @DScriptGetPlayerHandleByName);
  ScriptUnit.CreateFunction('procedure SetPlayerStretchBrushRowsCount(plhandle: Integer; count: Integer)', @DScriptSetPlayerStretchBrushRowsCount);
  ScriptUnit.CreateFunction(' function GetPlayerStretchBrushRowsCount(plhandle: Integer): Integer', @DScriptGetPlayerStretchBrushRowsCount);
  ScriptUnit.CreateFunction('procedure SetPlayerStretchBrushRowPriority(plhandle: Integer; row: Integer; priority: Integer)', @DScriptSetPlayerStretchBrushRowPriority);
  ScriptUnit.CreateFunction('procedure AddPlayerStretchBrushGroupHandle(grhandle: Integer)', @DScriptAddPlayerStretchBrushGroupHandle);
  ScriptUnit.CreateFunction('procedure SetPlayerStretchBrushGroupHandle(grhandle: Integer)', @DScriptSetPlayerStretchBrushGroupHandle);
  ScriptUnit.CreateFunction('procedure ClearPlayerStretchBrushGroups(plhandle: Integer)', @DScriptClearPlayerStretchBrushGroups);
  ScriptUnit.CreateFunction('procedure ApplyPlayerStretchBrush(plhandle: Integer)', @DScriptApplyPlayerStretchBrush);
  ScriptUnit.CreateFunction('procedure ApplyGroupStretchBrush(grhandle: Integer)', @DScriptApplyGroupStretchBrush);
  ScriptUnit.CreateFunction('procedure SetPlayerStretchBrushCompleted(plhandle: Integer; value: Boolean)', @DScriptSetPlayerStretchBrushCompleted);
  ScriptUnit.CreateFunction('procedure PlayerStretchBrushRayTrace(plhandle: Integer)', @DScriptPlayerStretchBrushRayTrace);
  ScriptUnit.CreateFunction(' function GetPlayerStretchBrushGroupHandleByIndex(plhandle: Integer; index: Integer): Integer', @DScriptGetPlayerStretchBrushGroupHandleByIndex);
  ScriptUnit.CreateFunction(' function GetPlayerStretchBrushCompleted(plhandle: Integer): Boolean', @DScriptGetPlayerStretchBrushCompleted);
  ScriptUnit.CreateFunction(' function GetPlayerStretchBrushGroupsCount(plhandle: Integer): Integer', @DScriptGetPlayerStretchBrushGroupsCount);
  ScriptUnit.CreateFunction(' function GetPlayerStretchBrushGroupCols(grhandle: Integer): Integer', @DScriptGetPlayerStretchBrushGroupCols);
  ScriptUnit.CreateFunction(' function GetPlayerStretchBrushGroupRows(grhandle: Integer): Integer', @DScriptGetPlayerStretchBrushGroupRows);
  ScriptUnit.CreateFunction(' function GetPlayerStretchBrushGroupTargetAngle(grhandle: Integer): Float', @DScriptGetPlayerStretchBrushGroupTargetAngle);
  ScriptUnit.CreateFunction(' function GetPlayerStretchBrushGroupTargetPositionX(grhandle: Integer): Float', @DScriptGetPlayerStretchBrushGroupTargetPositionX);
  ScriptUnit.CreateFunction(' function GetPlayerStretchBrushGroupTargetPositionY(grhandle: Integer): Float', @DScriptGetPlayerStretchBrushGroupTargetPositionY);
  ScriptUnit.CreateFunction(' function GetPlayerStretchBrushGroupWallMode(grhandle: Integer): Boolean', @DScriptGetPlayerStretchBrushGroupWallMode);
  ScriptUnit.CreateFunction('procedure SetPlayerStretchBrushGroupCols(grhandle: Integer; cols: Integer)', @DScriptSetPlayerStretchBrushGroupCols);
  ScriptUnit.CreateFunction('procedure SetPlayerStretchBrushGroupTargetAngle(grhandle: Integer; angle: Float)', @DScriptSetPlayerStretchBrushGroupTargetAngle);
  ScriptUnit.CreateFunction('procedure SetPlayerStretchBrushGroupTargetPosition(grhandle: Integer; x: Float; z: Float)', @DScriptSetPlayerStretchBrushGroupTargetPosition);
  ScriptUnit.CreateFunction('procedure SetPlayerStretchBrushGroupWallMode(grhandle: Integer; aval: Boolean)', @DScriptSetPlayerStretchBrushGroupWallMode);
  ScriptUnit.CreateFunction('procedure SetPlayerStretchBrushAdditiveMode(plhandle: Integer; aval: Boolean)', @DScriptSetPlayerStretchBrushAdditiveMode);
  ScriptUnit.CreateFunction(' function GetPlayerStretchBrushAdditiveMode(plhandle: Integer): Boolean', @DScriptGetPlayerStretchBrushAdditiveMode);
  ScriptUnit.CreateFunction(' function ProcessPlayerSLogicFrmClassicDefence(plhandle: Integer; posx: Float; posy: Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean', @DScriptProcessPlayerSLogicFrmClassicDefence);
  ScriptUnit.CreateFunction(' function ProcessPlayerSLogicFrmClassicAttack(plhandle: Integer; posx: Float; posy: Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean', @DScriptProcessPlayerSLogicFrmClassicAttack);
  ScriptUnit.CreateFunction(' function ProcessPlayerSLogicFrmDeepDefence(plhandle: Integer; posx: Float; posy: Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean', @DScriptProcessPlayerSLogicFrmDeepDefence);
  ScriptUnit.CreateFunction(' function ProcessPlayerSLogicFrmDeepAttack(plhandle: Integer; posx: Float; posy: Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean', @DScriptProcessPlayerSLogicFrmDeepAttack);
  ScriptUnit.CreateFunction(' function ProcessPlayerSLogicFrmRightFlankDefence(plhandle: Integer; posx: Float; posy: Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean', @DScriptProcessPlayerSLogicFrmRightFlankDefence);
  ScriptUnit.CreateFunction(' function ProcessPlayerSLogicFrmRightFlankAttack(plhandle: Integer; posx: Float; posy: Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean', @DScriptProcessPlayerSLogicFrmRightFlankAttack);
  ScriptUnit.CreateFunction(' function ProcessPlayerSLogicFrmLeftFlankDefence(plhandle: Integer; posx: Float; posy: Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean', @DScriptProcessPlayerSLogicFrmLeftFlankDefence);
  ScriptUnit.CreateFunction(' function ProcessPlayerSLogicFrmLeftFlankAttack(plhandle: Integer; posx: Float; posy: Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean', @DScriptProcessPlayerSLogicFrmLeftFlankAttack);
  ScriptUnit.CreateFunction(' function ProcessPlayerSLogicFrmLine(plhandle: Integer; posx: Float; posy: Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean', @DScriptProcessPlayerSLogicFrmLine);
  ScriptUnit.CreateFunction(' function ProcessPlayerSLogicFrmPoint(plhandle: Integer; posx: Float; posy: Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean', @DScriptProcessPlayerSLogicFrmPoint);
  ScriptUnit.CreateFunction(' function ProcessPlayerSLogicFrmPointDot(plhandle: Integer; posx: Float; posy: Float): Boolean', @DScriptProcessPlayerSLogicFrmPointDot);
  ScriptUnit.CreateFunction(' function ProcessPlayerSLogicFrmAntiCover(plhandle: Integer): Boolean', @DScriptProcessPlayerSLogicFrmAntiCover);
  ScriptUnit.CreateFunction(' function ProcessPlayerStretchBrushLogicLines(plhandle: Integer; fromx: Float; fromy: Float; tox: Float; toy: Float): Boolean', @DScriptProcessPlayerStretchBrushLogicLines);
  ScriptUnit.CreateFunction('procedure ProcessPlayerSLogicFrmRotate(plhandle: Integer; posx: Float; posy: Float; dirx: Float; diry: Float; changepos: Boolean)', @DScriptProcessPlayerSLogicFrmRotate);
  ScriptUnit.CreateFunction('procedure SetPlayersStretchBrushesMinDistance(mindistance: Float)', @DScriptSetPlayersStretchBrushesMinDistance);
  ScriptUnit.CreateFunction('procedure PlayerCastCubes2d6ByHandle(playerhandle: Integer)', @DScriptPlayerCastCubes2d6ByHandle);
  ScriptUnit.CreateFunction(' function GetPlayerFirstCubeByHandle(playerhandle: Integer): Integer', @DScriptGetPlayerFirstCubeByHandle);
  ScriptUnit.CreateFunction(' function GetPlayerSecondCubeByHandle(playerhandle: Integer): Integer', @DScriptGetPlayerSecondCubeByHandle);
  ScriptUnit.CreateFunction(' function GetPlayerCubeRandomValue(playerhandle: Integer): Float', @DScriptGetPlayerCubeRandomValue);
  ScriptUnit.CreateFunction(' function GetPlayerGameObjectsCountByHandle(playerhandle: Integer): Integer', @DScriptGetPlayerGameObjectsCountByHandle);
  ScriptUnit.CreateFunction(' function GetPlayerNameByHandle(plhandle: Integer): String', @DScriptGetPlayerNameByHandle);
  ScriptUnit.CreateFunction(' function GetPlayerIndexByHandle(plhandle: Integer): Integer', @DScriptGetPlayerIndexByHandle);
  ScriptUnit.CreateFunction('procedure PlayerCalcGroupsInArmiesByHandle(plhandle: Integer; enemyarmies: Boolean)', @DScriptPlayerCalcGroupsInArmiesByHandle);
  ScriptUnit.CreateFunction('procedure PlayerCalcRectanglesInArmiesByHandle(plhandle: Integer; enemyarmies: Boolean)', @DScriptPlayerCalcRectanglesInArmiesByHandle);
  ScriptUnit.CreateFunction('procedure PlayerCalcRectangleInArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean)', @DScriptPlayerCalcRectangleInArmyByHandle);
  ScriptUnit.CreateFunction('procedure PlayerCalcRectanglesInArmiesExtByHandle(plhandle: Integer; enemyarmies: Boolean; usedirection: Boolean)', @DScriptPlayerCalcRectanglesInArmiesExtByHandle);
  ScriptUnit.CreateFunction('procedure PlayerCalcRectangleInArmyExtByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; usedirection: Boolean)', @DScriptPlayerCalcRectangleInArmyExtByHandle);
  ScriptUnit.CreateFunction(' function GetPlayerArmyDistanceByHandle(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer): Float', @DScriptGetPlayerArmyDistanceByHandle);
  ScriptUnit.CreateFunction(' function GetPlayerArmyRelativeQuarterByHandle(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer; fov: Float): Integer', @DScriptGetPlayerArmyRelativeQuarterByHandle);
  ScriptUnit.CreateFunction(' function GetPlayerArmyRelativeQuarterToGroupByHandle(plhandle: Integer; armyindex: Integer; togrhandle: Integer; fov: Float; enemyarmy: Boolean): Integer', @DScriptGetPlayerArmyRelativeQuarterToGroupByHandle);
  ScriptUnit.CreateFunction(' function GetPlayerArmyIndexOfNameByHandle(plhandle: Integer; const name: String; enemyarmy: Boolean): Integer', @DScriptGetPlayerArmyIndexOfNameByHandle);
  ScriptUnit.CreateFunction(' function GetPlayerArmyNameOfIndex(plhandle, armyindex: Integer; enemyarmy: Boolean): String', @DScriptGetPlayerArmyNameOfIndex);
  ScriptUnit.CreateFunction(' function GetPlayerArmiesCountByHandle(plhandle: Integer; enemyarmies: Boolean): Integer', @DScriptGetPlayerArmiesCountByHandle);
  ScriptUnit.CreateFunction(' function GetPlayerGroupsCountInArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean): Integer', @DScriptGetPlayerGroupsCountInArmyByHandle);
  ScriptUnit.CreateFunction(' function GetPlayerGRHandleInArmyByHandle(plhandle: Integer; armyindex: Integer; groupindex: Integer; enemyarmy: Boolean): Integer', @DScriptGetPlayerGRHandleInArmyByHandle);
  ScriptUnit.CreateFunction('procedure PlayerRemoveGroupFromArmyByHandle(plhandle: Integer; armyindex: Integer; groupindex: Integer; enemyarmy: Boolean)', @DScriptPlayerRemoveGroupFromArmyByHandle);
  ScriptUnit.CreateFunction('procedure GetPlayerArmyDirectionToArmyByHandle(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer; var dirx: Float; var diry: Float; var angle: Float)', @DScriptGetPlayerArmyDirectionToArmyByHandle);
  ScriptUnit.CreateFunction('procedure GetPlayerArmyDirectionToGroupByHandle(plhandle: Integer; armyindex: Integer; togrhandle: Integer; enemyarmy: Boolean; var dirx: Float; var diry: Float; var angle: Float)', @DScriptGetPlayerArmyDirectionToGroupByHandle);
  ScriptUnit.CreateFunction('procedure GetPlayerArmyPositionByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; var posx: Float; var posy: Float)', @DScriptGetPlayerArmyPositionByHandle);
  ScriptUnit.CreateFunction(' function GetPlayerArmyWidthByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean): Float', @DScriptGetPlayerArmyWidthByHandle);
  ScriptUnit.CreateFunction(' function GetPlayerArmyHeightByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean): Float', @DScriptGetPlayerArmyHeightByHandle);
  ScriptUnit.CreateFunction('procedure GetPlayerArmyDirectionByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; var dirx: Float; var diry: Float)', @DScriptGetPlayerArmyDirectionByHandle);
  ScriptUnit.CreateFunction(' function GetPlayerArmyValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const name: String): String', @DScriptGetPlayerArmyValueByHandle);
  ScriptUnit.CreateFunction('procedure SetPlayerArmyValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const name: String; const value: String)', @DScriptSetPlayerArmyValueByHandle);
  ScriptUnit.CreateFunction(' function GetPlayerArmyIntValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const name: String): Integer', @DScriptGetPlayerArmyIntValueByHandle);
  ScriptUnit.CreateFunction('procedure SetPlayerArmyIntValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const name: String; value: Integer)', @DScriptSetPlayerArmyIntValueByHandle);
  ScriptUnit.CreateFunction(' function GetPlayerArmyFloatValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const name: String): Float', @DScriptGetPlayerArmyFloatValueByHandle);
  ScriptUnit.CreateFunction('procedure SetPlayerArmyFloatValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const name: String; value: Float)', @DScriptSetPlayerArmyFloatValueByHandle);
  ScriptUnit.CreateFunction('procedure SetPlayerArmyValueIndByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer; const value: String)', @DScriptSetPlayerArmyValueIndByHandle);
  ScriptUnit.CreateFunction(' function GetPlayerArmyValueIndByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer): String', @DScriptGetPlayerArmyValueIndByHandle);
  ScriptUnit.CreateFunction(' function GetPlayerArmyIntValueIndByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer): Integer', @DScriptGetPlayerArmyIntValueIndByHandle);
  ScriptUnit.CreateFunction('procedure SetPlayerArmyIntValueIndByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer; value: Integer)', @DScriptSetPlayerArmyIntValueIndByHandle);
  ScriptUnit.CreateFunction(' function GetPlayerArmyFloatValueIndByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer): Float', @DScriptGetPlayerArmyFloatValueIndByHandle);
  ScriptUnit.CreateFunction('procedure SetPlayerArmyFloatValueIndByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer; value: Float)', @DScriptSetPlayerArmyFloatValueIndByHandle);
  ScriptUnit.CreateFunction(' function GetPlayerArmyDirectPathToArmy(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer): Boolean', @DScriptGetPlayerArmyDirectPathToArmy);
  ScriptUnit.CreateFunction(' function GetPlayerCurrentPlHandle(): Integer', @DScriptGetPlayerCurrentPlHandle);
  ScriptUnit.CreateFunction(' function GetPlayersInitialArmyDist(): Float', @DScriptGetPlayersInitialArmyDist);
  ScriptUnit.CreateFunction('procedure SetPlayersInitialArmyDist(value: Float)', @DScriptSetPlayersInitialArmyDist);
  ScriptUnit.CreateFunction(' function GetPlayersDistKoef(): Float', @DScriptGetPlayersDistKoef);
  ScriptUnit.CreateFunction('procedure SetPlayersDistKoef(value: Float)', @DScriptSetPlayersDistKoef);
  ScriptUnit.CreateFunction(' function GetPlayerGrHandle(const playername: String; const groupname: String): Integer', @DScriptGetPlayerGrHandle);
  ScriptUnit.CreateFunction(' function GetPlayerGrHandleByHandle(const playerhandle: Integer; const groupname: String): Integer', @DScriptGetPlayerGrHandleByHandle);
  ScriptUnit.CreateFunction('procedure PlayerSaveCurrentArmiesRectanglesByHandle(plhandle: Integer; enemyarmies: Boolean)', @DScriptPlayerSaveCurrentArmiesRectanglesByHandle);
  ScriptUnit.CreateFunction(' function GetPlayerArmiesCalcNeededByHandle(plhandle: Integer; enemyarmies: Boolean): Boolean', @DScriptGetPlayerArmiesCalcNeededByHandle);
  ScriptUnit.CreateFunction(' function GetPlayerArmyFrontCenterDistToArmyByHandle(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer): Float', @DScriptGetPlayerArmyFrontCenterDistToArmyByHandle);
  ScriptUnit.CreateFunction('procedure GetPlayerArmyFrontCenterByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; var posx: Float; var posz: Float)', @DScriptGetPlayerArmyFrontCenterByHandle);
  ScriptUnit.CreateFunction('procedure GetPlayerArmyFrontCenterDirToArmyByHandle(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer; var dirx: Float; var diry: Float; var angle: Float)', @DScriptGetPlayerArmyFrontCenterDirToArmyByHandle);
  ScriptUnit.CreateFunction('procedure PlayerRemoveArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean)', @DScriptPlayerRemoveArmyByHandle);
  ScriptUnit.CreateFunction(' function PlayerAddArmyByHandle(plhandle: Integer; enemyarmy: Boolean): integer', @DScriptPlayerAddArmyByHandle);
  ScriptUnit.CreateFunction(' function PlayerAddGroupToArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; grouphandle: integer): integer', @DScriptPlayerAddGroupToArmyByHandle);
  ScriptUnit.CreateFunction('procedure PlayerArmySetNameByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; name: string)', @DScriptPlayerArmySetNameByHandle);
  ScriptUnit.CreateFunction('procedure GetPlayerArmyDistAndDirToArmyByHandle(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer; var dist: Float; var dirx: Float; var diry: Float)', @DScriptGetPlayerArmyDistAndDirToArmyByHandle);
  ScriptUnit.CreateFunction(' function GetPlayerArmyDistToEnemyArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer): Float', @DScriptGetPlayerArmyDistToEnemyArmyByHandle);
  ScriptUnit.CreateFunction(' function GetPlayerArmyRelativeQuarterToEnemyArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer; fov: Float): Integer', @DScriptGetPlayerArmyRelativeQuarterToEnemyArmyByHandle);
  ScriptUnit.CreateFunction('procedure GetPlayerArmyDirectionToEnemyArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer; var dirx: Float; var diry: Float; var angle: Float)', @DScriptGetPlayerArmyDirectionToEnemyArmyByHandle);
  ScriptUnit.CreateFunction(' function GetPlayerArmyDirectPathToEnemyArmy(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer): Boolean', @DScriptGetPlayerArmyDirectPathToEnemyArmy);
  ScriptUnit.CreateFunction(' function GetPlayerArmyFrontCenterDistToEnemyArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer): Float', @DScriptGetPlayerArmyFrontCenterDistToEnemyArmyByHandle);
  ScriptUnit.CreateFunction('procedure GetPlayerArmyFrontCenterDirToEnemyArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer; var dirx: Float; var diry: Float; var angle: Float)', @DScriptGetPlayerArmyFrontCenterDirToEnemyArmyByHandle);
  ScriptUnit.CreateFunction('procedure GetPlayerArmyDistAndDirToEnemyArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer; var dist: Float; var dirx: Float; var diry: Float)', @DScriptGetPlayerArmyDistAndDirToEnemyArmyByHandle);
  ScriptUnit.CreateFunction('procedure SetPlayerArmyStretchPosByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; posx: Float; posz: Float)', @DScriptSetPlayerArmyStretchPosByHandle);
  ScriptUnit.CreateFunction('procedure GetPlayerArmyStretchPosByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; var posx: Float; var posz: Float)', @DScriptGetPlayerArmyStretchPosByHandle);
  ScriptUnit.CreateFunction('procedure GetPlayerArmyStretchPosDistAndDirToArmy(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer; dist: Float; dirx: Float; diry: Float)', @DScriptGetPlayerArmyStretchPosDistAndDirToArmy);
  ScriptUnit.CreateFunction('procedure GetPlayerArmyStretchPosDistAndDirToEnemyArmy(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer; var dist: Float; var dirx: Float; var diry: Float)', @DScriptGetPlayerArmyStretchPosDistAndDirToEnemyArmy);
  ScriptUnit.CreateFunction(' function PlayerArmyCheckLineToEnemyArmy(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer): boolean', @DScriptPlayerArmyCheckLineToEnemyArmy);
  ScriptUnit.CreateFunction(' function PlayerArmyCheckLineToPoint(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; x,y: Float): boolean', @DScriptPlayerArmyCheckLineToPoint);
  ScriptUnit.CreateFunction(' function PlayerArmyCheckLinePointToPoint(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; x1,y1, x2,y2: Float): boolean', @DScriptPlayerArmyCheckLinePointToPoint);
  ScriptUnit.CreateFunction(' function PlayerArmyTestLineToEnemyArmy(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer; var resx, resy: Float): boolean', @DScriptPlayerArmyTestLineToEnemyArmy);
  ScriptUnit.CreateFunction(' function PlayerArmyTestLineToPoint(plhandle: Integer; armyindex: Integer; x, y: Float; var resx, resy: Float): boolean', @DScriptPlayerArmyTestLineToPoint);
  ScriptUnit.CreateFunction(' function PlayerArmyGroupSideLeftRight(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; groupindex: integer): integer', @DScriptPlayerArmyGroupSideLeftRight);
  ScriptUnit.CreateFunction(' function GetPlayersLogicPointMaxDistance: Float', @DScriptGetPlayersLogicPointMaxDistance);
  ScriptUnit.CreateFunction('procedure SetPlayersLogicPointMaxDistance(amaxdistance: Float)', @DScriptSetPlayersLogicPointMaxDistance);
  ScriptUnit.CreateFunction(' function GetPlayersLogicPointMaxAngle: Float', @DScriptGetPlayersLogicPointMaxAngle);
  ScriptUnit.CreateFunction('procedure SetPlayersLogicPointMaxAngle(amaxangle: Float)', @DScriptSetPlayersLogicPointMaxAngle);
  ScriptUnit.CreateFunction('procedure DeletePlayerByHandle(plhandle: Integer)', @DScriptDeletePlayerByHandle);
  ScriptUnit.CreateFunction('procedure AddPlayerEnemyPlayerByHandle(plhandle, enemyplhandle: Integer)', @DScriptAddPlayerEnemyPlayerByHandle);
  ScriptUnit.CreateFunction('procedure AddPlayerFriendPlayerByHandle(plhandle, friendplhandle: Integer)', @DScriptAddPlayerFriendPlayerByHandle);
  ScriptUnit.CreateFunction('procedure DeletePlayerEnemyPlayerByHandle(plhandle, enemyplhandle: Integer)', @DScriptDeletePlayerEnemyPlayerByHandle);
  ScriptUnit.CreateFunction('procedure DeletePlayerFriendPlayerByHandle(plhandle, friendplhandle: Integer)', @DScriptDeletePlayerFriendPlayerByHandle);
  ScriptUnit.CreateFunction('procedure ClearEnemyPlayersByHandle(plhandle: Integer)', @DScriptClearEnemyPlayersByHandle);
  ScriptUnit.CreateFunction('procedure ClearFriendPlayersByHandle(plhandle: Integer)', @DScriptClearFriendPlayersByHandle);
  ScriptUnit.CreateFunction(' function GetPlayerRaceNameByHandle(plhandle: Integer): String', @DScriptGetPlayerRaceNameByHandle);
  ScriptUnit.CreateFunction(' function GetPlayerRaceTagByHandle(plhandle: Integer): Integer', @DScriptGetPlayerRaceTagByHandle);
  ScriptUnit.CreateFunction(' function GetPlayerRaceIndexByHandle(plhnd: Integer): Integer', @DScriptGetPlayerRaceIndexByHandle);
  ScriptUnit.CreateFunction('procedure SetPlayerRaceNameByHandle(const plhnd: Integer; const racename: String)', @DScriptSetPlayerRaceNameByHandle);
  ScriptUnit.CreateFunction('procedure SetPlayerRaceTagByHandle(const plhnd, racetag: Integer)', @DScriptSetPlayerRaceTagByHandle);
  ScriptUnit.CreateFunction('procedure SetPlayerRaceIndexByHandle(const plhnd, raceindex: Integer)', @DScriptSetPlayerRaceIndexByHandle);
  ScriptUnit.CreateFunction(' function GetPlayersGlobalStateMachineEnabled(plhandle: Integer): Boolean', @DScriptGetPlayersGlobalStateMachineEnabled);
  ScriptUnit.CreateFunction('procedure SetPlayersGlobalStateMachineEnabled(plhandle: Integer; enabled: boolean)', @DScriptSetPlayersGlobalStateMachineEnabled);
  ScriptUnit.CreateFunction('procedure SetPlayerStretchBrushRestrictMode(plhandle: Integer; value: Boolean)', @DScriptSetPlayerStretchBrushRestrictMode);
  ScriptUnit.CreateFunction(' function GetPlayerStretchBrushRestrictMode(plhandle: Integer): Boolean', @DScriptGetPlayerStretchBrushRestrictMode);
  ScriptUnit.CreateFunction('procedure SetPlayerStretchBrushRestrictLTPoint(plhandle: Integer; ltpointx, ltpointy: Float)', @DScriptSetPlayerStretchBrushRestrictLTPoint);
  ScriptUnit.CreateFunction('procedure SetPlayerStretchBrushRestrictRBPoint(plhandle: Integer; rbpointx, rbpointy: Float)', @DScriptSetPlayerStretchBrushRestrictRBPoint);
  ScriptUnit.CreateFunction('procedure GetPlayerStretchBrushRestrictLTPoint(plhandle: Integer; var ltpointx: Float; var ltpointy: Float)', @DScriptGetPlayerStretchBrushRestrictLTPoint);
  ScriptUnit.CreateFunction('procedure GetPlayerStretchBrushRestrictRBPoint(plhandle: Integer; var rbpointx: Float; var rbpointy: Float)', @DScriptGetPlayerStretchBrushRestrictRBPoint);
  ScriptUnit.CreateFunction(' function GetPlayerArmyDistanceToPointByHandle(plhandle: Integer; armyindex: Integer; px, pz: Float): Float', @DScriptGetPlayerArmyDistanceToPointByHandle);
  ScriptUnit.CreateFunction(' function GetPlayerEnemyArmyDistanceToPointByHandle(plhandle: Integer; armyindex: Integer; px, pz: Float): Float', @DScriptGetPlayerEnemyArmyDistanceToPointByHandle);
  ScriptUnit.CreateFunction('procedure PlayerMoveToPlayerByHandle(plhandle, toplhandle: Integer)', @DScriptPlayerMoveToPlayerByHandle);
  ScriptUnit.CreateFunction(' function GetPlayerArmyValueIndExistedByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer): Boolean', @DScriptGetPlayerArmyValueIndExistedByHandle);
  ScriptUnit.CreateFunction(' function GetPlayerArmyValueKeyExistedByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const key: String): Boolean', @DScriptGetPlayerArmyValueKeyExistedByHandle);
  ScriptUnit.CreateFunction('procedure SetPlayersSLogicFrmPoint(mindistance, maxdistance, maxangle: Float)', @DScriptSetPlayersSLogicFrmPoint);
  ScriptUnit.CreateFunction('procedure GetPlayersSLogicFrmPoint(var mindistance: Float; var maxdistance: Float; var maxangle: Float)', @DScriptGetPlayersSLogicFrmPoint);
  ScriptUnit.CreateFunction('procedure SetPlayerStretchBrushUseOffset(plhandle: Integer; useoffset: Boolean; offsetx, offsety, offsetz: Float)', @DScriptSetPlayerStretchBrushUseOffset);
  ScriptUnit.CreateFunction('procedure GetPlayerStretchBrushUseOffset(plhandle: Integer; var useoffset: Boolean; var offsetx: Float; var offsety: Float; var offsetz: Float)', @DScriptGetPlayerStretchBrushUseOffset);
  ScriptUnit.CreateFunction(' function GetSLogicFrmMaxWidth: Float', @DScriptGetSLogicFrmMaxWidth);
  ScriptUnit.CreateFunction('procedure SetAllFormationLogicsMaxWidth(cmaxwidth: Float)', @DScriptSetAllFormationLogicsMaxWidth);
  ScriptUnit.CreateFunction(' function GetSLogicTestLineDistance(vstartx, vstartz, vdirx, vdirz: Float): Float', @DScriptGetSLogicTestLineDistance);
  ScriptUnit.CreateFunction('procedure GetCastlePlayerBounds(plhandle: Integer; var minx, maxx, miny, maxy: Float)', @DScriptGetCastlePlayerBounds);
  ScriptUnit.CreateFunction(' function GetCastlePlayerOuterBarbakanHandle(plhandle: Integer): Integer', @DScriptGetCastlePlayerOuterBarbakanHandle);
  ScriptUnit.CreateFunction(' function GetPlayerStretchLogicLinesGO(plhandle: Integer): Integer', @DScriptGetPlayerStretchLogicLinesGO);
  ScriptUnit.CreateFunction('procedure SetPlayerStretchLogicLinesGO(plhandle: Integer; gohandle: Integer)', @DScriptSetPlayerStretchLogicLinesGO);
  ScriptUnit.CreateFunction(' function GetPlayersStretchLogicLinesWallMode: Boolean', @DScriptGetPlayersStretchLogicLinesWallMode);
  ScriptUnit.CreateFunction('procedure SetPlayersStretchLogicLinesWallMode(awallmode: Boolean)', @DScriptSetPlayersStretchLogicLinesWallMode);
  ScriptUnit.CreateFunction(' function GetPlayersStretchTransferDist: Float', @DScriptGetPlayersStretchTransferDist);
  ScriptUnit.CreateFunction('procedure SetPlayersStretchTransferDist(adist: Float)', @DScriptSetPlayersStretchTransferDist);
  ScriptUnit.CreateFunction(' function PlayerGetArmySegmentDistanceByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; x1, z1, x2, z2: Float): Float', @DScriptPlayerGetArmySegmentDistanceByHandle);
  ScriptUnit.CreateFunction(' function SLogicFrmPointGetPath(const startx, starty, endx, endy: Float): Boolean', @DScriptSLogicFrmPointGetPath);
  ScriptUnit.CreateFunction(' function SLogicGetTrackPointsCount: Integer', @DScriptSLogicGetTrackPointsCount);
  ScriptUnit.CreateFunction('procedure SLogicGetTrackPointByIndex(const ind: Integer; var posx, posy: Float)', @DScriptSLogicGetTrackPointByIndex);
  ScriptUnit.CreateFunction(' function SLogicFrmRotateGetReactionRadius: Float', @DScriptSLogicFrmRotateGetReactionRadius);
  ScriptUnit.CreateFunction('procedure SLogicFrmRotateSetReactionRadius(aradius: Float)', @DScriptSLogicFrmRotateSetReactionRadius);
  ScriptUnit.CreateFunction(' function SLogicFrmRotateGetStretchRadius: Float', @DScriptSLogicFrmRotateGetStretchRadius);
  ScriptUnit.CreateFunction('procedure SLogicFrmRotateSetStretchRadius(aradius: Float)', @DScriptSLogicFrmRotateSetStretchRadius);
  ScriptUnit.CreateFunction(' function SLogicFrmRotateGetUseStretchRadius: Boolean', @DScriptSLogicFrmRotateGetUseStretchRadius);
  ScriptUnit.CreateFunction('procedure SLogicFrmRotateSetUseStretchRadius(avalue: Boolean)', @DScriptSLogicFrmRotateSetUseStretchRadius);
  ScriptUnit.CreateFunction(' function SLogicFrmRotateGetStretchResult: Integer', @DScriptSLogicFrmRotateGetStretchResult);
  ScriptUnit.CreateFunction('procedure SLogicFrmRotateGetPosition(var posx: Float; var posy: Float; var posz: Float)', @DScriptSLogicFrmRotateGetPosition);
  ScriptUnit.CreateFunction(' function SLogicFrmRotateGetAlignPosition: Boolean', @DScriptSLogicFrmRotateGetAlignPosition);
  ScriptUnit.CreateFunction('procedure SLogicFrmRotateSetAlignPosition(avalue: Boolean)', @DScriptSLogicFrmRotateSetAlignPosition);
  ScriptUnit.CreateFunction(' function SLogicFrmRotateGetAlignDefDirection: Boolean', @DScriptSLogicFrmRotateGetAlignDefDirection);
  ScriptUnit.CreateFunction('procedure SLogicFrmRotateSetAlignDefDirection(avalue: Boolean)', @DScriptSLogicFrmRotateSetAlignDefDirection);
  ScriptUnit.CreateFunction(' function SLogicFrmRotateGetBlockRadius: Float', @DScriptSLogicFrmRotateGetBlockRadius);
  ScriptUnit.CreateFunction('procedure SLogicFrmRotateSetBlockRadius(aradius: Float)', @DScriptSLogicFrmRotateSetBlockRadius);
  ScriptUnit.CreateFunction(' function SLogicFrmRotateGetSamplingDirRadius: Float', @DScriptSLogicFrmRotateGetSamplingDirRadius);
  ScriptUnit.CreateFunction('procedure SLogicFrmRotateSetSamplingDirRadius(aradius: Float)', @DScriptSLogicFrmRotateSetSamplingDirRadius);
  ScriptUnit.CreateFunction(' function SLogicFrmRotateGetDeltaAngle: Float', @DScriptSLogicFrmRotateGetDeltaAngle);
  ScriptUnit.CreateFunction('procedure SLogicFrmRotateSetDeltaAngle(angle: Float)', @DScriptSLogicFrmRotateSetDeltaAngle);
  ScriptUnit.CreateFunction('procedure SLogicFrmRotateGetDirection(var dirx: Float; var diry: Float; var dirz: Float)', @DScriptSLogicFrmRotateGetDirection);
  ScriptUnit.CreateFunction(' function SLogicFrmRotateGetFindFreePosition: Boolean', @DScriptSLogicFrmRotateGetFindFreePosition);
  ScriptUnit.CreateFunction('procedure SLogicFrmRotateSetFindFreePosition(avalue: Boolean)', @DScriptSLogicFrmRotateSetFindFreePosition);
  ScriptUnit.CreateFunction(' function SLogicFrmRotateGetShift: Float', @DScriptSLogicFrmRotateGetShift);
  ScriptUnit.CreateFunction('procedure SLogicFrmRotateSetShift(avalue: Float)', @DScriptSLogicFrmRotateSetShift);
  ScriptUnit.CreateFunction(' function SLogicFrmRotateGetRowShift: Float', @DScriptSLogicFrmRotateGetRowShift);
  ScriptUnit.CreateFunction('procedure SLogicFrmRotateSetRowShift(avalue: Float)', @DScriptSLogicFrmRotateSetRowShift);
  ScriptUnit.CreateFunction(' function SLogicFrmRotateGetMaxWidth: Float', @DScriptSLogicFrmRotateGetMaxWidth);
  ScriptUnit.CreateFunction('procedure SLogicFrmRotateSetMaxWidth(avalue: Float)', @DScriptSLogicFrmRotateSetMaxWidth);
  ScriptUnit.CreateFunction(' function SLogicFrmRotateGetMaxGroupsDist: Float', @DScriptSLogicFrmRotateGetMaxGroupsDist);
  ScriptUnit.CreateFunction('procedure SLogicFrmRotateSetMaxGroupsDist(avalue: Float)', @DScriptSLogicFrmRotateSetMaxGroupsDist);
  ScriptUnit.CreateFunction(' function SLogicFrmRotateGetMaxGroupsAngle: Float', @DScriptSLogicFrmRotateGetMaxGroupsAngle);
  ScriptUnit.CreateFunction('procedure SLogicFrmRotateSetMaxGroupsAngle(avalue: Float)', @DScriptSLogicFrmRotateSetMaxGroupsAngle);
  ScriptUnit.CreateFunction(' function SLogicFrmRotateGetUseReflect: Boolean', @DScriptSLogicFrmRotateGetUseReflect);
  ScriptUnit.CreateFunction('procedure SLogicFrmRotateSetUseReflect(avalue: Boolean)', @DScriptSLogicFrmRotateSetUseReflect);
  ScriptUnit.CreateFunction(' function SLogicFrmRotateGetStaticDir: Boolean', @DScriptSLogicFrmRotateGetStaticDir);
  ScriptUnit.CreateFunction('procedure SLogicFrmRotateSetStaticDir(avalue: Boolean)', @DScriptSLogicFrmRotateSetStaticDir);
  ScriptUnit.CreateFunction(' function SLogicFrmRotateGetUsePointFormation: Boolean', @DScriptSLogicFrmRotateGetUsePointFormation);
  ScriptUnit.CreateFunction('procedure SLogicFrmRotateSetUsePointFormation(avalue: Boolean)', @DScriptSLogicFrmRotateSetUsePointFormation);
  ScriptUnit.CreateFunction(' function SLogicFrmRotateGetUseLinesFormation: Boolean', @DScriptSLogicFrmRotateGetUseLinesFormation);
  ScriptUnit.CreateFunction('procedure SLogicFrmRotateSetUseLinesFormation(avalue: Boolean)', @DScriptSLogicFrmRotateSetUseLinesFormation);
  ScriptUnit.CreateFunction('procedure ClearPlayerGameObjectsByHandle(plhandle: Integer)', @DScriptClearPlayerGameObjectsByHandle);
  ScriptUnit.CreateFunction(' function GetPlayerCountOfGroupsByName(plname: String): Integer', @DScriptGetPlayerCountOfGroupsByName);
  ScriptUnit.CreateFunction(' function GetPlayerCountOfGroupsByHandle(plhandle: Integer): Integer', @DScriptGetPlayerCountOfGroupsByHandle);
  ScriptUnit.CreateFunction('procedure SetPlayerArmyTagByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; ctag: String)', @DScriptSetPlayerArmyTagByHandle);
  ScriptUnit.CreateFunction(' function GetPlayerArmyTagByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean): String', @DScriptGetPlayerArmyTagByHandle);
  ScriptUnit.CreateFunction(' function GetPlayerArmyStackCountByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean): Integer', @DScriptGetPlayerArmyStackCountByHandle);
  ScriptUnit.CreateFunction('procedure GetPlayerArmyStackKeyValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; stackindex: Integer; var key: String; var value: String)', @DScriptGetPlayerArmyStackKeyValueByHandle);
  ScriptUnit.CreateFunction('procedure FastClearPlayers(const pathdatathreadsafeclean: Boolean)', @DScriptFastClearPlayers);
  ScriptUnit.CreateFunction(' function IsExistsGameObjectProperty(const racename: String; const basename: String): Boolean', @DScriptIsExistsGameObjectProperty);
  ScriptUnit.CreateFunction(' function GetPlayerProgressOnLanByHandle(plhnd: Integer): Boolean', @DScriptGetPlayerProgressOnLanByHandle);
  ScriptUnit.CreateFunction('procedure SetPlayerProgressOnLanByHandle(plhnd: Integer; val: Boolean)', @DScriptSetPlayerProgressOnLanByHandle);
  ScriptUnit.CreateFunction(' function GetPlayerProgressOnEditByHandle(plhnd: Integer): Boolean', @DScriptGetPlayerProgressOnEditByHandle);
  ScriptUnit.CreateFunction('procedure SetPlayerProgressOnEditByHandle(plhnd: Integer; val: Boolean)', @DScriptSetPlayerProgressOnEditByHandle);
  ScriptUnit.CreateFunction(' function GetPlayerProgressOnceByHandle(plhnd: Integer): Boolean', @DScriptGetPlayerProgressOnceByHandle);
  ScriptUnit.CreateFunction('procedure SetPlayerProgressOnceByHandle(plhnd: Integer; val: Boolean)', @DScriptSetPlayerProgressOnceByHandle);
  ScriptUnit.CreateFunction(' function GetPlayerGlobalBeforeSaveStateName(plhnd: Integer): String', @DScriptGetPlayerGlobalBeforeSaveStateName);
  ScriptUnit.CreateFunction('procedure SetPlayerGlobalBeforeSaveStateName(plhnd: Integer; state: String)', @DScriptSetPlayerGlobalBeforeSaveStateName);
  ScriptUnit.CreateFunction(' function GetPlayerGlobalAfterLoadStateName(plhnd: Integer): String', @DScriptGetPlayerGlobalAfterLoadStateName);
  ScriptUnit.CreateFunction('procedure SetPlayerGlobalAfterLoadStateName(plhnd: Integer; state: String)', @DScriptSetPlayerGlobalAfterLoadStateName);
  ScriptUnit.CreateFunction(' function GetPlayerGroupsBeforeSaveStateName(plhnd: Integer): String', @DScriptGetPlayerGroupsBeforeSaveStateName);
  ScriptUnit.CreateFunction('procedure SetPlayerGroupsBeforeSaveStateName(plhnd: Integer; state: String)', @DScriptSetPlayerGroupsBeforeSaveStateName);
  ScriptUnit.CreateFunction(' function GetPlayerGroupsAfterLoadStateName(plhnd: Integer): String', @DScriptGetPlayerGroupsAfterLoadStateName);
  ScriptUnit.CreateFunction('procedure SetPlayerGroupsAfterLoadStateName(plhnd: Integer; state: String)', @DScriptSetPlayerGroupsAfterLoadStateName);
  ScriptUnit.CreateFunction(' function GetPlayerProgressSectionMax: Integer', @DScriptGetPlayerProgressSectionMax);
  ScriptUnit.CreateFunction('procedure SetPlayerProgressSectionMax(val: Integer)', @DScriptSetPlayerProgressSectionMax);
  ScriptUnit.CreateFunction(' function GetPlayerProgressSectionMaxByHandle(plhnd: Integer): Integer', @DScriptGetPlayerProgressSectionMaxByHandle);
  ScriptUnit.CreateFunction('procedure SetPlayerProgressSectionMaxByHandle(plhnd: Integer; val: Integer)', @DScriptSetPlayerProgressSectionMaxByHandle);
  ScriptUnit.CreateFunction(' function GetPlayerProgressSectionAutoClear(plhnd: Integer): Boolean', @DScriptGetPlayerProgressSectionAutoClear);
  ScriptUnit.CreateFunction('procedure SetPlayerProgressSectionAutoClear(plhnd: Integer; val: Boolean)', @DScriptSetPlayerProgressSectionAutoClear);
  ScriptUnit.CreateFunction(' function GetPlayerProgressSectionAutoClearInterval(plhnd: Integer): Integer', @DScriptGetPlayerProgressSectionAutoClearInterval);
  ScriptUnit.CreateFunction('procedure SetPlayerProgressSectionAutoClearInterval(plhnd, val: Integer)', @DScriptSetPlayerProgressSectionAutoClearInterval);
  ScriptUnit.CreateFunction(' function GetPlayerProgressSectionCount(plhnd: Integer): Integer', @DScriptGetPlayerProgressSectionCount);
  ScriptUnit.CreateFunction(' function GetPlayerProgressSectionIntervalByIndex(plhnd, psindex: Integer): Integer', @DScriptGetPlayerProgressSectionIntervalByIndex);
  ScriptUnit.CreateFunction(' function GetPlayerProgressSectionCountGOByIndex(plhnd, psindex: Integer): Integer', @DScriptGetPlayerProgressSectionCountGOByIndex);
  ScriptUnit.CreateFunction(' function GetPlayerProgressSectionIndexByInterval(plhnd, psinterval: Integer): Integer', @DScriptGetPlayerProgressSectionIndexByInterval);
  ScriptUnit.CreateFunction(' function GetOrAddPlayerProgressSectionByInterval(plhnd, psinterval: Integer): Integer', @DScriptGetOrAddPlayerProgressSectionByInterval);
  ScriptUnit.CreateFunction('procedure SetPlayerProgressSectionOnReachedFuncByIndex(plhnd, psindex: Integer; psfunc: String)', @DScriptSetPlayerProgressSectionOnReachedFuncByIndex);
  ScriptUnit.CreateFunction(' function GetPlayerProgressSectionOnReachedFuncByIndex(plhnd, psindex: Integer): String', @DScriptGetPlayerProgressSectionOnReachedFuncByIndex);
  ScriptUnit.CreateFunction(' function GetPlayerProgressSectionGOHandleByIndex(plhnd, psindex, goindex: Integer): Integer', @DScriptGetPlayerProgressSectionGOHandleByIndex);
  ScriptUnit.CreateFunction(' function GetProgressPlayersThread: Boolean', @DScriptGetProgressPlayersThread);
  ScriptUnit.CreateFunction('procedure SetProgressPlayersThread(const v: Boolean)', @DScriptSetProgressPlayersThread);
  ScriptUnit.CreateFunction(' function GetProgressPlayersPriority: Integer', @DScriptGetProgressPlayersPriority);
  ScriptUnit.CreateFunction('procedure SetProgressPlayersPriority(const v: Integer)', @DScriptSetProgressPlayersPriority);
  ScriptUnit.CreateFunction(' function GetProgressPlayersPerformance: Float', @DScriptGetProgressPlayersPerformance);
  ScriptUnit.CreateFunction('procedure SetProgressMaxDisabled(const v: Boolean)', @DScriptSetProgressMaxDisabled);
  ScriptUnit.CreateFunction(' function GetProgressMaxDisabled: Boolean', @DScriptGetProgressMaxDisabled);
  Result := True;
end;
{ @end $68B7D8 }

{ @routine $694108 DScriptGetPlayerEnabled }
function DScriptGetPlayerEnabled(const playername: AnsiString): Boolean; stdcall;
var
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Player: TXPlayer;
  {$ELSE}
  Index: PtrInt;
  {$ENDIF}
begin
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Player := FindPlayerByNameFast(GetPlayersFast, playername);
  if Player <> nil then
    Result := Player.GetEnabled
  else
    Result := False;
  {$ELSE}
  if DMScript.GetPlayers <> nil then
    Index := PtrInt(DMScript.GetPlayers.GetPlayerByName(playername))
  else
    Index := 0;
  if Index <> 0 then
    Result := TXPlayer(Index).GetEnabled
  else
    Result := False;
  {$ENDIF}
end;
{ @end $694108 }

{ @routine $694140 DScriptSetPlayerEnabled }
procedure DScriptSetPlayerEnabled(const playername: AnsiString; enabled: Boolean); stdcall;
var
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Player: TXPlayer;
  {$ELSE}
  Index: PtrInt;
  {$ENDIF}
begin
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Player := FindPlayerByNameFast(GetPlayersFast, playername);
  if Player <> nil then
    Player.FEnabled := enabled;
  {$ELSE}
  if DMScript.GetPlayers <> nil then
    Index := PtrInt(DMScript.GetPlayers.GetPlayerByName(playername))
  else
    Index := 0;
  if Index <> 0 then
    TXPlayer(Index).FEnabled := enabled;
  {$ENDIF}
end;
{ @end $694140 }

{ @routine $694178 DScriptGetPlayerStatic }
function DScriptGetPlayerStatic(const playername: AnsiString): Boolean; stdcall;
var
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Player: TXPlayer;
  {$ELSE}
  Index: PtrInt;
  {$ENDIF}
begin
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Player := FindPlayerByNameFast(GetPlayersFast, playername);
  if Player <> nil then
    Result := Player.FSkipSave
  else
    Result := False;
  {$ELSE}
  if DMScript.GetPlayers <> nil then
    Index := PtrInt(DMScript.GetPlayers.GetPlayerByName(playername))
  else
    Index := 0;
  if Index <> 0 then
    Result := TXPlayer(Index).FSkipSave
  else
    Result := False;
  {$ENDIF}
end;
{ @end $694178 }

{ @routine $6941B0 DScriptSetPlayerStatic }
procedure DScriptSetPlayerStatic(const playername: AnsiString; Static: Boolean); stdcall;
var
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Player: TXPlayer;
  {$ELSE}
  Index: PtrInt;
  {$ENDIF}
begin
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Player := FindPlayerByNameFast(GetPlayersFast, playername);
  if Player <> nil then
    Player.FSkipSave := static;
  {$ELSE}
  if DMScript.GetPlayers <> nil then
    Index := PtrInt(DMScript.GetPlayers.GetPlayerByName(playername))
  else
    Index := 0;
  if Index <> 0 then
    TXPlayer(Index).FSkipSave := static;
  {$ENDIF}
end;
{ @end $6941B0 }

{ @routine $6941E8 DScriptSetPlayerValueByHandle }
procedure DScriptSetPlayerValueByHandle(plhandle: Integer; const key: AnsiString; const value: AnsiString); stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
    Player.FStateMachine.SetValue(key, value);
end;
{ @end $6941E8 }

{ @routine $694210 DScriptGetPlayerValueByHandle }
function DScriptGetPlayerValueByHandle(plhandle: Integer; const key: AnsiString): AnsiString; stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  Result := '';
  if Player <> nil then
    Result := Player.FStateMachine.GetValue(key);
end;
{ @end $694210 }

{ @routine $694248 DScriptSetPlayerIntValueByHandle }
procedure DScriptSetPlayerIntValueByHandle(plhandle: Integer; const key: AnsiString; value: Integer); stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
    Player.FStateMachine.SetIntValue(key, value);
end;
{ @end $694248 }

{ @routine $694270 DScriptGetPlayerIntValueByHandle }
function DScriptGetPlayerIntValueByHandle(plhandle: Integer; const key: AnsiString): Integer; stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
    Result := Player.FStateMachine.GetIntValue(key)
  else
    Result := 0;
end;
{ @end $694270 }

{ @routine $694298 DScriptSetPlayerFloatValueByHandle }
procedure DScriptSetPlayerFloatValueByHandle(plhandle: Integer; const key: AnsiString; value: Single); stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
    Player.FStateMachine.SetFloatValue(key, value);
end;
{ @end $694298 }

{ @routine $6942C0 DScriptGetPlayerFloatValueByHandle }
function DScriptGetPlayerFloatValueByHandle(plhandle: Integer; const key: AnsiString): Single; stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  Result := 0.0;
  if Player <> nil then
    Result := Player.FStateMachine.GetFloatValue(key);
end;
{ @end $6942C0 }

{ @routine $6942F4 DScriptGetPlayerBoolValueByHandle }
function DScriptGetPlayerBoolValueByHandle(plhandle: Integer; const key: AnsiString): Boolean; stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
    Result := Player.FStateMachine.GetBoolValue(key)
  else
    Result := False;
end;
{ @end $6942F4 }

{ @routine $69431C DScriptSetPlayerBoolValueByHandle }
procedure DScriptSetPlayerBoolValueByHandle(plhandle: Integer; const key: AnsiString; value: Boolean); stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
    Player.FStateMachine.SetBoolValue(key, value);
end;
{ @end $69431C }

{ @routine $694344 DScriptSetPlayerValueIndByHandle }
procedure DScriptSetPlayerValueIndByHandle(plhandle: Integer; index: Integer; const value: AnsiString); stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
    Player.FStateMachine.SetValueByInd(index, value);
end;
{ @end $694344 }

{ @routine $69436C DScriptGetPlayerValueIndByHandle }
function DScriptGetPlayerValueIndByHandle(plhandle: Integer; index: Integer): AnsiString; stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
    Result := Player.FStateMachine.GetValueByInd(index)
  else
    Result := '';
end;
{ @end $69436C }

{ @routine $6943A4 DScriptGetPlayerIntValueIndByHandle }
function DScriptGetPlayerIntValueIndByHandle(plhandle: Integer; index: Integer): Integer; stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
    Result := Player.FStateMachine.GetIntValueByInd(index)
  else
    Result := 0;
end;
{ @end $6943A4 }

{ @routine $6943CC DScriptSetPlayerIntValueIndByHandle }
procedure DScriptSetPlayerIntValueIndByHandle(plhandle: Integer; index: Integer; value: Integer); stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
    Player.FStateMachine.SetIntValueByInd(index, value);
end;
{ @end $6943CC }

{ @routine $6943F4 DScriptGetPlayerFloatValueIndByHandle }
function DScriptGetPlayerFloatValueIndByHandle(plhandle: Integer; index: Integer): Single; stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
    Result := Player.FStateMachine.GetFloatValueByInd(index)
  else
    Result := 0;
end;
{ @end $6943F4 }

{ @routine $694428 DScriptSetPlayerFloatValueIndByHandle }
procedure DScriptSetPlayerFloatValueIndByHandle(plhandle: Integer; index: Integer; value: Single); stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
    Player.FStateMachine.SetFloatValueByInd(index, value);
end;
{ @end $694428 }

{ @routine $694450 DScriptGetPlayerBoolValueIndByHandle }
function DScriptGetPlayerBoolValueIndByHandle(plhandle: Integer; index: Integer): Boolean; stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
    Result := Player.FStateMachine.GetBoolValueByInd(index)
  else
    Result := False;
end;
{ @end $694450 }

{ @routine $694478 DScriptSetPlayerBoolValueIndByHandle }
procedure DScriptSetPlayerBoolValueIndByHandle(plhandle: Integer; index: Integer; value: Boolean); stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
    Player.FStateMachine.SetBoolValueByInd(index, value);
end;
{ @end $694478 }

{ @routine $6944A0 DScriptPlayerExecuteStateByHandle }
procedure DScriptPlayerExecuteStateByHandle(plhandle: Integer; const state: AnsiString); stdcall;
var
  {$IFNDEF OC3_WIN64_PLAYER_OPT}
  StateName: AnsiString;
  {$ENDIF}
  Player: TXPlayer;
begin
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
    Player.FStateMachine.ExecuteState(state);
  {$ELSE}
  StateName := state;
  Player := DMScript.GetPlayerByHandle(plhandle);
  if Player <> nil then Player.FStateMachine.ExecuteState(StateName);
  {$ENDIF}
end;
{ @end $6944A0 }

{ @routine $6944FC DScriptGetPlayerControlMode }
function DScriptGetPlayerControlMode(const playername: AnsiString): AnsiString; stdcall;
var
  Player: TXPlayer;
begin
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Player := FindPlayerByNameFast(GetPlayersFast, playername);
  {$ELSE}
  if DMScript.GetPlayers <> nil then Player := TXPlayer(DMScript.GetPlayers.GetPlayerByName(playername))
  else Player := nil;
  {$ENDIF}
  if Player <> nil then Result := ControlModeToString(Player.FControlModeInt)
  else Result := ControlModeToString(cmNone);
end;
{ @end $6944FC }

{ @routine $69454C DScriptSetPlayerControlMode }
procedure DScriptSetPlayerControlMode(const playername: AnsiString; const controlmode: AnsiString); stdcall;
var
  Player: TXPlayer;
begin
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Player := FindPlayerByNameFast(GetPlayersFast, playername);
  {$ELSE}
  if DMScript.GetPlayers <> nil then Player := TXPlayer(DMScript.GetPlayers.GetPlayerByName(playername))
  else Player := nil;
  {$ENDIF}
  if Player <> nil then Player.SetControlMode(StringToControlMode(controlmode));
end;
{ @end $69454C }

{ @routine $694590 DScriptGetPlayerControlModeByHandle }
function DScriptGetPlayerControlModeByHandle(plhandle: Integer): AnsiString; stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then Result := ControlModeToString(Player.FControlModeInt)
  else Result := ControlModeToString(cmNone);
end;
{ @end $694590 }

{ @routine $6945C8 DScriptSetPlayerControlModeByHandle }
procedure DScriptSetPlayerControlModeByHandle(plhandle: Integer; const controlmode: AnsiString); stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then Player.SetControlMode(StringToControlMode(controlmode));
end;
{ @end $6945C8 }

{ @routine $6945F8 DScriptGetPlayerControlModeIntByHandle }
function DScriptGetPlayerControlModeIntByHandle(plhandle: Integer): Integer; stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
    Result := Ord(Player.FControlModeInt)
  else
    Result := 0;
end;
{ @end $6945F8 }

{ @routine $694618 DScriptSetPlayerControlModeIntByHandle }
procedure DScriptSetPlayerControlModeIntByHandle(plhandle: Integer; controlmode: Integer); stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
    Player.SetControlMode(TXControlMode(controlmode));
end;
{ @end $694618 }

{ @routine $694638 DScriptPlayerGameObjectsSwitchToState }
procedure DScriptPlayerGameObjectsSwitchToState(const playername: AnsiString; const statename: AnsiString); stdcall;
var
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Player: TXPlayer;
  Objs: TPersistentObjectList;
  ListPtr: PPointerObjectList;
  OtherIndex, Cnt: Integer;
  {$ELSE}
  Players: TXPlayers;
  Index: PtrInt;
  OtherIndex: Integer;
  {$ENDIF}
begin
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Player := FindPlayerByNameFast(GetPlayersFast, playername);
  if Player <> nil then
  begin
    Objs := Player.FObjectPartition.FObjects;
    Cnt := Objs.Count;
    ListPtr := Objs.List;
    for OtherIndex := 0 to Cnt - 1 do
      TXGameObject(ListPtr^[OtherIndex]).SwitchToState(statename);
  end;
  {$ELSE}
  Players := DMScript.GetPlayers;
  if Players <> nil then
    Index := PtrInt(DMScript.GetPlayers.GetPlayerByName(playername))
  else
    Index := 0;
  if Index <> 0 then
    for OtherIndex := 0 to TXPlayer(Index).CountOfGameObject - 1 do
      TXGameObject(TXPlayer(Index).GetGameObject(OtherIndex)).SwitchToState(statename);
  {$ENDIF}
end;
{ @end $694638 }

{ @routine $694698 DScriptPlayerGameObjectByBaseNameSwitchToState }
procedure DScriptPlayerGameObjectByBaseNameSwitchToState(const playername: AnsiString; const basename: AnsiString; const statename: AnsiString); stdcall;
var
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Player: TXPlayer;
  Objs: TPersistentObjectList;
  ListPtr: PPointerObjectList;
  GameObj: TXGameObject;
  I, Cnt: Integer;
  {$ELSE}
  Base: AnsiString;
  Player: TXPlayer;
  I: Integer;
  {$ENDIF}
begin
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Player := FindPlayerByNameFast(GetPlayersFast, playername);
  if Player <> nil then
  begin
    Objs := Player.FObjectPartition.FObjects;
    Cnt := Objs.Count;
    ListPtr := Objs.List;
    for I := 0 to Cnt - 1 do
    begin
      GameObj := TXGameObject(ListPtr^[I]);
      if SameText(GameObj.GetBaseName, statename) then
        GameObj.SwitchToState(statename);
    end;
  end;
  {$ELSE}
  Base := statename;
  if DMScript.GetPlayers <> nil then Player := TXPlayer(DMScript.GetPlayers.GetPlayerByName(playername))
  else Player := nil;
  if Player <> nil then
    for I := 0 to Player.CountOfGameObject - 1 do
      if SameText(Player.GetGameObject(I).GetBaseName, Base) then
        Player.GetGameObject(I).SwitchToState(statename);
  {$ENDIF}
end;
{ @end $694698 }

{ @routine $694758 DScriptGetPlayerCountOfGameObjects }
function DScriptGetPlayerCountOfGameObjects(const playername: AnsiString): Integer; stdcall;
var
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Player: TXPlayer;
  {$ELSE}
  Index: PtrInt;
  {$ENDIF}
begin
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Player := FindPlayerByNameFast(GetPlayersFast, playername);
  if Player <> nil then
    Result := Player.FObjectPartition.FObjects.Count
  else
    Result := 0;
  {$ELSE}
  if DMScript.GetPlayers <> nil then
    Index := PtrInt(DMScript.GetPlayers.GetPlayerByName(playername))
  else
    Index := 0;
  if Index <> 0 then
    Result := TXPlayer(Index).CountOfGameObject
  else
    Result := 0;
  {$ENDIF}
end;
{ @end $694758 }

{ @routine $694790 DScriptCreatePlayerGameObject }
function DScriptCreatePlayerGameObject(const playername: AnsiString; const racename: AnsiString; const basename: AnsiString; positionx: Single; positiony: Single; positionz: Single): AnsiString; stdcall;
var
  Player: TXPlayer;
  Obj: TXGameObject;
  Position: TAffineVector;
begin
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Player := FindPlayerByNameFast(GetPlayersFast, playername);
  {$ELSE}
  if DMScript.GetPlayers <> nil then Player := TXPlayer(DMScript.GetPlayers.GetPlayerByName(playername))
  else Player := nil;
  {$ENDIF}
  Result := '';
  if Player <> nil then
  begin
    Position[0] := positionx;
    Position[1] := positiony;
    Position[2] := positionz;
    Obj := TXGameObject(Player.AddNewGameObject(racename, basename, Position,
      nil, nil, nil, nil, nil, nil, nil));
    if Obj <> nil then Result := Obj.GetCustomName;
  end;
end;
{ @end $694790 }

{ @routine $694814 DScriptGetPlayerNameByIndex }
function DScriptGetPlayerNameByIndex(playerindex: Integer): AnsiString; stdcall;
var
  Player: TXPlayer;
begin
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Player := GetPlayerByIndexFast(GetPlayersFast, playerindex);
  {$ELSE}
  if DMScript.GetPlayers <> nil then
    Player := DMScript.GetPlayers.GetPlayer(playerindex)
  else
    Player := nil;
  {$ENDIF}
  if Player <> nil then
    Result := Player.FCurrentPlayerName
  else
    Result := '';
end;
{ @end $694814 }

{ @routine $694860 DScriptSetPlayerNameByIndex }
procedure DScriptSetPlayerNameByIndex(playerindex: Integer; const newplayername: AnsiString); stdcall;
var
  Player: TXPlayer;
begin
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Player := GetPlayerByIndexFast(GetPlayersFast, playerindex);
  {$ELSE}
  if DMScript.GetPlayers <> nil then
    Player := DMScript.GetPlayers.GetPlayer(playerindex)
  else
    Player := nil;
  {$ENDIF}
  if Player <> nil then
    Player.FCurrentPlayerName := newplayername;
end;
{ @end $694860 }

{ @routine $6948A0 DScriptGetPlayerHandleByIndex }
function DScriptGetPlayerHandleByIndex(playerindex: Integer): Integer; stdcall;
{$IFDEF OC3_WIN64_PLAYER_OPT}
var
  Player: TXPlayer;
{$ENDIF}
begin
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Player := GetPlayerByIndexFast(GetPlayersFast, playerindex);
  if Player <> nil then
  begin
    Result := PlayerObjToScriptHandleCached(Player);
    {$IFDEF OC3_WIN64_HANDLE_MRU}
    gLastPlayerIndex := playerindex;
    {$ENDIF}
  end
  else
    Result := 0;
  {$ELSE}
  if DMScript.GetPlayers <> nil then
    Result := PlayerObjToScriptHandle(DMScript.GetPlayers.GetPlayer(playerindex))
  else
    Result := 0;
  if Result = 0 then
    Result := 0;
  {$ENDIF}
end;
{ @end $6948A0 }

{ @routine $6948D4 DScriptGetPlayerControlModeByIndex }
function DScriptGetPlayerControlModeByIndex(playerindex: Integer): AnsiString; stdcall;
var
  Player: TXPlayer;
begin
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Player := GetPlayerByIndexFast(GetPlayersFast, playerindex);
  {$ELSE}
  if DMScript.GetPlayers <> nil then Player := DMScript.GetPlayers.GetPlayer(playerindex)
  else Player := nil;
  {$ENDIF}
  if Player <> nil then Result := ControlModeToString(Player.FControlModeInt)
  else Result := '';
end;
{ @end $6948D4 }

{ @routine $694920 DScriptGetCountOfPlayers }
function DScriptGetCountOfPlayers: Integer; stdcall;
{$IFDEF OC3_WIN64_PLAYER_OPT}
var
  Players: TXPlayers;
{$ENDIF}
begin
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Players := GetPlayersFast;
  if Players <> nil then
    Result := Players.FItems.Count
  else
    Result := 0;
  {$ELSE}
  if DMScript.GetPlayers <> nil then
    Result := DMScript.GetPlayers.Count
  else
    Result := 0;
  {$ENDIF}
end;
{ @end $694920 }

{ @routine $694944 DScriptGetPlayerNameByControlMode }
function DScriptGetPlayerNameByControlMode(const controlmode: AnsiString): AnsiString; stdcall;
var
  Mode: TXControlMode;
  Index: Integer;
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Players: TXPlayers;
  Items: TPersistentObjectList;
  ListPtr: PPointerObjectList;
  Player: TXPlayer;
  {$ENDIF}
begin
  Result := '';
  Mode := StringToControlMode(controlmode);
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Players := GetPlayersFast;
  if Players <> nil then
  begin
    Items := Players.FItems;
    ListPtr := Items.List;
    for Index := 0 to Items.Count - 1 do
    begin
      Player := TXPlayer(ListPtr^[Index]);
      if Player.FControlModeInt = Mode then
      begin
        Result := Player.FCurrentPlayerName;
        Exit;
      end;
    end;
  end;
  {$ELSE}
  if DMScript.GetPlayers <> nil then
    for Index := 0 to DMScript.GetPlayers.Count - 1 do
      if DMScript.GetPlayers.GetPlayer(Index).FControlModeInt = Mode then
      begin
        Result := DMScript.GetPlayers.GetPlayer(Index).FCurrentPlayerName;
        Exit;
      end;
  {$ENDIF}
end;
{ @end $694944 }

{ @routine $6949C4 DScriptGetPlayerNameInterfaceIO }
function DScriptGetPlayerNameInterfaceIO: AnsiString; stdcall;
{$IFDEF OC3_WIN64_PLAYER_OPT}
var
  Player: TXPlayer;
{$ENDIF}
begin
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Player := DMScript.FProject.FGameManager.FPlayer;
  if Player <> nil then
    Result := Player.FCurrentPlayerName
  else
    Result := '';
  {$ELSE}
  if DMScript.FProject.FGameManager.Player <> nil then
    Result := DMScript.FProject.FGameManager.Player.FCurrentPlayerName
  else
    Result := '';
  {$ENDIF}
end;
{ @end $6949C4 }

{ @routine $694A08 DScriptGetPlayerHandleInterfaceIO }
function DScriptGetPlayerHandleInterfaceIO: Integer; stdcall;
begin
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  if (DMScript.FProject <> nil) and (DMScript.FProject.FGameManager <> nil) then
    Result := PlayerObjToScriptHandleCached(DMScript.FProject.FGameManager.FPlayer)
  else
    Result := 0;
  {$ELSE}
  if DMScript.FProject.FGameManager <> nil then
    Result := PlayerObjToScriptHandle(DMScript.FProject.FGameManager.Player)
  else
    Result := 0;
  {$ENDIF}
end;
{ @end $694A08 }

{ @routine $694A2C DScriptGetPlayerIndexInterfaceIO }
function DScriptGetPlayerIndexInterfaceIO: Integer; stdcall;
var
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Player: TXPlayer;
  {$ELSE}
  Script: TXDMScript;
  {$ENDIF}
begin
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  if (DMScript.FProject <> nil) and (DMScript.FProject.FGameManager <> nil) then
  begin
    Player := DMScript.FProject.FGameManager.FPlayer;
    if Player <> nil then
      Result := GetPlayerIndexFast(Player)
    else
      Result := -1;
  end
  else
    Result := -1;
  {$ELSE}
  Script := DMScript;
  if Script.FProject.FGameManager <> nil then
  begin
    Result := DMScript.FProject.FGameManager.Player.GetPlayerIndex;
    Exit;
  end
  else
    Result := -1;
  {$ENDIF}
end;
{ @end $694A2C }

{ @routine $694A58 DScriptSetPlayerHandleInterfaceIO }
procedure DScriptSetPlayerHandleInterfaceIO(const plhandle: Integer); stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
    DMScript.FProject.FGameManager.DirectPlayer := Player;
end;
{ @end $694A58 }

{ @routine $694A88 DScriptCreatePlayer }
function DScriptCreatePlayer(const playername, racename, controlmode: AnsiString): Integer; stdcall;
var
  Player: TXPlayer;
begin
  Player := DMScript.FProject.FPlayers.Add;
  Player.SetPlayerRace(DMScript.FProject.Races.GetRaceByName(racename));
  Player.FCurrentPlayerName := playername;
  Player.SetControlMode(StringToControlMode(controlmode));
  Result := PlayerObjToScriptHandleCached(Player);
end;
{ @end $694A88 }

{ @routine $694AE0 DScriptCreatePlayerFirst }
function DScriptCreatePlayerFirst(const playername, racename, controlmode: AnsiString): Integer; stdcall;
var
  Player: TXPlayer;
begin
  Player := DMScript.FProject.FPlayers.AddFirst;
  Player.SetPlayerRace(DMScript.FProject.Races.GetRaceByName(racename));
  Player.FCurrentPlayerName := playername;
  Player.SetControlMode(StringToControlMode(controlmode));
  Result := PlayerObjToScriptHandleCached(Player);
end;
{ @end $694AE0 }

{ @routine $694B38 DScriptCreatePlayerInsert }
function DScriptCreatePlayerInsert(const playername, racename, controlmode: AnsiString; const index: Integer): Integer; stdcall;
var
  Player: TXPlayer;
begin
  Player := DMScript.FProject.FPlayers.Insert(index);
  if Player <> nil then
  begin
    Player.SetPlayerRace(DMScript.FProject.Races.GetRaceByName(racename));
    Player.FCurrentPlayerName := playername;
    Player.SetControlMode(StringToControlMode(controlmode));
  end;
  Result := PlayerObjToScriptHandleCached(Player);
end;
{ @end $694B38 }

{ @routine $694B98 DScriptExchangePlayerIndex }
procedure DScriptExchangePlayerIndex(const index1, index2: Integer); stdcall;
begin
  DMScript.FProject.FPlayers.Exchange(index1, index2);
end;
{ @end $694B98 }

{ @routine $694BB8 DScriptCreatePlayerGameObject2 }
function DScriptCreatePlayerGameObject2(const playername: AnsiString; const racename: AnsiString; const basename: AnsiString; const meshname: AnsiString; const materialname: AnsiString; positionx: Single; positiony: Single; positionz: Single): AnsiString; stdcall;
var
  Player: TXPlayer;
  Obj: TXGameObject;
  Position: TAffineVector;
begin
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Player := FindPlayerByNameFast(GetPlayersFast, playername);
  {$ELSE}
  if DMScript.GetPlayers <> nil then Player := TXPlayer(DMScript.GetPlayers.GetPlayerByName(playername))
  else Player := nil;
  {$ENDIF}
  Result := '';
  if Player <> nil then
  begin
    Position[0] := positionx;
    Position[1] := positiony;
    Position[2] := positionz;
    Obj := TXGameObject(Player.AddNewGameObject(racename, basename, Position,
      nil, nil, nil, nil, nil, nil, nil));
    if Obj <> nil then
    begin
      Result := Obj.GetCustomName;
      Obj.SetActorName(meshname);
      Obj.SetMaterialName(materialname);
    end;
  end;
end;
{ @end $694BB8 }

{ @routine $694C50 DScriptClearPlayers }
procedure DScriptClearPlayers; stdcall;
{$IFDEF CPUX86_64}{$IFDEF FPC}
var
  I: Integer;
{$ENDIF}{$ENDIF}
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  if DMScript.FProject.FPlayers <> nil then
    for I := DMScript.FProject.FPlayers.Count - 1 downto 0 do
      UnregisterPlayerAndObjects(DMScript.FProject.FPlayers.GetPlayer(I));
  {$ENDIF}{$ENDIF}
  DMScript.FProject.FPlayers.Clear;
end;
{ @end $694C50 }

{ @routine $694C64 DScriptGetIsEnemyPlayers }
function DScriptGetIsEnemyPlayers(const playername1: AnsiString; const playername2: AnsiString): Boolean; stdcall;
var
  Player, Other: TXPlayer;
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Players: TXPlayers;
  {$ENDIF}
begin
  Result := False;
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Players := GetPlayersFast;
  if Players <> nil then
  begin
    Player := FindPlayerByNameFast(Players, playername1);
    if Player <> nil then
    begin
      Other := FindPlayerByNameFast(Players, playername2);
      Result := ListContainsObjectFast(Player.FEnemies, Other);
    end;
  end;
  {$ELSE}
  if DMScript.GetPlayers <> nil then
  begin
    Player := TXPlayer(DMScript.GetPlayers.GetPlayerByName(playername1));
    Other := TXPlayer(DMScript.GetPlayers.GetPlayerByName(playername2));
    if Player <> nil then Result := Player.IsEnemyPlayer(Other);
  end;
  {$ENDIF}
end;
{ @end $694C64 }

{ @routine $694CB8 DScriptGetIsFriendPlayers }
function DScriptGetIsFriendPlayers(const playername1: AnsiString; const playername2: AnsiString): Boolean; stdcall;
var
  Player, Other: TXPlayer;
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Players: TXPlayers;
  {$ENDIF}
begin
  Result := False;
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Players := GetPlayersFast;
  if Players <> nil then
  begin
    Player := FindPlayerByNameFast(Players, playername1);
    if Player <> nil then
    begin
      Other := FindPlayerByNameFast(Players, playername2);
      Result := ListContainsObjectFast(Player.FAllies, Other);
    end;
  end;
  {$ELSE}
  if DMScript.GetPlayers <> nil then
  begin
    Player := TXPlayer(DMScript.GetPlayers.GetPlayerByName(playername1));
    Other := TXPlayer(DMScript.GetPlayers.GetPlayerByName(playername2));
    if Player <> nil then Result := Player.IsFriendPlayer(Other);
  end;
  {$ENDIF}
end;
{ @end $694CB8 }

{ @routine $694D0C DScriptGetIsFriendPlayersByHandle }
function DScriptGetIsFriendPlayersByHandle(playerhandle1: Integer; playerhandle2: Integer): Boolean; stdcall;
var
  Player: TXPlayer;
  Other: TXPlayer;
begin
  Result := False;
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  if GetPlayersFast <> nil then
  begin
    Player := ResolvePlayerByHandleFast(playerhandle1);
    if Player <> nil then
    begin
      Other := ResolvePlayerByHandleFast(playerhandle2);
      Result := ListContainsObjectFast(Player.FAllies, Other);
    end;
  end;
  {$ELSE}
  if DMScript.GetPlayers <> nil then
    begin
      Player := DMScript.GetPlayerByHandle(playerhandle1);
      Other := DMScript.GetPlayerByHandle(playerhandle2);
      if Player <> nil then
      Result := Player.IsFriendPlayer(Other);
    end;
  {$ENDIF}
end;
{ @end $694D0C }

{ @routine $694D54 DScriptGetIsEnemyPlayersByHandle }
function DScriptGetIsEnemyPlayersByHandle(playerhandle1: Integer; playerhandle2: Integer): Boolean; stdcall;
var
  Player: TXPlayer;
  Other: TXPlayer;
begin
  Result := False;
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  if GetPlayersFast <> nil then
  begin
    Player := ResolvePlayerByHandleFast(playerhandle1);
    if Player <> nil then
    begin
      Other := ResolvePlayerByHandleFast(playerhandle2);
      Result := ListContainsObjectFast(Player.FEnemies, Other);
    end;
  end;
  {$ELSE}
  if DMScript.GetPlayers <> nil then
    begin
      Player := DMScript.GetPlayerByHandle(playerhandle1);
      Other := DMScript.GetPlayerByHandle(playerhandle2);
      if Player <> nil then
      Result := Player.IsEnemyPlayer(Other);
    end;
  {$ENDIF}
end;
{ @end $694D54 }

{ @routine $694D9C DScriptCreatePlayerGameObjectHandle }
function DScriptCreatePlayerGameObjectHandle(const playername: AnsiString; const racename: AnsiString; const basename: AnsiString; positionx: Single; positiony: Single; positionz: Single): Integer; stdcall;
var
  Player: TXPlayer;
  Obj: TXGameObject;
  Position: TAffineVector;
begin
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Player := FindPlayerByNameFast(GetPlayersFast, playername);
  {$ELSE}
  if DMScript.GetPlayers <> nil then Player := DMScript.GetPlayers.GetPlayerByName(playername)
  else Player := nil;
  {$ENDIF}
  Result := 0;
  if Player <> nil then
  begin
    Position[0] := positionx;
    Position[1] := positiony;
    Position[2] := positionz;
    Obj := Player.AddNewGameObject(racename, basename, Position,
      nil, nil, nil, nil, nil, nil, nil);
    if Obj <> nil then Result := GameObjToScriptHandleCached(Obj) else Result := 0;
  end;
end;
{ @end $694D9C }

{ @routine $694E10 DScriptCreatePlayerGameObjectHandleByHandle }
function DScriptCreatePlayerGameObjectHandleByHandle(const playerhandle: Integer; const racename: AnsiString; const basename: AnsiString; positionx: Single; positiony: Single; positionz: Single): Integer; stdcall;
var
  Player: TXPlayer;
  Obj: TObject;
  Position: TAffineVector;
begin
  Player := ResolvePlayerByHandleFast(playerhandle);
  Result := 0;
  if Player <> nil then
  begin
    Position[0] := positionx;
    Position[1] := positiony;
    Position[2] := positionz;
    Obj := Player.AddNewGameObject(racename, basename, Position,
      nil, nil, nil, nil, nil, nil, nil);
    if Obj <> nil then Result := GameObjToScriptHandleCached(Obj);
  end;
end;
{ @end $694E10 }

{ @routine $694E68 DScriptGetCurrentPlayerName }
function DScriptGetCurrentPlayerName: AnsiString; stdcall;
{$IFDEF OC3_WIN64_PLAYER_OPT}
var
  Player: TXPlayer;
{$ENDIF}
begin
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Player := GetCurrentTagPlayerFast;
  if Player <> nil then
    Result := Player.FCurrentPlayerName
  else
    Result := '';
  {$ELSE}
  if DMScript.GetIsPlayerObject then
    Result := TXPlayer(DMScript.GetTagObject).FCurrentPlayerName
  else
    Result := '';
  {$ENDIF}
end;
{ @end $694E68 }

{ @routine $694EA0 DScriptGetPlayerCountOfEnemyPlayers }
function DScriptGetPlayerCountOfEnemyPlayers(const playername: AnsiString): Integer; stdcall;
var
  Player: TXPlayer;
begin
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Player := FindPlayerByNameFast(GetPlayersFast, playername);
  if Player <> nil then Result := Player.FEnemies.Count
  else Result := 0;
  {$ELSE}
  Player := TXPlayer(DMScript.GetPlayers.GetPlayerByName(playername));
  if Player <> nil then Result := Player.CountOfEnemyPlayers
  else Result := 0;
  {$ENDIF}
end;
{ @end $694EA0 }

{ @routine $694EC8 DScriptGetPlayerCountOfEnemyPlayersByHandle }
function DScriptGetPlayerCountOfEnemyPlayersByHandle(playerhandle: Integer): Integer; stdcall;
var
  Players: TXPlayers;
  Player: TXPlayer;
begin
  Result := 0;
  Players := GetPlayersFast;
  if Players <> nil then
  begin
    Player := ResolvePlayerByHandleFast(playerhandle);
    if Player <> nil then
      {$IFDEF OC3_WIN64_PLAYER_OPT}
      Result := Player.FEnemies.Count;
      {$ELSE}
      Result := Player.CountOfEnemyPlayers;
      {$ENDIF}
  end;
end;
{ @end $694EC8 }

{ @routine $694EFC DScriptGetEnemyPlayerNameByIndex }
function DScriptGetEnemyPlayerNameByIndex(const playername: AnsiString; index: Integer): AnsiString; stdcall;
var
  Player: TXPlayer;
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Enemies: TPersistentObjectList;
  {$ELSE}
  EnemyIndex: Integer;
  {$ENDIF}
begin
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Player := FindPlayerByNameFast(GetPlayersFast, playername);
  Result := '';
  if Player <> nil then
  begin
    Enemies := Player.FEnemies;
    if (index >= 0) and (index < Enemies.Count) then
      Result := TXPlayer(Enemies.List^[index]).FCurrentPlayerName;
  end;
  {$ELSE}
  Player := TXPlayer(DMScript.GetPlayers.GetPlayerByName(playername));
  EnemyIndex := index;
  Result := '';
  if (Player <> nil) and (EnemyIndex >= 0) and (EnemyIndex < Player.CountOfEnemyPlayers) then
    Result := Player.GetEnemyPlayer(EnemyIndex).FCurrentPlayerName;
  {$ENDIF}
end;
{ @end $694EFC }

{ @routine $694F50 DScriptGetEnemyPlayerHandleByIndex }
function DScriptGetEnemyPlayerHandleByIndex(playerhandle: Integer; index: Integer): Integer; stdcall;
var
  Player: TXPlayer;
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Enemies: TPersistentObjectList;
  {$ELSE}
  RelationIndex: Integer;
  {$ENDIF}
begin
  Result := 0;
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  if GetPlayersFast <> nil then
  begin
    Player := ResolvePlayerByHandleFast(playerhandle);
    if Player <> nil then
    begin
      Enemies := Player.FEnemies;
      if (index >= 0) and (index < Enemies.Count) then
        Result := PlayerObjToScriptHandleCached(TXPlayer(Enemies.List^[index]));
    end;
  end;
  {$ELSE}
  if DMScript.GetPlayers <> nil then
  begin
    Player := DMScript.GetPlayerByHandle(playerhandle);
    RelationIndex := index;
    if Player <> nil then
      if (RelationIndex >= 0) and (RelationIndex < Player.CountOfEnemyPlayers) then
        Result := PlayerObjToScriptHandle(DMScript.GetPlayers.GetPlayerByName(Player.GetEnemyPlayer(RelationIndex).FCurrentPlayerName));
  end;
  {$ENDIF}
end;
{ @end $694F50 }

{ @routine $694FB4 DScriptGetPlayerCountOfFriendPlayersByHandle }
function DScriptGetPlayerCountOfFriendPlayersByHandle(playerhandle: Integer): Integer; stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(playerhandle);
  if Player <> nil then
    {$IFDEF OC3_WIN64_PLAYER_OPT}
    Result := Player.FAllies.Count
    {$ELSE}
    Result := Player.CountOfFriendPlayers
    {$ENDIF}
  else
    Result := 0;
end;
{ @end $694FB4 }

{ @routine $694FD8 DScriptGetFriendPlayerHandleByIndex }
function DScriptGetFriendPlayerHandleByIndex(playerhandle: Integer; index: Integer): Integer; stdcall;
var
  Player: TXPlayer;
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Allies: TPersistentObjectList;
  {$ELSE}
  RelationIndex: Integer;
  {$ENDIF}
begin
  Result := 0;
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  if GetPlayersFast <> nil then
  begin
    Player := ResolvePlayerByHandleFast(playerhandle);
    if Player <> nil then
    begin
      Allies := Player.FAllies;
      if (index >= 0) and (index < Allies.Count) then
        Result := PlayerObjToScriptHandleCached(TXPlayer(Allies.List^[index]));
    end;
  end;
  {$ELSE}
  if DMScript.GetPlayers <> nil then
  begin
    Player := DMScript.GetPlayerByHandle(playerhandle);
    RelationIndex := index;
    if Player <> nil then
      if (RelationIndex >= 0) and (RelationIndex < Player.CountOfFriendPlayers) then
        Result := PlayerObjToScriptHandle(DMScript.GetPlayers.GetPlayerByName(Player.GetFriendPlayer(RelationIndex).FCurrentPlayerName));
  end;
  {$ENDIF}
end;
{ @end $694FD8 }

{ @routine $69503C DScriptGetPlayerHandleByName }
function DScriptGetPlayerHandleByName(const playername: AnsiString): Integer; stdcall;
begin
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Result := PlayerObjToScriptHandleCached(FindPlayerByNameFast(GetPlayersFast, playername));
  {$ELSE}
  Result := PlayerObjToScriptHandle(DMScript.GetPlayers.GetPlayerByName(playername));
  {$ENDIF}
end;
{ @end $69503C }

{ @routine $695058 DScriptSetPlayerStretchBrushRowsCount }
procedure DScriptSetPlayerStretchBrushRowsCount(plhandle: Integer; count: Integer); stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
    Player.StretchGroups.SetRowsCount(count);
end;
{ @end $695058 }

{ @routine $69507C DScriptGetPlayerStretchBrushRowsCount }
function DScriptGetPlayerStretchBrushRowsCount(plhandle: Integer): Integer; stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
    Result := Player.StretchGroups.GetRowsCount
  else
    Result := 0;
end;
{ @end $69507C }

{ @routine $6950A0 DScriptSetPlayerStretchBrushRowPriority }
procedure DScriptSetPlayerStretchBrushRowPriority(plhandle: Integer; row: Integer; priority: Integer); stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
    Player.StretchGroups.SetRowPriority(row, priority);
end;
{ @end $6950A0 }

{ @routine $6950C8 DScriptAddPlayerStretchBrushGroupHandle }
procedure DScriptAddPlayerStretchBrushGroupHandle(grhandle: Integer); stdcall;
var
  Group: TXGroup;
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  StretchGroups: TXStretchGroupCollection;
  {$ENDIF}
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
  begin
    {$IFDEF OC3_WIN64_PLAYER_OPT}
    StretchGroups := TXPlayer(Group.GetPlayer).StretchGroups;
    if StretchGroups.IndexOfGroup(Group) < 0 then
      StretchGroups.AddGroup(Group);
    {$ELSE}
    if TXPlayer(Group.GetPlayer).StretchGroups.IndexOfGroup(Group) < 0 then
      TXPlayer(Group.GetPlayer).StretchGroups.AddGroup(Group);
    {$ENDIF}
  end;
end;
{ @end $6950C8 }

{ @routine $69510C DScriptSetPlayerStretchBrushGroupHandle }
procedure DScriptSetPlayerStretchBrushGroupHandle(grhandle: Integer); stdcall;
var
  Group: TXGroup;
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  StretchGroups: TXStretchGroupCollection;
  {$ENDIF}
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
  begin
    {$IFDEF OC3_WIN64_PLAYER_OPT}
    StretchGroups := TXPlayer(Group.GetPlayer).StretchGroups;
    StretchGroups.ClearGroups;
    StretchGroups.AddGroup(Group);
    {$ELSE}
    TXPlayer(Group.GetPlayer).StretchGroups.ClearGroups;
    TXPlayer(Group.GetPlayer).StretchGroups.AddGroup(Group);
    {$ENDIF}
  end;
end;
{ @end $69510C }

{ @routine $695148 DScriptClearPlayerStretchBrushGroups }
procedure DScriptClearPlayerStretchBrushGroups(plhandle: Integer); stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
    Player.StretchGroups.ClearGroups;
end;
{ @end $695148 }

{ @routine $695168 DScriptApplyPlayerStretchBrush }
procedure DScriptApplyPlayerStretchBrush(plhandle: Integer); stdcall;
var
  Player: TXPlayer;
  I: Integer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
    if Player.StretchGroups.Completed then
      for I := Player.StretchGroups.GetGroupsCount - 1 downto 0 do
        TXGroup(Player.StretchGroups.GetGroupByIndex(I)).ApplyStretchBrush;
end;
{ @end $695168 }

{ @routine $6951B4 DScriptApplyGroupStretchBrush }
procedure DScriptApplyGroupStretchBrush(grhandle: Integer); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.ApplyStretchBrush;
end;
{ @end $6951B4 }

{ @routine $6951D4 DScriptSetPlayerStretchBrushCompleted }
procedure DScriptSetPlayerStretchBrushCompleted(plhandle: Integer; value: Boolean); stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
    Player.StretchGroups.Completed := value;
end;
{ @end $6951D4 }

{ @routine $6951F8 DScriptPlayerStretchBrushRayTrace }
procedure DScriptPlayerStretchBrushRayTrace(plhandle: Integer); stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
  begin
    DMScript.FProject.FGameManager.StretchBrushRayTrace(Player.StretchGroups);
  end;
end;
{ @end $6951F8 }

{ @routine $695228 DScriptGetPlayerStretchBrushGroupHandleByIndex }
function DScriptGetPlayerStretchBrushGroupHandleByIndex(plhandle: Integer; index: Integer): Integer; stdcall;
var
  Player: TXPlayer;
  GroupIndex: Integer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
  begin
    GroupIndex := index;
    if (GroupIndex >= 0) then
    begin
      if (GroupIndex < Player.StretchGroups.GetGroupsCount) then
      begin
        Result := GetScriptHandleByGroup(TXGroup(Player.StretchGroups.GetGroupByIndex(GroupIndex)));
        Exit;
      end;
    end;
    Result := 0;
    Exit;
  end
  else
    Result := 0;
end;
{ @end $695228 }

{ @routine $695270 DScriptGetPlayerStretchBrushCompleted }
function DScriptGetPlayerStretchBrushCompleted(plhandle: Integer): Boolean; stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
    Result := Player.StretchGroups.Completed
  else
    Result := False;
end;
{ @end $695270 }

{ @routine $695294 DScriptGetPlayerStretchBrushGroupsCount }
function DScriptGetPlayerStretchBrushGroupsCount(plhandle: Integer): Integer; stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
    Result := Player.StretchGroups.GetGroupsCount
  else
    Result := 0;
end;
{ @end $695294 }

{ @routine $6952B8 DScriptGetPlayerStretchBrushGroupCols }
function DScriptGetPlayerStretchBrushGroupCols(grhandle: Integer): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.FStretchBrushGroupCols
  else
    Result := 1;
end;
{ @end $6952B8 }

{ @routine $6952E0 DScriptGetPlayerStretchBrushGroupRows }
function DScriptGetPlayerStretchBrushGroupRows(grhandle: Integer): Integer; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.GetStretchBrushRows
  else
    Result := 1;
end;
{ @end $6952E0 }

{ @routine $695304 DScriptGetPlayerStretchBrushGroupTargetAngle }
function DScriptGetPlayerStretchBrushGroupTargetAngle(grhandle: Integer): Single; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.FStretchBrushGroupTargetAngle
  else
    Result := 0;
end;
{ @end $695304 }

{ @routine $695334 DScriptGetPlayerStretchBrushGroupTargetPositionX }
function DScriptGetPlayerStretchBrushGroupTargetPositionX(grhandle: Integer): Single; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.FStretchBrushGroupTargetPosition[0]
  else
    Result := 1;
end;
{ @end $695334 }

{ @routine $695364 DScriptGetPlayerStretchBrushGroupTargetPositionY }
function DScriptGetPlayerStretchBrushGroupTargetPositionY(grhandle: Integer): Single; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.FStretchBrushGroupTargetPosition[2]
  else
    Result := 1;
end;
{ @end $695364 }

{ @routine $695394 DScriptSetPlayerStretchBrushGroupCols }
procedure DScriptSetPlayerStretchBrushGroupCols(grhandle: Integer; cols: Integer); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.FStretchBrushGroupCols := cols;
end;
{ @end $695394 }

{ @routine $6953B8 DScriptSetPlayerStretchBrushGroupTargetAngle }
procedure DScriptSetPlayerStretchBrushGroupTargetAngle(grhandle: Integer; angle: Single); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
  begin
    Group.FStretchBrushGroupTargetAngle := angle;
    Group.FStretchBrushGroupTargetDirection := GetDirectionViaAngle(
      Group.FStretchBrushGroupTargetAngle - 90);
  end;
end;
{ @end $6953B8 }

{ @routine $69541C DScriptSetPlayerStretchBrushGroupTargetPosition }
procedure DScriptSetPlayerStretchBrushGroupTargetPosition(grhandle: Integer; x: Single; z: Single); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then Group.FStretchBrushGroupTargetPosition := AffineVectorMake(x, 0, z);
end;
{ @end $69541C }

{ @routine $695468 DScriptSetPlayerStretchBrushGroupWallMode }
procedure DScriptSetPlayerStretchBrushGroupWallMode(grhandle: Integer; aval: Boolean); stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Group.FStretchBrushGroupWallMode := aval;
end;
{ @end $695468 }

{ @routine $69548C DScriptGetPlayerStretchBrushGroupWallMode }
function DScriptGetPlayerStretchBrushGroupWallMode(grhandle: Integer): Boolean; stdcall;
var
  Group: TXGroup;
begin
  Group := DMScript.GetGroupByHandle(grhandle);
  if Group <> nil then
    Result := Group.FStretchBrushGroupWallMode
  else
    Result := False;
end;
{ @end $69548C }

{ @routine $6954B0 DScriptSetPlayerStretchBrushAdditiveMode }
procedure DScriptSetPlayerStretchBrushAdditiveMode(plhandle: Integer; aval: Boolean); stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
    Player.StretchGroups.AdditiveMode := aval;
end;
{ @end $6954B0 }

{ @routine $6954D4 DScriptGetPlayerStretchBrushAdditiveMode }
function DScriptGetPlayerStretchBrushAdditiveMode(plhandle: Integer): Boolean; stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
    Result := Player.StretchGroups.AdditiveMode
  else
    Result := False;
end;
{ @end $6954D4 }

{ @routine $6954F8 DScriptProcessPlayerSLogicFrmClassicDefence }
function DScriptProcessPlayerSLogicFrmClassicDefence(plhandle: Integer; posx: Single; posy: Single; usedirection: Boolean; dirx: Single; diry: Single): Boolean; stdcall;
var
  Player: TXPlayer;
  SavedDirection: Boolean;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
  begin
    posx := Player.StretchGroups.ClampX(posx);
    posy := Player.StretchGroups.ClampZ(posy);
    GetPlayersFast.ClassicDefence.Position := AffineVectorMake(posx, 0, posy);
    GetPlayersFast.ClassicDefence.Direction := AffineVectorMake(dirx, 0, diry);
    SavedDirection := GetPlayersFast.ClassicDefence.UseDirection;
    GetPlayersFast.ClassicDefence.UseDirection := usedirection;
    GetPlayersFast.ClassicDefence.Process(Player.StretchGroups);
    GetPlayersFast.ClassicDefence.UseDirection := SavedDirection;
    Result := Player.StretchGroups.Completed;
  end
  else
    Result := False;
end;
{ @end $6954F8 }

{ @routine $6955F0 DScriptProcessPlayerSLogicFrmClassicAttack }
function DScriptProcessPlayerSLogicFrmClassicAttack(plhandle: Integer; posx: Single; posy: Single; usedirection: Boolean; dirx: Single; diry: Single): Boolean; stdcall;
var
  Player: TXPlayer;
  SavedDirection: Boolean;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
  begin
    posx := Player.StretchGroups.ClampX(posx);
    posy := Player.StretchGroups.ClampZ(posy);
    GetPlayersFast.ClassicAttack.Position := AffineVectorMake(posx, 0, posy);
    GetPlayersFast.ClassicAttack.Direction := AffineVectorMake(dirx, 0, diry);
    SavedDirection := GetPlayersFast.ClassicAttack.UseDirection;
    GetPlayersFast.ClassicAttack.UseDirection := usedirection;
    GetPlayersFast.ClassicAttack.Process(Player.StretchGroups);
    GetPlayersFast.ClassicAttack.UseDirection := SavedDirection;
    Result := Player.StretchGroups.Completed;
  end
  else
    Result := False;
end;
{ @end $6955F0 }

{ @routine $6956E8 DScriptProcessPlayerSLogicFrmDeepDefence }
function DScriptProcessPlayerSLogicFrmDeepDefence(plhandle: Integer; posx: Single; posy: Single; usedirection: Boolean; dirx: Single; diry: Single): Boolean; stdcall;
var
  Player: TXPlayer;
  SavedDirection: Boolean;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
  begin
    posx := Player.StretchGroups.ClampX(posx);
    posy := Player.StretchGroups.ClampZ(posy);
    GetPlayersFast.DeepDefence.Position := AffineVectorMake(posx, 0, posy);
    GetPlayersFast.DeepDefence.Direction := AffineVectorMake(dirx, 0, diry);
    SavedDirection := GetPlayersFast.DeepDefence.UseDirection;
    GetPlayersFast.DeepDefence.UseDirection := usedirection;
    GetPlayersFast.DeepDefence.Process(Player.StretchGroups);
    GetPlayersFast.DeepDefence.UseDirection := SavedDirection;
    Result := Player.StretchGroups.Completed;
  end
  else
    Result := False;
end;
{ @end $6956E8 }

{ @routine $6957E0 DScriptProcessPlayerSLogicFrmDeepAttack }
function DScriptProcessPlayerSLogicFrmDeepAttack(plhandle: Integer; posx: Single; posy: Single; usedirection: Boolean; dirx: Single; diry: Single): Boolean; stdcall;
var
  Player: TXPlayer;
  SavedDirection: Boolean;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
  begin
    posx := Player.StretchGroups.ClampX(posx);
    posy := Player.StretchGroups.ClampZ(posy);
    GetPlayersFast.DeepAttack.Position := AffineVectorMake(posx, 0, posy);
    GetPlayersFast.DeepAttack.Direction := AffineVectorMake(dirx, 0, diry);
    SavedDirection := GetPlayersFast.DeepAttack.UseDirection;
    GetPlayersFast.DeepAttack.UseDirection := usedirection;
    GetPlayersFast.DeepAttack.Process(Player.StretchGroups);
    GetPlayersFast.DeepAttack.UseDirection := SavedDirection;
    Result := Player.StretchGroups.Completed;
  end
  else
    Result := False;
end;
{ @end $6957E0 }

{ @routine $6958D8 DScriptProcessPlayerSLogicFrmRightFlankDefence }
function DScriptProcessPlayerSLogicFrmRightFlankDefence(plhandle: Integer; posx: Single; posy: Single; usedirection: Boolean; dirx: Single; diry: Single): Boolean; stdcall;
var
  Player: TXPlayer;
  SavedDirection: Boolean;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
  begin
    posx := Player.StretchGroups.ClampX(posx);
    posy := Player.StretchGroups.ClampZ(posy);
    GetPlayersFast.RightFlankDefence.Position := AffineVectorMake(posx, 0, posy);
    GetPlayersFast.RightFlankDefence.Direction := AffineVectorMake(dirx, 0, diry);
    SavedDirection := GetPlayersFast.RightFlankDefence.UseDirection;
    GetPlayersFast.RightFlankDefence.UseDirection := usedirection;
    GetPlayersFast.RightFlankDefence.Process(Player.StretchGroups);
    GetPlayersFast.RightFlankDefence.UseDirection := SavedDirection;
    Result := Player.StretchGroups.Completed;
  end
  else
    Result := False;
end;
{ @end $6958D8 }

{ @routine $6959D0 DScriptProcessPlayerSLogicFrmRightFlankAttack }
function DScriptProcessPlayerSLogicFrmRightFlankAttack(plhandle: Integer; posx: Single; posy: Single; usedirection: Boolean; dirx: Single; diry: Single): Boolean; stdcall;
var
  Player: TXPlayer;
  SavedDirection: Boolean;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
  begin
    posx := Player.StretchGroups.ClampX(posx);
    posy := Player.StretchGroups.ClampZ(posy);
    GetPlayersFast.RightFlankAttack.Position := AffineVectorMake(posx, 0, posy);
    GetPlayersFast.RightFlankAttack.Direction := AffineVectorMake(dirx, 0, diry);
    SavedDirection := GetPlayersFast.RightFlankAttack.UseDirection;
    GetPlayersFast.RightFlankAttack.UseDirection := usedirection;
    GetPlayersFast.RightFlankAttack.Process(Player.StretchGroups);
    GetPlayersFast.RightFlankAttack.UseDirection := SavedDirection;
    Result := Player.StretchGroups.Completed;
  end
  else
    Result := False;
end;
{ @end $6959D0 }

{ @routine $695AC8 DScriptProcessPlayerSLogicFrmLeftFlankDefence }
function DScriptProcessPlayerSLogicFrmLeftFlankDefence(plhandle: Integer; posx: Single; posy: Single; usedirection: Boolean; dirx: Single; diry: Single): Boolean; stdcall;
var
  Player: TXPlayer;
  SavedDirection: Boolean;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
  begin
    posx := Player.StretchGroups.ClampX(posx);
    posy := Player.StretchGroups.ClampZ(posy);
    GetPlayersFast.LeftFlankDefence.Position := AffineVectorMake(posx, 0, posy);
    GetPlayersFast.LeftFlankDefence.Direction := AffineVectorMake(dirx, 0, diry);
    SavedDirection := GetPlayersFast.LeftFlankDefence.UseDirection;
    GetPlayersFast.LeftFlankDefence.UseDirection := usedirection;
    GetPlayersFast.LeftFlankDefence.Process(Player.StretchGroups);
    GetPlayersFast.LeftFlankDefence.UseDirection := SavedDirection;
    Result := Player.StretchGroups.Completed;
  end
  else
    Result := False;
end;
{ @end $695AC8 }

{ @routine $695BC0 DScriptProcessPlayerSLogicFrmLeftFlankAttack }
function DScriptProcessPlayerSLogicFrmLeftFlankAttack(plhandle: Integer; posx: Single; posy: Single; usedirection: Boolean; dirx: Single; diry: Single): Boolean; stdcall;
var
  Player: TXPlayer;
  SavedDirection: Boolean;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
  begin
    posx := Player.StretchGroups.ClampX(posx);
    posy := Player.StretchGroups.ClampZ(posy);
    GetPlayersFast.LeftFlankAttack.Position := AffineVectorMake(posx, 0, posy);
    GetPlayersFast.LeftFlankAttack.Direction := AffineVectorMake(dirx, 0, diry);
    SavedDirection := GetPlayersFast.LeftFlankAttack.UseDirection;
    GetPlayersFast.LeftFlankAttack.UseDirection := usedirection;
    GetPlayersFast.LeftFlankAttack.Process(Player.StretchGroups);
    GetPlayersFast.LeftFlankAttack.UseDirection := SavedDirection;
    Result := Player.StretchGroups.Completed;
  end
  else
    Result := False;
end;
{ @end $695BC0 }

{ @routine $695CB8 DScriptProcessPlayerSLogicFrmLine }
function DScriptProcessPlayerSLogicFrmLine(plhandle: Integer; posx: Single; posy: Single; usedirection: Boolean; dirx: Single; diry: Single): Boolean; stdcall;
var
  Player: TXPlayer;
  SavedDirection: Boolean;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
  begin
    posx := Player.StretchGroups.ClampX(posx);
    posy := Player.StretchGroups.ClampZ(posy);
    GetPlayersFast.Line.Position := AffineVectorMake(posx, 0, posy);
    GetPlayersFast.Line.Direction := AffineVectorMake(dirx, 0, diry);
    SavedDirection := GetPlayersFast.Line.UseDirection;
    GetPlayersFast.Line.UseDirection := usedirection;
    GetPlayersFast.Line.Process(Player.StretchGroups);
    GetPlayersFast.Line.UseDirection := SavedDirection;
    Result := Player.StretchGroups.Completed;
  end
  else
    Result := False;
end;
{ @end $695CB8 }

{ @routine $695DB0 DScriptProcessPlayerSLogicFrmPoint }
function DScriptProcessPlayerSLogicFrmPoint(plhandle: Integer; posx: Single; posy: Single; usedirection: Boolean; dirx: Single; diry: Single): Boolean; stdcall;
var
  Player: TXPlayer;
  SavedDirection: Boolean;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
  begin
    posx := Player.StretchGroups.ClampX(posx);
    posy := Player.StretchGroups.ClampZ(posy);
    GetPlayersFast.Point.Position := AffineVectorMake(posx, 0, posy);
    GetPlayersFast.Point.Direction := AffineVectorMake(dirx, 0, diry);
    SavedDirection := GetPlayersFast.Point.UseDirection;
    GetPlayersFast.Point.UseDirection := usedirection;
    GetPlayersFast.Point.Process(Player.StretchGroups);
    GetPlayersFast.Point.UseDirection := SavedDirection;
    Result := Player.StretchGroups.Completed;
  end
  else
    Result := False;
end;
{ @end $695DB0 }

{ @routine $695EA8 DScriptProcessPlayerSLogicFrmPointDot }
function DScriptProcessPlayerSLogicFrmPointDot(plhandle: Integer; posx: Single; posy: Single): Boolean; stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
  begin
    posx := Player.StretchGroups.ClampX(posx);
    posy := Player.StretchGroups.ClampZ(posy);
    GetPlayersFast.PointDot.Position := AffineVectorMake(posx, 0, posy);
    GetPlayersFast.PointDot.Process(Player.StretchGroups);
    Result := Player.StretchGroups.Completed;
  end
  else
    Result := False;
end;
{ @end $695EA8 }

{ @routine $695F38 DScriptProcessPlayerSLogicFrmAntiCover }
function DScriptProcessPlayerSLogicFrmAntiCover(plhandle: Integer): Boolean; stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
  begin
    GetPlayersFast.AntiCover.Process(Player.StretchGroups);
    Result := Player.StretchGroups.Completed;
  end
  else
    Result := False;
end;
{ @end $695F38 }

{ @routine $695F74 DScriptProcessPlayerStretchBrushLogicLines }
function DScriptProcessPlayerStretchBrushLogicLines(plhandle: Integer; fromx: Single; fromy: Single; tox: Single; toy: Single): Boolean; stdcall;
var
  Player: TXPlayer;
  Logic: TXStretchLogicLinesCollection;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
  begin
    Logic := GetPlayersFast.FStretchLines;
    fromx := Player.StretchGroups.ClampX(fromx);
    fromy := Player.StretchGroups.ClampZ(fromy);
    tox := Player.StretchGroups.ClampX(tox);
    toy := Player.StretchGroups.ClampZ(toy);
    Logic.FStartPoint := AffineVectorMake(fromx, 0, fromy);
    Logic.FEndPoint := AffineVectorMake(tox, 0, toy);
    Logic.Process(Player.StretchGroups);
    Result := Player.StretchGroups.Completed;
  end
  else
    Result := False;
end;
{ @end $695F74 }

{ @routine $69603C DScriptProcessPlayerSLogicFrmRotate }
procedure DScriptProcessPlayerSLogicFrmRotate(plhandle: Integer; posx: Single; posy: Single; dirx: Single; diry: Single; changepos: Boolean); stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
    with GetPlayersFast.FRotate do
    begin
      Position := AffineVectorMake(posx, 0, posy);
      Direction := AffineVectorMake(dirx, 0, diry);
      Process(Player.StretchGroups, changepos);
    end;
end;
{ @end $69603C }

{ @routine $6960C0 DScriptSetPlayersStretchBrushesMinDistance }
procedure DScriptSetPlayersStretchBrushesMinDistance(mindistance: Single); stdcall;
begin
  DMScript.FProject.FPlayers.FStretchLines.RowSpacing := mindistance;
  DMScript.FProject.FPlayers.ClassicDefence.RowSpacing := mindistance;
  DMScript.FProject.FPlayers.ClassicAttack.RowSpacing := mindistance;
  DMScript.FProject.FPlayers.DeepDefence.RowSpacing := mindistance;
  DMScript.FProject.FPlayers.DeepAttack.RowSpacing := mindistance;
  DMScript.FProject.FPlayers.RightFlankDefence.RowSpacing := mindistance;
  DMScript.FProject.FPlayers.RightFlankAttack.RowSpacing := mindistance;
  DMScript.FProject.FPlayers.LeftFlankDefence.RowSpacing := mindistance;
  DMScript.FProject.FPlayers.LeftFlankAttack.RowSpacing := mindistance;
  DMScript.FProject.FPlayers.AntiCover.RowSpacing := mindistance;
  DMScript.FProject.FPlayers.Line.RowSpacing := mindistance;
  TXFormationLogicPoint(DMScript.FProject.FPlayers.Point).MinGroupDistance := mindistance;
  DMScript.FProject.FPlayers.PointDot.RowSpacing := mindistance;
end;
{ @end $6960C0 }

{ @routine $6961CC DScriptPlayerCastCubes2d6ByHandle }
procedure DScriptPlayerCastCubes2d6ByHandle(playerhandle: Integer); stdcall;
var
  Players: TXPlayers;
  Player: TXPlayer;
begin
  Players := GetPlayersFast;
  if Players <> nil then
  begin
    Player := ResolvePlayerByHandleFast(playerhandle);
    if Player <> nil then
      Player.CastCubes2d6;
  end;
end;
{ @end $6961CC }

{ @routine $6961F8 DScriptGetPlayerFirstCubeByHandle }
function DScriptGetPlayerFirstCubeByHandle(playerhandle: Integer): Integer; stdcall;
var
  Players: TXPlayers;
  Player: TXPlayer;
begin
  Result := 0;
  Players := GetPlayersFast;
  if Players <> nil then
  begin
    Player := ResolvePlayerByHandleFast(playerhandle);
    if Player <> nil then
      Result := Player.FRandomX;
  end;
end;
{ @end $6961F8 }

{ @routine $696228 DScriptGetPlayerSecondCubeByHandle }
function DScriptGetPlayerSecondCubeByHandle(playerhandle: Integer): Integer; stdcall;
var
  Players: TXPlayers;
  Player: TXPlayer;
begin
  Result := 0;
  Players := GetPlayersFast;
  if Players <> nil then
  begin
    Player := ResolvePlayerByHandleFast(playerhandle);
    if Player <> nil then
      Result := Player.FRandomY;
  end;
end;
{ @end $696228 }

{ @routine $696258 DScriptGetPlayerCubeRandomValue }
function DScriptGetPlayerCubeRandomValue(playerhandle: Integer): Single; stdcall;
var
  Player: TXPlayer;
begin
  Result := 0.0;
  if GetPlayersFast <> nil then
  begin
    Player := ResolvePlayerByHandleFast(playerhandle);
    if (Player <> nil) then
    begin
      Result := Player.GetRandomValue;
      Exit;
    end
    else
    begin
      Exit;
    end;
  end;
end;
{ @end $696258 }

{ @routine $696294 DScriptGetPlayerGameObjectsCountByHandle }
function DScriptGetPlayerGameObjectsCountByHandle(playerhandle: Integer): Integer; stdcall;
var
  Players: TXPlayers;
  Player: TXPlayer;
begin
  Result := 0;
  Players := GetPlayersFast;
  if Players <> nil then
  begin
    Player := ResolvePlayerByHandleFast(playerhandle);
    if Player <> nil then
      {$IFDEF OC3_WIN64_PLAYER_OPT}
      Result := Player.FObjectPartition.FObjects.Count;
      {$ELSE}
      Result := Player.CountOfGameObject;
      {$ENDIF}
  end;
end;
{ @end $696294 }

{ @routine $6962C8 DScriptGetPlayerNameByHandle }
function DScriptGetPlayerNameByHandle(plhandle: Integer): AnsiString; stdcall;
var
  Player: TXPlayer;
begin
  Result := '';
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
    Result := Player.FCurrentPlayerName;
end;
{ @end $6962C8 }

{ @routine $6962FC DScriptGetPlayerIndexByHandle }
function DScriptGetPlayerIndexByHandle(plhandle: Integer): Integer; stdcall;
var
  Player: TXPlayer;
begin
  Result := -1;
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
    Result := GetPlayerIndexFast(Player);
end;
{ @end $6962FC }

{ @routine $696324 DScriptPlayerCalcGroupsInArmiesByHandle }
procedure DScriptPlayerCalcGroupsInArmiesByHandle(plhandle: Integer; enemyarmies: Boolean); stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
    if not enemyarmies then
      Player.Armies.CalcGroupsInArmies
    else
      Player.OpponentArmies.CalcGroupsInEnemyArmies;
end;
{ @end $696324 }

{ @routine $696354 DScriptPlayerCalcRectanglesInArmiesByHandle }
procedure DScriptPlayerCalcRectanglesInArmiesByHandle(plhandle: Integer; enemyarmies: Boolean); stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
    if not enemyarmies then
      Player.Armies.CalcRectanglesInArmies(False)
    else
      Player.OpponentArmies.CalcRectanglesInArmies(False);
end;
{ @end $696354 }

{ @routine $696388 DScriptPlayerCalcRectangleInArmyByHandle }
procedure DScriptPlayerCalcRectangleInArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean); stdcall;
var
  Player: TXPlayer;
  ArmyIndexValue: Integer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  ArmyIndexValue := armyindex;
  if Player <> nil then
    if not enemyarmy then
      Player.Armies.CalcRectangleInArmy(ArmyIndexValue, False)
    else
      Player.OpponentArmies.CalcRectangleInArmy(ArmyIndexValue, False);
end;
{ @end $696388 }

{ @routine $6963C0 DScriptPlayerCalcRectanglesInArmiesExtByHandle }
procedure DScriptPlayerCalcRectanglesInArmiesExtByHandle(plhandle: Integer; enemyarmies: Boolean; usedirection: Boolean); stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
    if not enemyarmies then
      Player.Armies.CalcRectanglesInArmies(usedirection)
    else
      Player.OpponentArmies.CalcRectanglesInArmies(usedirection);
end;
{ @end $6963C0 }

{ @routine $6963F8 DScriptPlayerCalcRectangleInArmyExtByHandle }
procedure DScriptPlayerCalcRectangleInArmyExtByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; usedirection: Boolean); stdcall;
var
  Player: TXPlayer;
  ArmyIndexValue: Integer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  ArmyIndexValue := armyindex;
  if Player <> nil then
    if not enemyarmy then
      Player.Armies.CalcRectangleInArmy(ArmyIndexValue, usedirection)
    else
      Player.OpponentArmies.CalcRectangleInArmy(ArmyIndexValue, usedirection);
end;
{ @end $6963F8 }

{ @routine $696434 DScriptGetPlayerArmyDistanceByHandle }
function DScriptGetPlayerArmyDistanceByHandle(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer): Single; stdcall;
var
  Player: TXPlayer;
  Other: TXPlayer;
  ArmyIndexValue: Integer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  ArmyIndexValue := armyindex;
  Other := ResolvePlayerByHandleFast(toplhandle);
  if (Player <> nil) and (Other <> nil) then
    Result := Player.Armies.GetArmyDistance(ArmyIndexValue, Other, toarmyindex)
  else
    Result := 0;
end;
{ @end $696434 }

{ @routine $696488 DScriptGetPlayerArmyRelativeQuarterByHandle }
function DScriptGetPlayerArmyRelativeQuarterByHandle(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer; fov: Single): Integer; stdcall;
var
  Index: Integer;
  Player: TXPlayer;
  Other: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  Index := armyindex;
  Other := ResolvePlayerByHandleFast(toplhandle);
  if (Player <> nil) and (Other <> nil) then
    Result := Ord(Player.Armies.GetArmyRelativeQuarter(Other, Index, toarmyindex, fov))
  else Result := 0;
end;
{ @end $696488 }

{ @routine $6964D8 DScriptGetPlayerArmyRelativeQuarterToGroupByHandle }
function DScriptGetPlayerArmyRelativeQuarterToGroupByHandle(plhandle: Integer; armyindex: Integer; togrhandle: Integer; fov: Single; enemyarmy: Boolean): Integer; stdcall;
var
  Index: Integer;
  Player: TXPlayer;
  TargetGroup: TXGroup;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  Index := armyindex;
  TargetGroup := DMScript.GetGroupByHandle(togrhandle);
  if (Player <> nil) and (TargetGroup <> nil) then
  begin
    if not enemyarmy then
      Result := Ord(Player.Armies.GetArmyRelativeQuarter(Index, TargetGroup, fov))
    else
      Result := Ord(Player.OpponentArmies.GetArmyRelativeQuarter(Index, TargetGroup, fov));
  end
  else Result := 0;
end;
{ @end $6964D8 }

{ @routine $696540 DScriptGetPlayerArmyIndexOfNameByHandle }
function DScriptGetPlayerArmyIndexOfNameByHandle(plhandle: Integer; const name: AnsiString; enemyarmy: Boolean): Integer; stdcall;
var
  Player: TXPlayer;
  ArmyName: AnsiString;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  ArmyName := name;
  if Player <> nil then
  begin
    if not (enemyarmy) then Result := Player.Armies.IndexOfName(ArmyName)
    else Result := Player.OpponentArmies.IndexOfName(ArmyName);
  end
  else Result := -1;
end;
{ @end $696540 }

{ @routine $6965C0 DScriptGetPlayerArmyNameOfIndex }
function DScriptGetPlayerArmyNameOfIndex(plhandle, armyindex: Integer; enemyarmy: Boolean): AnsiString; stdcall;
var
  Player: TXPlayer;
  Army: TXArmy;
  Index: Integer;
begin
  Index := armyindex;
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
  begin
    if not enemyarmy then Army := Player.Armies.GetArmy(Index)
    else Army := Player.OpponentArmies.GetArmy(Index);
    if Army <> nil then Result := Army.Name else Result := '';
  end
  else Result := '';
end;
{ @end $6965C0 }

{ @routine $696624 DScriptGetPlayerArmiesCountByHandle }
function DScriptGetPlayerArmiesCountByHandle(plhandle: Integer; enemyarmies: Boolean): Integer; stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
  begin
    {$IFDEF OC3_WIN64_PLAYER_OPT}
    if not enemyarmies then Result := Player.Armies.Items.Count
    else Result := Player.OpponentArmies.Items.Count;
    {$ELSE}
    if not enemyarmies then Result := Player.Armies.Count
    else Result := Player.OpponentArmies.Count;
    {$ENDIF}
  end
  else Result := 0;
end;
{ @end $696624 }

{ @routine $696658 DScriptGetPlayerGroupsCountInArmyByHandle }
function DScriptGetPlayerGroupsCountInArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean): Integer; stdcall;
var
  Player: TXPlayer;
  Index: Integer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  Index := armyindex;
  if Player <> nil then
  begin
    if not enemyarmy then Result := Player.Armies.GetGroupsCount(Index)
    else Result := Player.OpponentArmies.GetGroupsCount(Index);
  end
  else Result := 0;
end;
{ @end $696658 }

{ @routine $696690 DScriptGetPlayerGRHandleInArmyByHandle }
function DScriptGetPlayerGRHandleInArmyByHandle(plhandle: Integer; armyindex: Integer; groupindex: Integer; enemyarmy: Boolean): Integer; stdcall;
var
  Player: TXPlayer;
  ArmyNumber, GroupNumber: Integer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  ArmyNumber := armyindex;
  GroupNumber := groupindex;
  if Player <> nil then
  begin
    if not enemyarmy then
      Result := GetScriptHandleByGroup(TXGroup(Player.Armies.GetGroup(ArmyNumber, GroupNumber)))
    else Result := GetScriptHandleByGroup(TXGroup(Player.OpponentArmies.GetGroup(ArmyNumber, GroupNumber)));
  end
  else Result := 0;
end;
{ @end $696690 }

{ @routine $6966E4 DScriptPlayerRemoveGroupFromArmyByHandle }
procedure DScriptPlayerRemoveGroupFromArmyByHandle(plhandle: Integer; armyindex: Integer; groupindex: Integer; enemyarmy: Boolean); stdcall;
var
  Player: TXPlayer;
  ArmyIndexValue, GroupIndexValue: Integer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  ArmyIndexValue := armyindex;
  GroupIndexValue := groupindex;
  if Player <> nil then
  begin
    if not enemyarmy then
      Player.Armies.GetArmy(ArmyIndexValue).Groups.Delete(GroupIndexValue)
    else
      Player.OpponentArmies.GetArmy(ArmyIndexValue).Groups.Delete(GroupIndexValue);
  end;
end;
{ @end $6966E4 }

{ @routine $69673C DScriptGetPlayerArmyDirectionToArmyByHandle }
procedure DScriptGetPlayerArmyDirectionToArmyByHandle(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer; var dirx: Single; var diry: Single; var angle: Single); stdcall;
var
  Player: TXPlayer;
  ArmyIndexValue: Integer;
  OtherPlayer: TXPlayer;
  Army, OtherArmy: TXArmy;
  Front, TargetPosition, Direction: TAffineVector;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  ArmyIndexValue := armyindex;
  OtherPlayer := ResolvePlayerByHandleFast(toplhandle);
  dirx := 0;
  diry := 1;
  angle := 0;
  if (Player <> nil) and (OtherPlayer <> nil) then
  begin
    Army := Player.Armies.GetArmy(ArmyIndexValue);
    OtherArmy := OtherPlayer.Armies.GetArmy(toarmyindex);
    if (Army <> nil) and (OtherArmy <> nil) then
    begin
      Direction := VectorSubtract(OtherArmy.CalcPosition, Army.CalcPosition);
      Direction[1] := 0;
      if VectorLength(Direction) > 0.000001 then
        NormalizeVector(Direction)
      else
        Direction := XVector;
      dirx := Direction[0];
      diry := Direction[2];
      { Both army direction callbacks reload and store their outputs before computing the angle. }
      dirx := dirx;
      diry := diry;
      angle := RadToDeg(AngleBySinCos(dirx, diry));
    end;
  end;
end;
{ @end $69673C }

{ @routine $696868 DScriptGetPlayerArmyDirectionToGroupByHandle }
procedure DScriptGetPlayerArmyDirectionToGroupByHandle(plhandle: Integer; armyindex: Integer; togrhandle: Integer; enemyarmy: Boolean; var dirx: Single; var diry: Single; var angle: Single); stdcall;
var
  ArmyIndexValue: Integer;
  Index: Integer;
  Target: TXGroup;
  Group: TXGroup;
  Player: TXPlayer;
  Army: TXArmy;
  Front, TargetPosition, Direction: TAffineVector;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  ArmyIndexValue := armyindex;
  Target := DMScript.GetGroupByHandle(togrhandle);
  dirx := 0;
  diry := 0;
  angle := 0;
  if (Player <> nil) and (Target <> nil) then
  begin
    if not enemyarmy then
      Army := Player.Armies.GetArmy(ArmyIndexValue)
    else
      Army := Player.OpponentArmies.GetArmy(ArmyIndexValue);
    if Army <> nil then
    begin
      Target.FastCalcCentralPosition;
      Front := NullVector;
      for Index := 0 to Army.Groups.Count - 1 do
      begin
        Group := TXGroup(Army.Groups[Index]);
        Group.FastCalcCentralPosition;
        AddVector(Front, Group.GetCenterFirstRow);
      end;
      if Army.Groups.Count > 0 then
        ScaleVector(Front, 1 / Army.Groups.Count);
      TargetPosition := Target.Position;
      Direction := VectorSubtract(TargetPosition, Front);
      NormalizeVector(Direction);
      dirx := Direction[0];
      diry := Direction[2];
      angle := RadToDeg(AngleBySinCos(dirx, diry));
    end;
  end;
end;
{ @end $696868 }

{ @routine $6969D0 DScriptGetPlayerArmyPositionByHandle }
procedure DScriptGetPlayerArmyPositionByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; var posx: Single; var posy: Single); stdcall;
var
  Player: TXPlayer;
  Army: TXArmy;
  ArmyIndexValue: Integer;
  Point: TAffineVector;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  ArmyIndexValue := armyindex;
  posx := 0;
  posy := 0;
  if Player <> nil then
    begin
      if not enemyarmy then
      Army := Player.Armies.GetArmy(ArmyIndexValue)
    else
      Army := Player.OpponentArmies.GetArmy(ArmyIndexValue);
      if Army <> nil then
      begin
        Point := Army.CalcPosition;
        posx := Point[0];
        posy := Point[2];
      end;
    end;
end;
{ @end $6969D0 }

{ @routine $696A3C DScriptGetPlayerArmyWidthByHandle }
function DScriptGetPlayerArmyWidthByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean): Single; stdcall;
var
  Player: TXPlayer;
  Army: TXArmy;
  ArmyIndexValue: Integer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  ArmyIndexValue := armyindex;
  if Player <> nil then
    begin
      if not enemyarmy then
      Army := Player.Armies.GetArmy(ArmyIndexValue)
    else
      Army := Player.OpponentArmies.GetArmy(ArmyIndexValue);
      if Army <> nil then
      Result := VectorLength(VectorSubtract(Army.Bounds[0], Army.Bounds[1]))
    else
      Result := 0;
    end
  else
    Result := 0;
end;
{ @end $696A3C }

{ @routine $696AAC DScriptGetPlayerArmyHeightByHandle }
function DScriptGetPlayerArmyHeightByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean): Single; stdcall;
var
  Player: TXPlayer;
  Army: TXArmy;
  ArmyIndexValue: Integer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  ArmyIndexValue := armyindex;
  if Player <> nil then
    begin
      if not enemyarmy then
      Army := Player.Armies.GetArmy(ArmyIndexValue)
    else
      Army := Player.OpponentArmies.GetArmy(ArmyIndexValue);
      if Army <> nil then
      Result := VectorLength(VectorSubtract(Army.Bounds[1], Army.Bounds[2]))
    else
      Result := 0;
    end
  else
    Result := 0;
end;
{ @end $696AAC }

{ @routine $696B1C DScriptGetPlayerArmyDirectionByHandle }
procedure DScriptGetPlayerArmyDirectionByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; var dirx: Single; var diry: Single); stdcall;
var
  Player: TXPlayer;
  Army: TXArmy;
  ArmyIndexValue: Integer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  ArmyIndexValue := armyindex;
  dirx := 0;
  diry := 0;
  if Player <> nil then
    begin
      if not enemyarmy then
      Army := Player.Armies.GetArmy(ArmyIndexValue)
    else
      Army := Player.OpponentArmies.GetArmy(ArmyIndexValue);
      if Army <> nil then
      begin
        dirx := Army.Direction[0];
        diry := Army.Direction[2];
      end;
    end;
end;
{ @end $696B1C }

{ @routine $696B70 DScriptGetPlayerArmyValueByHandle }
function DScriptGetPlayerArmyValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const name: AnsiString): AnsiString; stdcall;
var
  Player: TXPlayer;
  Army: TXArmy;
  ArmyIndexValue: Integer;
  KeyName: AnsiString;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  ArmyIndexValue := armyindex;
  if not enemyarmy then
    Army := Player.Armies.GetArmy(ArmyIndexValue)
  else
    Army := Player.OpponentArmies.GetArmy(ArmyIndexValue);
  if (Player <> nil) and (Army <> nil) then
    begin
      KeyName := name;
      Result := Army.StateStack.GetValueByName(KeyName);
    end
  else
    Result := '';
end;
{ @end $696B70 }

{ @routine $696C0C DScriptSetPlayerArmyValueByHandle }
procedure DScriptSetPlayerArmyValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const name: AnsiString; const value: AnsiString); stdcall;
var
  Player: TXPlayer;
  Army: TXArmy;
  ArmyIndexValue: Integer;
  KeyName: AnsiString;
  NewValue: AnsiString;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  ArmyIndexValue := armyindex;
  if not enemyarmy then
    Army := Player.Armies.GetArmy(ArmyIndexValue)
  else
    Army := Player.OpponentArmies.GetArmy(ArmyIndexValue);
  if (Player <> nil) and (Army <> nil) then
    begin
      KeyName := name;
      NewValue := value;
      Army.StateStack.SetValueByName(KeyName, NewValue);
    end;
end;
{ @end $696C0C }

{ @routine $696CB0 DScriptGetPlayerArmyIntValueByHandle }
function DScriptGetPlayerArmyIntValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const name: AnsiString): Integer; stdcall;
var
  Player: TXPlayer;
  Army: TXArmy;
  ArmyIndexValue: Integer;
  KeyName: AnsiString;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  ArmyIndexValue := armyindex;
  if not enemyarmy then
    Army := Player.Armies.GetArmy(ArmyIndexValue)
  else
    Army := Player.OpponentArmies.GetArmy(ArmyIndexValue);
  if (Player <> nil) and (Army <> nil) then
    begin
      KeyName := name;
      Result := StrToIntDef(Army.StateStack.GetValueByName(KeyName), 0);
    end
  else
    Result := 0;
end;
{ @end $696CB0 }

{ @routine $696D5C DScriptSetPlayerArmyIntValueByHandle }
procedure DScriptSetPlayerArmyIntValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const name: AnsiString; value: Integer); stdcall;
var
  Player: TXPlayer;
  Army: TXArmy;
  ArmyIndexValue: Integer;
  KeyName: AnsiString;
  NewValue: Integer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  ArmyIndexValue := armyindex;
  if not enemyarmy then
    Army := Player.Armies.GetArmy(ArmyIndexValue)
  else
    Army := Player.OpponentArmies.GetArmy(ArmyIndexValue);
  if (Player <> nil) and (Army <> nil) then
    begin
      KeyName := name;
      NewValue := value;
      Army.StateStack.SetValueByName(KeyName, IntToStr(NewValue));
    end;
end;
{ @end $696D5C }

{ @routine $696E00 DScriptGetPlayerArmyFloatValueByHandle }
function DScriptGetPlayerArmyFloatValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const name: AnsiString): Single; stdcall;
var
  Player: TXPlayer;
  Army: TXArmy;
  ArmyIndexValue: Integer;
  KeyName: AnsiString;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  ArmyIndexValue := armyindex;
  if not enemyarmy then
    Army := Player.Armies.GetArmy(ArmyIndexValue)
  else
    Army := Player.OpponentArmies.GetArmy(ArmyIndexValue);
  if (Player <> nil) and (Army <> nil) then
    begin
      KeyName := name;
      Result := OSWUtils.StrToFloatDef(Army.StateStack.GetValueByName(KeyName), 0);
    end
  else
    Result := 0;
end;
{ @end $696E00 }

{ @routine $696EB8 DScriptSetPlayerArmyFloatValueByHandle }
procedure DScriptSetPlayerArmyFloatValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const name: AnsiString; value: Single); stdcall;
var
  Player: TXPlayer;
  Army: TXArmy;
  ArmyIndexValue: Integer;
  KeyName: AnsiString;
  NewValue: Single;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  ArmyIndexValue := armyindex;
  if not enemyarmy then
    Army := Player.Armies.GetArmy(ArmyIndexValue)
  else
    Army := Player.OpponentArmies.GetArmy(ArmyIndexValue);
  if (Player <> nil) and (Army <> nil) then
    begin
      KeyName := name;
      NewValue := value;
      Army.StateStack.SetValueByName(KeyName, FloatToStrDot(NewValue));
    end;
end;
{ @end $696EB8 }

{ @routine $696F6C DScriptSetPlayerArmyValueIndByHandle }
procedure DScriptSetPlayerArmyValueIndByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer; const value: AnsiString); stdcall;
var
  Player: TXPlayer;
  Army: TXArmy;
  ArmyIndexValue: Integer;
  KeyIndex: Integer;
  NewValue: AnsiString;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  ArmyIndexValue := armyindex;
  if not enemyarmy then
    Army := Player.Armies.GetArmy(ArmyIndexValue)
  else
    Army := Player.OpponentArmies.GetArmy(ArmyIndexValue);
  if (Player <> nil) and (Army <> nil) then
    begin
      KeyIndex := index;
      NewValue := value;
      Army.StateStack.SetValueByIndex(KeyIndex, NewValue);
    end;
end;
{ @end $696F6C }

{ @routine $697000 DScriptGetPlayerArmyValueIndByHandle }
function DScriptGetPlayerArmyValueIndByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer): AnsiString; stdcall;
var
  Player: TXPlayer;
  Army: TXArmy;
  ArmyIndexValue: Integer;
  KeyIndex: Integer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  ArmyIndexValue := armyindex;
  if not enemyarmy then
    Army := Player.Armies.GetArmy(ArmyIndexValue)
  else
    Army := Player.OpponentArmies.GetArmy(ArmyIndexValue);
  if (Player <> nil) and (Army <> nil) then
    begin
      KeyIndex := index;
      Result := Army.StateStack.GetValueByIndex(KeyIndex);
    end
  else
    Result := '';
end;
{ @end $697000 }

{ @routine $697064 DScriptGetPlayerArmyIntValueIndByHandle }
function DScriptGetPlayerArmyIntValueIndByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer): Integer; stdcall;
var
  Player: TXPlayer;
  Army: TXArmy;
  ArmyIndexValue: Integer;
  KeyIndex: Integer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  ArmyIndexValue := armyindex;
  if not enemyarmy then
    Army := Player.Armies.GetArmy(ArmyIndexValue)
  else
    Army := Player.OpponentArmies.GetArmy(ArmyIndexValue);
  if (Player <> nil) and (Army <> nil) then
    begin
      KeyIndex := index;
      Result := StrToIntDef(Army.StateStack.GetValueByIndex(KeyIndex), 0);
    end
  else
    Result := 0;
end;
{ @end $697064 }

{ @routine $6970FC DScriptSetPlayerArmyIntValueIndByHandle }
procedure DScriptSetPlayerArmyIntValueIndByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer; value: Integer); stdcall;
var
  Player: TXPlayer;
  Army: TXArmy;
  ArmyIndexValue: Integer;
  KeyIndex: Integer;
  NewValue: Integer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  ArmyIndexValue := armyindex;
  if not enemyarmy then
    Army := Player.Armies.GetArmy(ArmyIndexValue)
  else
    Army := Player.OpponentArmies.GetArmy(ArmyIndexValue);
  if (Player <> nil) and (Army <> nil) then
    begin
      KeyIndex := index;
      NewValue := value;
      Army.StateStack.SetValueByIndex(KeyIndex, IntToStr(NewValue));
    end;
end;
{ @end $6970FC }

{ @routine $697194 DScriptGetPlayerArmyFloatValueIndByHandle }
function DScriptGetPlayerArmyFloatValueIndByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer): Single; stdcall;
var
  Player: TXPlayer;
  Army: TXArmy;
  ArmyIndexValue: Integer;
  KeyIndex: Integer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  ArmyIndexValue := armyindex;
  if not enemyarmy then
    Army := Player.Armies.GetArmy(ArmyIndexValue)
  else
    Army := Player.OpponentArmies.GetArmy(ArmyIndexValue);
  if (Player <> nil) and (Army <> nil) then
    begin
      KeyIndex := index;
      Result := OSWUtils.StrToFloatDef(Army.StateStack.GetValueByIndex(KeyIndex), 0);
    end
  else
    Result := 0;
end;
{ @end $697194 }

{ @routine $697240 DScriptSetPlayerArmyFloatValueIndByHandle }
procedure DScriptSetPlayerArmyFloatValueIndByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer; value: Single); stdcall;
var
  Player: TXPlayer;
  Army: TXArmy;
  ArmyIndexValue: Integer;
  KeyIndex: Integer;
  NewValue: Single;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  ArmyIndexValue := armyindex;
  if not enemyarmy then
    Army := Player.Armies.GetArmy(ArmyIndexValue)
  else
    Army := Player.OpponentArmies.GetArmy(ArmyIndexValue);
  if (Player <> nil) and (Army <> nil) then
    begin
      KeyIndex := index;
      NewValue := value;
      Army.StateStack.SetValueByIndex(KeyIndex, FloatToStrDot(NewValue));
    end;
end;
{ @end $697240 }

{ @routine $6972E8 DScriptGetPlayerArmyDirectPathToArmy }
function DScriptGetPlayerArmyDirectPathToArmy(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer): Boolean; stdcall;
var
  Player: TXPlayer;
  Other: TXPlayer;
  ArmyIndexValue: Integer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  ArmyIndexValue := armyindex;
  Other := ResolvePlayerByHandleFast(toplhandle);
  if (Player <> nil) and (Other <> nil) then
    Result := Player.Armies.GetDirectPathToArmy(ArmyIndexValue, Other, toarmyindex)
  else
    Result := False;
end;
{ @end $6972E8 }

{ @routine $697330 DScriptGetPlayerCurrentPlHandle }
function DScriptGetPlayerCurrentPlHandle: Integer; stdcall;
{$IFDEF OC3_WIN64_PLAYER_OPT}
var
  Player: TXPlayer;
{$ENDIF}
begin
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Player := GetCurrentTagPlayerFast;
  if Player <> nil then
    Result := PlayerObjToScriptHandleCached(Player)
  else
    Result := 0;
  {$ELSE}
  if DMScript.GetIsPlayerObject then
    Result := PlayerObjToScriptHandle(TXPlayer(DMScript.GetTagObject))
  else
    Result := 0;
  {$ENDIF}
end;
{ @end $697330 }

{ @routine $69734C DScriptGetPlayersInitialArmyDist }
function DScriptGetPlayersInitialArmyDist: Single; stdcall;
var
  Players: TXPlayers;
begin
  Players := GetPlayersFast;
  if Players <> nil then
    Result := Players.FInitialArmyDist
  else
    Result := 0.0;
end;
{ @end $69734C }

{ @routine $697370 DScriptSetPlayersInitialArmyDist }
procedure DScriptSetPlayersInitialArmyDist(value: Single); stdcall;
var
  Players: TXPlayers;
begin
  Players := GetPlayersFast;
  if Players <> nil then
    Players.FInitialArmyDist := value;
end;
{ @end $697370 }

{ @routine $697390 DScriptGetPlayersDistKoef }
function DScriptGetPlayersDistKoef: Single; stdcall;
var
  Players: TXPlayers;
begin
  Players := GetPlayersFast;
  if Players <> nil then
    Result := Players.FDistKoef
  else
    Result := 0.0;
end;
{ @end $697390 }

{ @routine $6973B4 DScriptSetPlayersDistKoef }
procedure DScriptSetPlayersDistKoef(value: Single); stdcall;
var
  Players: TXPlayers;
begin
  Players := GetPlayersFast;
  if Players <> nil then
    Players.FDistKoef := value;
end;
{ @end $6973B4 }

{ @routine $6973D4 DScriptGetPlayerGrHandle }
function DScriptGetPlayerGrHandle(const playername: AnsiString; const groupname: AnsiString): Integer; stdcall;
var
  Group: TXGroup;
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Player: TXPlayer;
  Groups: TXGroups;
  I: Integer;
  {$ENDIF}
begin
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Result := 0;
  Player := FindPlayerByNameFast(GetPlayersFast, playername);
  if (Player <> nil) and (Player.FGroups <> nil) then
  begin
    Groups := TXGroups(Player.FGroups);
    for I := 0 to Groups.Count - 1 do
    begin
      Group := Groups.GetItems(I);
      if SameText(Group.GroupName, groupname) then
      begin
        TGroupHandle(Result)[ghPlayerIndex] := SmallInt(GetPlayerIndexFast(Player) or $8000);
        TGroupHandle(Result)[ghGroupIndex] := SmallInt(I or $8000);
        Exit;
      end;
    end;
  end;
  {$ELSE}
  Group := DMScript.GetGroupByInfo(playername, groupname);
  if Group <> nil then Result := GetScriptHandleByGroup(Group) else Result := 0;
  {$ENDIF}
end;
{ @end $6973D4 }

{ @routine $6973F8 DScriptGetPlayerGrHandleByHandle }
function DScriptGetPlayerGrHandleByHandle(const playerhandle: Integer; const groupname: AnsiString): Integer; stdcall;
var
  Player: TXPlayer;
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Groups: TXGroups;
  Group: TXGroup;
  I: Integer;
  {$ENDIF}
begin
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Result := 0;
  Player := ResolvePlayerByHandleFast(playerhandle);
  if (Player <> nil) and (Player.FGroups <> nil) then
  begin
    Groups := TXGroups(Player.FGroups);
    for I := 0 to Groups.Count - 1 do
    begin
      Group := Groups.GetItems(I);
      if SameText(Group.GroupName, groupname) then
      begin
        TGroupHandle(Result)[ghPlayerIndex] := SmallInt(GetPlayerIndexFast(Player) or $8000);
        TGroupHandle(Result)[ghGroupIndex] := SmallInt(I or $8000);
        Exit;
      end;
    end;
  end;
  {$ELSE}
  Player := DMScript.GetPlayerByHandle(playerhandle);
  if Player = nil then
    Result := 0
  else
    Result := GetScriptHandleByGroup(TXGroups(Player.FGroups).GetGroupByName(groupname));
  {$ENDIF}
end;
{ @end $6973F8 }

{ @routine $697428 DScriptPlayerSaveCurrentArmiesRectanglesByHandle }
procedure DScriptPlayerSaveCurrentArmiesRectanglesByHandle(plhandle: Integer; enemyarmies: Boolean); stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
    if not enemyarmies then
      Player.Armies.SaveCurrentRectangles
    else
      Player.OpponentArmies.SaveCurrentRectangles;
end;
{ @end $697428 }

{ @routine $697458 DScriptGetPlayerArmiesCalcNeededByHandle }
function DScriptGetPlayerArmiesCalcNeededByHandle(plhandle: Integer; enemyarmies: Boolean): Boolean; stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
  begin
    if not enemyarmies then Result := Player.Armies.ArmiesCalcNeeded
    else Result := Player.OpponentArmies.ArmiesCalcNeeded;
  end
  else Result := False;
end;
{ @end $697458 }

{ @routine $69748C DScriptGetPlayerArmyFrontCenterDistToArmyByHandle }
function DScriptGetPlayerArmyFrontCenterDistToArmyByHandle(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer): Single; stdcall;
var
  Player: TXPlayer;
  Other: TXPlayer;
  ArmyIndexValue: Integer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  ArmyIndexValue := armyindex;
  Other := ResolvePlayerByHandleFast(toplhandle);
  if (Player <> nil) and (Other <> nil) then
    Result := Player.Armies.GetArmyFrontCenterToArmyPositionDistance(ArmyIndexValue, Other, toarmyindex)
  else
    Result := 0;
end;
{ @end $69748C }

{ @routine $6974E0 DScriptGetPlayerArmyFrontCenterByHandle }
procedure DScriptGetPlayerArmyFrontCenterByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; var posx: Single; var posz: Single); stdcall;
var
  Player: TXPlayer;
  Army: TXArmy;
begin
  posx := 0;
  posz := 0;
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
    begin
      if not enemyarmy then
      Army := Player.Armies.GetArmy(armyindex)
    else
      Army := Player.OpponentArmies.GetArmy(armyindex);
      if Army <> nil then
      begin
        posx := Army.Front[0];
        posz := Army.Front[2];
      end;
    end;
end;
{ @end $6974E0 }

{ @routine $69753C DScriptGetPlayerArmyFrontCenterDirToArmyByHandle }
procedure DScriptGetPlayerArmyFrontCenterDirToArmyByHandle(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer; var dirx: Single; var diry: Single; var angle: Single); stdcall;
var
  Player: TXPlayer;
  ArmyIndexValue: Integer;
  OtherPlayer: TXPlayer;
  Army, OtherArmy: TXArmy;
  Front, TargetPosition, Direction: TAffineVector;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  ArmyIndexValue := armyindex;
  OtherPlayer := ResolvePlayerByHandleFast(toplhandle);
  dirx := 0;
  diry := 1;
  angle := 0;
  if (Player <> nil) and (OtherPlayer <> nil) then
  begin
    Army := Player.Armies.GetArmy(ArmyIndexValue);
    OtherArmy := OtherPlayer.Armies.GetArmy(toarmyindex);
    if (Army <> nil) and (OtherArmy <> nil) then
    begin
      Direction := VectorSubtract(Army.Front, OtherArmy.CalcPosition);
      Direction[1] := 0;
      if VectorLength(Direction) > 0.000001 then
        NormalizeVector(Direction)
      else
        Direction := XVector;
      dirx := Direction[0];
      diry := Direction[2];
      dirx := dirx;
      diry := diry;
      angle := RadToDeg(AngleBySinCos(dirx, diry));
    end;
  end;
end;
{ @end $69753C }

{ @routine $697660 DScriptPlayerRemoveArmyByHandle }
procedure DScriptPlayerRemoveArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean); stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
    if Player.Armies.Count > armyindex then
      if not enemyarmy then
        Player.Armies.Delete(armyindex)
      else
        Player.OpponentArmies.Delete(armyindex);
end;
{ @end $697660 }

{ @routine $6976A8 DScriptPlayerAddArmyByHandle }
function DScriptPlayerAddArmyByHandle(plhandle: Integer; enemyarmy: Boolean): Integer; stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
    if enemyarmy then
    begin
      Player.OpponentArmies.Add;
      Result := Player.OpponentArmies.Count - 1;
    end
    else
    begin
      Player.Armies.Add;
      Result := Player.Armies.Count - 1;
    end;
end;
{ @end $6976A8 }

{ @routine $6976F8 DScriptPlayerAddGroupToArmyByHandle }
function DScriptPlayerAddGroupToArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; grouphandle: Integer): Integer; stdcall;
var
  Player: TXPlayer;
  Army: TXArmy;
  Group: TXGroup;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  Result := -1;
  if Player <> nil then
  begin
    if enemyarmy then
      Army := Player.OpponentArmies.GetArmy(armyindex)
    else
      Army := Player.Armies.GetArmy(armyindex);
    if Army <> nil then
    begin
      Group := DMScript.GetGroupByHandle(grouphandle);
      if Group <> nil then
      begin
        if Army.Groups.IndexOf(Group) = -1 then
          Army.Groups.Add(Group);
        if enemyarmy = False then
          Group.ArmyIndex := armyindex;
        Result := Army.Groups.IndexOf(Group);
      end;
    end;
  end;
end;
{ @end $6976F8 }

{ @routine $697788 DScriptPlayerArmySetNameByHandle }
procedure DScriptPlayerArmySetNameByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; name: AnsiString); stdcall;
var
  Player: TXPlayer;
  Army: TXArmy;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
  begin
    if enemyarmy then
      Army := Player.OpponentArmies.GetArmy(armyindex)
    else
      Army := Player.Armies.GetArmy(armyindex);
    if Army <> nil then
      Army.Name := name;
  end;
end;
{ @end $697788 }

{ @routine $697808 DScriptGetPlayerArmyDistAndDirToArmyByHandle }
procedure DScriptGetPlayerArmyDistAndDirToArmyByHandle(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer; var dist: Single; var dirx: Single; var diry: Single); stdcall;
var
  Player: TXPlayer;
  Other: TXPlayer;
  Direction: TAffineVector;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  Other := ResolvePlayerByHandleFast(toplhandle);
  if (Player <> nil) and (Other <> nil) then
    begin
      Player.Armies.GetArmyDistanceAndDirection(armyindex, Other, toarmyindex, dist, Direction);
      dirx := Direction[0];
      diry := Direction[2];
    end
  else
    begin
      dist := 0;
      dirx := 1;
      diry := 0;
    end;
end;
{ @end $697808 }

{ @routine $69787C DScriptGetPlayerArmyDistToEnemyArmyByHandle }
function DScriptGetPlayerArmyDistToEnemyArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer): Single; stdcall;
var
  Player: TXPlayer;
  Army: TXArmy;
  EnemyArmy: TXArmy;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
  begin
    Army := Player.Armies.GetArmy(armyindex);
    EnemyArmy := Player.OpponentArmies.GetArmy(enemyarmyindex);
    if (Army <> nil) then
    begin
      if (EnemyArmy <> nil) then
      begin
        Result := Player.Armies.GetArmyDistanceToEnemyArmy(armyindex, enemyarmyindex);
        Exit;
      end;
    end;
    Result := 0.0;
    Exit;
  end
  else
    Result := 0.0;
end;
{ @end $69787C }

{ @routine $6978E0 DScriptGetPlayerArmyRelativeQuarterToEnemyArmyByHandle }
function DScriptGetPlayerArmyRelativeQuarterToEnemyArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer; fov: Single): Integer; stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
  begin
    Result := Ord(Player.Armies.GetArmyRelativeQuarterToEnemyArmy(armyindex, enemyarmyindex, fov));
    Exit;
  end
  else
  begin
    Result := 0;
    Exit;
  end;
end;
{ @end $6978E0 }

{ @routine $697914 DScriptGetPlayerArmyDirectionToEnemyArmyByHandle }
procedure DScriptGetPlayerArmyDirectionToEnemyArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer; var dirx: Single; var diry: Single; var angle: Single); stdcall;
var
  Player: TXPlayer;
  Army, OtherArmy: TXArmy;
  Direction: TAffineVector;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  dirx := 0;
  diry := 1;
  angle := 0;
  if (Player <> nil) then
  begin
    Army := Player.Armies.GetArmy(armyindex);
    OtherArmy := Player.OpponentArmies.GetArmy(enemyarmyindex);
    if (Army <> nil) and (OtherArmy <> nil) then
    begin
      Direction := VectorSubtract(OtherArmy.CalcPosition, Army.CalcPosition);
      Direction[1] := 0;
      if VectorLength(Direction) > 0.000001 then
        NormalizeVector(Direction)
      else
        Direction := XVector;
      dirx := Direction[0];
      diry := Direction[2];
      angle := RadToDeg(AngleBySinCos(Direction[0], Direction[2]));
    end;
  end;
end;
{ @end $697914 }

{ @routine $697A14 DScriptGetPlayerArmyDirectPathToEnemyArmy }
function DScriptGetPlayerArmyDirectPathToEnemyArmy(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer): Boolean; stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
    Result := Player.Armies.GetDirectPathToEnemyArmy(armyindex, enemyarmyindex)
  else
    Result := False;
end;
{ @end $697A14 }

{ @routine $697A40 DScriptGetPlayerArmyFrontCenterDistToEnemyArmyByHandle }
function DScriptGetPlayerArmyFrontCenterDistToEnemyArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer): Single; stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
    Result := Player.Armies.GetArmyFrontCenterToEnemyArmyPositionDistance(armyindex, enemyarmyindex)
  else
    Result := 0;
end;
{ @end $697A40 }

{ @routine $697A78 DScriptGetPlayerArmyFrontCenterDirToEnemyArmyByHandle }
procedure DScriptGetPlayerArmyFrontCenterDirToEnemyArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer; var dirx: Single; var diry: Single; var angle: Single); stdcall;
var
  Player: TXPlayer;
  Army, OtherArmy: TXArmy;
  Front, TargetPosition, Direction: TAffineVector;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  dirx := 0;
  diry := 1;
  angle := 0;
  if (Player <> nil) then
  begin
    Army := Player.Armies.GetArmy(armyindex);
    OtherArmy := Player.OpponentArmies.GetArmy(enemyarmyindex);
    if (Army <> nil) and (OtherArmy <> nil) then
    begin
      Direction := VectorSubtract(Army.Front, OtherArmy.CalcPosition);
      Direction[1] := 0;
      if VectorLength(Direction) > 0.000001 then
        NormalizeVector(Direction)
      else
        Direction := XVector;
      dirx := Direction[0];
      diry := Direction[2];
      angle := RadToDeg(AngleBySinCos(Direction[0], Direction[2]));
    end;
  end;
end;
{ @end $697A78 }

{ @routine $697B6C DScriptGetPlayerArmyDistAndDirToEnemyArmyByHandle }
procedure DScriptGetPlayerArmyDistAndDirToEnemyArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer; var dist: Single; var dirx: Single; var diry: Single); stdcall;
var
  Player: TXPlayer;
  Point: TAffineVector;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
  begin
    Player.Armies.GetArmyDistanceAndDirectionToEnemyArmy(armyindex, enemyarmyindex, dist, Point);
    dirx := Point[0];
    diry := Point[2];
  end
  else
  begin
    dist := 0;
    dirx := 1;
    diry := 0;
  end;
end;
{ @end $697B6C }

{ @routine $697BC8 DScriptSetPlayerArmyStretchPosByHandle }
procedure DScriptSetPlayerArmyStretchPosByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; posx: Single; posz: Single); stdcall;
var
  Player: TXPlayer;
  Army: TXArmy;
  Point: TAffineVector;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
    begin
      if not enemyarmy then
      Army := Player.Armies.GetArmy(armyindex)
    else
      Army := Player.OpponentArmies.GetArmy(armyindex);
      if Army <> nil then
      begin
        Point[0] := posx;
        Point[1] := 0;
        Point[2] := posz;
        Army.Rear := Point;
      end;
    end;
end;
{ @end $697BC8 }

{ @routine $697C34 DScriptGetPlayerArmyStretchPosByHandle }
procedure DScriptGetPlayerArmyStretchPosByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; var posx: Single; var posz: Single); stdcall;
var
  Player: TXPlayer;
  Army: TXArmy;
  Point: TAffineVector;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
    begin
      if not enemyarmy then
      Army := Player.Armies.GetArmy(armyindex)
    else
      Army := Player.OpponentArmies.GetArmy(armyindex);
      if Army <> nil then
      begin
        Point := Army.Rear;
        posx := Point[0];
        posz := Point[2];
      end;
    end;
end;
{ @end $697C34 }

{ @routine $697CA0 DScriptGetPlayerArmyStretchPosDistAndDirToArmy }
procedure DScriptGetPlayerArmyStretchPosDistAndDirToArmy(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer; dist: Single; dirx: Single; diry: Single); stdcall;
var
  Player: TXPlayer;
  Other: TXPlayer;
  Direction: TAffineVector;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  Other := ResolvePlayerByHandleFast(toplhandle);
  if (Player <> nil) and (Other <> nil) then
    begin
      Player.Armies.GetArmyStretchPosDistAndDir(armyindex, Other, toarmyindex, dist, Direction);
      dirx := Direction[0];
      diry := Direction[2];
    end
  else
    begin
      dist := 0;
      dirx := 1;
      diry := 0;
    end;
end;
{ @end $697CA0 }

{ @routine $697CF4 DScriptGetPlayerArmyStretchPosDistAndDirToEnemyArmy }
procedure DScriptGetPlayerArmyStretchPosDistAndDirToEnemyArmy(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer; var dist: Single; var dirx: Single; var diry: Single); stdcall;
var
  Player: TXPlayer;
  Point: TAffineVector;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
  begin
    Player.Armies.GetArmyStretchPosDistAndDirToEnemyArmy(armyindex, enemyarmyindex, dist, Point);
    dirx := Point[0];
    diry := Point[2];
  end
  else
  begin
    dist := 0;
    dirx := 1;
    diry := 0;
  end;
end;
{ @end $697CF4 }

{ @routine $697D50 DScriptGetPlayersLogicPointMaxDistance }
function DScriptGetPlayersLogicPointMaxDistance: Single; stdcall;
begin
  Result := TXFormationLogicPoint(GetPlayersFast.Point).MaxGroupDistance;
end;
{ @end $697D50 }

{ @routine $697D6C DScriptPlayerArmyCheckLineToEnemyArmy }
function DScriptPlayerArmyCheckLineToEnemyArmy(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer): Boolean; stdcall;
var
  Start, Target: TAffineVector;
  Player: TXPlayer;
  Army, Enemy: TXArmy;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
  begin
    Army := Player.Armies.GetArmy(armyindex);
    Enemy := Player.OpponentArmies.GetArmy(enemyarmyindex);
    if (Army = nil) or (Enemy = nil) then Exit;
    if Army.Groups.Count > 0 then
    begin
      Start := Army.Front;
      Target := Enemy.CalcPosition;
      Result := TXGroup(Army.Groups.Items[0]).CheckLine(Start, Target, 0.5);
    end
    else Result := True;
  end
  else Result := True;
end;
{ @end $697D6C }

{ @routine $697E0C DScriptPlayerArmyCheckLineToPoint }
function DScriptPlayerArmyCheckLineToPoint(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; x, y: Single): Boolean; stdcall;
var
  Player: TXPlayer;
  Army: TXArmy;
  Start, Finish: TAffineVector;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
  begin
    Army := Player.Armies.GetArmy(armyindex);
    if Army = nil then Exit;
    if Army.Groups.Count > 0 then
    begin
      Start := Army.CalcPosition;
      Finish[0] := x;
      Finish[1] := 0;
      Finish[2] := y;
      Result := TXGroup(Army.Groups.Get(0)).CheckLine(Start, Finish, 0.5);
    end
    else Result := True;
  end
  else Result := True;
end;
{ @end $697E0C }

{ @routine $697E88 DScriptPlayerArmyCheckLinePointToPoint }
function DScriptPlayerArmyCheckLinePointToPoint(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; x1, y1, x2, y2: Single): Boolean; stdcall;
var
  Player: TXPlayer;
  Army: TXArmy;
  Start, Finish: TAffineVector;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
  begin
    Army := Player.Armies.GetArmy(armyindex);
    if Army = nil then Exit;
    if Army.Groups.Count > 0 then
    begin
      Start[0] := x1;
      Start[1] := 0;
      Start[2] := y1;
      Finish[0] := x2;
      Finish[1] := 0;
      Finish[2] := y2;
      Result := TXGroup(Army.Groups.Get(0)).CheckLine(Start, Finish, 0.5);
    end
    else Result := True;
  end
  else Result := True;
end;
{ @end $697E88 }

{ @routine $697F0C DScriptPlayerArmyTestLineToEnemyArmy }
function DScriptPlayerArmyTestLineToEnemyArmy(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer; var resx, resy: Single): Boolean; stdcall;
var
  Start, Target, Point: TAffineVector;
  Player: TXPlayer;
  Army, Enemy: TXArmy;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
  begin
    Army := Player.Armies.GetArmy(armyindex);
    Enemy := Player.OpponentArmies.GetArmy(enemyarmyindex);
    if (Army = nil) or (Enemy = nil) then Exit;
    if Army.Groups.Count > 0 then
    begin
      Start := Army.Front;
      Target := Enemy.CalcPosition;
      Result := TXGroup(Army.Groups.Items[0]).TraceLine(Start, Target, Point, 0.5);
      resx := Point[0];
      resy := Point[2];
    end
    else Result := True;
  end
  else Result := True;
end;
{ @end $697F0C }

{ @routine $697FC4 DScriptPlayerArmyTestLineToPoint }
function DScriptPlayerArmyTestLineToPoint(plhandle: Integer; armyindex: Integer; x, y: Single; var resx, resy: Single): Boolean; stdcall;
var
  Start, Target, Point: TAffineVector;
  Player: TXPlayer;
  Army: TXArmy;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
  begin
    Army := Player.Armies.GetArmy(armyindex);
    if (Army <> nil) and (Army.Groups.Count > 0) then
    begin
      Start := Army.Front;
      SetVector(Target, x, 0, y);
      Result := TXGroup(Army.Groups.Items[0]).TraceLine(Start, Target, Point, 0.5);
      resx := Point[0];
      resy := Point[2];
    end
    else Result := True;
  end
  else Result := True;
end;
{ @end $697FC4 }

{ @routine $698060 DScriptPlayerArmyGroupSideLeftRight }
function DScriptPlayerArmyGroupSideLeftRight(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; groupindex: Integer): Integer; stdcall;
var
  Player: TXPlayer;
  Army: TXArmy;
  Group: TXGroup;
  Center, Direction, GroupPosition, Offset, Cross: TAffineVector;
begin
  Result := 0;
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
  begin
    Army := Player.Armies.GetArmy(armyindex);
    if Army <> nil then
    begin
      Group := TXGroup(Army.Groups[groupindex]);
      if Group <> nil then
      begin
        Center := Army.CalcPosition;
        GroupPosition := Group.Position;
        Direction := Army.Direction;
        Direction[1] := 0;
        NormalizeVector(Direction);
        Offset := VectorSubtract(GroupPosition, Center);
        Offset[1] := 0;
        NormalizeVector(Offset);
        Cross := VectorCrossProduct(Direction, Offset);
        if Cross[1] < 0 then
          Result := 1
        else
          Result := 2;
      end;
    end;
  end;
end;
{ @end $698060 }

{ @routine $698134 DScriptSetPlayersLogicPointMaxDistance }
procedure DScriptSetPlayersLogicPointMaxDistance(amaxdistance: Single); stdcall;
begin
  TXFormationLogicPoint(GetPlayersFast.Point).MaxGroupDistance := amaxdistance;
end;
{ @end $698134 }

{ @routine $698150 DScriptGetPlayersLogicPointMaxAngle }
function DScriptGetPlayersLogicPointMaxAngle: Single; stdcall;
begin
  Result := TXFormationLogicPoint(GetPlayersFast.Point).MaxDirectionSpread;
end;
{ @end $698150 }

{ @routine $69816C DScriptSetPlayersLogicPointMaxAngle }
procedure DScriptSetPlayersLogicPointMaxAngle(amaxangle: Single); stdcall;
begin
  TXFormationLogicPoint(GetPlayersFast.Point).MaxDirectionSpread := amaxangle;
end;
{ @end $69816C }

{ @routine $698188 DScriptDeletePlayerByHandle }
procedure DScriptDeletePlayerByHandle(plhandle: Integer); stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
  begin
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    UnregisterPlayerAndObjects(Player);
    {$ENDIF}{$ENDIF}
    DMScript.FProject.RenderTree.FGroupDataViewer.Clear;
    DMScript.FProject.FPlayers.Remove(Player);
  end;
end;
{ @end $698188 }

{ @routine $6981D0 DScriptAddPlayerEnemyPlayerByHandle }
procedure DScriptAddPlayerEnemyPlayerByHandle(plhandle, enemyplhandle: Integer); stdcall;
var
  Player: TXPlayer;
  Other: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  Other := ResolvePlayerByHandleFast(enemyplhandle);
  if (Player <> nil) and (Other <> nil) then
    Player.IncludeEnemyPlayer(Other);
end;
{ @end $6981D0 }

{ @routine $698208 DScriptAddPlayerFriendPlayerByHandle }
procedure DScriptAddPlayerFriendPlayerByHandle(plhandle, friendplhandle: Integer); stdcall;
var
  Player: TXPlayer;
  Other: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  Other := ResolvePlayerByHandleFast(friendplhandle);
  if (Player <> nil) and (Other <> nil) then
    Player.IncludeFriendPlayer(Other);
end;
{ @end $698208 }

{ @routine $698240 DScriptDeletePlayerEnemyPlayerByHandle }
procedure DScriptDeletePlayerEnemyPlayerByHandle(plhandle, enemyplhandle: Integer); stdcall;
var
  Player: TXPlayer;
  Other: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  Other := ResolvePlayerByHandleFast(enemyplhandle);
  if (Player <> nil) and (Other <> nil) then
    Player.ExcludeEnemyPlayer(Other);
end;
{ @end $698240 }

{ @routine $698278 DScriptDeletePlayerFriendPlayerByHandle }
procedure DScriptDeletePlayerFriendPlayerByHandle(plhandle, friendplhandle: Integer); stdcall;
var
  Player: TXPlayer;
  Other: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  Other := ResolvePlayerByHandleFast(friendplhandle);
  if (Player <> nil) and (Other <> nil) then
    Player.ExcludeFriendPlayer(Other);
end;
{ @end $698278 }

{ @routine $6982B0 DScriptClearEnemyPlayersByHandle }
procedure DScriptClearEnemyPlayersByHandle(plhandle: Integer); stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
    Player.ClearEnemyPlayers;
end;
{ @end $6982B0 }

{ @routine $6982D0 DScriptClearFriendPlayersByHandle }
procedure DScriptClearFriendPlayersByHandle(plhandle: Integer); stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
    Player.ClearFriendPlayers;
end;
{ @end $6982D0 }

{ @routine $6982F0 DScriptGetPlayerRaceNameByHandle }
function DScriptGetPlayerRaceNameByHandle(plhandle: Integer): AnsiString; stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
    Result := Player.FRace.FName
  else
    Result := '';
end;
{ @end $6982F0 }

{ @routine $698328 DScriptGetPlayerRaceTagByHandle }
function DScriptGetPlayerRaceTagByHandle(plhandle: Integer): Integer; stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
    Result := Player.FRace.FTag
  else
    Result := 0;
end;
{ @end $698328 }

{ @routine $69834C DScriptGetPlayerRaceIndexByHandle }
function DScriptGetPlayerRaceIndexByHandle(plhnd: Integer): Integer; stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhnd);
  if Player <> nil then
    Result := Player.FRace.Index
  else
    Result := 0;
end;
{ @end $69834C }

{ @routine $698370 DScriptSetPlayerRaceNameByHandle }
procedure DScriptSetPlayerRaceNameByHandle(const plhnd: Integer; const racename: AnsiString); stdcall;
var
  Race: TXRace;
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhnd);
  if Player <> nil then
  begin
    Race := DMScript.FProject.Races.GetRaceByName(racename);
    if Race <> nil then
      if Race <> Player.FRace then
        Player.SetPlayerRace(Race);
  end;
end;
{ @end $698370 }

{ @routine $6983B4 DScriptSetPlayerRaceTagByHandle }
procedure DScriptSetPlayerRaceTagByHandle(const plhnd, racetag: Integer); stdcall;
var
  Race: TXRace;
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhnd);
  if Player <> nil then
  begin
    Race := DMScript.FProject.Races.GetRaceByTag(racetag);
    if Race <> nil then
      if Race <> Player.FRace then
        Player.SetPlayerRace(Race);
  end;
end;
{ @end $6983B4 }

{ @routine $6983F8 DScriptSetPlayerRaceIndexByHandle }
procedure DScriptSetPlayerRaceIndexByHandle(const plhnd, raceindex: Integer); stdcall;
var
  Race: TXRace;
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhnd);
  if Player <> nil then
  begin
    if (raceindex >= 0) and (raceindex < DMScript.FProject.Races.Count) then
      Race := DMScript.FProject.Races.GetRaceByIndex(raceindex)
    else
      Race := nil;
    if (Race <> nil) and (Race <> Player.FRace) then
      Player.SetPlayerRace(Race);
  end;
end;
{ @end $6983F8 }

{ @routine $698460 DScriptGetPlayersGlobalStateMachineEnabled }
function DScriptGetPlayersGlobalStateMachineEnabled(plhandle: Integer): Boolean; stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
    Result := Player.FsGlobalStateMachineEnabled
  else
    Result := False;
end;
{ @end $698460 }

{ @routine $698480 DScriptSetPlayersGlobalStateMachineEnabled }
procedure DScriptSetPlayersGlobalStateMachineEnabled(plhandle: Integer; enabled: Boolean); stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
    Player.FsGlobalStateMachineEnabled := enabled;
end;
{ @end $698480 }

{ @routine $6984A0 DScriptSetPlayerStretchBrushRestrictMode }
procedure DScriptSetPlayerStretchBrushRestrictMode(plhandle: Integer; value: Boolean); stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
    Player.StretchGroups.FStretchBrushRestrictMode := value;
end;
{ @end $6984A0 }

{ @routine $6984C4 DScriptGetPlayerStretchBrushRestrictMode }
function DScriptGetPlayerStretchBrushRestrictMode(plhandle: Integer): Boolean; stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
    Result := Player.StretchGroups.FStretchBrushRestrictMode
  else
    Result := False;
end;
{ @end $6984C4 }

{ @routine $6984E8 DScriptSetPlayerStretchBrushRestrictLTPoint }
procedure DScriptSetPlayerStretchBrushRestrictLTPoint(plhandle: Integer; ltpointx: Single; ltpointy: Single); stdcall;
var
  Player: TXPlayer;
  Limit: TAffineVector;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
  begin
    SetVector(Limit, ltpointx, 0, ltpointy);
    Player.StretchGroups.RestrictMin := Limit;
  end;
end;
{ @end $6984E8 }

{ @routine $698530 DScriptSetPlayerStretchBrushRestrictRBPoint }
procedure DScriptSetPlayerStretchBrushRestrictRBPoint(plhandle: Integer; rbpointx: Single; rbpointy: Single); stdcall;
var
  Player: TXPlayer;
  Limit: TAffineVector;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
  begin
    SetVector(Limit, rbpointx, 0, rbpointy);
    Player.StretchGroups.RestrictMax := Limit;
  end;
end;
{ @end $698530 }

{ @routine $698578 DScriptGetPlayerStretchBrushRestrictLTPoint }
procedure DScriptGetPlayerStretchBrushRestrictLTPoint(plhandle: Integer; var ltpointx: Single; var ltpointy: Single); stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
  begin
    ltpointx := Player.StretchGroups.RestrictMin[0];
    ltpointy := Player.StretchGroups.RestrictMin[2];
  end
  else
  begin
    ltpointx := 0;
    ltpointy := 0;
  end;
end;
{ @end $698578 }

{ @routine $6985B4 DScriptGetPlayerStretchBrushRestrictRBPoint }
procedure DScriptGetPlayerStretchBrushRestrictRBPoint(plhandle: Integer; var rbpointx: Single; var rbpointy: Single); stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
  begin
    rbpointx := Player.StretchGroups.RestrictMax[0];
    rbpointy := Player.StretchGroups.RestrictMax[2];
  end
  else
  begin
    rbpointx := 0;
    rbpointy := 0;
  end;
end;
{ @end $6985B4 }

{ @routine $6985F0 DScriptGetPlayerArmyDistanceToPointByHandle }
function DScriptGetPlayerArmyDistanceToPointByHandle(plhandle: Integer; armyindex: Integer; px, pz: Single): Single; stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
    Result := Player.Armies.GetArmyDistanceToPoint(armyindex, px, pz)
  else
    Result := 0;
end;
{ @end $6985F0 }

{ @routine $69862C DScriptGetPlayerEnemyArmyDistanceToPointByHandle }
function DScriptGetPlayerEnemyArmyDistanceToPointByHandle(plhandle: Integer; armyindex: Integer; px, pz: Single): Single; stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
    Result := Player.OpponentArmies.GetArmyDistanceToPoint(armyindex, px, pz)
  else
    Result := 0;
end;
{ @end $69862C }

{ @routine $698668 DScriptPlayerMoveToPlayerByHandle }
procedure DScriptPlayerMoveToPlayerByHandle(plhandle, toplhandle: Integer); stdcall;
var
  I: Integer;
  Player, ToPlayer: TXPlayer;
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Players: TXPlayers;
  Items: TPersistentObjectList;
  ListPtr: PPointerObjectList;
  Other: TXPlayer;
  {$ENDIF}
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  ToPlayer := ResolvePlayerByHandleFast(toplhandle);
  if (Player <> nil) and (ToPlayer <> nil) and (Player <> ToPlayer) then
  begin
    Player.MoveToPlayer(ToPlayer);
    {$IFDEF OC3_WIN64_PLAYER_OPT}
    Players := GetPlayersFast;
    if Players <> nil then
    begin
      Items := Players.FItems;
      ListPtr := Items.List;
      for I := 0 to Items.Count - 1 do
      begin
        Other := TXPlayer(ListPtr^[I]);
        if ListContainsObjectFast(Other.FEnemies, ToPlayer) or
           ListContainsObjectFast(Other.FEnemies, Player) then
        begin
          Other.OpponentArmies.CalcGroupsInEnemyArmies;
          Other.OpponentArmies.CalcRectanglesInArmies(False);
          Other.OpponentArmies.SaveCurrentRectangles;
        end;
      end;
    end;
    {$ELSE}
    for I := 0 to DMScript.GetPlayers.Count - 1 do
      if DMScript.GetPlayers.GetPlayer(I).IsEnemyPlayer(ToPlayer) or
         DMScript.GetPlayers.GetPlayer(I).IsEnemyPlayer(Player) then
      begin
        DMScript.GetPlayers.GetPlayer(I).OpponentArmies.CalcGroupsInEnemyArmies;
        DMScript.GetPlayers.GetPlayer(I).OpponentArmies.CalcRectanglesInArmies(False);
        DMScript.GetPlayers.GetPlayer(I).OpponentArmies.SaveCurrentRectangles;
      end;
    {$ENDIF}
  end;
end;
{ @end $698668 }

{ @routine $698764 DScriptGetPlayerArmyValueIndExistedByHandle }
function DScriptGetPlayerArmyValueIndExistedByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer): Boolean; stdcall;
var
  Player: TXPlayer;
  Army: TXArmy;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if not enemyarmy then
    Army := Player.Armies.GetArmy(armyindex)
  else
    Army := Player.OpponentArmies.GetArmy(armyindex);
  if (Player <> nil) and (Army <> nil) then
    Result := Army.StateStack.GetValueExisted(index)
  else
    Result := False;
end;
{ @end $698764 }

{ @routine $6987B8 DScriptGetPlayerArmyValueKeyExistedByHandle }
function DScriptGetPlayerArmyValueKeyExistedByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const key: AnsiString): Boolean; stdcall;
var
  Player: TXPlayer;
  Army: TXArmy;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if not enemyarmy then
    Army := Player.Armies.GetArmy(armyindex)
  else
    Army := Player.OpponentArmies.GetArmy(armyindex);
  if (Player <> nil) and (Army <> nil) then
    Result := Army.StateStack.GetValueExisted(key)
  else
    Result := False;
end;
{ @end $6987B8 }

{ @routine $69880C DScriptSetPlayersSLogicFrmPoint }
procedure DScriptSetPlayersSLogicFrmPoint(mindistance, maxdistance, maxangle: Single); stdcall;
begin
  TXFormationLogicPoint(GetPlayersFast.Point).MinGroupDistance := mindistance;
  TXFormationLogicPoint(GetPlayersFast.Point).MaxGroupDistance := maxdistance;
  TXFormationLogicPoint(GetPlayersFast.Point).MaxDirectionSpread := maxangle;
end;
{ @end $69880C }

{ @routine $69884C DScriptGetPlayersSLogicFrmPoint }
procedure DScriptGetPlayersSLogicFrmPoint(var mindistance: Single; var maxdistance: Single; var maxangle: Single); stdcall;
begin
  mindistance := TXFormationLogicPoint(GetPlayersFast.Point).MinGroupDistance;
  maxdistance := TXFormationLogicPoint(GetPlayersFast.Point).MaxGroupDistance;
  maxangle := TXFormationLogicPoint(GetPlayersFast.Point).MaxDirectionSpread;
end;
{ @end $69884C }

{ @routine $698894 DScriptSetPlayerStretchBrushUseOffset }
procedure DScriptSetPlayerStretchBrushUseOffset(plhandle: Integer; useoffset: Boolean; offsetx, offsety, offsetz: Single); stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
  begin
    Player.StretchGroups.UseCenter := useoffset;
    Player.StretchGroups.Center[0] := offsetx;
    Player.StretchGroups.Center[1] := offsety;
    Player.StretchGroups.Center[2] := offsetz;
  end;
end;
{ @end $698894 }

{ @routine $6988C8 DScriptGetPlayerStretchBrushUseOffset }
procedure DScriptGetPlayerStretchBrushUseOffset(plhandle: Integer; var useoffset: Boolean; var offsetx: Single; var offsety: Single; var offsetz: Single); stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
  begin
    useoffset := Player.StretchGroups.UseCenter;
    offsetx := Player.StretchGroups.Center[0];
    offsety := Player.StretchGroups.Center[1];
    offsetz := Player.StretchGroups.Center[2];
  end;
end;
{ @end $6988C8 }

{ @routine $698908 DScriptGetSLogicFrmMaxWidth }
function DScriptGetSLogicFrmMaxWidth: Single; stdcall;
begin
  Result := GetPlayersFast.ClassicDefence.FMaxWidth;
end;
{ @end $698908 }

{ @routine $698924 DScriptSetAllFormationLogicsMaxWidth }
procedure DScriptSetAllFormationLogicsMaxWidth(cmaxwidth: Single); stdcall;
begin
  GetPlayersFast.ClassicDefence.FMaxWidth := cmaxwidth;
  GetPlayersFast.ClassicAttack.FMaxWidth := cmaxwidth;
  GetPlayersFast.DeepDefence.FMaxWidth := cmaxwidth;
  GetPlayersFast.DeepAttack.FMaxWidth := cmaxwidth;
  GetPlayersFast.RightFlankDefence.FMaxWidth := cmaxwidth;
  GetPlayersFast.RightFlankAttack.FMaxWidth := cmaxwidth;
  GetPlayersFast.LeftFlankDefence.FMaxWidth := cmaxwidth;
  GetPlayersFast.LeftFlankAttack.FMaxWidth := cmaxwidth;
end;
{ @end $698924 }

{ @routine $6989C4 DScriptGetSLogicTestLineDistance }
function DScriptGetSLogicTestLineDistance(vstartx, vstartz, vdirx, vdirz: Single): Single; stdcall;
var
  Position, Direction, Previous, Hit, ReversePrevious, ReverseHit, Start: TAffineVector;
  Cell: TCellPoint;
  Distance: Single;
  Width, Height: Integer;
  Map: TXMap;
begin
  with GetPlayersFast.ClassicAttack.Collision do
  begin
    if World = nil then
    begin
      SetWorld(DMScript.FProject.FMap.FWorld);
      Width := TXWorld(World).Width;
      Height := TXWorld(World).Height;
      Path.ClearMapCells(0, 0, Height, Width);
      TXWorld(World).PathGridDirty := False;
    end;
    Map := DMScript.FProject.FMap;
    Distance := MaxFloat(Map.FWidth, Map.FHeight) * 2;
    Position := AffineVectorMake(vstartx, 0, vstartz);
    Direction := AffineVectorMake(vdirx, 0, vdirz);
    NormalizeVector(Direction);
    TestLineExt(Position, Direction, Distance, Previous, Hit);
    NegateVector(Direction);
    TestLineExt(Position, Direction, Distance, ReversePrevious, ReverseHit);
    Cell := TXWorld(World).PositionToWorld(Position);
    if TestMaskWithWorld(Cell.X, Cell.Y) then
      Result := VectorDistance2D(Previous, ReversePrevious)
    else
    begin
      if VectorDistance2D(Position, ReverseHit) < VectorDistance2D(Position, Hit) then
        Start := ReverseHit
      else
      begin
        Start := Hit;
        NegateVector(Direction);
      end;
      Start := VectorAdd(Start, VectorScale(Direction, 0.000001));
      TestLineExt(Start, Direction, Distance, Previous, Hit);
      Result := VectorDistance2D(Start, Previous);
    end;
  end;
end;
{ @end $6989C4 }

{ @routine $698B8C DScriptGetCastlePlayerBounds }
procedure DScriptGetCastlePlayerBounds(plhandle: Integer; var minx, maxx, miny, maxy: Single); stdcall;
var
  Player: TXPlayer;
  Index: Integer;
  Radius: Single;
  BlockIndex: Integer;
  Found: Boolean;
  Map: TXMap;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  Found := False;
  if Player <> nil then
  begin
    minx := 3.4e38;
    maxx := -3.4e38;
    miny := 3.4e38;
    maxy := -3.4e38;
    for Index := 0 to TXWallConstructor(DMScript.FProject.WallConstructor).Castles.Count - 1 do
      if TXWallConstructor(DMScript.FProject.WallConstructor).Castles.GetCastle(Index).FPlayerName = Player.FCurrentPlayerName then
        with TXWallConstructor(DMScript.FProject.WallConstructor).Castles.GetCastle(Index).FMainWallBlocks do
        begin
          if Count > 0 then
            Radius := TOSWBaseSceneObject(Player.GetGameObjectByCustomName(GetMainWallBlock(0).FGameObjectCustomName)).BoundingSphereRadius
          else
            Radius := 0;
          for BlockIndex := 0 to Count - 1 do
          begin
            if GetMainWallBlock(BlockIndex).FPosition[0] < minx then
              minx := GetMainWallBlock(BlockIndex).FPosition[0];
            if GetMainWallBlock(BlockIndex).FPosition[0] > maxx then
              maxx := GetMainWallBlock(BlockIndex).FPosition[0];
            if GetMainWallBlock(BlockIndex).FPosition[2] < miny then
              miny := GetMainWallBlock(BlockIndex).FPosition[2];
            if GetMainWallBlock(BlockIndex).FPosition[2] > maxy then
              maxy := GetMainWallBlock(BlockIndex).FPosition[2];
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
    Map := DMScript.FProject.FMap;
    minx := -Map.FWidth / 2;
    maxx := Map.FWidth / 2;
    miny := -Map.FHeight / 2;
    maxy := Map.FHeight / 2;
  end;
end;
{ @end $698B8C }

{ @routine $698DE8 DScriptGetCastlePlayerOuterBarbakanHandle }
function DScriptGetCastlePlayerOuterBarbakanHandle(plhandle: Integer): Integer; stdcall;
var
  Player: TXPlayer;
  CastleIndex, BlockIndex: Integer;
  Direction, SegmentStart, SegmentEnd, RayStart, RayEnd: TAffineVector;
  IntersectionX, IntersectionZ, Distance, BestDistance: Single;
  Obstructed: Boolean;
  WallIndex: Integer;
  MapCorners: array[0..3] of TAffineVector;
  Map: TXMap;
  GameObject: TOSWBaseSceneObject;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  Result := 0;
  if Player <> nil then
  begin
    Map := DMScript.FProject.FMap;
    SetVector(MapCorners[0], -Map.FWidth / 2, 0, -Map.FHeight / 2);
    SetVector(MapCorners[1], -Map.FWidth / 2, 0, Map.FHeight / 2);
    SetVector(MapCorners[2], Map.FWidth / 2, 0, Map.FHeight / 2);
    SetVector(MapCorners[3], Map.FWidth / 2, 0, -Map.FHeight / 2);
    BestDistance := -1;
    for CastleIndex := 0 to TXWallConstructor(DMScript.FProject.WallConstructor).Castles.Count - 1 do
      if TXWallConstructor(DMScript.FProject.WallConstructor).Castles.GetCastle(CastleIndex).FPlayerName = Player.FCurrentPlayerName then
        with TXWallConstructor(DMScript.FProject.WallConstructor).Castles.GetCastle(CastleIndex).FMainWallBlocks do
          for BlockIndex := 0 to Count - 1 do
            if GetMainWallBlock(BlockIndex).FBlockType = btGates then
            begin
              Obstructed := False;
              GameObject := TOSWBaseSceneObject(Player.GetGameObjectByCustomName(GetMainWallBlock(BlockIndex).FGameObjectCustomName));
              for WallIndex := 0 to TXWallConstructor(DMScript.FProject.WallConstructor).CastleWalls.Count - 1 do
              begin
                with TXCastleWall(TXWallConstructor(DMScript.FProject.WallConstructor).CastleWalls.Get(WallIndex)) do
                begin
                  if (VectorDistance2D(Start, GameObject.FPosition.AsAffineVector) < GameObject.BoundingSphereRadius) or
                    (VectorDistance2D(Finish, GameObject.FPosition.AsAffineVector) < GameObject.BoundingSphereRadius) then
                    Continue;
                  Direction := VectorSubtract(Start, Finish);
                  Direction[1] := 0;
                  NormalizeVector(Direction);
                  SegmentStart := VectorAdd(Start, VectorScale(Direction, GameObject.BoundingSphereRadius));
                  SegmentEnd := VectorAdd(Finish, VectorScale(Direction, -GameObject.BoundingSphereRadius));
                  RayStart := GameObject.FPosition.AsAffineVector;
                  Direction := AffineVectorMake(GameObject.AbsoluteUp);
                  NegateVector(Direction);
                  Direction[1] := 0;
                  NormalizeVector(Direction);
                  with DMScript.FProject.FMap do
                    RayEnd := VectorAdd(RayStart, VectorScale(Direction, FWidth + FHeight));
                  if LineIntersection(SegmentStart[0], SegmentStart[2], SegmentEnd[0], SegmentEnd[2],
                    RayStart[0], RayStart[2], RayEnd[0], RayEnd[2], IntersectionX, IntersectionZ) then
                  begin
                    Obstructed := True;
                    Break;
                  end;
                end;
              end;
              if not Obstructed then
              begin
                Distance := 0;
                for WallIndex := 0 to 3 do
                begin
                  SegmentStart := MapCorners[WallIndex];
                  SegmentEnd := MapCorners[(WallIndex + 1) mod 4];
                  if LineIntersection(SegmentStart[0], SegmentStart[2], SegmentEnd[0], SegmentEnd[2],
                    RayStart[0], RayStart[2], RayEnd[0], RayEnd[2], IntersectionX, IntersectionZ) then
                  begin
                    Distance := Sqrt(Sqr(IntersectionX - RayStart[0]) + Sqr(IntersectionZ - RayStart[2]));
                    Break;
                  end;
                end;
                if Distance > BestDistance then
                begin
                  Result := GameObjToScriptHandleCached(GameObject);
                  BestDistance := Distance;
                end;
              end;
            end;
  end;
end;
{ @end $698DE8 }

{ @routine $69929C DScriptGetPlayerStretchLogicLinesGO }
function DScriptGetPlayerStretchLogicLinesGO(plhandle: Integer): Integer; stdcall;
begin
  if ResolvePlayerByHandleFast(plhandle) <> nil then
    Result := GameObjToScriptHandleCached(GetPlayersFast.FStretchLines.FWallObject)
  else
    Result := 0;
end;
{ @end $69929C }

{ @routine $6992C8 DScriptSetPlayerStretchLogicLinesGO }
procedure DScriptSetPlayerStretchLogicLinesGO(plhandle: Integer; gohandle: Integer); stdcall;
var
  GameObject: TObject;
begin
  if ResolvePlayerByHandleFast(plhandle) <> nil then
  begin
    GameObject := DMScript.GetGameObjectByHandle(gohandle);
    GetPlayersFast.FStretchLines.FWallObject := GameObject;
  end;
end;
{ @end $6992C8 }

{ @routine $699304 DScriptGetPlayersStretchLogicLinesWallMode }
function DScriptGetPlayersStretchLogicLinesWallMode: Boolean; stdcall;
begin
  if GetPlayersFast <> nil then
    Result := GetPlayersFast.FStretchLines.FWallMode
  else
    Result := False;
end;
{ @end $699304 }

{ @routine $699328 DScriptSetPlayersStretchLogicLinesWallMode }
procedure DScriptSetPlayersStretchLogicLinesWallMode(awallmode: Boolean); stdcall;
begin
  if GetPlayersFast <> nil then
    GetPlayersFast.FStretchLines.FWallMode := awallmode;
end;
{ @end $699328 }

{ @routine $699350 DScriptGetPlayersStretchTransferDist }
function DScriptGetPlayersStretchTransferDist: Single; stdcall;
begin
  if GetPlayersFast <> nil then Result := GetPlayersFast.FStretchLines.GetStretchTransferDist;
end;
{ @end $699350 }

{ @routine $69937C DScriptSetPlayersStretchTransferDist }
procedure DScriptSetPlayersStretchTransferDist(adist: Single); stdcall;
var
  Players: TXPlayers;
begin
  Players := GetPlayersFast;
  if Players <> nil then
    GetPlayersFast.FStretchLines.SetStretchTransferDist(adist);
end;
{ @end $69937C }

{ @routine $6993A8 DScriptPlayerGetArmySegmentDistanceByHandle }
function DScriptPlayerGetArmySegmentDistanceByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; x1, z1, x2, z2: Single): Single; stdcall;
var
  Player: TXPlayer;
  StartPoint, EndPoint: TAffineVector;
begin
  Result := -1;
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
    if IsInRange(armyindex, 0, Player.Armies.Count - 1) then
    begin
      StartPoint := AffineVectorMake(x1, 0, z1);
      EndPoint := AffineVectorMake(x2, 0, z2);
      Result := QuadrangleSegmentDistance(Player.Armies.GetArmy(armyindex).Bounds, StartPoint, EndPoint);
    end;
end;
{ @end $6993A8 }

{ @routine $69943C DScriptSLogicFrmPointGetPath }
function DScriptSLogicFrmPointGetPath(const startx, starty, endx, endy: Single): Boolean; stdcall;
var
  FoundRow, FoundColumn: Integer;
  Cell: TCellPoint;
  Path: TXPath;
  Waypoints: TAffineVectorList;
  UnusedPosition: TAffineVector;
begin
  if GetPlayersFast <> nil then
  begin
    Path := GetPlayersFast.Point.Collision.Path;
    Cell := DMScript.FProject.FMap.FWorld.PositionToWorld(AffineVectorMake(startx, 0, starty));
    Path.GetNearestCell(Cell.Y, Cell.X, 10, FoundRow, FoundColumn);
    Path.FStartPoint.X := FoundColumn;
    Path.FStartPoint.Y := FoundRow;
    Cell := DMScript.FProject.FMap.FWorld.PositionToWorld(AffineVectorMake(endx, 0, endy));
    Path.GetNearestCell(Cell.Y, Cell.X, 10, FoundRow, FoundColumn);
    Path.FEndPoint.X := FoundColumn;
    Path.FEndPoint.Y := FoundRow;
    Result := Path.GetPath;
    Waypoints := DMScript.FProject.FMap.FWorld.FFormationWaypoints;
    Path.BuildPathTrack(Waypoints);
  end
  else
    Result := False;
end;
{ @end $69943C }

{ @routine $699538 DScriptSLogicGetTrackPointsCount }
function DScriptSLogicGetTrackPointsCount: Integer; stdcall;
begin
  if GetPlayersFast <> nil then
  begin
    Result := DMScript.FProject.FMap.FWorld.FFormationWaypoints.Count;
    Exit;
  end
  else
    Result := -1;
end;
{ @end $699538 }

{ @routine $699560 DScriptSLogicGetTrackPointByIndex }
procedure DScriptSLogicGetTrackPointByIndex(const ind: Integer; var posx, posy: Single); stdcall;
var
  UnusedCell: TCellPoint;
  Pos: TAffineVector;
begin
  if GetPlayersFast <> nil then
    with GetPlayersFast.Point.Collision.Path do
      if IsInRange(ind, 0, DMScript.FProject.FMap.FWorld.FFormationWaypoints.Count - 1) then
      begin
        Pos := DMScript.FProject.FMap.FWorld.FFormationWaypoints.Get(ind);
        posx := Pos[0];
        posy := Pos[2];
      end;
end;
{ @end $699560 }

{ @routine $6995E8 DScriptSLogicFrmRotateGetReactionRadius }
function DScriptSLogicFrmRotateGetReactionRadius: Single; stdcall;
begin
  if GetPlayersFast <> nil then
    Result := GetPlayersFast.FRotate.FReactionRadius
  else
    Result := 0;
end;
{ @end $6995E8 }

{ @routine $699618 DScriptSLogicFrmRotateSetReactionRadius }
procedure DScriptSLogicFrmRotateSetReactionRadius(aradius: Single); stdcall;
begin
  if GetPlayersFast <> nil then
    GetPlayersFast.FRotate.FReactionRadius := aradius;
end;
{ @end $699618 }

{ @routine $699640 DScriptSLogicFrmRotateGetStretchRadius }
function DScriptSLogicFrmRotateGetStretchRadius: Single; stdcall;
begin
  if GetPlayersFast <> nil then
    Result := GetPlayersFast.FRotate.FStretchRadius
  else
    Result := 0;
end;
{ @end $699640 }

{ @routine $699670 DScriptSLogicFrmRotateSetStretchRadius }
procedure DScriptSLogicFrmRotateSetStretchRadius(aradius: Single); stdcall;
begin
  if GetPlayersFast <> nil then
    GetPlayersFast.FRotate.FStretchRadius := aradius;
end;
{ @end $699670 }

{ @routine $699698 DScriptSLogicFrmRotateGetUseStretchRadius }
function DScriptSLogicFrmRotateGetUseStretchRadius: Boolean; stdcall;
begin
  if GetPlayersFast <> nil then
    Result := GetPlayersFast.FRotate.FUseStretchRadius
  else
    Result := False;
end;
{ @end $699698 }

{ @routine $6996BC DScriptSLogicFrmRotateSetUseStretchRadius }
procedure DScriptSLogicFrmRotateSetUseStretchRadius(avalue: Boolean); stdcall;
begin
  if GetPlayersFast <> nil then
    GetPlayersFast.FRotate.FUseStretchRadius := avalue;
end;
{ @end $6996BC }

{ @routine $6996E4 DScriptSLogicFrmRotateGetStretchResult }
function DScriptSLogicFrmRotateGetStretchResult: Integer; stdcall;
begin
  if GetPlayersFast <> nil then
    Result := GetPlayersFast.FRotate.FStretchResult
  else
    Result := 0;
end;
{ @end $6996E4 }

{ @routine $699708 DScriptSLogicFrmRotateGetPosition }
procedure DScriptSLogicFrmRotateGetPosition(var posx: Single; var posy: Single; var posz: Single); stdcall;
begin
  if GetPlayersFast <> nil then
  begin
    posx := GetPlayersFast.FRotate.Position[0];
    posy := GetPlayersFast.FRotate.Position[1];
    posz := GetPlayersFast.FRotate.Position[2];
  end
  else
  begin
    posx := 0;
    posy := 0;
    posz := 0;
  end;
end;
{ @end $699708 }

{ @routine $699770 DScriptSLogicFrmRotateGetAlignPosition }
function DScriptSLogicFrmRotateGetAlignPosition: Boolean; stdcall;
begin
  if GetPlayersFast <> nil then
    Result := GetPlayersFast.FRotate.FAlignPosition
  else
    Result := False;
end;
{ @end $699770 }

{ @routine $699794 DScriptSLogicFrmRotateSetAlignPosition }
procedure DScriptSLogicFrmRotateSetAlignPosition(avalue: Boolean); stdcall;
begin
  if GetPlayersFast <> nil then
    GetPlayersFast.FRotate.FAlignPosition := avalue;
end;
{ @end $699794 }

{ @routine $6997BC DScriptSLogicFrmRotateGetAlignDefDirection }
function DScriptSLogicFrmRotateGetAlignDefDirection: Boolean; stdcall;
begin
  if GetPlayersFast <> nil then
    Result := GetPlayersFast.FRotate.FAlignDefDirection
  else
    Result := False;
end;
{ @end $6997BC }

{ @routine $6997E0 DScriptSLogicFrmRotateSetAlignDefDirection }
procedure DScriptSLogicFrmRotateSetAlignDefDirection(avalue: Boolean); stdcall;
begin
  if GetPlayersFast <> nil then
    GetPlayersFast.FRotate.FAlignDefDirection := avalue;
end;
{ @end $6997E0 }

{ @routine $699808 DScriptSLogicFrmRotateGetBlockRadius }
function DScriptSLogicFrmRotateGetBlockRadius: Single; stdcall;
begin
  if GetPlayersFast <> nil then
    Result := GetPlayersFast.FRotate.FBlockRadius
  else
    Result := 0;
end;
{ @end $699808 }

{ @routine $699838 DScriptSLogicFrmRotateSetBlockRadius }
procedure DScriptSLogicFrmRotateSetBlockRadius(aradius: Single); stdcall;
begin
  if GetPlayersFast <> nil then
    GetPlayersFast.FRotate.FBlockRadius := aradius;
end;
{ @end $699838 }

{ @routine $699860 DScriptSLogicFrmRotateGetSamplingDirRadius }
function DScriptSLogicFrmRotateGetSamplingDirRadius: Single; stdcall;
begin
  if GetPlayersFast <> nil then
    Result := GetPlayersFast.FRotate.FSamplingDirRadius
  else
    Result := 0;
end;
{ @end $699860 }

{ @routine $699890 DScriptSLogicFrmRotateSetSamplingDirRadius }
procedure DScriptSLogicFrmRotateSetSamplingDirRadius(aradius: Single); stdcall;
begin
  if GetPlayersFast <> nil then
    GetPlayersFast.FRotate.FSamplingDirRadius := aradius;
end;
{ @end $699890 }

{ @routine $6998B8 DScriptSLogicFrmRotateGetDeltaAngle }
function DScriptSLogicFrmRotateGetDeltaAngle: Single; stdcall;
begin
  if GetPlayersFast <> nil then
    Result := GetPlayersFast.FRotate.FDeltaAngle
  else
    Result := 0;
end;
{ @end $6998B8 }

{ @routine $6998E8 DScriptSLogicFrmRotateSetDeltaAngle }
procedure DScriptSLogicFrmRotateSetDeltaAngle(angle: Single); stdcall;
begin
  if GetPlayersFast <> nil then
    GetPlayersFast.FRotate.FDeltaAngle := angle;
end;
{ @end $6998E8 }

{ @routine $699910 DScriptSLogicFrmRotateGetDirection }
procedure DScriptSLogicFrmRotateGetDirection(var dirx: Single; var diry: Single; var dirz: Single); stdcall;
begin
  if GetPlayersFast <> nil then
  begin
    dirx := GetPlayersFast.FRotate.Direction[0];
    diry := GetPlayersFast.FRotate.Direction[1];
    dirz := GetPlayersFast.FRotate.Direction[2];
  end
  else
  begin
    dirx := 0;
    diry := 0;
    dirz := 0;
  end;
end;
{ @end $699910 }

{ @routine $699978 DScriptSLogicFrmRotateGetFindFreePosition }
function DScriptSLogicFrmRotateGetFindFreePosition: Boolean; stdcall;
begin
  if GetPlayersFast <> nil then
    Result := GetPlayersFast.FRotate.FFindFreePosition
  else
    Result := False;
end;
{ @end $699978 }

{ @routine $69999C DScriptSLogicFrmRotateSetFindFreePosition }
procedure DScriptSLogicFrmRotateSetFindFreePosition(avalue: Boolean); stdcall;
begin
  if GetPlayersFast <> nil then
    GetPlayersFast.FRotate.FFindFreePosition := avalue;
end;
{ @end $69999C }

{ @routine $6999C4 DScriptSLogicFrmRotateGetShift }
function DScriptSLogicFrmRotateGetShift: Single; stdcall;
begin
  if GetPlayersFast <> nil then
    Result := GetPlayersFast.FRotate.FShift
  else
    Result := 0;
end;
{ @end $6999C4 }

{ @routine $6999F4 DScriptSLogicFrmRotateSetShift }
procedure DScriptSLogicFrmRotateSetShift(avalue: Single); stdcall;
begin
  if GetPlayersFast <> nil then
    GetPlayersFast.FRotate.FShift := avalue;
end;
{ @end $6999F4 }

{ @routine $699A1C DScriptSLogicFrmRotateGetRowShift }
function DScriptSLogicFrmRotateGetRowShift: Single; stdcall;
begin
  if GetPlayersFast <> nil then
    Result := GetPlayersFast.FRotate.FRowShift
  else
    Result := 0;
end;
{ @end $699A1C }

{ @routine $699A4C DScriptSLogicFrmRotateSetRowShift }
procedure DScriptSLogicFrmRotateSetRowShift(avalue: Single); stdcall;
begin
  if GetPlayersFast <> nil then
    GetPlayersFast.FRotate.FRowShift := avalue;
end;
{ @end $699A4C }

{ @routine $699A74 DScriptSLogicFrmRotateGetMaxWidth }
function DScriptSLogicFrmRotateGetMaxWidth: Single; stdcall;
begin
  if GetPlayersFast <> nil then
    Result := GetPlayersFast.FRotate.FMaxWidth
  else
    Result := 0;
end;
{ @end $699A74 }

{ @routine $699AA4 DScriptSLogicFrmRotateSetMaxWidth }
procedure DScriptSLogicFrmRotateSetMaxWidth(avalue: Single); stdcall;
begin
  if GetPlayersFast <> nil then
    GetPlayersFast.FRotate.FMaxWidth := avalue;
end;
{ @end $699AA4 }

{ @routine $699ACC DScriptSLogicFrmRotateGetMaxGroupsDist }
function DScriptSLogicFrmRotateGetMaxGroupsDist: Single; stdcall;
begin
  if GetPlayersFast <> nil then
    Result := GetPlayersFast.FRotate.FMaxGroupsDist
  else
    Result := 0;
end;
{ @end $699ACC }

{ @routine $699B00 DScriptSLogicFrmRotateSetMaxGroupsDist }
procedure DScriptSLogicFrmRotateSetMaxGroupsDist(avalue: Single); stdcall;
begin
  if GetPlayersFast <> nil then
    GetPlayersFast.FRotate.FMaxGroupsDist := avalue;
end;
{ @end $699B00 }

{ @routine $699B2C DScriptSLogicFrmRotateGetMaxGroupsAngle }
function DScriptSLogicFrmRotateGetMaxGroupsAngle: Single; stdcall;
begin
  if GetPlayersFast <> nil then
    Result := GetPlayersFast.FRotate.FMaxGroupsAngle
  else
    Result := 0;
end;
{ @end $699B2C }

{ @routine $699B60 DScriptSLogicFrmRotateSetMaxGroupsAngle }
procedure DScriptSLogicFrmRotateSetMaxGroupsAngle(avalue: Single); stdcall;
begin
  if GetPlayersFast <> nil then
    GetPlayersFast.FRotate.FMaxGroupsAngle := avalue;
end;
{ @end $699B60 }

{ @routine $699B8C DScriptSLogicFrmRotateGetUseReflect }
function DScriptSLogicFrmRotateGetUseReflect: Boolean; stdcall;
begin
  if GetPlayersFast <> nil then
    Result := GetPlayersFast.FRotate.FUseReflect
  else
    Result := False;
end;
{ @end $699B8C }

{ @routine $699BB4 DScriptSLogicFrmRotateSetUseReflect }
procedure DScriptSLogicFrmRotateSetUseReflect(avalue: Boolean); stdcall;
begin
  if GetPlayersFast <> nil then
    GetPlayersFast.FRotate.FUseReflect := avalue;
end;
{ @end $699BB4 }

{ @routine $699BE0 DScriptSLogicFrmRotateGetStaticDir }
function DScriptSLogicFrmRotateGetStaticDir: Boolean; stdcall;
begin
  if GetPlayersFast <> nil then
    Result := GetPlayersFast.FRotate.FStaticDir
  else
    Result := False;
end;
{ @end $699BE0 }

{ @routine $699C08 DScriptSLogicFrmRotateSetStaticDir }
procedure DScriptSLogicFrmRotateSetStaticDir(avalue: Boolean); stdcall;
begin
  if GetPlayersFast <> nil then
    GetPlayersFast.FRotate.FStaticDir := avalue;
end;
{ @end $699C08 }

{ @routine $699C34 DScriptSLogicFrmRotateGetUsePointFormation }
function DScriptSLogicFrmRotateGetUsePointFormation: Boolean; stdcall;
begin
  if GetPlayersFast <> nil then
    Result := GetPlayersFast.FRotate.FUsePointFormation
  else
    Result := False;
end;
{ @end $699C34 }

{ @routine $699C58 DScriptSLogicFrmRotateSetUsePointFormation }
procedure DScriptSLogicFrmRotateSetUsePointFormation(avalue: Boolean); stdcall;
begin
  if GetPlayersFast <> nil then
    GetPlayersFast.FRotate.FUsePointFormation := avalue;
end;
{ @end $699C58 }

{ @routine $699C80 DScriptSLogicFrmRotateGetUseLinesFormation }
function DScriptSLogicFrmRotateGetUseLinesFormation: Boolean; stdcall;
begin
  if GetPlayersFast <> nil then
    Result := GetPlayersFast.FRotate.FUseLinesFormation
  else
    Result := False;
end;
{ @end $699C80 }

{ @routine $699CA4 DScriptSLogicFrmRotateSetUseLinesFormation }
procedure DScriptSLogicFrmRotateSetUseLinesFormation(avalue: Boolean); stdcall;
begin
  if GetPlayersFast <> nil then
    GetPlayersFast.FRotate.FUseLinesFormation := avalue;
end;
{ @end $699CA4 }

{ @routine $699CCC DScriptClearPlayerGameObjectsByHandle }
procedure DScriptClearPlayerGameObjectsByHandle(plhandle: Integer); stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
  begin
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    UnregisterPlayerGameObjects(Player);
    {$ENDIF}{$ENDIF}
    Player.DestroyGameObjects;
  end;
end;
{ @end $699CCC }

{ @routine $699CEC DScriptGetPlayerCountOfGroupsByName }
function DScriptGetPlayerCountOfGroupsByName(plname: AnsiString): Integer; stdcall;
var
  Player: TXPlayer;
begin
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Player := FindPlayerByNameFast(GetPlayersFast, plname);
  if Player <> nil then Result := Player.FGroups.Count else Result := 0;
  {$ELSE}
  if DMScript.GetPlayers <> nil then
  begin
    Player := DMScript.GetPlayers.GetPlayerByName(plname);
    if Player <> nil then Result := Player.FGroups.Count else Result := 0;
  end
  else Result := 0;
  {$ENDIF}
end;
{ @end $699CEC }

{ @routine $699D60 DScriptGetPlayerCountOfGroupsByHandle }
function DScriptGetPlayerCountOfGroupsByHandle(plhandle: Integer): Integer; stdcall;
var
  Player: TXPlayer;
begin
  if GetPlayersFast <> nil then
  begin
    Player := ResolvePlayerByHandleFast(plhandle);
    if Player <> nil then
      Result := Player.FGroups.Count
    else
      Result := 0;
  end
  else
    Result := 0;
end;
{ @end $699D60 }

{ @routine $699D98 DScriptSetPlayerArmyTagByHandle }
procedure DScriptSetPlayerArmyTagByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; ctag: AnsiString); stdcall;
var
  Player: TXPlayer;
  Army: TXArmy;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
  begin
    if not enemyarmy then
      Army := Player.Armies.GetArmy(armyindex)
    else
      Army := Player.OpponentArmies.GetArmy(armyindex);
    Army.StateName := ctag;
  end;
end;
{ @end $699D98 }

{ @routine $699E18 DScriptGetPlayerArmyTagByHandle }
function DScriptGetPlayerArmyTagByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean): AnsiString; stdcall;
var
  Player: TXPlayer;
  Army: TXArmy;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
  begin
    if not enemyarmy then
      Army := Player.Armies.GetArmy(armyindex)
    else
      Army := Player.OpponentArmies.GetArmy(armyindex);
    if Army <> nil then
      Result := Army.StateName
    else
      Result := '';
  end
  else
    Result := '';
end;
{ @end $699E18 }

{ @routine $699E7C DScriptGetPlayerArmyStackCountByHandle }
function DScriptGetPlayerArmyStackCountByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean): Integer; stdcall;
var
  Player: TXPlayer;
  Army: TXArmy;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
    begin
      if not enemyarmy then
      Army := Player.Armies.GetArmy(armyindex)
    else
      Army := Player.OpponentArmies.GetArmy(armyindex);
      if Army <> nil then
      Result := Army.StateStack.GetCount
    else
      Result := 0;
    end
  else
    Result := 0;
end;
{ @end $699E7C }

{ @routine $699ECC DScriptGetPlayerArmyStackKeyValueByHandle }
procedure DScriptGetPlayerArmyStackKeyValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; stackindex: Integer; var key: AnsiString; var value: AnsiString); stdcall;
var
  Player: TXPlayer;
  Army: TXArmy;
begin
  Player := ResolvePlayerByHandleFast(plhandle);
  if Player <> nil then
  begin
    if not enemyarmy then
      Army := Player.Armies.GetArmy(armyindex)
    else
      Army := Player.OpponentArmies.GetArmy(armyindex);
    if (Army <> nil) and (Army.StateStack.GetValueExisted(stackindex)) then
    begin
      key := Army.StateStack.GetNameByIndex(stackindex);
      value := Army.StateStack.GetValueByIndex(stackindex);
    end;
  end;
end;
{ @end $699ECC }

{ @routine $699F90 DScriptFastClearPlayers }
procedure DScriptFastClearPlayers(const PathDataThreadClean: Boolean); stdcall;
begin
  if PathDataThreadClean then
    DMScript.FProject.FMap.FWorld.PathDataThreadClean;
end;
{ @end $699F90 }

{ @routine $699FB0 DScriptIsExistsGameObjectProperty }
function DScriptIsExistsGameObjectProperty(const racename: AnsiString; const basename: AnsiString): Boolean; stdcall;
var
  Race: TXRace;
  Objects: TXObjectCollection;
  Item: TXObjectItem;
begin
  Race := DMScript.FProject.Races.GetRaceByName(racename);
  if Race <> nil then Objects := Race.FObjectCollection else Objects := nil;
  if Objects <> nil then Item := Objects.FindObjectItemBaseName(basename) else Item := nil;
  if Item <> nil then Result := True else Result := False;
end;
{ @end $699FB0 }

{ @routine $699FF4 DScriptGetPlayerProgressOnLanByHandle }
function DScriptGetPlayerProgressOnLanByHandle(plhnd: Integer): Boolean; stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhnd);
  if Player <> nil then
    Result := Player.FProgressOnLan
  else
    Result := False;
end;
{ @end $699FF4 }

{ @routine $69A014 DScriptSetPlayerProgressOnLanByHandle }
procedure DScriptSetPlayerProgressOnLanByHandle(plhnd: Integer; val: Boolean); stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhnd);
  if Player <> nil then
    Player.FProgressOnLan := val;
end;
{ @end $69A014 }

{ @routine $69A034 DScriptGetPlayerProgressOnEditByHandle }
function DScriptGetPlayerProgressOnEditByHandle(plhnd: Integer): Boolean; stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhnd);
  if Player <> nil then
    Result := Player.FProgressOnEdit
  else
    Result := False;
end;
{ @end $69A034 }

{ @routine $69A054 DScriptSetPlayerProgressOnEditByHandle }
procedure DScriptSetPlayerProgressOnEditByHandle(plhnd: Integer; val: Boolean); stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhnd);
  if Player <> nil then
    Player.FProgressOnEdit := val;
end;
{ @end $69A054 }

{ @routine $69A074 DScriptGetPlayerProgressOnceByHandle }
function DScriptGetPlayerProgressOnceByHandle(plhnd: Integer): Boolean; stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhnd);
  if Player <> nil then
    Result := Player.FProgressOnce
  else
    Result := False;
end;
{ @end $69A074 }

{ @routine $69A094 DScriptSetPlayerProgressOnceByHandle }
procedure DScriptSetPlayerProgressOnceByHandle(plhnd: Integer; val: Boolean); stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhnd);
  if Player <> nil then
    Player.FProgressOnce := val;
end;
{ @end $69A094 }

{ @routine $69A0B4 DScriptGetPlayerGlobalBeforeSaveStateName }
function DScriptGetPlayerGlobalBeforeSaveStateName(plhnd: Integer): AnsiString; stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhnd);
  if Player <> nil then
    Result := Player.FGlobalBeforeSaveStateName
  else
    Result := '';
end;
{ @end $69A0B4 }

{ @routine $69A0E8 DScriptSetPlayerGlobalBeforeSaveStateName }
procedure DScriptSetPlayerGlobalBeforeSaveStateName(plhnd: Integer; state: AnsiString); stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhnd);
  if Player <> nil then
    Player.FGlobalBeforeSaveStateName := state;
end;
{ @end $69A0E8 }

{ @routine $69A144 DScriptGetPlayerGlobalAfterLoadStateName }
function DScriptGetPlayerGlobalAfterLoadStateName(plhnd: Integer): AnsiString; stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhnd);
  if Player <> nil then
    Result := Player.FGlobalAfterLoadStateName
  else
    Result := '';
end;
{ @end $69A144 }

{ @routine $69A178 DScriptSetPlayerGlobalAfterLoadStateName }
procedure DScriptSetPlayerGlobalAfterLoadStateName(plhnd: Integer; state: AnsiString); stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhnd);
  if Player <> nil then
    Player.FGlobalAfterLoadStateName := state;
end;
{ @end $69A178 }

{ @routine $69A1D4 DScriptGetPlayerGroupsBeforeSaveStateName }
function DScriptGetPlayerGroupsBeforeSaveStateName(plhnd: Integer): AnsiString; stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhnd);
  if Player <> nil then
    Result := Player.FGroupsBeforeSaveStateName
  else
    Result := '';
end;
{ @end $69A1D4 }

{ @routine $69A208 DScriptSetPlayerGroupsBeforeSaveStateName }
procedure DScriptSetPlayerGroupsBeforeSaveStateName(plhnd: Integer; state: AnsiString); stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhnd);
  if Player <> nil then
    Player.FGroupsBeforeSaveStateName := state;
end;
{ @end $69A208 }

{ @routine $69A264 DScriptGetPlayerGroupsAfterLoadStateName }
function DScriptGetPlayerGroupsAfterLoadStateName(plhnd: Integer): AnsiString; stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhnd);
  if Player <> nil then
    Result := Player.FGroupsAfterLoadStateName
  else
    Result := '';
end;
{ @end $69A264 }

{ @routine $69A298 DScriptSetPlayerGroupsAfterLoadStateName }
procedure DScriptSetPlayerGroupsAfterLoadStateName(plhnd: Integer; state: AnsiString); stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhnd);
  if Player <> nil then
    Player.FGroupsAfterLoadStateName := state;
end;
{ @end $69A298 }

{ @routine $69A2F4 DScriptGetPlayerProgressSectionMax }
function DScriptGetPlayerProgressSectionMax: Integer; stdcall;
begin
  Result := gProgressSectionMax;
end;
{ @end $69A2F4 }

{ @routine $69A2FC DScriptSetPlayerProgressSectionMax }
procedure DScriptSetPlayerProgressSectionMax(val: Integer); stdcall;
var
  I: Integer;
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Players: TXPlayers;
  Items: TPersistentObjectList;
  ListPtr: PPointerObjectList;
  {$ENDIF}
begin
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Players := GetPlayersFast;
  if Players <> nil then
  begin
    Items := Players.FItems;
    ListPtr := Items.List;
    for I := 0 to Items.Count - 1 do
      TXPlayer(ListPtr^[I]).FObjectPartition.FSectionMax := val;
  end;
  {$ELSE}
  for I := 0 to DMScript.GetPlayers.Count - 1 do
    DMScript.GetPlayers.GetPlayer(I).FObjectPartition.FSectionMax := val;
  {$ENDIF}
  gProgressSectionMax := val;
end;
{ @end $69A2FC }

{ @routine $69A348 DScriptGetPlayerProgressSectionMaxByHandle }
function DScriptGetPlayerProgressSectionMaxByHandle(plhnd: Integer): Integer; stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhnd);
  if Assigned(Player) then Result := Player.FObjectPartition.FSectionMax else Result := gProgressSectionMax;
end;
{ @end $69A348 }

{ @routine $69A370 DScriptSetPlayerProgressSectionMaxByHandle }
procedure DScriptSetPlayerProgressSectionMaxByHandle(plhnd: Integer; val: Integer); stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhnd);
  if Assigned(Player) then Player.FObjectPartition.FSectionMax := val;
end;
{ @end $69A370 }

{ @routine $69A394 DScriptGetPlayerProgressSectionAutoClear }
function DScriptGetPlayerProgressSectionAutoClear(plhnd: Integer): Boolean; stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhnd);
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Result := Assigned(Player) and Player.FObjectPartition.FAutoClear;
  {$ELSE}
  Result := Assigned(Player) and Player.GetAutoClearSection;
  {$ENDIF}
end;
{ @end $69A394 }

{ @routine $69A3C4 DScriptSetPlayerProgressSectionAutoClear }
procedure DScriptSetPlayerProgressSectionAutoClear(plhnd: Integer; val: Boolean); stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhnd);
  if Player <> nil then
    Player.SetAutoClearSection(val);
end;
{ @end $69A3C4 }

{ @routine $69A3E4 DScriptGetPlayerProgressSectionAutoClearInterval }
function DScriptGetPlayerProgressSectionAutoClearInterval(plhnd: Integer): Integer; stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhnd);
  if Player <> nil then
    {$IFDEF OC3_WIN64_PLAYER_OPT}
    Result := Player.FObjectPartition.FAutoClearInterval
    {$ELSE}
    Result := Player.GetAutoClearInterval
    {$ENDIF}
  else
    Result := 0;
end;
{ @end $69A3E4 }

{ @routine $69A408 DScriptSetPlayerProgressSectionAutoClearInterval }
procedure DScriptSetPlayerProgressSectionAutoClearInterval(plhnd, val: Integer); stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhnd);
  if Player <> nil then
    Player.SetAutoClearInterval(val);
end;
{ @end $69A408 }

{ @routine $69A428 DScriptGetPlayerProgressSectionCount }
function DScriptGetPlayerProgressSectionCount(plhnd: Integer): Integer; stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhnd);
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  if Assigned(Player) then Result := Player.FObjectPartition.FSections.Count else Result := 0;
  {$ELSE}
  if Assigned(Player) then Result := Player.FObjectPartition.CountProgressSections else Result := 0;
  {$ENDIF}
end;
{ @end $69A428 }

{ @routine $69A44C DScriptGetPlayerProgressSectionIntervalByIndex }
function DScriptGetPlayerProgressSectionIntervalByIndex(plhnd, psindex: Integer): Integer; stdcall;
var
  Player: TXPlayer;
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Section: TXProgressSection;
  {$ENDIF}
begin
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Player := ResolvePlayerByHandleFast(plhnd);
  if Player <> nil then
  begin
    Section := GetProgressSectionFast(Player, psindex);
    if Section <> nil then
    begin
      Result := Section.FInterval;
      Exit;
    end;
  end;
  Result := 0;
  {$ELSE}
  Player := DMScript.GetPlayerByHandle(plhnd);
  if Assigned(Player) and Assigned(Player.FObjectPartition.GetProgressSection(psindex)) then
    Result := Player.FObjectPartition.GetProgressSection(psindex).FInterval
  else
    Result := 0;
  {$ENDIF}
end;
{ @end $69A44C }

{ @routine $69A48C DScriptGetPlayerProgressSectionCountGOByIndex }
function DScriptGetPlayerProgressSectionCountGOByIndex(plhnd, psindex: Integer): Integer; stdcall;
var
  Player: TXPlayer;
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Section: TXProgressSection;
  {$ENDIF}
begin
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Player := ResolvePlayerByHandleFast(plhnd);
  if Player <> nil then
  begin
    Section := GetProgressSectionFast(Player, psindex);
    if Section <> nil then
    begin
      Result := Section.FObjects.Count;
      Exit;
    end;
  end;
  Result := 0;
  {$ELSE}
  Player := DMScript.GetPlayerByHandle(plhnd);
  if Assigned(Player) and Assigned(Player.FObjectPartition.GetProgressSection(psindex)) then
    Result := Player.FObjectPartition.GetProgressSection(psindex).Count
  else
    Result := 0;
  {$ENDIF}
end;
{ @end $69A48C }

{ @routine $69A4D0 DScriptGetPlayerProgressSectionIndexByInterval }
function DScriptGetPlayerProgressSectionIndexByInterval(plhnd, psinterval: Integer): Integer; stdcall;
var
  Player: TXPlayer;
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Sections: TPersistentObjectList;
  ListPtr: PPointerObjectList;
  Section: TXProgressSection;
  I, Cnt: Integer;
  {$ENDIF}
begin
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Player := ResolvePlayerByHandleFast(plhnd);
  if Player <> nil then
  begin
    Sections := Player.FObjectPartition.FSections;
    Cnt := Sections.Count;
    ListPtr := Sections.List;
    for I := 0 to Cnt - 1 do
    begin
      Section := TXProgressSection(ListPtr^[I]);
      if (Section <> nil) and (Section.FInterval = psinterval) then
      begin
        Result := I;
        Exit;
      end;
    end;
  end;
  Result := -1;
  {$ELSE}
  Player := DMScript.GetPlayerByHandle(plhnd);
  if Assigned(Player) then Result := Player.FObjectPartition.GetProgressSectionIndexByInterval(psinterval) else Result := -1;
  {$ENDIF}
end;
{ @end $69A4D0 }

{ @routine $69A4F8 DScriptGetOrAddPlayerProgressSectionByInterval }
function DScriptGetOrAddPlayerProgressSectionByInterval(plhnd, psinterval: Integer): Integer; stdcall;
var
  Player: TXPlayer;
begin
  Player := ResolvePlayerByHandleFast(plhnd);
  if Assigned(Player) then Result := Player.FObjectPartition.GetOrAddProgressSectionIndexByInterval(psinterval) else Result := -1;
end;
{ @end $69A4F8 }

{ @routine $69A520 DScriptSetPlayerProgressSectionOnReachedFuncByIndex }
procedure DScriptSetPlayerProgressSectionOnReachedFuncByIndex(plhnd, psindex: Integer; psfunc: AnsiString); stdcall;
var
  Player: TXPlayer;
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Section: TXProgressSection;
  {$ENDIF}
begin
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Player := ResolvePlayerByHandleFast(plhnd);
  if Player <> nil then
  begin
    Section := GetProgressSectionFast(Player, psindex);
    if Section <> nil then
      Section.SetOnReachedName(psfunc);
  end;
  {$ELSE}
  Player := DMScript.GetPlayerByHandle(plhnd);
  if Assigned(Player) and Assigned(Player.FObjectPartition.GetProgressSection(psindex)) then
    Player.FObjectPartition.GetProgressSection(psindex).SetOnReachedName(psfunc);
  {$ENDIF}
end;
{ @end $69A520 }

{ @routine $69A594 DScriptGetPlayerProgressSectionOnReachedFuncByIndex }
function DScriptGetPlayerProgressSectionOnReachedFuncByIndex(plhnd, psindex: Integer): AnsiString; stdcall;
var
  Player: TXPlayer;
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Section: TXProgressSection;
  {$ENDIF}
begin
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Player := ResolvePlayerByHandleFast(plhnd);
  if Player <> nil then
  begin
    Section := GetProgressSectionFast(Player, psindex);
    if Section <> nil then
    begin
      Result := Section.GetOnReachedName;
      Exit;
    end;
  end;
  Result := '';
  {$ELSE}
  Player := DMScript.GetPlayerByHandle(plhnd);
  if Assigned(Player) and Assigned(Player.FObjectPartition.GetProgressSection(psindex)) then
    Result := Player.FObjectPartition.GetProgressSection(psindex).GetOnReachedName
  else
    Result := '';
  {$ENDIF}
end;
{ @end $69A594 }

{ @routine $69A5E4 DScriptGetPlayerProgressSectionGOHandleByIndex }
function DScriptGetPlayerProgressSectionGOHandleByIndex(plhnd, psindex, goindex: Integer): Integer; stdcall;
var
  Player: TXPlayer;
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Section: TXProgressSection;
  Objs: TPersistentObjectList;
  {$ENDIF}
begin
  {$IFDEF OC3_WIN64_PLAYER_OPT}
  Player := ResolvePlayerByHandleFast(plhnd);
  if Player <> nil then
  begin
    Section := GetProgressSectionFast(Player, psindex);
    if Section <> nil then
    begin
      Objs := Section.FObjects;
      if (goindex >= 0) and (goindex < Objs.Count) then
      begin
        Result := GameObjToScriptHandleCached(Objs.List^[goindex]);
        Exit;
      end;
    end;
  end;
  Result := 0;
  {$ELSE}
  Player := DMScript.GetPlayerByHandle(plhnd);
  if Assigned(Player) and Assigned(Player.FObjectPartition.GetProgressSection(psindex)) then
    Result := PlayerObjToScriptHandle(Player.FObjectPartition.GetProgressSection(psindex).GetGameObject(goindex))
  else
    Result := 0;
  {$ENDIF}
end;
{ @end $69A5E4 }

{ @routine $69A62C DScriptGetProgressPlayersThread }
function DScriptGetProgressPlayersThread: Boolean; stdcall;
begin
  Result := GetPlayersFast.GetProgressPlayersThread;
end;
{ @end $69A62C }

{ @routine $69A63C DScriptSetProgressPlayersThread }
procedure DScriptSetProgressPlayersThread(const v: Boolean); stdcall;
begin
  GetPlayersFast.SetProgressPlayersThread(v);
end;
{ @end $69A63C }

{ @routine $69A658 DScriptGetProgressPlayersPriority }
function DScriptGetProgressPlayersPriority: Integer; stdcall;
begin
  Result := Ord(GetPlayersFast.GetProgressPlayersPriority);
end;
{ @end $69A658 }

{ @routine $69A66C DScriptSetProgressPlayersPriority }
procedure DScriptSetProgressPlayersPriority(const v: Integer); stdcall;
begin
  GetPlayersFast.SetProgressPlayersPriority(TThreadPriority(v));
end;
{ @end $69A66C }

{ @routine $69A688 DScriptGetProgressPlayersPerformance }
function DScriptGetProgressPlayersPerformance: Single; stdcall;
begin
  Result := GetPlayersFast.FLastDeltaTime;
end;
{ @end $69A688 }

{ @routine $69A6A4 DScriptSetProgressMaxDisabled }
procedure DScriptSetProgressMaxDisabled(const v: Boolean); stdcall;
begin
  GetPlayersFast.FProgressMaxDisabled := v;
end;
{ @end $69A6A4 }

{ @routine $69A6C0 DScriptGetProgressMaxDisabled }
function DScriptGetProgressMaxDisabled: Boolean; stdcall;
begin
  Result := GetPlayersFast.FProgressMaxDisabled;
end;
{ @end $69A6C0 }

// @unit-initialization $69A704
// @unit-finalization $69A6D4
initialization
finalization
end.
