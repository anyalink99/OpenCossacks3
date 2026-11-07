unit ParameterNative;
{$C-}{$R-}{$Q-}{$B-}
interface
type TOpaqueValueMap=type Pointer;
function ReadText(Owner:TOpaqueValueMap;const Key,Default:AnsiString):AnsiString;
function ReadSingle(Owner:TOpaqueValueMap;const Key:AnsiString;Default:Single):Single;
function ReadInteger(Owner:TOpaqueValueMap;const Key:AnsiString;Default:Integer):Integer;
function ReadBoolean(Owner:TOpaqueValueMap;const Key:AnsiString;Default:Boolean):Boolean;
function FindChild(Owner:TOpaqueValueMap;const Key:AnsiString):TOpaqueValueMap;
procedure ResetTerrainStamp(Owner:Pointer);
function DecodeSeason(const Value:AnsiString):Byte;
procedure LoadLocalZones(Owner:Pointer;Values:TOpaqueValueMap);
procedure LoadCastleVariations(Owner:Pointer;Values:TOpaqueValueMap);
procedure ClearNode(Owner:TOpaqueValueMap);
procedure CopyNode(Owner,Value:TOpaqueValueMap;Recursive:Boolean);
procedure LoadQueries(Owner:Pointer;Values:TOpaqueValueMap);
implementation
uses SysUtils;
function ReadText(Owner:TOpaqueValueMap;const Key,Default:AnsiString):AnsiString;begin raise Exception.Create('Retained terrain/UI parameter boundary');end;
function ReadSingle(Owner:TOpaqueValueMap;const Key:AnsiString;Default:Single):Single;begin raise Exception.Create('Retained terrain/UI parameter boundary');end;
function ReadInteger(Owner:TOpaqueValueMap;const Key:AnsiString;Default:Integer):Integer;begin raise Exception.Create('Retained terrain/UI parameter boundary');end;
function ReadBoolean(Owner:TOpaqueValueMap;const Key:AnsiString;Default:Boolean):Boolean;begin raise Exception.Create('Retained terrain/UI parameter boundary');end;
function FindChild(Owner:TOpaqueValueMap;const Key:AnsiString):TOpaqueValueMap;begin raise Exception.Create('Retained terrain/UI parameter boundary');end;
procedure ResetTerrainStamp(Owner:Pointer);begin raise Exception.Create('Retained terrain/UI parameter boundary');end;
function DecodeSeason(const Value:AnsiString):Byte;begin raise Exception.Create('Retained terrain/UI parameter boundary');end;
procedure LoadLocalZones(Owner:Pointer;Values:TOpaqueValueMap);begin raise Exception.Create('Retained terrain/UI parameter boundary');end;
procedure LoadCastleVariations(Owner:Pointer;Values:TOpaqueValueMap);begin raise Exception.Create('Retained terrain/UI parameter boundary');end;
procedure ClearNode(Owner:TOpaqueValueMap);begin raise Exception.Create('Retained terrain/UI parameter boundary');end;
procedure CopyNode(Owner,Value:TOpaqueValueMap;Recursive:Boolean);begin raise Exception.Create('Retained terrain/UI parameter boundary');end;
procedure LoadQueries(Owner:Pointer;Values:TOpaqueValueMap);begin raise Exception.Create('Retained terrain/UI parameter boundary');end;
end.
