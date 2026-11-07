unit ProfileNative;
{$C-}{$R-}{$Q-}{$B-}
interface
uses Classes;
type TOpaqueValueMap=type Pointer;
TNativePersistentView=class(TPersistent)
 public
 Tag:Integer;
 procedure V0C;virtual;abstract;
 procedure V10;virtual;abstract;
 procedure V14;virtual;abstract;
 procedure V18;virtual;abstract;
 procedure V1C;virtual;abstract;
 procedure V20;virtual;abstract;
 procedure V24;virtual;abstract;
 procedure V28;virtual;abstract;
 procedure V2C;virtual;abstract;
 procedure V30;virtual;abstract;
 procedure V34;virtual;abstract;
 procedure V38;virtual;abstract;
 procedure V3C;virtual;abstract;
 procedure V40;virtual;abstract;
 procedure V44;virtual;abstract;
 procedure V48;virtual;abstract;
end;
TNativeRiverColourList=class(TNativePersistentView)
 public
 Data:Pointer;Count,Capacity,Growth:Integer;OwnsObjects:Boolean;
 procedure Clear;virtual;abstract;
end;
TNativeProfileDocument=class(TObject)
 Native04:Pointer;Native08,Native0C:Cardinal;
 constructor Create;
 function LoadStream(Stream:TStream):Boolean;
 function Count:Integer;
 function Item(Index:Integer):TOpaqueValueMap;
end;
function ReadText(Owner:TOpaqueValueMap;const Key,Default:AnsiString):AnsiString;
function ReadSingle(Owner:TOpaqueValueMap;const Key:AnsiString;Default:Single):Single;
function ReadInteger(Owner:TOpaqueValueMap;const Key:AnsiString;Default:Integer):Integer;
function ReadBoolean(Owner:TOpaqueValueMap;const Key:AnsiString;Default:Boolean):Boolean;
function GetStateMachineFileName(Owner:Pointer):AnsiString;
procedure SetStateMachineFileName(Owner:Pointer;const Value:AnsiString);
function FindChild(Owner:TOpaqueValueMap;const Key:AnsiString):TOpaqueValueMap;
procedure LoadRiverColours(Owner:TNativeRiverColourList;Values:TOpaqueValueMap);
implementation
uses SysUtils;
constructor TNativeProfileDocument.Create;begin raise Exception.Create('Retained native profile boundary');end;
function TNativeProfileDocument.LoadStream(Stream:TStream):Boolean;begin raise Exception.Create('Retained native profile boundary');end;
function TNativeProfileDocument.Count:Integer;begin raise Exception.Create('Retained native profile boundary');end;
function TNativeProfileDocument.Item(Index:Integer):TOpaqueValueMap;begin raise Exception.Create('Retained native profile boundary');end;
function ReadText(Owner:TOpaqueValueMap;const Key,Default:AnsiString):AnsiString;begin raise Exception.Create('Retained native profile boundary');end;
function ReadSingle(Owner:TOpaqueValueMap;const Key:AnsiString;Default:Single):Single;begin raise Exception.Create('Retained native profile boundary');end;
function ReadInteger(Owner:TOpaqueValueMap;const Key:AnsiString;Default:Integer):Integer;begin raise Exception.Create('Retained native profile boundary');end;
function ReadBoolean(Owner:TOpaqueValueMap;const Key:AnsiString;Default:Boolean):Boolean;begin raise Exception.Create('Retained native profile boundary');end;
function GetStateMachineFileName(Owner:Pointer):AnsiString;begin raise Exception.Create('Retained native profile boundary');end;
procedure SetStateMachineFileName(Owner:Pointer;const Value:AnsiString);begin raise Exception.Create('Retained native profile boundary');end;
function FindChild(Owner:TOpaqueValueMap;const Key:AnsiString):TOpaqueValueMap;begin raise Exception.Create('Retained native river-list boundary');end;
procedure LoadRiverColours(Owner:TNativeRiverColourList;Values:TOpaqueValueMap);begin raise Exception.Create('Retained native river-list boundary');end;
end.
