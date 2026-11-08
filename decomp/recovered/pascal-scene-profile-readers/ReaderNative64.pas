unit ReaderNative64;
{$C-}{$R-}{$Q-}{$B-}
interface
type TOpaqueValueMap=type Pointer;
function ReadText(Owner:TOpaqueValueMap;const Key,Default:AnsiString):AnsiString;
function ReadSingle(Owner:TOpaqueValueMap;const Key:AnsiString;Default:Single):Single;
function ReadInteger(Owner:TOpaqueValueMap;const Key:AnsiString;Default:Integer):Integer;
function ReadBoolean(Owner:TOpaqueValueMap;const Key:AnsiString;Default:Boolean):Boolean;
function FindChild(Owner:TOpaqueValueMap;const Key:AnsiString):TOpaqueValueMap;
function ClampSingle(Value,Minimum,Maximum:Single):Single;
type TFloat3=record X,Y,Z:Single;end;TFloat4=record X,Y,Z,W:Single;end;
function ReadFloat3(Owner:TOpaqueValueMap;const Key:AnsiString;const Default:TFloat3;Count:Integer):TFloat3;
function ReadVector4(Owner:TOpaqueValueMap;const Key:AnsiString;const Default:TFloat4;Count:Integer):TFloat4;
var NativeExtentDefaultPosition:TFloat3;
implementation
uses SysUtils;
function ReadText(Owner:TOpaqueValueMap;const Key,Default:AnsiString):AnsiString;begin raise Exception.Create('Retained native value-map ReadText boundary');end;
function ReadSingle(Owner:TOpaqueValueMap;const Key:AnsiString;Default:Single):Single;begin raise Exception.Create('Retained native profile service');end;
function ReadInteger(Owner:TOpaqueValueMap;const Key:AnsiString;Default:Integer):Integer;begin raise Exception.Create('Retained native profile service');end;
function ReadBoolean(Owner:TOpaqueValueMap;const Key:AnsiString;Default:Boolean):Boolean;begin raise Exception.Create('Retained native profile service');end;
function FindChild(Owner:TOpaqueValueMap;const Key:AnsiString):TOpaqueValueMap;begin raise Exception.Create('Retained native profile service');end;
function ClampSingle(Value,Minimum,Maximum:Single):Single;begin raise Exception.Create('Retained native profile service');end;
function ReadFloat3(Owner:TOpaqueValueMap;const Key:AnsiString;const Default:TFloat3;Count:Integer):TFloat3;begin raise Exception.Create('Retained native vector reader');end;
function ReadVector4(Owner:TOpaqueValueMap;const Key:AnsiString;const Default:TFloat4;Count:Integer):TFloat4;begin raise Exception.Create('Retained native vector reader');end;
end.
