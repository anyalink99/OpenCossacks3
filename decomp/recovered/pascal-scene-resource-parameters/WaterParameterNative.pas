unit WaterParameterNative;
{$C-}{$R-}{$Q-}{$B-}
interface
uses VectorParameterNative;
type TFloat2=record X,Y:Single;end;
function ReadVector4(Owner:TOpaqueValueMap;const Key:AnsiString;const Default:TFloat4;Count:Integer):TFloat4;
function ReadVector2(Owner:TOpaqueValueMap;const Key:AnsiString;const Default:TFloat2):TFloat2;
function MakeFloat4Reversed(W,Z,Y,X:Single):TFloat4;
function MakeFloat2Reversed(Y,X:Single):TFloat2;
function ReadMultilineText(Owner:TOpaqueValueMap;const Key,Default:AnsiString;Expand:Boolean):AnsiString;
function FindChild(Owner:TOpaqueValueMap;const Key:AnsiString):TOpaqueValueMap;
procedure LoadCustomUniforms(Owner:Pointer;Values:TOpaqueValueMap);
procedure LoadWaterUniformNames(Owner:Pointer;Values:TOpaqueValueMap);
function NameIndex(const Names:array of AnsiString;const Value:AnsiString;DefaultIndex:Integer):Integer;
var BlendModeNames:array[0..5]of AnsiString;
implementation
uses SysUtils;
function ReadVector4(Owner:TOpaqueValueMap;const Key:AnsiString;const Default:TFloat4;Count:Integer):TFloat4;begin raise Exception.Create('Retained native water parameter boundary');end;
function ReadVector2(Owner:TOpaqueValueMap;const Key:AnsiString;const Default:TFloat2):TFloat2;begin raise Exception.Create('Retained native water parameter boundary');end;
function MakeFloat4Reversed(W,Z,Y,X:Single):TFloat4;begin raise Exception.Create('Retained native water parameter boundary');end;
function MakeFloat2Reversed(Y,X:Single):TFloat2;begin raise Exception.Create('Retained native water parameter boundary');end;
function ReadMultilineText(Owner:TOpaqueValueMap;const Key,Default:AnsiString;Expand:Boolean):AnsiString;begin raise Exception.Create('Retained native water parameter boundary');end;
function FindChild(Owner:TOpaqueValueMap;const Key:AnsiString):TOpaqueValueMap;begin raise Exception.Create('Retained native water parameter boundary');end;
procedure LoadCustomUniforms(Owner:Pointer;Values:TOpaqueValueMap);begin raise Exception.Create('Retained native water parameter boundary');end;
procedure LoadWaterUniformNames(Owner:Pointer;Values:TOpaqueValueMap);begin raise Exception.Create('Retained native water parameter boundary');end;
function NameIndex(const Names:array of AnsiString;const Value:AnsiString;DefaultIndex:Integer):Integer;begin raise Exception.Create('Retained native water parameter boundary');end;
end.
