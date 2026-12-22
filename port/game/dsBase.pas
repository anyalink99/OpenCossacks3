unit dsBase;
{$I oc3.inc}

{ Script library symbol classes (native code 0x51F140..0x5212CC, VMTs 0x51EB58..0x51F094): base objects, symbol
  lists, data objects (constants, variables), types, labels, functions and the compile base of programs and
  classes, plus the built-in types. Ported from this repository's decomp/ recovery and the disassembly of
  decomp/game-g/cossacks.exe. Categories (virtual Sub_0051FB98): 0 none, 3 function, 4 variable, 5 constant,
  6 type, 7 label/parameter. Type kinds (TDSTypeBase.FKind): 1 pointer, 2 integer, 3 float, 4 string,
  5 boolean, 6 array, 7 class. Flags: 1 address set, 2 completed, 3 const, 4 var parameter, 15 destroying.
  Virtual methods keep their native slot order. Script objects are in-memory only (not streamed). }

interface

uses
  Windows, SysUtils, Types, Variants, OSWPersistentClasses, dsCommon;

type
  TDSFlags = set of 0..31;                       { 4-byte flag set }

  TDSTypeBase = class;
  TDSVariable = class;
  TDSFunction = class;

  { TDSBaseObject (VMT 0x51EC38, size $18) }
  TDSBaseObject = class(TObject)
  public
    FName: string;                               { 04 }
    FOwner: TDSBaseObject;                       { 08 }
    FTag: Integer;                               { 0C  indirection level }
    FFlags: TDSFlags;                            { 10 }
    FAddress: Pointer;                           { 14 }
    procedure Sub_0051FCE0(A, B, C: Pointer); virtual;                          { $00  forwarded to the owner }
    function Sub_0051FBBC: TObject; virtual;                                     { $04  owner's value }
    function Sub_0051FBD0: Integer; virtual;                                     { $08  data size }
    procedure Sub_0051FBD4(Code: Byte; Value: TDSBaseObject); virtual;           { $0C  notification }
    constructor Create(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject); virtual; { $10 0x51FA14 }
    function Sub_0051FB6C(Value: Pointer): Boolean; virtual;                     { $14  set address once }
    function Sub_0051FB98: Byte; virtual;                                        { $18  category }
    function Sub_0051FB9C: string; virtual;                                      { $1C  declaration text }
    procedure Sub_0051FBA8; virtual;                                             { $20  complete }
    function Sub_0051FBF0(const AName: string; Kind, Mode: Byte): TDSBaseObject; virtual; { $24  find }
    constructor Sub_0051FACC(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject);
    destructor Destroy; override;                                                { 0x51FB14 }
    procedure BeforeDestruction; override;                                       { 0x51FB3C }
    function Sub_0051FC50(const AName: string): TDSBaseObject;                   { function, local }
    function Sub_0051FC68(const AName: string): TDSBaseObject;                   { any, local }
    function Sub_0051FC74(const AName: string): TDSBaseObject;                   { constant }
    function Sub_0051FC8C(const AName: string): TDSBaseObject;                   { function }
    function Sub_0051FCA4(const AName: string): TDSBaseObject;                   { any }
    function Sub_0051FCB0(const AName: string): TDSTypeBase;                     { type }
    function Sub_0051FCC8(const AName: string): TDSBaseObject;                   { variable }
    { category / kind tests (unit routines of the same names, nil-safe) }
    function Sub_0051F21C: Boolean; inline;
    function Sub_0051F238: Boolean; inline;
    function Sub_0051F254: Boolean; inline;
    function Sub_0051F270: Boolean; inline;
    function Sub_0051F28C: Boolean; inline;
    function Sub_0051F2A8: Boolean; inline;
    function Sub_0051F2C8: Boolean; inline;
    function Sub_0051F2E8: Boolean; inline;
    function Sub_0051F30C: Boolean; inline;
    function Sub_0051F32C: Boolean; inline;
    function Sub_0051F34C: Boolean; inline;
    function Sub_0051F36C: Boolean; inline;
    function Sub_0051F38C: Boolean; inline;
    function Sub_0051F3AC: Boolean; inline;
    property Name: string read FName;
    property Owner: TDSBaseObject read FOwner;
    property Flags: TDSFlags read FFlags;
    property Address: Pointer read FAddress;
  end;

  { TDSBaseObjectList (VMT 0x51EB58, size $24) }
  TDSBaseObjectList = class(TDSList)
  public
    FOwnedOnly: Boolean;                         { 1C }
    FOwner: TDSBaseObject;                       { 20 }
    procedure Clean; override;                                                   { $4C 0x51FE10 }
    constructor Create(AOwner: TDSBaseObject; AOwnedOnly: Boolean); reintroduce; virtual; { $50 0x51FCFC }
    function Sub_0051FD40(const AName: string): Integer;                         { index of name }
    function Sub_0051FD84(const AName: string; AnyOwner: Boolean): TDSBaseObject; { find by name, last first }
    function Sub_0051FDF4(Index: Integer): TDSBaseObject;                        { item or nil }
    procedure Sub_0051FE08(Index: Integer; Item: TDSBaseObject);                 { raw store }
  end;

  { TDSBaseDataObject (VMT 0x51ECF4, size $1C) }
  TDSBaseDataObject = class(TDSBaseObject)
  public
    FDataType: TDSTypeBase;                      { 18 }
    function Sub_0051FBD0: Integer; override;                                    { 0x5204D8 }
    constructor Create(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject); override; { 0x520448 }
    function Sub_0051FB9C: string; override;                                     { 0x5204FC }
    procedure Sub_0051FBA8; override;                                            { 0x520590 }
    constructor Sub_0052048C(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject;
      ADataType: TDSTypeBase);
    property DataType: TDSTypeBase read FDataType;
  end;

  { TDSTypeBase (VMT 0x51ED7C, size $34) }
  TDSTypeBase = class(TDSBaseObject)
  public
    FFunctions: TDSBaseObjectList;               { 18 }
    FInitializers: TDSBaseObjectList;            { 1C }
    FConstants: TDSBaseObjectList;               { 20 }
    FTypes: TDSBaseObjectList;                   { 24 }
    FField28: Integer;                           { 28 }
    FKind: Byte;                                 { 2C }
    FField2D: Boolean;                           { 2D  signed }
    FField30: Integer;                           { 30  size }
    function Sub_0051FBD0: Integer; override;                                    { 0x51FFE4 }
    procedure Sub_0051FBD4(Code: Byte; Value: TDSBaseObject); override;          { 0x520140 }
    constructor Create(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject); override; { 0x51FEA4 }
    function Sub_0051FB98: Byte; override;                                       { 0x51FFE0 }
    function Sub_0051FB9C: string; override;                                     { 0x51FFFC }
    procedure Sub_0051FBA8; override;                                            { 0x5201AC }
    function Sub_0051FBF0(const AName: string; Kind, Mode: Byte): TDSBaseObject; override; { 0x520250 }
    function Sub_00520010(Other: TDSTypeBase): Boolean; virtual;                 { $28  assignment compatible }
    constructor Sub_0051FF3C(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject;
      ASize: Integer; ASigned: Byte; AKind: Byte; AField28: Integer);
    destructor Destroy; override;                                                { 0x51FF98 }
    function Sub_00520050(Index: Integer): TDSBaseObject;                        { initializer at }
    function Sub_00520078: Integer;                                              { initializer count }
    function Sub_00520080(Item: TDSBaseObject): Integer;                         { index of function }
    function Sub_0052008C(Index: Integer): TDSBaseObject;                        { function at }
    function Sub_005200B4: Integer;                                              { function count }
    function Sub_005200BC(Item: TDSBaseObject): Integer;                         { index of constant }
    function Sub_005200C8(Index: Integer): TDSBaseObject;                        { constant at }
    function Sub_005200F0: Integer;                                              { constant count }
    function Sub_005200F8(Item: TDSBaseObject): Integer;                         { index of type }
    function Sub_00520104(Index: Integer): TDSBaseObject;                        { type at }
    function Sub_0052012C: Integer;                                              { type count }
    function Sub_00520134(const AName: string): Integer;                         { index of type name }
    function Sub_005202EC: TDSFunction;                                          { constructor named like the type }
    function Sub_005202F8: TDSFunction;                                          { destructor }
    function Sub_00520328(const AName: string): TDSFunction;                     { constructor by name }
    function Sub_00520370(const AName: string): TDSFunction;                     { destructor by name }
    procedure Sub_005203B8(Item: TDSBaseObject);                                 { add function }
    procedure Sub_005203C4(Item: TDSBaseObject);                                 { add initializer }
    procedure Sub_005203D0(Item: TDSBaseObject);                                 { add constant }
    procedure Sub_005203DC(Item: TDSBaseObject);                                 { add type }
    procedure Sub_005203E8;                                                      { clean constants }
    procedure Sub_005203F4;                                                      { clean types }
    procedure Sub_00520400;                                                      { clean functions }
    procedure Sub_0052040C;                                                      { clean initializers }
    procedure Sub_00520418(Item: TDSBaseObject);                                 { remove type }
    procedure Sub_00520424(Item: TDSBaseObject);                                 { remove constant }
    procedure Sub_00520430(Item: TDSBaseObject);                                 { remove function }
    procedure Sub_0052043C(Item: TDSBaseObject);                                 { remove initializer }
  end;

  { TDSConstant (VMT 0x51EE24, size $40) }
  TDSConstant = class(TDSBaseDataObject)
  public
    FText: string;                               { 1C }
    FIntValue: Integer;                          { 20 }
    FBoolValue: Boolean;                         { 24 }
    FFloatValue: Single;                         { 28 }
    FValue: Variant;                             { 30 }
    constructor Create(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject); overload; override; { 0x5205B0 }
    function Sub_0051FB98: Byte; override;                                       { 0x52074C }
    function Sub_0051FB9C: string; override;                                     { 0x520750 }
    constructor Create(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject; ADataType: TDSTypeBase;
      const Value: Variant); overload;                                           { 0x5205FC }
    destructor Destroy; override;                                                { 0x520724 }
    function Sub_00520808: Pointer;                                              { address of the value }
    function Sub_00520830: PtrInt;                                               { raw value }
    function Sub_0052085C: Integer;                                              { raw float bits }
    procedure Sub_00520864(const Value: Variant);                                { set value }
  end;

  { TDSVariable (VMT 0x51EEC0, size $28) }
  TDSVariable = class(TDSBaseDataObject)
  public
    ReservVal: Cardinal;                         { 1C }
    Member1201: TPoint;                          { 20  caret }
    constructor Create(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject); overload; override; { 0x52093C }
    function Sub_0051FB98: Byte; override;                                       { 0x520A20 }
    function Sub_0051FB9C: string; override;                                     { 0x520A24 }
    constructor Create(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject; ADataType: TDSTypeBase;
      ALevel: Integer; const ACaret: TPoint); overload;                          { 0x520980 }
    constructor Create(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject; ADataType: TDSTypeBase;
      ALevel: Pointer; const ACaret: TPoint); overload;                          { same, level passed untyped }
    destructor Destroy; override;                                                { 0x5209F8 }
    property FCaret: TPoint read Member1201 write Member1201;
  end;

  { TDSLabel (VMT 0x51EF40, size $38) }
  TDSLabel = class(TDSTypeBase)
  public
    FUsed: Boolean;                              { 34 }
    constructor Create(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject); override; { 0x520AC4 }
    function Sub_0051FB98: Byte; override;                                       { 0x520B70 }
    function Sub_0051FB9C: string; override;                                     { 0x520B74 }
    procedure Sub_0051FBA8; override;                                            { 0x520BB0 }
    constructor Sub_00520B24(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject);
    function Sub_00520B9C: Boolean;                                              { mark used once }
  end;

  { TDSFunction (VMT 0x51EFE8, size $44) }
  TDSFunction = class(TDSLabel)
  public
    FParams: TDSBaseObjectList;                  { 38 }
    FResultType: TDSTypeBase;                    { 3C }
    FFuncKind: Byte;                             { 40  1 function, 2 procedure, 3 constructor, 4 destructor }
    procedure Sub_0051FBD4(Code: Byte; Value: TDSBaseObject); override;          { 0x520CA4 }
    constructor Create(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject); overload; override; { 0x520BB8 }
    function Sub_0051FB98: Byte; override;                                       { 0x520D6C }
    function Sub_0051FB9C: string; override;                                     { 0x520D70 }
    procedure Sub_0051FBA8; override;                                            { 0x520D28 }
    function Sub_0051FBF0(const AName: string; Kind, Mode: Byte): TDSBaseObject; override; { 0x520CE4 }
    function Sub_00520F9C(const AName: string; AFlags: TDSFlags; ADataType: TDSTypeBase; ALevel: Integer;
      const ACaret: TPoint): TDSBaseObject; virtual;                             { $2C  add parameter }
    constructor Create(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject; AResult: TDSTypeBase;
      AProc: Pointer; AKind: Byte); overload;                                    { 0x520C10 }
    destructor Destroy; override;                                                { 0x520C74 }
    function Sub_00520F58(Index: Integer): TDSBaseObject;                        { parameter at }
    function Sub_00520F7C(const AName: string): TDSBaseObject;                   { parameter by name }
    function Sub_00520F94: Integer;                                              { parameter count }
  end;

  { TDSTypeCompileBase (VMT 0x51F094, size $60): base of programs, program blocks and script classes }
  TDSTypeCompileBase = class(TDSFunction)
  public
    F44: string;                                 { 44  source text }
    F48: Pointer;                                { 48  compile info }
    F4C: Pointer;                                { 4C  code buffer }
    F50: TDSBaseObjectList;                      { 50  members }
    F54: Cardinal;                               { 54  previous page protection }
    F58: Boolean;                                { 58  protection applied }
    F5C: Integer;                                { 5C  code size }
    procedure Sub_0051FBD4(Code: Byte; Value: TDSBaseObject); override;          { 0x51F98C }
    constructor Create(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject); override; { 0x51F714 }
    procedure Sub_0051FBA8; override;                                            { 0x51F950 }
    function Sub_0051FBF0(const AName: string; Kind, Mode: Byte): TDSBaseObject; override; { 0x51F9C0 }
    function Sub_00520010(Other: TDSTypeBase): Boolean; override;                { 0x51F988 }
    procedure Sub_0051F938(Item: TDSBaseObject); virtual;                        { $30  remove member }
    procedure Sub_0051F944(Item: TDSBaseObject); virtual;                        { $34  add member }
    function Sub_0051F83C(const AName: string; AFlags: TDSFlags; ADataType: TDSTypeBase;
      Value: Variant): TDSBaseObject; virtual;                                   { $38 }
    function Sub_0051F890(const AName: string; A, Low, High: Integer;
      ElemType: TDSTypeBase): TDSTypeBase; virtual;                              { $3C  array type }
    function Sub_0051F89C(const AName: string; AFlags: TDSFlags; AKind: Byte;
      AAncestor: Integer): TDSTypeBase; virtual;                                 { $40  class type }
    function Sub_0051F830(const AName: string; AResult: TDSTypeBase; AKind: Byte): TDSBaseObject; virtual; { $44 }
    function Sub_0051F804(Info: Pointer; const Text: string): Boolean; virtual;  { $48  attach source }
    procedure Sub_0051F828; virtual;                                             { $4C  detach compile info }
    procedure Sub_0051F904; virtual;                                             { $50  reset compilation }
    procedure Sub_0051F8A8(Code: Pointer; Size: Integer); virtual;               { $54  install code }
    constructor Sub_0051F778(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject; AResult: TDSTypeBase;
      AKind: Byte);
    destructor Destroy; override;                                                { 0x51F7C8 }
    function Sub_0051F958(Index: Integer): TDSBaseObject;                        { member at }
    function Sub_0051F980: Integer;                                              { member count }
  end;

var
  G008F6130: Integer = 0;                        { code buffer errors }
  G00902F78: Integer;                            { page size }
  G00902F7C: TSystemInfo;
  G00902FA0: TDSTypeBase;                        { pointer }
  G00902FA4: TDSTypeBase;                        { boolean }
  G00902FA8: TDSTypeBase;                        { byte }
  G00902FAC: TDSTypeBase;                        { char }
  G00902FB0: TDSTypeBase;                        { smallint }
  G00902FB4: TDSTypeBase;                        { word }
  G00902FB8: TDSTypeBase;                        { integer }
  G00902FBC: TDSTypeBase;                        { longword }
  G00902FC0: TDSTypeBase;                        { string }
  G00902FC4: TDSTypeBase;                        { float }

function Sub_0051F140: Cardinal;
function Sub_0051F148(Buffer: Pointer; Size, Protection: Cardinal): Cardinal;
procedure Sub_0051F1A0(Buffer: Pointer; Size: Cardinal);
procedure Sub_0051F1C0(var Buffer: Pointer; NewSize: Integer; OldSize: Cardinal);
function Sub_0051F1E8(Obj: TDSBaseObject): Boolean;
function Sub_0051F21C(Obj: TDSBaseObject): Boolean;   { constant }
function Sub_0051F238(Obj: TDSBaseObject): Boolean;   { label / parameter }
function Sub_0051F254(Obj: TDSBaseObject): Boolean;   { variable }
function Sub_0051F270(Obj: TDSBaseObject): Boolean;   { variable or constant }
function Sub_0051F28C(Obj: TDSBaseObject): Boolean;   { type }
function Sub_0051F2A8(Obj: TDSBaseObject): Boolean;   { class type }
function Sub_0051F2C8(Obj: TDSBaseObject): Boolean;   { integer type }
function Sub_0051F2E8(Obj: TDSBaseObject): Boolean;   { number type }
function Sub_0051F30C(Obj: TDSBaseObject): Boolean;   { boolean type }
function Sub_0051F32C(Obj: TDSBaseObject): Boolean;   { string type }
function Sub_0051F34C(Obj: TDSBaseObject): Boolean;   { float type }
function Sub_0051F36C(Obj: TDSBaseObject): Boolean;   { array type }
function Sub_0051F38C(Obj: TDSBaseObject): Boolean;   { pointer type }
function Sub_0051F3AC(Obj: TDSBaseObject): Boolean;   { function }
function Sub_0051F3C8(Obj: TDSBaseObject): Boolean;   { value of array type }
function Sub_0051F3F4(Obj: TDSBaseObject): Boolean;   { value of class type }
function Sub_0051F420(Obj: TDSBaseObject): Boolean;   { value of string type }
function Sub_0051F44C(Obj: TDSBaseObject): Boolean;   { value of number type }
function Sub_0051F47C(Obj: TDSBaseObject): Boolean;   { value of boolean type }
function Sub_0051F4A8(Obj: TDSBaseObject): Boolean;   { value of integer type }
function Sub_0051F4D4(Obj: TDSBaseObject): Boolean;   { value of float type }
function Sub_0051F500(Obj: TDSBaseObject): Boolean;   { value of pointer type }
function Sub_0051F52C(Obj: TDSBaseObject): Boolean;   { simple type }
function Sub_0051F558: TDSTypeBase;                   { pointer }
function Sub_0051F560: TDSTypeBase;                   { integer }
function Sub_0051F568: TDSTypeBase;                   { char }
function Sub_0051F570: TDSTypeBase;                   { string }
function Sub_0051F578: TDSTypeBase;                   { boolean }
function Sub_0051F580: TDSTypeBase;                   { float }
function Sub_0051F588(const AName: string): TDSTypeBase;  { built-in type by name }
function Sub_0051F668(Size: Byte; Signed: Boolean; Kind: Byte): TDSTypeBase;
function Sub_0051F6D8(const S: string): Boolean;      { 'sizeof' }
function Sub_0051F6F4(const S: string): Boolean;      { 'pointerof' }

implementation

uses DSTypeString, D7FloatStr, D7StrUtils;

const
  cTypeFlags: TDSFlags = [8];                    { 0x5212D0 }

{ code buffers }

function Sub_0051F140: Cardinal;
begin
  Result := $40;
end;

function Sub_0051F148(Buffer: Pointer; Size, Protection: Cardinal): Cardinal;
begin
  Result := 0;
  if (Buffer <> nil) and (Size > 0) and (Protection <> 0) then
  begin
    if FlushInstructionCache(GetCurrentProcess, Buffer, Size) then
    begin
      if not VirtualProtect(Buffer, Size, Protection, @Result) then
      begin
        Inc(G008F6130);
        Sleep(0);
      end;
    end
    else
      Inc(G008F6130);
  end;
end;

procedure Sub_0051F1A0(Buffer: Pointer; Size: Cardinal);
begin
  FlushInstructionCache(GetCurrentProcess, Buffer, Size);
  FreeMem(Buffer);
end;

procedure Sub_0051F1C0(var Buffer: Pointer; NewSize: Integer; OldSize: Cardinal);
begin
  FlushInstructionCache(GetCurrentProcess, Buffer, OldSize);
  ReallocMem(Buffer, NewSize);
end;

{ tests }

function Sub_0051F1E8(Obj: TDSBaseObject): Boolean;
begin
  Result := False;
  if Obj <> nil then
  begin
    if Obj.Sub_0051FB98 = 6 then
      Result := TDSTypeBase(Obj).FField2D
    else if Obj.Sub_0051FB98 in [4, 5] then
      Result := TDSBaseDataObject(Obj).FDataType.FField2D;
  end;
end;

function Sub_0051F21C(Obj: TDSBaseObject): Boolean;
begin
  Result := (Obj <> nil) and (Obj.Sub_0051FB98 = 5);
end;

function Sub_0051F238(Obj: TDSBaseObject): Boolean;
begin
  Result := (Obj <> nil) and (Obj.Sub_0051FB98 = 7);
end;

function Sub_0051F254(Obj: TDSBaseObject): Boolean;
begin
  Result := (Obj <> nil) and (Obj.Sub_0051FB98 = 4);
end;

function Sub_0051F270(Obj: TDSBaseObject): Boolean;
begin
  Result := (Obj <> nil) and (Obj.Sub_0051FB98 in [4, 5]);
end;

function Sub_0051F28C(Obj: TDSBaseObject): Boolean;
begin
  Result := (Obj <> nil) and (Obj.Sub_0051FB98 = 6);
end;

function TypeKindIs(Obj: TDSBaseObject; Kind: Byte): Boolean; inline;
begin
  Result := (Obj <> nil) and (Obj.Sub_0051FB98 = 6) and (TDSTypeBase(Obj).FKind = Kind);
end;

function Sub_0051F2A8(Obj: TDSBaseObject): Boolean;
begin
  Result := TypeKindIs(Obj, 7);
end;

function Sub_0051F2C8(Obj: TDSBaseObject): Boolean;
begin
  Result := TypeKindIs(Obj, 2);
end;

function Sub_0051F2E8(Obj: TDSBaseObject): Boolean;
begin
  Result := (Obj <> nil) and (Obj.Sub_0051FB98 = 6) and (TDSTypeBase(Obj).FKind in [2, 3]);
end;

function Sub_0051F30C(Obj: TDSBaseObject): Boolean;
begin
  Result := TypeKindIs(Obj, 5);
end;

function Sub_0051F32C(Obj: TDSBaseObject): Boolean;
begin
  Result := TypeKindIs(Obj, 4);
end;

function Sub_0051F34C(Obj: TDSBaseObject): Boolean;
begin
  Result := TypeKindIs(Obj, 3);
end;

function Sub_0051F36C(Obj: TDSBaseObject): Boolean;
begin
  Result := TypeKindIs(Obj, 6);
end;

function Sub_0051F38C(Obj: TDSBaseObject): Boolean;
begin
  Result := TypeKindIs(Obj, 1);
end;

function Sub_0051F3AC(Obj: TDSBaseObject): Boolean;
begin
  Result := (Obj <> nil) and (Obj.Sub_0051FB98 = 3);
end;

function ValueKindIn(Obj: TDSBaseObject; Kinds: TDSFlags): Boolean; inline;
begin
  Result := (Obj <> nil) and (Obj.Sub_0051FB98 in [4, 5]) and (TDSBaseDataObject(Obj).FDataType <> nil) and
    (TDSBaseDataObject(Obj).FDataType.FKind in Kinds);
end;

function Sub_0051F3C8(Obj: TDSBaseObject): Boolean;
begin
  Result := ValueKindIn(Obj, [6]);
end;

function Sub_0051F3F4(Obj: TDSBaseObject): Boolean;
begin
  Result := ValueKindIn(Obj, [7]);
end;

function Sub_0051F420(Obj: TDSBaseObject): Boolean;
begin
  Result := ValueKindIn(Obj, [4]);
end;

function Sub_0051F44C(Obj: TDSBaseObject): Boolean;
begin
  Result := ValueKindIn(Obj, [2, 3]);
end;

function Sub_0051F47C(Obj: TDSBaseObject): Boolean;
begin
  Result := ValueKindIn(Obj, [5]);
end;

function Sub_0051F4A8(Obj: TDSBaseObject): Boolean;
begin
  Result := ValueKindIn(Obj, [2]);
end;

function Sub_0051F4D4(Obj: TDSBaseObject): Boolean;
begin
  Result := ValueKindIn(Obj, [3]);
end;

function Sub_0051F500(Obj: TDSBaseObject): Boolean;
begin
  Result := ValueKindIn(Obj, [1]);
end;

function Sub_0051F52C(Obj: TDSBaseObject): Boolean;
var
  K: Byte;
begin
  Result := False;
  if (Obj <> nil) and (Obj.Sub_0051FB98 = 6) then
  begin
    K := TDSTypeBase(Obj).FKind;
    Result := (K >= 1) or (K <= 5);              { native test: always true for a type }
  end;
end;

{ built-in types }

function Sub_0051F558: TDSTypeBase;
begin
  Result := G00902FA0;
end;

function Sub_0051F560: TDSTypeBase;
begin
  Result := G00902FB8;
end;

function Sub_0051F568: TDSTypeBase;
begin
  Result := G00902FAC;
end;

function Sub_0051F570: TDSTypeBase;
begin
  Result := G00902FC0;
end;

function Sub_0051F578: TDSTypeBase;
begin
  Result := G00902FA4;
end;

function Sub_0051F580: TDSTypeBase;
begin
  Result := G00902FC4;
end;

function Sub_0051F588(const AName: string): TDSTypeBase;
begin
  Result := G00902FB8; if D7SameText(Result.FName, AName) then Exit;
  Result := G00902FBC; if D7SameText(Result.FName, AName) then Exit;
  Result := G00902FB0; if D7SameText(Result.FName, AName) then Exit;
  Result := G00902FB4; if D7SameText(Result.FName, AName) then Exit;
  Result := G00902FC4; if D7SameText(Result.FName, AName) then Exit;
  Result := G00902FA4; if D7SameText(Result.FName, AName) then Exit;
  Result := G00902FA0; if D7SameText(Result.FName, AName) then Exit;
  Result := G00902FAC; if D7SameText(Result.FName, AName) then Exit;
  Result := G00902FA8; if D7SameText(Result.FName, AName) then Exit;
  Result := G00902FC0; if D7SameText(Result.FName, AName) then Exit;
  Result := nil;
end;

function Sub_0051F668(Size: Byte; Signed: Boolean; Kind: Byte): TDSTypeBase;
begin
  if Kind = 4 then Exit(G00902FC0);
  if Kind = 1 then Exit(G00902FA0);
  if Kind = 5 then Exit(G00902FA4);
  if Kind = 3 then Exit(G00902FC4);
  if Kind <> 2 then Exit(nil);
  if Size <= 1 then
  begin
    if Signed then Result := G00902FAC else Result := G00902FA8;
  end
  else if Size <= 2 then
  begin
    if Signed then Result := G00902FB0 else Result := G00902FB4;
  end
  else if Signed then
    Result := G00902FB8
  else
    Result := G00902FBC;
end;

function Sub_0051F6D8(const S: string): Boolean;
begin
  Result := D7SameText(S, 'sizeof');
end;

function Sub_0051F6F4(const S: string): Boolean;
begin
  Result := D7SameText(S, 'pointerof');
end;

{ TDSBaseObject }

procedure TDSBaseObject.Sub_0051FCE0(A, B, C: Pointer);
begin
  if FOwner <> nil then
    FOwner.Sub_0051FCE0(A, B, C);
end;

function TDSBaseObject.Sub_0051FBBC: TObject;
begin
  if FOwner <> nil then
    Result := FOwner.Sub_0051FBBC
  else
    Result := nil;
end;

function TDSBaseObject.Sub_0051FBD0: Integer;
begin
  Result := 0;
end;

procedure TDSBaseObject.Sub_0051FBD4(Code: Byte; Value: TDSBaseObject);
begin
  if not (15 in FFlags) and (Value = FOwner) and (Code = 0) then
    FOwner := nil;
end;

constructor TDSBaseObject.Create(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject);
begin
  if AName = '' then
    FName := 'unnamed' + IntToStr(PtrInt(Self))
  else
    FName := AName;
  FFlags := AFlags;
  FOwner := AOwner;
  FTag := 0;
  inherited Create;
end;

function TDSBaseObject.Sub_0051FB6C(Value: Pointer): Boolean;
begin
  Result := not (1 in FFlags);
  if Result then
  begin
    FAddress := Value;
    FFlags := FFlags + [1];
  end;
end;

function TDSBaseObject.Sub_0051FB98: Byte;
begin
  Result := 0;
end;

function TDSBaseObject.Sub_0051FB9C: string;
begin
  Result := '';
end;

procedure TDSBaseObject.Sub_0051FBA8;
begin
  FFlags := FFlags + [2];
end;

function TDSBaseObject.Sub_0051FBF0(const AName: string; Kind, Mode: Byte): TDSBaseObject;
begin
  if (Kind = Sub_0051FB98) and D7SameText(AName, FName) then
    Result := Self
  else if (FOwner <> nil) and (Mode = 0) then
    Result := FOwner.Sub_0051FBF0(AName, Kind, 0)
  else if Kind in [0, 6] then
    Result := Sub_0051F588(AName)
  else
    Result := nil;
end;

constructor TDSBaseObject.Sub_0051FACC(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject);
begin
  Create(AName, AFlags, AOwner);
end;

destructor TDSBaseObject.Destroy;
begin
  inherited Destroy;
end;

procedure TDSBaseObject.BeforeDestruction;
begin
  FFlags := FFlags + [15];
  if FOwner <> nil then
    FOwner.Sub_0051FBD4(0, Self);
  inherited BeforeDestruction;
end;

function TDSBaseObject.Sub_0051FC50(const AName: string): TDSBaseObject;
begin
  Result := Sub_0051FBF0(AName, 3, 1);
end;

function TDSBaseObject.Sub_0051FC68(const AName: string): TDSBaseObject;
begin
  Result := Sub_0051FBF0(AName, 0, 1);
end;

function TDSBaseObject.Sub_0051FC74(const AName: string): TDSBaseObject;
begin
  Result := Sub_0051FBF0(AName, 5, 0);
end;

function TDSBaseObject.Sub_0051FC8C(const AName: string): TDSBaseObject;
begin
  Result := Sub_0051FBF0(AName, 3, 0);
end;

function TDSBaseObject.Sub_0051FCA4(const AName: string): TDSBaseObject;
begin
  Result := Sub_0051FBF0(AName, 0, 0);
end;

function TDSBaseObject.Sub_0051FCB0(const AName: string): TDSTypeBase;
begin
  Result := TDSTypeBase(Sub_0051FBF0(AName, 6, 0));
end;

function TDSBaseObject.Sub_0051FCC8(const AName: string): TDSBaseObject;
begin
  Result := Sub_0051FBF0(AName, 4, 0);
end;

function TDSBaseObject.Sub_0051F21C: Boolean; begin Result := dsBase.Sub_0051F21C(Self); end;
function TDSBaseObject.Sub_0051F238: Boolean; begin Result := dsBase.Sub_0051F238(Self); end;
function TDSBaseObject.Sub_0051F254: Boolean; begin Result := dsBase.Sub_0051F254(Self); end;
function TDSBaseObject.Sub_0051F270: Boolean; begin Result := dsBase.Sub_0051F270(Self); end;
function TDSBaseObject.Sub_0051F28C: Boolean; begin Result := dsBase.Sub_0051F28C(Self); end;
function TDSBaseObject.Sub_0051F2A8: Boolean; begin Result := dsBase.Sub_0051F2A8(Self); end;
function TDSBaseObject.Sub_0051F2C8: Boolean; begin Result := dsBase.Sub_0051F2C8(Self); end;
function TDSBaseObject.Sub_0051F2E8: Boolean; begin Result := dsBase.Sub_0051F2E8(Self); end;
function TDSBaseObject.Sub_0051F30C: Boolean; begin Result := dsBase.Sub_0051F30C(Self); end;
function TDSBaseObject.Sub_0051F32C: Boolean; begin Result := dsBase.Sub_0051F32C(Self); end;
function TDSBaseObject.Sub_0051F34C: Boolean; begin Result := dsBase.Sub_0051F34C(Self); end;
function TDSBaseObject.Sub_0051F36C: Boolean; begin Result := dsBase.Sub_0051F36C(Self); end;
function TDSBaseObject.Sub_0051F38C: Boolean; begin Result := dsBase.Sub_0051F38C(Self); end;
function TDSBaseObject.Sub_0051F3AC: Boolean; begin Result := dsBase.Sub_0051F3AC(Self); end;

{ TDSBaseObjectList }

constructor TDSBaseObjectList.Create(AOwner: TDSBaseObject; AOwnedOnly: Boolean);
begin
  FOwnedOnly := AOwnedOnly;
  FOwner := AOwner;
  inherited Create;
end;

function TDSBaseObjectList.Sub_0051FD40(const AName: string): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to Count - 1 do
    if D7SameText(TDSBaseObject(List^[I]).FName, AName) then
    begin
      Result := I;
      Break;
    end;
end;

function TDSBaseObjectList.Sub_0051FD84(const AName: string; AnyOwner: Boolean): TDSBaseObject;
var
  I: Integer;
begin
  if AnyOwner then
  begin
    for I := Count - 1 downto 0 do
    begin
      Result := Sub_0051FDF4(I);
      if D7SameText(Result.FName, AName) then
        Exit;
    end;
  end
  else
    for I := Count - 1 downto 0 do
    begin
      Result := Sub_0051FDF4(I);
      if (Result.FOwner = FOwner) and D7SameText(Result.FName, AName) then
        Exit;
    end;
  Result := nil;
end;

function TDSBaseObjectList.Sub_0051FDF4(Index: Integer): TDSBaseObject;
begin
  if (Index >= 0) and (Index < Count) then
    Result := TDSBaseObject(List^[Index])
  else
    Result := nil;
end;

procedure TDSBaseObjectList.Sub_0051FE08(Index: Integer; Item: TDSBaseObject);
begin
  List^[Index] := Item;
end;

procedure TDSBaseObjectList.Clean;
var
  I: Integer;
  O: TDSBaseObject;
begin
  if FOwnedOnly then
  begin
    for I := Count - 1 downto 0 do
      if (Sub_0051FDF4(I) <> nil) and (Sub_0051FDF4(I).FOwner = FOwner) then
      begin
        O := Sub_0051FDF4(I);
        Sub_0051FE08(I, nil);
        O.Free;
      end;
  end
  else
    for I := Count - 1 downto 0 do
    begin
      O := Sub_0051FDF4(I);
      Sub_0051FE08(I, nil);
      if O <> nil then
        O.Free;
    end;
  Clear;
end;

{ TDSBaseDataObject }

function TDSBaseDataObject.Sub_0051FBD0: Integer;
begin
  if FTag > 0 then
    Result := Sub_0051F558.Sub_0051FBD0
  else if FDataType <> nil then
    Result := FDataType.Sub_0051FBD0
  else
    Result := 0;
end;

constructor TDSBaseDataObject.Create(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject);
begin
  inherited Create(AName, AFlags, AOwner);
end;

function TDSBaseDataObject.Sub_0051FB9C: string;
begin
  if FDataType <> nil then
    Result := FName + ': ' + FDataType.Sub_0051FB9C
  else
    Result := FName + ': void';
end;

procedure TDSBaseDataObject.Sub_0051FBA8;
begin
  if not (2 in FFlags) then
  begin
    inherited Sub_0051FBA8;
    if FDataType <> nil then
      FDataType.Sub_0051FBA8;
  end;
end;

constructor TDSBaseDataObject.Sub_0052048C(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject;
  ADataType: TDSTypeBase);
begin
  FDataType := ADataType;
  Sub_0051FACC(AName, AFlags, AOwner);
end;

{ TDSTypeBase }

function TDSTypeBase.Sub_0051FBD0: Integer;
begin
  if FTag > 0 then
    Result := Sub_0051F558.Sub_0051FBD0
  else
    Result := FField30;
end;

procedure TDSTypeBase.Sub_0051FBD4(Code: Byte; Value: TDSBaseObject);
begin
  if 15 in FFlags then
    Exit;
  if dsBase.Sub_0051F3AC(Value) then
  begin
    FFunctions.Sub_0089E038(Value);
    FInitializers.Sub_0089E038(Value);
  end
  else if dsBase.Sub_0051F21C(Value) then
    FConstants.Sub_0089E038(Value)
  else if dsBase.Sub_0051F28C(Value) then
    FTypes.Sub_0089E038(Value);
  inherited Sub_0051FBD4(Code, Value);
end;

constructor TDSTypeBase.Create(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject);
begin
  FInitializers := TDSBaseObjectList.Create(Self, True);
  FFunctions := TDSBaseObjectList.Create(Self, True);
  FConstants := TDSBaseObjectList.Create(Self, True);
  FTypes := TDSBaseObjectList.Create(Self, True);
  inherited Create(AName, AFlags, AOwner);
end;

function TDSTypeBase.Sub_0051FB98: Byte;
begin
  Result := 6;
end;

function TDSTypeBase.Sub_0051FB9C: string;
begin
  Result := FName;
end;

procedure TDSTypeBase.Sub_0051FBA8;
var
  I: Integer;
begin
  if 2 in FFlags then
    Exit;
  inherited Sub_0051FBA8;
  for I := Sub_005200F0 - 1 downto 0 do
    Sub_005200C8(I).Sub_0051FBA8;
  for I := Sub_0052012C - 1 downto 0 do
    Sub_00520104(I).Sub_0051FBA8;
  for I := Sub_00520078 - 1 downto 0 do
    Sub_00520050(I).Sub_0051FBA8;
  for I := Sub_005200B4 - 1 downto 0 do
    Sub_0052008C(I).Sub_0051FBA8;
end;

function TDSTypeBase.Sub_0051FBF0(const AName: string; Kind, Mode: Byte): TDSBaseObject;
begin
  if Kind = 0 then
  begin
    Result := FFunctions.Sub_0051FD84(AName, True);
    if Result = nil then
      Result := FConstants.Sub_0051FD84(AName, True);
    if Result = nil then
      Result := FTypes.Sub_0051FD84(AName, True);
  end
  else if Kind = 3 then
    Result := FFunctions.Sub_0051FD84(AName, True)
  else if Kind = 5 then
    Result := FConstants.Sub_0051FD84(AName, True)
  else if Kind = 6 then
    Result := FTypes.Sub_0051FD84(AName, True)
  else
    Result := nil;
  if Result = nil then
    Result := inherited Sub_0051FBF0(AName, Kind, Mode);
end;

function TDSTypeBase.Sub_00520010(Other: TDSTypeBase): Boolean;
begin
  Result := Self = Other;
  if Result then
    Exit;
  case FKind of
    1: Result := True;
    2, 3: Result := Other.FKind in [2, 3];
    4: Result := Other.FKind = 4;
    5: Result := Other.FKind = 5;
  end;
end;

constructor TDSTypeBase.Sub_0051FF3C(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject;
  ASize: Integer; ASigned: Byte; AKind: Byte; AField28: Integer);
begin
  FField28 := AField28;
  FKind := AKind;
  FField2D := Boolean(ASigned);
  FField30 := ASize;
  Sub_0051FACC(AName, AFlags, AOwner);
end;

destructor TDSTypeBase.Destroy;
begin
  inherited Destroy;
  FConstants.Sub_0089E1B4;
  FTypes.Sub_0089E1B4;
  FFunctions.Sub_0089E1B4;
  FInitializers.Sub_0089E1B4;
end;

function TDSTypeBase.Sub_00520050(Index: Integer): TDSBaseObject;
begin
  if (Index < 0) or (Index >= Sub_00520078) then
    Result := nil
  else
    Result := TDSBaseObject(FInitializers.Sub_0089DF30(Index));
end;

function TDSTypeBase.Sub_00520078: Integer;
begin
  Result := FInitializers.Count;
end;

function TDSTypeBase.Sub_00520080(Item: TDSBaseObject): Integer;
begin
  Result := FFunctions.Sub_0089DF38(Item);
end;

function TDSTypeBase.Sub_0052008C(Index: Integer): TDSBaseObject;
begin
  if (Index < 0) or (Index >= Sub_005200B4) then
    Result := nil
  else
    Result := TDSBaseObject(FFunctions.Sub_0089DF30(Index));
end;

function TDSTypeBase.Sub_005200B4: Integer;
begin
  Result := FFunctions.Count;
end;

function TDSTypeBase.Sub_005200BC(Item: TDSBaseObject): Integer;
begin
  Result := FConstants.Sub_0089DF38(Item);
end;

function TDSTypeBase.Sub_005200C8(Index: Integer): TDSBaseObject;
begin
  if (Index < 0) or (Index >= Sub_005200F0) then
    Result := nil
  else
    Result := TDSBaseObject(FConstants.Sub_0089DF30(Index));
end;

function TDSTypeBase.Sub_005200F0: Integer;
begin
  Result := FConstants.Count;
end;

function TDSTypeBase.Sub_005200F8(Item: TDSBaseObject): Integer;
begin
  Result := FTypes.Sub_0089DF38(Item);
end;

function TDSTypeBase.Sub_00520104(Index: Integer): TDSBaseObject;
begin
  if (Index < 0) or (Index >= Sub_0052012C) then
    Result := nil
  else
    Result := TDSBaseObject(FTypes.Sub_0089DF30(Index));
end;

function TDSTypeBase.Sub_0052012C: Integer;
begin
  Result := FTypes.Count;
end;

function TDSTypeBase.Sub_00520134(const AName: string): Integer;
begin
  Result := FTypes.Sub_0051FD40(AName);
end;

function TDSTypeBase.Sub_005202EC: TDSFunction;
begin
  Result := Sub_00520328(FName);
end;

function TDSTypeBase.Sub_005202F8: TDSFunction;
var
  I: Integer;
begin
  for I := Sub_00520078 - 1 downto 0 do
  begin
    Result := TDSFunction(Sub_00520050(I));
    if Result.FFuncKind = 4 then
      Exit;
  end;
  Result := nil;
end;

function TDSTypeBase.Sub_00520328(const AName: string): TDSFunction;
var
  I: Integer;
begin
  for I := Sub_00520078 - 1 downto 0 do
  begin
    Result := TDSFunction(Sub_00520050(I));
    if (Result.FFuncKind = 3) and D7SameText(AName, Result.FName) then
      Exit;
  end;
  Result := nil;
end;

function TDSTypeBase.Sub_00520370(const AName: string): TDSFunction;
var
  I: Integer;
begin
  for I := Sub_00520078 - 1 downto 0 do
  begin
    Result := TDSFunction(Sub_00520050(I));
    if (Result.FFuncKind = 4) and D7SameText(AName, Result.FName) then
      Exit;
  end;
  Result := nil;
end;

procedure TDSTypeBase.Sub_005203B8(Item: TDSBaseObject); begin FFunctions.Sub_0089DD90(Item); end;
procedure TDSTypeBase.Sub_005203C4(Item: TDSBaseObject); begin FInitializers.Sub_0089DD90(Item); end;
procedure TDSTypeBase.Sub_005203D0(Item: TDSBaseObject); begin FConstants.Sub_0089DD90(Item); end;
procedure TDSTypeBase.Sub_005203DC(Item: TDSBaseObject); begin FTypes.Sub_0089DD90(Item); end;
procedure TDSTypeBase.Sub_005203E8; begin FConstants.Clean; end;
procedure TDSTypeBase.Sub_005203F4; begin FTypes.Clean; end;
procedure TDSTypeBase.Sub_00520400; begin FFunctions.Clean; end;
procedure TDSTypeBase.Sub_0052040C; begin FInitializers.Clean; end;
procedure TDSTypeBase.Sub_00520418(Item: TDSBaseObject); begin FTypes.Sub_0089E038(Item); end;
procedure TDSTypeBase.Sub_00520424(Item: TDSBaseObject); begin FConstants.Sub_0089E038(Item); end;
procedure TDSTypeBase.Sub_00520430(Item: TDSBaseObject); begin FFunctions.Sub_0089E038(Item); end;
procedure TDSTypeBase.Sub_0052043C(Item: TDSBaseObject); begin FInitializers.Sub_0089E038(Item); end;

{ TDSConstant }

constructor TDSConstant.Create(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject);
begin
  inherited Create(AName, AFlags, AOwner);
  FText := '';
end;

function TDSConstant.Sub_0051FB98: Byte;
begin
  Result := 5;
end;

function TDSConstant.Sub_0051FB9C: string;
begin
  if FDataType <> nil then
    Result := 'const ' + FName + ' ' + FText + ': ' + FDataType.Sub_0051FB9C
  else
    Result := 'const ' + FName + ' ' + FText;
end;

constructor TDSConstant.Create(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject;
  ADataType: TDSTypeBase; const Value: Variant);
begin
  Sub_0052048C(AName, AFlags + [3], AOwner, ADataType);
  Sub_00520864(Value);
end;

destructor TDSConstant.Destroy;
begin
  inherited Destroy;
end;

function TDSConstant.Sub_00520808: Pointer;
begin
  case FDataType.FKind of
    2: Result := @FIntValue;
    3: Result := @FFloatValue;
    5: Result := @FBoolValue;
  else
    Result := Pointer(FText);
  end;
end;

function TDSConstant.Sub_00520830: PtrInt;
begin
  case FDataType.FKind of
    2: Result := FIntValue;
    3: Result := PInteger(@FFloatValue)^;
    5: Result := Ord(FBoolValue);
  else
    Result := PtrInt(Pointer(FText));
  end;
end;

function TDSConstant.Sub_0052085C: Integer;
begin
  Result := PInteger(@FFloatValue)^;
end;

{ Variants.@VarToLStr (0x41D16C) for the text of a constant: Single and Double go through Delphi 7's FloatToStr
  (0x41D263 / 0x41D284 call 0x40EA70), FPC's conversion writes other digits ('0.0000199999994947575' for
  '1.99999994947575E-5') }
function VarText(const V: Variant): string;
begin
  case VarType(V) of
    varSingle, varDouble: Result := D7FloatToStr(Extended(V));
  else
    Result := V;
  end;
end;

{ 0x520864; the constructor 0x5205FC runs the same body inline }
procedure TDSConstant.Sub_00520864(const Value: Variant);
var
  E: Extended;
begin
  FIntValue := 0;
  FFloatValue := 0;
  FBoolValue := False;
  FText := VarText(Value);
  FValue := Value;
  case FDataType.FKind of
    2:
      begin
        FIntValue := Value;
        FFloatValue := FIntValue;
        FBoolValue := FIntValue <> 0;
      end;
    3:
      begin
        E := Value;
        FFloatValue := E;
        FIntValue := Round(FFloatValue);
        FBoolValue := FIntValue <> 0;
      end;
    5:
      FBoolValue := Value = Variant(True);
  end;
end;

{ TDSVariable }

constructor TDSVariable.Create(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject);
begin
  inherited Create(AName, AFlags, AOwner);
end;

function TDSVariable.Sub_0051FB98: Byte;
begin
  Result := 4;
end;

function TDSVariable.Sub_0051FB9C: string;
begin
  if 4 in FFlags then
    Result := 'var '
  else if 3 in FFlags then
    Result := 'const '
  else
    Result := '';
  Result := Result + inherited Sub_0051FB9C;
end;

constructor TDSVariable.Create(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject;
  ADataType: TDSTypeBase; ALevel: Integer; const ACaret: TPoint);
var
  P: TPoint;
begin
  P := ACaret;
  Sub_0052048C(AName, AFlags, AOwner, ADataType);
  Member1201 := P;
  if 4 in FFlags then
    FTag := ALevel + 1
  else
    FTag := ALevel;
end;

constructor TDSVariable.Create(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject;
  ADataType: TDSTypeBase; ALevel: Pointer; const ACaret: TPoint);
begin
  Create(AName, AFlags, AOwner, ADataType, Integer(PtrInt(ALevel)), ACaret);
end;

destructor TDSVariable.Destroy;
begin
  inherited Destroy;
end;

{ TDSLabel }

constructor TDSLabel.Create(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject);
begin
  FUsed := False;
  inherited Create(AName, AFlags + [3], AOwner);
end;

function TDSLabel.Sub_0051FB98: Byte;
begin
  Result := 7;
end;

function TDSLabel.Sub_0051FB9C: string;
begin
  Result := 'Label ' + FName;
end;

procedure TDSLabel.Sub_0051FBA8;
begin
  inherited Sub_0051FBA8;
end;

constructor TDSLabel.Sub_00520B24(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject);
begin
  Sub_0051FF3C(AName, AFlags, AOwner, 0, 1, 0, 0);
end;

function TDSLabel.Sub_00520B9C: Boolean;
begin
  Result := False;
  if not FUsed then
  begin
    FUsed := True;
    Result := True;
  end;
end;

{ TDSFunction }

procedure TDSFunction.Sub_0051FBD4(Code: Byte; Value: TDSBaseObject);
begin
  if 15 in FFlags then
    Exit;
  if Value = FResultType then
    FResultType := nil
  else if dsBase.Sub_0051F254(Value) then
    FParams.Sub_0089E038(Value);
  inherited Sub_0051FBD4(Code, Value);
end;

constructor TDSFunction.Create(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject);
begin
  inherited Create(AName, AFlags, AOwner);
  FParams := TDSBaseObjectList.Create(Self, True);
end;

function TDSFunction.Sub_0051FB98: Byte;
begin
  Result := 3;
end;

function TDSFunction.Sub_0051FB9C: string;
var
  I: Integer;
begin
  Result := '(';
  for I := 0 to Sub_00520F94 - 1 do
    if I = Sub_00520F94 - 1 then
      Result := Result + Sub_00520F58(I).Sub_0051FB9C
    else
      Result := Result + Sub_00520F58(I).Sub_0051FB9C + ', ';
  Result := Result + ')';
  case FFuncKind of
    1: Result := 'function ' + FName + Result;
    2: Result := 'procedure ' + FName + Result;
    3: Result := 'constructor ' + FName + Result;
    4: Result := 'destructor ' + FName + Result;
  end;
  if FResultType <> nil then
    Result := Result + ':' + FResultType.Sub_0051FB9C;
end;

procedure TDSFunction.Sub_0051FBA8;
var
  I: Integer;
begin
  if 2 in FFlags then
    Exit;
  inherited Sub_0051FBA8;
  for I := Sub_00520F94 - 1 downto 0 do
    Sub_00520F58(I).Sub_0051FBA8;
  if FResultType <> nil then
    FResultType.Sub_0051FBA8;
end;

function TDSFunction.Sub_0051FBF0(const AName: string; Kind, Mode: Byte): TDSBaseObject;
begin
  if Kind in [0, 4] then
    Result := FParams.Sub_0051FD84(AName, True)
  else
    Result := nil;
  if Result = nil then
    Result := inherited Sub_0051FBF0(AName, Kind, Mode);
end;

function TDSFunction.Sub_00520F9C(const AName: string; AFlags: TDSFlags; ADataType: TDSTypeBase;
  ALevel: Integer; const ACaret: TPoint): TDSBaseObject;
var
  P: TPoint;
  F: TDSFlags;
begin
  P := ACaret;
  Result := nil;
  if (ADataType = nil) or (2 in FFlags) then
    Exit;
  if (AName <> '') and (Sub_00520F7C(AName) <> nil) then
    Exit;
  F := (AFlags + [5, 10]) - [7, 8, 9];
  Result := TDSVariable.Create(AName, F, Self, ADataType, ALevel, P);
  if Result <> nil then
    FParams.Sub_0089DD90(Result);
end;

constructor TDSFunction.Create(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject;
  AResult: TDSTypeBase; AProc: Pointer; AKind: Byte);
begin
  FResultType := AResult;
  FFuncKind := AKind;
  Sub_00520B24(AName, AFlags, AOwner);
  if AProc <> nil then
    Sub_0051FB6C(AProc);
end;

destructor TDSFunction.Destroy;
begin
  FParams.Sub_0089E1B4;
  inherited Destroy;
end;

function TDSFunction.Sub_00520F58(Index: Integer): TDSBaseObject;
begin
  if (Index >= 0) and (Index < FParams.Count) then
    Result := TDSBaseObject(FParams.Sub_0089DF30(Index))
  else
    Result := nil;
end;

function TDSFunction.Sub_00520F7C(const AName: string): TDSBaseObject;
begin
  Result := FParams.Sub_0051FD84(AName, True);
end;

function TDSFunction.Sub_00520F94: Integer;
begin
  Result := FParams.Count;
end;

{ TDSTypeCompileBase }

procedure TDSTypeCompileBase.Sub_0051FBD4(Code: Byte; Value: TDSBaseObject);
begin
  if 15 in FFlags then
    Exit;
  if dsBase.Sub_0051F254(Value) then
    F50.Sub_0089E038(Value);
  inherited Sub_0051FBD4(Code, Value);
end;

constructor TDSTypeCompileBase.Create(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject);
begin
  F48 := nil;
  F50 := TDSBaseObjectList.Create(Self, True);
  inherited Create(AName, AFlags, AOwner);
end;

procedure TDSTypeCompileBase.Sub_0051FBA8;
begin
  inherited Sub_0051FBA8;
end;

function TDSTypeCompileBase.Sub_0051FBF0(const AName: string; Kind, Mode: Byte): TDSBaseObject;
begin
  if Kind = 0 then
    Result := F50.Sub_0051FD84(AName, True)
  else if Kind = 4 then
    Result := F50.Sub_0051FD84(AName, True)
  else
    Result := nil;
  if Result = nil then
    Result := inherited Sub_0051FBF0(AName, Kind, Mode);
end;

function TDSTypeCompileBase.Sub_00520010(Other: TDSTypeBase): Boolean;
begin
  Result := False;
end;

procedure TDSTypeCompileBase.Sub_0051F938(Item: TDSBaseObject);
begin
  F50.Sub_0089E038(Item);
end;

procedure TDSTypeCompileBase.Sub_0051F944(Item: TDSBaseObject);
begin
  F50.Sub_0089DD90(Item);
end;

function TDSTypeCompileBase.Sub_0051F83C(const AName: string; AFlags: TDSFlags; ADataType: TDSTypeBase;
  Value: Variant): TDSBaseObject;
begin
  Result := nil;
end;

function TDSTypeCompileBase.Sub_0051F890(const AName: string; A, Low, High: Integer;
  ElemType: TDSTypeBase): TDSTypeBase;
begin
  Result := nil;
end;

function TDSTypeCompileBase.Sub_0051F89C(const AName: string; AFlags: TDSFlags; AKind: Byte;
  AAncestor: Integer): TDSTypeBase;
begin
  Result := nil;
end;

function TDSTypeCompileBase.Sub_0051F830(const AName: string; AResult: TDSTypeBase; AKind: Byte): TDSBaseObject;
begin
  Result := nil;                                { xor eax, eax; ret 4 }
end;

function TDSTypeCompileBase.Sub_0051F804(Info: Pointer; const Text: string): Boolean;
begin
  Result := False;
  if F48 = nil then
  begin
    F44 := Text;
    F48 := Info;
    Result := True;
  end;
end;

procedure TDSTypeCompileBase.Sub_0051F828;
begin
  F48 := nil;
end;

procedure TDSTypeCompileBase.Sub_0051F904;
begin
  FFlags := (FFlags + [0]) - [1, 2];
  Sub_0051F8A8(nil, 0);
  FAddress := nil;
end;

procedure TDSTypeCompileBase.Sub_0051F8A8(Code: Pointer; Size: Integer);
var
  Old: Cardinal;
  Applied: Boolean;
begin
  { Old/Applied keep the register values of the native code when no code is installed }
  Old := 0;
  Applied := False;
  if F4C <> nil then
    Sub_0051F1A0(F4C, F5C);
  if (Code <> nil) and (Size > 0) then
  begin
    Old := Sub_0051F148(Code, Size, Sub_0051F140);
    Applied := Old <> 0;
    if not Applied then
      Inc(G008F6130);
  end;
  F4C := Code;
  F5C := Size;
  F54 := Old;
  F58 := Applied;
end;

constructor TDSTypeCompileBase.Sub_0051F778(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject;
  AResult: TDSTypeBase; AKind: Byte);
begin
  inherited Create(AName, AFlags, AOwner, AResult, nil, AKind);
end;

destructor TDSTypeCompileBase.Destroy;
begin
  inherited Destroy;
  F50.Sub_0089E1B4;
  Sub_0051F8A8(nil, 0);
end;

function TDSTypeCompileBase.Sub_0051F958(Index: Integer): TDSBaseObject;
begin
  if (Index < 0) or (Index >= Sub_0051F980) then
    Result := nil
  else
    Result := TDSBaseObject(F50.Sub_0089DF30(Index));
end;

function TDSTypeCompileBase.Sub_0051F980: Integer;
begin
  Result := F50.Count;
end;

{ unit initialization 0x5210C0 / finalization 0x52102C }

procedure InitBuiltins;
begin
  GetSystemInfo(G00902F7C);
  G00902F78 := G00902F7C.dwPageSize;
  if G00902F78 <= 0 then
    G00902F78 := $1000;
  G00902FA0 := TDSTypeBase.Sub_0051FF3C('pointer', cTypeFlags, nil, 4, 0, 1, 0);
  G00902FA4 := TDSTypeBase.Sub_0051FF3C('boolean', cTypeFlags, nil, 1, 0, 5, 0);
  G00902FAC := TDSTypeBase.Sub_0051FF3C('char', cTypeFlags, nil, 1, 1, 2, 0);
  G00902FA8 := TDSTypeBase.Sub_0051FF3C('byte', cTypeFlags, nil, 1, 0, 2, 0);
  G00902FB0 := TDSTypeBase.Sub_0051FF3C('smallint', cTypeFlags, nil, 2, 1, 2, 0);
  G00902FB4 := TDSTypeBase.Sub_0051FF3C('word', cTypeFlags, nil, 2, 0, 2, 0);
  G00902FB8 := TDSTypeBase.Sub_0051FF3C('integer', cTypeFlags, nil, 4, 1, 2, 0);
  G00902FBC := TDSTypeBase.Sub_0051FF3C('longword', cTypeFlags, nil, 4, 0, 2, 0);
  G00902FC4 := TDSTypeBase.Sub_0051FF3C('float', cTypeFlags, nil, 4, 1, 3, 0);
  G00902FC0 := TDSTypeString.Sub_0051EA88('string', cTypeFlags, nil);
  G00902FA0.Sub_0051FBA8;
  G00902FA4.Sub_0051FBA8;
  G00902FA8.Sub_0051FBA8;
  G00902FAC.Sub_0051FBA8;
  G00902FB0.Sub_0051FBA8;
  G00902FB4.Sub_0051FBA8;
  G00902FB8.Sub_0051FBA8;
  G00902FBC.Sub_0051FBA8;
  G00902FC4.Sub_0051FBA8;
  G00902FC0.Sub_0051FBA8;
end;

procedure DoneBuiltins;
begin
  G00902FA0.Free;
  G00902FA4.Free;
  G00902FAC.Free;
  G00902FA8.Free;
  G00902FB0.Free;
  G00902FB4.Free;
  G00902FB8.Free;
  G00902FBC.Free;
  G00902FC4.Free;
  G00902FC0.Free;
end;

initialization
  InitBuiltins;

finalization
  DoneBuiltins;

end.
