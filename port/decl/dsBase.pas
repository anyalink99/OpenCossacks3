unit dsBase;
{$I oc3.inc}

{ Classes of the native unit dsBase declared by the class witness routes: TDSBaseObject (IDR method prefix dsBase;
  the layout and names of the accepted Pascal layer game-template-bodies-SteamAPP) and TDSBaseObjectList (RTTI unit
  name dsBase). Methods are outside this description. }

interface

uses dsCommon, Types;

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

  { Wave 1 (class-metadata-witness-201-20261214, Niotid): IDR method prefix. }
  TDSVariable = class(TDSBaseDataObject)
  private
    ReservVal: Cardinal; { 1C }
    Member1201: TPoint; { 20 }
  end;


implementation

end.
