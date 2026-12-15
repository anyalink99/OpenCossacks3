unit OSWVectorFileObjects;

{ Sixth route (class-metadata-witness-6): the vector file root of the native unit OSWVectorFileObjects (RTTI unit
  name), a GLScene-named class of the OSW fork (owner decision B3). FNormalsOrientation (GLScene name, written by the
  installed virtual SetNormalsOrientation) and the fork's Integer at offset $10 (set to 1 by the installed
  constructor; descriptive name) are evidenced by installed code. Methods are outside this description. }

interface

uses Classes, OSWVectorTypes, OSWMisc, OSWApplicationFileIO, OSWPersistentClasses, OSWVectorLists, OSWScene, OSWTexture;

type
  TMeshNormalsOrientation = (mnoDefault, mnoInvert);
  TActorAnimationMode = (aamNone, aamPlayOnce, aamLoop, aamBounceForward, aamBounceBackward, aamLoopBackward, aamExternal);  { sixteenth route: PropType of TXFrameAnimationProperty.DefaultFrameAnimationMode }

  TVectorFile = class(TDataFile)
  private
    FNormalsOrientation: TMeshNormalsOrientation;
    FDefaultModeValue: Integer;
  end;

type
  { Seventh route (class-metadata-witness-7): persistent object lists of the native unit (RTTI unit name) that add
    no fields to TPersistentObjectList: InstanceSize equals the parent's in the game image. Methods are outside
    this description. }
  TVectorFileFormatsList = class(TPersistentObjectList);

  { Seventh route: the skeleton frame and collider lists (GLScene VectorFileObjects names and layout): the installed
    constructor (CreateOwned) stores its owner argument in FOwner. }
  TSkeletonFrameList = class(TPersistentObjectList)
  private
    FOwner: TPersistent;
  end;

  TSkeletonColliderList = class(TPersistentObjectList)
  private
    FOwner: TPersistent;
  end;

  { Batch 3 (Niotid): base mesh of OSWVectorFileObjects (RTTI unit name); PropType of TXCliffBlock.Mesh. }
  TOSWBaseMesh = class(TOSWSceneObject)
  private
    FNormalsOrientation: TMeshNormalsOrientation; { A8 }
    FMaterialLibrary: TOSWMaterialLibrary;        { AC }
    FLightmapLibrary: TOSWMaterialLibrary;        { B0 }
    FDimensionsCache: TVector;                    { B4 }
    FUseMeshMaterials: Boolean;                   { C4 }
    FOverlaySkeleton: Boolean;                    { C5 }
    FIgnoreMissingTextures: Boolean;              { C6 }
    FAutoCentering: Byte;                         { C7 }
    FAutoScaling: TOSWCoordinates;                { C8 }
    FMaterialCachePrepared: Boolean;              { CC }
    FConnectivity: TObject;                       { D0 }
    FMeshObjects: TPersistentObjectList;          { D4 TMeshObjectList }
    FSkeleton: TPersistentObject;                 { D8 TSkeleton }
  end;

  TFaceGroupMeshMode = (fgmmTriangles, fgmmTriangleStrip, fgmmFlatTriangles, fgmmTriangleFan);

  TFaceGroup = class(TPersistentObject)
  private
    FOwner: TPersistentObjectList;               { 08 TFaceGroups }
    FMaterialName: String;                       { 0C }
    FMaterialCache: TOSWLibMaterial;             { 10 }
    FLightMapIndex: Integer;                     { 14 }
    FRenderGroupID: Integer;                     { 18 }
  end;

  TFGVertexIndexList = class(TFaceGroup)
  private
    FVertexIndices: TIntegerList;                { 1C }
    FMode: TFaceGroupMeshMode;                   { 20 }
  end;

  TFGVertexNormalTexIndexList = class(TFGVertexIndexList)
  private
    FNormalIndices: TIntegerList;                { 24 }
    FTexCoordIndices: TIntegerList;              { 28 }
  end;

implementation

end.
