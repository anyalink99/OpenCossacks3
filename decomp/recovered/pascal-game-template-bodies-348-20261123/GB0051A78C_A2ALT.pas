unit GB0051A78C_A2ALT;

{ _Unit179 (DScript unit object): TDSUnit.AddFunction (0051A78C, virtual slot 12) registers a native routine Proc
  under a Pascal-style declaration "function Name(params): Type" / "procedure Name(params)": the declaration is
  tokenized, the parameter list and the result type are parsed, and the new TDSFunction gets its parameters and is
  added to the unit. The parse runs as a one-shot "repeat ... Break; until True" block: every failed check leaves it
  with Break and falls through to the common cleanup (the same idiom as TDSManager.Compile, 00534F30, in this
  DScript library). }

interface

uses
  Types, Classes, SysUtils;

type
  TDSTokenKinds = set of 0..55;
  TDSTokenTypes = set of 0..31;
  TDSParamFlags = set of 0..31;
  TDSFunctionFlags = set of 0..31;

  { dsBase.TDSBaseObject (VMT 0x51EC38, size 0x18): ten virtual slots, slot 0 is the error report (0x51FCE0) }
  TDSBaseObject = class(TObject)
  private
    FName: string;                                      { 04 }
    FOwner: TDSBaseObject;                              { 08 }
    FC: Integer;                                        { 0C }
    FFlags: Integer;                                    { 10 }
    F14: Pointer;                                       { 14 }
  public
    procedure Error(const Msg: string; Line: Integer = 0; Column: Integer = 0); virtual;
    procedure dep_0051FBBC; virtual;
    procedure dep_0051FBD0; virtual;
    procedure dep_0051FBD4; virtual;
    procedure dep_0051FA14; virtual;
    procedure dep_0051FB6C; virtual;
    procedure dep_0051FB98; virtual;
    procedure dep_0051FB9C; virtual;
    procedure dep_0051FBA8; virtual;
    procedure dep_0051FBF0; virtual;
  end;

  { dsBase.TDSTypeBase (VMT 0x51ED7C, size 0x34; fields as accepted in round 246): new virtual slot 10 (0x520010);
    the item lookup by name (0x51FC68) and the item registration (0x5203B8) }
  TDSTypeBase = class(TDSBaseObject)
  private
    F18: TObject;
    F1C: TObject;
    F20: TObject;
    F24: TObject;
    F28: Integer;
    F2C: Boolean;
    F2D: Boolean;
    F30: Pointer;
  public
    procedure dep_00520010; virtual;
    function dep_0051FC68(const Name: string): TDSBaseObject;   { find an item by name }
    procedure dep_005203B8(Item: TDSBaseObject);                { add an item }
  end;

  { dsBase.TDSLabel (VMT 0x51EF40, size 0x38) }
  TDSLabel = class(TDSTypeBase)
  private
    F34: TObject;
  end;

  TDSUnit = class;

  { dsBase.TDSFunction (VMT 0x51EFE8, size 0x44; the TC<VMT-76 slot> name binds its class reference): AddParam is
    its new virtual slot 11 (0x520F9C), the constructor 0x520C10 }
  TC0051EF9C = class(TDSLabel)
  public
    constructor dep_00520C10(const Name: string; Flags: TDSFunctionFlags; AUnit: TDSUnit; ResultType: TDSTypeBase;
      Proc: Pointer; Kind: Byte);
    function AddParam(const Name: string; Flags: TDSParamFlags; ParamType: TDSTypeBase; Index: Integer;
      const Position: TPoint): TObject; virtual;
  end;
  TDSFunction = TC0051EF9C;

  { _Unit179.TDSVariableInfo (VMT 0x5191D0, size 0x34): a parsed parameter (filled by 0x51A1E0); the Variant
    default value is 8-aligned at 18h }
  TDSVariableInfo = class(TObject)
  private
    FName: string;                                      { 04 }
    FFlags: TDSParamFlags;                              { 08 }
    FType: TDSTypeBase;                                 { 0C }
    FIndex: Integer;                                    { 10 }
    FDefault: Variant;                                  { 18 }
    FDefaultKind: Integer;                              { 28 }
    FPosition: TPoint;                                  { 2C }
  end;

  { OSWPersistentClasses.TPersistentObject (VMT 0x89D150) / TPersistentObjectList (VMT 0x89D228, size 0x1C) }
  TPersistentObject = class(TPersistent, IInterface)
  protected
    function QueryInterface(const IID: TGUID; out Obj): HResult; stdcall;
    function _AddRef: Integer; stdcall;
    function _Release: Integer; stdcall;
  end;

  PPointerObjectList = ^TPointerObjectList;
  TPointerObjectList = array[0..MaxInt shr 3] of TObject;

  TPersistentObjectList = class(TPersistentObject)
  private
    FList: PPointerObjectList;                          { 08 }
    FCount: Integer;                                    { 0C }
    FCapacity: Integer;                                 { 10 }
    FGrowthDelta: Integer;                              { 14 }
    FOwnsItems: Boolean;                                { 18 }
  public
    function dep_0089DF30(Index: Integer): TObject;     { Get }
    procedure dep_0089E1B4;                             { CleanFree: Clean and Destroy when assigned }
    property Items[Index: Integer]: TObject read dep_0089DF30; default;
    property Count: Integer read FCount;
  end;

  { dsCommon.TDSList (VMT 0x517160; the TC<VMT-76 slot> name binds its class reference) }
  TC00517114 = class(TPersistentObjectList)
  public
    constructor dep_005172C4;
  end;
  TDSList = TC00517114;

{$A-}
  { dsCommon.TDSToken (VMT 0x517228, size 0x20; the unit is compiled with $A-) }
  TDSToken = class(TObject)
  private
    F04: Integer;
    FText: string;                                      { 08 }
    F0C: Integer;
    F10: Integer;
    FKind: Byte;                                        { 14 }
    FColumn: Integer;                                   { 15 }
    FLine: Integer;                                     { 19 }
    F1D: Byte;
    F1E: Word;
  end;

  { dsCommon.TDSPasToken (VMT 0x518788, size 0x24) }
  TDSPasToken = class(TDSToken)
  private
    FType: Byte;                                        { 20 }
  end;
{$A+}

  { dsCommon.TDSTokenizer (VMT 0x517298, size 0x24): virtual slot 2 is the constructor 0x517364 }
  TDSTokenizer = class(TObject)
  private
    FSource: string;                                    { 04 }
    FLine: Integer;                                     { 08 }
    FColumn: Integer;                                   { 0C }
    F10: Integer;
    F14: Integer;
    F18: TObject;
    F1C: TObject;
    F20: TObject;
  public
    procedure dep_00517E00; virtual;
    procedure dep_00517458; virtual;
    constructor dep_00517364; virtual;
    procedure dep_00517400(const Text: string);         { SetSource }
    procedure dep_00517C98;                             { NextToken }
    function dep_00517DB4(Kind: Byte): Boolean;         { Expect }
  end;

  { dsCommon.TDSPasTokenizer (VMT 0x5187E8, size 0x30) }
  TC0051879C = class(TDSTokenizer)
  private
    FToken: TDSToken;                                   { 24 }
    FLastToken: TDSPasToken;                            { 28 }
  public
    function dep_00519134(Kind: Byte): Boolean;         { TokenIs }
  end;
  TDSPasTokenizer = TC0051879C;

  { _Unit179.TDSUnit (VMT 0x519248, size 0x38): new virtual slots 11..18 }
  TDSUnit = class(TDSTypeBase)
  private
    F34: TObject;
  public
    procedure dep_00519380; virtual;
    function AddFunction(const Declaration: string; Proc: Pointer): TDSFunction; virtual;
    procedure dep_0051A620; virtual;
    procedure dep_0051A6E8; virtual;
    procedure dep_0051A468; virtual;
    procedure dep_0051A9CC; virtual;
    procedure dep_0051A3D4; virtual;
    procedure dep_0051A444; virtual;
    function dep_00519484(Parser: TDSPasTokenizer; Context: TObject; Flags: Integer): TDSTypeBase;   { parse a type }
    function dep_0051A1E0(Parser: TDSPasTokenizer; List: TPersistentObjectList; Context: TObject;
      EndTokens: TDSTokenKinds; EndTypes: TDSTokenTypes): Boolean;   { parse a parameter list }
  end;

implementation

procedure TDSBaseObject.Error(const Msg: string; Line: Integer; Column: Integer); begin end;
procedure TDSBaseObject.dep_0051FBBC; begin end;
procedure TDSBaseObject.dep_0051FBD0; begin end;
procedure TDSBaseObject.dep_0051FBD4; begin end;
procedure TDSBaseObject.dep_0051FA14; begin end;
procedure TDSBaseObject.dep_0051FB6C; begin end;
procedure TDSBaseObject.dep_0051FB98; begin end;
procedure TDSBaseObject.dep_0051FB9C; begin end;
procedure TDSBaseObject.dep_0051FBA8; begin end;
procedure TDSBaseObject.dep_0051FBF0; begin end;
procedure TDSTypeBase.dep_00520010; begin end;
function TDSTypeBase.dep_0051FC68(const Name: string): TDSBaseObject; begin Result := nil; end;
procedure TDSTypeBase.dep_005203B8(Item: TDSBaseObject); begin end;
constructor TC0051EF9C.dep_00520C10(const Name: string; Flags: TDSFunctionFlags; AUnit: TDSUnit;
  ResultType: TDSTypeBase; Proc: Pointer; Kind: Byte); begin end;
function TC0051EF9C.AddParam(const Name: string; Flags: TDSParamFlags; ParamType: TDSTypeBase; Index: Integer;
  const Position: TPoint): TObject; begin Result := nil; end;
function TPersistentObject.QueryInterface(const IID: TGUID; out Obj): HResult; begin Result := 0; end;
function TPersistentObject._AddRef: Integer; begin Result := -1; end;
function TPersistentObject._Release: Integer; begin Result := -1; end;
function TPersistentObjectList.dep_0089DF30(Index: Integer): TObject; begin Result := FList^[Index]; end;
procedure TPersistentObjectList.dep_0089E1B4; begin end;
constructor TC00517114.dep_005172C4; begin end;
procedure TDSTokenizer.dep_00517E00; begin end;
procedure TDSTokenizer.dep_00517458; begin end;
constructor TDSTokenizer.dep_00517364; begin end;
procedure TDSTokenizer.dep_00517400(const Text: string); begin end;
procedure TDSTokenizer.dep_00517C98; begin end;
function TDSTokenizer.dep_00517DB4(Kind: Byte): Boolean; begin Result := False; end;
function TC0051879C.dep_00519134(Kind: Byte): Boolean; begin Result := False; end;
procedure TDSUnit.dep_00519380; begin end;
procedure TDSUnit.dep_0051A620; begin end;
procedure TDSUnit.dep_0051A6E8; begin end;
procedure TDSUnit.dep_0051A468; begin end;
procedure TDSUnit.dep_0051A9CC; begin end;
procedure TDSUnit.dep_0051A3D4; begin end;
procedure TDSUnit.dep_0051A444; begin end;
function TDSUnit.dep_00519484(Parser: TDSPasTokenizer; Context: TObject; Flags: Integer): TDSTypeBase;
begin
  Result := nil;
end;
function TDSUnit.dep_0051A1E0(Parser: TDSPasTokenizer; List: TPersistentObjectList; Context: TObject;
  EndTokens: TDSTokenKinds; EndTypes: TDSTokenTypes): Boolean;
begin
  Result := False;
end;

function TDSUnit.AddFunction(const Declaration: string; Proc: Pointer): TDSFunction;
var
  Name: string;
  Parser: TDSPasTokenizer;
  Params: TDSList;
  I: Integer;
  Kind: Byte;                                           { 1 = function, 2 = procedure }
  Ok: Boolean;
  ResultType: TDSTypeBase;
  Info: TDSVariableInfo;
begin
  Result := nil;
  if Proc = nil then
    Exit;
  Params := TDSList.dep_005172C4;
  Parser := TDSPasTokenizer.dep_00517364;
  Parser.dep_00517400(Declaration);
  Parser.dep_00517C98;
  Ok := False;
  ResultType := nil;
  Kind := 0;
  repeat
    if Parser.dep_00519134(4) then
      Kind := 1
    else if Parser.dep_00519134(5) then
      Kind := 2
    else
      Break;
    if not Parser.dep_00517DB4(5) then
      Break;
    Name := Parser.FToken.FText;
    if dep_0051FC68(Name) <> nil then
      Break;
    if Parser.dep_00517DB4($E) and not Parser.dep_00517DB4($F) then
    begin
      if not dep_0051A1E0(Parser, Params, Self, [], []) then
        Break;
      if not Parser.dep_00517DB4($F) then
        Break;
    end;
    if Kind = 1 then
    begin
      if not Parser.dep_00517DB4($12) then
        Break;
      ResultType := dep_00519484(Parser, Self, 0);
      if ResultType = nil then
        Break;
    end
    else
      ResultType := nil;
    Result := TDSFunction.dep_00520C10(Name, [7, 8], Self, ResultType, Proc, Kind);
    if Result = nil then
      Break;
    Ok := True;
    for I := 0 to Params.Count - 1 do
    begin
      Info := TDSVariableInfo(Params[I]);
      Ok := Result.AddParam(Info.FName, Info.FFlags + [5], Info.FType, 0, Point(0, 0)) <> nil;
      if not Ok then
        Break;
    end;
    Break;
  until True;
  Parser.Free;
  Params.dep_0089E1B4;
  if not Ok then
    FreeAndNil(Result);
  if Result <> nil then
    dep_005203B8(Result);
end;

end.
