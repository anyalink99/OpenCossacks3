unit OSWVectorFileObjects;

interface

uses
  Classes, OSWGeometry, OSWPersistentClasses, OSWMisc, OSWScene;

type
  TSkeleton = class(TObject);
  TSkeletonFrameList = class(TPersistentObjectList);
  TMeshObjectList = class(TPersistentObjectList);
  TFaceGroups = class(TPersistentObjectList);
  PVerticesBoneWeights = Pointer;

  TMeshObjectMode = (momTriangles, momTriangleStrip, momFaceGroups);
  TMeshObjectRenderingOption = (moroNoMaterial, moroNoTexCoords);
  TMeshObjectRenderingOptions = set of TMeshObjectRenderingOption;
  TMeshNormalsOrientation = (mnoDefault, mnoInvert);
  TMeshAutoCentering = (macCenterX, macCenterY, macCenterZ, macUseBarycenter);
  TMeshAutoCenterings = set of TMeshAutoCentering;

  TSkeletonBoneList = class(TPersistentObjectList)
  public
    Skeleton: TSkeleton;
    GlobalMatrix: TMatrix;
  end;

  TSkeletonRootBoneList = class(TSkeletonBoneList)
  end;

  TSkeletonBone = class(TSkeletonBoneList)
  public
    Owner: TSkeletonBoneList;
    BoneID: Integer;
    Name: AnsiString;
    Color: Cardinal;
  end;

  TBaseMeshObject = class(TPersistentObject)
  public
    Name: AnsiString;
    Vertices: TAffineVectorList;
    Normals: TAffineVectorList;
    Visible: Boolean;
    ExtentMin: TAffineVector;
    ExtentMax: TAffineVector;
  end;

  TMeshObject = class(TBaseMeshObject)
  public
    Owner: TMeshObjectList;
    TexCoords: TAffineVectorList;
    LightMapTexCoords: TTexPointList;
    Colors: TVectorList;
    FaceGroups: TFaceGroups;
    Mode: TMeshObjectMode;
    FRenderingOptions: TMeshObjectRenderingOptions;
    FUseVertexArrays: Boolean;
    FLightMapArrayEnabled: Boolean;
    FLastLightMapIndex: Integer;
    FTexCoordsEx: TList;
    FBinormalsTexCoordIndex: Integer;
    FTangentsTexCoordIndex: Integer;
    FLastXOpenGLTexMapping: Cardinal;
    FHasTangentSpace: Boolean;
  end;

  TSkinnedMeshObject = class(TMeshObject)
  public
    BoneFrames: TSkeletonFrameList;
    VerticesBonesWeights: PVerticesBoneWeights;
    VertexBoneWeightCount: Integer;
    VertexBoneWeightCapacity: Integer;
    BonesPerVertex: Integer;
    FLastWeightCount: Integer;
    FLastBonesPerVertex: Integer;
    FrameCount: Integer;
    SkinnedVertices: TAffineVectorList;
    SkinnedNormals: TAffineVectorList;
    SkinnedBinormals: TAffineVectorList;
    SkinnedTangents: TAffineVectorList;
    RenderVertices: TAffineVectorList;
    RenderNormals: TAffineVectorList;
    RenderTexCoords: TAffineVectorList;
    RenderBinormals: TAffineVectorList;
    RenderTangents: TAffineVectorList;
    BoneMatrices: PMatrixArray;
    FUseBoneBuffers: Boolean;
    BoneBuffers: array[0..3] of Cardinal;
    FUseDisplayLists: Boolean;
    ShaderDrawList: TOSWListHandle;
    ShaderTangentList: TOSWListHandle;
    ShaderShadowList: TOSWListHandle;
    WeightsTexCoordIndex: Integer;
    BoneIDsTexCoordIndex: Integer;
    ShaderMatricesLocation: Integer;
    ShaderMatricesName: AnsiString;
    DrawBoneWeights: PVectorArray;
    VertexBoneWeights: PVectorArray;
    DrawBoneIDs: PVectorArray;
    VertexBoneIDs: PVectorArray;
    FLastFrame: Integer;
    FLastBatchFrame: Integer;
    FLastIgnoreMaterials: Boolean;
    CurrentFrame: Integer;
    NextFrame: Integer;
    FrameDelta: Single;
    InterpolateFrames: Boolean;
  end;

  TOSWBaseMesh = class(TOSWSceneObject)
  public
    FNormalsOrientation: TMeshNormalsOrientation;
    FMaterialLibrary: TOSWMaterialLibrary;
    FLightmapLibrary: TOSWMaterialLibrary;
    FDimensionsCache: TVector;
    FUseMeshMaterials: Boolean;
    FOverlaySkeleton: Boolean;
    IgnoreMissingTextures: Boolean;
    FAutoCentering: TMeshAutoCenterings;
    FAutoScaling: TOSWCoordinates;
    FMaterialCachePrepared: Boolean;
    FConnectivity: TObject;
    MeshObjects: TMeshObjectList;
    Skeleton: TSkeleton;
  end;

implementation

end.
