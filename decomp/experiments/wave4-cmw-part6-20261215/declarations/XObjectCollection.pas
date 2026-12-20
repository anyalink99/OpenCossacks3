unit XObjectCollection;

interface

uses Classes, XLODActorLibrary;

type
  TXObjectItem = class(TCollectionItem)
  public
    FField0147: TXLODActorLibItem;
    FProperties: TObject;
    FPropertiesFileName: AnsiString;
  end;

  TXObjectCollection = class(TCollection)
  public
    FOwner: TCollection;
    FLibrary: TXLODActorLibrary;
    FFileName: AnsiString;
    FNameIndex: TStringList;
    FField0390: Boolean;
  end;

implementation

end.
