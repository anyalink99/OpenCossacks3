unit GB00534F30_CODEB;

{ _Unit377 (DScript compiler front end): TDSManager.Compile (00534F30, virtual slot 19) parses the optional routine
  header "function Name(params): Type" / "procedure Name(params)", creates the program object and compiles the
  script text into it. Syntax errors are reported through Error and the message formatter 0x534ED0; the compiler
  and the tokenizer are released in the finally block. }

interface

uses
  Classes, SyncObjs, SysUtils;

type
  TDSTokenKinds = set of 0..55;
  TDSTokenTypes = set of 0..31;
  TDSParamFlags = set of 0..31;
  TDSFunctionFlags = set of 0..31;

  TDSPosition = record
    Line, Column: Integer;
  end;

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

  { dsBase.TDSTypeBase (VMT 0x51ED7C, size 0x34; fields as accepted in round 246): new virtual slot 10 (0x520010) }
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
  end;

  { dsBase.TDSLabel (VMT 0x51EF40, size 0x38) }
  TDSLabel = class(TDSTypeBase)
  private
    F34: TObject;
  end;

  { dsBase.TDSFunction (VMT 0x51EFE8, size 0x44): AddParam is its new virtual slot 11 (0x520F9C) }
  TDSFunction = class(TDSLabel)
  public
    function AddParam(const Name: string; Flags: TDSParamFlags; ParamType: TDSTypeBase; Index: Integer;
      const Position: TDSPosition): TObject; virtual;
  end;

  { dsBase.TDSTypeCompileBase (VMT 0x51F094, size 0x60) }
  TDSTypeCompileBase = class(TDSFunction)
  end;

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
    FPosition: TDSPosition;                             { 2C }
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

  TDSManager = class;

  { _Unit186.TDSProgram (VMT 0x51CAFC, size 0x80) }
  TC0051CAB0 = class(TDSTypeCompileBase)
  public
    constructor dep_0051D350(const Name: string; Flags: TDSFunctionFlags; AUnit: TDSManager;
      ResultType: TDSTypeBase; Kind: Byte; Proc: Pointer);
  end;
  TDSProgram = TC0051CAB0;

  { _Unit376.TDSCompiler (VMT 0x52F1CC, size 0x2C): the code generator }
  TC0052F180 = class(TDSBaseObject)
  public
    constructor dep_0052F4D4(AOwner: TObject; Options: TDSFunctionFlags; Manager: TDSManager);
    function dep_0052F550: TDSFunction;                 { routine being compiled }
    procedure dep_00530098;                             { reset after an error }
    function dep_005300B8(Prog: TDSProgram; const Source: string): Boolean;
    function dep_005301BC: Boolean;                     { finish }
  end;
  TDSCompiler = TC0052F180;

  { _Unit179.TDSUnit (VMT 0x519248, size 0x38): new virtual slots 11..18 }
  TDSUnit = class(TDSTypeBase)
  private
    F34: TObject;
  public
    procedure dep_00519380; virtual;
    procedure dep_0051A78C; virtual;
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

  { _Unit377.TDSManager (VMT 0x534D78, size 0x4C): fields from the constructor 0x534DD4; Compile is the new
    virtual slot 19 }
  TDSManager = class(TDSUnit)
  private
    FCompiler: TDSCompiler;                             { 38 }
    FParser: TDSPasTokenizer;                           { 3C }
    FLock: TCriticalSection;                            { 40 }
    FLines: TStringList;                                { 44 }
    FErrors: Boolean;                                   { 48 }
  public
    procedure Error(const Msg: string; Line: Integer = 0; Column: Integer = 0); override;
    procedure dep_00534ED0(const Fmt: string; const Args: array of const);   { report a formatted error }
    function Compile(const Source: string; Options: TDSFunctionFlags; const Header: string): TDSProgram; virtual;
    function dep_00535B90: Boolean;                     { compile one statement }
  end;

implementation

const
  SUnknownToken = 'Syntax error: Line: %d, Column: %d: Unknown Token';
  SCantCreate = 'Internal error: Line: %d, Column: %d: Can''t create program';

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
function TDSFunction.AddParam(const Name: string; Flags: TDSParamFlags; ParamType: TDSTypeBase; Index: Integer;
  const Position: TDSPosition): TObject; begin Result := nil; end;
function TPersistentObject.QueryInterface(const IID: TGUID; out Obj): HResult; begin Result := 0; end;
function TPersistentObject._AddRef: Integer; begin Result := -1; end;
function TPersistentObject._Release: Integer; begin Result := -1; end;
function TPersistentObjectList.dep_0089DF30(Index: Integer): TObject; begin Result := FList^[Index]; end;
constructor TC00517114.dep_005172C4; begin end;
procedure TDSTokenizer.dep_00517E00; begin end;
procedure TDSTokenizer.dep_00517458; begin end;
constructor TDSTokenizer.dep_00517364; begin end;
procedure TDSTokenizer.dep_00517400(const Text: string); begin end;
procedure TDSTokenizer.dep_00517C98; begin end;
function TDSTokenizer.dep_00517DB4(Kind: Byte): Boolean; begin Result := False; end;
function TC0051879C.dep_00519134(Kind: Byte): Boolean; begin Result := False; end;
constructor TC0051CAB0.dep_0051D350(const Name: string; Flags: TDSFunctionFlags; AUnit: TDSManager;
  ResultType: TDSTypeBase; Kind: Byte; Proc: Pointer); begin end;
constructor TC0052F180.dep_0052F4D4(AOwner: TObject; Options: TDSFunctionFlags; Manager: TDSManager); begin end;
function TC0052F180.dep_0052F550: TDSFunction; begin Result := nil; end;
procedure TC0052F180.dep_00530098; begin end;
function TC0052F180.dep_005300B8(Prog: TDSProgram; const Source: string): Boolean; begin Result := False; end;
function TC0052F180.dep_005301BC: Boolean; begin Result := False; end;
procedure TDSUnit.dep_00519380; begin end;
procedure TDSUnit.dep_0051A78C; begin end;
procedure TDSUnit.dep_0051A620; begin end;
procedure TDSUnit.dep_0051A6E8; begin end;
procedure TDSUnit.dep_0051A468; begin end;
procedure TDSUnit.dep_0051A9CC; begin end;
procedure TDSUnit.dep_0051A3D4; begin end;
procedure TDSUnit.dep_0051A444; begin end;
function TDSUnit.dep_00519484(Parser: TDSPasTokenizer; Context: TObject; Flags: Integer): TDSTypeBase;
begin Result := nil; end;
function TDSUnit.dep_0051A1E0(Parser: TDSPasTokenizer; List: TPersistentObjectList; Context: TObject;
  EndTokens: TDSTokenKinds; EndTypes: TDSTokenTypes): Boolean; begin Result := False; end;
procedure TDSManager.Error(const Msg: string; Line: Integer; Column: Integer); begin end;
procedure TDSManager.dep_00534ED0(const Fmt: string; const Args: array of const); begin end;
function TDSManager.dep_00535B90: Boolean; begin Result := False; end;

{ The compile stage runs once inside "repeat ... until True" (owner decision 2026-12-02 A4, admitted for this
  routine only): every failure leaves the stage with Break, which unlinks the try..except frame and continues with
  the finally block; the stage itself also ends with Break. }
function TDSManager.Compile(const Source: string; Options: TDSFunctionFlags; const Header: string): TDSProgram;
var
  Name: string;
  Params: TDSList;
  I: Integer;
  Kind: Byte;
  ResultType: TDSTypeBase;
  Info: TDSVariableInfo;
begin
  FLock.Acquire;
  if FCompiler <> nil then
    FreeAndNil(FCompiler);
  if FParser <> nil then
    FreeAndNil(FParser);
  FParser := nil;
  FCompiler := nil;
  FLines.Clear;
  FErrors := False;
  try
    Result := nil;
    FParser := TDSPasTokenizer.dep_00517364;
    FCompiler := TDSCompiler.dep_0052F4D4(nil, Options, Self);
    Params := TDSList.dep_005172C4;
    if Header = '' then
      Result := TDSProgram.dep_0051D350('', Options, Self, nil, 2, nil)
    else
    begin
      Result := nil;
      FParser.dep_00517400(Header);
      FParser.dep_00517C98;
      if FParser.dep_00519134(5) then
        Kind := 2
      else if FParser.dep_00519134(4) then
        Kind := 1
      else
      begin
        Error(SUnknownToken);
        Exit;
      end;
      if not FParser.dep_00517DB4(5) then
      begin
        Error('Syntax error: Line: %d, Column: %d: Name expected');
        Exit;
      end;
      Name := FParser.FToken.FText;
      if FParser.dep_00517DB4($E) then
        if not FParser.dep_00517DB4($F) then
        begin
          if not dep_0051A1E0(FParser, Params, Self, [], []) then
          begin
            Error('Syntax error: Line: %d, Column: %d: Invalid argument');
            Exit;
          end;
          if not FParser.dep_00517DB4($F) then
          begin
            Error('Syntax error: Line: %d, Column: %d: '')'' expected');
            Exit;
          end;
        end;
      if Kind = 1 then
      begin
        if not FParser.dep_00517DB4($12) then
        begin
          Error(SUnknownToken);
          Exit;
        end;
        ResultType := dep_00519484(FParser, Self, 0);
        if ResultType = nil then
        begin
          Error('Syntax error: Line: %d, Column: %d: Invalid type');
          Exit;
        end;
      end
      else
        ResultType := nil;
      Result := TDSProgram.dep_0051D350(Name, Options + [8], Self, ResultType, Kind, nil);
    end;
    if (Result = nil) or (FCompiler = nil) or (FParser = nil) then
      Error('Internal error: Line: %d, Column: %d: Memory out')
    else
      repeat
        try
          FParser.dep_00517400(Source);
          FParser.dep_00517C98;
          if not FCompiler.dep_005300B8(Result, FParser.FSource) then
          begin
            Error(SCantCreate);
            Break;
          end;
          for I := 0 to Params.Count - 1 do
          begin
            Info := TDSVariableInfo(Params[I]);
            if FCompiler.dep_0052F550.AddParam(Info.FName, [5] + Info.FFlags, Info.FType, Info.FIndex,
              Info.FPosition) = nil then
            begin
              Error(SCantCreate);
              Break;
            end;
          end;
          repeat
            if not dep_00535B90 then
            begin
              FCompiler.dep_00530098;
              if not FErrors then
                dep_00534ED0('Syntax error: Line: %d, Column: %d: Compilation error', [FParser.FLastToken.FLine,
                  FParser.FLastToken.FColumn, ' Tag: ' + FParser.FToken.FText + ' ' + FParser.FLastToken.FText]);
              Break;
            end;
          until FParser.FLastToken.FType <> $1A;
          if FParser.FLastToken.FKind <> 1 then
          begin
            FCompiler.dep_00530098;
            if not FErrors then
              dep_00534ED0('Syntax error: Line: %d, Column: %d: Compilation error', [FParser.FLastToken.FLine,
                FParser.FLastToken.FColumn, ' Tag: ' + FParser.FToken.FText + ' ' + FParser.FLastToken.FText]);
            Break;
          end
          else if not FCompiler.dep_005301BC and not FErrors then
            dep_00534ED0('Syntax error: Line: %d, Column: %d: Compilation error', [FParser.FLastToken.FLine,
              FParser.FLastToken.FColumn, ' Tag: ' + FParser.FToken.FText + ' ' + FParser.FLastToken.FText]);
        except
          FCompiler.dep_00530098;
          if not FErrors then
            dep_00534ED0('Syntax error: Line: %d, Column: %d: Compilation error', [FParser.FLastToken.FLine,
              FParser.FLastToken.FColumn, ' Tag: ' + FParser.FToken.FText + ' ' + FParser.FLastToken.FText]);
          Break;
        end;
        Break;
      until True;
  finally
    FreeAndNil(FCompiler);
    FreeAndNil(FParser);
    Params.Free;
    FLock.Release;
  end;
end;

end.
