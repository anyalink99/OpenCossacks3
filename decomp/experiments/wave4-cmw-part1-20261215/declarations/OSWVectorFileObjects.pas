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
    Member0091: TAffineVector;
    Member0090: TAffineVector;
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
    FField0990: Boolean;
    FLightMapArrayEnabled: Boolean;
    FLastLightMapIndex: Integer;
    FTexCoordsEx: TList;
    FBinormalsTexCoordIndex: Integer;
    FTangentsTexCoordIndex: Integer;
    FLastXOpenGLTexMapping: Cardinal;
    FField0372: Boolean;
  end;

  TSkinnedMeshObject = class(TMeshObject)
  public
    Member0037: TSkeletonFrameList;
    VerticesBonesWeights: PVerticesBoneWeights;
    Member1251: Integer;
    Member1250: Integer;
    BonesPerVertex: Integer;
    FField0422: Integer;
    FLastBonesPerVertex: Integer;
    FrameCount: Integer;
    Member1189: TAffineVectorList;
    Member1187: TAffineVectorList;
    Member1186: TAffineVectorList;
    Member1188: TAffineVectorList;
    Member1132: TAffineVectorList;
    RenderNormals: TAffineVectorList;
    Member1131: TAffineVectorList;
    Member1128: TAffineVectorList;
    Member1130: TAffineVectorList;
    BoneMatrices: PMatrixArray;
    FField0979: Boolean;
    Member0036: array[0..3] of Cardinal;
    FUseDisplayLists: Boolean;
    Member1174: TOSWListHandle;
    Member1182: TOSWListHandle;
    Member1180: TOSWListHandle;
    WeightsTexCoordIndex: Integer;
    Member0038: Integer;
    Member1177: Integer;
    Member1178: AnsiString;
    Member0080: PVectorArray;
    Member1252: PVectorArray;
    Member0079: PVectorArray;
    Member1249: PVectorArray;
    FLastFrame: Integer;
    FField0405: Integer;
    FField0411: Boolean;
    CurrentFrame: Integer;
    NextFrame: Integer;
    FrameDelta: Single;
    Member1042: Boolean;
  end;

  TOSWBaseMesh = class(TOSWSceneObject)
  public
    FNormalsOrientation: TMeshNormalsOrientation;
    FMaterialLibrary: TOSWMaterialLibrary;
    FLightmapLibrary: TOSWMaterialLibrary;
    FField0225: TVector;
    FUseMeshMaterials: Boolean;
    FOverlaySkeleton: Boolean;
    IgnoreMissingTextures: Boolean;
    FAutoCentering: TMeshAutoCenterings;
    FAutoScaling: TOSWCoordinates;
    FField0465: Boolean;
    FConnectivity: TObject;
    MeshObjects: TMeshObjectList;
    Skeleton: TSkeleton;
  end;

implementation

end.
