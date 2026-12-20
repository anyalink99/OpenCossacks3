unit XGroupDataViewer;

interface

uses
  Classes, Wave4Base, XPlayer;

type
  TXGroupDataViewer = class;

  TXGroupDataViewerItem = class(TCollectionItem)
  public
    FGroup: TXGroup;
    FMaterialIndex: Integer;
    FBlinked: Boolean;
    FBlinkingCount: Integer;
    FField0127: Single;
    FHighlighted: Boolean;
    FFade: Boolean;
    FFadeCount: Integer;
    FField0271: Single;
    FSelectable: Boolean;
    FElapsedTime: Single;
    FSize: Single;
  end;

  TXGroupZoneItem = class(TCollectionItem)
  public
    FMaterialIndex: Integer;
    FSize: Single;
    FGroup: TXGroup;
  end;

  TXGroupSelectionViewer = class(TObject)
  public
    FGroups: TPersistentObjectList;
    FPlayer: TXPlayer;
    FOwner: TXGroupDataViewer;
    FEnabled: Boolean;
    FMaterialIndex: Integer;
    FSize: Single;
    FMinDistance: Single;
    FField0472: Single;
    FMaxDistance: Single;
    FAutoDestroy: Boolean;
  end;

  TXGroupZonesCollection = class(TCollection)
  public
    FOwner: TXGroupDataViewer;
    FField0135: Boolean;
    FOuterColor: TVector;
    FInnerColor: TVector;
    FField0190: Single;
    FField0189: Single;
    FField0193: Single;
    FField0191: Single;
    FField0192: Boolean;
    FField0188: Single;
    FField1026: TAffineVectorList;
    FField0137: TAffineVectorList;
  end;

  TXGroupDataViewer = class(TOSWBaseSceneObject)
  public
    FField0605: TPersistentObjectList;
    FGroups: TXGroupDataViewerCollection;
    FField0956: TXGroupDataViewerCollection;
    FFixedGroups: TXGroupDataViewerCollection;
    FMaterialLibrary: TXMaterialLibraryInterface;
    FField0371: TXGroupZonesCollection;
    FField0606: TXPlayerZonesCollection;
    FField0546: TRayCastFunction;
    FField0347: Integer;
    FField0341: Boolean;
    FField0342: Integer;
    FField0343: Single;
    FField0344: Boolean;
    FField0345: Integer;
    FField0346: Single;
    FField0351: Single;
    FField0350: Single;
    FField0349: Single;
    FField0348: Single;
    FField0340: Boolean;
    FCurrentSelection: TXGroupSelectionViewer;
    FField0161: TFrustum;
  end;

  TXPlayerZoneItem = class(TCollectionItem)
  public
    FPlayer: TXPlayer;
    FOuterColor: TVector;
    FInnerColor: TVector;
    FVertices: TAffineVectorList;
    FWidthScale: Single;
  end;

implementation

end.
