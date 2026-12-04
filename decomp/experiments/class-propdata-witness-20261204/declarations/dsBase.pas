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

implementation

end.
