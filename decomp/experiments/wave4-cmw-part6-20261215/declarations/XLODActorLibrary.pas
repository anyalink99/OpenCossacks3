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
    FMaterialLibraryItem: TObject;
  end;

  TXLODActorLibrary = class(TCollection)
  public
    FDummyCollection: TObject;
    FMaterialLibraries: TObject;
    FMeshObjectsLibrary: TObject;
    FActorNames: TStringList;
    FActorNamesDirty: Boolean;
    FAnimationGroupRules: TStrings;
  end;

implementation

end.
