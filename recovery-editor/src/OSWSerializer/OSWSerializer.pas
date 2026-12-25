unit OSWSerializer;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWVectorTypes, OSWPersistentClasses, OSWConversions, OSWVectorLists;

type
  TOSWParserRef = class;
  TOSWParserStruct = class;
  TOSWParserEx = class;
  TReferParser = class;
  TParserState = (psRead, psWrite);

  { InstanceSize 12 }
  TOSWParserRef = class(TObject)
  public
    FFileName: string; // +4
    FKey: string; // +8
    property FileName: string read FFileName write FFileName; // ?
    property Key: string read FKey write FKey; // ?
  end;

  { InstanceSize 28 }
  TOSWParserStruct = class(TObject)
  public
    FParent: TOSWParserStruct; // +4
    FParser: TOSWParserEx; // +8
    FChildren: TPersistentObjectList; // +C
    FValue: string; // +10
    FName: string; // +14
    FReference: TOSWParserRef; // +18
    function AddChild(Key: string): TOSWParserStruct; // @00A172C4
    function GetAsBoolean: Boolean; // @00A173E0
    function GetAsInteger: Integer; // @00A17428
    function GetAsSingle: Single; // @00A17434
    function GetAsWideString: WideString; // @00A17480
    class procedure SetAsWideString(const Value: WideString); // @00A1DD10
    procedure SetAsBoolean(Value: Boolean); // @00A17608
    procedure SetAsInteger(Value: Integer); // @00A17650
    procedure SetAsSingle(Value: Single); // @00A176A0
    procedure _Free; // @00A176F8
    procedure Clear; // @00A1770C
    constructor Create(AOwner: TOSWParserStruct); virtual; // @00A17758
    destructor Destroy; override; // @00A177D8
    function GetCount: Integer; // @00A17844
    procedure _AddChild(Node: TOSWParserStruct); // @00A1784C
    procedure _RemoveChild(Node: TOSWParserStruct); // @00A1786C
    function GetChild(S: string): TOSWParserStruct; // @00A1788C
    function GetChildWithInd(S: string): TOSWParserStruct; // @00A179F0
    function GetChildByIndex(Index: Integer): TOSWParserStruct; // @00A17BF0
    function GetFullKey: string; // @00A17C04
    function DoAsBoolean(var Value: Boolean; Key: string): Boolean; // @00A17C90
    function DoAsInteger(var Index: Integer; Key: string): Boolean; // @00A17CEC
    function DoAsWord(var AValue: Word; Key: string): Boolean; // @00A17D48
    function DoAsSingle(var Value: Single; Key: string): Boolean; // @00A17DA4
    function DoAsDouble(AValue: Double; const S: string): Boolean;
    function DoAsString(var S: string; Key: string): Boolean; // @00A17E00
    function DoAsByte(var AValue: Byte; Key: string): Boolean; // @00A17E5C
    function DoAsUnknown(var Output; Key: string; Convertor: TOSWDataConvertorClass): Boolean; // @00A17EB8
    function DoAsStrings(Lines: TStrings; Name: string; Prefix: Boolean): Boolean; overload; // @00A17F88
    function DoAsStrings(var Value: string; Name: string; Prefix: Boolean): Boolean; overload; // @00A181A0
    function DoAsVector(var Value: TVector; Name: string; Components: Byte): Boolean; // @00A183E4
    function DoAsColor(var Value: TVector; Name: string; Components: Byte): Boolean; // @00A18510
    function ReadAsBoolean(Name: string; Default: Boolean): Boolean; // @00A18648
    function ReadAsByte(Name: string; Default: Byte): Byte; // @00A186D8
    function ReadAsColor(Name: string; const Default: TVector; Components: Byte = 4): TVector; // @00A18768
    function ReadAsDouble(Name: string; Default: Double): Double; // @00A1888C
    function ReadAsInteger(Name: string; Default: Integer): Integer; // @00A18920
    function ReadAsSingle(Name: string; Default: Single): Single; // @00A189B0
    function ReadAsString(const Name, Default: string): string; // @00A18A40 ?
    function ReadAsWideString(Name: string; const Default: WideString): WideString; // @00A18ADC
    function ReadAsVector(Name: string; const Default: TVector; Components: Byte = 4): TVector; // @00A18B68
    function ReadAsWord(const S: string; AValue: Word): Word;
    function ReadAsLongWord(Name: string; Default: Cardinal): Cardinal; // @00A18C94
    procedure WriteAsBoolean(Name: string; Value: Boolean); // @00A18D24
    procedure WriteAsByte(Name: string; Value: Byte);
    procedure WriteAsColor(Name: string; const Value: TVector; Components: Byte = 4); // @00A18E3C
    procedure WriteAsDouble(Name: string; Value: Double); // @00A18F48
    procedure WriteAsInteger(Name: string; Value: Integer); // @00A18FD0
    procedure WriteAsSingle(Name: string; Value: Single); // @00A1905C
    procedure WriteAsString(Name, Value: string); // @00A190E4
    procedure WriteAsWideString(S: string; const S2: WideString);
    procedure WriteAsVector(Name: string; const Value: TVector; Components: Byte = 4); // @00A191FC
    procedure WriteAsWord(Name: string; Value: Word); // @00A192FC
    procedure WriteAsLongWord(Name: string; Value: Cardinal); // @00A19388
    function ReadAsAffineVector(Name: string; const Def: TAffineVector; Count: Byte = 3): TAffineVector; // @00A19414
    procedure WriteAsAffineVector(Name: string; const Value: TAffineVector; Count: Byte = 3); // @00A19520
    function ReadAsVector2f(Name: string; const Default: TVector2f): TVector2f; // @00A19600
    procedure WriteAsVector2f(Name: string; Value: TVector2f);
    function DoAsAffineVector(var V: TAffineVector; Name: string; Components: Byte): Boolean; // @00A19788
    function ReadAsStrings(Name: string; Lines: TStrings; StripPrefix: Boolean): Boolean; overload; // @00A19890
    procedure ReadAsIntegerList(Name: string; Values: TIntegerList); // @00A199C4
    function ReadAsStrings(const Name, Default: string; StripPrefix: Boolean): string; overload; // @00A19A60 ?
    procedure WriteAsStrings(Name: string; Lines: TStrings; Prefix: Boolean); overload; // @00A19ADC
    procedure WriteAsStrings(Name, Value: string; Prefix: Boolean); overload; // @00A19C20
    procedure WriteAsIntegerList(Name: string; Values: TIntegerList); // @00A19C98
    procedure Detach; // @00A19D58
    procedure WriteAsIntegerDef(Name: string; Value, Default: Integer); // @00A19D88
    procedure WriteAsWordDef(const S: string; AValue, AValue2: Word);
    procedure WriteAsLongWordDef(const S: string; AValue, AValue2: Cardinal);
    procedure WriteAsByteDef(const S: string; AValue, AValue2: Byte);
    procedure WriteAsStringDef(const Name, Value, Default: string); // @00A19E14 ?
    procedure WriteAsWideStringDef(const S: string; const S2, S3: WideString);
    procedure WriteAsSingleDef(Name: string; Value, Default: Single); // @00A19EB8
    procedure WriteAsBooleanDef(Name: string; Value, Default: Boolean); // @00A19F48
    procedure WriteAsDoubleDef(const S: string; AValue, AValue2: Double);
    procedure ReadAsEnumerate(Name: string; const Names: array of string; const Value; Size: Integer); // @00A19FD4
    procedure WriteAsEnumerate(Name: string; const Names: array of string; const AValue; Size: Integer); // @00A1A148
    procedure Assign(Source: TOSWParserStruct; ChildrenOnly: Boolean); // @00A1A240
    function SaveToBinStream(Stream: TStream): Boolean; // @00A1A2A4
    function LoadFromBinStream(Stream: TStream): Boolean; // @00A1A374
    function IndexOf(AParserStruct: TOSWParserStruct): Integer; // @00A1A440
    procedure SwapChild(AParserStruct, AParserStruct2: TOSWParserStruct);
    function IsExists(Key: string): Boolean; // @00A1A44C
    function GetIndexByValue(S: string): Integer; // @00A1A4C0
    function IsRefErrED: Boolean; // @00A1A54C
    function GetRefKey: string; // @00A1A570
    procedure SetRefKey(const Text: string); // @00A1A598
    function GetRefURL: string; // @00A1A5EC
    procedure SetRefURL(const Text: string); // @00A1A614
    function GetAbsOwner: TOSWParserStruct;
    property AsBoolean: Boolean read GetAsBoolean write SetAsBoolean;
    property AsInteger: Integer read GetAsInteger write SetAsInteger;
    property AsSingle: Single read GetAsSingle write SetAsSingle;
    property AsWideString: WideString read GetAsWideString write SetAsWideString;
    property Count: Integer read GetCount; // ?
    property Child[S: string]: TOSWParserStruct read GetChild; // ?
    property ChildWithInd[S: string]: TOSWParserStruct read GetChildWithInd; // ?
    property ChildByIndex[Index: Integer]: TOSWParserStruct read GetChildByIndex; // ?
    property FullKey: string read GetFullKey; // ?
    property IndexByValue[S: string]: Integer read GetIndexByValue; // ?
    property RefKey: string read GetRefKey write SetRefKey;
    property RefURL: string read GetRefURL write SetRefURL;
    property Children: TPersistentObjectList read FChildren write FChildren;
    property Name: string read FName write FName;
    property Parent: TOSWParserStruct read FParent write FParent;
    property Parser: TOSWParserEx read FParser write FParser;
    property Reference: TOSWParserRef read FReference write FReference; // ?
    property Value: string read FValue write FValue;
  end;

  { InstanceSize 16 }
  TOSWParserEx = class(TObject)
  public
    FNodes: TPersistentObjectList; // +4
    FCompact: Boolean; // +8
    FWriting: Boolean; // +9
    FPadding: Word; // +A
    FErrorLine: Integer; // +C
    procedure Clear; // @00A1A668
    constructor Create; virtual; // @00A1A690
    destructor Destroy; override; // @00A1A6E4
    function GetCount: Integer; // @00A1B06C
    function GetSection(Index: Integer): TOSWParserStruct; // @00A1B074
    function LoadFromFile(FileName: string): Boolean; // @00A1B09C
    function LoadFromStream(Stream: TStream): Boolean; // @00A1B14C
    function SaveToFile(FileName: string): Boolean; // @00A1B3DC
    procedure PrintStruct(Node: TOSWParserStruct; Stream: TStream; Indent: string); // @00A1B710
    function SaveToStream(Stream: TStream): Boolean; // @00A1BAAC
    procedure _RemoveSection(Node: TOSWParserStruct); // @00A1BD7C
    procedure SetParserState(Value: TParserState);
    function AddSection(Node: TOSWParserStruct; Name, FileName, Key: string): TOSWParserStruct; // @00A1BD8C
    function SaveToBinStream(Stream: TStream): Boolean; // @00A1BE5C
    function LoadFromBinStream(Stream: TStream): Boolean; // @00A1BECC
    function SaveToBinFile(const S: string): Boolean;
    function GetChildSection(S: string): TOSWParserStruct; // @00A1BF58
    property Count: Integer read GetCount; // ?
    property Section[Index: Integer]: TOSWParserStruct read GetSection; // ?
    property ChildSection[S: string]: TOSWParserStruct read GetChildSection; // ?
    property Compact: Boolean read FCompact write FCompact; // ?
    property ErrorLine: Integer read FErrorLine write FErrorLine;
    property Nodes: TPersistentObjectList read FNodes write FNodes; // ?
    property Padding: Word read FPadding write FPadding; // ?
    property Writing: Boolean read FWriting write FWriting;
  end;

  { InstanceSize 12 }
  TReferParser = class(TObject)
  public
    FParser: TOSWParserEx; // +4
    FURL: string; // +8
    destructor Destroy; override; // @00A16E4C
    constructor Create(AURL: string); // @00A16DC8
    property Parser: TOSWParserEx read FParser write FParser; // ?
  end;

function GetOrCreateReferParser(URL: string): TOSWParserEx; // @00A16E7C
procedure ClearReferParser; // @00A16F30
procedure BeginReferParser; // @00A16F3C
procedure EndReferParser; // @00A16F44
function GetRefers(Text: string; var FileName, Key: string): Boolean; // @00A17058
function GetEnumByName(const AValue: array of string; const Key: string; Default: Integer): Integer; // @00A171EC
function ISinSetFromStruct(const Names: array of string; Node: TOSWParserStruct; var Index: Integer): Boolean; // @00A1722C
function IsInteger(const Value: string): Boolean; // @00A1727C
function ReferStruct(Node: TOSWParserStruct): Boolean; // @00A1A758
function GetStruct(const Name: string; Node: TOSWParserStruct; const FileName, Key: string): TOSWParserStruct; // @00A1ABF8 ?
function ParseStruct(Node: TOSWParserStruct; Lines: TStrings; Index: Integer; var Last: Integer): Boolean; // @00A1AD3C
function ParseSection(Node: TOSWParserStruct; Lines: TStrings; Index: Integer; var Last: Integer): Boolean; // @00A1AED4

implementation

function TOSWParserStruct.AddChild(Key: string): TOSWParserStruct; {@00A172C4}
begin
end;

function TOSWParserStruct.GetAsBoolean: Boolean; {@00A173E0}
begin
end;

function TOSWParserStruct.GetAsInteger: Integer; {@00A17428}
begin
end;

function TOSWParserStruct.GetAsSingle: Single; {@00A17434}
begin
end;

function TOSWParserStruct.GetAsWideString: WideString; {@00A17480}
begin
end;

class procedure TOSWParserStruct.SetAsWideString(const Value: WideString); {@00A1DD10}
begin
end;

procedure TOSWParserStruct.SetAsBoolean(Value: Boolean); {@00A17608}
begin
end;

procedure TOSWParserStruct.SetAsInteger(Value: Integer); {@00A17650}
begin
end;

procedure TOSWParserStruct.SetAsSingle(Value: Single); {@00A176A0}
begin
end;

procedure TOSWParserStruct._Free; {@00A176F8}
begin
end;

procedure TOSWParserStruct.Clear; {@00A1770C}
begin
end;

constructor TOSWParserStruct.Create(AOwner: TOSWParserStruct); {@00A17758}
begin
end;

destructor TOSWParserStruct.Destroy; {@00A177D8}
begin
end;

function TOSWParserStruct.GetCount: Integer; {@00A17844}
begin
end;

procedure TOSWParserStruct._AddChild(Node: TOSWParserStruct); {@00A1784C}
begin
end;

procedure TOSWParserStruct._RemoveChild(Node: TOSWParserStruct); {@00A1786C}
begin
end;

function TOSWParserStruct.GetChild(S: string): TOSWParserStruct; {@00A1788C}
begin
end;

function TOSWParserStruct.GetChildWithInd(S: string): TOSWParserStruct; {@00A179F0}
begin
end;

function TOSWParserStruct.GetChildByIndex(Index: Integer): TOSWParserStruct; {@00A17BF0}
begin
end;

function TOSWParserStruct.GetFullKey: string; {@00A17C04}
begin
end;

function TOSWParserStruct.DoAsBoolean(var Value: Boolean; Key: string): Boolean; {@00A17C90}
begin
end;

function TOSWParserStruct.DoAsInteger(var Index: Integer; Key: string): Boolean; {@00A17CEC}
begin
end;

function TOSWParserStruct.DoAsWord(var AValue: Word; Key: string): Boolean; {@00A17D48}
begin
end;

function TOSWParserStruct.DoAsSingle(var Value: Single; Key: string): Boolean; {@00A17DA4}
begin
end;

function TOSWParserStruct.DoAsDouble(AValue: Double; const S: string): Boolean;
begin
end;

function TOSWParserStruct.DoAsString(var S: string; Key: string): Boolean; {@00A17E00}
begin
end;

function TOSWParserStruct.DoAsByte(var AValue: Byte; Key: string): Boolean; {@00A17E5C}
begin
end;

function TOSWParserStruct.DoAsUnknown(var Output; Key: string; Convertor: TOSWDataConvertorClass): Boolean; {@00A17EB8}
begin
end;

function TOSWParserStruct.DoAsStrings(Lines: TStrings; Name: string; Prefix: Boolean): Boolean; {@00A17F88}
begin
end;

function TOSWParserStruct.DoAsStrings(var Value: string; Name: string; Prefix: Boolean): Boolean; {@00A181A0}
begin
end;

function TOSWParserStruct.DoAsVector(var Value: TVector; Name: string; Components: Byte): Boolean; {@00A183E4}
begin
end;

function TOSWParserStruct.DoAsColor(var Value: TVector; Name: string; Components: Byte): Boolean; {@00A18510}
begin
end;

function TOSWParserStruct.ReadAsBoolean(Name: string; Default: Boolean): Boolean; {@00A18648}
begin
end;

function TOSWParserStruct.ReadAsByte(Name: string; Default: Byte): Byte; {@00A186D8}
begin
end;

function TOSWParserStruct.ReadAsColor(Name: string; const Default: TVector; Components: Byte): TVector; {@00A18768}
begin
end;

function TOSWParserStruct.ReadAsDouble(Name: string; Default: Double): Double; {@00A1888C}
begin
end;

function TOSWParserStruct.ReadAsInteger(Name: string; Default: Integer): Integer; {@00A18920}
begin
end;

function TOSWParserStruct.ReadAsSingle(Name: string; Default: Single): Single; {@00A189B0}
begin
end;

function TOSWParserStruct.ReadAsString(const Name, Default: string): string; {@00A18A40}
begin
end;

function TOSWParserStruct.ReadAsWideString(Name: string; const Default: WideString): WideString; {@00A18ADC}
begin
end;

function TOSWParserStruct.ReadAsVector(Name: string; const Default: TVector; Components: Byte): TVector; {@00A18B68}
begin
end;

function TOSWParserStruct.ReadAsWord(const S: string; AValue: Word): Word;
begin
end;

function TOSWParserStruct.ReadAsLongWord(Name: string; Default: Cardinal): Cardinal; {@00A18C94}
begin
end;

procedure TOSWParserStruct.WriteAsBoolean(Name: string; Value: Boolean); {@00A18D24}
begin
end;

procedure TOSWParserStruct.WriteAsByte(Name: string; Value: Byte);
var
  Node: TOSWParserStruct;
begin
  Node := Self;
  if Name <> #0 then
    Node := Node.AddChild(Name);
  if Node <> nil then
    TOSWDC_Byte.ToString(Value, Node.FValue);
end;

procedure TOSWParserStruct.WriteAsColor(Name: string; const Value: TVector; Components: Byte); {@00A18E3C}
begin
end;

procedure TOSWParserStruct.WriteAsDouble(Name: string; Value: Double); {@00A18F48}
begin
end;

procedure TOSWParserStruct.WriteAsInteger(Name: string; Value: Integer); {@00A18FD0}
begin
end;

procedure TOSWParserStruct.WriteAsSingle(Name: string; Value: Single); {@00A1905C}
begin
end;

procedure TOSWParserStruct.WriteAsString(Name, Value: string); {@00A190E4}
begin
end;

procedure TOSWParserStruct.WriteAsWideString(S: string; const S2: WideString);
begin
end;

procedure TOSWParserStruct.WriteAsVector(Name: string; const Value: TVector; Components: Byte); {@00A191FC}
begin
end;

procedure TOSWParserStruct.WriteAsWord(Name: string; Value: Word); {@00A192FC}
begin
end;

procedure TOSWParserStruct.WriteAsLongWord(Name: string; Value: Cardinal); {@00A19388}
begin
end;

function TOSWParserStruct.ReadAsAffineVector(Name: string; const Def: TAffineVector; Count: Byte): TAffineVector; {@00A19414}
begin
end;

procedure TOSWParserStruct.WriteAsAffineVector(Name: string; const Value: TAffineVector; Count: Byte); {@00A19520}
begin
end;

function TOSWParserStruct.ReadAsVector2f(Name: string; const Default: TVector2f): TVector2f; {@00A19600}
begin
end;

procedure TOSWParserStruct.WriteAsVector2f(Name: string; Value: TVector2f);
var
  Node: TOSWParserStruct;
begin
  Node := Self;
  if Name <> #0 then
    Node := Node.AddChild(Name);
  if Node <> nil then
  begin
    Node.WriteAsSingle('X', Value[0]);
    Node.WriteAsSingle('Y', Value[1]);
  end;
end;

function TOSWParserStruct.DoAsAffineVector(var V: TAffineVector; Name: string; Components: Byte): Boolean; {@00A19788}
begin
end;

function TOSWParserStruct.ReadAsStrings(Name: string; Lines: TStrings; StripPrefix: Boolean): Boolean; {@00A19890}
begin
end;

procedure TOSWParserStruct.ReadAsIntegerList(Name: string; Values: TIntegerList); {@00A199C4}
begin
end;

function TOSWParserStruct.ReadAsStrings(const Name, Default: string; StripPrefix: Boolean): string; {@00A19A60}
begin
end;

procedure TOSWParserStruct.WriteAsStrings(Name: string; Lines: TStrings; Prefix: Boolean); {@00A19ADC}
begin
end;

procedure TOSWParserStruct.WriteAsStrings(Name, Value: string; Prefix: Boolean); {@00A19C20}
begin
end;

procedure TOSWParserStruct.WriteAsIntegerList(Name: string; Values: TIntegerList); {@00A19C98}
begin
end;

procedure TOSWParserStruct.Detach; {@00A19D58}
begin
end;

procedure TOSWParserStruct.WriteAsIntegerDef(Name: string; Value, Default: Integer); {@00A19D88}
begin
end;

procedure TOSWParserStruct.WriteAsWordDef(const S: string; AValue, AValue2: Word);
begin
end;

procedure TOSWParserStruct.WriteAsLongWordDef(const S: string; AValue, AValue2: Cardinal);
begin
end;

procedure TOSWParserStruct.WriteAsByteDef(const S: string; AValue, AValue2: Byte);
begin
end;

procedure TOSWParserStruct.WriteAsStringDef(const Name, Value, Default: string); {@00A19E14}
begin
end;

procedure TOSWParserStruct.WriteAsWideStringDef(const S: string; const S2, S3: WideString);
begin
end;

procedure TOSWParserStruct.WriteAsSingleDef(Name: string; Value, Default: Single); {@00A19EB8}
begin
end;

procedure TOSWParserStruct.WriteAsBooleanDef(Name: string; Value, Default: Boolean); {@00A19F48}
begin
end;

procedure TOSWParserStruct.WriteAsDoubleDef(const S: string; AValue, AValue2: Double);
begin
end;

procedure TOSWParserStruct.ReadAsEnumerate(Name: string; const Names: array of string; const Value; Size: Integer); {@00A19FD4}
begin
end;

procedure TOSWParserStruct.WriteAsEnumerate(Name: string; const Names: array of string; const AValue; Size: Integer); {@00A1A148}
begin
end;

procedure TOSWParserStruct.Assign(Source: TOSWParserStruct; ChildrenOnly: Boolean); {@00A1A240}
begin
end;

function TOSWParserStruct.SaveToBinStream(Stream: TStream): Boolean; {@00A1A2A4}
begin
end;

function TOSWParserStruct.LoadFromBinStream(Stream: TStream): Boolean; {@00A1A374}
begin
end;

function TOSWParserStruct.IndexOf(AParserStruct: TOSWParserStruct): Integer; {@00A1A440}
begin
end;

procedure TOSWParserStruct.SwapChild(AParserStruct, AParserStruct2: TOSWParserStruct);
begin
end;

function TOSWParserStruct.IsExists(Key: string): Boolean; {@00A1A44C}
begin
end;

function TOSWParserStruct.GetIndexByValue(S: string): Integer; {@00A1A4C0}
begin
end;

function TOSWParserStruct.IsRefErrED: Boolean; {@00A1A54C}
begin
end;

function TOSWParserStruct.GetRefKey: string; {@00A1A570}
begin
end;

procedure TOSWParserStruct.SetRefKey(const Text: string); {@00A1A598}
begin
end;

function TOSWParserStruct.GetRefURL: string; {@00A1A5EC}
begin
end;

procedure TOSWParserStruct.SetRefURL(const Text: string); {@00A1A614}
begin
end;

function TOSWParserStruct.GetAbsOwner: TOSWParserStruct;
begin
end;

procedure TOSWParserEx.Clear; {@00A1A668}
begin
end;

constructor TOSWParserEx.Create; {@00A1A690}
begin
end;

destructor TOSWParserEx.Destroy; {@00A1A6E4}
begin
end;

function TOSWParserEx.GetCount: Integer; {@00A1B06C}
begin
end;

function TOSWParserEx.GetSection(Index: Integer): TOSWParserStruct; {@00A1B074}
begin
end;

function TOSWParserEx.LoadFromFile(FileName: string): Boolean; {@00A1B09C}
begin
end;

function TOSWParserEx.LoadFromStream(Stream: TStream): Boolean; {@00A1B14C}
begin
end;

function TOSWParserEx.SaveToFile(FileName: string): Boolean; {@00A1B3DC}
begin
end;

procedure TOSWParserEx.PrintStruct(Node: TOSWParserStruct; Stream: TStream; Indent: string); {@00A1B710}
begin
end;

function TOSWParserEx.SaveToStream(Stream: TStream): Boolean; {@00A1BAAC}
begin
end;

procedure TOSWParserEx._RemoveSection(Node: TOSWParserStruct); {@00A1BD7C}
begin
end;

procedure TOSWParserEx.SetParserState(Value: TParserState);
begin
end;

function TOSWParserEx.AddSection(Node: TOSWParserStruct; Name, FileName, Key: string): TOSWParserStruct; {@00A1BD8C}
begin
end;

function TOSWParserEx.SaveToBinStream(Stream: TStream): Boolean; {@00A1BE5C}
begin
end;

function TOSWParserEx.LoadFromBinStream(Stream: TStream): Boolean; {@00A1BECC}
begin
end;

function TOSWParserEx.SaveToBinFile(const S: string): Boolean;
begin
end;

function TOSWParserEx.GetChildSection(S: string): TOSWParserStruct; {@00A1BF58}
begin
end;

destructor TReferParser.Destroy; {@00A16E4C}
begin
end;

constructor TReferParser.Create(AURL: string); {@00A16DC8}
begin
end;

function GetOrCreateReferParser(URL: string): TOSWParserEx; {@00A16E7C}
begin
end;

procedure ClearReferParser; {@00A16F30}
begin
end;

procedure BeginReferParser; {@00A16F3C}
begin
end;

procedure EndReferParser; {@00A16F44}
begin
end;

function GetRefers(Text: string; var FileName, Key: string): Boolean; {@00A17058}
begin
end;

function GetEnumByName(const AValue: array of string; const Key: string; Default: Integer): Integer; {@00A171EC}
begin
end;

function ISinSetFromStruct(const Names: array of string; Node: TOSWParserStruct; var Index: Integer): Boolean; {@00A1722C}
begin
end;

function IsInteger(const Value: string): Boolean; {@00A1727C}
begin
end;

function ReferStruct(Node: TOSWParserStruct): Boolean; {@00A1A758}
begin
end;

function GetStruct(const Name: string; Node: TOSWParserStruct; const FileName, Key: string): TOSWParserStruct; {@00A1ABF8}
begin
end;

function ParseStruct(Node: TOSWParserStruct; Lines: TStrings; Index: Integer; var Last: Integer): Boolean; {@00A1AD3C}
begin
end;

function ParseSection(Node: TOSWParserStruct; Lines: TStrings; Index: Integer; var Last: Integer): Boolean; {@00A1AED4}
begin
end;

end.
