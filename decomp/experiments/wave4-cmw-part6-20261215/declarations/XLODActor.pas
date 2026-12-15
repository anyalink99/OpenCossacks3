unit XLODActor;

interface

uses OSWParents, XBaseActor;

type
  TXLODActor = class;
  TXLODActorCollection = class;

  TXLODActorItem = class(TObject)
  public
    Owner: TXLODActorCollection;
    Index: Integer;
    FFileName: AnsiString;
    Dimensions: TVector;
    DimensionsValid: Boolean;
    Minimum: TAffineVector;
    Maximum: TAffineVector;
    BoundsValid: Boolean;
    Center: TAffineVector;
    CenterValid: Boolean;
    FDistanceMin: Single;
    DistanceMin2: Single;
    FDistanceMax: Single;
    DistanceMax2: Single;
    MeshData: TObject;
    OwnsHandles: Boolean;
    FScaleFrames: Integer;
    FTangentSpace: Boolean;
    FTangentSpaceFake: Boolean;
    FBinormalsTexCoordIndex: Integer;
    FTangentsTexCoordIndex: Integer;
    FWeightsTexCoordIndex: Integer;
    FMatIndicesTexCoordIndex: Integer;
    FTangentSpaceFileName: AnsiString;
    TangentSpaceReady: Boolean;
    FrameInterpolation: TActorFrameInterpolation;
  end;

  TXLODActorCollection = class(TObject)
  public
    Owner: TXLODActor;
    Name: AnsiString;
    Items: TObject;
    Index: Integer;
    Octree: TObject;
    Prepared: Boolean;
    FImposterBuilder: TObject;
    FImpostored: Boolean;
    FImposterFrame: Integer;
    OctreeLOD: Integer;
  end;

  TXLODActor = class(TXBaseActor)
  public
    Actors: TObject;
    FActorIndex: Integer;
    FLODIndex: Integer;
    FSqrDistanceToCamera: Single;
    FDistanceMax: Single;
    FDistanceMax2: Single;
    FCurrentItem: TXLODActorItem;
    FLibActorName: AnsiString;
    FFileNameTransformationFrameList: AnsiString;
    FMeshObjectsLibrary: TObject;
    FHorizonRadiusFactor: Single;
    FSortID: Integer;
    FMeshPooled: Boolean;
    FMeshChildPooled: TXPoolOption;
    FMeshPoolMinDist: Single;
    FMeshPoolMinDist2: Single;
    FMeshPoolMaxDist: Single;
    FMeshPoolMaxDist2: Single;
    FMeshPoolMinDistIM2: Single;
    FMeshPoolMaxDistIM2: Single;
    FMeshChildPoolMaxDist: Single;
    FMeshChildPoolMaxDist2: Single;
    FShaderLODList: TObject;
    ShaderLODPrepared: Boolean;
    FDynamicUniforms: TObject;
    FAAGroup: Integer;
    FAAGroups: TObject;
    FLibItemOwner: TObject;
    UseCustomBounds: Boolean;
    Minimum: TAffineVector;
    Maximum: TAffineVector;
  end;

implementation

end.
