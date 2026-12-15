unit XDScriptEnviroment;

// Registration strings preserve the spelling and parameter names exposed to game scripts.
interface

uses dsUnit, XDMScript, XEnvironment, XAir, XLightPatterns, XMap, XProject, XResource, XWaterField, XClouds, XColorTable, XSkyDome;

function RegisterUnit(ScriptUnit: TDSUnit): Boolean; // @addr $601140

procedure DScriptSetEnvironmentVisible(visible: Boolean); stdcall; // @addr $602D04
function DScriptGetEnvironmentVisible: Boolean; stdcall; // @addr $602D2C
procedure DScriptSetEnvironmentActive(active: Boolean); stdcall; // @addr $602D50
function DScriptGetEnvironmentActive: Boolean; stdcall; // @addr $602D78
procedure DScriptSetAirWeather(weather: Integer); stdcall; // @addr $602D9C
function DScriptGetAirWeather: Integer; stdcall; // @addr $602DD0
procedure DScriptSetAirWeatherTarget(weathertarget: Integer); stdcall; // @addr $602DFC
function DScriptGetAirWeatherTarget: Integer; stdcall; // @addr $602E30
procedure DScriptSetAirWeatherIntervalTarget(weatherintervaltarget: Integer); stdcall; // @addr $602E5C
function DScriptGetAirWeatherIntervalTarget: Integer; stdcall; // @addr $602E90
procedure DScriptSetAirWeatherRandom(weatherrandom: Boolean); stdcall; // @addr $602EBC
function DScriptGetAirWeatherRandom: Boolean; stdcall; // @addr $602EF0
procedure DScriptSetAirWeatherRandomStart(weatherrandomstart: Integer); stdcall; // @addr $602F1C
function DScriptGetAirWeatherRandomStart: Integer; stdcall; // @addr $602F50
procedure DScriptSetAirWeatherRandomEnd(weatherrandomend: Integer); stdcall; // @addr $602F7C
function DScriptGetAirWeatherRandomEnd: Integer; stdcall; // @addr $602FB0
procedure DScriptSetAirWindVector(x: Single; y: Single; z: Single); stdcall; // @addr $602FDC
procedure DScriptGetAirWindVector(var x, y, z: Single); stdcall; // @addr $603028
procedure DScriptSetAirWindVectorTarget(x: Single; y: Single; z: Single); stdcall; // @addr $60308C
procedure DScriptGetAirWindVectorTarget(var x, y, z: Single); stdcall; // @addr $6030D8
procedure DScriptSetAirWindIntervalTarget(windintervaltarget: Integer); stdcall; // @addr $60313C
function DScriptGetAirWindIntervalTarget: Integer; stdcall; // @addr $603170
procedure DScriptSetAirWindRandom(windrandom: Boolean); stdcall; // @addr $60319C
function DScriptGetAirWindRandom: Boolean; stdcall; // @addr $6031D0
procedure DScriptSetAirActive(active: Boolean); stdcall; // @addr $6031FC
function DScriptGetAirActive: Boolean; stdcall; // @addr $60322C
procedure DScriptSetCloudsSpeedFactor(f: Single); stdcall; // @addr $603258
function DScriptGetCloudsSpeedFactor: Single; stdcall; // @addr $60328C
procedure DScriptSetCloudsVisible(visible: Boolean); stdcall; // @addr $6032C8
function DScriptGetCloudsVisible: Boolean; stdcall; // @addr $6032FC
procedure DScriptSetCloudsActive(active: Boolean); stdcall; // @addr $603328
function DScriptGetCloudsActive: Boolean; stdcall; // @addr $60335C
procedure DScriptSetCloudsHorizont(horizont: Single); stdcall; // @addr $60338C
function DScriptGetCloudsHorizont: Single; stdcall; // @addr $6033C0
procedure DScriptSetCloudsHeight(height: Single); stdcall; // @addr $6033F4
function DScriptGetCloudsHeight: Single; stdcall; // @addr $603428
procedure DScriptSetCloudsFogDensity(fogdensity: Single); stdcall; // @addr $60345C
function DScriptGetCloudsFogDensity: Single; stdcall; // @addr $603490
procedure DScriptSetSkyDomeVisible(visible: Boolean); stdcall; // @addr $6034C4
function DScriptGetSkyDomeVisible: Boolean; stdcall; // @addr $6034F8
procedure DScriptSetSkyDomeActive(active: Boolean); stdcall; // @addr $603528
function DScriptGetSkyDomeActive: Boolean; stdcall; // @addr $60355C
procedure DScriptSetParticleCubeVisbleByName(const name: AnsiString; visible: Boolean); stdcall; // @addr $60358C
function DScriptGetParticleCubeVisbleByName(const name: AnsiString): Boolean; stdcall; // @addr $6035CC
procedure DScriptSetParticleCubeActiveByName(const name: AnsiString; active: Boolean); stdcall; // @addr $60360C
function DScriptGetParticleCubeActiveByName(const name: AnsiString): Boolean; stdcall; // @addr $603614
function DScriptGetParticleCubesCount: Integer; stdcall; // @addr $603658
function DScriptGetParticleCubeNameByIndex(index: Integer): AnsiString; stdcall; // @addr $60368C @ida "void __stdcall $name(char **a_Result, int a_index);"
function DScriptGetParticleCubeIndexByName(const name: AnsiString): Integer; stdcall; // @addr $6036E0
procedure DScriptSetParticleCubeVisbleByIndex(index: Integer; visible: Boolean); stdcall; // @addr $60371C
function DScriptGetParticleCubeVisbleByIndex(index: Integer): Boolean; stdcall; // @addr $60375C
procedure DScriptSetParticleCubeActiveByIndex(index: Integer; active: Boolean); stdcall; // @addr $60379C
function DScriptGetParticleCubeActiveByIndex(index: Integer): Boolean; stdcall; // @addr $6037DC
procedure DScriptSetLensFlareAngle(angle: Single); stdcall; // @addr $60381C
function DScriptGetLensFlareAngle: Single; stdcall; // @addr $603844
procedure DScriptSetLensFlareZOffset(zoffset: Single); stdcall; // @addr $603874
function DScriptGetLensFlareZOffset: Single; stdcall; // @addr $60389C
procedure DScriptSetLensFlareFileName(filename: AnsiString); stdcall; // @addr $6038CC
function DScriptGetLensFlareFileName: AnsiString; stdcall; // @addr $603928 @ida "void __stdcall $name(char **a_Result);"
procedure DScriptMakeRandomClouds; stdcall; // @addr $60398C
procedure DScriptSetCurrentColorTableIndex(index: Integer); stdcall; // @addr $603958
function DScriptGetCurrentColorTableIndex: Integer; stdcall; // @addr $603978
function DScriptGetCurrentWaterOffset: Single; stdcall; // @addr $6039A4
procedure DScriptSetLightPattern(const id: AnsiString); stdcall; // @addr $6039C4
procedure DScriptSetBlendToLightPatternInterval(interval: Integer); stdcall; // @addr $6039F0
function DScriptGetBlendToLightPatternInterval: Integer; stdcall; // @addr $603A1C
procedure DScriptSetBlendToLightPattern(const id: AnsiString); stdcall; // @addr $603A40
function DScriptGetBlendToLightPattern: AnsiString; stdcall; // @addr $603A6C @ida "void __stdcall $name(char **a_Result);"
function DScriptGetLightPatternsCount: Integer; stdcall; // @addr $603AA4
function DScriptGetLightPatternID(index: Integer): AnsiString; stdcall; // @addr $603ACC @ida "void __stdcall $name(char **a_Result, int a_index);"
procedure DScriptSetLightPatternByIndex(index: Integer); stdcall; // @addr $603B34
procedure DScriptResetBlendToLightPattern; stdcall; // @addr $603B60
procedure DScriptLensFlareDataListClear; stdcall; // @addr $603B84
procedure DScriptSetCurrentWaterName(const name: AnsiString); stdcall; // @addr $603BAC
function DScriptGetCurrentWaterName: AnsiString; stdcall; // @addr $603BD4 @ida "void __stdcall $name(char **a_Result);"
procedure DScriptSetCurrentWaterIndex(const index: Integer); stdcall; // @addr $603C0C
function DScriptGetCurrentWaterIndex: Integer; stdcall; // @addr $603C34
procedure DScriptWaterFieldsClear; stdcall; // @addr $603C58
function DScriptWaterFieldGetCount: Integer; stdcall; // @addr $603C78
function DScriptWaterFieldGetIndexByName(const name: AnsiString): Integer; stdcall; // @addr $603C9C
function DScriptWaterFieldGetNameByIndex(const index: Integer): AnsiString; stdcall; // @addr $603CCC @ida "void __stdcall $name(char **a_Result, int a_index);"
function DScriptWaterFieldAdd(const name: AnsiString; const tx, tz, bx, bz, offsety: Single): Integer; stdcall; // @addr $603D30
procedure DScriptWaterFieldDelete(const index: Integer); stdcall; // @addr $603DA0
procedure DScriptWaterFieldSetCoord(const index: Integer; const tx, tz, bx, bz, offsety: Single); stdcall; // @addr $603DC8
procedure DScriptWaterFieldGetCoord(const index: Integer; var minx: Single; var minz: Single; var maxx: Single; var maxz: Single; var offsety: Single); stdcall; // @addr $603E30
procedure DScriptWaterFieldSetName(const index: Integer; const name: AnsiString); stdcall; // @addr $603EDC
procedure DScriptWaterFieldSetPosition(const index: Integer; const x, y, z: Single); stdcall; // @addr $603F30
procedure DScriptWaterFieldGetPosition(const index: Integer; var x: Single; var y: Single; var z: Single); stdcall; // @addr $603FA8
procedure DScriptWaterFieldSetOffsetY(const index: Integer; const offsety: Single); stdcall; // @addr $60400C
procedure DScriptWaterFieldGetOffsetY(const index: Integer; var offsety: Single); stdcall; // @addr $60405C

implementation
uses OSWGeometry, XSedimentInterface;


{ @routine $601140 RegisterUnit }
function RegisterUnit(ScriptUnit: TDSUnit): Boolean;
begin
  Result := False;
  ScriptUnit.CreateFunction('procedure SetEnvironmentVisible(visible: boolean)', @DScriptSetEnvironmentVisible);
  ScriptUnit.CreateFunction(' function GetEnvironmentVisible(): Boolean', @DScriptGetEnvironmentVisible);
  ScriptUnit.CreateFunction('procedure SetEnvironmentActive(active: boolean)', @DScriptSetEnvironmentActive);
  ScriptUnit.CreateFunction(' function GetEnvironmentActive(): Boolean', @DScriptGetEnvironmentActive);
  ScriptUnit.CreateFunction('procedure SetAirWeather(weather: Integer)', @DScriptSetAirWeather);
  ScriptUnit.CreateFunction(' function GetAirWeather(): Integer', @DScriptGetAirWeather);
  ScriptUnit.CreateFunction('procedure SetAirWeatherTarget(weathertarget: Integer)', @DScriptSetAirWeatherTarget);
  ScriptUnit.CreateFunction(' function GetAirWeatherTarget(): Integer', @DScriptGetAirWeatherTarget);
  ScriptUnit.CreateFunction('procedure SetAirWeatherIntervalTarget(weatherintervaltarget: integer)', @DScriptSetAirWeatherIntervalTarget);
  ScriptUnit.CreateFunction(' function GetAirWeatherIntervalTarget(): integer', @DScriptGetAirWeatherIntervalTarget);
  ScriptUnit.CreateFunction('procedure SetAirWeatherRandom(weatherrandom: boolean)', @DScriptSetAirWeatherRandom);
  ScriptUnit.CreateFunction(' function GetAirWeatherRandom(): boolean', @DScriptGetAirWeatherRandom);
  ScriptUnit.CreateFunction('procedure SetAirWeatherRandomStart(weatherrandomstart: integer)', @DScriptSetAirWeatherRandomStart);
  ScriptUnit.CreateFunction(' function GetAirWeatherRandomStart : Integer', @DScriptGetAirWeatherRandomStart);
  ScriptUnit.CreateFunction('procedure SetAirWeatherRandomEnd(weatherrandomend: integer)', @DScriptSetAirWeatherRandomEnd);
  ScriptUnit.CreateFunction(' function GetAirWeatherRandomEnd : Integer', @DScriptGetAirWeatherRandomEnd);
  ScriptUnit.CreateFunction('procedure SetAirWindVector(x: Float; y: Float; z: Float)', @DScriptSetAirWindVector);
  ScriptUnit.CreateFunction('procedure GetAirWindVector(var x, y, z: Float)', @DScriptGetAirWindVector);
  ScriptUnit.CreateFunction('procedure SetAirWindVectorTarget(x: Float; y: Float; z: Float)', @DScriptSetAirWindVectorTarget);
  ScriptUnit.CreateFunction('procedure GetAirWindVectorTarget(var x, y, z: Float)', @DScriptGetAirWindVectorTarget);
  ScriptUnit.CreateFunction('procedure SetAirWindIntervalTarget(windintervaltarget: integer)', @DScriptSetAirWindIntervalTarget);
  ScriptUnit.CreateFunction(' function GetAirWindIntervalTarget(): integer', @DScriptGetAirWindIntervalTarget);
  ScriptUnit.CreateFunction('procedure SetAirWindRandom(windrandom: boolean)', @DScriptSetAirWindRandom);
  ScriptUnit.CreateFunction(' function GetAirWindRandom(): boolean', @DScriptGetAirWindRandom);
  ScriptUnit.CreateFunction('procedure SetAirActive(active: boolean)', @DScriptSetAirActive);
  ScriptUnit.CreateFunction(' function GetAirActive(): boolean', @DScriptGetAirActive);
  ScriptUnit.CreateFunction('procedure SetCloudsSpeedFactor(f : Float)', @DScriptSetCloudsSpeedFactor);
  ScriptUnit.CreateFunction(' function GetCloudsSpeedFactor(): Float', @DScriptGetCloudsSpeedFactor);
  ScriptUnit.CreateFunction('procedure SetCloudsVisible(visible: boolean)', @DScriptSetCloudsVisible);
  ScriptUnit.CreateFunction(' function GetCloudsVisible(): Boolean', @DScriptGetCloudsVisible);
  ScriptUnit.CreateFunction('procedure SetCloudsActive(active: boolean)', @DScriptSetCloudsActive);
  ScriptUnit.CreateFunction(' function GetCloudsActive(): Boolean', @DScriptGetCloudsActive);
  ScriptUnit.CreateFunction('procedure SetCloudsHorizont(horizont : Float)', @DScriptSetCloudsHorizont);
  ScriptUnit.CreateFunction(' function GetCloudsHorizont : Float', @DScriptGetCloudsHorizont);
  ScriptUnit.CreateFunction('procedure SetCloudsHeight(height : Float)', @DScriptSetCloudsHeight);
  ScriptUnit.CreateFunction(' function GetCloudsHeight : Float', @DScriptGetCloudsHeight);
  ScriptUnit.CreateFunction('procedure SetCloudsFogDensity(fogdensity : Float)', @DScriptSetCloudsFogDensity);
  ScriptUnit.CreateFunction(' function GetCloudsFogDensity : Float', @DScriptGetCloudsFogDensity);
  ScriptUnit.CreateFunction('procedure SetSkyDomeVisible(visible: boolean)', @DScriptSetSkyDomeVisible);
  ScriptUnit.CreateFunction(' function GetSkyDomeVisible(): Boolean', @DScriptGetSkyDomeVisible);
  ScriptUnit.CreateFunction('procedure SetSkyDomeActive(active: boolean)', @DScriptSetSkyDomeActive);
  ScriptUnit.CreateFunction(' function GetSkyDomeActive(): Boolean', @DScriptGetSkyDomeActive);
  ScriptUnit.CreateFunction('procedure SetParticleCubeVisbleByName(const name: String; visible: boolean)', @DScriptSetParticleCubeVisbleByName);
  ScriptUnit.CreateFunction(' function GetParticleCubeVisbleByName(const name: String): Boolean', @DScriptGetParticleCubeVisbleByName);
  ScriptUnit.CreateFunction('procedure SetParticleCubeActiveByName(const name: String; active: boolean)', @DScriptSetParticleCubeActiveByName);
  ScriptUnit.CreateFunction(' function GetParticleCubeActiveByName(const name: String): Boolean', @DScriptGetParticleCubeActiveByName);
  ScriptUnit.CreateFunction(' function GetParticleCubesCount(): Integer', @DScriptGetParticleCubesCount);
  ScriptUnit.CreateFunction(' function GetParticleCubeNameByIndex(index: Integer): String', @DScriptGetParticleCubeNameByIndex);
  ScriptUnit.CreateFunction(' function GetParticleCubeIndexByName(const name: String): Integer', @DScriptGetParticleCubeIndexByName);
  ScriptUnit.CreateFunction('procedure SetParticleCubeVisbleByIndex(index: Integer; visible: boolean)', @DScriptSetParticleCubeVisbleByIndex);
  ScriptUnit.CreateFunction(' function GetParticleCubeVisbleByIndex(index: Integer): Boolean', @DScriptGetParticleCubeVisbleByIndex);
  ScriptUnit.CreateFunction('procedure SetParticleCubeActiveByIndex(index: Integer; active: boolean)', @DScriptSetParticleCubeActiveByIndex);
  ScriptUnit.CreateFunction(' function GetParticleCubeActiveByIndex(index: Integer): Boolean', @DScriptGetParticleCubeActiveByIndex);
  ScriptUnit.CreateFunction('procedure SetLensFlareAngle(angle : Float)', @DScriptSetLensFlareAngle);
  ScriptUnit.CreateFunction(' function GetLensFlareAngle : Float', @DScriptGetLensFlareAngle);
  ScriptUnit.CreateFunction('procedure SetLensFlareZOffset(zoffset : Float)', @DScriptSetLensFlareZOffset);
  ScriptUnit.CreateFunction(' function GetLensFlareZOffset : Float', @DScriptGetLensFlareZOffset);
  ScriptUnit.CreateFunction('procedure SetLensFlareFileName(filename : String)', @DScriptSetLensFlareFileName);
  ScriptUnit.CreateFunction(' function GetLensFlareFileName : String', @DScriptGetLensFlareFileName);
  ScriptUnit.CreateFunction('procedure MakeRandomClouds', @DScriptMakeRandomClouds);
  ScriptUnit.CreateFunction('procedure SetCurrentColorTableIndex(index : Integer)', @DScriptSetCurrentColorTableIndex);
  ScriptUnit.CreateFunction(' function GetCurrentColorTableIndex : Integer', @DScriptGetCurrentColorTableIndex);
  ScriptUnit.CreateFunction(' function GetCurrentWaterOffset : Float', @DScriptGetCurrentWaterOffset);
  ScriptUnit.CreateFunction('procedure SetLightPattern(const id : String)', @DScriptSetLightPattern);
  ScriptUnit.CreateFunction('procedure SetBlendToLightPatternInterval(interval : Integer)', @DScriptSetBlendToLightPatternInterval);
  ScriptUnit.CreateFunction(' function GetBlendToLightPatternInterval : Integer', @DScriptGetBlendToLightPatternInterval);
  ScriptUnit.CreateFunction('procedure SetBlendToLightPattern(const id : String)', @DScriptSetBlendToLightPattern);
  ScriptUnit.CreateFunction(' function GetBlendToLightPattern : String', @DScriptGetBlendToLightPattern);
  ScriptUnit.CreateFunction(' function GetLightPatternsCount : Integer', @DScriptGetLightPatternsCount);
  ScriptUnit.CreateFunction(' function GetLightPatternID(index : Integer) : String', @DScriptGetLightPatternID);
  ScriptUnit.CreateFunction('procedure SetLightPatternByIndex(index : Integer)', @DScriptSetLightPatternByIndex);
  ScriptUnit.CreateFunction('procedure ResetBlendToLightPattern', @DScriptResetBlendToLightPattern);
  ScriptUnit.CreateFunction('procedure LensFlareDataListClear', @DScriptLensFlareDataListClear);
  ScriptUnit.CreateFunction('procedure SetCurrentWaterName(const name : String)', @DScriptSetCurrentWaterName);
  ScriptUnit.CreateFunction(' function GetCurrentWaterName : String', @DScriptGetCurrentWaterName);
  ScriptUnit.CreateFunction('procedure SetCurrentWaterIndex(const index : Integer)', @DScriptSetCurrentWaterIndex);
  ScriptUnit.CreateFunction(' function GetCurrentWaterIndex : Integer', @DScriptGetCurrentWaterIndex);
  ScriptUnit.CreateFunction('procedure WaterFieldsClear()', @DScriptWaterFieldsClear);
  ScriptUnit.CreateFunction(' function WaterFieldGetCount : Integer', @DScriptWaterFieldGetCount);
  ScriptUnit.CreateFunction(' function WaterFieldGetIndexByName(const name : String) : Integer', @DScriptWaterFieldGetIndexByName);
  ScriptUnit.CreateFunction(' function WaterFieldGetNameByIndex(const index : Integer) : String', @DScriptWaterFieldGetNameByIndex);
  ScriptUnit.CreateFunction(' function WaterFieldAdd(const name : String; const tx, tz, bx, bz, offsety : Float) : Integer', @DScriptWaterFieldAdd);
  ScriptUnit.CreateFunction('procedure WaterFieldDelete(const index : Integer)', @DScriptWaterFieldDelete);
  ScriptUnit.CreateFunction('procedure WaterFieldSetCoord(const index : Integer; const tx, tz, bx, bz, offsety : Float)', @DScriptWaterFieldSetCoord);
  ScriptUnit.CreateFunction('procedure WaterFieldGetCoord(const index : Integer; var minx : Float; var minz : Float; var maxx : Float; var maxz : Float; var offsety : Float)', @DScriptWaterFieldGetCoord);
  ScriptUnit.CreateFunction('procedure WaterFieldSetName(const index : Integer; const name : String)', @DScriptWaterFieldSetName);
  ScriptUnit.CreateFunction('procedure WaterFieldSetPosition(const index : Integer; const x, y, z : Float)', @DScriptWaterFieldSetPosition);
  ScriptUnit.CreateFunction('procedure WaterFieldGetPosition(const index : Integer; var x : Float; var y : Float; var z : Float)', @DScriptWaterFieldGetPosition);
  ScriptUnit.CreateFunction('procedure WaterFieldSetOffsetY(const index : Integer; const offsety : Float)', @DScriptWaterFieldSetOffsetY);
  ScriptUnit.CreateFunction('procedure WaterFieldGetOffsetY(const index : Integer; var offsety : Float)', @DScriptWaterFieldGetOffsetY);
  Result := True;
end;
{ @end $601140 }

{ @routine $602D04 DScriptSetEnvironmentVisible }
procedure DScriptSetEnvironmentVisible(visible: Boolean); stdcall;
begin
  if DMScript.GetEnvironment <> nil then
    DMScript.GetEnvironment.FEnvironmentVisible := visible;
end;
{ @end $602D04 }

{ @routine $602D2C DScriptGetEnvironmentVisible }
function DScriptGetEnvironmentVisible: Boolean; stdcall;
begin
  if DMScript.GetEnvironment <> nil then
    Result := DMScript.GetEnvironment.FEnvironmentVisible;
end;
{ @end $602D2C }

{ @routine $602D50 DScriptSetEnvironmentActive }
procedure DScriptSetEnvironmentActive(active: Boolean); stdcall;
begin
  if DMScript.GetEnvironment <> nil then
    DMScript.GetEnvironment.FActive := active;
end;
{ @end $602D50 }

{ @routine $602D78 DScriptGetEnvironmentActive }
function DScriptGetEnvironmentActive: Boolean; stdcall;
begin
  if DMScript.GetEnvironment <> nil then
    Result := DMScript.GetEnvironment.FActive;
end;
{ @end $602D78 }

{ @routine $602D9C DScriptSetAirWeather }
procedure DScriptSetAirWeather(weather: Integer); stdcall;
begin
  if DMScript.GetEnvironment.Air <> nil then
    DMScript.GetEnvironment.Air.SetWeather(weather);
end;
{ @end $602D9C }

{ @routine $602DD0 DScriptGetAirWeather }
function DScriptGetAirWeather: Integer; stdcall;
begin
  if DMScript.GetEnvironment.Air <> nil then
    Result := DMScript.GetEnvironment.Air.Weather;
end;
{ @end $602DD0 }

{ @routine $602DFC DScriptSetAirWeatherTarget }
procedure DScriptSetAirWeatherTarget(weathertarget: Integer); stdcall;
begin
  if DMScript.GetEnvironment.Air <> nil then
    DMScript.GetEnvironment.Air.SetWeatherTarget(weathertarget);
end;
{ @end $602DFC }

{ @routine $602E30 DScriptGetAirWeatherTarget }
function DScriptGetAirWeatherTarget: Integer; stdcall;
begin
  if DMScript.GetEnvironment.Air <> nil then
    Result := DMScript.GetEnvironment.Air.WeatherTarget;
end;
{ @end $602E30 }

{ @routine $602E5C DScriptSetAirWeatherIntervalTarget }
procedure DScriptSetAirWeatherIntervalTarget(weatherintervaltarget: Integer); stdcall;
begin
  if DMScript.GetEnvironment.Air <> nil then
    DMScript.GetEnvironment.Air.SetWeatherIntervalTarget(weatherintervaltarget);
end;
{ @end $602E5C }

{ @routine $602E90 DScriptGetAirWeatherIntervalTarget }
function DScriptGetAirWeatherIntervalTarget: Integer; stdcall;
begin
  if DMScript.GetEnvironment.Air <> nil then
    Result := DMScript.GetEnvironment.Air.WeatherIntervalTarget;
end;
{ @end $602E90 }

{ @routine $602EBC DScriptSetAirWeatherRandom }
procedure DScriptSetAirWeatherRandom(weatherrandom: Boolean); stdcall;
begin
  if DMScript.GetEnvironment.Air <> nil then
    DMScript.GetEnvironment.Air.SetWeatherRandom(weatherrandom);
end;
{ @end $602EBC }

{ @routine $602EF0 DScriptGetAirWeatherRandom }
function DScriptGetAirWeatherRandom: Boolean; stdcall;
begin
  if DMScript.GetEnvironment.Air <> nil then
    Result := DMScript.GetEnvironment.Air.WeatherRandom;
end;
{ @end $602EF0 }

{ @routine $602F1C DScriptSetAirWeatherRandomStart }
procedure DScriptSetAirWeatherRandomStart(weatherrandomstart: Integer); stdcall;
begin
  if DMScript.GetEnvironment.Air <> nil then
    DMScript.GetEnvironment.Air.SetWeatherRandomStart(weatherrandomstart);
end;
{ @end $602F1C }

{ @routine $602F50 DScriptGetAirWeatherRandomStart }
function DScriptGetAirWeatherRandomStart: Integer; stdcall;
begin
  if DMScript.GetEnvironment.Air <> nil then
    Result := DMScript.GetEnvironment.Air.WeatherRandomStart;
end;
{ @end $602F50 }

{ @routine $602F7C DScriptSetAirWeatherRandomEnd }
procedure DScriptSetAirWeatherRandomEnd(weatherrandomend: Integer); stdcall;
begin
  if DMScript.GetEnvironment.Air <> nil then
    DMScript.GetEnvironment.Air.SetWeatherRandomEnd(weatherrandomend);
end;
{ @end $602F7C }

{ @routine $602FB0 DScriptGetAirWeatherRandomEnd }
function DScriptGetAirWeatherRandomEnd: Integer; stdcall;
begin
  if DMScript.GetEnvironment.Air <> nil then
    Result := DMScript.GetEnvironment.Air.WeatherRandomEnd;
end;
{ @end $602FB0 }

{ @routine $602FDC DScriptSetAirWindVector }
procedure DScriptSetAirWindVector(x: Single; y: Single; z: Single); stdcall;
var
  Wind: TVector;
begin
  if DMScript.GetEnvironment.Air <> nil then
  begin
    Wind[0] := x;
    Wind[1] := y;
    Wind[2] := z;
    DMScript.GetEnvironment.Air.SetWindVector(Wind);
  end;
end;
{ @end $602FDC }

{ @routine $603028 DScriptGetAirWindVector }
procedure DScriptGetAirWindVector(var x, y, z: Single); stdcall;
begin
  if DMScript.GetEnvironment.Air <> nil then
  begin
    x := DMScript.GetEnvironment.Air.WindVector[0];
    y := DMScript.GetEnvironment.Air.WindVector[1];
    z := DMScript.GetEnvironment.Air.WindVector[2];
  end;
end;
{ @end $603028 }

{ @routine $60308C DScriptSetAirWindVectorTarget }
procedure DScriptSetAirWindVectorTarget(x: Single; y: Single; z: Single); stdcall;
var
  Wind: TVector;
begin
  if DMScript.GetEnvironment.Air <> nil then
  begin
    Wind[0] := x;
    Wind[1] := y;
    Wind[2] := z;
    DMScript.GetEnvironment.Air.SetWindVectorTarget(Wind);
  end;
end;
{ @end $60308C }

{ @routine $6030D8 DScriptGetAirWindVectorTarget }
procedure DScriptGetAirWindVectorTarget(var x, y, z: Single); stdcall;
begin
  if DMScript.GetEnvironment.Air <> nil then
  begin
    x := DMScript.GetEnvironment.Air.WindVectorTarget[0];
    y := DMScript.GetEnvironment.Air.WindVectorTarget[1];
    z := DMScript.GetEnvironment.Air.WindVectorTarget[2];
  end;
end;
{ @end $6030D8 }

{ @routine $60313C DScriptSetAirWindIntervalTarget }
procedure DScriptSetAirWindIntervalTarget(windintervaltarget: Integer); stdcall;
begin
  if DMScript.GetEnvironment.Air <> nil then
    DMScript.GetEnvironment.Air.SetWindIntervalTarget(windintervaltarget);
end;
{ @end $60313C }

{ @routine $603170 DScriptGetAirWindIntervalTarget }
function DScriptGetAirWindIntervalTarget: Integer; stdcall;
begin
  if DMScript.GetEnvironment.Air <> nil then
    Result := DMScript.GetEnvironment.Air.WindIntervalTarget;
end;
{ @end $603170 }

{ @routine $60319C DScriptSetAirWindRandom }
procedure DScriptSetAirWindRandom(windrandom: Boolean); stdcall;
begin
  if DMScript.GetEnvironment.Air <> nil then
    DMScript.GetEnvironment.Air.SetWindRandom(windrandom);
end;
{ @end $60319C }

{ @routine $6031D0 DScriptGetAirWindRandom }
function DScriptGetAirWindRandom: Boolean; stdcall;
begin
  if DMScript.GetEnvironment.Air <> nil then
    Result := DMScript.GetEnvironment.Air.WindRandom;
end;
{ @end $6031D0 }

{ @routine $6031FC DScriptSetAirActive }
procedure DScriptSetAirActive(active: Boolean); stdcall;
begin
  if DMScript.GetEnvironment.Air <> nil then
    DMScript.GetEnvironment.Air.Active := active;
end;
{ @end $6031FC }

{ @routine $60322C DScriptGetAirActive }
function DScriptGetAirActive: Boolean; stdcall;
begin
  if DMScript.GetEnvironment.Air <> nil then
    Result := DMScript.GetEnvironment.Air.Active;
end;
{ @end $60322C }

{ @routine $603258 DScriptSetCloudsSpeedFactor }
procedure DScriptSetCloudsSpeedFactor(f: Single); stdcall;
begin
  if DMScript.GetEnvironment.CloudsBlock <> nil then
    DMScript.GetEnvironment.CloudsBlock.SpeedFactor := f;
end;
{ @end $603258 }

{ @routine $60328C DScriptGetCloudsSpeedFactor }
function DScriptGetCloudsSpeedFactor: Single; stdcall;
begin
  if DMScript.GetEnvironment.CloudsBlock <> nil then
    Result := DMScript.GetEnvironment.CloudsBlock.SpeedFactor
  else
    Result := 0.0;
end;
{ @end $60328C }

{ @routine $6032C8 DScriptSetCloudsVisible }
procedure DScriptSetCloudsVisible(visible: Boolean); stdcall;
begin
  if DMScript.GetEnvironment.CloudsBlock <> nil then
    DMScript.GetEnvironment.CloudsBlock.SetVisible(visible);
end;
{ @end $6032C8 }

{ @routine $6032FC DScriptGetCloudsVisible }
function DScriptGetCloudsVisible: Boolean; stdcall;
begin
  if DMScript.GetEnvironment.CloudsBlock <> nil then
    Result := DMScript.GetEnvironment.CloudsBlock.FVisible;
end;
{ @end $6032FC }

{ @routine $603328 DScriptSetCloudsActive }
procedure DScriptSetCloudsActive(active: Boolean); stdcall;
begin
  if DMScript.GetEnvironment.CloudsBlock <> nil then
    DMScript.GetEnvironment.CloudsBlock.Active := active;
end;
{ @end $603328 }

{ @routine $60335C DScriptGetCloudsActive }
function DScriptGetCloudsActive: Boolean; stdcall;
begin
  if DMScript.GetEnvironment.CloudsBlock <> nil then
    Result := DMScript.GetEnvironment.CloudsBlock.Active;
end;
{ @end $60335C }

{ @routine $60338C DScriptSetCloudsHorizont }
procedure DScriptSetCloudsHorizont(horizont: Single); stdcall;
begin
  if DMScript.GetEnvironment.CloudsBlock <> nil then
    DMScript.GetEnvironment.CloudsBlock.Horizon := horizont;
end;
{ @end $60338C }

{ @routine $6033C0 DScriptGetCloudsHorizont }
function DScriptGetCloudsHorizont: Single; stdcall;
begin
  if DMScript.GetEnvironment.CloudsBlock <> nil then
    Result := DMScript.GetEnvironment.CloudsBlock.Horizon;
end;
{ @end $6033C0 }

{ @routine $6033F4 DScriptSetCloudsHeight }
procedure DScriptSetCloudsHeight(height: Single); stdcall;
begin
  if DMScript.GetEnvironment.CloudsBlock <> nil then
    DMScript.GetEnvironment.CloudsBlock.Height := height;
end;
{ @end $6033F4 }

{ @routine $603428 DScriptGetCloudsHeight }
function DScriptGetCloudsHeight: Single; stdcall;
begin
  if DMScript.GetEnvironment.CloudsBlock <> nil then
    Result := DMScript.GetEnvironment.CloudsBlock.Height;
end;
{ @end $603428 }

{ @routine $60345C DScriptSetCloudsFogDensity }
procedure DScriptSetCloudsFogDensity(fogdensity: Single); stdcall;
begin
  if DMScript.GetEnvironment.CloudsBlock <> nil then
    DMScript.GetEnvironment.CloudsBlock.FogDensity := fogdensity;
end;
{ @end $60345C }

{ @routine $603490 DScriptGetCloudsFogDensity }
function DScriptGetCloudsFogDensity: Single; stdcall;
begin
  if DMScript.GetEnvironment.CloudsBlock <> nil then
    Result := DMScript.GetEnvironment.CloudsBlock.FogDensity;
end;
{ @end $603490 }

{ @routine $6034C4 DScriptSetSkyDomeVisible }
procedure DScriptSetSkyDomeVisible(visible: Boolean); stdcall;
begin
  if DMScript.GetEnvironment.Sky <> nil then
    DMScript.GetEnvironment.Sky.SkyVisible := visible;
end;
{ @end $6034C4 }

{ @routine $6034F8 DScriptGetSkyDomeVisible }
function DScriptGetSkyDomeVisible: Boolean; stdcall;
begin
  if DMScript.GetEnvironment.Sky <> nil then
    Result := DMScript.GetEnvironment.Sky.SkyVisible;
end;
{ @end $6034F8 }

{ @routine $603528 DScriptSetSkyDomeActive }
procedure DScriptSetSkyDomeActive(active: Boolean); stdcall;
begin
  if DMScript.GetEnvironment.Sky <> nil then
    DMScript.GetEnvironment.Sky.SkyActive := active;
end;
{ @end $603528 }

{ @routine $60355C DScriptGetSkyDomeActive }
function DScriptGetSkyDomeActive: Boolean; stdcall;
begin
  if DMScript.GetEnvironment.CloudsBlock <> nil then
    Result := DMScript.GetEnvironment.Sky.SkyActive;
end;
{ @end $60355C }

{ @routine $60358C DScriptSetParticleCubeVisbleByName }
procedure DScriptSetParticleCubeVisbleByName(const name: AnsiString; visible: Boolean); stdcall;
var
  ParticleCube: TXParticleCube;
begin
  if DMScript.GetEnvironment.ParticleCubeManager <> nil then
  begin
    ParticleCube := DMScript.GetEnvironment.ParticleCubeManager.GetParticleCube(name);
    if ParticleCube <> nil then
      ParticleCube.SetVisible(visible);
  end;
end;
{ @end $60358C }

{ @routine $6035CC DScriptGetParticleCubeVisbleByName }
function DScriptGetParticleCubeVisbleByName(const name: AnsiString): Boolean; stdcall;
var
  ParticleCube: TXParticleCube;
begin
  Result := False;
  if DMScript.GetEnvironment.ParticleCubeManager <> nil then
  begin
    ParticleCube := DMScript.GetEnvironment.ParticleCubeManager.GetParticleCube(name);
    if ParticleCube <> nil then
      Result := ParticleCube.FVisible;
  end;
end;
{ @end $6035CC }

{ @routine $60360C DScriptSetParticleCubeActiveByName }
procedure DScriptSetParticleCubeActiveByName(const name: AnsiString; active: Boolean); stdcall;
begin
end;
{ @end $60360C }

{ @routine $603614 DScriptGetParticleCubeActiveByName }
function DScriptGetParticleCubeActiveByName(const name: AnsiString): Boolean; stdcall;
var
  ParticleCube: TXParticleCube;
begin
  Result := False;
  if DMScript.GetEnvironment.ParticleCubeManager <> nil then
  begin
    ParticleCube := DMScript.GetEnvironment.ParticleCubeManager.GetParticleCube(name);
    if ParticleCube <> nil then
      Result := ParticleCube.FActive;
  end;
end;
{ @end $603614 }

{ @routine $603658 DScriptGetParticleCubesCount }
function DScriptGetParticleCubesCount: Integer; stdcall;
begin
  Result := 0;
  if DMScript.GetEnvironment.ParticleCubeManager <> nil then
    Result := DMScript.GetEnvironment.ParticleCubeManager.GetParticleCubeCount;
end;
{ @end $603658 }

{ @routine $60368C DScriptGetParticleCubeNameByIndex }
function DScriptGetParticleCubeNameByIndex(index: Integer): AnsiString; stdcall;
var
  ParticleCube: TXParticleCube;
begin
  Result := '';
  if DMScript.GetEnvironment.ParticleCubeManager <> nil then
  begin
    ParticleCube := DMScript.GetEnvironment.ParticleCubeManager.GetParticleCubeProp(index);
    if ParticleCube <> nil then
      Result := ParticleCube.FName;
  end;
end;
{ @end $60368C }

{ @routine $6036E0 DScriptGetParticleCubeIndexByName }
function DScriptGetParticleCubeIndexByName(const name: AnsiString): Integer; stdcall;
begin
  Result := -1;
  if DMScript.GetEnvironment.ParticleCubeManager <> nil then
    Result := DMScript.GetEnvironment.ParticleCubeManager.IndexOf(name);
end;
{ @end $6036E0 }

{ @routine $60371C DScriptSetParticleCubeVisbleByIndex }
procedure DScriptSetParticleCubeVisbleByIndex(index: Integer; visible: Boolean); stdcall;
var
  ParticleCube: TXParticleCube;
begin
  if DMScript.GetEnvironment.ParticleCubeManager <> nil then
  begin
    ParticleCube := DMScript.GetEnvironment.ParticleCubeManager.GetParticleCubeProp(index);
    if ParticleCube <> nil then
      ParticleCube.SetVisible(visible);
  end;
end;
{ @end $60371C }

{ @routine $60375C DScriptGetParticleCubeVisbleByIndex }
function DScriptGetParticleCubeVisbleByIndex(index: Integer): Boolean; stdcall;
var
  ParticleCube: TXParticleCube;
begin
  Result := False;
  if DMScript.GetEnvironment.ParticleCubeManager <> nil then
  begin
    ParticleCube := DMScript.GetEnvironment.ParticleCubeManager.GetParticleCubeProp(index);
    if ParticleCube <> nil then
      Result := ParticleCube.FVisible;
  end;
end;
{ @end $60375C }

{ @routine $60379C DScriptSetParticleCubeActiveByIndex }
procedure DScriptSetParticleCubeActiveByIndex(index: Integer; active: Boolean); stdcall;
var
  ParticleCube: TXParticleCube;
begin
  if DMScript.GetEnvironment.ParticleCubeManager <> nil then
  begin
    ParticleCube := DMScript.GetEnvironment.ParticleCubeManager.GetParticleCubeProp(index);
    if ParticleCube <> nil then
      ParticleCube.FActive := active;
  end;
end;
{ @end $60379C }

{ @routine $6037DC DScriptGetParticleCubeActiveByIndex }
function DScriptGetParticleCubeActiveByIndex(index: Integer): Boolean; stdcall;
var
  Cube: TXParticleCube;
begin
  if DMScript.GetEnvironment.ParticleCubeManager <> nil then
  begin
    Cube := DMScript.GetEnvironment.ParticleCubeManager.GetParticleCubeProp(index);
    if Cube <> nil then Result := Cube.FActive;
  end;
end;
{ @end $6037DC }

{ @routine $60381C DScriptSetLensFlareAngle }
procedure DScriptSetLensFlareAngle(angle: Single); stdcall;
begin
  if DMScript.GetEnvironment <> nil then
    DMScript.GetEnvironment.FLensFlareAngle := angle;
end;
{ @end $60381C }

{ @routine $603844 DScriptGetLensFlareAngle }
function DScriptGetLensFlareAngle: Single; stdcall;
begin
  if DMScript.GetEnvironment <> nil then
    Result := DMScript.GetEnvironment.FLensFlareAngle
  else
    Result := 0;
end;
{ @end $603844 }

{ @routine $603874 DScriptSetLensFlareZOffset }
procedure DScriptSetLensFlareZOffset(zoffset: Single); stdcall;
begin
  if DMScript.GetEnvironment <> nil then
    DMScript.GetEnvironment.FLensFlareZOffset := zoffset;
end;
{ @end $603874 }

{ @routine $60389C DScriptGetLensFlareZOffset }
function DScriptGetLensFlareZOffset: Single; stdcall;
begin
  if DMScript.GetEnvironment <> nil then
    Result := DMScript.GetEnvironment.FLensFlareZOffset
  else
    Result := 0;
end;
{ @end $60389C }

{ @routine $6038CC DScriptSetLensFlareFileName }
procedure DScriptSetLensFlareFileName(filename: AnsiString); stdcall;
begin
  if DMScript.GetEnvironment <> nil then
    DMScript.GetEnvironment.LFLoadFromFile(filename);
end;
{ @end $6038CC }

{ @routine $603928 DScriptGetLensFlareFileName }
function DScriptGetLensFlareFileName: AnsiString; stdcall;
begin
  if DMScript.GetEnvironment <> nil then
    Result := DMScript.GetEnvironment.FlareFileName;
end;
{ @end $603928 }

{ @routine $603958 DScriptSetCurrentColorTableIndex }
procedure DScriptSetCurrentColorTableIndex(index: Integer); stdcall;
begin
  DMScript.GetEnvironment.ColorTableInterface.SetCurrTableInd(index);
end;
{ @end $603958 }

{ @routine $603978 DScriptGetCurrentColorTableIndex }
function DScriptGetCurrentColorTableIndex: Integer; stdcall;
begin
  Result := DMScript.GetEnvironment.ColorTableInterface.StaticIndex;
end;
{ @end $603978 }

{ @routine $60398C DScriptMakeRandomClouds }
procedure DScriptMakeRandomClouds; stdcall;
begin
  DMScript.GetEnvironment.CloudsBlock.MakeRandomClouds;
end;
{ @end $60398C }

{ @routine $6039A4 DScriptGetCurrentWaterOffset }
function DScriptGetCurrentWaterOffset: Single; stdcall;
begin
  Result := DMScript.FProject.FMap.WaterManager.GetCurrentWaterOffset;
end;
{ @end $6039A4 }

{ @routine $6039C4 DScriptSetLightPattern }
procedure DScriptSetLightPattern(const id: AnsiString); stdcall;
begin
  if DMScript.FProject <> nil then
    DMScript.FProject.Resources.FLightPatternsLibrary.SetLightPattern(id);
end;
{ @end $6039C4 }

{ @routine $6039F0 DScriptSetBlendToLightPatternInterval }
procedure DScriptSetBlendToLightPatternInterval(interval: Integer); stdcall;
begin
  if DMScript.FProject <> nil then
    DMScript.FProject.Resources.FLightPatternsLibrary.BlendTime := interval;
end;
{ @end $6039F0 }

{ @routine $603A1C DScriptGetBlendToLightPatternInterval }
function DScriptGetBlendToLightPatternInterval: Integer; stdcall;
begin
  if DMScript.FProject <> nil then
    Result := DMScript.FProject.Resources.FLightPatternsLibrary.BlendTime
  else
    Result := 0;
end;
{ @end $603A1C }

{ @routine $603A40 DScriptSetBlendToLightPattern }
procedure DScriptSetBlendToLightPattern(const id: AnsiString); stdcall;
begin
  if DMScript.FProject <> nil then
    DMScript.FProject.Resources.FLightPatternsLibrary.StartBlendToPattern(id);
end;
{ @end $603A40 }

{ @routine $603A6C DScriptGetBlendToLightPattern }
function DScriptGetBlendToLightPattern: AnsiString; stdcall;
begin
  if DMScript.FProject <> nil then
    Result := DMScript.FProject.Resources.FLightPatternsLibrary.GetBlendToPatternID
  else
    Result := '';
end;
{ @end $603A6C }

{ @routine $603AA4 DScriptGetLightPatternsCount }
function DScriptGetLightPatternsCount: Integer; stdcall;
begin
  if DMScript.FProject <> nil then
    Result := DMScript.FProject.Resources.FLightPatternsLibrary.Count
  else
    Result := 0;
end;
{ @end $603AA4 }

{ @routine $603ACC DScriptGetLightPatternID }
function DScriptGetLightPatternID(index: Integer): AnsiString; stdcall;
begin
  if (DMScript.FProject <> nil) and (index >= 0) and (index < DMScript.FProject.Resources.FLightPatternsLibrary.Count) then
    Result := DMScript.FProject.Resources.FLightPatternsLibrary.GetLightPattern(index).PatternID
  else
    Result := '';
end;
{ @end $603ACC }

{ @routine $603B34 DScriptSetLightPatternByIndex }
procedure DScriptSetLightPatternByIndex(index: Integer); stdcall;
begin
  if DMScript.FProject <> nil then
    DMScript.FProject.Resources.FLightPatternsLibrary.SetLightPattern(index);
end;
{ @end $603B34 }

{ @routine $603B60 DScriptResetBlendToLightPattern }
procedure DScriptResetBlendToLightPattern; stdcall;
begin
  if DMScript.FProject <> nil then
    DMScript.FProject.Resources.FLightPatternsLibrary.ResetBlend;
end;
{ @end $603B60 }

{ @routine $603B84 DScriptLensFlareDataListClear }
procedure DScriptLensFlareDataListClear; stdcall;
begin
  if DMScript.FProject <> nil then
    DMScript.FProject.Resources.FLightPatternsLibrary.FlareData.Clear;
end;
{ @end $603B84 }

{ @routine $603BAC DScriptSetCurrentWaterName }
procedure DScriptSetCurrentWaterName(const name: AnsiString); stdcall;
begin
  if DMScript.FProject <> nil then
    DMScript.FProject.FMap.WaterManager.SetCurrentWaterName(name);
end;
{ @end $603BAC }

{ @routine $603BD4 DScriptGetCurrentWaterName }
function DScriptGetCurrentWaterName: AnsiString; stdcall;
begin
  if DMScript.FProject <> nil then
    Result := DMScript.FProject.FMap.WaterManager.GetCurrentWaterName
  else
    Result := '';
end;
{ @end $603BD4 }

{ @routine $603C0C DScriptSetCurrentWaterIndex }
procedure DScriptSetCurrentWaterIndex(const index: Integer); stdcall;
begin
  if DMScript.FProject <> nil then
    DMScript.FProject.FMap.WaterManager.SetCurrentWaterIndex(index);
end;
{ @end $603C0C }

{ @routine $603C34 DScriptGetCurrentWaterIndex }
function DScriptGetCurrentWaterIndex: Integer; stdcall;
begin
  if DMScript.FProject <> nil then
  begin
    Result := DMScript.FProject.FMap.WaterManager.GetCurrentWaterIndex;
    Exit;
  end;
  Result := 0;
end;
{ @end $603C34 }

{ @routine $603C58 DScriptWaterFieldsClear }
procedure DScriptWaterFieldsClear; stdcall;
begin
  if DMScript.FProject <> nil then
    DMScript.FProject.FMap.FWaterFields.Reset;
end;
{ @end $603C58 }

{ @routine $603C78 DScriptWaterFieldGetCount }
function DScriptWaterFieldGetCount: Integer; stdcall;
begin
  if DMScript.FProject <> nil then
    Result := DMScript.FProject.FMap.FWaterFields.GetWaterFieldCount
  else
    Result := 0;
end;
{ @end $603C78 }

{ @routine $603C9C DScriptWaterFieldGetIndexByName }
function DScriptWaterFieldGetIndexByName(const name: AnsiString): Integer; stdcall;
begin
  if DMScript.FProject <> nil then
    Result := DMScript.FProject.FMap.FWaterFields.GetIndexByName(name)
  else
    Result := -1;
end;
{ @end $603C9C }

{ @routine $603CCC DScriptWaterFieldGetNameByIndex }
function DScriptWaterFieldGetNameByIndex(const index: Integer): AnsiString; stdcall;
begin
  if (DMScript.FProject <> nil) and (index >= 0) and (index < DMScript.FProject.FMap.FWaterFields.GetWaterFieldCount) then
    Result := DMScript.FProject.FMap.FWaterFields.GetByIndex(index).Name
  else
    Result := '';
end;
{ @end $603CCC }

{ @routine $603D30 DScriptWaterFieldAdd }
function DScriptWaterFieldAdd(const name: AnsiString; const tx, tz, bx, bz, offsety: Single): Integer; stdcall;
var
  WaterField: TXWaterField;
begin
  if DMScript.FProject <> nil then
  begin
    WaterField := DMScript.FProject.FMap.FWaterFields.AddWaterField;
    WaterField.Name := name;
    WaterField.SetRectangle(tx, tz, bx, bz);
    WaterField.SetOffsetY(offsety);
    Result := (DMScript.FProject.FMap.FWaterFields.GetWaterFieldCount - 1);
  end
  else
    Result := -1;
end;
{ @end $603D30 }

{ @routine $603DA0 DScriptWaterFieldDelete }
procedure DScriptWaterFieldDelete(const index: Integer); stdcall;
begin
  if DMScript.FProject <> nil then
    DMScript.FProject.FMap.FWaterFields.DeleteWaterField(index);
end;
{ @end $603DA0 }

{ @routine $603DC8 DScriptWaterFieldSetCoord }
procedure DScriptWaterFieldSetCoord(const index: Integer; const tx, tz, bx, bz, offsety: Single); stdcall;
var
  WaterField: TXWaterField;
begin
  if (DMScript.FProject <> nil) and (index >= 0) and (index < DMScript.FProject.FMap.FWaterFields.GetWaterFieldCount) then
  begin
    WaterField := DMScript.FProject.FMap.FWaterFields.GetByIndex(index);
    WaterField.SetRectangle(tx, tz, bx, bz);
    WaterField.SetOffsetY(offsety);
  end;
end;
{ @end $603DC8 }

{ @routine $603E30 DScriptWaterFieldGetCoord }
procedure DScriptWaterFieldGetCoord(const index: Integer; var minx: Single; var minz: Single; var maxx: Single; var maxz: Single; var offsety: Single); stdcall;
var
  WaterField: TXWaterField;
begin
  if ((DMScript.FProject <> nil) and (index >= 0)) and (index < DMScript.FProject.FMap.FWaterFields.GetWaterFieldCount) then
  begin
    WaterField := DMScript.FProject.FMap.FWaterFields.GetByIndex(index);
    minx := (WaterField.FPosition.FCoords[0] - (WaterField.Width * 0.5));
    minz := (WaterField.FPosition.FCoords[2] - (WaterField.Depth * 0.5));
    maxx := (minx + WaterField.Width);
    maxz := (minz + WaterField.Depth);
    offsety := WaterField.GetOffsetY;
  end;
end;
{ @end $603E30 }

{ @routine $603EDC DScriptWaterFieldSetName }
procedure DScriptWaterFieldSetName(const index: Integer; const name: AnsiString); stdcall;
begin
  if (DMScript.FProject <> nil) and (index >= 0) and (index < DMScript.FProject.FMap.FWaterFields.GetWaterFieldCount) then
    DMScript.FProject.FMap.FWaterFields.GetByIndex(index).Name := name;
end;
{ @end $603EDC }

{ @routine $603F30 DScriptWaterFieldSetPosition }
procedure DScriptWaterFieldSetPosition(const index: Integer; const x, y, z: Single); stdcall;
var
  WaterField: TXWaterField;
begin
  if (DMScript.FProject <> nil) and (index >= 0) and (index < DMScript.FProject.FMap.FWaterFields.GetWaterFieldCount) then
  begin
    WaterField := DMScript.FProject.FMap.FWaterFields.GetByIndex(index);
    WaterField.FPosition.SetCoordinate(0, x);
    WaterField.FPosition.SetCoordinate(1, y);
    WaterField.FPosition.SetCoordinate(2, z);
  end;
end;
{ @end $603F30 }

{ @routine $603FA8 DScriptWaterFieldGetPosition }
procedure DScriptWaterFieldGetPosition(const index: Integer; var x: Single; var y: Single; var z: Single); stdcall;
var
  WaterField: TXWaterField;
begin
  if (DMScript.FProject <> nil) and (index >= 0) and
    (index < DMScript.FProject.FMap.FWaterFields.GetWaterFieldCount) then
  begin
    WaterField := DMScript.FProject.FMap.FWaterFields.GetByIndex(index);
    x := WaterField.FPosition.FCoords[0];
    y := WaterField.FPosition.FCoords[1];
    z := WaterField.FPosition.FCoords[2];
  end;
end;
{ @end $603FA8 }

{ @routine $60400C DScriptWaterFieldSetOffsetY }
procedure DScriptWaterFieldSetOffsetY(const index: Integer; const offsety: Single); stdcall;
begin
  if (DMScript.FProject <> nil) and (index >= 0) and (index < DMScript.FProject.FMap.FWaterFields.GetWaterFieldCount) then
    DMScript.FProject.FMap.FWaterFields.GetByIndex(index).SetOffsetY(offsety);
end;
{ @end $60400C }

{ @routine $60405C DScriptWaterFieldGetOffsetY }
procedure DScriptWaterFieldGetOffsetY(const index: Integer; var offsety: Single); stdcall;
begin
  if (DMScript.FProject <> nil) and (index >= 0) and (index < DMScript.FProject.FMap.FWaterFields.GetWaterFieldCount) then
    offsety := DMScript.FProject.FMap.FWaterFields.GetByIndex(index).GetOffsetY;
end;
{ @end $60405C }

// @unit-initialization $6040E0
// @unit-finalization $6040B0
initialization
finalization
end.
