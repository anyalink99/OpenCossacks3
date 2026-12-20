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
    Member1202: Integer;                        { $30 }
  end;

  TDSBaseDataObject = class(TDSBaseObject)
  public
    ValueType: TDSTypeBase;                      { $18 }
  end;

  TDSVariable = class(TDSBaseDataObject)
  public
    ReservVal: Cardinal;                         { $1C }
    Member1201: TPoint;                     { $20 }
  end;

  TDSLabel = class(TDSTypeBase)
  public
    Member0069: Boolean;                       { $34 }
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
    Member0056: TObject;                     { $48 }
    CodeBuffer: Pointer;                         { $4C }
    Variables: TDSBaseObjectList;                { $50 }
    Member1111: Cardinal;                { $54 }
    Member1114: Boolean;                      { $58 }
    CodeSize: Integer;                           { $5C }
  end;

implementation

end.
