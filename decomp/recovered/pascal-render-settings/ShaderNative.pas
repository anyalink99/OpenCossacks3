unit ShaderNative;
{$C-}{$R-}{$Q-}{$B-}
interface
type TOpaqueValueMap=type Pointer;
TNativeDefinitionDocument=class(TObject)
 Native04:Pointer;Native08,Native0C:Cardinal;
 constructor Create;
 procedure LoadFile(const FileName:AnsiString);
 function Count:Integer;
 function Item(Index:Integer):TOpaqueValueMap;
end;
function ReadText(Owner:TOpaqueValueMap;const Key,Default:AnsiString):AnsiString;
function ReadResourceText(const FileName:AnsiString):AnsiString;
implementation
uses SysUtils;
constructor TNativeDefinitionDocument.Create;begin raise Exception.Create('Retained native definition/VFS boundary');end;
procedure TNativeDefinitionDocument.LoadFile(const FileName:AnsiString);begin raise Exception.Create('Retained native definition/VFS boundary');end;
function TNativeDefinitionDocument.Count:Integer;begin raise Exception.Create('Retained native definition/VFS boundary');end;
function TNativeDefinitionDocument.Item(Index:Integer):TOpaqueValueMap;begin raise Exception.Create('Retained native definition/VFS boundary');end;
function ReadText(Owner:TOpaqueValueMap;const Key,Default:AnsiString):AnsiString;begin raise Exception.Create('Retained native definition/VFS boundary');end;
function ReadResourceText(const FileName:AnsiString):AnsiString;begin raise Exception.Create('Retained native definition/VFS boundary');end;
end.
