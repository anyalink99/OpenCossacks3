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
    FBlinkingFrequency: Single;
    FHighlighted: Boolean;
    FFade: Boolean;
    FFadeCount: Integer;
    FFadeFrequency: Single;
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
    FMidDistance: Single;
    FMaxDistance: Single;
    FAutoDestroy: Boolean;
  end;

  TXGroupZonesCollection = class(TCollection)
  public
    FOwner: TXGroupDataViewer;
    FBorderRayCastEnabled: Boolean;
    FOuterColor: TVector;
    FInnerColor: TVector;
    FCurrentGroupDataViewerSelectionBorderSize: Single;
    FCurrentGroupDataViewerSelectionBorderOffset: Single;
    FCurrentGroupDataViewerSelectionBorderTouchLength: Single;
    FCurrentGroupDataViewerSelectionBorderTouchEmptyLength: Single;
    FCurrentGroupDataViewerSelectionBorderTouchEnabled: Boolean;
    FCurrentGroupDataViewerSelectionBorderAngleStep: Single;
    FZoneCenters: TAffineVectorList;
    FBoundaryArcs: TAffineVectorList;
  end;

  TXGroupDataViewer = class(TOSWBaseSceneObject)
  public
    FPlayerSelections: TPersistentObjectList;
    FGroups: TXGroupDataViewerCollection;
    FTransientGroups: TXGroupDataViewerCollection;
    FFixedGroups: TXGroupDataViewerCollection;
    FMaterialLibrary: TXMaterialLibraryInterface;
    FGroupZones: TXGroupZonesCollection;
    FPlayerZones: TXPlayerZonesCollection;
    FOnMeasureGround: TRayCastFunction;
    FGroupDataViewerMaterialIndex: Integer;
    FGroupDataViewerBlinked: Boolean;
    FGroupDataViewerBlinkingCount: Integer;
    FGroupDataViewerBlinkingFreq: Single;
    FGroupDataViewerFade: Boolean;
    FGroupDataViewerFadeCount: Integer;
    FGroupDataViewerFadeFreq: Single;
    FGroupDataViewerSize: Single;
    FGroupDataViewerMinDistance: Single;
    FGroupDataViewerMidDistance: Single;
    FGroupDataViewerMaxDistance: Single;
    FGroupDataViewerAutoDestroy: Boolean;
    FCurrentSelection: TXGroupSelectionViewer;
    FClipPlanes: TFrustum;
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
