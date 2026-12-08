unit dsBase;

{ Classes of the native unit dsBase (RTTI unit name of TDSBaseObjectList 0x51EBC4, TDSTypeBase 0x51EDB8, TDSLabel
  0x51EF7C, TDSFunction 0x51F028, TDSTypeCompileBase 0x51F118) as far as the XDMScript revision needs them.

  TDSBaseObject (VMT 0x51EC38, size 0x18), TDSBaseObjectList (0x51EB58, size 0x24) and TDSBaseDataObject (0x51ECF4,
  size 0x1C): the layouts and names of class-metadata-witness-8 (main). The Address and Text properties expose the
  fields the XDMScript routines read (a property read of a field compiles to the field access).
  TDSBaseObject.dep_0051FC74 is the boundary of the installed lookup 0x51FC74 (IDR dsBase): Find(Name, 5, False)
  through the virtual slot $24, kind 5 = constants (owner decision V1).

  TDSConstant (VMT 0x51EE24, parent TDSBaseDataObject, size 0x40), own fields evidenced by its constructor 0x5205FC
  (and 0x5205B0): 1C the value text (string, InitTable; the constructor stores the value's string form), 20 the
  Integer value, 24 the Boolean value (value <> 0 / the comparison result), 28 the Single value (fstp dword), 30 the
  Variant value (InitTable; _VarCopy); 2C..2F is the alignment gap before the 8-aligned Variant (default field
  alignment 8).

  TDSTypeBase (VMT 0x51ED7C, parent TDSBaseObject, size 0x34), own fields as evidenced by META13 (ANONJ2/COORD.md,
  installed routines of dsBase): 18 the functions (kind 3; AddObject 0x520140, Find 0x520250), 1C the same objects
  searched by function kind (0x520328/0x520370), 20 the constants (kind 5), 24 the types (kind 6), all four
  TDSBaseObjectList (created by 0x51FEA4, freed by Destroy 0x51FF98); the constructor 0x51FF3C stores its arguments
  at 28 (an Integer, 0 in every installed caller), 2C (the type kind: 1 pointer, 2 ordinal, 3 float, 4 string, 5
  boolean, 6 array, 7 class, 0 label; the built-in type table 0x5210F4), 2D (whether the type is signed, read by
  0x51F1E8) and 30 (the size in bytes: the size function 0x51FFE4, VMT slot 2, returns it unless the type refers to
  another one through +0C; META14's reading, ANONJ2/COORD.md).

  TDSLabel (VMT 0x51EF40, parent TDSTypeBase, size 0x38): 34 a Boolean (the constructor 0x520AC4 clears it; 0x520B9C
  sets it once and reports whether it was clear). TDSFunction (VMT 0x51EFE8, parent TDSLabel, size 0x44): 38 the
  arguments, a TDSBaseObjectList (constructor 0x520BB8: TDSBaseObjectList.Create(Self, True, 1); read by the argument
  getters 0x520F58/0x520F94), 3C the result object (constructor 0x520C10 argument; 0x520CA4 clears it when it is the
  removed child; 0x520D70 formats it), 40 the function kind byte (constructor argument; 0x520D70 dispatches on 1..4).
  TDSTypeCompileBase (VMT 0x51F094, parent TDSFunction, size 0x60; InitTable: string at 44), own fields evidenced by
  its constructor 0x51F714 and the routines 0x51F804/0x51F828/0x51F8A8 that follow it: 44 a string and 48 an opaque
  reference stored with it (0x51F804 sets both when 48 is nil; 0x51F828 clears 48; the constructor clears 48), 4C the
  data block and 5C its size (0x51F8A8 frees the old block through 0x51F1A0 with the old size, then stores both), 50
  the members, a TDSBaseObjectList (constructor: TDSBaseObjectList.Create(Self, True, 1); count/item 0x51F980/0x51F958),
  54 the allocated copy (0x51F148's result) and 58 whether it was allocated (Boolean).

  Boundaries (owner decisions V1/V2): TDSBaseObject's first three virtual methods (slots 0..2, the implementations
  0x51FCE0, 0x51FBBC and 0x51FBD0 of its VMT; slot 2 is the size function TDSTypeBase 0x51FFE4 and TDSTypeArray
  0x5185BC override), TDSTypeBase's initializer/finalizer lookups 0x5202EC/0x5202F8 (functions of the type found by
  kind among the methods), the nil-safe type predicates 0x51F2A8 (class type: kind 6, type kind 7) and 0x51F36C (array
  type: kind 6, type kind 6), TDSTypeCompileBase's member count/item 0x51F980/0x51F958.
  Names are descriptive (no build publishes them; they do not reach the image). Other methods are outside this
  description. }

interface

uses dsCommon;

type
  TDSConstant = class;
  TDSFunction = class;

  TDSBaseObject = class(TObject)
  private
    FName: string;                                      { 04 }
    FOwner: TDSBaseObject;                              { 08 }
    FTag: Integer;                                      { 0C }
    FFlags: Integer;                                    { 10 }
    FAddress: Pointer;                                  { 14 }
  public
    procedure dep_0051FCE0; virtual;                            { slot 0 }
    procedure dep_0051FBBC; virtual;                            { slot 1 }
    function dep_0051FBD0: Integer; virtual;                    { slot 2: size }
    function dep_0051FC74(const AName: string): TDSConstant;    { constant by name }
    property Address: Pointer read FAddress;
  end;

  TDSBaseObjectList = class(TDSList)
  private
    FOwnedOnly: Boolean;                                { 1C }
    FOwner: TDSBaseObject;                              { 20 }
  end;

  TDSBaseDataObject = class(TDSBaseObject)
  private
    FDataType: TDSBaseObject;                           { 18 }
  public
    property DataType: TDSBaseObject read FDataType;
  end;

  TDSConstant = class(TDSBaseDataObject)
  private
    FText: string;                                      { 1C }
    FIntValue: Integer;                                 { 20 }
    FBoolValue: Boolean;                                { 24 }
    FFloatValue: Single;                                { 28 }
    FValue: Variant;                                    { 30 }
  public
    property Text: string read FText;
  end;

  TDSTypeBase = class(TDSBaseObject)
  private
    FFunctions: TDSBaseObjectList;                      { 18 }
    FMethods: TDSBaseObjectList;                        { 1C }
    FConstants: TDSBaseObjectList;                      { 20 }
    FTypes: TDSBaseObjectList;                          { 24 }
    FCreateOption: Integer;                             { 28 identifier not evidenced; role from code: the constructor 0x51FF3C stores its first stack argument, 0 in every installed caller }
    FKind: Byte;                                        { 2C }
    FSigned: Boolean;                                   { 2D }
    FSize: Integer;                                     { 30 }
  public
    function dep_005202EC: TDSFunction;                 { initializer }
    function dep_005202F8: TDSFunction;                 { finalizer }
  end;

  TDSLabel = class(TDSTypeBase)
  private
    FMarked: Boolean;                                   { 34 }
  end;

  TDSFunction = class(TDSLabel)
  private
    FArguments: TDSBaseObjectList;                      { 38 }
    FResult: TDSBaseObject;                             { 3C }
    FFunctionKind: Byte;                                { 40 }
  end;

  TDSTypeCompileBase = class(TDSFunction)
  private
    FText: string;                                      { 44 }
    FTextOwner: Pointer;                                { 48 }
    FDataBlock: Pointer;                                { 4C }
    FMembers: TDSBaseObjectList;                        { 50 }
    FCopy: Pointer;                                     { 54 }
    FCopied: Boolean;                                   { 58 }
    FDataSize: Integer;                                 { 5C }
  public
    function dep_0051F958(Index: Integer): TDSBaseDataObject;  { member }
    function dep_0051F980: Integer;                     { member count }
  end;

function dep_0051F2A8(AType: TDSBaseObject): Boolean;   { class type }
function dep_0051F36C(AType: TDSBaseObject): Boolean;   { array type }

implementation

procedure TDSBaseObject.dep_0051FCE0; begin end;
procedure TDSBaseObject.dep_0051FBBC; begin end;
function TDSBaseObject.dep_0051FBD0: Integer; begin Result := 0; end;
function TDSBaseObject.dep_0051FC74(const AName: string): TDSConstant; begin Result := nil; end;
function TDSTypeBase.dep_005202EC: TDSFunction; begin Result := nil; end;
function TDSTypeBase.dep_005202F8: TDSFunction; begin Result := nil; end;
function TDSTypeCompileBase.dep_0051F958(Index: Integer): TDSBaseDataObject; begin Result := nil; end;
function TDSTypeCompileBase.dep_0051F980: Integer; begin Result := 0; end;
function dep_0051F2A8(AType: TDSBaseObject): Boolean; begin Result := False; end;
function dep_0051F36C(AType: TDSBaseObject): Boolean; begin Result := False; end;

end.
