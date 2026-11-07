unit WaterNameNative;
{$C-}{$R-}{$Q-}{$B-}
interface
type TOpaqueValueMap=type Pointer;
function ReadText(Owner:TOpaqueValueMap;const Key,Default:AnsiString):AnsiString;
procedure ReadNamedFlags(Owner:TOpaqueValueMap;const Key:AnsiString;Names:array of AnsiString;var Flags;Size:Integer);
implementation
uses SysUtils;
function ReadText(Owner:TOpaqueValueMap;const Key,Default:AnsiString):AnsiString;begin raise Exception.Create('Retained native water-name conversion');end;
procedure ReadNamedFlags(Owner:TOpaqueValueMap;const Key:AnsiString;Names:array of AnsiString;var Flags;Size:Integer);begin raise Exception.Create('Retained native named-flag conversion');end;
end.
