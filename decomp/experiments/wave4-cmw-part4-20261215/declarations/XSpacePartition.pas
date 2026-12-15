unit XSpacePartition;

interface

uses Wave4Part4Base;

type
  TXSpacePartitionAxis = (spaX, spaY, spaZ);
  TXSpacePartitionRenderMode = (
    sprmNoVisibilityCulling, sprmVisibilityCulling, sprmObjectBasedVisibilityCulling
  );
  TXSpacePartitionProgressMode = (sppmNone, sppmFullList, sppmVisibledList);
  TPartitionEvent = procedure of object;
  TXSpaceChange = procedure(child: TObject; oldMinX, oldMinY, oldMaxX, oldMaxY: Integer) of object;

  TXSpacePartition = class;

  TXSpaceSector = class(TPersistentObjectList)
  public
    FPartition: TXSpacePartition;
    FCellX: Integer;
    FCellY: Integer;
    FInsideFrustum: Boolean;
    FProgressEnabled: Boolean;
    FCollisionCount: Integer;
    FInterestCount: Integer;
    FRenderStamp: Integer;
    FCachedX: Single;
    FCachedY: Single;
    FRect: TXFloatRect;
    FExtendedRect: TXFloatRect;
  end;

  TXSpacePartition = class(TOSWBaseSceneObject)
  public
    FProject: TObject;
    FColumns: Integer;
    FRows: Integer;
    FWidth: Single;
    FHeight: Single;
    FCellWidth: Single;
    FCellHeight: Single;
    FSectors: array of array of TXSpaceSector;
    FSpatialChildren: TPersistentObjectList;
    FPending: TPersistentObjectList;
    FMinColumn: Integer;
    FMinRow: Integer;
    FMaxColumn: Integer;
    FMaxRow: Integer;
    FFarMinColumn: Integer;
    FFarMinRow: Integer;
    FFarMaxColumn: Integer;
    FFarMaxRow: Integer;
    FVisibleQuad: TQuad;
    FFarQuad: TQuad;
    FProgressMode: TXSpacePartitionProgressMode;
    FVisibilityCulling: TXSpacePartitionRenderMode;
    FShowGrid: Boolean;
    FHorizontalAxis: TXSpacePartitionAxis;
    FVerticalAxis: TXSpacePartitionAxis;
    FAxisX: Byte;
    FAxisY: Byte;
    FRenderStamp: Integer;
    FUpdateStamp: Integer;
    FSortedChildren: TPersistentObjectList;
    FSortDistances: TObject;
    FSorting: Boolean;
    FEvent168: TPartitionEvent;
    FEvent170: TPartitionEvent;
    FRenderEvent: TDirectRenderEvent;
    FEvent180: TPartitionEvent;
    FOnSectorsChanged: TXSpaceChange;
    FUniqueObjects: TPersistentObjectList;
    FUniqIdCounter: Integer;
    FUniqNullIndex: Integer;
    FUseUniqNullIndex: Boolean;
    FNearPools: TObject;
    FFarPools: TObject;
    FShaderPools: TObject;
    FExtraPools: TObject;
    FExtraShaderPools: TObject;
    FVisibleChildren: TPersistentObjectList;
    FVisibleIndices: TObject;
    FCollisionStamp: Integer;
    FRenderChildren: TPersistentObjectList;
    FOverlayPool: TObject;
    FReflectionPool: TObject;
    FDeferredShaderPool: TObject;
    FDeferredShader: TObject;
    FVisibilityHeightMargin: Single;
    FQueryChildren: TPersistentObjectList;
    FDestructionQueue: TPersistentObjectList;
  end;

implementation

end.
