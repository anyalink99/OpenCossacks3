unit XDScriptEnviroment;
{$I oc3.inc}

{ Script API of the environment: environment visibility, air (weather and wind), clouds, sky dome, particle
  cubes, lens flare, color tables, light patterns, water managers and water fields: the native unit
  XDScriptEnviroment (code 0x00601140..0x006040E7). RegisterUnit (0x00601140) registers 90 native functions with
  the script unit through TDSUnit slot $30 (Sub_0051A78C) with the original declaration strings in the original
  order; the script engine calls each DScript* function (stdcall). Translated from this repository's decomp/
  recovery and the disassembly of the game binary.
  PORT: getters that return an uninitialised register when the environment part is missing return 0/False here. }

interface

uses Classes, SysUtils, dsUnit;

function RegisterUnit(AUnit: TDSUnit): Boolean;
function Sub_00601140(AUnit: TDSUnit): Boolean; inline;

implementation

uses OSWVectorTypes, OSWMisc, OSWScene, XDMScript, XProject, XResource, XMap, XEnvironment, XAir, XClouds,
  XSkyDome, XSedimentInterface, XColorTable, XLightPatterns, XWater, XWaterField;

function Project: TXProject; inline;
begin
  Result := XDMScript.Sub_00705944.F4C;
end;

{ the environment of the render tree (TXRenderTree +$B8) }
function Env: TXEnvironment; inline;
begin
  Result := TXEnvironment(XDMScript.Sub_00705944.Sub_00705E08);
end;

function LightPatterns: TXLightPatterns; inline;
begin
  Result := XDMScript.Sub_00705944.F4C.FResource.FLightPatternsLibrary;
end;

function WaterFields: TXWaterFields; inline;
begin
  Result := TXWaterFields(XDMScript.Sub_00705944.F4C.FMap.FWaterFields);
end;

function WaterManager: TXWaterManager; inline;
begin
  Result := XDMScript.Sub_00705944.F4C.FMap.FWaterManager;
end;

{ water field by index, nil when out of range }
function Field(Index: Integer): TXWaterField;
begin
  Result := nil;
  if (Index >= 0) and (Index < WaterFields.Sub_0073B8DC) then
    Result := WaterFields.Sub_0073B9F8(Index);
end;

{ 0x00602D04 }
procedure DScriptSetEnvironmentVisible(visible: Boolean); stdcall;
begin
  if Env <> nil then Env.Visible := visible;
end;

{ 0x00602D2C }
function DScriptGetEnvironmentVisible: Boolean; stdcall;
begin
  if Env <> nil then Result := Env.Visible else Result := False;
end;

{ 0x00602D50 }
procedure DScriptSetEnvironmentActive(active: Boolean); stdcall;
begin
  if Env <> nil then Env.Active := active;
end;

{ 0x00602D78 }
function DScriptGetEnvironmentActive: Boolean; stdcall;
begin
  if Env <> nil then Result := Env.Active else Result := False;
end;

{ 0x00602D9C }
procedure DScriptSetAirWeather(weather: Integer); stdcall;
begin
  if Env.Air <> nil then Env.Air.Weather := Word(weather);
end;

{ 0x00602DD0 }
function DScriptGetAirWeather: Integer; stdcall;
begin
  if Env.Air <> nil then Result := Env.Air.Weather else Result := 0;
end;

{ 0x00602DFC }
procedure DScriptSetAirWeatherTarget(weathertarget: Integer); stdcall;
begin
  if Env.Air <> nil then Env.Air.WeatherTarget := Word(weathertarget);
end;

{ 0x00602E30 }
function DScriptGetAirWeatherTarget: Integer; stdcall;
begin
  if Env.Air <> nil then Result := Env.Air.WeatherTarget else Result := 0;
end;

{ 0x00602E5C }
procedure DScriptSetAirWeatherIntervalTarget(weatherintervaltarget: Integer); stdcall;
begin
  if Env.Air <> nil then Env.Air.WeatherIntervalTarget := Word(weatherintervaltarget);
end;

{ 0x00602E90 }
function DScriptGetAirWeatherIntervalTarget: Integer; stdcall;
begin
  if Env.Air <> nil then Result := Env.Air.WeatherIntervalTarget else Result := 0;
end;

{ 0x00602EBC }
procedure DScriptSetAirWeatherRandom(weatherrandom: Boolean); stdcall;
begin
  if Env.Air <> nil then Env.Air.WeatherRandom := weatherrandom;
end;

{ 0x00602EF0 }
function DScriptGetAirWeatherRandom: Boolean; stdcall;
begin
  if Env.Air <> nil then Result := Env.Air.WeatherRandom else Result := False;
end;

{ 0x00602F1C }
procedure DScriptSetAirWeatherRandomStart(weatherrandomstart: Integer); stdcall;
begin
  if Env.Air <> nil then Env.Air.WeatherRandomStart := Word(weatherrandomstart);
end;

{ 0x00602F50 }
function DScriptGetAirWeatherRandomStart: Integer; stdcall;
begin
  if Env.Air <> nil then Result := Env.Air.WeatherRandomStart else Result := 0;
end;

{ 0x00602F7C }
procedure DScriptSetAirWeatherRandomEnd(weatherrandomend: Integer); stdcall;
begin
  if Env.Air <> nil then Env.Air.WeatherRandomEnd := Word(weatherrandomend);
end;

{ 0x00602FB0 }
function DScriptGetAirWeatherRandomEnd: Integer; stdcall;
begin
  if Env.Air <> nil then Result := Env.Air.WeatherRandomEnd else Result := 0;
end;

{ 0x00602FDC }
procedure DScriptSetAirWindVector(x: Single; y: Single; z: Single); stdcall;
var
  V: TVector;
begin
  if Env.Air = nil then Exit;
  V[0] := x;
  V[1] := y;
  V[2] := z;
  V[3] := 0;  { PORT: uninitialised stack slot in the original }
  Env.Air.WindVector := V;
end;

{ 0x00603028 }
procedure DScriptGetAirWindVector(var x, y, z: Single); stdcall;
begin
  if Env.Air = nil then Exit;
  x := Env.Air.WindVector[0];
  y := Env.Air.WindVector[1];
  z := Env.Air.WindVector[2];
end;

{ 0x0060308C }
procedure DScriptSetAirWindVectorTarget(x: Single; y: Single; z: Single); stdcall;
var
  V: TVector;
begin
  if Env.Air = nil then Exit;
  V[0] := x;
  V[1] := y;
  V[2] := z;
  V[3] := 0;  { PORT: uninitialised stack slot in the original }
  Env.Air.WindVectorTarget := V;
end;

{ 0x006030D8 }
procedure DScriptGetAirWindVectorTarget(var x, y, z: Single); stdcall;
begin
  if Env.Air = nil then Exit;
  x := Env.Air.WindVectorTarget[0];
  y := Env.Air.WindVectorTarget[1];
  z := Env.Air.WindVectorTarget[2];
end;

{ 0x0060313C }
procedure DScriptSetAirWindIntervalTarget(windintervaltarget: Integer); stdcall;
begin
  if Env.Air <> nil then Env.Air.WindIntervalTarget := Word(windintervaltarget);
end;

{ 0x00603170 }
function DScriptGetAirWindIntervalTarget: Integer; stdcall;
begin
  if Env.Air <> nil then Result := Env.Air.WindIntervalTarget else Result := 0;
end;

{ 0x0060319C }
procedure DScriptSetAirWindRandom(windrandom: Boolean); stdcall;
begin
  if Env.Air <> nil then Env.Air.WindRandom := windrandom;
end;

{ 0x006031D0 }
function DScriptGetAirWindRandom: Boolean; stdcall;
begin
  if Env.Air <> nil then Result := Env.Air.WindRandom else Result := False;
end;

{ 0x006031FC }
procedure DScriptSetAirActive(active: Boolean); stdcall;
begin
  if Env.Air <> nil then Env.Air.Active := active;
end;

{ 0x0060322C }
function DScriptGetAirActive: Boolean; stdcall;
begin
  if Env.Air <> nil then Result := Env.Air.Active else Result := False;
end;

{ 0x00603258 }
procedure DScriptSetCloudsSpeedFactor(f: Single); stdcall;
begin
  if Env.CloudsBlock <> nil then Env.CloudsBlock.FSpeedFactor := f;
end;

{ 0x0060328C }
function DScriptGetCloudsSpeedFactor: Single; stdcall;
begin
  if Env.CloudsBlock <> nil then Result := Env.CloudsBlock.FSpeedFactor else Result := 0;
end;

{ 0x006032C8 }
procedure DScriptSetCloudsVisible(visible: Boolean); stdcall;
begin
  if Env.CloudsBlock <> nil then Env.CloudsBlock.Visible := visible;
end;

{ 0x006032FC }
function DScriptGetCloudsVisible: Boolean; stdcall;
begin
  if Env.CloudsBlock <> nil then Result := Env.CloudsBlock.FVisible else Result := False;
end;

{ 0x00603328 }
procedure DScriptSetCloudsActive(active: Boolean); stdcall;
begin
  if Env.CloudsBlock <> nil then Env.CloudsBlock.FActive := active;
end;

{ 0x0060335C }
function DScriptGetCloudsActive: Boolean; stdcall;
begin
  if Env.CloudsBlock <> nil then Result := Env.CloudsBlock.FActive else Result := False;
end;

{ 0x0060338C }
procedure DScriptSetCloudsHorizont(horizont: Single); stdcall;
begin
  if Env.CloudsBlock <> nil then Env.CloudsBlock.FHorizont := horizont;
end;

{ 0x006033C0 }
function DScriptGetCloudsHorizont: Single; stdcall;
begin
  { PORT: the original returns an uninitialised stack slot without clouds }
  if Env.CloudsBlock <> nil then Result := Env.CloudsBlock.FHorizont else Result := 0;
end;

{ 0x006033F4 }
procedure DScriptSetCloudsHeight(height: Single); stdcall;
begin
  if Env.CloudsBlock <> nil then Env.CloudsBlock.FHeight := height;
end;

{ 0x00603428 }
function DScriptGetCloudsHeight: Single; stdcall;
begin
  if Env.CloudsBlock <> nil then Result := Env.CloudsBlock.FHeight else Result := 0;
end;

{ 0x0060345C }
procedure DScriptSetCloudsFogDensity(fogdensity: Single); stdcall;
begin
  if Env.CloudsBlock <> nil then Env.CloudsBlock.FFogDensity := fogdensity;
end;

{ 0x00603490 }
function DScriptGetCloudsFogDensity: Single; stdcall;
begin
  if Env.CloudsBlock <> nil then Result := Env.CloudsBlock.FFogDensity else Result := 0;
end;

{ 0x006034C4 }
procedure DScriptSetSkyDomeVisible(visible: Boolean); stdcall;
begin
  if Env.SkyDome <> nil then Env.SkyDome.Visible := visible;
end;

{ 0x006034F8 }
function DScriptGetSkyDomeVisible: Boolean; stdcall;
begin
  if Env.SkyDome <> nil then Result := Env.SkyDome.Visible else Result := False;
end;

{ 0x00603528 }
procedure DScriptSetSkyDomeActive(active: Boolean); stdcall;
begin
  if Env.SkyDome <> nil then Env.SkyDome.Active := active;
end;

{ 0x0060355C }
function DScriptGetSkyDomeActive: Boolean; stdcall;
begin
  { 0x603567: tests the clouds block, reads the sky dome (as in the original) }
  if Env.CloudsBlock <> nil then Result := Env.SkyDome.Active else Result := False;
end;

{ 0x0060358C }
procedure DScriptSetParticleCubeVisbleByName(const name: AnsiString; visible: Boolean); stdcall;
var
  C: TXParticleCube;
begin
  if Env.ParticleCubeManager = nil then Exit;
  C := Env.ParticleCubeManager.Sub_00596E48(name);
  if C <> nil then C.Visible := visible;
end;

{ 0x006035CC }
function DScriptGetParticleCubeVisbleByName(const name: AnsiString): Boolean; stdcall;
var
  C: TXParticleCube;
begin
  Result := False;
  if Env.ParticleCubeManager = nil then Exit;
  C := Env.ParticleCubeManager.Sub_00596E48(name);
  if C <> nil then Result := C.Visible;
end;

{ 0x0060360C }
procedure DScriptSetParticleCubeActiveByName(const name: AnsiString; active: Boolean); stdcall;
begin
end;

{ 0x00603614 }
function DScriptGetParticleCubeActiveByName(const name: AnsiString): Boolean; stdcall;
var
  C: TXParticleCube;
begin
  Result := False;
  if Env.ParticleCubeManager = nil then Exit;
  C := Env.ParticleCubeManager.Sub_00596E48(name);
  if C <> nil then Result := C.Active;
end;

{ 0x00603658 }
function DScriptGetParticleCubesCount: Integer; stdcall;
begin
  Result := 0;
  if Env.ParticleCubeManager <> nil then Result := Env.ParticleCubeManager.Sub_00596ED4;
end;

{ 0x0060368C }
function DScriptGetParticleCubeNameByIndex(index: Integer): AnsiString; stdcall;
var
  C: TXParticleCube;
begin
  Result := '';
  if Env.ParticleCubeManager = nil then Exit;
  C := Env.ParticleCubeManager.Sub_00596DB0(index);
  if C <> nil then Result := C.Name;
end;

{ 0x006036E0 }
function DScriptGetParticleCubeIndexByName(const name: AnsiString): Integer; stdcall;
begin
  Result := -1;
  if Env.ParticleCubeManager <> nil then Result := Env.ParticleCubeManager.Sub_00596DC4(name);
end;

{ 0x0060371C }
procedure DScriptSetParticleCubeVisbleByIndex(index: Integer; visible: Boolean); stdcall;
var
  C: TXParticleCube;
begin
  if Env.ParticleCubeManager = nil then Exit;
  C := Env.ParticleCubeManager.Sub_00596DB0(index);
  if C <> nil then C.Visible := visible;
end;

{ 0x0060375C }
function DScriptGetParticleCubeVisbleByIndex(index: Integer): Boolean; stdcall;
var
  C: TXParticleCube;
begin
  Result := False;
  if Env.ParticleCubeManager = nil then Exit;
  C := Env.ParticleCubeManager.Sub_00596DB0(index);
  if C <> nil then Result := C.Visible;
end;

{ 0x0060379C }
procedure DScriptSetParticleCubeActiveByIndex(index: Integer; active: Boolean); stdcall;
var
  C: TXParticleCube;
begin
  if Env.ParticleCubeManager = nil then Exit;
  C := Env.ParticleCubeManager.Sub_00596DB0(index);
  if C <> nil then C.Active := active;
end;

{ 0x006037DC }
function DScriptGetParticleCubeActiveByIndex(index: Integer): Boolean; stdcall;
var
  C: TXParticleCube;
begin
  Result := False;
  if Env.ParticleCubeManager = nil then Exit;
  C := Env.ParticleCubeManager.Sub_00596DB0(index);
  if C <> nil then Result := C.Active;
end;

{ 0x0060381C }
procedure DScriptSetLensFlareAngle(angle: Single); stdcall;
begin
  if Env <> nil then Env.LensFlareAngle := angle;
end;

{ 0x00603844 }
function DScriptGetLensFlareAngle: Single; stdcall;
begin
  if Env <> nil then Result := Env.LensFlareAngle else Result := 0;
end;

{ 0x00603874 }
procedure DScriptSetLensFlareZOffset(zoffset: Single); stdcall;
begin
  if Env <> nil then Env.LensFlareZOffset := zoffset;
end;

{ 0x0060389C }
function DScriptGetLensFlareZOffset: Single; stdcall;
begin
  if Env <> nil then Result := Env.LensFlareZOffset else Result := 0;
end;

{ 0x006038CC }
procedure DScriptSetLensFlareFileName(filename: AnsiString); stdcall;
begin
  if Env <> nil then Env.Sub_0059EA68(filename);
end;

{ 0x00603928 }
function DScriptGetLensFlareFileName: AnsiString; stdcall;
begin
  { PORT: the original leaves the result untouched without an environment }
  if Env <> nil then Result := Env.LensFlareFileName else Result := '';
end;

{ 0x0060398C }
procedure DScriptMakeRandomClouds; stdcall;
begin
  Env.CloudsBlock.Sub_00591534;
end;

{ 0x00603958 }
procedure DScriptSetCurrentColorTableIndex(index: Integer); stdcall;
begin
  Env.ColorTableInterface.CurrTableInd := index;
end;

{ 0x00603978 }
function DScriptGetCurrentColorTableIndex: Integer; stdcall;
begin
  Result := Env.ColorTableInterface.CurrTableInd;
end;

{ 0x006039A4 }
function DScriptGetCurrentWaterOffset: Single; stdcall;
begin
  Result := WaterManager.Sub_00851CB8;
end;

{ 0x006039C4 }
procedure DScriptSetLightPattern(const id: AnsiString); stdcall;
begin
  if Project <> nil then LightPatterns.Sub_007E9F78(id);
end;

{ 0x006039F0 }
procedure DScriptSetBlendToLightPatternInterval(interval: Integer); stdcall;
begin
  if Project <> nil then LightPatterns.BlendToPatternInterval := interval;
end;

{ 0x00603A1C }
function DScriptGetBlendToLightPatternInterval: Integer; stdcall;
begin
  if Project <> nil then Result := LightPatterns.BlendToPatternInterval else Result := 0;
end;

{ 0x00603A40 }
procedure DScriptSetBlendToLightPattern(const id: AnsiString); stdcall;
begin
  if Project <> nil then LightPatterns.Sub_007EA618(id);
end;

{ 0x00603A6C }
function DScriptGetBlendToLightPattern: AnsiString; stdcall;
begin
  if Project <> nil then Result := LightPatterns.BlendToPatternID else Result := '';
end;

{ 0x00603AA4 }
function DScriptGetLightPatternsCount: Integer; stdcall;
begin
  if Project <> nil then Result := LightPatterns.Count else Result := 0;
end;

{ 0x00603ACC }
function DScriptGetLightPatternID(index: Integer): AnsiString; stdcall;
begin
  if (Project <> nil) and (index >= 0) and (index < LightPatterns.Count) then
    Result := LightPatterns.Sub_007E9E34(index).ID
  else
    Result := '';
end;

{ 0x00603B34 }
procedure DScriptSetLightPatternByIndex(index: Integer); stdcall;
begin
  if Project <> nil then LightPatterns.Sub_007E9F94(index);
end;

{ 0x00603B60 }
procedure DScriptResetBlendToLightPattern; stdcall;
begin
  if Project <> nil then LightPatterns.Sub_007EB658;
end;

{ 0x00603B84 }
procedure DScriptLensFlareDataListClear; stdcall;
begin
  if Project <> nil then LightPatterns.LensFlareDataList.Sub_007E89F0;
end;

{ 0x00603BAC }
procedure DScriptSetCurrentWaterName(const name: AnsiString); stdcall;
begin
  if Project <> nil then WaterManager.Sub_00851C34(name);
end;

{ 0x00603BD4 }
function DScriptGetCurrentWaterName: AnsiString; stdcall;
begin
  if Project <> nil then Result := WaterManager.Sub_00851C0C else Result := '';
end;

{ 0x00603C0C }
procedure DScriptSetCurrentWaterIndex(const index: Integer); stdcall;
begin
  if Project <> nil then WaterManager.Sub_00851C5C(index);
end;

{ 0x00603C34 }
function DScriptGetCurrentWaterIndex: Integer; stdcall;
begin
  if Project <> nil then Result := WaterManager.Sub_00851C50 else Result := 0;
end;

{ 0x00603C58 }
procedure DScriptWaterFieldsClear; stdcall;
begin
  if Project <> nil then WaterFields.Sub_0073B8AC;
end;

{ 0x00603C78 }
function DScriptWaterFieldGetCount: Integer; stdcall;
begin
  if Project <> nil then Result := WaterFields.Sub_0073B8DC else Result := 0;
end;

{ 0x00603C9C }
function DScriptWaterFieldGetIndexByName(const name: AnsiString): Integer; stdcall;
begin
  if Project <> nil then Result := WaterFields.Sub_0073B9A8(name) else Result := -1;
end;

{ 0x00603CCC }
function DScriptWaterFieldGetNameByIndex(const index: Integer): AnsiString; stdcall;
begin
  if (Project <> nil) and (index >= 0) and (index < WaterFields.Sub_0073B8DC) then
    Result := WaterFields.Sub_0073B9F8(index).FFieldA0
  else
    Result := '';
end;

{ 0x00603D30 }
function DScriptWaterFieldAdd(const name: AnsiString; const tx, tz, bx, bz, offsety: Single): Integer; stdcall;
var
  F: TXWaterField;
begin
  if Project = nil then
  begin
    Result := -1;
    Exit;
  end;
  F := WaterFields.Sub_0073B8E4;
  F.FFieldA0 := name;
  F.Sub_0073B57C(tx, tz, bx, bz);
  F.Sub_0073AB50(offsety);
  Result := WaterFields.Sub_0073B8DC - 1;
end;

{ 0x00603DA0 }
procedure DScriptWaterFieldDelete(const index: Integer); stdcall;
begin
  if Project <> nil then WaterFields.Sub_0073B970(index);
end;

{ 0x00603DC8 }
procedure DScriptWaterFieldSetCoord(const index: Integer; const tx, tz, bx, bz, offsety: Single); stdcall;
var
  F: TXWaterField;
begin
  if Project = nil then Exit;
  F := Field(index);
  if F = nil then Exit;
  F.Sub_0073B57C(tx, tz, bx, bz);
  F.Sub_0073AB50(offsety);
end;

{ 0x00603E30 }
procedure DScriptWaterFieldGetCoord(const index: Integer; var minx: Single; var minz: Single; var maxx: Single; var maxz: Single; var offsety: Single); stdcall;
var
  F: TXWaterField;
begin
  if Project = nil then Exit;
  F := Field(index);
  if F = nil then Exit;
  minx := F.FPosition.FCoords[0] - F.FFieldA8 * 0.5;
  minz := F.FPosition.FCoords[2] - F.FFieldA4 * 0.5;
  maxx := minx + F.FFieldA8;
  maxz := minz + F.FFieldA4;
  offsety := F.Sub_0073AB78;
end;

{ 0x00603EDC }
procedure DScriptWaterFieldSetName(const index: Integer; const name: AnsiString); stdcall;
var
  F: TXWaterField;
begin
  if Project = nil then Exit;
  F := Field(index);
  if F <> nil then F.FFieldA0 := name;
end;

{ 0x00603F30 }
procedure DScriptWaterFieldSetPosition(const index: Integer; const x, y, z: Single); stdcall;
var
  F: TXWaterField;
begin
  if Project = nil then Exit;
  F := Field(index);
  if F = nil then Exit;
  F.FPosition.Sub_00890D34(0, x);
  F.FPosition.Sub_00890D34(1, y);
  F.FPosition.Sub_00890D34(2, z);
end;

{ 0x00603FA8 }
procedure DScriptWaterFieldGetPosition(const index: Integer; var x: Single; var y: Single; var z: Single); stdcall;
var
  F: TXWaterField;
begin
  if Project = nil then Exit;
  F := Field(index);
  if F = nil then Exit;
  x := F.FPosition.FCoords[0];
  y := F.FPosition.FCoords[1];
  z := F.FPosition.FCoords[2];
end;

{ 0x0060400C }
procedure DScriptWaterFieldSetOffsetY(const index: Integer; const offsety: Single); stdcall;
var
  F: TXWaterField;
begin
  if Project = nil then Exit;
  F := Field(index);
  if F <> nil then F.Sub_0073AB50(offsety);
end;

{ 0x0060405C }
procedure DScriptWaterFieldGetOffsetY(const index: Integer; var offsety: Single); stdcall;
var
  F: TXWaterField;
begin
  if Project = nil then Exit;
  F := Field(index);
  if F <> nil then offsety := F.Sub_0073AB78;
end;


{ 0x00601140 }
function RegisterUnit(AUnit: TDSUnit): Boolean;
begin
  AUnit.Sub_0051A78C('procedure SetEnvironmentVisible(visible: boolean)', @DScriptSetEnvironmentVisible);
  AUnit.Sub_0051A78C(' function GetEnvironmentVisible(): Boolean', @DScriptGetEnvironmentVisible);
  AUnit.Sub_0051A78C('procedure SetEnvironmentActive(active: boolean)', @DScriptSetEnvironmentActive);
  AUnit.Sub_0051A78C(' function GetEnvironmentActive(): Boolean', @DScriptGetEnvironmentActive);
  AUnit.Sub_0051A78C('procedure SetAirWeather(weather: Integer)', @DScriptSetAirWeather);
  AUnit.Sub_0051A78C(' function GetAirWeather(): Integer', @DScriptGetAirWeather);
  AUnit.Sub_0051A78C('procedure SetAirWeatherTarget(weathertarget: Integer)', @DScriptSetAirWeatherTarget);
  AUnit.Sub_0051A78C(' function GetAirWeatherTarget(): Integer', @DScriptGetAirWeatherTarget);
  AUnit.Sub_0051A78C('procedure SetAirWeatherIntervalTarget(weatherintervaltarget: integer)', @DScriptSetAirWeatherIntervalTarget);
  AUnit.Sub_0051A78C(' function GetAirWeatherIntervalTarget(): integer', @DScriptGetAirWeatherIntervalTarget);
  AUnit.Sub_0051A78C('procedure SetAirWeatherRandom(weatherrandom: boolean)', @DScriptSetAirWeatherRandom);
  AUnit.Sub_0051A78C(' function GetAirWeatherRandom(): boolean', @DScriptGetAirWeatherRandom);
  AUnit.Sub_0051A78C('procedure SetAirWeatherRandomStart(weatherrandomstart: integer)', @DScriptSetAirWeatherRandomStart);
  AUnit.Sub_0051A78C(' function GetAirWeatherRandomStart : Integer', @DScriptGetAirWeatherRandomStart);
  AUnit.Sub_0051A78C('procedure SetAirWeatherRandomEnd(weatherrandomend: integer)', @DScriptSetAirWeatherRandomEnd);
  AUnit.Sub_0051A78C(' function GetAirWeatherRandomEnd : Integer', @DScriptGetAirWeatherRandomEnd);
  AUnit.Sub_0051A78C('procedure SetAirWindVector(x: Float; y: Float; z: Float)', @DScriptSetAirWindVector);
  AUnit.Sub_0051A78C('procedure GetAirWindVector(var x, y, z: Float)', @DScriptGetAirWindVector);
  AUnit.Sub_0051A78C('procedure SetAirWindVectorTarget(x: Float; y: Float; z: Float)', @DScriptSetAirWindVectorTarget);
  AUnit.Sub_0051A78C('procedure GetAirWindVectorTarget(var x, y, z: Float)', @DScriptGetAirWindVectorTarget);
  AUnit.Sub_0051A78C('procedure SetAirWindIntervalTarget(windintervaltarget: integer)', @DScriptSetAirWindIntervalTarget);
  AUnit.Sub_0051A78C(' function GetAirWindIntervalTarget(): integer', @DScriptGetAirWindIntervalTarget);
  AUnit.Sub_0051A78C('procedure SetAirWindRandom(windrandom: boolean)', @DScriptSetAirWindRandom);
  AUnit.Sub_0051A78C(' function GetAirWindRandom(): boolean', @DScriptGetAirWindRandom);
  AUnit.Sub_0051A78C('procedure SetAirActive(active: boolean)', @DScriptSetAirActive);
  AUnit.Sub_0051A78C(' function GetAirActive(): boolean', @DScriptGetAirActive);
  AUnit.Sub_0051A78C('procedure SetCloudsSpeedFactor(f : Float)', @DScriptSetCloudsSpeedFactor);
  AUnit.Sub_0051A78C(' function GetCloudsSpeedFactor(): Float', @DScriptGetCloudsSpeedFactor);
  AUnit.Sub_0051A78C('procedure SetCloudsVisible(visible: boolean)', @DScriptSetCloudsVisible);
  AUnit.Sub_0051A78C(' function GetCloudsVisible(): Boolean', @DScriptGetCloudsVisible);
  AUnit.Sub_0051A78C('procedure SetCloudsActive(active: boolean)', @DScriptSetCloudsActive);
  AUnit.Sub_0051A78C(' function GetCloudsActive(): Boolean', @DScriptGetCloudsActive);
  AUnit.Sub_0051A78C('procedure SetCloudsHorizont(horizont : Float)', @DScriptSetCloudsHorizont);
  AUnit.Sub_0051A78C(' function GetCloudsHorizont : Float', @DScriptGetCloudsHorizont);
  AUnit.Sub_0051A78C('procedure SetCloudsHeight(height : Float)', @DScriptSetCloudsHeight);
  AUnit.Sub_0051A78C(' function GetCloudsHeight : Float', @DScriptGetCloudsHeight);
  AUnit.Sub_0051A78C('procedure SetCloudsFogDensity(fogdensity : Float)', @DScriptSetCloudsFogDensity);
  AUnit.Sub_0051A78C(' function GetCloudsFogDensity : Float', @DScriptGetCloudsFogDensity);
  AUnit.Sub_0051A78C('procedure SetSkyDomeVisible(visible: boolean)', @DScriptSetSkyDomeVisible);
  AUnit.Sub_0051A78C(' function GetSkyDomeVisible(): Boolean', @DScriptGetSkyDomeVisible);
  AUnit.Sub_0051A78C('procedure SetSkyDomeActive(active: boolean)', @DScriptSetSkyDomeActive);
  AUnit.Sub_0051A78C(' function GetSkyDomeActive(): Boolean', @DScriptGetSkyDomeActive);
  AUnit.Sub_0051A78C('procedure SetParticleCubeVisbleByName(const name: String; visible: boolean)', @DScriptSetParticleCubeVisbleByName);
  AUnit.Sub_0051A78C(' function GetParticleCubeVisbleByName(const name: String): Boolean', @DScriptGetParticleCubeVisbleByName);
  AUnit.Sub_0051A78C('procedure SetParticleCubeActiveByName(const name: String; active: boolean)', @DScriptSetParticleCubeActiveByName);
  AUnit.Sub_0051A78C(' function GetParticleCubeActiveByName(const name: String): Boolean', @DScriptGetParticleCubeActiveByName);
  AUnit.Sub_0051A78C(' function GetParticleCubesCount(): Integer', @DScriptGetParticleCubesCount);
  AUnit.Sub_0051A78C(' function GetParticleCubeNameByIndex(index: Integer): String', @DScriptGetParticleCubeNameByIndex);
  AUnit.Sub_0051A78C(' function GetParticleCubeIndexByName(const name: String): Integer', @DScriptGetParticleCubeIndexByName);
  AUnit.Sub_0051A78C('procedure SetParticleCubeVisbleByIndex(index: Integer; visible: boolean)', @DScriptSetParticleCubeVisbleByIndex);
  AUnit.Sub_0051A78C(' function GetParticleCubeVisbleByIndex(index: Integer): Boolean', @DScriptGetParticleCubeVisbleByIndex);
  AUnit.Sub_0051A78C('procedure SetParticleCubeActiveByIndex(index: Integer; active: boolean)', @DScriptSetParticleCubeActiveByIndex);
  AUnit.Sub_0051A78C(' function GetParticleCubeActiveByIndex(index: Integer): Boolean', @DScriptGetParticleCubeActiveByIndex);
  AUnit.Sub_0051A78C('procedure SetLensFlareAngle(angle : Float)', @DScriptSetLensFlareAngle);
  AUnit.Sub_0051A78C(' function GetLensFlareAngle : Float', @DScriptGetLensFlareAngle);
  AUnit.Sub_0051A78C('procedure SetLensFlareZOffset(zoffset : Float)', @DScriptSetLensFlareZOffset);
  AUnit.Sub_0051A78C(' function GetLensFlareZOffset : Float', @DScriptGetLensFlareZOffset);
  AUnit.Sub_0051A78C('procedure SetLensFlareFileName(filename : String)', @DScriptSetLensFlareFileName);
  AUnit.Sub_0051A78C(' function GetLensFlareFileName : String', @DScriptGetLensFlareFileName);
  AUnit.Sub_0051A78C('procedure MakeRandomClouds', @DScriptMakeRandomClouds);
  AUnit.Sub_0051A78C('procedure SetCurrentColorTableIndex(index : Integer)', @DScriptSetCurrentColorTableIndex);
  AUnit.Sub_0051A78C(' function GetCurrentColorTableIndex : Integer', @DScriptGetCurrentColorTableIndex);
  AUnit.Sub_0051A78C(' function GetCurrentWaterOffset : Float', @DScriptGetCurrentWaterOffset);
  AUnit.Sub_0051A78C('procedure SetLightPattern(const id : String)', @DScriptSetLightPattern);
  AUnit.Sub_0051A78C('procedure SetBlendToLightPatternInterval(interval : Integer)', @DScriptSetBlendToLightPatternInterval);
  AUnit.Sub_0051A78C(' function GetBlendToLightPatternInterval : Integer', @DScriptGetBlendToLightPatternInterval);
  AUnit.Sub_0051A78C('procedure SetBlendToLightPattern(const id : String)', @DScriptSetBlendToLightPattern);
  AUnit.Sub_0051A78C(' function GetBlendToLightPattern : String', @DScriptGetBlendToLightPattern);
  AUnit.Sub_0051A78C(' function GetLightPatternsCount : Integer', @DScriptGetLightPatternsCount);
  AUnit.Sub_0051A78C(' function GetLightPatternID(index : Integer) : String', @DScriptGetLightPatternID);
  AUnit.Sub_0051A78C('procedure SetLightPatternByIndex(index : Integer)', @DScriptSetLightPatternByIndex);
  AUnit.Sub_0051A78C('procedure ResetBlendToLightPattern', @DScriptResetBlendToLightPattern);
  AUnit.Sub_0051A78C('procedure LensFlareDataListClear', @DScriptLensFlareDataListClear);
  AUnit.Sub_0051A78C('procedure SetCurrentWaterName(const name : String)', @DScriptSetCurrentWaterName);
  AUnit.Sub_0051A78C(' function GetCurrentWaterName : String', @DScriptGetCurrentWaterName);
  AUnit.Sub_0051A78C('procedure SetCurrentWaterIndex(const index : Integer)', @DScriptSetCurrentWaterIndex);
  AUnit.Sub_0051A78C(' function GetCurrentWaterIndex : Integer', @DScriptGetCurrentWaterIndex);
  AUnit.Sub_0051A78C('procedure WaterFieldsClear()', @DScriptWaterFieldsClear);
  AUnit.Sub_0051A78C(' function WaterFieldGetCount : Integer', @DScriptWaterFieldGetCount);
  AUnit.Sub_0051A78C(' function WaterFieldGetIndexByName(const name : String) : Integer', @DScriptWaterFieldGetIndexByName);
  AUnit.Sub_0051A78C(' function WaterFieldGetNameByIndex(const index : Integer) : String', @DScriptWaterFieldGetNameByIndex);
  AUnit.Sub_0051A78C(' function WaterFieldAdd(const name : String; const tx, tz, bx, bz, offsety : Float) : Integer', @DScriptWaterFieldAdd);
  AUnit.Sub_0051A78C('procedure WaterFieldDelete(const index : Integer)', @DScriptWaterFieldDelete);
  AUnit.Sub_0051A78C('procedure WaterFieldSetCoord(const index : Integer; const tx, tz, bx, bz, offsety : Float)', @DScriptWaterFieldSetCoord);
  AUnit.Sub_0051A78C('procedure WaterFieldGetCoord(const index : Integer; var minx : Float; var minz : Float; var maxx : Float; var maxz : Float; var offsety : Float)', @DScriptWaterFieldGetCoord);
  AUnit.Sub_0051A78C('procedure WaterFieldSetName(const index : Integer; const name : String)', @DScriptWaterFieldSetName);
  AUnit.Sub_0051A78C('procedure WaterFieldSetPosition(const index : Integer; const x, y, z : Float)', @DScriptWaterFieldSetPosition);
  AUnit.Sub_0051A78C('procedure WaterFieldGetPosition(const index : Integer; var x : Float; var y : Float; var z : Float)', @DScriptWaterFieldGetPosition);
  AUnit.Sub_0051A78C('procedure WaterFieldSetOffsetY(const index : Integer; const offsety : Float)', @DScriptWaterFieldSetOffsetY);
  AUnit.Sub_0051A78C('procedure WaterFieldGetOffsetY(const index : Integer; var offsety : Float)', @DScriptWaterFieldGetOffsetY);
  Result := True;
end;

function Sub_00601140(AUnit: TDSUnit): Boolean;
begin
  Result := RegisterUnit(AUnit);
end;

end.
