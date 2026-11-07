unit EnvironmentNative;
{$C-}{$R-}{$Q-}{$B-}
interface
uses Classes;
type TOpaqueNativeValueMap=type Pointer;
function NativeReadText(Owner:TOpaqueNativeValueMap;const Key,Default:AnsiString):AnsiString;
function NativeReadWord(Owner:TOpaqueNativeValueMap;const Key:AnsiString;Default:Word):Word;
function NativeReadByte(Owner:TOpaqueNativeValueMap;const Key:AnsiString;Default:Byte):Byte;
function NativeReadSingle(Owner:TOpaqueNativeValueMap;const Key:AnsiString;Default:Single):Single;
function NativeResourceExists(const FileName:AnsiString):Boolean;
function NativeOpenResource(const FileName:AnsiString;Mode:Word;Flags:Integer):TStream;
function NativeTextToFloat(const Text:AnsiString;Default:Extended):Extended;
implementation
uses SysUtils;
function NativeReadText(Owner:TOpaqueNativeValueMap;const Key,Default:AnsiString):AnsiString;begin raise Exception.Create('Retained native value-map boundary');end;
function NativeReadWord(Owner:TOpaqueNativeValueMap;const Key:AnsiString;Default:Word):Word;begin raise Exception.Create('Retained native value-map boundary');end;
function NativeReadByte(Owner:TOpaqueNativeValueMap;const Key:AnsiString;Default:Byte):Byte;begin raise Exception.Create('Retained native value-map boundary');end;
function NativeReadSingle(Owner:TOpaqueNativeValueMap;const Key:AnsiString;Default:Single):Single;begin raise Exception.Create('Retained native value-map boundary');end;

function NativeResourceExists(const FileName:AnsiString):Boolean;begin raise Exception.Create('Retained native resource/conversion boundary');end;
function NativeOpenResource(const FileName:AnsiString;Mode:Word;Flags:Integer):TStream;begin raise Exception.Create('Retained native resource/conversion boundary');end;
function NativeTextToFloat(const Text:AnsiString;Default:Extended):Extended;begin raise Exception.Create('Retained native resource/conversion boundary');end;
end.
