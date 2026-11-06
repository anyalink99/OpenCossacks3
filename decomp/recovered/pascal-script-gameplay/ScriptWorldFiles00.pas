unit ScriptWorldFiles00;
{$C-}{$R-}{$Q-}{$B-}
interface
uses ScriptViews,NativeABI;
procedure SetEnvironmentVisible(visible:Boolean);stdcall;
function GetEnvironmentVisible():Boolean;stdcall;
procedure SetEnvironmentActive(active:Boolean);stdcall;
function GetEnvironmentActive():Boolean;stdcall;
procedure SetAirWeather(weather:Integer);stdcall;
function GetAirWeather():Integer;stdcall;
procedure SetAirWeatherTarget(weathertarget:Integer);stdcall;
function GetAirWeatherTarget():Integer;stdcall;
procedure SetAirWeatherIntervalTarget(weatherintervaltarget:Integer);stdcall;
function GetAirWeatherIntervalTarget():Integer;stdcall;
procedure SetAirWeatherRandom(weatherrandom:Boolean);stdcall;
function GetAirWeatherRandom():Boolean;stdcall;
procedure SetAirWeatherRandomStart(weatherrandomstart:Integer);stdcall;
function GetAirWeatherRandomStart():Integer;stdcall;
procedure SetAirWeatherRandomEnd(weatherrandomend:Integer);stdcall;
function GetAirWeatherRandomEnd():Integer;stdcall;
procedure SetAirWindIntervalTarget(windintervaltarget:Integer);stdcall;
function GetAirWindIntervalTarget():Integer;stdcall;
procedure SetAirWindRandom(windrandom:Boolean);stdcall;
function GetAirWindRandom():Boolean;stdcall;
procedure SetAirActive(active:Boolean);stdcall;
function GetAirActive():Boolean;stdcall;
procedure SetCloudsSpeedFactor(f:Single);stdcall;
function GetCloudsSpeedFactor():Single;stdcall;
procedure SetCloudsVisible(visible:Boolean);stdcall;
function GetCloudsVisible():Boolean;stdcall;
procedure SetCloudsActive(active:Boolean);stdcall;
function GetCloudsActive():Boolean;stdcall;
procedure SetCloudsHorizont(horizont:Single);stdcall;
function GetCloudsHorizont():Single;stdcall;
procedure SetCloudsHeight(height:Single);stdcall;
function GetCloudsHeight():Single;stdcall;
procedure SetCloudsFogDensity(fogdensity:Single);stdcall;
function GetCloudsFogDensity():Single;stdcall;
procedure SetSkyDomeVisible(visible:Boolean);stdcall;
function GetSkyDomeVisible():Boolean;stdcall;
procedure SetSkyDomeActive(active:Boolean);stdcall;
function GetSkyDomeActive():Boolean;stdcall;
procedure SetParticleCubeVisbleByName(const name:AnsiString;visible:Boolean);stdcall;
function GetParticleCubeVisbleByName(const name:AnsiString):Boolean;stdcall;
function GetParticleCubeActiveByName(const name:AnsiString):Boolean;stdcall;
function GetParticleCubesCount():Integer;stdcall;
procedure SetParticleCubeVisbleByIndex(index:Integer;visible:Boolean);stdcall;
function GetParticleCubeVisbleByIndex(index:Integer):Boolean;stdcall;
procedure SetParticleCubeActiveByIndex(index:Integer;active:Boolean);stdcall;
function GetParticleCubeActiveByIndex(index:Integer):Boolean;stdcall;
procedure SetLensFlareAngle(angle:Single);stdcall;
function GetLensFlareAngle():Single;stdcall;
procedure SetLensFlareZOffset(zoffset:Single);stdcall;
function GetLensFlareZOffset():Single;stdcall;
function GetLensFlareFileName():AnsiString;stdcall;
procedure SetCurrentColorTableIndex(index:Integer);stdcall;
function GetCurrentColorTableIndex():Integer;stdcall;
procedure MakeRandomClouds();stdcall;
procedure SetLightPattern(const id:AnsiString);stdcall;
procedure SetBlendToLightPatternInterval(interval:Integer);stdcall;
function GetBlendToLightPatternInterval():Integer;stdcall;
procedure SetBlendToLightPattern(const id:AnsiString);stdcall;
function GetBlendToLightPattern():AnsiString;stdcall;
function GetLightPatternsCount():Integer;stdcall;
procedure SetLightPatternByIndex(index:Integer);stdcall;
procedure ResetBlendToLightPattern();stdcall;
procedure LensFlareDataListClear();stdcall;
procedure SetCurrentWaterName(const name:AnsiString);stdcall;
function GetCurrentWaterName():AnsiString;stdcall;
procedure SetCurrentWaterIndex(index:Integer);stdcall;
function GetCurrentWaterIndex():Integer;stdcall;
procedure WaterFieldsClear();stdcall;
function WaterFieldGetCount():Integer;stdcall;
procedure WaterFieldDelete(index:Integer);stdcall;
function ExtractFileExt(const afile:AnsiString):AnsiString;stdcall;
function ExtractFilePath(const afile:AnsiString):AnsiString;stdcall;
function IsFileExists(const afile:AnsiString):Boolean;stdcall;
function FileAge(const filename:AnsiString):Integer;stdcall;
procedure Sleep(milisecvalue:Integer);stdcall;
procedure LogClose();stdcall;
procedure TimeLogReset();stdcall;
procedure LogClear();stdcall;
procedure LogReleaseWnd();stdcall;
function IsLogWndCreated():Boolean;stdcall;
procedure LogDisabled(dis:Boolean);stdcall;
function IsLogDisabled():Boolean;stdcall;
procedure LogGlobalDisabled(dis:Boolean);stdcall;
function IsLogGlobalDisabled():Boolean;stdcall;
function IsGameObjectByHandle(gohandle:Integer):Boolean;stdcall;
function IsGroupByHandle(grhandle:Integer):Boolean;stdcall;
function IsPlayerByHandle(plhandle:Integer):Boolean;stdcall;
function IsElementByHandle(index:Integer):Boolean;stdcall;
function SameText(const s1:AnsiString;const s2:AnsiString):Boolean;stdcall;
function SubStr(const source:AnsiString;aindex:Integer;acount:Integer):AnsiString;stdcall;
function StrLength(const str:AnsiString):Integer;stdcall;
function StrToUpperCase(const str:AnsiString):AnsiString;stdcall;
function StrToLowerCase(const str:AnsiString):AnsiString;stdcall;
function StrTrim(const str:AnsiString):AnsiString;stdcall;
function IntToStr(val:Integer):AnsiString;stdcall;
function Round(val:Single):Integer;stdcall;
function Trunc(val:Single):Integer;stdcall;
function Floor(val:Single):Integer;stdcall;
function Ceil(val:Single):Integer;stdcall;
function Lerp(a:Single;b:Single;t:Single):Single;stdcall;
function Tan(val:Single):Single;stdcall;
function ArcSin(val:Single):Single;stdcall;
function ArcCos(val:Single):Single;stdcall;
function Clamp(val:Single;min:Single;max:Single):Single;stdcall;
function ClampInt(val:Integer;min:Integer;max:Integer):Integer;stdcall;
function Pow(base:Single;exponent:Single):Single;stdcall;
function VectorLength(x1:Single;y1:Single;z1:Single):Single;stdcall;
function Random():Single;stdcall;
function GetBuildVersion():AnsiString;stdcall;
function GetMapVersion():AnsiString;stdcall;
function GetMapCoreVersion():Integer;stdcall;
function GetCirclesCountAroundCircle(insideradius:Single;outsideradius:Single):Integer;stdcall;
function DefaultSystemCodePage():Integer;stdcall;
function GetTriangleCircleCenter(x1:Single;y1:Single;x2:Single;y2:Single;x3:Single;y3:Single;var xc:Single;var yc:Single):Boolean;stdcall;
function GetTriangleCircleCenterTouchSides(x1:Single;y1:Single;x2:Single;y2:Single;x3:Single;y3:Single;var xc:Single;var yc:Single):Boolean;stdcall;
procedure DeleteFileStream(const filename:AnsiString);stdcall;
procedure RenameFileStream(const oldfilename:AnsiString;const newfilename:AnsiString);stdcall;
function GetDetectClassInstance(hnd:Integer):Boolean;stdcall;
function WindowsRegistryReadString(root:Integer;const key:AnsiString;const name:AnsiString):AnsiString;stdcall;
function CanSupportPerMonitorDpi(autoenable:Boolean):Boolean;stdcall;
function CanSupportOldDpiAwareness(autoenable:Boolean):Boolean;stdcall;
function IsWindows81OrLater():Boolean;stdcall;
function GetPrimaryMonitorDPI():Integer;stdcall;
function GetWindowMonitorDPI():Integer;stdcall;
function GetLastOSError():Integer;stdcall;
function GetOSErrorMessage(code:Integer):AnsiString;stdcall;
implementation
{ Script: procedure SetEnvironmentVisible(visible: boolean) }
procedure SetEnvironmentVisible(visible:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then PFieldA0_Boolean(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value:=visible;
end;

{ Script:  function GetEnvironmentVisible(): Boolean }
function GetEnvironmentVisible():Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then Result:=PFieldA0_Boolean(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value;
end;

{ Script: procedure SetEnvironmentActive(active: boolean) }
procedure SetEnvironmentActive(active:Boolean);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then PFieldA1_Boolean(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value:=active;
end;

{ Script:  function GetEnvironmentActive(): Boolean }
function GetEnvironmentActive():Boolean;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then Result:=PFieldA1_Boolean(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value;
end;

{ Script: procedure SetAirWeather(weather: Integer) }
procedure SetAirWeather(weather:Integer);stdcall;
begin

 if PFieldB0_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value<>nil then N0058EAD0_Void_Pointer_Word(PFieldB0_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,Word(weather));
end;

{ Script:  function GetAirWeather(): Integer }
function GetAirWeather():Integer;stdcall;
begin

 if PFieldB0_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value<>nil then Result:=PFieldC_Word(PFieldB0_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value;
end;

{ Script: procedure SetAirWeatherTarget(weathertarget: Integer) }
procedure SetAirWeatherTarget(weathertarget:Integer);stdcall;
begin

 if PFieldB0_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value<>nil then N0058EB00_Void_Pointer_Word(PFieldB0_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,Word(weathertarget));
end;

{ Script:  function GetAirWeatherTarget(): Integer }
function GetAirWeatherTarget():Integer;stdcall;
begin

 if PFieldB0_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value<>nil then Result:=PFieldE_Word(PFieldB0_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value;
end;

{ Script: procedure SetAirWeatherIntervalTarget(weatherintervaltarget: integer) }
procedure SetAirWeatherIntervalTarget(weatherintervaltarget:Integer);stdcall;
begin

 if PFieldB0_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value<>nil then N0058EB90_Void_Pointer_Word(PFieldB0_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,Word(weatherintervaltarget));
end;

{ Script:  function GetAirWeatherIntervalTarget(): integer }
function GetAirWeatherIntervalTarget():Integer;stdcall;
begin

 if PFieldB0_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value<>nil then Result:=PField10_Word(PFieldB0_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value;
end;

{ Script: procedure SetAirWeatherRandom(weatherrandom: boolean) }
procedure SetAirWeatherRandom(weatherrandom:Boolean);stdcall;
begin

 if PFieldB0_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value<>nil then N0058EBFC_Void_Pointer_Boolean(PFieldB0_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,weatherrandom);
end;

{ Script:  function GetAirWeatherRandom(): boolean }
function GetAirWeatherRandom():Boolean;stdcall;
begin

 if PFieldB0_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value<>nil then Result:=PField16_Boolean(PFieldB0_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value;
end;

{ Script: procedure SetAirWeatherRandomStart(weatherrandomstart: integer) }
procedure SetAirWeatherRandomStart(weatherrandomstart:Integer);stdcall;
begin

 if PFieldB0_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value<>nil then N0058EC00_Void_Pointer_Word(PFieldB0_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,Word(weatherrandomstart));
end;

{ Script:  function GetAirWeatherRandomStart : Integer }
function GetAirWeatherRandomStart():Integer;stdcall;
begin

 if PFieldB0_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value<>nil then Result:=PField12_Word(PFieldB0_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value;
end;

{ Script: procedure SetAirWeatherRandomEnd(weatherrandomend: integer) }
procedure SetAirWeatherRandomEnd(weatherrandomend:Integer);stdcall;
begin

 if PFieldB0_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value<>nil then N0058EC08_Void_Pointer_Word(PFieldB0_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,Word(weatherrandomend));
end;

{ Script:  function GetAirWeatherRandomEnd : Integer }
function GetAirWeatherRandomEnd():Integer;stdcall;
begin

 if PFieldB0_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value<>nil then Result:=PField14_Word(PFieldB0_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value;
end;

{ Script: procedure SetAirWindIntervalTarget(windintervaltarget: integer) }
procedure SetAirWindIntervalTarget(windintervaltarget:Integer);stdcall;
begin

 if PFieldB0_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value<>nil then N0058EC94_Void_Pointer_Word(PFieldB0_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,Word(windintervaltarget));
end;

{ Script:  function GetAirWindIntervalTarget(): integer }
function GetAirWindIntervalTarget():Integer;stdcall;
begin

 if PFieldB0_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value<>nil then Result:=PField38_Word(PFieldB0_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value;
end;

{ Script: procedure SetAirWindRandom(windrandom: boolean) }
procedure SetAirWindRandom(windrandom:Boolean);stdcall;
begin

 if PFieldB0_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value<>nil then N0058ED04_Void_Pointer_Boolean(PFieldB0_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,windrandom);
end;

{ Script:  function GetAirWindRandom(): boolean }
function GetAirWindRandom():Boolean;stdcall;
begin

 if PFieldB0_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value<>nil then Result:=PField3A_Boolean(PFieldB0_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value;
end;

{ Script: procedure SetAirActive(active: boolean) }
procedure SetAirActive(active:Boolean);stdcall;
begin

 if PFieldB0_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value<>nil then PField4_Boolean(PFieldB0_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=active;
end;

{ Script:  function GetAirActive(): boolean }
function GetAirActive():Boolean;stdcall;
begin

 if PFieldB0_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value<>nil then Result:=PField4_Boolean(PFieldB0_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value;
end;

{ Script: procedure SetCloudsSpeedFactor(f : Float) }
procedure SetCloudsSpeedFactor(f:Single);stdcall;
begin

 if PFieldB4_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value<>nil then PFieldB0_Single(PFieldB4_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=f;
end;

{ Script:  function GetCloudsSpeedFactor(): Float }
function GetCloudsSpeedFactor():Single;stdcall;
begin

 if PFieldB4_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value<>nil then Result:=PFieldB0_Single(PFieldB4_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value else Result:=0.0;
end;

{ Script: procedure SetCloudsVisible(visible: boolean) }
procedure SetCloudsVisible(visible:Boolean);stdcall;
begin

 if PFieldB4_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value<>nil then TDispatch38_Void_Boolean(PFieldB4_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value).Invoke(visible);
end;

{ Script:  function GetCloudsVisible(): Boolean }
function GetCloudsVisible():Boolean;stdcall;
begin

 if PFieldB4_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value<>nil then Result:=PField64_Boolean(PFieldB4_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value;
end;

{ Script: procedure SetCloudsActive(active: boolean) }
procedure SetCloudsActive(active:Boolean);stdcall;
begin

 if PFieldB4_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value<>nil then PFieldA0_Boolean(PFieldB4_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=active;
end;

{ Script:  function GetCloudsActive(): Boolean }
function GetCloudsActive():Boolean;stdcall;
begin

 if PFieldB4_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value<>nil then Result:=PFieldA0_Boolean(PFieldB4_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value;
end;

{ Script: procedure SetCloudsHorizont(horizont : Float) }
procedure SetCloudsHorizont(horizont:Single);stdcall;
begin

 if PFieldB4_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value<>nil then PFieldA4_Single(PFieldB4_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=horizont;
end;

{ Script:  function GetCloudsHorizont : Float }
function GetCloudsHorizont():Single;stdcall;
begin

 if PFieldB4_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value<>nil then Result:=PFieldA4_Single(PFieldB4_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value;
end;

{ Script: procedure SetCloudsHeight(height : Float) }
procedure SetCloudsHeight(height:Single);stdcall;
begin

 if PFieldB4_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value<>nil then PFieldA8_Single(PFieldB4_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=height;
end;

{ Script:  function GetCloudsHeight : Float }
function GetCloudsHeight():Single;stdcall;
begin

 if PFieldB4_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value<>nil then Result:=PFieldA8_Single(PFieldB4_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value;
end;

{ Script: procedure SetCloudsFogDensity(fogdensity : Float) }
procedure SetCloudsFogDensity(fogdensity:Single);stdcall;
begin

 if PFieldB4_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value<>nil then PFieldAC_Single(PFieldB4_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=fogdensity;
end;

{ Script:  function GetCloudsFogDensity : Float }
function GetCloudsFogDensity():Single;stdcall;
begin

 if PFieldB4_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value<>nil then Result:=PFieldAC_Single(PFieldB4_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value;
end;

{ Script: procedure SetSkyDomeVisible(visible: boolean) }
procedure SetSkyDomeVisible(visible:Boolean);stdcall;
begin

 if PFieldAC_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value<>nil then PFieldB0_Boolean(PFieldAC_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=visible;
end;

{ Script:  function GetSkyDomeVisible(): Boolean }
function GetSkyDomeVisible():Boolean;stdcall;
begin

 if PFieldAC_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value<>nil then Result:=PFieldB0_Boolean(PFieldAC_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value;
end;

{ Script: procedure SetSkyDomeActive(active: boolean) }
procedure SetSkyDomeActive(active:Boolean);stdcall;
begin

 if PFieldAC_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value<>nil then PFieldB1_Boolean(PFieldAC_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value:=active;
end;

{ Script:  function GetSkyDomeActive(): Boolean }
function GetSkyDomeActive():Boolean;stdcall;
begin

 if PFieldB4_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value<>nil then Result:=PFieldB1_Boolean(PFieldAC_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value;
end;

{ Script: procedure SetParticleCubeVisbleByName(const name: String; visible: boolean) }
procedure SetParticleCubeVisbleByName(const name:AnsiString;visible:Boolean);stdcall;
var Target0:Pointer;
begin

 if PFieldC8_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value<>nil then begin Target0:=N00596E48_Pointer_Pointer_AnsiString(PFieldC8_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,name);if Target0<>nil then begin TDispatch38_Void_Boolean(Target0).Invoke(visible); end; end;
end;

{ Script:  function GetParticleCubeVisbleByName(const name: String): Boolean }
function GetParticleCubeVisbleByName(const name:AnsiString):Boolean;stdcall;
var Target0:Pointer;
begin
 Result:=False;
 if PFieldC8_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value<>nil then begin Target0:=N00596E48_Pointer_Pointer_AnsiString(PFieldC8_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,name);if Target0<>nil then begin Result:=PField64_Boolean(Target0)^.Value; end; end;
end;

{ Script:  function GetParticleCubeActiveByName(const name: String): Boolean }
function GetParticleCubeActiveByName(const name:AnsiString):Boolean;stdcall;
var Target0:Pointer;
begin
 Result:=False;
 if PFieldC8_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value<>nil then begin Target0:=N00596E48_Pointer_Pointer_AnsiString(PFieldC8_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,name);if Target0<>nil then begin Result:=PFieldA4_Boolean(Target0)^.Value; end; end;
end;

{ Script:  function GetParticleCubesCount(): Integer }
function GetParticleCubesCount():Integer;stdcall;
begin
 Result:=0;
 if PFieldC8_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value<>nil then Result:=N00596ED4_Integer_Pointer(PFieldC8_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value);
end;

{ Script: procedure SetParticleCubeVisbleByIndex(index: Integer; visible: boolean) }
procedure SetParticleCubeVisbleByIndex(index:Integer;visible:Boolean);stdcall;
var Target0:Pointer;
begin

 if PFieldC8_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value<>nil then begin Target0:=N00596DB0_Pointer_Pointer_Integer(PFieldC8_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,index);if Target0<>nil then begin TDispatch38_Void_Boolean(Target0).Invoke(visible); end; end;
end;

{ Script:  function GetParticleCubeVisbleByIndex(index: Integer): Boolean }
function GetParticleCubeVisbleByIndex(index:Integer):Boolean;stdcall;
var Target0:Pointer;
begin
 Result:=False;
 if PFieldC8_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value<>nil then begin Target0:=N00596DB0_Pointer_Pointer_Integer(PFieldC8_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,index);if Target0<>nil then begin Result:=PField64_Boolean(Target0)^.Value; end; end;
end;

{ Script: procedure SetParticleCubeActiveByIndex(index: Integer; active: boolean) }
procedure SetParticleCubeActiveByIndex(index:Integer;active:Boolean);stdcall;
var Target0:Pointer;
begin

 if PFieldC8_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value<>nil then begin Target0:=N00596DB0_Pointer_Pointer_Integer(PFieldC8_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,index);if Target0<>nil then begin PFieldA4_Boolean(Target0)^.Value:=active; end; end;
end;

{ Script:  function GetParticleCubeActiveByIndex(index: Integer): Boolean }
function GetParticleCubeActiveByIndex(index:Integer):Boolean;stdcall;
var Target0:Pointer;
begin

 if PFieldC8_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value<>nil then begin Target0:=N00596DB0_Pointer_Pointer_Integer(PFieldC8_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,index);if Target0<>nil then begin Result:=PFieldA4_Boolean(Target0)^.Value; end; end;
end;

{ Script: procedure SetLensFlareAngle(angle : Float) }
procedure SetLensFlareAngle(angle:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then PFieldDC_Single(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value:=angle;
end;

{ Script:  function GetLensFlareAngle : Float }
function GetLensFlareAngle():Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then Result:=PFieldDC_Single(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value else Result:=0.0;
end;

{ Script: procedure SetLensFlareZOffset(zoffset : Float) }
procedure SetLensFlareZOffset(zoffset:Single);stdcall;
var Obj:Pointer;
begin
 Obj:=N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then PFieldD8_Single(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value:=zoffset;
end;

{ Script:  function GetLensFlareZOffset : Float }
function GetLensFlareZOffset():Single;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then Result:=PFieldD8_Single(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value else Result:=0.0;
end;

{ Script:  function GetLensFlareFileName : String }
function GetLensFlareFileName():AnsiString;stdcall;
var Obj:Pointer;
begin
 Obj:=N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs);
 if Obj<>nil then Result:=PFieldF4_AnsiString(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value;
end;

{ Script: procedure SetCurrentColorTableIndex(index : Integer) }
procedure SetCurrentColorTableIndex(index:Integer);stdcall;
begin

 N005883E4_Void_Pointer_Integer(PFieldA8_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value,index);
end;

{ Script:  function GetCurrentColorTableIndex : Integer }
function GetCurrentColorTableIndex():Integer;stdcall;
begin

 Result:=PField40_Integer(PFieldA8_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value)^.Value;
end;

{ Script: procedure MakeRandomClouds }
procedure MakeRandomClouds();stdcall;
begin

 N00591534_Void_Pointer(PFieldB4_Pointer(N00705E08_Pointer_Pointer(N00705944_Pointer_NoArgs))^.Value);
end;

{ Script: procedure SetLightPattern(const id : String) }
procedure SetLightPattern(const id:AnsiString);stdcall;
begin

 if PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value<>nil then N007E9F78_Void_Pointer_AnsiString(PField188_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,id);
end;

{ Script: procedure SetBlendToLightPatternInterval(interval : Integer) }
procedure SetBlendToLightPatternInterval(interval:Integer);stdcall;
begin

 if PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value<>nil then PField24_Integer(PField188_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value:=interval;
end;

{ Script:  function GetBlendToLightPatternInterval : Integer }
function GetBlendToLightPatternInterval():Integer;stdcall;
begin

 if PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value<>nil then Result:=PField24_Integer(PField188_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value else Result:=0;
end;

{ Script: procedure SetBlendToLightPattern(const id : String) }
procedure SetBlendToLightPattern(const id:AnsiString);stdcall;
begin

 if PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value<>nil then N007EA618_Void_Pointer_AnsiString(PField188_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,id);
end;

{ Script:  function GetBlendToLightPattern : String }
function GetBlendToLightPattern():AnsiString;stdcall;
begin

 if PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value<>nil then Result:=N007EB6A4_AnsiString_Pointer(PField188_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value) else Result:='';
end;

{ Script:  function GetLightPatternsCount : Integer }
function GetLightPatternsCount():Integer;stdcall;
begin

 if PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value<>nil then Result:=N00425DDC_Integer_Pointer(PField188_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value) else Result:=0;
end;

{ Script: procedure SetLightPatternByIndex(index : Integer) }
procedure SetLightPatternByIndex(index:Integer);stdcall;
begin

 if PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value<>nil then N007E9F94_Void_Pointer_Integer(PField188_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,index);
end;

{ Script: procedure ResetBlendToLightPattern }
procedure ResetBlendToLightPattern();stdcall;
begin

 if PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value<>nil then N007EB658_Void_Pointer(PField188_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value);
end;

{ Script: procedure LensFlareDataListClear }
procedure LensFlareDataListClear();stdcall;
begin

 if PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value<>nil then N007E89F0_Void_Pointer(PField13C_Pointer(PField188_Pointer(PField50_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value)^.Value);
end;

{ Script: procedure SetCurrentWaterName(const name : String) }
procedure SetCurrentWaterName(const name:AnsiString);stdcall;
begin

 if PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value<>nil then N00851C34_Void_Pointer_AnsiString(PField28_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,name);
end;

{ Script:  function GetCurrentWaterName : String }
function GetCurrentWaterName():AnsiString;stdcall;
begin

 if PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value<>nil then Result:=N00851C0C_AnsiString_Pointer(PField28_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value) else Result:='';
end;

{ Script: procedure SetCurrentWaterIndex(const index : Integer) }
procedure SetCurrentWaterIndex(index:Integer);stdcall;
begin

 if PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value<>nil then N00851C5C_Void_Pointer_Integer(PField28_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,index);
end;

{ Script:  function GetCurrentWaterIndex : Integer }
function GetCurrentWaterIndex():Integer;stdcall;
begin

 if PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value<>nil then Result:=N00851C50_Integer_Pointer(PField28_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value) else Result:=0;
end;

{ Script: procedure WaterFieldsClear() }
procedure WaterFieldsClear();stdcall;
begin

 if PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value<>nil then N0073B8AC_Void_Pointer(PField24_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value);
end;

{ Script:  function WaterFieldGetCount : Integer }
function WaterFieldGetCount():Integer;stdcall;
begin

 if PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value<>nil then Result:=N0073B8DC_Integer_Pointer(PField24_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value) else Result:=0;
end;

{ Script: procedure WaterFieldDelete(const index : Integer) }
procedure WaterFieldDelete(index:Integer);stdcall;
begin

 if PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value<>nil then N0073B970_Void_Pointer_Integer(PField24_Pointer(PField5C_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value)^.Value,index);
end;

{ Script:  function ExtractFileExt(const afile: String): String }
function ExtractFileExt(const afile:AnsiString):AnsiString;stdcall;
begin
 Result:=N0040D1F8_AnsiString_AnsiString(afile);
end;

{ Script:  function ExtractFilePath(const afile: String): String }
function ExtractFilePath(const afile:AnsiString):AnsiString;stdcall;
begin
 Result:=N0040D0A4_AnsiString_AnsiString(afile);
end;

{ Script:  function IsFileExists(const afile: String): Boolean }
function IsFileExists(const afile:AnsiString):Boolean;stdcall;
begin
 Result:=N004C3618_Boolean_AnsiString(afile);
end;

{ Script:  function FileAge(const filename: String): Integer }
function FileAge(const filename:AnsiString):Integer;stdcall;
begin
 Result:=N0040CE48_Integer_AnsiString(filename);
end;

{ Script: procedure Sleep(const milisecvalue: Integer) }
procedure Sleep(milisecvalue:Integer);stdcall;
begin
 N00891628_Void_Integer(milisecvalue);
end;

{ Script: procedure LogClose() }
procedure LogClose();stdcall;
begin
 N008CE6CC_Void_NoArgs;
end;

{ Script: procedure TimeLogReset() }
procedure TimeLogReset();stdcall;
begin
 N008CE448_Void_NoArgs;
end;

{ Script: procedure LogClear() }
procedure LogClear();stdcall;
begin
 N008CE470_Void_NoArgs;
end;

{ Script: procedure LogReleaseWnd() }
procedure LogReleaseWnd();stdcall;
begin
 N008CE778_Void_NoArgs;
end;

{ Script:  function IsLogWndCreated: Boolean }
function IsLogWndCreated():Boolean;stdcall;
begin
 Result:=(N008CE248_Integer_NoArgs<>0);
end;

{ Script: procedure LogDisabled(dis: Boolean) }
procedure LogDisabled(dis:Boolean);stdcall;
begin
 N008CE3F8_Void_Boolean(dis);
end;

{ Script:  function IsLogDisabled: Boolean }
function IsLogDisabled():Boolean;stdcall;
begin
 Result:=N008CE438_Boolean_NoArgs;
end;

{ Script: procedure LogGlobalDisabled(dis: Boolean) }
procedure LogGlobalDisabled(dis:Boolean);stdcall;
begin
 N008CE400_Void_Boolean(dis);
end;

{ Script:  function IsLogGlobalDisabled: Boolean }
function IsLogGlobalDisabled():Boolean;stdcall;
begin
 Result:=N008CE440_Boolean_NoArgs;
end;

{ Script:  function IsGameObjectByHandle(gohandle: Integer): Boolean }
function IsGameObjectByHandle(gohandle:Integer):Boolean;stdcall;
begin

 Result:=(N00706090_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,gohandle)<>nil);
end;

{ Script:  function IsGroupByHandle(grhandle: Integer): Boolean }
function IsGroupByHandle(grhandle:Integer):Boolean;stdcall;
begin

 Result:=(N007060D8_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,grhandle)<>nil);
end;

{ Script:  function IsPlayerByHandle(plhandle: Integer): Boolean }
function IsPlayerByHandle(plhandle:Integer):Boolean;stdcall;
begin

 Result:=(N00706180_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,plhandle)<>nil);
end;

{ Script:  function IsElementByHandle(index: Integer): Boolean }
function IsElementByHandle(index:Integer):Boolean;stdcall;
begin

 Result:=(N00706270_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,index)<>nil);
end;

{ Script:  function SameText(const s1: String; const s2: String): Boolean }
function SameText(const s1:AnsiString;const s2:AnsiString):Boolean;stdcall;
begin
 Result:=N0040BE30_Boolean_AnsiString_AnsiString(s1,s2);
end;

{ Script:  function SubStr(const source: String; aindex, acount: Integer): String }
function SubStr(const source:AnsiString;aindex:Integer;acount:Integer):AnsiString;stdcall;
begin
 Result:=N00405920_AnsiString_AnsiString_Integer_Integer(source,aindex,acount);
end;

{ Script:  function StrLength(const str: String): Integer }
function StrLength(const str:AnsiString):Integer;stdcall;
begin
 Result:=N004056C0_Integer_AnsiString(str);
end;

{ Script:  function StrToUpperCase(const str: String): String }
function StrToUpperCase(const str:AnsiString):AnsiString;stdcall;
begin
 Result:=N0040BCEC_AnsiString_AnsiString(str);
end;

{ Script:  function StrToLowerCase(const str: String): String }
function StrToLowerCase(const str:AnsiString):AnsiString;stdcall;
begin
 Result:=N0040BD3C_AnsiString_AnsiString(str);
end;

{ Script:  function StrTrim(const str: String): String }
function StrTrim(const str:AnsiString):AnsiString;stdcall;
begin
 Result:=N0040C138_AnsiString_AnsiString(str);
end;

{ Script:  function IntToStr(val: Integer): String }
function IntToStr(val:Integer):AnsiString;stdcall;
begin
 Result:=N0040C758_AnsiString_Integer(val);
end;

{ Script:  function Round(const val: Float): Integer }
function Round(val:Single):Integer;stdcall;
begin
 Result:=N004A6A5C_Integer_Single(val);
end;

{ Script:  function Trunc(const val: Float): Integer }
function Trunc(val:Single):Integer;stdcall;
begin
 Result:=N004A698C_Integer_Single(val);
end;

{ Script:  function Floor(const val: Float): Integer }
function Floor(val:Single):Integer;stdcall;
begin
 Result:=N004A6AA0_Integer_Single(val);
end;

{ Script:  function Ceil(const val: Float): Integer }
function Ceil(val:Single):Integer;stdcall;
begin
 Result:=N004A6A6C_Integer_Single(val);
end;

{ Script:  function Lerp(const a, b, t: Float): Float }
function Lerp(a:Single;b:Single;t:Single):Single;stdcall;
begin
 Result:=N004A2B6C_Single_Single_Single_Single(a,b,t);
end;

{ Script:  function Tan(const val: Float): Float }
function Tan(val:Single):Single;stdcall;
begin
 Result:=N004A6924_Single_Single(val);
end;

{ Script:  function ArcSin(const val: Float): Float }
function ArcSin(val:Single):Single;stdcall;
begin
 Result:=N004A6810_Single_Single(val);
end;

{ Script:  function ArcCos(const val: Float): Float }
function ArcCos(val:Single):Single;stdcall;
begin
 Result:=N004A67B8_Single_Single(val);
end;

{ Script:  function Clamp(const val, min, max: Float): Float }
function Clamp(val:Single;min:Single;max:Single):Single;stdcall;
begin
 Result:=N004A6E64_Single_Single_Single_Single(val,min,max);
end;

{ Script:  function ClampInt(const val, min, max: Integer): Integer }
function ClampInt(val:Integer;min:Integer;max:Integer):Integer;stdcall;
begin
 Result:=N004A6E54_Integer_Integer_Integer_Integer(val,min,max);
end;

{ Script:  function Pow(const base, exponent: Float): Float }
function Pow(base:Single;exponent:Single):Single;stdcall;
begin
 Result:=N004A6410_Single_Single_Single(base,exponent);
end;

{ Script:  function VectorLength(x1, y1, z1: Float): Float }
function VectorLength(x1:Single;y1:Single;z1:Single):Single;stdcall;
begin
 Result:=N004A31E0_Single_Single_Single_Single(x1,y1,z1);
end;

{ Script:  function Random: Float }
function Random():Single;stdcall;
begin
 Result:=N00403A28_Single_NoArgs;
end;

{ Script:  function GetBuildVersion: String }
function GetBuildVersion():AnsiString;stdcall;
begin

 Result:=PField19C_AnsiString(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value;
end;

{ Script:  function GetMapVersion: String }
function GetMapVersion():AnsiString;stdcall;
begin

 Result:=PField80_AnsiString(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value;
end;

{ Script:  function GetMapCoreVersion: Integer }
function GetMapCoreVersion():Integer;stdcall;
begin

 Result:=PField84_Integer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value;
end;

{ Script:  function GetCirclesCountAroundCircle(const insideradius, outsideradius: Float): Integer }
function GetCirclesCountAroundCircle(insideradius:Single;outsideradius:Single):Integer;stdcall;
begin
 Result:=N005106B4_Integer_Single_Single(insideradius,outsideradius);
end;

{ Script:  function DefaultSystemCodePage: Integer }
function DefaultSystemCodePage():Integer;stdcall;
begin
 Result:=N0053DF84_Integer_NoArgs;
end;

{ Script:  function GetTriangleCircleCenter(const x1, y1, x2, y2, x3, y3: Float; var xc, yc: Float): Boolean }
function GetTriangleCircleCenter(x1:Single;y1:Single;x2:Single;y2:Single;x3:Single;y3:Single;var xc:Single;var yc:Single):Boolean;stdcall;
begin
 Result:=N00510C60_Boolean_Single_Single_Single_Single_Single_Single_Pointer_Pointer(x1,y1,x2,y2,x3,y3,@xc,@yc);
end;

{ Script:  function GetTriangleCircleCenterTouchSides(const x1, y1, x2, y2, x3, y3: Float; var xc, yc: Float): Boolean }
function GetTriangleCircleCenterTouchSides(x1:Single;y1:Single;x2:Single;y2:Single;x3:Single;y3:Single;var xc:Single;var yc:Single):Boolean;stdcall;
begin
 Result:=N00510D6C_Boolean_Single_Single_Single_Single_Single_Single_Pointer_Pointer(x1,y1,x2,y2,x3,y3,@xc,@yc);
end;

{ Script: procedure DeleteFileStream(const filename: String) }
procedure DeleteFileStream(const filename:AnsiString);stdcall;
begin
 N0040CFE0_Void_AnsiString(filename);
end;

{ Script: procedure RenameFileStream(const oldfilename, newfilename: String) }
procedure RenameFileStream(const oldfilename:AnsiString;const newfilename:AnsiString);stdcall;
begin
 N0040CFF8_Void_AnsiString_AnsiString(oldfilename,newfilename);
end;

{ Script:  function GetDetectClassInstance(const hnd: Integer): Boolean }
function GetDetectClassInstance(hnd:Integer):Boolean;stdcall;
begin

 Result:=(N007064CC_Pointer_Pointer_Integer(N00705944_Pointer_NoArgs,hnd)<>nil);
end;

{ Script:  function WindowsRegistryReadString(root: integer; const key, name: string): string }
function WindowsRegistryReadString(root:Integer;const key:AnsiString;const name:AnsiString):AnsiString;stdcall;
begin
 Result:=N006078E8_AnsiString_Integer_AnsiString_AnsiString(root,key,name);
end;

{ Script:  function CanSupportPerMonitorDpi(autoenable: boolean): boolean }
function CanSupportPerMonitorDpi(autoenable:Boolean):Boolean;stdcall;
begin
 Result:=N00607E30_Boolean_Boolean(autoenable);
end;

{ Script:  function CanSupportOldDpiAwareness(autoenable: boolean): boolean }
function CanSupportOldDpiAwareness(autoenable:Boolean):Boolean;stdcall;
begin
 Result:=N00607E5C_Boolean_Boolean(autoenable);
end;

{ Script:  function IsWindows81OrLater: boolean }
function IsWindows81OrLater():Boolean;stdcall;
begin
 Result:=N00607E84_Boolean_NoArgs;
end;

{ Script:  function GetPrimaryMonitorDPI: integer }
function GetPrimaryMonitorDPI():Integer;stdcall;
begin
 Result:=N00607EC4_Integer_NoArgs;
end;

{ Script:  function GetWindowMonitorDPI: integer }
function GetWindowMonitorDPI():Integer;stdcall;
begin

 Result:=N00607F10_Integer_Pointer(N0057C5B4_Pointer_Pointer(PField54_Pointer(PField4C_Pointer(N00705944_Pointer_NoArgs)^.Value)^.Value));
end;

{ Script:  function GetLastOSError: integer }
function GetLastOSError():Integer;stdcall;
begin
 Result:=N0040828C_Integer_NoArgs;
end;

{ Script:  function GetOSErrorMessage(code: integer): string }
function GetOSErrorMessage(code:Integer):AnsiString;stdcall;
begin
 Result:=N00410598_AnsiString_Integer(code);
end;

end.
