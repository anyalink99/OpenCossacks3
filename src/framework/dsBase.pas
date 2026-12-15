unit dsBase;

interface

{$IFDEF FPC}{$PACKRECORDS 4}{$ENDIF}

uses dsCommon, Types;

type
  {$IFNDEF FPC}
  PtrInt = Integer;
  PtrUInt = Cardinal;
  {$ENDIF}
  TDSAddress = {$IFDEF CPUX86_64}PtrInt{$ELSE}Integer{$ENDIF};

  TDSBaseObject = class;
  TDSBaseObjectList = class;
  TDSVariable = class;
  TDSConstant = class;

  TDSCategory = (dscError, dscCompiler, dscUnit, dscProgram, dscVariable,
    dscConstant, dscType, dscLabel); // @size $01
  TDSNotifyEvent = (dsneRemoveChild); // @size $01
  TDSTypePackedSize = (dstPackedSizeError, dstPackedSize1, dstPackedSize2, dstPackedSize4,
    dstPackedSize8, dstPackedSize16, dstPackedSize32, dstPackedSize64); // @size $01
  TDSTypeCategory = (dstcVoid, dstcPointer, dstcInteger, dstcFloat, dstcString,
    dstcBoolean, dstcArray, dstcClass); // @size $01
  TDSFunctionMode = (dsfmError, dsfmFunction, dsfmProcedure, dsfmConstructor, dsfmDestructor); // @size $01
  TDSOption = (
    dsoCompileError, dsoAddressClose, dsoSizeClose, dsoConst, dsoReference, dsoArgument,
    dsoDebug, dsoOptimization, dsoGlobal, dsoTemporary, dsoProgramStack, dsoClassMember,
    dsoVisPublic, dsoVisProtected, dsoVisPrivate, dsoDestroying, dsoRangeChecking); // @size $01
  TDSOptions = set of TDSOption; // @size $04
  TDSTypeBase = class;
  TDSFunction = class;

  TDSBaseObjectList = class(TDSList) // @size $24
  public
    RestrictOwner: Boolean; // @offset $1C
    Owner: TDSBaseObject; // @offset $20
    procedure Clean; override; // @addr $51FE10 @slot $4C
    constructor Create(AOwner: TDSBaseObject; ARestrictOwner: Boolean); reintroduce; overload; virtual; // @addr $51FCFC @slot $50 @identity CreateForOwner
    function GetIndexByName(const AName: AnsiString): Integer; // @addr $51FD40
    function GetItemByName(const AName: AnsiString; IncludeForeign: Boolean): TDSBaseObject; // @addr $51FD84
    function GetItemByIndex(Index: Integer): TDSBaseObject; // @addr $51FDF4
    procedure SetItem(Index: Integer; Item: TDSBaseObject); // @addr $51FE08
  end;

  TDSBaseObject = class(TObject) // @size $18
  public
    Name: AnsiString; // @offset $04
    Parent: TDSBaseObject; // @offset $08
    Indirection: Integer; // @offset $0C
    Flags: TDSOptions; // @offset $10
    Address: Pointer; // @offset $14
    procedure AddError(const MessageText: AnsiString;
      const Detail1, Detail2: AnsiString); virtual; // @addr $51FCE0 @slot $00
    function GetLevel: Integer; virtual; // @addr $51FBBC @slot $04
    function GetSize: Integer; virtual; // @addr $51FBD0 @slot $08
    procedure NotifyEvent(Event: TDSNotifyEvent; Symbol: TDSBaseObject); virtual; // @addr $51FBD4 @slot $0C
    constructor Create(const AName: AnsiString; AFlags: TDSOptions;
      AParent: TDSBaseObject); virtual; // @addr $51FA14 @slot $10
    constructor CreateInitialize(const AName: AnsiString; AFlags: TDSOptions;
      AParent: TDSBaseObject); // @addr $51FACC
    destructor Destroy; override; // @addr $51FB14
    procedure BeforeDestruction; override; // @addr $51FB3C @slot -24
    function SetAddress(Storage: TDSAddress): Boolean; virtual; // @addr $51FB6C @slot $14
    function Category: TDSCategory; virtual; // @addr $51FB98 @slot $18
    function ToString: AnsiString; virtual; // @addr $51FB9C @slot $1C
    procedure EditClose; virtual; // @addr $51FBA8 @slot $20
    function SearchObject(const AName: AnsiString; Kind: TDSCategory;
      LocalOnly: Boolean): TDSBaseObject; virtual; // @addr $51FBF0 @slot $24
    function GetLocalFuncByName(const AName: AnsiString): TDSFunction; // @addr $51FC50
    function GetLocalObjectByName(const AName: AnsiString): TDSBaseObject; // @addr $51FC68
    function GetLocalVarByName(const AName: AnsiString): TDSVariable; // @unbound
    function GetLocalTypeByName(const AName: AnsiString): TDSTypeBase; // @unbound
    function GetLocalConstByName(const AName: AnsiString): TDSConstant; // @unbound
    function GetConstByName(const AName: AnsiString): TDSConstant; // @addr $51FC74
    function GetFuncByName(const Name: AnsiString): TDSFunction; // @addr $51FC8C
    function GetObjectByName(const Name: AnsiString): TDSBaseObject; // @addr $51FCA4
    function GetTypeByName(const Name: AnsiString): TDSTypeBase; // @addr $51FCB0
    function GetSizeByName(const AName: AnsiString): Integer; // @unbound
    function GetVarByName(const AName: AnsiString): TDSVariable; // @addr $51FCC8
  end;

  TDSBaseDataObject = class(TDSBaseObject) // @size $1C
  public
    ValueType: TDSTypeBase; // @offset $18
    constructor Create(const AName: AnsiString; AFlags: TDSOptions;
      AParent: TDSBaseObject); override; // @addr $520448 @slot $10
    constructor CreateInitialize(const AName: AnsiString; AFlags: TDSOptions;
      AParent: TDSBaseObject; AValueType: TDSTypeBase); // @addr $52048C
    function GetSize: Integer; override; // @addr $5204D8 @slot $08
    function ToString: AnsiString; override; // @addr $5204FC @slot $1C
    procedure EditClose; override; // @addr $520590 @slot $20
  end;

  TDSTypeBase = class(TDSBaseObject) // @size $34
  public
    function GetDefDestructor: TDSFunction; // @addr $5202F8
    function GetDefConstructor: TDSFunction; // @addr $5202EC
    function GetConstructorByName(const AName: AnsiString): TDSFunction; // @addr $520328
    function GetDestructorByName(const AName: AnsiString): TDSFunction; // @addr $520370
  public
    Functions: TDSBaseObjectList; // @offset $18
    Overloads: TDSBaseObjectList; // @offset $1C
    Constants: TDSBaseObjectList; // @offset $20
    Types: TDSBaseObjectList; // @offset $24
    BaseType: TDSTypeBase; // @offset $28
    TypeKind: TDSTypeCategory; // @offset $2C
    Signed: Boolean; // @offset $2D
    StorageSize: Integer; // @offset $30
    destructor Destroy; override; // @addr $51FF98
    function GetSize: Integer; override; // @addr $51FFE4 @slot $08
    procedure NotifyEvent(Event: TDSNotifyEvent; Symbol: TDSBaseObject); override; // @addr $520140 @slot $0C
    constructor Create(const AName: AnsiString; AFlags: TDSOptions;
      AParent: TDSBaseObject); override; // @addr $51FEA4 @slot $10
    function Category: TDSCategory; override; // @addr $51FFE0 @slot $18
    function ToString: AnsiString; override; // @addr $51FFFC @slot $1C
    procedure EditClose; override; // @addr $5201AC @slot $20
    function SearchObject(const AName: AnsiString; Kind: TDSCategory;
      LocalOnly: Boolean): TDSBaseObject; override; // @addr $520250 @slot $24
    function IsAssignable(Other: TDSTypeBase): Boolean; virtual; // @addr $520010 @slot $28
    constructor CreateInitialize(const AName: AnsiString; AFlags: TDSOptions;
      AParent: TDSBaseObject; ASize: Integer; ASigned: Boolean; AKind: TDSTypeCategory;
      ABaseType: TDSTypeBase); // @addr $51FF3C
    function GetSpecialByIndex(Index: Integer): TDSFunction; // @addr $520050
    function GetSpecialCount: Integer; // @addr $520078
    function GetFuncIndex(Item: TDSFunction): Integer; // @addr $520080
    function GetFuncIndexByName(const AName: AnsiString): Integer; // @unbound
    function GetFuncByIndex(Index: Integer): TDSFunction; // @addr $52008C
    function GetFuncCount: Integer; // @addr $5200B4
    function GetConstantIndex(Item: TDSConstant): Integer; // @addr $5200BC
    function GetConstantIndexByName(const AName: AnsiString): Integer; // @unbound
    function GetConstantByIndex(Index: Integer): TDSConstant; // @addr $5200C8
    function GetConstantCount: Integer; // @addr $5200F0
    function GetTypeIndex(Item: TDSTypeBase): Integer; // @addr $5200F8
    function GetTypeByIndex(Index: Integer): TDSTypeBase; // @addr $520104
    function GetTypeCount: Integer; // @addr $52012C
    procedure AddFunction(Item: TDSFunction); // @addr $5203B8
    procedure AddSpecial(Item: TDSFunction); // @addr $5203C4
    procedure AddConstant(Item: TDSConstant); // @addr $5203D0
    procedure AddType(Item: TDSTypeBase); // @addr $5203DC
    procedure CleanConstants; // @addr $5203E8
    procedure CleanTypes; // @addr $5203F4
    procedure CleanFunctions; // @addr $520400
    procedure CleanSpecials; // @addr $52040C
    function RemoveType(Item: TDSTypeBase): Integer; // @addr $520418
    function RemoveConstant(Item: TDSConstant): Integer; // @addr $520424
    function RemoveFunction(Item: TDSFunction): Integer; // @addr $520430
    function RemoveSpecial(Item: TDSFunction): Integer; // @addr $52043C
    function GetTypeIndexByName(const AName: AnsiString): Integer; // @addr $520134
  end;

  TDSConstant = class(TDSBaseDataObject) // @size $40
  public
    TextValue: AnsiString; // @offset $1C
    IntegerValue: Integer; // @offset $20
    BooleanValue: Boolean; // @offset $24
    FloatValue: Single; // @offset $28
    SavedValue: Variant; // @offset $30
    PtrValue: PtrInt;
    function GetAsAddress: TDSAddress; // @addr $520808
    function GetAsImmidiate: TDSAddress; // @addr $520830
    function GetAsImmFloat: Integer; // @addr $52085C
    procedure SetAsFloat(const Value: Single); // @unbound
    procedure SetAsInteger(const Value: Integer); // @unbound
    procedure SetAsBoolean(const Value: Boolean); // @unbound
    procedure SetAsString(const Value: AnsiString); // @unbound
    procedure SetAsPointer(const Value: PtrInt);
    procedure SetAsValue(const Value: Variant); // @addr $520864
    constructor Create(const AName: AnsiString; AFlags: TDSOptions;
      AParent: TDSBaseObject); override; // @addr $5205B0 @slot $10
    constructor CreateInitialize(const AName: AnsiString; AFlags: TDSOptions;
      AParent: TDSBaseObject; AType: TDSTypeBase; const Value: Variant); // @addr $5205FC
    destructor Destroy; override; // @addr $520724
    function Category: TDSCategory; override; // @addr $52074C @slot $18
    function ToString: AnsiString; override; // @addr $520750 @slot $1C
  end;

  TDSVariable = class(TDSBaseDataObject) // @size $28
  public
    Reserved1C: LongWord; // @offset $1C
    StorageLocation: TPoint; // @offset $20
    constructor Create(const AName: AnsiString; AFlags: TDSOptions;
      AParent: TDSBaseObject); override; // @addr $52093C @slot $10
    constructor CreateInitialize(const AName: AnsiString; AFlags: TDSOptions;
      AParent: TDSBaseObject; AValueType: TDSTypeBase; AIndirection: Integer;
      AStorageLocation: TPoint); // @addr $520980
    destructor Destroy; override; // @addr $5209F8
    function Category: TDSCategory; override; // @addr $520A20 @slot $18
    function ToString: AnsiString; override; // @addr $520A24 @slot $1C
  end;

  TDSLabel = class(TDSTypeBase) // @size $38
  public
    DefinedLabel: Boolean; // @offset $34
    constructor Create(const AName: AnsiString; AFlags: TDSOptions;
      AParent: TDSBaseObject); override; // @addr $520AC4 @slot $10
    constructor CreateInitialize(const AName: AnsiString; AFlags: TDSOptions;
      AParent: TDSBaseObject); // @addr $520B24
    function Category: TDSCategory; override; // @addr $520B70 @slot $18
    function ToString: AnsiString; override; // @addr $520B74 @slot $1C
    function DoSet: Boolean; // @addr $520B9C
    procedure EditClose; override; // @addr $520BB0 @slot $20
  end;

  TDSFunction = class(TDSLabel) // @size $44
  public
    Arguments: TDSBaseObjectList; // @offset $38
    ReturnType: TDSTypeBase; // @offset $3C
    FunctionKind: TDSFunctionMode; // @offset $40
    constructor Create(const AName: AnsiString; AFlags: TDSOptions;
      AParent: TDSBaseObject); override; // @addr $520BB8 @slot $10
    constructor CreateInitialize(const AName: AnsiString; AFlags: TDSOptions;
      AParent: TDSBaseObject; AReturnType: TDSTypeBase; EntryPoint: TDSAddress;
      AKind: TDSFunctionMode); // @addr $520C10
    destructor Destroy; override; // @addr $520C74
    procedure NotifyEvent(Event: TDSNotifyEvent; Symbol: TDSBaseObject); override; // @addr $520CA4 @slot $0C
    function SearchObject(const AName: AnsiString; Kind: TDSCategory;
      LocalOnly: Boolean): TDSBaseObject; override; // @addr $520CE4 @slot $24
    procedure EditClose; override; // @addr $520D28 @slot $20
    function Category: TDSCategory; override; // @addr $520D6C @slot $18
    function ToString: AnsiString; override; // @addr $520D70 @slot $1C
    function CreateVariable(const AName: AnsiString; AFlags: TDSOptions;
      AType: TDSTypeBase; AIndirection: Integer; Location: TPoint): TDSVariable; virtual; // @addr $520F9C @slot $2C
    function GetArgsCount: Integer; // @addr $520F94
    function GetArgByIndex(Index: Integer): TDSVariable; // @addr $520F58
    function GetArgByName(const AName: AnsiString): TDSVariable; // @addr $520F7C
  end;

  TDSTypeCompileBase = class(TDSFunction) // @size $60
  public
    SourceName: AnsiString; // @offset $44
    CompileContext: TObject; // @offset $48
    CodeBuffer: Pointer; // @offset $4C
    Variables: TDSBaseObjectList; // @offset $50
    PreviousProtection: Cardinal; // @offset $54
    ProtectedCode: Boolean; // @offset $58
    CodeSize: Integer; // @offset $5C
    constructor Create(const AName: AnsiString; AFlags: TDSOptions;
      AParent: TDSBaseObject); override; // @addr $51F714 @slot $10
    constructor CreateInitialize(const AName: AnsiString; AFlags: TDSOptions;
      AParent: TDSBaseObject; AReturnType: TDSTypeBase; Kind: TDSFunctionMode); // @addr $51F778
    destructor Destroy; override; // @addr $51F7C8
    procedure NotifyEvent(Event: TDSNotifyEvent; Symbol: TDSBaseObject); override; // @addr $51F98C @slot $0C
    procedure EditClose; override; // @addr $51F950 @slot $20
    function SearchObject(const AName: AnsiString; Kind: TDSCategory;
      LocalOnly: Boolean): TDSBaseObject; override; // @addr $51F9C0 @slot $24
    function IsAssignable(Other: TDSTypeBase): Boolean; override; // @addr $51F988 @slot $28
    procedure RemoveVariable(Item: TDSVariable); virtual; // @addr $51F938 @slot $30
    procedure AddVariable(Item: TDSVariable); virtual; // @addr $51F944 @slot $34
    function CreateConstant(const AName: AnsiString; AFlags: TDSOptions;
      AType: TDSTypeBase; Value: Variant): TDSConstant; virtual; // @addr $51F83C @slot $38
    function CreateArrayType(const AName: AnsiString; AFlags: TDSOptions;
      LowerBound, UpperBound: Integer; ElementType: TDSTypeBase): TDSTypeBase; virtual; // @addr $51F890 @slot $3C
    function CreateClassType(const AName: AnsiString; AFlags: TDSOptions;
      Alignment: TDSTypePackedSize; BaseClass: TDSTypeBase): TDSTypeBase; virtual; // @addr $51F89C @slot $40
    function CreateSubProgram(const AName: AnsiString; AReturnType: TDSTypeBase;
      Kind: TDSFunctionMode): TDSTypeCompileBase; virtual; // @addr $51F830 @slot $44
    function BeginCompile(AContext: TObject;
      const ASourceName: AnsiString): Boolean; virtual; // @addr $51F804 @slot $48
    procedure EndCompile; virtual; // @addr $51F828 @slot $4C
    procedure OnCompileError; virtual; // @addr $51F904 @slot $50
    procedure SetCodePointer(Buffer: Pointer; Size: Integer); virtual; // @addr $51F8A8 @slot $54
    function GetVariableByIndex(Index: Integer): TDSVariable; // @addr $51F958
    function GetVariablesCount: Integer; // @addr $51F980
    function GetVariableIndex(Item: TDSVariable): Integer; // @unbound
  end;

function IsClassType(Symbol: TDSBaseObject): Boolean; // @addr $51F2A8
function IsArrayType(Symbol: TDSBaseObject): Boolean; // @addr $51F36C
function IsArrayData(Symbol: TDSBaseObject): Boolean; // @addr $51F3C8
function IsClassData(Symbol: TDSBaseObject): Boolean; // @addr $51F3F4
function IsConst(Symbol: TDSBaseObject): Boolean; // @addr $51F21C
function IsLabel(Symbol: TDSBaseObject): Boolean; // @addr $51F238
function IsVariable(Symbol: TDSBaseObject): Boolean; // @addr $51F254
function IsReference(Symbol: TDSBaseObject): Boolean; // @unbound
function IsData(Symbol: TDSBaseObject): Boolean; // @addr $51F270
function IsType(Symbol: TDSBaseObject): Boolean; // @addr $51F28C
function IsIntegerType(Symbol: TDSBaseObject): Boolean; // @addr $51F2C8
function IsNumberType(Symbol: TDSBaseObject): Boolean; // @addr $51F2E8
function IsBooleanType(Symbol: TDSBaseObject): Boolean; // @addr $51F30C
function IsStringType(Symbol: TDSBaseObject): Boolean; // @addr $51F32C
function IsFloatType(Symbol: TDSBaseObject): Boolean; // @addr $51F34C
function IsPointerType(Symbol: TDSBaseObject): Boolean; // @addr $51F38C
function IsProgram(Symbol: TDSBaseObject): Boolean; // @addr $51F3AC
function IsStringData(Symbol: TDSBaseObject): Boolean; // @addr $51F420
function IsNumberData(Symbol: TDSBaseObject): Boolean; // @addr $51F44C
function IsBooleanData(Symbol: TDSBaseObject): Boolean; // @addr $51F47C
function IsIntegerData(Symbol: TDSBaseObject): Boolean; // @addr $51F4A8
function IsFloatData(Symbol: TDSBaseObject): Boolean; // @addr $51F4D4
function IsPointerData(Symbol: TDSBaseObject): Boolean; // @addr $51F500
function IsSigned(Symbol: TDSBaseObject): Boolean; // @addr $51F1E8

function BuiltInOrignTypePointer: TDSTypeBase; // @addr $51F558
function BuiltInOrignTypeArray: TDSTypeBase; // @unbound
function BuiltInOrignTypeSmall: TDSTypeBase; // @unbound
function BuiltInOrignTypeByte: TDSTypeBase; // @unbound
function BuiltInOrignTypeWord: TDSTypeBase; // @unbound
function BuiltInOrignTypeDWord: TDSTypeBase; // @unbound
function BuiltInOrignTypeChar: TDSTypeBase; // @addr $51F568
function BuiltInOrignByName(const AName: AnsiString): TDSTypeBase; // @addr $51F588
function BuiltInOrignNearest(Size: Byte; Signed: Boolean; Kind: TDSTypeCategory): TDSTypeBase; // @addr $51F668
function IsFuncSizeOperator(const AName: AnsiString): Boolean; // @addr $51F6D8
function IsFuncPointerOperator(const AName: AnsiString): Boolean; // @addr $51F6F4
function BuiltInOrignTypeInteger: TDSTypeBase; // @addr $51F560
function BuiltInOrignTypeString: TDSTypeBase; // @addr $51F570
function BuiltInOrignTypeBool: TDSTypeBase; // @addr $51F578
function BuiltInOrignTypeFloat: TDSTypeBase; // @addr $51F580

var
  gVirtualProtectFails: Integer = 0; // @addr $8F6130 @indirect $8FC744

function IsBuiltinOrignType(Symbol: TDSBaseObject): Boolean; overload; // @addr $51F52C
function IsBuiltinOrignType(AName: AnsiString): Boolean; overload; // @unbound
function GetCodeExecReadWrite: Cardinal; // @addr $51F140
function SetCodePermission(Buffer: Pointer; Size, Protection: Cardinal): Cardinal; // @addr $51F148
procedure FreeCode(Buffer: Pointer; Size: Cardinal); // @addr $51F1A0
procedure ReleaseCode(var Buffer: Pointer; Size: Cardinal); // @unbound
{$IFDEF LINUX}
function GetAlignSize(Size: Integer): Integer; overload; // @unbound
{$ENDIF}
procedure ReallocCode(var Buffer: Pointer; NewSize, OldSize: Cardinal); // @addr $51F1C0

implementation

uses SysUtils, {$IFDEF LINUX}BaseUnix{$ELSE}Windows{$ENDIF}, dsTypeString;

{$IFDEF LINUX}
const
  _SC_PAGESIZE = 30;

function LibcSysConf(Name: Integer): LongInt; cdecl; external 'c' name 'sysconf';
function LibcMProtect(Buffer: Pointer; Size: SizeUInt; Protection: Integer): Integer; cdecl; external 'c' name 'mprotect';
function LibcMemAlign(Alignment, Size: SizeUInt): Pointer; cdecl; external 'c' name 'memalign';
function LibcMemCopy(Dest, Source: Pointer; Size: SizeUInt): Pointer; cdecl; external 'c' name 'memcpy';
procedure LibcFree(Buffer: Pointer); cdecl; external 'c' name 'free';
{$ENDIF}

var
  SystemPageSize: Integer; // @addr $902F78
{$IFNDEF LINUX}
  ScriptSystemInfo: TSystemInfo; // @addr $902F7C
{$ENDIF}
  PointerType: TDSTypeBase; // @addr $902FA0
  BooleanType: TDSTypeBase; // @addr $902FA4
  ByteType: TDSTypeBase; // @addr $902FA8
  CharType: TDSTypeBase; // @addr $902FAC
  SmallIntType: TDSTypeBase; // @addr $902FB0
  WordType: TDSTypeBase; // @addr $902FB4
  IntegerType: TDSTypeBase; // @addr $902FB8
  LongWordType: TDSTypeBase; // @addr $902FBC
  StringType: TDSTypeBase; // @addr $902FC0
  FloatType: TDSTypeBase; // @addr $902FC4
  ArrayType: TDSTypeBase;

function GetAlignSize(Size, Alignment: Integer): Integer; overload; forward;

function GetAlignSize(Size: Integer): Integer; overload;
begin
  Result := GetAlignSize(Size, SystemPageSize);
end;

function GetAlignSize(Size, Alignment: Integer): Integer; overload;
begin
  Result := Alignment * ((Size div Alignment) + 1);
end;

{ @routine $51F140 GetCodeExecReadWrite }
function GetCodeExecReadWrite: Cardinal;
begin
{$IFDEF LINUX}
  Result := PROT_EXEC or PROT_READ or PROT_WRITE;
{$ELSE}
{$IFDEF CPUX86_64}
  // Win64 code buffers live on dedicated VirtualAlloc pages (RW -> RX, W^X).
  Result := PAGE_EXECUTE_READ;
{$ELSE}
  Result := PAGE_EXECUTE_READWRITE;
{$ENDIF}
{$ENDIF}
end;
{ @end $51F140 }

{ @routine $51F148 SetCodePermission }
function SetCodePermission(Buffer: Pointer; Size, Protection: Cardinal): Cardinal;
begin
  Result := 0;
  if (Buffer <> nil) and (Size > 0) and (Protection <> 0) then
{$IFDEF LINUX}
    if LibcMProtect(Buffer, Size, Protection) <> 0 then
    begin
      Inc(gVirtualProtectFails);
      SysUtils.Sleep(0);
    end;
{$ELSE}
    if VirtualProtect(Buffer, Size, Protection, Result) then
    begin
      if not FlushInstructionCache(GetCurrentProcess, Buffer, Size) then
        Inc(gVirtualProtectFails);
    end
    else
    begin
      Result := 0;
      Inc(gVirtualProtectFails);
      SysUtils.Sleep(0);
    end;
{$ENDIF}
end;
{ @end $51F148 }

{ @routine $51F1A0 FreeCode }
procedure FreeCode(Buffer: Pointer; Size: Cardinal);
begin
{$IFDEF LINUX}
  LibcFree(Buffer);
{$ELSE}
{$IFDEF CPUX86_64}
  if Buffer <> nil then
    VirtualFree(Buffer, 0, MEM_RELEASE);
{$ELSE}
  if Buffer <> nil then
    FlushInstructionCache(GetCurrentProcess, Buffer, Size);
  FreeMem(Buffer);
{$ENDIF}
{$ENDIF}
end;
{ @end $51F1A0 }

procedure ReleaseCode(var Buffer: Pointer; Size: Cardinal);
begin
  if Buffer <> nil then
  begin
{$IFDEF LINUX}
    LibcFree(Buffer);
{$ELSE}
    FreeCode(Buffer, Size);
{$ENDIF}
    Buffer := nil;
  end;
end;

{ @routine $51F1C0 ReallocCode }
procedure ReallocCode(var Buffer: Pointer; NewSize, OldSize: Cardinal);
{$IFDEF LINUX}
var
  NewBuffer: Pointer;
{$ELSE}
{$IFDEF CPUX86_64}
var
  NewBuffer: Pointer;
  CopySize: Cardinal;
{$ENDIF}
{$ENDIF}
begin
{$IFDEF LINUX}
  if NewSize = 0 then
  begin
    LibcFree(Buffer);
    Buffer := nil;
    Exit;
  end;
  NewBuffer := LibcMemAlign(SystemPageSize, NewSize);
  if NewBuffer = nil then
    OutOfMemoryError;
  if Buffer <> nil then
  begin
    if OldSize < NewSize then
      LibcMemCopy(NewBuffer, Buffer, OldSize)
    else
      LibcMemCopy(NewBuffer, Buffer, NewSize);
    LibcFree(Buffer);
  end;
  Buffer := NewBuffer;
{$ELSE}
{$IFDEF CPUX86_64}
  if NewSize = 0 then
  begin
    FreeCode(Buffer, OldSize);
    Buffer := nil;
    Exit;
  end;
  NewBuffer := VirtualAlloc(nil, NewSize, MEM_COMMIT or MEM_RESERVE, PAGE_READWRITE);
  if NewBuffer = nil then
    OutOfMemoryError;
  if Buffer <> nil then
  begin
    if OldSize < NewSize then
      CopySize := OldSize
    else
      CopySize := NewSize;
    if CopySize > 0 then
      Move(Buffer^, NewBuffer^, CopySize);
    VirtualFree(Buffer, 0, MEM_RELEASE);
  end;
  Buffer := NewBuffer;
{$ELSE}
  if Buffer <> nil then
    FlushInstructionCache(GetCurrentProcess, Buffer, OldSize);
  ReallocMem(Buffer, NewSize);
{$ENDIF}
{$ENDIF}
end;
{ @end $51F1C0 }

{ @routine $51F1E8 IsSigned }
function IsSigned(Symbol: TDSBaseObject): Boolean;
begin
  Result := False;
  if Symbol <> nil then
  begin
    if Symbol.Category = dscType then
      Result := TDSTypeBase(Symbol).Signed
    else if Symbol.Category in [dscVariable, dscConstant] then
      Result := TDSBaseDataObject(Symbol).ValueType.Signed;
  end;
end;
{ @end $51F1E8 }

{ @routine $51F21C IsConst }
function IsConst(Symbol: TDSBaseObject): Boolean;
begin
  Result := (Symbol <> nil) and (Symbol.Category = dscConstant);
end;
{ @end $51F21C }

{ @routine $51F238 IsLabel }
function IsLabel(Symbol: TDSBaseObject): Boolean;
begin
  Result := (Symbol <> nil) and (Symbol.Category = dscLabel);
end;
{ @end $51F238 }

{ @routine $51F254 IsVariable }
function IsVariable(Symbol: TDSBaseObject): Boolean;
begin
  Result := (Symbol <> nil) and (Symbol.Category = dscVariable);
end;
{ @end $51F254 }

function IsReference(Symbol: TDSBaseObject): Boolean;
begin
  Result := (Symbol <> nil) and (Symbol.Category = dscVariable) and (dsoReference in Symbol.Flags);
end;

{ @routine $51F270 IsData }
function IsData(Symbol: TDSBaseObject): Boolean;
begin
  Result := (Symbol <> nil) and (Symbol.Category in [dscVariable, dscConstant]);
end;
{ @end $51F270 }

{ @routine $51F28C IsType }
function IsType(Symbol: TDSBaseObject): Boolean;
begin
  Result := (Symbol <> nil) and (Symbol.Category = dscType);
end;
{ @end $51F28C }

{ @routine $51F2A8 IsClassType }
function IsClassType(Symbol: TDSBaseObject): Boolean;
begin
  Result := (Symbol <> nil) and (Symbol.Category = dscType) and
    (TDSTypeBase(Symbol).TypeKind = dstcClass);
end;
{ @end $51F2A8 }

{ @routine $51F2C8 IsIntegerType }
function IsIntegerType(Symbol: TDSBaseObject): Boolean;
begin
  Result := (Symbol <> nil) and (Symbol.Category = dscType) and
    (TDSTypeBase(Symbol).TypeKind = dstcInteger);
end;
{ @end $51F2C8 }

{ @routine $51F2E8 IsNumberType }
function IsNumberType(Symbol: TDSBaseObject): Boolean;
begin
  Result := (Symbol <> nil) and (Symbol.Category = dscType) and
    (TDSTypeBase(Symbol).TypeKind in [dstcInteger, dstcFloat]);
end;
{ @end $51F2E8 }

{ @routine $51F30C IsBooleanType }
function IsBooleanType(Symbol: TDSBaseObject): Boolean;
begin
  Result := (Symbol <> nil) and (Symbol.Category = dscType) and
    (TDSTypeBase(Symbol).TypeKind = dstcBoolean);
end;
{ @end $51F30C }

{ @routine $51F32C IsStringType }
function IsStringType(Symbol: TDSBaseObject): Boolean;
begin
  Result := (Symbol <> nil) and (Symbol.Category = dscType) and
    (TDSTypeBase(Symbol).TypeKind = dstcString);
end;
{ @end $51F32C }

{ @routine $51F34C IsFloatType }
function IsFloatType(Symbol: TDSBaseObject): Boolean;
begin
  Result := (Symbol <> nil) and (Symbol.Category = dscType) and
    (TDSTypeBase(Symbol).TypeKind = dstcFloat);
end;
{ @end $51F34C }

{ @routine $51F36C IsArrayType }
function IsArrayType(Symbol: TDSBaseObject): Boolean;
begin
  Result := (Symbol <> nil) and (Symbol.Category = dscType) and
    (TDSTypeBase(Symbol).TypeKind = dstcArray);
end;
{ @end $51F36C }

{ @routine $51F38C IsPointerType }
function IsPointerType(Symbol: TDSBaseObject): Boolean;
begin
  Result := (Symbol <> nil) and (Symbol.Category = dscType) and
    (TDSTypeBase(Symbol).TypeKind = dstcPointer);
end;
{ @end $51F38C }

{ @routine $51F3AC IsProgram }
function IsProgram(Symbol: TDSBaseObject): Boolean;
begin
  Result := (Symbol <> nil) and (Symbol.Category = dscProgram);
end;
{ @end $51F3AC }

{ @routine $51F3C8 IsArrayData }
function IsArrayData(Symbol: TDSBaseObject): Boolean;
begin
  Result := (Symbol <> nil) and (Symbol.Category in [dscVariable, dscConstant]) and
    (TDSBaseDataObject(Symbol).ValueType <> nil) and
    (TDSBaseDataObject(Symbol).ValueType.TypeKind = dstcArray);
end;
{ @end $51F3C8 }

{ @routine $51F3F4 IsClassData }
function IsClassData(Symbol: TDSBaseObject): Boolean;
begin
  Result := (Symbol <> nil) and (Symbol.Category in [dscVariable, dscConstant]) and
    (TDSBaseDataObject(Symbol).ValueType <> nil) and
    (TDSBaseDataObject(Symbol).ValueType.TypeKind = dstcClass);
end;
{ @end $51F3F4 }

{ @routine $51F420 IsStringData }
function IsStringData(Symbol: TDSBaseObject): Boolean;
begin
  Result := (Symbol <> nil) and (Symbol.Category in [dscVariable, dscConstant]) and
    (TDSBaseDataObject(Symbol).ValueType <> nil) and
    (TDSBaseDataObject(Symbol).ValueType.TypeKind = dstcString);
end;
{ @end $51F420 }

{ @routine $51F44C IsNumberData }
function IsNumberData(Symbol: TDSBaseObject): Boolean;
begin
  Result := (Symbol <> nil) and (Symbol.Category in [dscVariable, dscConstant]) and
    (TDSBaseDataObject(Symbol).ValueType <> nil) and
    (TDSBaseDataObject(Symbol).ValueType.TypeKind in [dstcInteger, dstcFloat]);
end;
{ @end $51F44C }

{ @routine $51F47C IsBooleanData }
function IsBooleanData(Symbol: TDSBaseObject): Boolean;
begin
  Result := (Symbol <> nil) and (Symbol.Category in [dscVariable, dscConstant]) and
    (TDSBaseDataObject(Symbol).ValueType <> nil) and
    (TDSBaseDataObject(Symbol).ValueType.TypeKind in [dstcBoolean]);
end;
{ @end $51F47C }

{ @routine $51F4A8 IsIntegerData }
function IsIntegerData(Symbol: TDSBaseObject): Boolean;
begin
  Result := (Symbol <> nil) and (Symbol.Category in [dscVariable, dscConstant]) and
    (TDSBaseDataObject(Symbol).ValueType <> nil) and
    (TDSBaseDataObject(Symbol).ValueType.TypeKind = dstcInteger);
end;
{ @end $51F4A8 }

{ @routine $51F4D4 IsFloatData }
function IsFloatData(Symbol: TDSBaseObject): Boolean;
begin
  Result := (Symbol <> nil) and (Symbol.Category in [dscVariable, dscConstant]) and
    (TDSBaseDataObject(Symbol).ValueType <> nil) and
    (TDSBaseDataObject(Symbol).ValueType.TypeKind = dstcFloat);
end;
{ @end $51F4D4 }

{ @routine $51F500 IsPointerData }
function IsPointerData(Symbol: TDSBaseObject): Boolean;
begin
  Result := (Symbol <> nil) and (Symbol.Category in [dscVariable, dscConstant]) and
    (TDSBaseDataObject(Symbol).ValueType <> nil) and
    (TDSBaseDataObject(Symbol).ValueType.TypeKind = dstcPointer);
end;
{ @end $51F500 }

{ @routine $51F52C IsBuiltinOrignType }
function IsBuiltinOrignType(Symbol: TDSBaseObject): Boolean;
begin
  Result := (Symbol <> nil) and (Symbol.Category = dscType) and
    ((TDSTypeBase(Symbol).TypeKind >= dstcPointer) or (TDSTypeBase(Symbol).TypeKind <= dstcBoolean));
end;
{ @end $51F52C }

function IsBuiltinOrignType(AName: AnsiString): Boolean;
begin
  Result := BuiltInOrignByName(AName) <> nil;
end;

{ @routine $51F558 BuiltInOrignTypePointer }
function BuiltInOrignTypePointer: TDSTypeBase;
begin
  Result := PointerType;
end;
{ @end $51F558 }

function BuiltInOrignTypeDWord: TDSTypeBase;
begin
  Result := LongWordType;
end;

{ @routine $51F560 BuiltInOrignTypeInteger }
function BuiltInOrignTypeInteger: TDSTypeBase;
begin
  Result := IntegerType;
end;
{ @end $51F560 }

{ @routine $51F568 BuiltInOrignTypeChar }
function BuiltInOrignTypeChar: TDSTypeBase;
begin
  Result := CharType;
end;
{ @end $51F568 }

function BuiltInOrignTypeByte: TDSTypeBase;
begin
  Result := ByteType;
end;

function BuiltInOrignTypeWord: TDSTypeBase;
begin
  Result := WordType;
end;

function BuiltInOrignTypeSmall: TDSTypeBase;
begin
  Result := SmallIntType;
end;

{ @routine $51F570 BuiltInOrignTypeString }
function BuiltInOrignTypeString: TDSTypeBase;
begin
  Result := StringType;
end;
{ @end $51F570 }

function BuiltInOrignTypeArray: TDSTypeBase;
begin
  Result := ArrayType;
end;

{ @routine $51F578 BuiltInOrignTypeBool }
function BuiltInOrignTypeBool: TDSTypeBase;
begin
  Result := BooleanType;
end;
{ @end $51F578 }

{ @routine $51F580 BuiltInOrignTypeFloat }
function BuiltInOrignTypeFloat: TDSTypeBase;
begin
  Result := FloatType;
end;
{ @end $51F580 }

{ @routine $51F588 BuiltInOrignByName }
function BuiltInOrignByName(const AName: AnsiString): TDSTypeBase;
begin
  Result := IntegerType;
  if SameText(Result.Name, AName) then Exit;
  Result := LongWordType;
  if SameText(Result.Name, AName) then Exit;
  Result := SmallIntType;
  if SameText(Result.Name, AName) then Exit;
  Result := WordType;
  if SameText(Result.Name, AName) then Exit;
  Result := FloatType;
  if SameText(Result.Name, AName) then Exit;
  Result := BooleanType;
  if SameText(Result.Name, AName) then Exit;
  Result := PointerType;
  if SameText(Result.Name, AName) then Exit;
  Result := CharType;
  if SameText(Result.Name, AName) then Exit;
  Result := ByteType;
  if SameText(Result.Name, AName) then Exit;
  Result := StringType;
  if SameText(Result.Name, AName) then Exit;
  Result := nil;
end;
{ @end $51F588 }

{ @routine $51F668 BuiltInOrignNearest }
function BuiltInOrignNearest(Size: Byte; Signed: Boolean; Kind: TDSTypeCategory): TDSTypeBase;
begin
  if Kind = dstcString then
  begin
    Result := StringType;
    Exit;
  end;
  if Kind = dstcPointer then
  begin
    Result := PointerType;
    Exit;
  end;
  if Kind = dstcBoolean then
  begin
    Result := BooleanType;
    Exit;
  end;
  if Kind = dstcFloat then
  begin
    Result := FloatType;
    Exit;
  end;
  if Kind <> dstcInteger then
  begin
    Result := nil;
    Exit;
  end;
  if Size <= 1 then
  begin
    if Signed then
      Result := CharType
    else
      Result := ByteType;
    Exit;
  end;
  if Size <= 2 then
  begin
    if Signed then
      Result := SmallIntType
    else
      Result := WordType;
    Exit;
  end;
  if Signed then
    Result := IntegerType
  else
    Result := LongWordType;
end;
{ @end $51F668 }

{ @routine $51F6D8 IsFuncSizeOperator }
function IsFuncSizeOperator(const AName: AnsiString): Boolean;
begin
  Result := SameText(AName, 'sizeof');
end;
{ @end $51F6D8 }

{ @routine $51F6F4 IsFuncPointerOperator }
function IsFuncPointerOperator(const AName: AnsiString): Boolean;
begin
  Result := SameText(AName, 'pointerof');
end;
{ @end $51F6F4 }

{ @routine $51F714 TDSTypeCompileBase_Create }
constructor TDSTypeCompileBase.Create(const AName: AnsiString;
  AFlags: TDSOptions; AParent: TDSBaseObject);
begin
  CompileContext := nil;
  Variables := TDSBaseObjectList.Create(Self, True);
  inherited Create(AName, AFlags, AParent);
end;
{ @end $51F714 }

{ @routine $51F778 TDSTypeCompileBase_CreateInitialize }
constructor TDSTypeCompileBase.CreateInitialize(const AName: AnsiString;
  AFlags: TDSOptions; AParent: TDSBaseObject; AReturnType: TDSTypeBase; Kind: TDSFunctionMode);
begin
  inherited CreateInitialize(AName, AFlags, AParent, AReturnType, 0, Kind);
end;
{ @end $51F778 }

{ @routine $51F7C8 TDSTypeCompileBase_Destroy }
destructor TDSTypeCompileBase.Destroy;
begin
  inherited Destroy;
  Variables.CleanFree;
  SetCodePointer(nil, 0);
end;
{ @end $51F7C8 }

{ @routine $51F804 TDSTypeCompileBase_BeginCompile }
function TDSTypeCompileBase.BeginCompile(AContext: TObject;
  const ASourceName: AnsiString): Boolean;
begin
  Result := False;
  if CompileContext = nil then
  begin
    SourceName := ASourceName;
    CompileContext := AContext;
    Result := True;
  end;
end;
{ @end $51F804 }

{ @routine $51F828 TDSTypeCompileBase_EndCompile }
procedure TDSTypeCompileBase.EndCompile;
begin
  CompileContext := nil;
end;
{ @end $51F828 }

{ @routine $51F830 TDSTypeCompileBase_CreateSubProgram }
function TDSTypeCompileBase.CreateSubProgram(const AName: AnsiString; AReturnType: TDSTypeBase;
  Kind: TDSFunctionMode): TDSTypeCompileBase;
begin
  Result := nil;
end;
{ @end $51F830 }

{ @routine $51F83C TDSTypeCompileBase_CreateConstant }
function TDSTypeCompileBase.CreateConstant(const AName: AnsiString; AFlags: TDSOptions;
  AType: TDSTypeBase; Value: Variant): TDSConstant;
begin
  Result := nil;
end;
{ @end $51F83C }

{ @routine $51F890 TDSTypeCompileBase_CreateArrayType }
function TDSTypeCompileBase.CreateArrayType(const AName: AnsiString;
  AFlags: TDSOptions; LowerBound, UpperBound: Integer;
  ElementType: TDSTypeBase): TDSTypeBase;
begin
  Result := nil;
end;
{ @end $51F890 }

{ @routine $51F89C TDSTypeCompileBase_CreateClassType }
function TDSTypeCompileBase.CreateClassType(const AName: AnsiString; AFlags: TDSOptions;
  Alignment: TDSTypePackedSize; BaseClass: TDSTypeBase): TDSTypeBase;
begin
  Result := nil;
end;
{ @end $51F89C }

{ @routine $51F8A8 TDSTypeCompileBase_SetCodePointer }
procedure TDSTypeCompileBase.SetCodePointer(Buffer: Pointer; Size: Integer);
var
  Previous: Cardinal;
  Applied: Boolean;
begin
  Previous := 0;
  Applied := False;
  if CodeBuffer <> nil then
    FreeCode(CodeBuffer, CodeSize);
  if (Buffer <> nil) and (Size > 0) then
  begin
    Previous := SetCodePermission(Buffer, Size, GetCodeExecReadWrite);
    Applied := Previous <> 0;
    if not Applied then
      Inc(gVirtualProtectFails);
  end;
  CodeBuffer := Buffer;
  CodeSize := Size;
  PreviousProtection := Previous;
  ProtectedCode := Applied;
end;
{ @end $51F8A8 }

{ @routine $51F904 TDSTypeCompileBase_OnCompileError }
procedure TDSTypeCompileBase.OnCompileError;
begin
  Flags := (Flags + [dsoCompileError]) - [dsoAddressClose, dsoSizeClose];
  SetCodePointer(nil, 0);
  Address := nil;
end;
{ @end $51F904 }

{ @routine $51F938 TDSTypeCompileBase_RemoveVariable }
procedure TDSTypeCompileBase.RemoveVariable(Item: TDSVariable);
begin
  Variables.Remove(Item);
end;
{ @end $51F938 }

{ @routine $51F944 TDSTypeCompileBase_AddVariable }
procedure TDSTypeCompileBase.AddVariable(Item: TDSVariable);
begin
  Variables.Add(Item);
end;
{ @end $51F944 }

{ @routine $51F950 TDSTypeCompileBase_EditClose }
procedure TDSTypeCompileBase.EditClose;
begin
  inherited EditClose;
end;
{ @end $51F950 }

function TDSTypeCompileBase.GetVariableIndex(Item: TDSVariable): Integer;
begin
  Result := Variables.IndexOf(Item);
end;

{ @routine $51F958 TDSTypeCompileBase_GetVariableByIndex }
function TDSTypeCompileBase.GetVariableByIndex(Index: Integer): TDSVariable;
begin
  if (Index < 0) or (Index >= GetVariablesCount) then
  begin
    Result := nil;
    Exit;
  end;
  Result := TDSVariable(Variables.Get(Index));
end;
{ @end $51F958 }

{ @routine $51F980 TDSTypeCompileBase_GetVariablesCount }
function TDSTypeCompileBase.GetVariablesCount: Integer;
begin
  Result := Variables.Count;
end;
{ @end $51F980 }

{ @routine $51F988 TDSTypeCompileBase_IsAssignable }
function TDSTypeCompileBase.IsAssignable(Other: TDSTypeBase): Boolean;
begin
  Result := False;
end;
{ @end $51F988 }

{ @routine $51F98C TDSTypeCompileBase_NotifyEvent }
procedure TDSTypeCompileBase.NotifyEvent(Event: TDSNotifyEvent; Symbol: TDSBaseObject);
begin
  if not (dsoDestroying in Flags) then
  begin
    if IsVariable(Symbol) then
      Variables.Remove(Symbol);
    inherited NotifyEvent(Event, Symbol);
  end;
end;
{ @end $51F98C }

{ @routine $51F9C0 TDSTypeCompileBase_SearchObject }
function TDSTypeCompileBase.SearchObject(const AName: AnsiString; Kind: TDSCategory;
  LocalOnly: Boolean): TDSBaseObject;
begin
  if Kind = dscError then
    Result := Variables.GetItemByName(AName, True)
  else if Kind = dscVariable then
    Result := Variables.GetItemByName(AName, True)
  else
    Result := nil;
  if Result = nil then
    Result := inherited SearchObject(AName, Kind, LocalOnly);
end;
{ @end $51F9C0 }

{ @routine $51FA14 TDSBaseObject_Create }
constructor TDSBaseObject.Create(const AName: AnsiString; AFlags: TDSOptions;
  AParent: TDSBaseObject);
begin
  if AName = '' then
    Name := 'unnamed' + IntToStr(TDSAddress(Self))
  else
    Name := AName;
  Flags := AFlags;
  Parent := AParent;
  Indirection := 0;
  inherited Create;
end;
{ @end $51FA14 }

{ @routine $51FACC TDSBaseObject_CreateInitialize }
constructor TDSBaseObject.CreateInitialize(const AName: AnsiString; AFlags: TDSOptions;
  AParent: TDSBaseObject);
begin
  Create(AName, AFlags, AParent);
end;
{ @end $51FACC }

{ @routine $51FB14 TDSBaseObject_Destroy }
destructor TDSBaseObject.Destroy;
begin
  inherited Destroy;
end;
{ @end $51FB14 }

{ @routine $51FB3C TDSBaseObject_BeforeDestruction }
procedure TDSBaseObject.BeforeDestruction;
begin
  Flags := Flags + [dsoDestroying];
  if Parent <> nil then
    Parent.NotifyEvent(dsneRemoveChild, Self);
  inherited BeforeDestruction;
end;
{ @end $51FB3C }

{ @routine $51FB6C TDSBaseObject_SetAddress }
function TDSBaseObject.SetAddress(Storage: TDSAddress): Boolean;
begin
  Result := not (dsoAddressClose in Flags);
  if Result then
  begin
    Address := Pointer(Storage);
    Flags := Flags + [dsoAddressClose];
  end;
end;
{ @end $51FB6C }

{ @routine $51FB98 TDSBaseObject_Category }
function TDSBaseObject.Category: TDSCategory;
begin
  Result := dscError;
end;
{ @end $51FB98 }

{ @routine $51FB9C TDSBaseObject_ToString }
function TDSBaseObject.ToString: AnsiString;
begin
  Result := '';
end;
{ @end $51FB9C }

{ @routine $51FBA8 TDSBaseObject_EditClose }
procedure TDSBaseObject.EditClose;
begin
  Flags := Flags + [dsoSizeClose];
end;
{ @end $51FBA8 }

{ @routine $51FBBC TDSBaseObject_GetLevel }
function TDSBaseObject.GetLevel: Integer;
begin
  if Parent <> nil then
    Result := Parent.GetLevel
  else
    Result := 0;
end;
{ @end $51FBBC }

{ @routine $51FBD0 TDSBaseObject_GetSize }
function TDSBaseObject.GetSize: Integer;
begin
  Result := 0;
end;
{ @end $51FBD0 }

{ @routine $51FBD4 TDSBaseObject_NotifyEvent }
procedure TDSBaseObject.NotifyEvent(Event: TDSNotifyEvent; Symbol: TDSBaseObject);
begin
  if not (dsoDestroying in Flags) and (Parent = Symbol) and (Event = dsneRemoveChild) then
    Parent := nil;
end;
{ @end $51FBD4 }

{ @routine $51FBF0 TDSBaseObject_SearchObject }
function TDSBaseObject.SearchObject(const AName: AnsiString; Kind: TDSCategory;
  LocalOnly: Boolean): TDSBaseObject;
begin
  if (Kind = Category) and SameText(AName, Name) then
    Result := Self
  else if (Parent <> nil) and not LocalOnly then
    Result := Parent.SearchObject(AName, Kind, False)
  else if Kind in [dscError, dscType] then
    Result := BuiltInOrignByName(AName)
  else
    Result := nil;
end;
{ @end $51FBF0 }

function TDSBaseObject.GetLocalConstByName(const AName: AnsiString): TDSConstant;
begin
  Result := TDSConstant(SearchObject(AName, dscConstant, True));
end;

{ @routine $51FC50 TDSBaseObject_GetLocalFuncByName }
function TDSBaseObject.GetLocalFuncByName(const AName: AnsiString): TDSFunction;
begin
  Result := TDSFunction(SearchObject(AName, dscProgram, True));
end;
{ @end $51FC50 }

{ @routine $51FC68 TDSBaseObject_GetLocalObjectByName }
function TDSBaseObject.GetLocalObjectByName(const AName: AnsiString): TDSBaseObject;
begin
  Result := SearchObject(AName, dscError, True);
end;
{ @end $51FC68 }

function TDSBaseObject.GetLocalTypeByName(const AName: AnsiString): TDSTypeBase;
begin
  Result := TDSTypeBase(SearchObject(AName, dscType, True));
end;

function TDSBaseObject.GetLocalVarByName(const AName: AnsiString): TDSVariable;
begin
  Result := TDSVariable(SearchObject(AName, dscVariable, True));
end;

{ @routine $51FC74 TDSBaseObject_GetConstByName }
function TDSBaseObject.GetConstByName(const AName: AnsiString): TDSConstant;
begin
  Result := TDSConstant(SearchObject(AName, dscConstant, False));
end;
{ @end $51FC74 }

{ @routine $51FC8C TDSBaseObject_GetFuncByName }
function TDSBaseObject.GetFuncByName(const Name: AnsiString): TDSFunction;
begin
  Result := TDSFunction(SearchObject(Name, dscProgram, False));
end;
{ @end $51FC8C }

{ @routine $51FCA4 TDSBaseObject_GetObjectByName }
function TDSBaseObject.GetObjectByName(const Name: AnsiString): TDSBaseObject;
begin
  Result := SearchObject(Name, dscError, False);
end;
{ @end $51FCA4 }

{ @routine $51FCB0 TDSBaseObject_GetTypeByName }
function TDSBaseObject.GetTypeByName(const Name: AnsiString): TDSTypeBase;
begin
  Result := TDSTypeBase(SearchObject(Name, dscType, False));
end;
{ @end $51FCB0 }

{ @routine $51FCC8 TDSBaseObject_GetVarByName }
function TDSBaseObject.GetVarByName(const AName: AnsiString): TDSVariable;
begin
  Result := TDSVariable(SearchObject(AName, dscVariable, False));
end;
{ @end $51FCC8 }

function TDSBaseObject.GetSizeByName(const AName: AnsiString): Integer;
var
  AType: TDSTypeBase;
begin
  AType := GetTypeByName(AName);
  if AType <> nil then
    Result := AType.GetSize
  else
    Result := 0;
end;

{ @routine $51FCE0 TDSBaseObject_AddError }
procedure TDSBaseObject.AddError(const MessageText: AnsiString;
  const Detail1, Detail2: AnsiString);
begin
  if Assigned(Parent) then
    Parent.AddError(MessageText, Detail1, Detail2);
end;
{ @end $51FCE0 }

{ @routine $51FCFC TDSBaseObjectList_CreateForOwner }
constructor TDSBaseObjectList.Create(AOwner: TDSBaseObject; ARestrictOwner: Boolean); // @identity CreateForOwner
begin
  RestrictOwner := ARestrictOwner;
  Owner := AOwner;
  inherited Create;
end;
{ @end $51FCFC }

{ @routine $51FD40 TDSBaseObjectList_GetIndexByName }
function TDSBaseObjectList.GetIndexByName(const AName: AnsiString): Integer;
var
  Index: Integer;
begin
  Result := -1;
  for Index := 0 to Count - 1 do
    if SameText(TDSBaseObject(List^[Index]).Name, AName) then
    begin
      Result := Index;
      Exit;
    end;
end;
{ @end $51FD40 }

{ @routine $51FD84 TDSBaseObjectList_GetItemByName }
function TDSBaseObjectList.GetItemByName(const AName: AnsiString; IncludeForeign: Boolean): TDSBaseObject;
var
  Index: Integer;
begin
  if IncludeForeign then
  begin
    for Index := Count - 1 downto 0 do
    begin
      Result := GetItemByIndex(Index);
      if SameText(Result.Name, AName) then
        Exit;
    end;
  end
  else
    for Index := Count - 1 downto 0 do
    begin
      Result := GetItemByIndex(Index);
      if (Result.Parent = Owner) and SameText(Result.Name, AName) then
        Exit;
    end;
  Result := nil;
end;
{ @end $51FD84 }

{ @routine $51FDF4 TDSBaseObjectList_GetItemByIndex }
function TDSBaseObjectList.GetItemByIndex(Index: Integer): TDSBaseObject;
begin
  if (Index >= 0) and (Index < Count) then
    Result := TDSBaseObject(List^[Index])
  else
    Result := nil;
end;
{ @end $51FDF4 }

{ @routine $51FE08 TDSBaseObjectList_SetItem }
procedure TDSBaseObjectList.SetItem(Index: Integer; Item: TDSBaseObject);
begin
  List^[Index] := Item;
end;
{ @end $51FE08 }

{ @routine $51FE10 TDSBaseObjectList_Clean }
procedure TDSBaseObjectList.Clean;
var
  Index: Integer;
  Item: TDSBaseObject;
begin
  if RestrictOwner then
    for Index := Count - 1 downto 0 do
    begin
      if (GetItemByIndex(Index) <> nil) and (GetItemByIndex(Index).Parent = Owner) then
      begin
        Item := GetItemByIndex(Index);
        SetItem(Index, nil);
        Item.Free;
      end;
    end
  else
    for Index := Count - 1 downto 0 do
    begin
      Item := GetItemByIndex(Index);
      SetItem(Index, nil);
      if Item <> nil then
        Item.Free;
    end;
  Clear;
end;
{ @end $51FE10 }

{ @routine $51FEA4 TDSTypeBase_Create }
constructor TDSTypeBase.Create(const AName: AnsiString; AFlags: TDSOptions;
  AParent: TDSBaseObject);
begin
  Overloads := TDSBaseObjectList.Create(Self, True);
  Functions := TDSBaseObjectList.Create(Self, True);
  Constants := TDSBaseObjectList.Create(Self, True);
  Types := TDSBaseObjectList.Create(Self, True);
  inherited Create(AName, AFlags, AParent);
end;
{ @end $51FEA4 }

{ @routine $51FF3C TDSTypeBase_CreateInitialize }
constructor TDSTypeBase.CreateInitialize(const AName: AnsiString; AFlags: TDSOptions;
  AParent: TDSBaseObject; ASize: Integer; ASigned: Boolean; AKind: TDSTypeCategory;
  ABaseType: TDSTypeBase);
begin
  BaseType := ABaseType;
  TypeKind := AKind;
  Signed := ASigned;
  StorageSize := ASize;
  inherited CreateInitialize(AName, AFlags, AParent);
end;
{ @end $51FF3C }

{ @routine $51FF98 TDSTypeBase_Destroy }
destructor TDSTypeBase.Destroy;
begin
  inherited Destroy;
  Constants.CleanFree;
  Types.CleanFree;
  Functions.CleanFree;
  Overloads.CleanFree;
end;
{ @end $51FF98 }

{ @routine $51FFE0 TDSTypeBase_Category }
function TDSTypeBase.Category: TDSCategory;
begin
  Result := dscType;
end;
{ @end $51FFE0 }

{ @routine $51FFE4 TDSTypeBase_GetSize }
function TDSTypeBase.GetSize: Integer;
begin
  if Indirection > 0 then
    Result := BuiltInOrignTypePointer.GetSize
  else
    Result := StorageSize;
end;
{ @end $51FFE4 }

{ @routine $51FFFC TDSTypeBase_ToString }
function TDSTypeBase.ToString: AnsiString;
begin
  Result := Name;
end;
{ @end $51FFFC }

{ @routine $520010 TDSTypeBase_IsAssignable }
function TDSTypeBase.IsAssignable(Other: TDSTypeBase): Boolean;
begin
  Result := Other = Self;
  if not Result then
    case TypeKind of
      dstcInteger, dstcFloat: Result := Other.TypeKind in [dstcInteger, dstcFloat];
      dstcString: Result := Other.TypeKind = dstcString;
      dstcBoolean: Result := Other.TypeKind = dstcBoolean;
      dstcPointer: Result := True;
    end;
end;
{ @end $520010 }

{ @routine $520050 TDSTypeBase_GetSpecialByIndex }
function TDSTypeBase.GetSpecialByIndex(Index: Integer): TDSFunction;
begin
  if (Index < 0) or (Index >= GetSpecialCount) then
    Result := nil
  else
    Result := TDSFunction(Overloads.Get(Index));
end;
{ @end $520050 }

{ @routine $520078 TDSTypeBase_GetSpecialCount }
function TDSTypeBase.GetSpecialCount: Integer;
begin
  Result := Overloads.Count;
end;
{ @end $520078 }

{ @routine $520080 TDSTypeBase_GetFuncIndex }
function TDSTypeBase.GetFuncIndex(Item: TDSFunction): Integer;
begin
  Result := Functions.IndexOf(Item);
end;
{ @end $520080 }

{ @routine $52008C TDSTypeBase_GetFuncByIndex }
function TDSTypeBase.GetFuncByIndex(Index: Integer): TDSFunction;
begin
  if (Index < 0) or (Index >= GetFuncCount) then
    Result := nil
  else
    Result := TDSFunction(Functions.Get(Index));
end;
{ @end $52008C }

{ @routine $5200B4 TDSTypeBase_GetFuncCount }
function TDSTypeBase.GetFuncCount: Integer;
begin
  Result := Functions.Count;
end;
{ @end $5200B4 }

function TDSTypeBase.GetFuncIndexByName(const AName: AnsiString): Integer;
begin
  Result := Functions.GetIndexByName(AName);
end;

{ @routine $5200BC TDSTypeBase_GetConstantIndex }
function TDSTypeBase.GetConstantIndex(Item: TDSConstant): Integer;
begin
  Result := Constants.IndexOf(Item);
end;
{ @end $5200BC }

{ @routine $5200C8 TDSTypeBase_GetConstantByIndex }
function TDSTypeBase.GetConstantByIndex(Index: Integer): TDSConstant;
begin
  if (Index < 0) or (Index >= GetConstantCount) then
    Result := nil
  else
    Result := TDSConstant(Constants.Get(Index));
end;
{ @end $5200C8 }

{ @routine $5200F0 TDSTypeBase_GetConstantCount }
function TDSTypeBase.GetConstantCount: Integer;
begin
  Result := Constants.Count;
end;
{ @end $5200F0 }

function TDSTypeBase.GetConstantIndexByName(const AName: AnsiString): Integer;
begin
  Result := Constants.GetIndexByName(AName);
end;

{ @routine $5200F8 TDSTypeBase_GetTypeIndex }
function TDSTypeBase.GetTypeIndex(Item: TDSTypeBase): Integer;
begin
  Result := Types.IndexOf(Item);
end;
{ @end $5200F8 }

{ @routine $520104 TDSTypeBase_GetTypeByIndex }
function TDSTypeBase.GetTypeByIndex(Index: Integer): TDSTypeBase;
begin
  if (Index < 0) or (Index >= GetTypeCount) then
    Result := nil
  else
    Result := TDSTypeBase(Types.Get(Index));
end;
{ @end $520104 }

{ @routine $52012C TDSTypeBase_GetTypeCount }
function TDSTypeBase.GetTypeCount: Integer;
begin
  Result := Types.Count;
end;
{ @end $52012C }

{ @routine $520134 TDSTypeBase_GetTypeIndexByName }
function TDSTypeBase.GetTypeIndexByName(const AName: AnsiString): Integer;
begin
  Result := Types.GetIndexByName(AName);
end;
{ @end $520134 }

{ @routine $520140 TDSTypeBase_NotifyEvent }
procedure TDSTypeBase.NotifyEvent(Event: TDSNotifyEvent; Symbol: TDSBaseObject);
begin
  if not (dsoDestroying in Flags) then
  begin
    if IsProgram(Symbol) then
    begin
      Functions.Remove(Symbol);
      Overloads.Remove(Symbol);
    end
    else if IsConst(Symbol) then
      Constants.Remove(Symbol)
    else if IsType(Symbol) then
      Types.Remove(Symbol);
    inherited NotifyEvent(Event, Symbol);
  end;
end;
{ @end $520140 }

{ @routine $5201AC TDSTypeBase_EditClose }
procedure TDSTypeBase.EditClose;
var
  Index: Integer;
begin
  if not (dsoSizeClose in Flags) then
  begin
    inherited EditClose;
    for Index := GetConstantCount - 1 downto 0 do
      GetConstantByIndex(Index).EditClose;
    for Index := GetTypeCount - 1 downto 0 do
      GetTypeByIndex(Index).EditClose;
    for Index := GetSpecialCount - 1 downto 0 do
      GetSpecialByIndex(Index).EditClose;
    for Index := GetFuncCount - 1 downto 0 do
      GetFuncByIndex(Index).EditClose;
  end;
end;
{ @end $5201AC }

{ @routine $520250 TDSTypeBase_SearchObject }
function TDSTypeBase.SearchObject(const AName: AnsiString; Kind: TDSCategory;
  LocalOnly: Boolean): TDSBaseObject;
begin
  if Kind = dscError then
  begin
    Result := Functions.GetItemByName(AName, True);
    if Result = nil then
      Result := Constants.GetItemByName(AName, True);
    if Result = nil then
      Result := Types.GetItemByName(AName, True);
  end
  else if Kind = dscProgram then
    Result := Functions.GetItemByName(AName, True)
  else if Kind = dscConstant then
    Result := Constants.GetItemByName(AName, True)
  else if Kind = dscType then
    Result := Types.GetItemByName(AName, True)
  else
    Result := nil;
  if Result = nil then
    Result := inherited SearchObject(AName, Kind, LocalOnly);
end;
{ @end $520250 }

{ @routine $5202EC TDSTypeBase_GetDefConstructor }
function TDSTypeBase.GetDefConstructor: TDSFunction;
begin
  Result := GetConstructorByName(Name);
end;
{ @end $5202EC }

{ @routine $5202F8 TDSTypeBase_GetDefDestructor }
function TDSTypeBase.GetDefDestructor: TDSFunction;
var
  I: Integer;
begin
  for I := GetSpecialCount - 1 downto 0 do
  begin
    Result := GetSpecialByIndex(I);
    if Result.FunctionKind = dsfmDestructor then Exit;
  end;
  Result := nil;
end;
{ @end $5202F8 }

{ @routine $520328 TDSTypeBase_GetConstructorByName }
function TDSTypeBase.GetConstructorByName(const AName: AnsiString): TDSFunction;
var
  I: Integer;
begin
  for I := GetSpecialCount - 1 downto 0 do
  begin
    Result := GetSpecialByIndex(I);
    if (Result.FunctionKind = dsfmConstructor) and SameText(AName, Result.Name) then Exit;
  end;
  Result := nil;
end;
{ @end $520328 }

{ @routine $520370 TDSTypeBase_GetDestructorByName }
function TDSTypeBase.GetDestructorByName(const AName: AnsiString): TDSFunction;
var
  Index: Integer;
begin
  for Index := GetSpecialCount - 1 downto 0 do
  begin
    Result := GetSpecialByIndex(Index);
    if (Result.FunctionKind = dsfmDestructor) and SameText(AName, Result.Name) then
      Exit;
  end;
  Result := nil;
end;
{ @end $520370 }

{ @routine $5203B8 TDSTypeBase_AddFunction }
procedure TDSTypeBase.AddFunction(Item: TDSFunction);
begin
  Functions.Add(Item);
end;
{ @end $5203B8 }

{ @routine $5203C4 TDSTypeBase_AddSpecial }
procedure TDSTypeBase.AddSpecial(Item: TDSFunction);
begin
  Overloads.Add(Item);
end;
{ @end $5203C4 }

{ @routine $5203D0 TDSTypeBase_AddConstant }
procedure TDSTypeBase.AddConstant(Item: TDSConstant);
begin
  Constants.Add(Item);
end;
{ @end $5203D0 }

{ @routine $5203DC TDSTypeBase_AddType }
procedure TDSTypeBase.AddType(Item: TDSTypeBase);
begin
  Types.Add(Item);
end;
{ @end $5203DC }

{ @routine $5203E8 TDSTypeBase_CleanConstants }
procedure TDSTypeBase.CleanConstants;
begin
  Constants.Clean;
end;
{ @end $5203E8 }

{ @routine $5203F4 TDSTypeBase_CleanTypes }
procedure TDSTypeBase.CleanTypes;
begin
  Types.Clean;
end;
{ @end $5203F4 }

{ @routine $520400 TDSTypeBase_CleanFunctions }
procedure TDSTypeBase.CleanFunctions;
begin
  Functions.Clean;
end;
{ @end $520400 }

{ @routine $52040C TDSTypeBase_CleanSpecials }
procedure TDSTypeBase.CleanSpecials;
begin
  Overloads.Clean;
end;
{ @end $52040C }

{ @routine $520418 TDSTypeBase_RemoveType }
function TDSTypeBase.RemoveType(Item: TDSTypeBase): Integer;
begin
  Result := Types.Remove(Item);
end;
{ @end $520418 }

{ @routine $520424 TDSTypeBase_RemoveConstant }
function TDSTypeBase.RemoveConstant(Item: TDSConstant): Integer;
begin
  Result := Constants.Remove(Item);
end;
{ @end $520424 }

{ @routine $520430 TDSTypeBase_RemoveFunction }
function TDSTypeBase.RemoveFunction(Item: TDSFunction): Integer;
begin
  Result := Functions.Remove(Item);
end;
{ @end $520430 }

{ @routine $52043C TDSTypeBase_RemoveSpecial }
function TDSTypeBase.RemoveSpecial(Item: TDSFunction): Integer;
begin
  Result := Overloads.Remove(Item);
end;
{ @end $52043C }

{ @routine $520448 TDSBaseDataObject_Create }
constructor TDSBaseDataObject.Create(const AName: AnsiString; AFlags: TDSOptions;
  AParent: TDSBaseObject);
begin
  inherited Create(AName, AFlags, AParent);
end;
{ @end $520448 }

{ @routine $52048C TDSBaseDataObject_CreateInitialize }
constructor TDSBaseDataObject.CreateInitialize(const AName: AnsiString; AFlags: TDSOptions;
  AParent: TDSBaseObject; AValueType: TDSTypeBase);
begin
  ValueType := AValueType;
  inherited CreateInitialize(AName, AFlags, AParent);
end;
{ @end $52048C }

{ @routine $5204D8 TDSBaseDataObject_GetSize }
function TDSBaseDataObject.GetSize: Integer;
begin
  if Indirection > 0 then
    Result := BuiltInOrignTypePointer.GetSize
  else if ValueType <> nil then
    Result := ValueType.GetSize
  else
    Result := 0;
end;
{ @end $5204D8 }

{ @routine $5204FC TDSBaseDataObject_ToString }
function TDSBaseDataObject.ToString: AnsiString;
begin
  if ValueType <> nil then
    Result := Name + ': ' + ValueType.ToString
  else
    Result := Name + ': void';
end;
{ @end $5204FC }

{ @routine $520590 TDSBaseDataObject_EditClose }
procedure TDSBaseDataObject.EditClose;
begin
  if not (dsoSizeClose in Flags) then
  begin
    inherited EditClose;
    if ValueType <> nil then
      ValueType.EditClose;
  end;
end;
{ @end $520590 }

{ @routine $5205B0 TDSConstant_Create }
constructor TDSConstant.Create(const AName: AnsiString; AFlags: TDSOptions;
  AParent: TDSBaseObject);
begin
  inherited Create(AName, AFlags, AParent);
  TextValue := '';
  PtrValue := 0;
end;
{ @end $5205B0 }

{ @routine $5205FC TDSConstant_CreateInitialize }
constructor TDSConstant.CreateInitialize(const AName: AnsiString;
  AFlags: TDSOptions; AParent: TDSBaseObject; AType: TDSTypeBase;
  const Value: Variant);
begin
  inherited CreateInitialize(AName, AFlags + [dsoConst], AParent, AType);
  IntegerValue := 0;
  FloatValue := 0;
  BooleanValue := False;
  PtrValue := 0;
  TextValue := Value;
  SavedValue := Value;
  if ValueType <> nil then
  begin
    if ValueType.TypeKind = dstcInteger then
    begin
      IntegerValue := Value;
      PtrValue := IntegerValue;
      FloatValue := IntegerValue;
      BooleanValue := IntegerValue <> 0;
    end
    else if ValueType.TypeKind = dstcPointer then
    begin
      PtrValue := Value;
      IntegerValue := Integer(PtrValue);
      FloatValue := IntegerValue;
      BooleanValue := PtrValue <> 0;
    end
    else if ValueType.TypeKind = dstcFloat then
    begin
      FloatValue := Value;
      IntegerValue := Round(FloatValue);
      BooleanValue := IntegerValue <> 0;
    end
    else if ValueType.TypeKind = dstcBoolean then
      BooleanValue := Value = True;
  end;
end;
{ @end $5205FC }

{ @routine $520724 TDSConstant_Destroy }
destructor TDSConstant.Destroy;
begin
  inherited Destroy;
end;
{ @end $520724 }

{ @routine $52074C TDSConstant_Category }
function TDSConstant.Category: TDSCategory;
begin
  Result := dscConstant;
end;
{ @end $52074C }

{ @routine $520750 TDSConstant_ToString }
function TDSConstant.ToString: AnsiString;
begin
  if ValueType <> nil then
    Result := 'const ' + Name + ' ' + TextValue + ': ' + ValueType.ToString
  else
    Result := 'const ' + Name + ' ' + TextValue;
end;
{ @end $520750 }

{ @routine $520808 TDSConstant_GetAsAddress }
function TDSConstant.GetAsAddress: TDSAddress;
begin
  if ValueType.TypeKind = dstcInteger then
    Result := TDSAddress(@IntegerValue)
  else if ValueType.TypeKind = dstcPointer then
    Result := TDSAddress(@PtrValue)
  else if ValueType.TypeKind = dstcFloat then
    Result := TDSAddress(@FloatValue)
  else if ValueType.TypeKind = dstcBoolean then
    Result := TDSAddress(@BooleanValue)
  else
    Result := TDSAddress(Pointer(TextValue));
end;
{ @end $520808 }

{ @routine $520830 TDSConstant_GetAsImmidiate }
function TDSConstant.GetAsImmidiate: TDSAddress;
begin
  if ValueType.TypeKind = dstcInteger then
    Result := IntegerValue
  else if ValueType.TypeKind = dstcPointer then
    Result := PtrValue
  else if ValueType.TypeKind = dstcFloat then
    Result := PInteger(@FloatValue)^
  else if ValueType.TypeKind = dstcBoolean then
    Result := Ord(BooleanValue)
  else
    Result := TDSAddress(Pointer(TextValue));
end;
{ @end $520830 }

{ @routine $52085C TDSConstant_GetAsImmFloat }
function TDSConstant.GetAsImmFloat: Integer;
begin
  Result := PInteger(@FloatValue)^;
end;
{ @end $52085C }

{ @scaffold TDSConstant_SetAsFloat }
procedure TDSConstant.SetAsFloat(const Value: Single);
var
  Converted: Variant;
begin
  Converted := Value;
  SetAsValue(Converted);
end;
{ @endscaffold TDSConstant_SetAsFloat }

{ @scaffold TDSConstant_SetAsInteger }
procedure TDSConstant.SetAsInteger(const Value: Integer);
var
  Converted: Variant;
begin
  Converted := Value;
  SetAsValue(Converted);
end;
{ @endscaffold TDSConstant_SetAsInteger }

{ @scaffold TDSConstant_SetAsBoolean }
procedure TDSConstant.SetAsBoolean(const Value: Boolean);
var
  Converted: Variant;
begin
  Converted := Value;
  SetAsValue(Converted);
end;
{ @endscaffold TDSConstant_SetAsBoolean }

{ @scaffold TDSConstant_SetAsString }
procedure TDSConstant.SetAsString(const Value: AnsiString);
var
  Converted: Variant;
begin
  Converted := Value;
  SetAsValue(Converted);
end;
{ @endscaffold TDSConstant_SetAsString }

procedure TDSConstant.SetAsPointer(const Value: PtrInt);
var
  Converted: Variant;
begin
  Converted := Value;
  SetAsValue(Converted);
end;

{ @routine $520864 TDSConstant_SetAsValue }
procedure TDSConstant.SetAsValue(const Value: Variant);
begin
  IntegerValue := 0;
  FloatValue := 0;
  BooleanValue := False;
  PtrValue := 0;
  TextValue := Value;
  SavedValue := Value;
  if ValueType <> nil then
  begin
    if ValueType.TypeKind = dstcInteger then
    begin
      IntegerValue := Value;
      PtrValue := IntegerValue;
      FloatValue := IntegerValue;
      BooleanValue := IntegerValue <> 0;
    end
    else if ValueType.TypeKind = dstcPointer then
    begin
      PtrValue := Value;
      IntegerValue := Integer(PtrValue);
      FloatValue := IntegerValue;
      BooleanValue := PtrValue <> 0;
    end
    else if ValueType.TypeKind = dstcFloat then
    begin
      FloatValue := Value;
      IntegerValue := Round(FloatValue);
      BooleanValue := IntegerValue <> 0;
    end
    else if ValueType.TypeKind = dstcBoolean then
      BooleanValue := Value = True;
  end;
end;
{ @end $520864 }

{ @routine $52093C TDSVariable_Create }
constructor TDSVariable.Create(const AName: AnsiString; AFlags: TDSOptions;
  AParent: TDSBaseObject);
begin
  inherited Create(AName, AFlags, AParent);
end;
{ @end $52093C }

{ @routine $520980 TDSVariable_CreateInitialize }
constructor TDSVariable.CreateInitialize(const AName: AnsiString; AFlags: TDSOptions;
  AParent: TDSBaseObject; AValueType: TDSTypeBase; AIndirection: Integer;
  AStorageLocation: TPoint);
begin
  inherited CreateInitialize(AName, AFlags, AParent, AValueType);
  StorageLocation := AStorageLocation;
  if dsoReference in Flags then
    Indirection := AIndirection + 1
  else
    Indirection := AIndirection;
end;
{ @end $520980 }

{ @routine $5209F8 TDSVariable_Destroy }
destructor TDSVariable.Destroy;
begin
  inherited Destroy;
end;
{ @end $5209F8 }

{ @routine $520A20 TDSVariable_Category }
function TDSVariable.Category: TDSCategory;
begin
  Result := dscVariable;
end;
{ @end $520A20 }

{ @routine $520A24 TDSVariable_ToString }
function TDSVariable.ToString: AnsiString;
begin
  if dsoReference in Flags then
    Result := 'var '
  else if dsoConst in Flags then
    Result := 'const '
  else
    Result := '';
  Result := Result + inherited ToString;
end;
{ @end $520A24 }

{ @routine $520AC4 TDSLabel_Create }
constructor TDSLabel.Create(const AName: AnsiString; AFlags: TDSOptions;
  AParent: TDSBaseObject);
begin
  AFlags := AFlags + [dsoConst];
  DefinedLabel := False;
  inherited Create(AName, AFlags, AParent);
end;
{ @end $520AC4 }

{ @routine $520B24 TDSLabel_CreateInitialize }
constructor TDSLabel.CreateInitialize(const AName: AnsiString; AFlags: TDSOptions;
  AParent: TDSBaseObject);
begin
  inherited CreateInitialize(AName, AFlags, AParent, 0, True, dstcVoid, nil);
end;
{ @end $520B24 }

{ @routine $520B70 TDSLabel_Category }
function TDSLabel.Category: TDSCategory;
begin
  Result := dscLabel;
end;
{ @end $520B70 }

{ @routine $520B74 TDSLabel_ToString }
function TDSLabel.ToString: AnsiString;
begin
  Result := 'Label ' + Name;
end;
{ @end $520B74 }

{ @routine $520B9C TDSLabel_DoSet }
function TDSLabel.DoSet: Boolean;
begin
  Result := False;
  if not DefinedLabel then
  begin
    DefinedLabel := True;
    Result := True;
  end;
end;
{ @end $520B9C }

{ @routine $520BB0 TDSLabel_EditClose }
procedure TDSLabel.EditClose;
begin
  inherited EditClose;
end;
{ @end $520BB0 }

{ @routine $520BB8 TDSFunction_Create }
constructor TDSFunction.Create(const AName: AnsiString; AFlags: TDSOptions;
  AParent: TDSBaseObject);
begin
  inherited Create(AName, AFlags, AParent);
  Arguments := TDSBaseObjectList.Create(Self, True);
end;
{ @end $520BB8 }

{ @routine $520C10 TDSFunction_CreateInitialize }
constructor TDSFunction.CreateInitialize(const AName: AnsiString; AFlags: TDSOptions;
  AParent: TDSBaseObject; AReturnType: TDSTypeBase; EntryPoint: TDSAddress;
  AKind: TDSFunctionMode);
begin
  ReturnType := AReturnType;
  FunctionKind := AKind;
  inherited CreateInitialize(AName, AFlags, AParent);
  if EntryPoint <> 0 then
    SetAddress(EntryPoint);
end;
{ @end $520C10 }

{ @routine $520C74 TDSFunction_Destroy }
destructor TDSFunction.Destroy;
begin
  Arguments.CleanFree;
  inherited Destroy;
end;
{ @end $520C74 }

{ @routine $520CA4 TDSFunction_NotifyEvent }
procedure TDSFunction.NotifyEvent(Event: TDSNotifyEvent; Symbol: TDSBaseObject);
begin
  if not (dsoDestroying in Flags) then
  begin
    if Symbol = ReturnType then
      ReturnType := nil
    else if IsVariable(Symbol) then
      Arguments.Remove(Symbol);
    inherited NotifyEvent(Event, Symbol);
  end;
end;
{ @end $520CA4 }

{ @routine $520CE4 TDSFunction_SearchObject }
function TDSFunction.SearchObject(const AName: AnsiString; Kind: TDSCategory;
  LocalOnly: Boolean): TDSBaseObject;
begin
  if Kind in [dscError, dscVariable] then
    Result := Arguments.GetItemByName(AName, True)
  else
    Result := nil;
  if Result = nil then
    Result := inherited SearchObject(AName, Kind, LocalOnly);
end;
{ @end $520CE4 }

{ @routine $520D28 TDSFunction_EditClose }
procedure TDSFunction.EditClose;
var
  Index: Integer;
begin
  if not (dsoSizeClose in Flags) then
  begin
    inherited EditClose;
    for Index := GetArgsCount - 1 downto 0 do
      GetArgByIndex(Index).EditClose;
    if ReturnType <> nil then
      ReturnType.EditClose;
  end;
end;
{ @end $520D28 }

{ @routine $520D6C TDSFunction_Category }
function TDSFunction.Category: TDSCategory;
begin
  Result := dscProgram;
end;
{ @end $520D6C }

{ @routine $520D70 TDSFunction_ToString }
function TDSFunction.ToString: AnsiString;
var
  Index: Integer;
begin
  Result := '(';
  for Index := 0 to GetArgsCount - 1 do
    if Index = GetArgsCount - 1 then
      Result := Result + GetArgByIndex(Index).ToString
    else
      Result := Result + GetArgByIndex(Index).ToString + ', ';
  Result := Result + ')';
  case FunctionKind of
    dsfmFunction: Result := 'function ' + Name + Result;
    dsfmProcedure: Result := 'procedure ' + Name + Result;
    dsfmConstructor: Result := 'constructor ' + Name + Result;
    dsfmDestructor: Result := 'destructor ' + Name + Result;
  end;
  if ReturnType <> nil then
    Result := Result + ':' + ReturnType.ToString;
end;
{ @end $520D70 }

{ @routine $520F58 TDSFunction_GetArgByIndex }
function TDSFunction.GetArgByIndex(Index: Integer): TDSVariable;
begin
  if (Index >= 0) and (Index < Arguments.Count) then
    Result := TDSVariable(Arguments.Get(Index))
  else
    Result := nil;
end;
{ @end $520F58 }

{ @routine $520F7C TDSFunction_GetArgByName }
function TDSFunction.GetArgByName(const AName: AnsiString): TDSVariable;
begin
  Result := TDSVariable(Arguments.GetItemByName(AName, True));
end;
{ @end $520F7C }

{ @routine $520F94 TDSFunction_GetArgsCount }
function TDSFunction.GetArgsCount: Integer;
begin
  Result := Arguments.Count;
end;
{ @end $520F94 }

{ @routine $520F9C TDSFunction_CreateVariable }
function TDSFunction.CreateVariable(const AName: AnsiString; AFlags: TDSOptions;
  AType: TDSTypeBase; AIndirection: Integer; Location: TPoint): TDSVariable;
var
  Item: TDSVariable;
begin
  Item := nil;
  if (AType <> nil) and not (dsoSizeClose in Flags) and
    ((AName = '') or (GetArgByName(AName) = nil)) then
  begin
    AFlags := (AFlags + [dsoArgument, dsoProgramStack]) - [dsoOptimization, dsoGlobal, dsoTemporary];
    Item := TDSVariable.CreateInitialize(AName, AFlags, Self, AType, AIndirection, Location);
    if Item <> nil then
      Arguments.Add(Item);
  end;
  Result := Item;
end;
{ @end $520F9C }

// @unit-initialization $5210C0
// @unit-finalization $52102C
initialization
{$IFDEF LINUX}
  SystemPageSize := LibcSysConf(_SC_PAGESIZE);
{$ELSE}
  GetSystemInfo(ScriptSystemInfo);
  SystemPageSize := ScriptSystemInfo.dwPageSize;
{$ENDIF}
  if SystemPageSize <= 0 then
    SystemPageSize := 4096;
  PointerType := TDSTypeBase.CreateInitialize('pointer', [dsoGlobal], nil,
    {$IFDEF CPUX86_64}SizeOf(Pointer){$ELSE}4{$ENDIF}, False, dstcPointer, nil);
  BooleanType := TDSTypeBase.CreateInitialize('boolean', [dsoGlobal], nil, 1, False, dstcBoolean, nil);
  CharType := TDSTypeBase.CreateInitialize('char', [dsoGlobal], nil, 1, True, dstcInteger, nil);
  ByteType := TDSTypeBase.CreateInitialize('byte', [dsoGlobal], nil, 1, False, dstcInteger, nil);
  SmallIntType := TDSTypeBase.CreateInitialize('smallint', [dsoGlobal], nil, 2, True, dstcInteger, nil);
  WordType := TDSTypeBase.CreateInitialize('word', [dsoGlobal], nil, 2, False, dstcInteger, nil);
  IntegerType := TDSTypeBase.CreateInitialize('integer', [dsoGlobal], nil, 4, True, dstcInteger, nil);
  LongWordType := TDSTypeBase.CreateInitialize('longword', [dsoGlobal], nil, 4, False, dstcInteger, nil);
  FloatType := TDSTypeBase.CreateInitialize('float', [dsoGlobal], nil, 4, True, dstcFloat, nil);
  StringType := TDSTypeString.CreateInitialize('string', [dsoGlobal], nil);
  PointerType.EditClose;
  BooleanType.EditClose;
  ByteType.EditClose;
  CharType.EditClose;
  SmallIntType.EditClose;
  WordType.EditClose;
  IntegerType.EditClose;
  LongWordType.EditClose;
  FloatType.EditClose;
  StringType.EditClose;

finalization
  PointerType.Free;
  BooleanType.Free;
  CharType.Free;
  ByteType.Free;
  SmallIntType.Free;
  WordType.Free;
  IntegerType.Free;
  LongWordType.Free;
  FloatType.Free;
  StringType.Free;



end.
