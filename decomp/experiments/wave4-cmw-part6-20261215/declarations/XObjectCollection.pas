unit XObjectCollection;

interface

uses Classes, XLODActorLibrary;

type
  TXObjectItem = class(TCollectionItem)
  public
    FCachedResource: TXLODActorLibItem;
    FProperties: TObject;
    FPropertiesFileName: AnsiString;
  end;

  TXObjectCollection = class(TCollection)
  public
    FOwner: TCollection;
    FLibrary: TXLODActorLibrary;
    FFileName: AnsiString;
    FNameIndex: TStringList;
    FIndexDirty: Boolean;
  end;

implementation

end.
