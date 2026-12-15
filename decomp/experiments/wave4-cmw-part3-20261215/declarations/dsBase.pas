unit dsBase;

interface

uses Types;

type
  TDSOption = (
    dsoCompileError, dsoAddressClose, dsoSizeClose, dsoConst, dsoReference,
    dsoArgument, dsoDebug, dsoOptimization, dsoGlobal, dsoTemporary,
    dsoProgramStack, dsoClassMember, dsoVisPublic, dsoVisProtected,
    dsoVisPrivate, dsoDestroying, dsoRangeChecking);
  TDSOptions = set of TDSOption;

  TDSTypeCategory = (
    dstcVoid, dstcPointer, dstcInteger, dstcFloat, dstcString,
    dstcBoolean, dstcArray, dstcClass);

  TDSFunctionMode = (
    dsfmError, dsfmFunction, dsfmProcedure, dsfmConstructor, dsfmDestructor);

  TDSBaseObjectList = class(TObject);

  TDSBaseObject = class(TObject)
  public
    Name: AnsiString;                            { $04 }
    Parent: TDSBaseObject;                       { $08 }
    Indirection: Integer;                        { $0C }
    Flags: TDSOptions;                           { $10 }
    Address: Pointer;                            { $14 }
  end;

  TDSTypeBase = class(TDSBaseObject)
  public
    Functions: TDSBaseObjectList;                { $18 }
    Overloads: TDSBaseObjectList;                { $1C }
    Constants: TDSBaseObjectList;                { $20 }
    Types: TDSBaseObjectList;                    { $24 }
    BaseType: TDSTypeBase;                       { $28 }
    TypeKind: TDSTypeCategory;                   { $2C }
    Signed: Boolean;                             { $2D }
    StorageSize: Integer;                        { $30 }
  end;

  TDSBaseDataObject = class(TDSBaseObject)
  public
    ValueType: TDSTypeBase;                      { $18 }
  end;

  TDSVariable = class(TDSBaseDataObject)
  public
    ReservVal: Cardinal;                         { $1C }
    StorageLocation: TPoint;                     { $20 }
  end;

  TDSLabel = class(TDSTypeBase)
  public
    DefinedLabel: Boolean;                       { $34 }
  end;

  TDSFunction = class(TDSLabel)
  public
    Arguments: TDSBaseObjectList;                { $38 }
    ReturnType: TDSTypeBase;                     { $3C }
    FunctionKind: TDSFunctionMode;               { $40 }
  end;

  TDSTypeCompileBase = class(TDSFunction)
  public
    SourceName: AnsiString;                      { $44 }
    CompileContext: TObject;                     { $48 }
    CodeBuffer: Pointer;                         { $4C }
    Variables: TDSBaseObjectList;                { $50 }
    PreviousProtection: Cardinal;                { $54 }
    ProtectedCode: Boolean;                      { $58 }
    CodeSize: Integer;                           { $5C }
  end;

implementation

end.
