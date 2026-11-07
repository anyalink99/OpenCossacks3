unit SkyParameterNative;
{$C-}{$R-}{$Q-}{$B-}
interface
uses VectorParameterNative;
type
TNativeColorView=class(TObject) Native004:array[0..19]of Byte;Value:TFloat4;end;
TNativeSkyBandView=class(TObject) StartAngle,StopAngle:Single;StartColor,StopColor:TNativeColorView;Slices,Stacks:Integer;StartAngleUV,StopAngleUV:Single;end;
TNativeStarsView=class(TObject) Native004:array[0..19]of Byte;Visible,Active,Twinkle:Boolean;Native01B:Byte;Radius:Single;MaxStarsCount,StartHour,EndHour:Integer;end;
TNativeSkyView=class(TObject) Native004:array[0..171]of Byte;Visible,Active:Boolean;Native0B2:Word;Up,Down:TNativeSkyBandView;Native0BC,Native0C0:Cardinal;Stars:TNativeStarsView;Native0C8,Native0CC:Cardinal;ScaleTransform:Pointer;Native0D4:array[0..11]of Byte;FocalLength,SceneScaleX,SceneScaleY:Single;end;
TNativeSceneContextView=class(TObject) Native004:array[0..167]of Byte;Sky:TNativeSkyView;end;
TNativeEnvironmentOwnerView=class(TObject) Native004:array[0..23]of Byte;SceneRoot:Pointer;end;
TNativeLightSourceView=class(TObject) Position,SpotDirection:TFloat4;SpotExponent,SpotCutOff,ConstAttenuation,LinearAttenuation,QuadraticAttenuation:Single;Shining:Boolean;Native039:array[0..2]of Byte;Ambient,Diffuse,Specular:TFloat4;LightStyle:Byte;end;
function GetSceneContext(Owner:Pointer):TNativeSceneContextView;
function FindChild(Owner:TOpaqueValueMap;const Key:AnsiString):TOpaqueValueMap;
function TransformVector3(Owner:Pointer):TFloat3;
function MakeFloat4Reversed(W,Z,Y,X:Single):TFloat4;
procedure ClearLightSources(Owner:Pointer);
function NodeCount(Owner:TOpaqueValueMap):Integer;
function NodeItem(Owner:TOpaqueValueMap;Index:Integer):TOpaqueValueMap;
function AddLightSource(Owner:Pointer):TNativeLightSourceView;
function NameIndex(const Names:array of AnsiString;const Value:AnsiString;DefaultIndex:Integer):Integer;
var LightStyleNames:array[0..2]of AnsiString;
implementation
uses SysUtils;
function GetSceneContext(Owner:Pointer):TNativeSceneContextView;begin raise Exception.Create('Retained native sky/light boundary');end;
function FindChild(Owner:TOpaqueValueMap;const Key:AnsiString):TOpaqueValueMap;begin raise Exception.Create('Retained native sky/light boundary');end;
function TransformVector3(Owner:Pointer):TFloat3;begin raise Exception.Create('Retained native sky/light boundary');end;
function MakeFloat4Reversed(W,Z,Y,X:Single):TFloat4;begin raise Exception.Create('Retained native sky/light boundary');end;
procedure ClearLightSources(Owner:Pointer);begin raise Exception.Create('Retained native sky/light boundary');end;
function NodeCount(Owner:TOpaqueValueMap):Integer;begin raise Exception.Create('Retained native sky/light boundary');end;
function NodeItem(Owner:TOpaqueValueMap;Index:Integer):TOpaqueValueMap;begin raise Exception.Create('Retained native sky/light boundary');end;
function AddLightSource(Owner:Pointer):TNativeLightSourceView;begin raise Exception.Create('Retained native sky/light boundary');end;
function NameIndex(const Names:array of AnsiString;const Value:AnsiString;DefaultIndex:Integer):Integer;begin raise Exception.Create('Retained native sky/light boundary');end;
end.
