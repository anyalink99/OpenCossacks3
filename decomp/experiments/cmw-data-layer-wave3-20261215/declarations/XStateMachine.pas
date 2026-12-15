unit XStateMachine;

{ Classes of the native unit XStateMachine declared by the eighteenth class witness route (class-metadata-witness-18).
  Eighteenth route (class-metadata-witness-18), fourth batch: data classes whose fields only the installed code of
  their unit touches; names from the script declaration / XML attribute literal that passes each field, else
  descriptive after its role (declarations.json: name_evidence); undeclared class types as their nearest declarable
  ancestor (B2, the real class in the field comment).
  Only the layout is described: the methods stay native. }

interface

uses Classes, OSWPersistentClasses, OSWVectorLists, dsBase;

type
  TXBaseState = class;

  { the element record of TXStateMachineStack.FItems: the native TypeInfo record TXStateMachineStackItem (size 12;
    Strings at 0 and 4, the byte at 8 read by sub_008660B8); member names not witnessed (the accepted
    XStateMachine revision's names for the two strings, the byte descriptive) }
  TXStateMachineStackItem = record
    Name: AnsiString;
    Value: AnsiString;
    Flag: Byte;
  end;

  { Thirty-first route (class-metadata-witness-31, META14): the state machine string stack (segment _Unit323,
    Q-META12-1); names descriptive, identifiers not evidenced (declarations.json: name_evidence); FParserStruct
    holds a TOSWParserStruct, typed as its nearest declarable ancestor (B2). }
  TXStateMachineStack = class(TObject)
  private
    FItems: array of TXStateMachineStackItem;    { 04 }
    FParserStruct: TObject;                      { 08 TOSWParserStruct }
  end;

  TXArgInfo = class(TObject)
  private
    FKey: string;                                { 04 }
    FSize: Integer;                              { 08 }
    FActive: Boolean;                            { 0C }
    FTypeName: string;                           { 10 }
    FIndex: Integer;                             { 14 }
    FSaveIndex: Integer;                         { 18 }
  end;

  { Wave 1 (class-metadata-witness-201-20261214, Niotid): detached TypeInfo unit. }
  TXStateMachine = class(TObject)
  private
    FOwnerHnd: Integer; { 04 }
    FCurrentState: TXBaseState; { 08 }
    FCurrentStateIndex: Integer; { 0C }
    FTagObjectByStateMachine: Integer; { 10 }
    FStates: TPersistentObjectList; { 14 }
    FStack: TXStateMachineStack; { 18 }
    FArgs: TObject; { 1C }
    FFileScript: String; { 20 }
    FLastIndex: Integer; { 24 }
    FSaveVariables: Boolean; { 28 }
  end;

  { Wave 1 (class-metadata-witness-201-20261214, Niotid): IDR segment TypeInfo unit. }
  TXBaseState = class(TObject)
  private
    FOwner: TXStateMachine; { 04 }
    FName: String; { 08 }
    FDescription: String; { 0C }
    FCompileFailed: Boolean; { 10 }
    FCompiled: Boolean; { 11 }
    FFlags: Byte; { 12 }
    FUsedFileName: String; { 14 }
    FChanged: Boolean; { 18 }
    FIndex: Integer; { 1C }
  end;


  TXBreakpoints = array of Integer;

  TXDWSState = class(TXBaseState)
  private
    FCode: TStringList;                          { 20 }
    FProgram: TDSBaseObject;                     { 24 TDSProgram }
    FBreakpoints: TXBreakpoints;                 { 28 }
    FArgumentIndices: TIntegerList;              { 2C }
  end;

implementation

end.
