unit PropertyNative;
interface
type TOpaqueValueMap=type Pointer;
function ReadText(Owner:TOpaqueValueMap;const Key,Default:AnsiString):AnsiString;
function ReadSingle(Owner:TOpaqueValueMap;const Key:AnsiString;Default:Single):Single;
function ReadInteger(Owner:TOpaqueValueMap;const Key:AnsiString;Default:Integer):Integer;
function ReadBoolean(Owner:TOpaqueValueMap;const Key:AnsiString;Default:Boolean):Boolean;
function ReadWord(Owner:TOpaqueValueMap;const Key:AnsiString;Default:Word):Word;
implementation
uses SysUtils;
function ReadText(Owner:TOpaqueValueMap;const Key,Default:AnsiString):AnsiString;begin raise Exception.Create('Retained native property reader boundary');end;
function ReadSingle(Owner:TOpaqueValueMap;const Key:AnsiString;Default:Single):Single;begin raise Exception.Create('Retained native property reader boundary');end;
function ReadInteger(Owner:TOpaqueValueMap;const Key:AnsiString;Default:Integer):Integer;begin raise Exception.Create('Retained native property reader boundary');end;
function ReadBoolean(Owner:TOpaqueValueMap;const Key:AnsiString;Default:Boolean):Boolean;begin raise Exception.Create('Retained native property reader boundary');end;
function ReadWord(Owner:TOpaqueValueMap;const Key:AnsiString;Default:Word):Word;begin raise Exception.Create('Retained native property reader boundary');end;
end.
