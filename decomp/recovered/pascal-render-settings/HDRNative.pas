unit HDRNative;
{$C-}{$R-}{$Q-}{$B-}
interface
type TOpaqueValueMap=type Pointer;
TFloatColor4=record R,G,B,A:Single;end;
TFloatColor3=record R,G,B:Single;end;
PFloatColor4=^TFloatColor4;PFloatColor3=^TFloatColor3;
var DefaultToneMul:TFloatColor4=(R:1.0;G:1.0;B:1.0;A:1.0);
var DefaultSSAOColor:TFloatColor3=(R:0.0;G:0.10000000149011612;B:0.20000000298023224);

function ReadText(Owner:TOpaqueValueMap;const Key,Default:AnsiString):AnsiString;
function ReadSingle(Owner:TOpaqueValueMap;const Key:AnsiString;Default:Single):Single;
function ReadInteger(Owner:TOpaqueValueMap;const Key:AnsiString;Default:Integer):Integer;
function ReadBoolean(Owner:TOpaqueValueMap;const Key:AnsiString;Default:Boolean):Boolean;
function ReadColor4(Owner:TOpaqueValueMap;const Key:AnsiString;const Default:TFloatColor4;Count:Integer):TFloatColor4;
function ReadColor3(Owner:TOpaqueValueMap;const Key:AnsiString;const Default:TFloatColor3;Count:Integer):TFloatColor3;
function MakeColor4Reversed(A,B,G,R:Single):TFloatColor4;
procedure NativeSetGammaTextureName(Owner:Pointer;const Name:AnsiString);
implementation
uses SysUtils;
function ReadText(Owner:TOpaqueValueMap;const Key,Default:AnsiString):AnsiString;begin raise Exception.Create('Retained native HDR property boundary');end;
function ReadSingle(Owner:TOpaqueValueMap;const Key:AnsiString;Default:Single):Single;begin raise Exception.Create('Retained native HDR property boundary');end;
function ReadInteger(Owner:TOpaqueValueMap;const Key:AnsiString;Default:Integer):Integer;begin raise Exception.Create('Retained native HDR property boundary');end;
function ReadBoolean(Owner:TOpaqueValueMap;const Key:AnsiString;Default:Boolean):Boolean;begin raise Exception.Create('Retained native HDR property boundary');end;
function ReadColor4(Owner:TOpaqueValueMap;const Key:AnsiString;const Default:TFloatColor4;Count:Integer):TFloatColor4;begin raise Exception.Create('Retained native HDR property boundary');end;
function ReadColor3(Owner:TOpaqueValueMap;const Key:AnsiString;const Default:TFloatColor3;Count:Integer):TFloatColor3;begin raise Exception.Create('Retained native HDR property boundary');end;
function MakeColor4Reversed(A,B,G,R:Single):TFloatColor4;begin raise Exception.Create('Retained native HDR property boundary');end;
procedure NativeSetGammaTextureName(Owner:Pointer;const Name:AnsiString);begin raise Exception.Create('Retained native HDR property boundary');end;
end.
