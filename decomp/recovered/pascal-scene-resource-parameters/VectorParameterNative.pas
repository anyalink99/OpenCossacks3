unit VectorParameterNative;
{$C-}{$R-}{$Q-}{$B-}
interface
type TOpaqueValueMap=type Pointer;TFloat3=record X,Y,Z:Single;end;TFloat4=record X,Y,Z,W:Single;end;
function ReadText(Owner:TOpaqueValueMap;const Key,Default:AnsiString):AnsiString;
function ReadSingle(Owner:TOpaqueValueMap;const Key:AnsiString;Default:Single):Single;
function ReadInteger(Owner:TOpaqueValueMap;const Key:AnsiString;Default:Integer):Integer;
function ReadBoolean(Owner:TOpaqueValueMap;const Key:AnsiString;Default:Boolean):Boolean;
function ReadFloat3(Owner:TOpaqueValueMap;const Key:AnsiString;const Default:TFloat3;Count:Integer):TFloat3;
function ReadFloat4(Owner:TOpaqueValueMap;const Key:AnsiString;const Default:TFloat4;Count:Integer):TFloat4;
var DefaultPlacementVector:TFloat3=(X:0.0;Y:0.0;Z:0.0);
implementation
uses SysUtils;
function ReadText(Owner:TOpaqueValueMap;const Key,Default:AnsiString):AnsiString;begin raise Exception.Create('Retained vector parameter boundary');end;
function ReadSingle(Owner:TOpaqueValueMap;const Key:AnsiString;Default:Single):Single;begin raise Exception.Create('Retained vector parameter boundary');end;
function ReadInteger(Owner:TOpaqueValueMap;const Key:AnsiString;Default:Integer):Integer;begin raise Exception.Create('Retained vector parameter boundary');end;
function ReadBoolean(Owner:TOpaqueValueMap;const Key:AnsiString;Default:Boolean):Boolean;begin raise Exception.Create('Retained vector parameter boundary');end;
function ReadFloat3(Owner:TOpaqueValueMap;const Key:AnsiString;const Default:TFloat3;Count:Integer):TFloat3;begin raise Exception.Create('Retained vector parameter boundary');end;
function ReadFloat4(Owner:TOpaqueValueMap;const Key:AnsiString;const Default:TFloat4;Count:Integer):TFloat4;begin raise Exception.Create('Retained vector parameter boundary');end;
end.
