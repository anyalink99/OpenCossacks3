unit XLODActorLibrary;

interface

uses Classes, XLODActor;

type
  TXLODActorLibLoadState = (lalsLoaded, lalsRequested);
  TXLODActorLibLoadStates = set of TXLODActorLibLoadState;

  TXLODActorLibItem = class(TCollectionItem)
  public
    FActor: TXLODActor;
    FFileName: AnsiString;
    FLoadFlags: TXLODActorLibLoadStates;
    FPreload: Boolean;
    FMaterialLibraryInterfaceName: AnsiString;
    FField0469: TObject;
  end;

  TXLODActorLibrary = class(TCollection)
  public
    FDummyCollection: TObject;
    FField0468: TObject;
    FMeshObjectsLibrary: TObject;
    FActorNames: TStringList;
    FField0095: Boolean;
    FField0107: TStrings;
  end;

implementation

end.
