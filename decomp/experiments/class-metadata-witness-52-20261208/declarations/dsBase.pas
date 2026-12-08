unit dsBase;

{ Classes of the native unit dsBase declared by the class witness routes: TDSBaseObject (IDR method prefix dsBase;
  the layout and names of the accepted Pascal layer game-template-bodies-SteamAPP) and TDSBaseObjectList (RTTI unit
  name dsBase). Methods are outside this description. }

interface

uses dsCommon;

type
  { Eighth route (class-metadata-witness-8): own fields evidenced by the installed routines of each class. }
  TDSBaseObject = class(TObject)
  private
    FName: string;
    FOwner: TDSBaseObject;
    FTag: Integer;
    FFlags: Integer;
    FAddress: Pointer;
  end;

  TDSBaseObjectList = class(TDSList)
  private
    FOwnedOnly: Boolean;
    FOwner: TDSBaseObject;
  end;

  { Eighth route: TDSBaseDataObject (IDR unit segment dsBase): the type object its description names. }
  TDSBaseDataObject = class(TDSBaseObject)
  private
    FDataType: TDSBaseObject;
  end;

  { Nineteenth route (class-metadata-witness-19, META14), first batch: the script library's constant and tokenizer
    classes; own fields evidenced by installed game code (own methods, unit routines, other classes' methods V4),
    names descriptive after their role (declarations.json: name_evidence). }
  TDSConstant = class(TDSBaseDataObject)
  private
    FText: string;                               { 1C }
    FIntValue: Integer;                          { 20 }
    FBoolValue: Boolean;                         { 24 }
    FFloatValue: Single;                         { 28 }
    FValue: Variant;                             { 30 }
  end;

  { Fifty-second route (class-metadata-witness-52, CLS19, wave 14): the dsBase type chain that the accepted revision
    XDMScript2 declares, here as the ancestors of TDSProgramBlock, TDSTypeClass and TDSTypeString; own fields
    re-evidenced by the installed methods of each class. }

  { Fifty-second route: the script type base (layout and names of the accepted v2 revision XDMScript2; own fields
    re-evidenced by its installed methods). }
  TDSTypeBase = class(TDSBaseObject)
  private
    FFunctions: TDSBaseObjectList;               { 18 }
    FMethods: TDSBaseObjectList;                 { 1C }
    FConstants: TDSBaseObjectList;               { 20 }
    FTypes: TDSBaseObjectList;                   { 24 }
    FCreateOption: Integer;                      { 28 }
    FKind: Byte;                                 { 2C }
    FSigned: Boolean;                            { 2D }
    FSize: Integer;                              { 30 }
  end;

  { Fifty-second route: a label of the script library (names of the v2 revision XDMScript2). }
  TDSLabel = class(TDSTypeBase)
  private
    FMarked: Boolean;                            { 34 }
  end;

  { Fifty-second route: a script function (names of the v2 revision XDMScript2). }
  TDSFunction = class(TDSLabel)
  private
    FArguments: TDSBaseObjectList;               { 38 }
    FResult: TDSBaseObject;                      { 3C }
    FFunctionKind: Byte;                         { 40 }
  end;

  { Fifty-second route: the base of the compiled script types (names of the v2 revision XDMScript2). }
  TDSTypeCompileBase = class(TDSFunction)
  private
    FText: String;                               { 44 }
    FTextOwner: Pointer;                         { 48 }
    FDataBlock: Pointer;                         { 4C }
    FMembers: TDSBaseObjectList;                 { 50 }
    FCopy: Pointer;                              { 54 }
    FCopied: Boolean;                            { 58 }
    FDataSize: Integer;                          { 5C }
  end;

implementation

end.
