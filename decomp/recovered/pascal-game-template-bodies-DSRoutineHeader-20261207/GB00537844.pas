unit GB00537844;

{ _Unit377 (DScript compiler front end): TDSManager.ParseRoutine (00537844) compiles a routine declaration
  (token 4..7: function, procedure, and the two kinds without a parameter list): the routine name, the optional
  parameter list, the result type of a function, the routine itself through the compiler, its parameters, then the
  'begin' block. Round 190's body with the classes of the accepted round 345 (unit GB00534F30_CODEB) instead of the
  round's field views; the end-token set of the parameter list parser is the empty set literal (the routine's
  literal pool 0x537BAC). }

interface

uses
  Classes, SyncObjs;

type
  TDSTokenKinds = set of 0..63;
  TDSTokenTypes = set of 0..31;
  TDSParamFlags = set of 0..31;

  TDSPosition = record
    Line, Column: Integer;
  end;

  { dsBase.TDSBaseObject (VMT 0x51EC38, size 0x18): ten virtual slots, slot 0 is the error report (0x51FCE0) }
  TDSBaseObject = class(TObject)
  private
    FName: string;                                      { 04 }
    FOwner: TDSBaseObject;                              { 08 }
    FTag: Integer;                                      { 0C }
    FFlags: Integer;                                    { 10 }
    FAddress: Pointer;                                  { 14 }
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

  { dsBase.TDSTypeBase (VMT 0x51ED7C, size 0x34): new virtual slot 10 (0x520010) }
  TDSTypeBase = class(TDSBaseObject)
  private
    FFunctions: TObject;                                { 18 }
    FMethods: TObject;                                  { 1C }
    FConstants: TObject;                                { 20 }
    FTypes: TObject;                                    { 24 }
    FValue28: Integer;                                  { 28 }
    FKind: Byte;                                        { 2C }
    FSigned: Boolean;                                   { 2D }
    FSize: Integer;                                     { 30 }
  public
    procedure dep_00520010; virtual;
  end;

  { dsBase.TDSLabel (VMT 0x51EF40, size 0x38) }
  TDSLabel = class(TDSTypeBase)
  private
    FMarked: Boolean;                                   { 34 }
  end;

  { dsBase.TDSFunction (VMT 0x51EFE8, size 0x44): AddParam is its new virtual slot 11 (0x520F9C) }
  TDSFunction = class(TDSLabel)
  public
    function AddParam(const Name: string; Flags: TDSParamFlags; ParamType: TDSTypeBase; Index: Integer;
      const Position: TDSPosition): TObject; virtual;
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
    procedure dep_0089E1B4;                             { CleanFree }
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
    function dep_00517DB4(Kind: Byte): Boolean;         { Expect }
  end;

  { dsCommon.TDSPasTokenizer (VMT 0x5187E8, size 0x30) }
  TDSPasTokenizer = class(TDSTokenizer)
  private
    FToken: TDSToken;                                   { 24 }
    FLastToken: TDSPasToken;                            { 28 }
  public
    function dep_00519134(Kind: Byte): Boolean;         { TokenIs }
  end;

  { _Unit376.TDSCompiler (VMT 0x52F1CC, size 0x2C): the code generator }
  TDSCompiler = class(TDSBaseObject)
  public
    function dep_0052F550: TDSFunction;                 { routine being compiled }
    function dep_005303D8(const Name: string; ResultType: TDSTypeBase; Kind: Byte): Boolean;   { start a routine }
    function dep_00530440: Boolean;                     { finish the routine }
  end;

  { _Unit179.TDSUnit (VMT 0x519248, size 0x38) }
  TDSUnit = class(TDSTypeBase)
  private
    F34: TObject;
  public
    function dep_00519484(Parser: TDSPasTokenizer; Context: TObject; Flags: Integer): TDSTypeBase;   { parse a type }
    function dep_0051A1E0(Parser: TDSPasTokenizer; List: TPersistentObjectList; Context: TObject;
      const EndTokens: TDSTokenKinds; EndTypes: TDSTokenTypes): Boolean;   { parse a parameter list }
  end;

  { _Unit377.TDSManager (VMT 0x534D78, size 0x4C): fields from the constructor 0x534DD4 }
  TDSManager = class(TDSUnit)
  private
    FCompiler: TDSCompiler;                             { 38 }
    FParser: TDSPasTokenizer;                           { 3C }
    FLock: TCriticalSection;                            { 40 }
    FLines: TStringList;                                { 44 }
    FErrors: Boolean;                                   { 48 }
  public
    procedure Error(const Msg: string; Line: Integer = 0; Column: Integer = 0); override;
    function dep_00535B90: Boolean;                     { compile one statement }
    function ParseRoutine: Boolean;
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
function TDSFunction.AddParam(const Name: string; Flags: TDSParamFlags; ParamType: TDSTypeBase; Index: Integer;
  const Position: TDSPosition): TObject; begin Result := nil; end;
function TPersistentObject.QueryInterface(const IID: TGUID; out Obj): HResult; begin Result := 0; end;
function TPersistentObject._AddRef: Integer; begin Result := -1; end;
function TPersistentObject._Release: Integer; begin Result := -1; end;
function TPersistentObjectList.dep_0089DF30(Index: Integer): TObject; begin Result := FList^[Index]; end;
procedure TPersistentObjectList.dep_0089E1B4; begin end;
constructor TC00517114.dep_005172C4; begin end;
function TDSTokenizer.dep_00517DB4(Kind: Byte): Boolean; begin Result := False; end;
function TDSPasTokenizer.dep_00519134(Kind: Byte): Boolean; begin Result := False; end;
function TDSCompiler.dep_0052F550: TDSFunction; begin Result := nil; end;
function TDSCompiler.dep_005303D8(const Name: string; ResultType: TDSTypeBase; Kind: Byte): Boolean;
begin Result := False; end;
function TDSCompiler.dep_00530440: Boolean; begin Result := False; end;
function TDSUnit.dep_00519484(Parser: TDSPasTokenizer; Context: TObject; Flags: Integer): TDSTypeBase;
begin Result := nil; end;
function TDSUnit.dep_0051A1E0(Parser: TDSPasTokenizer; List: TPersistentObjectList; Context: TObject;
  const EndTokens: TDSTokenKinds; EndTypes: TDSTokenTypes): Boolean; begin Result := False; end;
procedure TDSManager.Error(const Msg: string; Line: Integer; Column: Integer); begin end;
function TDSManager.dep_00535B90: Boolean; begin Result := False; end;

function TDSManager.ParseRoutine: Boolean;
const
  SInvArg = 'Syntax error: Line: %d, Column: %d: Invalid argument';
  SInvType = 'Syntax error: Line: %d, Column: %d: Invalid type';
label Done;
var RA: Boolean absolute Result; S: AnsiString; L: TDSList; I: Integer; Kind: record V: Byte; end;
  R: TDSTypeBase; O: TDSVariableInfo;
begin
  Result := False;
  L := TDSList.dep_005172C4;
  R := nil;
  Kind.V := 0;
  S := '';
  if FParser.dep_00519134(4) then Kind.V := 1
  else if FParser.dep_00519134(5) then Kind.V := 2
  else if FParser.dep_00519134(6) then Kind.V := 3
  else if FParser.dep_00519134(7) then Kind.V := 4
  else goto Done;
  if not (FParser.dep_00517DB4(5) or FParser.dep_00517DB4(7) or FParser.dep_00517DB4(8) or FParser.dep_00517DB4(9) or
    FParser.dep_00517DB4(10) or FParser.dep_00517DB4(11) or FParser.dep_00517DB4(12) or FParser.dep_00517DB4(13) or
    FParser.dep_00517DB4(16) or FParser.dep_00517DB4(17) or FParser.dep_00517DB4(23) or FParser.dep_00517DB4(24) or
    FParser.dep_00517DB4(25) or FParser.dep_00517DB4(26)) then goto Done;
  S := FParser.FToken.FText;
  with FParser do begin
  if not (Kind.V in [3, 4]) then begin
    if dep_00517DB4(14) and not Self.FParser.dep_00517DB4(15) then begin
      if not dep_0051A1E0(FParser, L, FCompiler.dep_0052F550, [], []) then begin
        Error(SInvArg, 0, 0);
        goto Done;
      end;
      if not FParser.dep_00517DB4(15) then begin
        Error('Syntax error: Line: %d, Column: %d: '')'' expected', 0, 0);
        goto Done;
      end;
    end;
    if Kind.V = 1 then begin
      if not FParser.dep_00517DB4(18) then begin
        Error(SInvType, 0, 0);
        goto Done;
      end;
      R := dep_00519484(FParser, FCompiler.dep_0052F550, 0);
      if R = nil then begin
        Error(SInvType, 0, 0);
        goto Done;
      end;
    end else
      R := nil;
  end;
  end;
  if not FCompiler.dep_005303D8(S, R, Kind.V) then goto Done;
  Result := True;
  for I := 0 to L.Count - 1 do begin
    O := TDSVariableInfo(L.dep_0089DF30(I));
    Result := FCompiler.dep_0052F550.AddParam(O.FName, O.FFlags + [5], O.FType, O.FIndex, O.FPosition) <> nil;
    if not Result then begin
      Error(SInvArg, 0, 0);
      Break;
    end;
  end;
  if not Result then goto Done;
  Result := False;
  if not FParser.dep_00517DB4(19) then goto Done;
  if FParser.FLastToken.FType <> 26 then begin
    Error('Syntax error: Line: %d, Column: %d: ''begin'' expected', 0, 0);
    goto Done;
  end;
  Result := dep_00535B90;
  if Result then Result := FCompiler.dep_00530440;
Done:
  L.dep_0089E1B4;
end;

end.
