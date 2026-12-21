unit OSWVectorFileObjects;
{$I oc3.inc}

{ The vector file objects of the native unit OSWVectorFileObjects (0x4F7094..0x50A148): mesh objects, morph
  targets, skinned mesh objects, skeleton frames/bones, face groups, the vector file format registry and the base
  mesh scene object. Written from this repository's decomp/ recovery bodies, checked against the game binary
  (field offsets, VMT slots and call targets from the image). Virtual methods are declared in VMT slot order;
  methods without a proved name keep the Sub_<VA> name of the routine that fills the slot. }

interface

uses
  Classes, SysUtils, OSWVectorTypes, OSWGeometry, OSWMisc, OSWApplicationFileIO, OSWPersistentClasses,
  OSWVectorLists, OSWScene, OSWTexture, OSWState, OSWSilhouette;

type
  TMeshNormalsOrientation = (mnoDefault, mnoInvert);
  TActorAnimationMode = (aamNone, aamPlayOnce, aamLoop, aamBounceForward, aamBounceBackward, aamLoopBackward,
    aamExternal);
  { names 0x008F5DDC }
  TActorAnimationReference = (aarMorph, aarSkeleton, aarNone, aarTransform);
  { names 0x008F5DF4 }
  TActorFrameInterpolation = (afpNone, afpLinear, afpSkin, afpLSkin);
  { names 0x008F5E04 }
  TMeshAutoCentering = (macCenterX, macCenterY, macCenterZ, macUseBarycenter);
  TMeshAutoCenterings = set of TMeshAutoCentering;
  TMeshObjectMode = (momTriangles, momTriangleStrip, momFaceGroups);
  TSkeletonFrameTransform = (sftRotation, sftQuaternion);
  TMeshObjectRenderingOption = (moroGroupByMaterial);
  TMeshObjectRenderingOptions = set of TMeshObjectRenderingOption;
  TFaceGroupMeshMode = (fgmmTriangles, fgmmTriangleStrip, fgmmFlatTriangles, fgmmTriangleFan, fgmmQuads);

  { one bone weight of a skinned vertex (8 bytes, BoneID -1 = unused) }
  TVertexBoneWeight = packed record
    BoneID: Integer;
    Weight: Single;
  end;
  TVertexBoneWeightArray = array[0..MaxInt div SizeOf(TVertexBoneWeight) - 1] of TVertexBoneWeight;
  PVertexBoneWeightArray = ^TVertexBoneWeightArray;
  TVerticesBoneWeights = array[0..MaxInt div SizeOf(Pointer) - 1] of PVertexBoneWeightArray;
  PVerticesBoneWeights = ^TVerticesBoneWeights;

  TOSWBaseMesh = class;
  TMeshObjectList = class;
  TFaceGroups = class;
  TSkeleton = class;
  TSkeletonBone = class;

  { the vector file (VMT 0x4F6B7C, InstanceSize $14) }
  TVectorFile = class(TDataFile)
  public
    FNormalsOrientation: TMeshNormalsOrientation;   { 0C }
    FDefaultModeValue: Integer;                     { 10 }
    constructor Create(AOwner: TPersistent); override;                  { 0x5091C0 }
    procedure Sub_00509210(Value: TMeshNormalsOrientation); virtual;    { slot $2C SetNormalsOrientation }
    function Sub_005091FC: TOSWBaseMesh;                                 { Owner }
    property NormalsOrientation: TMeshNormalsOrientation read FNormalsOrientation write Sub_00509210;
  end;
  TVectorFileClass = class of TVectorFile;

  { a registered vector file format (VMT 0x4F6F14, $14) }
  TVectorFileFormat = class(TObject)
  public
    VectorFileClass: TVectorFileClass;   { 04 }
    Extension: String;                   { 08 }
    Description: String;                 { 0C }
    DescResID: Integer;                  { 10 }
  end;

  TVectorFileFormatsList = class(TPersistentObjectList)
  public
    destructor Destroy; override;                                                   { 0x4F70DC }
    procedure Sub_004F7108(const Ext, Desc: String; DescID: Integer; AClass: TVectorFileClass); { Add }
    function Sub_004F7194(Ext: String): TVectorFileClass;                           { FindExt }
    function Sub_004F722C(const FileName: String): TVectorFileClass;                { FindFromFileName }
  end;

  EInvalidVectorFile = class(Exception);

  { base mesh object (VMT 0x4F5844, $30): IPersistentObject at +4 }
  TBaseMeshObject = class(TPersistentObject)
  public
    FName: AnsiString;                           { 08 }
    FVertices: TAffineVectorList;                { 0C }
    FNormals: TAffineVectorList;                 { 10 }
    FVisible: Boolean;                           { 14 }
    FExtentMin, FExtentMax: TAffineVector;       { 18, 24 }
    constructor Create; override;                                         { 0x4F7318 }
    destructor Destroy; override;                                         { 0x4F739C }
    procedure WriteToFiler(Writer: TVirtualWriter); override;             { 0x4F73D4 }
    procedure ReadFromFiler(Reader: TVirtualReader); override;            { 0x4F741C }
    procedure Sub_004F8DDC; virtual; abstract;                            { slot $40 }
    procedure Sub_004F8DEC; virtual; abstract;                            { slot $44 }
    procedure Sub_004F74BC; virtual;                                      { slot $48 Clear }
    procedure Sub_004F74D4(var Min, Max: TAffineVector); virtual;         { slot $4C GetExtents }
    procedure Sub_004F74E0; virtual;                                      { slot $50 EnsureExtents }
    procedure Sub_004F7514(var CurrentSum: TAffineVector; var Nb: Integer); virtual; { slot $54 ContributeToBarycenter }
    procedure Sub_004F7544(const Delta: TAffineVector); virtual;          { slot $58 Translate }
    function Sub_004F7A74(TexCoords, Normals: TAffineVectorList): TAffineVectorList; virtual; { slot $5C ExtractTriangles }
    procedure Sub_004F9270; virtual; abstract;                            { slot $60 }
    procedure Sub_004F75BC(VertexIndices: TIntegerList; Mode: TMeshObjectMode;
      NormalIndices: TIntegerList = nil);                                 { BuildNormals }
    procedure Sub_004F7ABC(const Val: TAffineVectorList);                 { SetVertices }
    procedure Sub_004F7AC8(const Val: TAffineVectorList);                 { SetNormals }
    property Name: AnsiString read FName write FName;
    property Vertices: TAffineVectorList read FVertices write Sub_004F7ABC;
    property Normals: TAffineVectorList read FNormals write Sub_004F7AC8;
    property Visible: Boolean read FVisible write FVisible;
  end;

  TSkeletonFrameList = class;

  { a skeleton frame (VMT 0x4F5950, $24): the per-frame positions and rotations/quaternions of one bone }
  TSkeletonFrame = class(TPersistentObject)
  public
    FOwner: TSkeletonFrameList;                  { 08 }
    FName: AnsiString;                           { 0C }
    FPosition: TAffineVectorList;                { 10 }
    FRotation: TAffineVectorList;                { 14 }
    FQuaternion: TQuaternionList;                { 18 }
    FLocalMatrixList: PMatrixArray;              { 1C }
    FTransformMode: TSkeletonFrameTransform;     { 20 }
    constructor CreateOwned(AOwner: TSkeletonFrameList);                  { 0x4F7AD4 }
    constructor Create; override;                                         { 0x4F7B1C }
    destructor Destroy; override;                                         { 0x4F7B84 }
    procedure WriteToFiler(Writer: TVirtualWriter); override;             { 0x4F7BC8 }
    procedure ReadFromFiler(Reader: TVirtualReader); override;            { 0x4F7C1C }
    function Sub_004F7CC8: PMatrixArray;                                  { LocalMatrixList }
    procedure Sub_004F7FD4;                                               { FlushLocalMatrixList }
    procedure Sub_004F7FEC;                                               { Clear }
    function Sub_004F8010: Integer;                                       { frame count }
    procedure Sub_004F8024(AList: TStrings);                              { load position/quaternion text pairs }
    property Position: TAffineVectorList read FPosition;
    property Rotation: TAffineVectorList read FRotation;
    property Quaternion: TQuaternionList read FQuaternion;
    property TransformMode: TSkeletonFrameTransform read FTransformMode write FTransformMode;
  end;

  { VMT 0x4F5A38, $20 }
  TSkeletonFrameList = class(TPersistentObjectList)
  public
    FOwner: TPersistent;                         { 1C }
    constructor CreateOwned(AOwner: TPersistent);                         { 0x4F8308 }
    destructor Destroy; override;                                         { 0x4F8340 }
    procedure ReadFromFiler(Reader: TVirtualReader); override;            { 0x4F836C }
    procedure Clear; override;                                            { 0x4F8398 }
    procedure Sub_004F83CC(Dest: PMatrix; Index, Frame1, Frame2: Integer; Factor: Single); { lerp of two frame matrices }
    function Sub_004F8404(Index: Integer): TSkeletonFrame;                { GetSkeletonFrame }
    property Items[Index: Integer]: TSkeletonFrame read Sub_004F8404; default;
  end;

  { VMT 0x4F5B24, $60 }
  TSkeletonBoneList = class(TPersistentObjectList)
  public
    FSkeleton: TSkeleton;                        { 1C }
    FGlobalMatrix: TMatrix;                      { 20 }
    constructor Create; override;                                         { 0x4F8444 }
    constructor CreateOwned(AOwner: TSkeleton);                           { 0x4F840C }
    destructor Destroy; override;                                         { 0x4F8490 }
    procedure WriteToFiler(Writer: TVirtualWriter); override;             { 0x4F84BC }
    procedure ReadFromFiler(Reader: TVirtualReader); override;            { 0x4F84D4 }
    procedure AfterObjectCreatedByReader(Sender: TObject); override;      { 0x4F8518 }
    function Sub_004F8540(AnID: Integer): TSkeletonBone; virtual;         { slot $50 BoneByID }
    function Sub_004F8574(const AName: AnsiString): TSkeletonBone; virtual; { slot $54 BoneByName }
    procedure Sub_004F862C(var rci: TRenderContextInfo); virtual; abstract; { slot $58 BuildList }
    procedure Sub_004F85A8; virtual;                                      { slot $5C PrepareGlobalMatrices }
    function Sub_004F8538(Index: Integer): TSkeletonBone;                 { GetSkeletonBone }
    property GlobalMatrix: TMatrix read FGlobalMatrix;
  end;

  { VMT 0x4F5C1C, $60 }
  TSkeletonRootBoneList = class(TSkeletonBoneList)
  public
    procedure WriteToFiler(Writer: TVirtualWriter); override;             { 0x4F85D0 }
    procedure ReadFromFiler(Reader: TVirtualReader); override;            { 0x4F85E8 }
    procedure Sub_004F862C(var rci: TRenderContextInfo); override;        { 0x4F862C }
  end;

  { VMT 0x4F5D1C, $70 }
  TSkeletonBone = class(TSkeletonBoneList)
  public
    FOwner: TSkeletonBoneList;                   { 60 }
    FBoneID: Integer;                            { 64 }
    FName: AnsiString;                           { 68 }
    FColor: Cardinal;                            { 6C }
    constructor Create; override;                                         { 0x4F86C8 }
    destructor Destroy; override;                                         { 0x4F8704 }
    procedure WriteToFiler(Writer: TVirtualWriter); override;             { 0x4F8738 }
    procedure ReadFromFiler(Reader: TVirtualReader); override;            { 0x4F8774 }
    procedure Clean; override;                                            { 0x4F897C }
    function Sub_004F8540(AnID: Integer): TSkeletonBone; override;        { 0x4F894C }
    function Sub_004F8574(const AName: AnsiString): TSkeletonBone; override; { 0x4F8958 }
    procedure Sub_004F862C(var rci: TRenderContextInfo); override;        { 0x4F88AC }
    procedure Sub_004F85A8; override;                                     { 0x4F8998 }
    function Sub_004F8944(Index: Integer): TSkeletonBone;                 { GetSkeletonBone }
  end;

  { a skeleton collider (no class of this name is in the image; declared for the collider list items: FOwner +8,
    FBone +C, FBoneID +10 as read by 0x4F8A68 / 0x4F89E0) }
  TSkeletonCollider = class(TPersistentObject)
  public
    FOwner: TPersistentObjectList;               { 08 }
    FBone: TSkeletonBone;                        { 0C }
    FBoneID: Integer;                            { 10 }
    procedure Sub_004F89E0(Val: TSkeletonBone);                           { SetBone }
  end;

  { VMT 0x4F5E1C, $20 }
  TSkeletonColliderList = class(TPersistentObjectList)
  public
    FOwner: TPersistent;                         { 1C }
    constructor CreateOwned(AOwner: TPersistent);                         { 0x4F89EC }
    destructor Destroy; override;                                         { 0x4F8A28 }
    procedure ReadFromFiler(Reader: TVirtualReader); override;            { 0x4F8A68 }
    procedure Clear; override;                                            { 0x4F8AD8 }
    function Sub_004F8A54(Index: Integer): TSkeletonCollider;             { GetSkeletonCollider }
  end;

  { VMT 0x4F5F0C, $20 }
  TSkeleton = class(TPersistentObject)
  public
    FOwner: TOSWBaseMesh;                        { 08 }
    FRootBones: TSkeletonRootBoneList;           { 0C }
    FFrames: TSkeletonFrameList;                 { 10 }
    FCurrentFrame: TSkeletonFrame;               { 14 }
    FBonesByIDCache: TList;                      { 18 }
    FColliders: TSkeletonColliderList;           { 1C }
    constructor CreateOwned(AOwner: TOSWBaseMesh);                        { 0x4F8B14 }
    constructor Create; override;                                         { 0x4F8B4C }
    destructor Destroy; override;                                         { 0x4F8BB4 }
    procedure WriteToFiler(Writer: TVirtualWriter); override;             { 0x4F8C00 }
    procedure ReadFromFiler(Reader: TVirtualReader); override;            { 0x4F8C5C }
    function Sub_004F8CB0: TSkeletonFrame;                                { GetCurrentFrame }
    procedure Sub_004F8CD0;                                               { FlushBoneByIDCache }
    function Sub_004F8D44(AnID: Integer): TSkeletonBone;                  { BoneByID }
    procedure Sub_004F8DA8;                                               { Clear }
  end;

  { mesh object (VMT 0x4F5FD4, $60) }
  TMeshObject = class(TBaseMeshObject)
  public
    FOwner: TMeshObjectList;                     { 30 }
    FTexCoords: TAffineVectorList;               { 34 }
    FLightMapTexCoords: TTexPointList;           { 38 }
    FColors: TVectorList;                        { 3C }
    FFaceGroups: TFaceGroups;                    { 40 }
    FMode: TMeshObjectMode;                      { 44 }
    FRenderingOptions: TMeshObjectRenderingOptions; { 45 }
    FArraysDeclared: Boolean;                    { 46 }
    FLightMapArrayEnabled: Boolean;              { 47 }
    FLastLightMapIndex: Integer;                 { 48 }
    FExtraTexCoords: TList;                      { 4C }
    FPrimaryUV: Integer;                         { 50 }
    FSecondaryUV: Integer;                       { 54 }
    FLastXOpenGLTexMapping: Cardinal;            { 58 }
    FTangentSpaceBuilt: Boolean;                 { 5C }
    constructor CreateOwned(AOwner: TMeshObjectList);                     { 0x4F8E8C }
    constructor Create; override;                                         { 0x4F8EDC }
    destructor Destroy; override;                                         { 0x4F8F74 }
    procedure WriteToFiler(Writer: TVirtualWriter); override;             { 0x4F8FF4 }
    procedure ReadFromFiler(Reader: TVirtualReader); override;            { 0x4F90A8 }
    procedure Sub_004F8DDC; override;                                     { 0x4F8DDC build tangent space }
    procedure Sub_004F8DEC; override;                                     { 0x4F8DEC default tangent space }
    procedure Sub_004F74BC; override;                                     { 0x4F9180 Clear }
    function Sub_004F7A74(TexCoords, Normals: TAffineVectorList): TAffineVectorList; override; { 0x4F91D0 }
    procedure Sub_004F9270; override;                                     { 0x4F9270 }
    function Sub_004F9280: Integer; virtual;                              { slot $64 TriangleCount }
    procedure Sub_004FA7F0(var rci: TRenderContextInfo); virtual;         { slot $68 PrepareBuildList }
    procedure Sub_004FA860(var rci: TRenderContextInfo); virtual;         { slot $6C BuildList }
    procedure Sub_004F9300; virtual;                                      { slot $70 }
    function Sub_004F9328(const APoint: TAffineVector): Boolean; virtual; { slot $74 PointInObject }
    function Sub_004FB5E0: Integer;                                       { = TriangleCount (name used by other units) }
    procedure Sub_004F92E8(MatLib: TOSWMaterialLibrary);                  { PrepareMaterialLibraryCache }
    procedure Sub_004F92F4;                                               { DropMaterialLibraryCache }
    procedure Sub_004F938C(const Val: TVectorList);                       { SetColors }
    procedure SetColors(const Val: TVectorList);
    function Sub_004F9398(Index: Integer): TAffineVectorList;             { ExtraTexCoords }
    function Sub_004F93D8: TAffineVectorList;                             { ExtraTexCoords(FPrimaryUV) }
    procedure Sub_004F93E4(Value: Integer);                               { SetPrimaryUV }
    function Sub_004F93F0: TAffineVectorList;                             { ExtraTexCoords(FSecondaryUV) }
    procedure Sub_004F93FC(Value: Integer);                               { SetSecondaryUV }
    procedure Sub_004F9408(Tri: Integer; var V0, V1, V2: TAffineVector);  { GetTriangleTexCoords }
    procedure Sub_004F9568(Tri: Integer; var V0, V1, V2: TAffineVector);  { GetTriangleNormals }
    procedure Sub_004F96C8(Tri: Integer; AList: TAffineVectorList; var V0, V1, V2: TAffineVector); { GetTriangleData }
    procedure Sub_004F9B34(Tri: Integer; AList: TAffineVectorList; const V0, V1, V2: TAffineVector); { AccumulateTriangleData }
    procedure Sub_004FA014(BuildBinormals: Boolean = True; BuildTangents: Boolean = True); { BuildTangentSpace }
    procedure Sub_004FA3E4(var mrci: TRenderContextInfo; EvenIfAlreadyDeclared: Boolean = False); { DeclareArraysToOpenGL }
    procedure Sub_004FA650(var mrci: TRenderContextInfo);                 { DisableOpenGLArrays }
    procedure Sub_004FA768(var mrci: TRenderContextInfo);                 { EnableLightMapArray }
    procedure Sub_004FA7B0(var mrci: TRenderContextInfo);                 { DisableLightMapArray }
    property Owner: TMeshObjectList read FOwner;
    property Mode: TMeshObjectMode read FMode write FMode;
    property TexCoords: TAffineVectorList read FTexCoords;
    property LightMapTexCoords: TTexPointList read FLightMapTexCoords;
    property Colors: TVectorList read FColors write Sub_004F938C;
    property FaceGroups: TFaceGroups read FFaceGroups;
    property RenderingOptions: TMeshObjectRenderingOptions read FRenderingOptions write FRenderingOptions;
  end;

  { the mesh objects of a mesh (VMT 0x4F60D8, $2C) }
  TMeshObjectList = class(TPersistentObjectList)
  public
    FOwner: TPersistent;                         { 1C TOSWBaseMesh (XMeshObjectsLibrary stores other owners) }
    Field20: Integer;                            { 20 render mode: 0 morph, 1, 2 skinned (read by XBaseActor/XLODActor) }
    FCachedMorphCount: Integer;                  { 24 also the frame count written by the OSS loader }
    FFastMorphVertices: TAffineVectorList;       { 28 }
    constructor CreateOwned(AOwner: TOSWBaseMesh);                        { 0x4FAC98 }
    destructor Destroy; override;                                         { 0x4FACE4 }
    procedure ReadFromFiler(Reader: TVirtualReader); override;            { 0x4FAD10 }
    procedure Clear; override;                                            { 0x4FB2A0 }
    procedure Sub_004FADA8(var rci: TRenderContextInfo); virtual;         { slot $50 PrepareBuildList }
    procedure Sub_004FADDC(var rci: TRenderContextInfo); virtual;         { slot $54 BuildList }
    procedure Sub_004FB560; virtual;                                      { slot $58 }
    procedure Sub_004FAD58(MatLib: TOSWMaterialLibrary);                  { PrepareMaterialLibraryCache }
    procedure Sub_004FAD84;                                               { DropMaterialLibraryCache }
    procedure Sub_004FAE10(var rci: TRenderContextInfo; Frame: Integer);  { FastMorphRender }
    procedure Sub_004FB024(Index: Integer);                               { MorphTo }
    procedure Sub_004FB068(Index1, Index2: Integer; Factor: Single);      { Lerp }
    function Sub_004FB0C0: Integer;                                       { MorphTargetCount }
    procedure Sub_004FB128;                                               { slot $40 of every mesh object }
    procedure Sub_004FB150;                                               { slot $44 of every mesh object }
    procedure Sub_004FB178(Value: Integer);                               { SetPrimaryUV }
    procedure Sub_004FB1A4(Value: Integer);                               { SetSecondaryUV }
    procedure Sub_004FB1D0(Value: Integer);                               { SetSkinVertexCount }
    procedure Sub_004FB214(Value: Integer);                               { SetSkinBoneCount }
    function Sub_004FB258: Integer;                                       { SkinVertexCount }
    function Sub_004FB2F0(Index: Integer): TMeshObject;                   { GetMeshObject }
    procedure Sub_004FB2F8(var Min, Max: TAffineVector);                  { GetExtents }
    procedure Sub_004FB3C4(const Delta: TAffineVector);                   { Translate }
    function Sub_004FB3F0(TexCoords, Normals: TAffineVectorList): TAffineVectorList; { ExtractTriangles }
    function Sub_004FB530: Integer;                                       { TriangleCount }
    function GetOwnerMesh: TOSWBaseMesh;                  { PORT: typed read of FOwner }
    property Owner: TOSWBaseMesh read GetOwnerMesh;
    property Items[Index: Integer]: TMeshObject read Sub_004FB2F0; default;
  end;

  TMeshMorphTargetList = class;

  { VMT 0x4F61C8, $34 }
  TMeshMorphTarget = class(TBaseMeshObject)
  public
    FOwner: TMeshMorphTargetList;                { 30 }
    constructor CreateOwned(AOwner: TMeshMorphTargetList);                { 0x4FB588 }
    destructor Destroy; override;                                         { 0x4FB5D8 }
    procedure WriteToFiler(Writer: TVirtualWriter); override;             { 0x4FB60C }
    procedure ReadFromFiler(Reader: TVirtualReader); override;            { 0x4FB624 }
  end;

  { VMT 0x4F62C4, $20 }
  TMeshMorphTargetList = class(TPersistentObjectList)
  public
    FOwner: TPersistent;                         { 1C }
    constructor CreateOwned(AOwner: TPersistent);                         { 0x4FB64C }
    destructor Destroy; override;                                         { 0x4FB684 }
    procedure ReadFromFiler(Reader: TVirtualReader); override;            { 0x4FB6B0 }
    procedure Clear; override;                                            { 0x4FB708 }
    procedure Sub_004FB6DC(const Delta: TAffineVector);                   { Translate }
    function Sub_004FB73C(Index: Integer): TMeshMorphTarget;              { GetMeshMorphTarget }
    property Items[Index: Integer]: TMeshMorphTarget read Sub_004FB73C; default;
  end;

  { VMT 0x4F63B4, $64 }
  TMorphableMeshObject = class(TMeshObject)
  public
    FMorphTargets: TMeshMorphTargetList;         { 60 }
    constructor Create; override;                                         { 0x4FB744 }
    destructor Destroy; override;                                         { 0x4FB78C }
    procedure WriteToFiler(Writer: TVirtualWriter); override;             { 0x4FB7BC }
    procedure ReadFromFiler(Reader: TVirtualReader); override;            { 0x4FB7E4 }
    procedure Sub_004F74BC; override;                                     { 0x4FB818 Clear }
    procedure Sub_004F7544(const Delta: TAffineVector); override;         { 0x4FB82C Translate }
    procedure Sub_004FB848(MorphTargetIndex: Integer);                    { MorphTo }
    procedure Sub_004FB88C(MorphTargetIndex1, MorphTargetIndex2: Integer; LerpFactor: Single); { Lerp }
    property MorphTargets: TMeshMorphTargetList read FMorphTargets;
  end;

  { the fork's skinned mesh object (VMT 0x4F64CC, $108; parent TMeshObject in the image) }
  TSkinnedMeshObject = class(TMeshObject)
  public
    FSkeletonFrames: TSkeletonFrameList;         { 60 one frame object per bone }
    FVerticesBonesWeights: PVerticesBoneWeights; { 64 }
    FVerticeBoneWeightCount: Integer;            { 68 }
    FVerticeBoneWeightCapacity: Integer;         { 6C }
    FBonesPerVertex: Integer;                    { 70 }
    FLastVerticeBoneWeightCount: Integer;        { 74 }
    FLastBonesPerVertex: Integer;                { 78 }
    FBaseFrames: TList;                          { 7C the OSS loader stores the frame count here (see FFrameCount) }
    FList80, FList84: TAffineVectorList;         { 80, 84 }
    FList88, FList8C: TAffineVectorList;         { 88, 8C created by slots $40/$44 }
    FList90, FList94, FList98: TAffineVectorList; { 90, 94, 98 }
    FList9C, FListA0: TAffineVectorList;         { 9C, A0 created by slots $40/$44 }
    FBoneMatrices: PMatrixArray;                 { A4 one interpolated matrix per bone }
    FFieldA8: Boolean;                           { A8 }
    FBuffers: array[0..3] of Cardinal;           { AC..B8 VBO names }
    FFieldBC: Boolean;                           { BC }
    FHandles: array[0..2] of TObject;            { C0..C8 TOSWContextHandle }
    FSkinVertexCount: Integer;                   { CC }
    FSkinBoneCount: Integer;                     { D0 }
    FFieldD4: Integer;                           { D4 }
    FUniformName: AnsiString;                    { D8 'boneMatrices[0]' }
    FMemDC, FMemE0, FMemE4, FMemE8: Pointer;     { DC, E0, E4, E8 GetMem blocks }
    FLastFrame: Integer;                         { EC }
    FFieldF0: Integer;                           { F0 }
    FFieldF4: Boolean;                           { F4 }
    FFrame1, FFrame2: Integer;                   { F8, FC }
    FFrameDelta: Single;                         { 100 }
    FInterpolate: Boolean;                       { 104 }
    constructor Create; override;                                         { 0x4FBD24 }
    destructor Destroy; override;                                         { 0x4FBEDC }
    procedure Sub_004F8DDC; override;                                     { 0x4FBC34 }
    procedure Sub_004F8DEC; override;                                     { 0x4FBCAC }
    procedure Sub_004F74BC; override;                                     { 0x505C0C Clear }
    procedure Sub_004FA860(var rci: TRenderContextInfo); override;        { 0x4FC078 BuildList }
    function Sub_004FB930: Integer;                                       { skeleton frame count }
    procedure Sub_004FB938(Value: Integer);                               { SetSkinVertexCount }
    procedure Sub_004FB9B8(Value: Integer);                               { SetSkinBoneCount }
    procedure Sub_004FBA38(Value: Integer);                               { SetVerticeBoneWeightCount }
    procedure Sub_004FBA60(Value: Integer);                               { SetVerticeBoneWeightCapacity }
    procedure Sub_004FBA70(Value: Integer);                               { SetBonesPerVertex }
    procedure Sub_004FBA80;                                               { ResizeVerticesBonesWeights }
    procedure Sub_004FBB94;                                               { free the vertex buffers }
    procedure Sub_004FBF94(var rci: TRenderContextInfo; A: Boolean; B: Boolean); { compile both passes }
    procedure Sub_004FC164(Frame: Integer; var rci: TRenderContextInfo);
    procedure Sub_004FC1B4(Frame1, Frame2: Integer; Delta: Single; var rci: TRenderContextInfo);
    procedure Sub_004FC21C(BlendFrame, Frame: Integer; T: Single; var rci: TRenderContextInfo);
    procedure Sub_004FC2E4(BlendFrame1, BlendFrame2, Frame1, Frame2: Integer; Delta, T: Single;
      var rci: TRenderContextInfo);
    procedure Sub_004FC3E0(BlendFrame, Frame: Integer; T: Single; M: PMatrix; AVertices, ANormals, ATexCoords: PAffineVectorArray;
      var ACount: Integer; var rci: TRenderContextInfo);
    procedure Sub_004FC468(BlendFrame1, BlendFrame2, Frame1, Frame2: Integer; Delta, T: Single; M: PMatrix;
      AVertices, ANormals, ATexCoords: PAffineVectorArray; var ACount: Integer; var rci: TRenderContextInfo);
    procedure Sub_004FC528(var rci: TRenderContextInfo);                  { render with FBoneMatrices }
    procedure Sub_004FCAB0(var rci: TRenderContextInfo);
    procedure Sub_004FD314(var rci: TRenderContextInfo);
    procedure Sub_004FE168(var rci: TRenderContextInfo);
    procedure Sub_004FF2F0(M: PMatrix; AVertices, ANormals, ATexCoords: PAffineVectorArray; var ACount: Integer;
      var rci: TRenderContextInfo);
    procedure Sub_004FF680(Frame: Integer; var rci: TRenderContextInfo);
    procedure Sub_004FFC78(Frame: Integer; var rci: TRenderContextInfo);
    procedure Sub_0050057C(Frame1, Frame2: Integer; Delta: Single; var rci: TRenderContextInfo);
    procedure Sub_00500B58(Frame1, Frame2: Integer; Delta: Single; var rci: TRenderContextInfo);
    procedure Sub_00501420(Frame: Integer; var rci: TRenderContextInfo; Compile: Boolean);
    procedure Sub_005022EC(Frame: Integer; var rci: TRenderContextInfo; Compile: Boolean);
    procedure Sub_005034D8(Frame1, Frame2: Integer; Delta: Single; var rci: TRenderContextInfo);
    procedure Sub_00504308(Frame1, Frame2: Integer; Delta: Single; var rci: TRenderContextInfo);
    procedure Sub_00505458(Frame: Integer; M: PMatrix; AVertices, ANormals, ATexCoords: PAffineVectorArray; var ACount: Integer;
      var rci: TRenderContextInfo);
    procedure Sub_00505828(Frame1, Frame2: Integer; Delta: Single; M: PMatrix; AVertices, ANormals,
      ATexCoords: PAffineVectorArray; var ACount: Integer; var rci: TRenderContextInfo);
    procedure Sub_00505CFC;                                               { free FBoneMatrices }
    procedure Sub_00505D18;                                               { free the GetMem blocks }
    procedure Sub_00505D7C(VertexID, WeightIndex, BoneID: Integer; Weight: Single); { AddWeightedBone }
    procedure Sub_00505D98(Frame: Integer; var Min, Max: TAffineVector);  { skinned extents of a frame }
    procedure Sub_00505EE4;                                               { build the base frame meshes }
    function GetFrameCount: Integer;
    procedure SetFrameCount(Value: Integer);
    property FFrameCount: Integer read GetFrameCount write SetFrameCount; { +7C as the OSS loader uses it }
  end;

  { a face group (VMT 0x4F65F4, $1C) }
  TFaceGroup = class(TPersistentObject)
  public
    FOwner: TFaceGroups;                         { 08 }
    FMaterialName: String;                       { 0C }
    FMaterialCache: TOSWLibMaterial;             { 10 }
    FLightMapIndex: Integer;                     { 14 }
    FRenderGroupID: Integer;                     { 18 }
    destructor Destroy; override;                                         { 0x5060F4 }
    procedure WriteToFiler(Writer: TVirtualWriter); override;             { 0x506128 }
    procedure ReadFromFiler(Reader: TVirtualReader); override;            { 0x506178 }
    constructor CreateOwned(AOwner: TFaceGroups); virtual;                { slot $40, 0x5060A0 }
    procedure Sub_0050798C(var mrci: TRenderContextInfo); virtual; abstract; { slot $44 BuildList }
    procedure Sub_00507B94(AList: TAffineVectorList; ATexCoords: TAffineVectorList = nil;
      ANormals: TAffineVectorList = nil); virtual;                        { slot $48 AddToTriangles (0x50630C) }
    function Sub_00506734: Integer; virtual; abstract;                    { slot $4C TriangleCount }
    procedure Sub_00506314; virtual;                                      { slot $50 Reverse }
    procedure Sub_00506318; virtual;                                      { slot $54 Prepare }
    procedure Sub_005067A4; virtual; abstract;                            { slot $58 }
    procedure Sub_005077A0(Tri: Integer; var V0, V1, V2: TAffineVector); virtual; abstract; { slot $5C TriangleVertices }
    procedure Sub_005077C8(Tri: Integer; var V0, V1, V2: TAffineVector); virtual; abstract; { slot $60 TriangleTexCoords }
    procedure Sub_005077F0(Tri: Integer; var V0, V1, V2: TAffineVector); virtual; abstract; { slot $64 TriangleNormals }
    procedure Sub_00507818(Tri: Integer; var V0, V1, V2: TAffineVector); virtual; abstract; { slot $68 SetTriangleVertices }
    procedure Sub_00507840(Tri: Integer; var V0, V1, V2: TAffineVector); virtual; abstract; { slot $6C SetTriangleTexCoords }
    procedure Sub_00507868(Tri: Integer; var V0, V1, V2: TAffineVector); virtual; abstract; { slot $70 SetTriangleNormals }
    procedure Sub_00506204(Texture: TOSWTexture; var mrci: TRenderContextInfo); { AttachLightmap }
    procedure Sub_00506264(var mrci: TRenderContextInfo);                 { AttachOrDetachLightmap }
    procedure Sub_005062D8(MatLib: TOSWMaterialLibrary);                  { PrepareMaterialLibraryCache }
    procedure Sub_00506304;                                               { DropMaterialLibraryCache }
    function Sub_00509114: Boolean;                                       { not blended }
    property Owner: TFaceGroups read FOwner;
    property MaterialName: String read FMaterialName write FMaterialName;
    property MaterialCache: TOSWLibMaterial read FMaterialCache;
  end;
  TFaceGroupClass = class of TFaceGroup;

  { VMT 0x4F6708, $24 }
  TFGVertexIndexList = class(TFaceGroup)
  public
    FVertexIndices: TIntegerList;                { 1C }
    FMode: TFaceGroupMeshMode;                   { 20 }
    constructor Create; override;                                         { 0x50631C }
    destructor Destroy; override;                                         { 0x506364 }
    procedure WriteToFiler(Writer: TVirtualWriter); override;             { 0x506394 }
    procedure ReadFromFiler(Reader: TVirtualReader); override;            { 0x5063C8 }
    procedure Sub_0050798C(var mrci: TRenderContextInfo); override;       { 0x506408 BuildList }
    procedure Sub_00507B94(AList: TAffineVectorList; ATexCoords: TAffineVectorList = nil;
      ANormals: TAffineVectorList = nil); override;                       { 0x5066E8 AddToTriangles }
    function Sub_00506734: Integer; override;                             { 0x506734 TriangleCount }
    procedure Sub_00506314; override;                                     { 0x50678C Reverse }
    procedure Sub_005067A4; override;                                     { 0x5067A4 }
    procedure Sub_005077A0(Tri: Integer; var V0, V1, V2: TAffineVector); override;
    procedure Sub_005077C8(Tri: Integer; var V0, V1, V2: TAffineVector); override;
    procedure Sub_005077F0(Tri: Integer; var V0, V1, V2: TAffineVector); override;
    procedure Sub_00507818(Tri: Integer; var V0, V1, V2: TAffineVector); override;
    procedure Sub_00507840(Tri: Integer; var V0, V1, V2: TAffineVector); override;
    procedure Sub_00507868(Tri: Integer; var V0, V1, V2: TAffineVector); override;
    procedure Sub_00506454(Source, Destination: TAffineVectorList; Indices: TIntegerList); { AddToList }
    procedure Sub_00506798(Idx: Integer);                                 { Add }
    procedure Sub_00506E60(Tri: Integer; V: PAffineVectorArray; L: TIntegerList; var A, B, C: TAffineVector); { triangle of a list }
    procedure Sub_00507300(Tri: Integer; V: PAffineVectorArray; L: TIntegerList; var A, B, C: TAffineVector); { set triangle of a list }
    property VertexIndices: TIntegerList read FVertexIndices;
    property Mode: TFaceGroupMeshMode read FMode write FMode;
  end;

  { VMT 0x4F6818, $2C }
  TFGVertexNormalTexIndexList = class(TFGVertexIndexList)
  public
    FNormalIndices: TIntegerList;                { 24 }
    FTexCoordIndices: TIntegerList;              { 28 }
    constructor Create; override;                                         { 0x507890 }
    destructor Destroy; override;                                         { 0x5078E4 }
    procedure WriteToFiler(Writer: TVirtualWriter); override;             { 0x50791C }
    procedure ReadFromFiler(Reader: TVirtualReader); override;            { 0x50794C }
    procedure Sub_0050798C(var mrci: TRenderContextInfo); override;       { 0x50798C BuildList }
    procedure Sub_00507B94(AList: TAffineVectorList; ATexCoords: TAffineVectorList = nil;
      ANormals: TAffineVectorList = nil); override;                       { 0x507B94 AddToTriangles }
    procedure Sub_005067A4; override;                                     { 0x507C14 }
    procedure Sub_005077C8(Tri: Integer; var V0, V1, V2: TAffineVector); override; { 0x508298 }
    procedure Sub_005077F0(Tri: Integer; var V0, V1, V2: TAffineVector); override; { 0x5082E8 }
    procedure Sub_00507840(Tri: Integer; var V0, V1, V2: TAffineVector); override; { 0x508338 }
    procedure Sub_00507868(Tri: Integer; var V0, V1, V2: TAffineVector); override; { 0x508388 }
    procedure Sub_00507BE8(VertexIdx, NormalIdx, TexCoordIdx: Integer);   { Add }
    property NormalIndices: TIntegerList read FNormalIndices;
    property TexCoordIndices: TIntegerList read FTexCoordIndices;
  end;

  { VMT 0x4F6938, $28 }
  TFGIndexTexCoordList = class(TFGVertexIndexList)
  public
    FTexCoords: TAffineVectorList;               { 24 }
    constructor Create; override;                                         { 0x5083D8 }
    destructor Destroy; override;                                         { 0x50841C }
    procedure WriteToFiler(Writer: TVirtualWriter); override;             { 0x50844C }
    procedure ReadFromFiler(Reader: TVirtualReader); override;            { 0x508474 }
    procedure Sub_0050798C(var mrci: TRenderContextInfo); override;       { 0x5084A8 BuildList }
    procedure Sub_00507B94(AList: TAffineVectorList; ATexCoords: TAffineVectorList = nil;
      ANormals: TAffineVectorList = nil); override;                       { 0x508818 AddToTriangles }
    procedure Sub_005067A4; override;                                     { 0x50897C }
    procedure Sub_005077C8(Tri: Integer; var V0, V1, V2: TAffineVector); override; { 0x508F6C }
    procedure Sub_00507840(Tri: Integer; var V0, V1, V2: TAffineVector); override; { 0x508F8C }
    procedure Sub_00508954(Idx: Integer; S, T: Single);                   { Add }
    property TexCoords: TAffineVectorList read FTexCoords;
  end;

  { the face groups of a mesh object (VMT 0x4F6A4C, $20) }
  TFaceGroups = class(TPersistentObjectList)
  public
    FOwner: TMeshObject;                         { 1C }
    constructor CreateOwned(AOwner: TMeshObject);                         { 0x508FAC }
    destructor Destroy; override;                                         { 0x508FE4 }
    procedure ReadFromFiler(Reader: TVirtualReader); override;            { 0x509010 }
    procedure Clear; override;                                            { 0x50903C }
    function Sub_00509074(Index: Integer): TFaceGroup;                    { GetFaceGroup }
    procedure Sub_0050907C(MatLib: TOSWMaterialLibrary);                  { PrepareMaterialLibraryCache }
    procedure Sub_005090A8;                                               { DropMaterialLibraryCache }
    procedure Sub_005090CC(AList, ATexCoords, ANormals: TAffineVectorList); { AddToTriangles }
    procedure Sub_00509174;                                               { SortByMaterial }
    procedure Sub_0050919C;                                               { slot $58 of every face group }
    property Owner: TMeshObject read FOwner;
    property Items[Index: Integer]: TFaceGroup read Sub_00509074; default;
  end;

  { base mesh (VMT 0x4F6C38, InstanceSize $DC) }
  TOSWBaseMesh = class(TOSWSceneObject)
  public
    FNormalsOrientation: TMeshNormalsOrientation; { A8 }
    FMaterialLibrary: TOSWMaterialLibrary;        { AC }
    FLightmapLibrary: TOSWMaterialLibrary;        { B0 }
    FField0225: TVector;                          { B4 cached AxisAlignedDimensionsUnscaled, X = -1 if invalid }
    FUseMeshMaterials: Boolean;                   { C4 }
    FOverlaySkeleton: Boolean;                    { C5 }
    FIgnoreMissingTextures: Boolean;              { C6 }
    FAutoCentering: TMeshAutoCenterings;          { C7 }
    FAutoScaling: TOSWCoordinates;                { C8 }
    FField0465: Boolean;                          { CC material library cache prepared }
    FConnectivity: TObject;                       { D0 }
    FMeshObjects: TMeshObjectList;                { D4 }
    FSkeleton: TSkeleton;                         { D8 }
    procedure SetMaterialLibrary(Value: TOSWMaterialLibrary);   { 0x5098C4 }
    procedure SetLightmapLibrary(Value: TOSWMaterialLibrary);   { 0x509920 }
    procedure SetNormalsOrientation(Value: TMeshNormalsOrientation); { 0x509968 }
    procedure SetUseMeshMaterials(Value: Boolean);              { 0x509CAC }
  protected
    procedure Notification(AComponent: TComponent; Operation: TOperation); override; { 0x509980 }
  public
    constructor Create(AOwner: TComponent); override;           { 0x509214 }
    destructor Destroy; override;                               { 0x5092D0 }
    procedure Assign(Source: TPersistent); override;            { 0x509328 }
    procedure Sub_004C99A8; override;                           { slot 16 DestroyHandle, 0x509A80 }
    function Sub_004CA690: TVector; override;                   { slot 21 AxisAlignedDimensionsUnscaled, 0x5099C4 }
    function Sub_004CA8F4(const RayStart, RayVector: TVector; IntersectPoint: PVector = nil;
      IntersectNormal: PVector = nil): Boolean; override;       { slot 25 RayCastIntersect, 0x509EA4 }
    function Sub_004CA980(const SilhouetteParameters: TOSWSilhouetteParameters): TOSWSilhouette; override; { slot 26, 0x50A048 }
    procedure Sub_004C9A0C(var rci: TRenderContextInfo); override; { slot 36 BuildList, 0x509CE0 }
    procedure Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override; { slot 38 DoRender, 0x509CFC }
    procedure Sub_004CB85C; override;                           { slot 40 StructureChanged, 0x509E78 }
    procedure Sub_00509AAC(AFile: TVectorFile); virtual;        { slot B0 PrepareVectorFile }
    procedure Sub_00509C08; virtual;                            { slot B4 }
    procedure Sub_00509C6C(var rci: TRenderContextInfo); overload; virtual; { slot B8 PrepareBuildList }
    function Sub_00509C98: TMeshObjectList; virtual;            { slot BC MeshObjects }
    procedure Sub_00509CA0(Source: TPersistent); virtual;       { slot C0 }
    procedure Sub_00509ABC; virtual;                            { slot C4 PerformAutoCentering }
    procedure Sub_00509B78; virtual;                            { slot C8 PerformAutoScaling }
    procedure Sub_00509408(const AFileName: String); virtual;   { slot CC LoadFromFile }
    procedure Sub_00509468(const AFileName: String; AStream: TStream); virtual; { slot D0 LoadFromStream }
    procedure Sub_0050956C(const AFileName: String); virtual;   { slot D4 SaveToFile }
    procedure Sub_005095CC(const AFileName: String; AStream: TStream); virtual; { slot D8 SaveToStream }
    procedure Sub_00509648(const AFileName: String); virtual;   { slot DC AddDataFromFile }
    procedure Sub_005096A8(const AFileName: String; AStream: TStream); virtual; { slot E0 AddDataFromStream }
    procedure Sub_00509758(var Min, Max: TAffineVector);        { GetExtents }
    procedure Sub_00509834(var Result_: TAffineVector);         { GetBarycenter }
    procedure Sub_00509C14;                                     { PrepareMaterialLibraryCache }
    procedure Sub_00509C48;                                     { DropMaterialLibraryCache }
    property MeshObjects: TMeshObjectList read FMeshObjects;
    property Skeleton: TSkeleton read FSkeleton;
    property AutoScaling: TOSWCoordinates read FAutoScaling;
  published
    property AutoCentering: TMeshAutoCenterings read FAutoCentering write FAutoCentering default [];
    property MaterialLibrary: TOSWMaterialLibrary read FMaterialLibrary write SetMaterialLibrary;
    property LightmapLibrary: TOSWMaterialLibrary read FLightmapLibrary write SetLightmapLibrary;
    property UseMeshMaterials: Boolean read FUseMeshMaterials write SetUseMeshMaterials default True;
    property NormalsOrientation: TMeshNormalsOrientation read FNormalsOrientation write SetNormalsOrientation
      default mnoDefault;
    property IgnoreMissingTextures: Boolean read FIgnoreMissingTextures write FIgnoreMissingTextures;
  end;

var
  { 0x8F5C68 (initial True) }
  vGLVectorFileObjectsAllocateMaterials: Boolean = True;
  { 0x8F5C74 / 0x8F5C78: counters of the blended skinned renders }
  G008F5C74: Integer;
  G008F5C78: Integer;
  { 0x8F5C70 / 0x8F5C7C: counters of the pooled skinned renders and their bones }
  G008F5C70: Integer;
  G008F5C6C: Integer;
  G008F5C7C: Integer;
  { 0x8F5C80 / 0x8F5C84 / 0x8F5C88: counters of the shader skinned renders (per frame / blended) and their bones }
  G008F5C80: Integer;
  G008F5C84: Integer;
  G008F5C88: Integer;
  { 0x8F5C8C: the render group id of BuildList (initial 1) }
  vNextRenderGroupID: Integer = 1;
  { 0x902EE8 }
  vVectorFileFormats: TVectorFileFormatsList;
  { 0x902EEC (freed at finalization only) }
  G00902EEC: TObject;

function Sub_004F7094: TVectorFileFormatsList;                   { GetVectorFileFormats }
procedure Sub_004F70B4(const AExtension, ADescription: String; AClass: TVectorFileClass); { RegisterVectorFileFormat }
function Sub_00509130(Item1, Item2: TObject): Integer;           { face group sort compare }
{ PORT: whether a skinned mesh is drawn by its tangent-space variant under the given special tags }
function SkinnedMeshUsesTangents(Obj: TSkinnedMeshObject; Tags: TOSWSpecialTags): Boolean;
{ PORT: the display list handle the skinned mesh renderers (0x4FD314, 0x4FE168, 0x501420, 0x5022EC, 0x5034D8,
  0x504308) compile into: the game creates a TOSWListHandle (class 0x4BF33C), the port created a TOSWVirtualHandle
  (no allocator: name 0, glNewList(0) failed and the following glEndList had no open list) }
function PortNewSkinListHandle: TObject;

implementation

uses
  Math, StrUtils, D7StrUtils, OSWOpenGL, OSWXOpenGL, OSWContext, OSWMeshUtils, OSWUtils, OSWBaseMeshSilhouette;

resourcestring
  { 0x4C62C4 (resourcestring 65200) }
  glsUnknownExtension = 'Unknown file extension (%s), maybe you forgot to add the support unit to your uses? (%s?)';

{ ---------------------------------------------------------------- vector file formats }

{ 0x4F7094 }
function PortNewSkinListHandle: TObject;
begin
  Result := TOSWListHandle.Create;
end;

function Sub_004F7094: TVectorFileFormatsList;
begin
  if not Assigned(vVectorFileFormats) then
    vVectorFileFormats := TVectorFileFormatsList.Create;
  Result := vVectorFileFormats;
end;

{ 0x4F70B4 }
procedure Sub_004F70B4(const AExtension, ADescription: String; AClass: TVectorFileClass);
begin
  RegisterClass(AClass);
  Sub_004F7094.Sub_004F7108(AExtension, ADescription, 0, AClass);
end;

{ 0x4F70DC }
destructor TVectorFileFormatsList.Destroy;
begin
  Clean;
  inherited Destroy;
end;

{ 0x4F7108 }
procedure TVectorFileFormatsList.Sub_004F7108(const Ext, Desc: String; DescID: Integer; AClass: TVectorFileClass);
var
  NewRec: TVectorFileFormat;
begin
  NewRec := TVectorFileFormat.Create;
  NewRec.Extension := D7AnsiLowerCase(Ext);
  NewRec.VectorFileClass := AClass;
  NewRec.Description := Desc;
  NewRec.DescResID := DescID;
  Add(NewRec);
end;

{ 0x4F7194 }
function TVectorFileFormatsList.Sub_004F7194(Ext: String): TVectorFileClass;
var
  I: Integer;
begin
  Ext := D7AnsiLowerCase(Ext);
  for I := Count - 1 downto 0 do
    with TVectorFileFormat(Items[I]) do
      if Extension = Ext then
      begin
        Result := VectorFileClass;
        Exit;
      end;
  Result := nil;
end;

{ 0x4F722C }
function TVectorFileFormatsList.Sub_004F722C(const FileName: String): TVectorFileClass;
var
  Ext: String;
begin
  Ext := ExtractFileExt(FileName);
  System.Delete(Ext, 1, 1);
  Result := Sub_004F7194(Ext);
  if not Assigned(Result) then
    raise EInvalidVectorFile.CreateFmt(glsUnknownExtension, [Ext, 'OSWFile' + UpperCase(Ext)]);
end;

{ ---------------------------------------------------------------- TBaseMeshObject }

{ 0x4F7318 }
constructor TBaseMeshObject.Create;
begin
  FVertices := TAffineVectorList.Create;
  FNormals := TAffineVectorList.Create;
  FVisible := True;
  FExtentMin := NullVector;
  FExtentMax := NullVector;
  inherited Create;
end;

{ 0x4F739C }
destructor TBaseMeshObject.Destroy;
begin
  FNormals.Free;
  FVertices.Free;
  inherited Destroy;
end;

{ 0x4F73D4 }
procedure TBaseMeshObject.WriteToFiler(Writer: TVirtualWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(1);
  Writer.WriteString(FName);
  FVertices.WriteToFiler(Writer);
  FNormals.WriteToFiler(Writer);
  Writer.WriteBoolean(FVisible);
end;

{ 0x4F741C }
procedure TBaseMeshObject.ReadFromFiler(Reader: TVirtualReader);
var
  ArchiveVersion: Integer;
begin
  inherited ReadFromFiler(Reader);
  ArchiveVersion := Reader.ReadInteger;
  if ArchiveVersion in [0..1] then
  begin
    FName := Reader.ReadString;
    FVertices.ReadFromFiler(Reader);
    FNormals.ReadFromFiler(Reader);
    if ArchiveVersion >= 1 then
      FVisible := Reader.ReadBoolean
    else
      FVisible := True;
  end
  else
    Sub_0089D870(ArchiveVersion);
end;

{ 0x4F74BC }
procedure TBaseMeshObject.Sub_004F74BC;
begin
  FNormals.Sub_004A96C4;
  FVertices.Sub_004A96C4;
end;

{ 0x4F74D4 }
procedure TBaseMeshObject.Sub_004F74D4(var Min, Max: TAffineVector);
begin
  FVertices.GetExtents(Min, Max);
end;

{ 0x4F74E0 }
procedure TBaseMeshObject.Sub_004F74E0;
begin
  if Sub_004A3858(FExtentMin, FExtentMax) and Sub_004A3858(FExtentMin, NullVector) then
    Sub_004F74D4(FExtentMin, FExtentMax);
end;

{ 0x4F7514 }
procedure TBaseMeshObject.Sub_004F7514(var CurrentSum: TAffineVector; var Nb: Integer);
begin
  Sub_004A23F8(CurrentSum, FVertices.Sum);
  Nb := Nb + FVertices.Count;
end;

{ 0x4F7544 }
procedure TBaseMeshObject.Sub_004F7544(const Delta: TAffineVector);
begin
  FVertices.Translate(Delta);
end;

{ 0x4F75BC BuildNormals (with the nested routine 0x4F7554) }
procedure TBaseMeshObject.Sub_004F75BC(VertexIndices: TIntegerList; Mode: TMeshObjectMode;
  NormalIndices: TIntegerList);
var
  I, Base: Integer;
  N: TAffineVector;
  NewNormals: TIntegerList;

  function TranslateNewNormal(VertexIndex: Integer; var Delta: TAffineVector): Integer;
  begin
    Result := NewNormals.Sub_004AA618(VertexIndex);
    if Result < Base then
    begin
      Result := Normals.Sub_004A9C10(NullVector);
      NewNormals.Sub_004AA664(VertexIndex, Result);
    end;
    Sub_004A23F8(Normals.List^[Result], Delta);
  end;

begin
  if not Assigned(NormalIndices) then
  begin
    { build bijection }
    Normals.Sub_004A96C4;
    Normals.Sub_004A95B4(Vertices.Count);
    case Mode of
      momTriangles:
        begin
          I := 0;
          while I <= VertexIndices.Count - 3 do
          begin
            Sub_004A569C(Vertices.Sub_004A9D98(VertexIndices.Sub_004AA618(I + 0)),
              Vertices.Sub_004A9D98(VertexIndices.Sub_004AA618(I + 1)),
              Vertices.Sub_004A9D98(VertexIndices.Sub_004AA618(I + 2)), N);
            Normals.Sub_004A9EF0(VertexIndices.Sub_004AA618(I + 0), N);
            Normals.Sub_004A9EF0(VertexIndices.Sub_004AA618(I + 1), N);
            Normals.Sub_004A9EF0(VertexIndices.Sub_004AA618(I + 2), N);
            Inc(I, 3);
          end;
        end;
      momTriangleStrip:
        begin
          I := 0;
          while I <= VertexIndices.Count - 3 do
          begin
            if (I and 1) = 0 then
              Sub_004A569C(Vertices.Sub_004A9D98(VertexIndices.Sub_004AA618(I + 0)),
                Vertices.Sub_004A9D98(VertexIndices.Sub_004AA618(I + 1)),
                Vertices.Sub_004A9D98(VertexIndices.Sub_004AA618(I + 2)), N)
            else
              Sub_004A569C(Vertices.Sub_004A9D98(VertexIndices.Sub_004AA618(I + 0)),
                Vertices.Sub_004A9D98(VertexIndices.Sub_004AA618(I + 2)),
                Vertices.Sub_004A9D98(VertexIndices.Sub_004AA618(I + 1)), N);
            Normals.Sub_004A9EF0(VertexIndices.Sub_004AA618(I + 0), N);
            Normals.Sub_004A9EF0(VertexIndices.Sub_004AA618(I + 1), N);
            Normals.Sub_004A9EF0(VertexIndices.Sub_004AA618(I + 2), N);
            Inc(I, 1);
          end;
        end;
    end;
    Normals.Sub_004A9FF8;
  end
  else
  begin
    { add new normals }
    Base := Normals.Count;
    NewNormals := TIntegerList.Create;
    NewNormals.Sub_004AA6A8(-1, 0, Vertices.Count);
    case Mode of
      momTriangles:
        begin
          I := 0;
          while I <= VertexIndices.Count - 3 do
          begin
            Sub_004A569C(Vertices.Sub_004A9D98(VertexIndices.Sub_004AA618(I + 0)),
              Vertices.Sub_004A9D98(VertexIndices.Sub_004AA618(I + 1)),
              Vertices.Sub_004A9D98(VertexIndices.Sub_004AA618(I + 2)), N);
            NormalIndices.Sub_004AA56C(TranslateNewNormal(VertexIndices.Sub_004AA618(I + 0), N));
            NormalIndices.Sub_004AA56C(TranslateNewNormal(VertexIndices.Sub_004AA618(I + 1), N));
            NormalIndices.Sub_004AA56C(TranslateNewNormal(VertexIndices.Sub_004AA618(I + 2), N));
            Inc(I, 3);
          end;
        end;
      momTriangleStrip:
        begin
          I := 0;
          while I <= VertexIndices.Count - 3 do
          begin
            if (I and 1) = 0 then
              Sub_004A569C(Vertices.Sub_004A9D98(VertexIndices.Sub_004AA618(I + 0)),
                Vertices.Sub_004A9D98(VertexIndices.Sub_004AA618(I + 1)),
                Vertices.Sub_004A9D98(VertexIndices.Sub_004AA618(I + 2)), N)
            else
              Sub_004A569C(Vertices.Sub_004A9D98(VertexIndices.Sub_004AA618(I + 0)),
                Vertices.Sub_004A9D98(VertexIndices.Sub_004AA618(I + 2)),
                Vertices.Sub_004A9D98(VertexIndices.Sub_004AA618(I + 1)), N);
            NormalIndices.Sub_004AA56C(TranslateNewNormal(VertexIndices.Sub_004AA618(I + 0), N));
            NormalIndices.Sub_004AA56C(TranslateNewNormal(VertexIndices.Sub_004AA618(I + 1), N));
            NormalIndices.Sub_004AA56C(TranslateNewNormal(VertexIndices.Sub_004AA618(I + 2), N));
            Inc(I, 1);
          end;
        end;
    end;
    for I := Base to Normals.Count - 1 do
      Sub_004A328C(Normals.List^[I]);
    NewNormals.Free;
  end;
end;

{ 0x4F7A74 }
function TBaseMeshObject.Sub_004F7A74(TexCoords, Normals: TAffineVectorList): TAffineVectorList;
begin
  Result := TAffineVectorList.Create;
  if (FVertices.Count mod 3) = 0 then
  begin
    Result.Assign(FVertices);
    if Assigned(Normals) then
      Normals.Assign(FNormals);
  end;
end;

{ 0x4F7ABC }
procedure TBaseMeshObject.Sub_004F7ABC(const Val: TAffineVectorList);
begin
  FVertices.Assign(Val);
end;

{ 0x4F7AC8 }
procedure TBaseMeshObject.Sub_004F7AC8(const Val: TAffineVectorList);
begin
  FNormals.Assign(Val);
end;

{ ---------------------------------------------------------------- TSkeletonFrame }

{ 0x4F7AD4 }
constructor TSkeletonFrame.CreateOwned(AOwner: TSkeletonFrameList);
begin
  FOwner := AOwner;
  if Assigned(AOwner) then
    AOwner.Add(Self);
  Create;
end;

{ 0x4F7B1C }
constructor TSkeletonFrame.Create;
begin
  inherited Create;
  FPosition := TAffineVectorList.Create;
  FRotation := TAffineVectorList.Create;
  FQuaternion := TQuaternionList.Create;
  FTransformMode := sftRotation;
end;

{ 0x4F7B84 }
destructor TSkeletonFrame.Destroy;
begin
  Sub_004F7FD4;
  FRotation.Free;
  FPosition.Free;
  FQuaternion.Free;
  inherited Destroy;
end;

{ 0x4F7BC8 }
procedure TSkeletonFrame.WriteToFiler(Writer: TVirtualWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(1);
  Writer.WriteString(FName);
  FPosition.WriteToFiler(Writer);
  FRotation.WriteToFiler(Writer);
  FQuaternion.WriteToFiler(Writer);
  Writer.WriteInteger(Ord(FTransformMode));
end;

{ 0x4F7C1C }
procedure TSkeletonFrame.ReadFromFiler(Reader: TVirtualReader);
var
  ArchiveVersion: Integer;
begin
  inherited ReadFromFiler(Reader);
  ArchiveVersion := Reader.ReadInteger;
  if (ArchiveVersion = 0) or (ArchiveVersion = 1) then
  begin
    FName := Reader.ReadString;
    FPosition.ReadFromFiler(Reader);
    FRotation.ReadFromFiler(Reader);
    if ArchiveVersion = 1 then
    begin
      FQuaternion.ReadFromFiler(Reader);
      FTransformMode := TSkeletonFrameTransform(Byte(Reader.ReadInteger));
    end;
  end
  else
    Sub_0089D870(ArchiveVersion);
  Sub_004F7FD4;
end;

{ 0x4F7CC8 LocalMatrixList }
function TSkeletonFrame.Sub_004F7CC8: PMatrixArray;
var
  I: Integer;
  S, C: Single;
  Mat, RMat: TMatrix;
  Quat: TQuaternion;
begin
  if not Assigned(FLocalMatrixList) then
  begin
    case FTransformMode of
      sftRotation:
        begin
          FLocalMatrixList := AllocMem(SizeOf(TMatrix) * Rotation.Count);
          for I := 0 to Rotation.Count - 1 do
          begin
            if Rotation.Sub_004A9D98(I)[0] <> 0 then
            begin
              Sub_004A6634(Rotation.Sub_004A9D98(I)[0], S, C);
              Mat := Sub_004A3E68(S, C);
            end
            else
              Mat := IdentityHmgMatrix;
            if Rotation.Sub_004A9D98(I)[1] <> 0 then
            begin
              Sub_004A6634(Rotation.Sub_004A9D98(I)[1], S, C);
              RMat := Sub_004A3EAC(S, C);
              Mat := Sub_004A405C(Mat, RMat);
            end;
            if Rotation.Sub_004A9D98(I)[2] <> 0 then
            begin
              Sub_004A6634(Rotation.Sub_004A9D98(I)[2], S, C);
              RMat := Sub_004A3EF0(S, C);
              Mat := Sub_004A405C(Mat, RMat);
            end;
            Mat[3][0] := Position.Sub_004A9D98(I)[0];
            Mat[3][1] := Position.Sub_004A9D98(I)[1];
            Mat[3][2] := Position.Sub_004A9D98(I)[2];
            FLocalMatrixList^[I] := Mat;
          end;
        end;
      sftQuaternion:
        begin
          FLocalMatrixList := AllocMem(SizeOf(TMatrix) * Quaternion.Count);
          for I := 0 to Quaternion.Count - 1 do
          begin
            Quat := Quaternion.Sub_004AA9D0(I);
            Mat := Sub_004A5F08(Quat);
            Mat[3][0] := Position.Sub_004A9D98(I)[0];
            Mat[3][1] := Position.Sub_004A9D98(I)[1];
            Mat[3][2] := Position.Sub_004A9D98(I)[2];
            Mat[3][3] := 1;
            FLocalMatrixList^[I] := Mat;
          end;
        end;
    end;
  end;
  Result := FLocalMatrixList;
end;

{ 0x4F7FD4 }
procedure TSkeletonFrame.Sub_004F7FD4;
begin
  if Assigned(FLocalMatrixList) then
  begin
    FreeMem(FLocalMatrixList);
    FLocalMatrixList := nil;
  end;
end;

{ 0x4F7FEC }
procedure TSkeletonFrame.Sub_004F7FEC;
begin
  FQuaternion.Sub_004A96C4;
  FRotation.Sub_004A96C4;
  FPosition.Sub_004A96C4;
  Sub_004F7FD4;
end;

{ 0x4F8010 }
function TSkeletonFrame.Sub_004F8010: Integer;
begin
  if FTransformMode = sftRotation then
    Result := FRotation.Count
  else
    Result := FQuaternion.Count;
end;

{ 0x4F8024: pairs of lines "x y z" / "x y z w"; the quaternion is stored conjugated }
procedure TSkeletonFrame.Sub_004F8024(AList: TStrings);
var
  S: AnsiString;
  I, Start, P: Integer;
  V: TAffineVector;
  Q: TVector;
begin
  FTransformMode := sftQuaternion;
  Sub_004F7FEC;
  try
    for I := 0 to AList.Count div 2 - 1 do
    begin
      V := NullVector;
      S := AList[I * 2];
      Start := 1;
      P := PosEx(' ', S, Start);
      if P > 0 then
      begin
        V[0] := Sub_0089A5D4(Copy(S, Start, P - Start), 0);
        Start := P + 1;
        P := PosEx(' ', S, Start);
        V[1] := Sub_0089A5D4(Copy(S, Start, P - Start), 0);
        Start := P + 1;
        P := Length(S);
        V[2] := Sub_0089A5D4(Copy(S, Start, P), 0);
      end;
      FPosition.Sub_004A9C10(V);
      Q := NullHmgVector;
      S := AList[I * 2 + 1];
      Start := 1;
      P := PosEx(' ', S, Start);
      if P > 0 then
      begin
        Q[0] := Sub_0089A5D4(Copy(S, Start, P - Start), 0);
        Start := P + 1;
        P := PosEx(' ', S, Start);
        Q[1] := Sub_0089A5D4(Copy(S, Start, P - Start), 0);
        Start := P + 1;
        P := PosEx(' ', S, Start);
        Q[2] := Sub_0089A5D4(Copy(S, Start, P - Start), 0);
        Start := P + 1;
        P := Length(S);
        Q[3] := Sub_0089A5D4(Copy(S, Start, P), 0);
      end;
      FQuaternion.Sub_004AA990(-Q[0], -Q[1], -Q[2], Q[3]);
    end;
  finally
  end;
end;

{ ---------------------------------------------------------------- TSkeletonFrameList }

{ 0x4F8308 }
constructor TSkeletonFrameList.CreateOwned(AOwner: TPersistent);
begin
  FOwner := AOwner;
  Create;
end;

{ 0x4F8340 }
destructor TSkeletonFrameList.Destroy;
begin
  Clear;
  inherited Destroy;
end;

{ 0x4F836C }
procedure TSkeletonFrameList.ReadFromFiler(Reader: TVirtualReader);
var
  I: Integer;
begin
  inherited ReadFromFiler(Reader);
  for I := 0 to Count - 1 do
    Sub_004F8404(I).FOwner := Self;
end;

{ 0x4F8398 }
procedure TSkeletonFrameList.Clear;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    with Sub_004F8404(I) do
    begin
      FOwner := nil;
      Free;
    end;
  inherited Clear;
end;

{ 0x4F83CC: Dest := MatrixLerp(Frame(Index).LocalMatrixList[Frame1], [Frame2], Factor) }
procedure TSkeletonFrameList.Sub_004F83CC(Dest: PMatrix; Index, Frame1, Frame2: Integer; Factor: Single);
var
  P: PMatrixArray;
begin
  P := Sub_004F8404(Index).Sub_004F7CC8;
  Dest^ := Sub_004A2C34(P^[Frame1], P^[Frame2], Factor);
end;

{ 0x4F8404 }
function TSkeletonFrameList.Sub_004F8404(Index: Integer): TSkeletonFrame;
begin
  Result := TSkeletonFrame(List^[Index]);
end;

{ ---------------------------------------------------------------- TSkeletonBoneList }

{ 0x4F8444 }
constructor TSkeletonBoneList.Create;
begin
  inherited Create;
  FGlobalMatrix := IdentityHmgMatrix;
end;

{ 0x4F840C }
constructor TSkeletonBoneList.CreateOwned(AOwner: TSkeleton);
begin
  FSkeleton := AOwner;
  Create;
end;

{ 0x4F8490 }
destructor TSkeletonBoneList.Destroy;
begin
  Clean;
  inherited Destroy;
end;

{ 0x4F84BC }
procedure TSkeletonBoneList.WriteToFiler(Writer: TVirtualWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
end;

{ 0x4F84D4 }
procedure TSkeletonBoneList.ReadFromFiler(Reader: TVirtualReader);
var
  ArchiveVersion, I: Integer;
begin
  inherited ReadFromFiler(Reader);
  ArchiveVersion := Reader.ReadInteger;
  if ArchiveVersion <> 0 then
    Sub_0089D870(ArchiveVersion);
  for I := 0 to Count - 1 do
    Sub_004F8538(I).FOwner := Self;
end;

{ 0x4F8518 }
procedure TSkeletonBoneList.AfterObjectCreatedByReader(Sender: TObject);
begin
  with (Sender as TSkeletonBone) do
  begin
    FOwner := Self;
    FSkeleton := Self.FSkeleton;
  end;
end;

{ 0x4F8538 }
function TSkeletonBoneList.Sub_004F8538(Index: Integer): TSkeletonBone;
begin
  Result := TSkeletonBone(List^[Index]);
end;

{ 0x4F8540 }
function TSkeletonBoneList.Sub_004F8540(AnID: Integer): TSkeletonBone;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
  begin
    Result := Sub_004F8538(I).Sub_004F8540(AnID);
    if Assigned(Result) then
      Break;
  end;
end;

{ 0x4F8574 }
function TSkeletonBoneList.Sub_004F8574(const AName: AnsiString): TSkeletonBone;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
  begin
    Result := Sub_004F8538(I).Sub_004F8574(AName);
    if Assigned(Result) then
      Break;
  end;
end;

{ 0x4F85A8 }
procedure TSkeletonBoneList.Sub_004F85A8;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    Sub_004F8538(I).Sub_004F85A8;
end;

{ ---------------------------------------------------------------- TSkeletonRootBoneList }

{ 0x4F85D0 }
procedure TSkeletonRootBoneList.WriteToFiler(Writer: TVirtualWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
end;

{ 0x4F85E8 }
procedure TSkeletonRootBoneList.ReadFromFiler(Reader: TVirtualReader);
var
  ArchiveVersion, I: Integer;
begin
  inherited ReadFromFiler(Reader);
  ArchiveVersion := Reader.ReadInteger;
  if ArchiveVersion <> 0 then
    Sub_0089D870(ArchiveVersion);
  for I := 0 to Count - 1 do
    Sub_004F8538(I).FOwner := Self;
end;

{ 0x4F862C }
procedure TSkeletonRootBoneList.Sub_004F862C(var rci: TRenderContextInfo);
var
  ColorMaterial, Lighting: Boolean;
  CurColor: TVector;
  I: Integer;
begin
  ColorMaterial := stColorMaterial in rci.GLStates.States;
  Lighting := stLighting in rci.GLStates.States;
  glGetFloatv(GL_CURRENT_COLOR, @CurColor);
  glColor3f(1, 1, 1);
  for I := 0 to Count - 1 do
    Sub_004F8538(I).Sub_004F862C(rci);
  glColor4fv(@CurColor);
  rci.GLStates.Sub_0088F0E0(stLighting, Lighting);
  rci.GLStates.Sub_0088F0E0(stColorMaterial, ColorMaterial);
end;

{ ---------------------------------------------------------------- TSkeletonBone }

{ 0x4F86C8 }
constructor TSkeletonBone.Create;
begin
  FColor := $FFFFFFFF;
  inherited Create;
end;

{ 0x4F8704 }
destructor TSkeletonBone.Destroy;
begin
  if Assigned(FOwner) then
    FOwner.Remove(Self);
  inherited Destroy;
end;

{ 0x4F8738 }
procedure TSkeletonBone.WriteToFiler(Writer: TVirtualWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  Writer.WriteString(FName);
  Writer.WriteInteger(FBoneID);
  Writer.WriteInteger(Integer(FColor));
end;

{ 0x4F8774 }
procedure TSkeletonBone.ReadFromFiler(Reader: TVirtualReader);
var
  ArchiveVersion, I: Integer;
begin
  inherited ReadFromFiler(Reader);
  ArchiveVersion := Reader.ReadInteger;
  if ArchiveVersion = 0 then
  begin
    FName := Reader.ReadString;
    FBoneID := Reader.ReadInteger;
    FColor := Cardinal(Reader.ReadInteger);
  end
  else
    Sub_0089D870(ArchiveVersion);
  for I := 0 to Count - 1 do
    Sub_004F8944(I).FOwner := Self;
end;

{ 0x4F8814: glColor4f of the RGBA bytes of a colour (A is the high byte) }
procedure IssueColor(Color: Cardinal);
begin
  glColor4f((Color and $FF) / 255, ((Color shr 8) and $FF) / 255, ((Color shr 16) and $FF) / 255,
    ((Color shr 24) and $FF) / 255);
end;

{ 0x4F88AC }
procedure TSkeletonBone.Sub_004F862C(var rci: TRenderContextInfo);
var
  I: Integer;
begin
  rci.GLStates.Sub_0088FCEC(5);
  glBegin(GL_POINTS);
  IssueColor(FColor);
  glVertex3fv(@FGlobalMatrix[3]);
  glEnd;
  rci.GLStates.Sub_0088FCEC(1);
  if FOwner is TSkeletonBone then
  begin
    glBegin(GL_LINES);
    glVertex3fv(@TSkeletonBone(FOwner).FGlobalMatrix[3]);
    glVertex3fv(@FGlobalMatrix[3]);
    glEnd;
  end;
  for I := 0 to Count - 1 do
    Sub_004F8944(I).Sub_004F862C(rci);
end;

{ 0x4F8944 }
function TSkeletonBone.Sub_004F8944(Index: Integer): TSkeletonBone;
begin
  Result := TSkeletonBone(List^[Index]);
end;

{ 0x4F894C }
function TSkeletonBone.Sub_004F8540(AnID: Integer): TSkeletonBone;
begin
  if AnID = FBoneID then
    Result := Self
  else
    Result := inherited Sub_004F8540(AnID);
end;

{ 0x4F8958 }
function TSkeletonBone.Sub_004F8574(const AName: AnsiString): TSkeletonBone;
begin
  if FName = AName then
    Result := Self
  else
    Result := inherited Sub_004F8574(AName);
end;

{ 0x4F897C }
procedure TSkeletonBone.Clean;
begin
  FBoneID := 0;
  FName := '';
  inherited Clean;
end;

{ 0x4F8998 }
procedure TSkeletonBone.Sub_004F85A8;
begin
  FGlobalMatrix := Sub_004A405C(FSkeleton.Sub_004F8CB0.Sub_004F7CC8^[FBoneID], FOwner.FGlobalMatrix);
  inherited Sub_004F85A8;
end;

{ ---------------------------------------------------------------- TSkeletonCollider / list }

{ 0x4F89E0 }
procedure TSkeletonCollider.Sub_004F89E0(Val: TSkeletonBone);
begin
  if Val <> FBone then
    FBone := Val;
end;

{ 0x4F89EC }
constructor TSkeletonColliderList.CreateOwned(AOwner: TPersistent);
begin
  Create;
  FOwner := AOwner;
end;

{ 0x4F8A28 }
destructor TSkeletonColliderList.Destroy;
begin
  Clear;
  inherited Destroy;
end;

{ 0x4F8A54 }
function TSkeletonColliderList.Sub_004F8A54(Index: Integer): TSkeletonCollider;
begin
  Result := TSkeletonCollider(Get(Index));
end;

{ 0x4F8A68 }
procedure TSkeletonColliderList.ReadFromFiler(Reader: TVirtualReader);
var
  I: Integer;
begin
  inherited ReadFromFiler(Reader);
  for I := 0 to Count - 1 do
  begin
    Sub_004F8A54(I).FOwner := Self;
    if (FOwner is TSkeleton) and (Sub_004F8A54(I).FBoneID <> -1) then
      Sub_004F8A54(I).Sub_004F89E0(TSkeleton(FOwner).Sub_004F8D44(Sub_004F8A54(I).FBoneID));
  end;
end;

{ 0x4F8AD8 }
procedure TSkeletonColliderList.Clear;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
  begin
    Sub_004F8A54(I).FOwner := nil;
    Sub_004F8A54(I).Free;
  end;
  Sub_0089DE2C;
end;

{ ---------------------------------------------------------------- TSkeleton }

{ 0x4F8B14 }
constructor TSkeleton.CreateOwned(AOwner: TOSWBaseMesh);
begin
  FOwner := AOwner;
  Create;
end;

{ 0x4F8B4C }
constructor TSkeleton.Create;
begin
  inherited Create;
  FRootBones := TSkeletonRootBoneList.CreateOwned(Self);
  FFrames := TSkeletonFrameList.CreateOwned(Self);
  FColliders := TSkeletonColliderList.CreateOwned(Self);
end;

{ 0x4F8BB4 }
destructor TSkeleton.Destroy;
begin
  Sub_004F8CD0;
  FCurrentFrame.Free;
  FFrames.Free;
  FRootBones.Free;
  FColliders.Free;
  inherited Destroy;
end;

{ 0x4F8C00: with colliders the frames list is written a second time (as in the game) }
procedure TSkeleton.WriteToFiler(Writer: TVirtualWriter);
begin
  inherited WriteToFiler(Writer);
  if FColliders.Count > 0 then
    Writer.WriteInteger(1)
  else
    Writer.WriteInteger(0);
  FRootBones.WriteToFiler(Writer);
  FFrames.WriteToFiler(Writer);
  if FColliders.Count > 0 then
    FFrames.WriteToFiler(Writer);
end;

{ 0x4F8C5C }
procedure TSkeleton.ReadFromFiler(Reader: TVirtualReader);
var
  ArchiveVersion: Integer;
begin
  inherited ReadFromFiler(Reader);
  ArchiveVersion := Reader.ReadInteger;
  if (ArchiveVersion = 0) or (ArchiveVersion = 1) then
  begin
    FRootBones.ReadFromFiler(Reader);
    FFrames.ReadFromFiler(Reader);
    if ArchiveVersion = 1 then
      FColliders.ReadFromFiler(Reader);
  end
  else
    Sub_0089D870(ArchiveVersion);
end;

{ 0x4F8CB0 }
function TSkeleton.Sub_004F8CB0: TSkeletonFrame;
begin
  if not Assigned(FCurrentFrame) then
    FCurrentFrame := TSkeletonFrame(FFrames.Sub_004F8404(0).CreateClone);
  Result := FCurrentFrame;
end;

{ 0x4F8CD0 }
procedure TSkeleton.Sub_004F8CD0;
begin
  FBonesByIDCache.Free;
  FBonesByIDCache := nil;
end;

{ 0x4F8D44 BoneByID (with the nested routine 0x4F8CE4) }
function TSkeleton.Sub_004F8D44(AnID: Integer): TSkeletonBone;

  procedure CollectBones(Bone: TSkeletonBone);
  var
    I: Integer;
  begin
    if Bone.FBoneID >= FBonesByIDCache.Count then
      FBonesByIDCache.Count := Bone.FBoneID + 1;
    FBonesByIDCache[Bone.FBoneID] := Bone;
    for I := 0 to Bone.Count - 1 do
      CollectBones(Bone.Sub_004F8944(I));
  end;

var
  I: Integer;
begin
  if not Assigned(FBonesByIDCache) then
  begin
    FBonesByIDCache := TList.Create;
    for I := 0 to FRootBones.Count - 1 do
      CollectBones(FRootBones.Sub_004F8538(I));
  end;
  Result := TSkeletonBone(FBonesByIDCache[AnID]);
end;

{ 0x4F8DA8 }
procedure TSkeleton.Sub_004F8DA8;
begin
  Sub_004F8CD0;
  FRootBones.Clean;
  FFrames.Clear;
  FCurrentFrame.Free;
  FCurrentFrame := nil;
  FColliders.Clear;
end;

{ ---------------------------------------------------------------- TMeshObject }

{ 0x4F8E8C }
constructor TMeshObject.CreateOwned(AOwner: TMeshObjectList);
begin
  FOwner := AOwner;
  Create;
  if Assigned(FOwner) then
    FOwner.Add(Self);
end;

{ 0x4F8EDC }
constructor TMeshObject.Create;
begin
  FMode := momTriangles;
  FTexCoords := TAffineVectorList.Create;
  FLightMapTexCoords := TTexPointList.Create;
  FColors := TVectorList.Create;
  FFaceGroups := TFaceGroups.CreateOwned(Self);
  FExtraTexCoords := TList.Create;
  FSecondaryUV := 1;
  FPrimaryUV := 2;
  FTangentSpaceBuilt := False;
  inherited Create;
end;

{ 0x4F8F74 }
destructor TMeshObject.Destroy;
var
  I: Integer;
begin
  FFaceGroups.Free;
  FColors.Free;
  FTexCoords.Free;
  FLightMapTexCoords.Free;
  for I := 0 to FExtraTexCoords.Count - 1 do
    TObject(FExtraTexCoords[I]).Free;
  FExtraTexCoords.Free;
  if Assigned(FOwner) then
    FOwner.Remove(Self);
  inherited Destroy;
end;

{ 0x4F8FF4 }
procedure TMeshObject.WriteToFiler(Writer: TVirtualWriter);
var
  I: Integer;
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(2);
  FTexCoords.WriteToFiler(Writer);
  FLightMapTexCoords.WriteToFiler(Writer);
  FColors.WriteToFiler(Writer);
  FFaceGroups.WriteToFiler(Writer);
  Writer.WriteInteger(Ord(FMode));
  Writer.WriteInteger(SizeOf(FRenderingOptions));
  Writer.Write(FRenderingOptions, SizeOf(FRenderingOptions));
  Writer.WriteInteger(FExtraTexCoords.Count);
  for I := 0 to FExtraTexCoords.Count - 1 do
    Sub_004F9398(I).WriteToFiler(Writer);
  Writer.WriteInteger(FPrimaryUV);
  Writer.WriteInteger(FSecondaryUV);
end;

{ 0x4F90A8 (the size check of the rendering options reads the integer and ignores it, assertions are off) }
procedure TMeshObject.ReadFromFiler(Reader: TVirtualReader);
var
  ArchiveVersion, I, N: Integer;
begin
  inherited ReadFromFiler(Reader);
  ArchiveVersion := Reader.ReadInteger;
  if (ArchiveVersion >= 0) and (ArchiveVersion < 3) then
  begin
    FTexCoords.ReadFromFiler(Reader);
    if ArchiveVersion >= 1 then
      FLightMapTexCoords.ReadFromFiler(Reader)
    else
      FLightMapTexCoords.Sub_004A96C4;
    FColors.ReadFromFiler(Reader);
    FFaceGroups.ReadFromFiler(Reader);
    FMode := TMeshObjectMode(Byte(Reader.ReadInteger));
    Reader.ReadInteger;
    Reader.Read(FRenderingOptions, 1);
    if ArchiveVersion >= 2 then
    begin
      N := Reader.ReadInteger;
      for I := 0 to N - 1 do
        Sub_004F9398(I).ReadFromFiler(Reader);
      Sub_004F93E4(Reader.ReadInteger);
      Sub_004F93FC(Reader.ReadInteger);
    end;
  end
  else
    Sub_0089D870(ArchiveVersion);
end;

{ 0x4F8DDC }
procedure TMeshObject.Sub_004F8DDC;
begin
  FTangentSpaceBuilt := True;
  Sub_004FA014(True, True);
end;

{ 0x4F8DEC: tangents (1,0,0) and binormals (0,0,1) for every vertex }
procedure TMeshObject.Sub_004F8DEC;
var
  N, I: Integer;
begin
  FTangentSpaceBuilt := True;
  N := FVertices.Count;
  Sub_004F93F0.Sub_004A95B4(N);
  Sub_004F93D8.Sub_004A95B4(N);
  for I := N - 1 downto 0 do
  begin
    Sub_004F93F0.List^[I][0] := 1;
    Sub_004F93F0.List^[I][1] := 0;
    Sub_004F93F0.List^[I][2] := 0;
    Sub_004F93D8.List^[I][0] := 0;
    Sub_004F93D8.List^[I][1] := 0;
    Sub_004F93D8.List^[I][2] := 1;
  end;
end;

{ 0x4F9180 }
procedure TMeshObject.Sub_004F74BC;
var
  I: Integer;
begin
  inherited Sub_004F74BC;
  FFaceGroups.Clear;
  FColors.Sub_004A96C4;
  FTexCoords.Sub_004A96C4;
  FLightMapTexCoords.Sub_004A96C4;
  for I := 0 to FExtraTexCoords.Count - 1 do
    Sub_004F9398(I).Sub_004A96C4;
end;

{ 0x4F91D0 }
function TMeshObject.Sub_004F7A74(TexCoords, Normals: TAffineVectorList): TAffineVectorList;
begin
  case FMode of
    momTriangles:
      begin
        Result := inherited Sub_004F7A74(nil, nil);
        if Assigned(TexCoords) then
          TexCoords.Assign(FTexCoords);
        if Assigned(Normals) then
          Normals.Assign(FNormals);
      end;
    momTriangleStrip:
      begin
        Result := TAffineVectorList.Create;
        Sub_004F4FB8(FVertices, Result);
        if Assigned(TexCoords) then
          Sub_004F4FB8(FTexCoords, TexCoords);
        if Assigned(Normals) then
          Sub_004F4FB8(FNormals, Normals);
      end;
    momFaceGroups:
      begin
        Result := TAffineVectorList.Create;
        FFaceGroups.Sub_005090CC(Result, TexCoords, Normals);
      end;
  else
    Result := nil;
  end;
end;

{ 0x4F9270 }
procedure TMeshObject.Sub_004F9270;
begin
  if FMode = momFaceGroups then
    FFaceGroups.Sub_0050919C;
end;

{ 0x4F9280 }
function TMeshObject.Sub_004F9280: Integer;
var
  I: Integer;
begin
  case FMode of
    momTriangles:
      Result := FVertices.Count div 3;
    momTriangleStrip:
      begin
        Result := FVertices.Count - 2;
        if Result < 0 then
          Result := 0;
      end;
    momFaceGroups:
      begin
        Result := 0;
        for I := FFaceGroups.Count - 1 downto 0 do
          Result := Result + FFaceGroups.Sub_00509074(I).Sub_00506734;
      end;
  else
    Result := 0;
  end;
end;

function TMeshObject.Sub_004FB5E0: Integer;
begin
  Result := Sub_004F9280;
end;

{ 0x4F92E8 }
procedure TMeshObject.Sub_004F92E8(MatLib: TOSWMaterialLibrary);
begin
  FFaceGroups.Sub_0050907C(MatLib);
end;

{ 0x4F92F4 }
procedure TMeshObject.Sub_004F92F4;
begin
  FFaceGroups.Sub_005090A8;
end;

{ 0x4F9300 }
procedure TMeshObject.Sub_004F9300;
var
  I: Integer;
begin
  for I := FFaceGroups.Count - 1 downto 0 do
    FFaceGroups.Sub_00509074(I).Sub_00506318;
end;

{ 0x4F9328 }
function TMeshObject.Sub_004F9328(const APoint: TAffineVector): Boolean;
var
  Min, Max: TAffineVector;
begin
  Sub_004F74D4(Min, Max);
  Result := (APoint[0] >= Min[0]) and (APoint[1] >= Min[1]) and (APoint[2] >= Min[2]) and
    (APoint[0] <= Max[0]) and (APoint[1] <= Max[1]) and (APoint[2] <= Max[2]);
end;

{ 0x4F938C }
procedure TMeshObject.Sub_004F938C(const Val: TVectorList);
begin
  FColors.Assign(Val);
end;

procedure TMeshObject.SetColors(const Val: TVectorList);
begin
  Sub_004F938C(Val);
end;

{ 0x4F9398 }
function TMeshObject.Sub_004F9398(Index: Integer): TAffineVectorList;
var
  I: Integer;
begin
  if Index > FExtraTexCoords.Count - 1 then
    for I := FExtraTexCoords.Count - 1 to Index do  { one list more than needed, as in the game }
      FExtraTexCoords.Add(TAffineVectorList.Create);
  Result := TAffineVectorList(FExtraTexCoords[Index]);
end;

{ 0x4F93D8 }
function TMeshObject.Sub_004F93D8: TAffineVectorList;
begin
  Result := Sub_004F9398(FPrimaryUV);
end;

{ 0x4F93E4 }
procedure TMeshObject.Sub_004F93E4(Value: Integer);
begin
  if Value <> FPrimaryUV then
    FPrimaryUV := Value;
end;

{ 0x4F93F0 }
function TMeshObject.Sub_004F93F0: TAffineVectorList;
begin
  Result := Sub_004F9398(FSecondaryUV);
end;

{ 0x4F93FC }
procedure TMeshObject.Sub_004F93FC(Value: Integer);
begin
  if Value <> FSecondaryUV then
    FSecondaryUV := Value;
end;

{ 0x4F9408 }
procedure TMeshObject.Sub_004F9408(Tri: Integer; var V0, V1, V2: TAffineVector);
var
  I, LastCount, Count: Integer;
  FG: TFaceGroup;
begin
  case FMode of
    momTriangles:
      begin
        V0 := FTexCoords.Sub_004A9D98(3 * Tri);
        V1 := FTexCoords.Sub_004A9D98(3 * Tri + 1);
        V2 := FTexCoords.Sub_004A9D98(3 * Tri + 2);
      end;
    momTriangleStrip:
      begin
        V0 := FTexCoords.Sub_004A9D98(Tri);
        V1 := FTexCoords.Sub_004A9D98(Tri + 1);
        V2 := FTexCoords.Sub_004A9D98(Tri + 2);
      end;
    momFaceGroups:
      begin
        Count := 0;
        for I := 0 to FFaceGroups.Count - 1 do
        begin
          LastCount := Count;
          FG := FFaceGroups.Sub_00509074(I);
          Count := Count + FG.Sub_00506734;
          if Count > Tri then
          begin
            Count := Tri - LastCount;
            FG.Sub_005077C8(Count, V0, V1, V2);
            Break;
          end;
        end;
      end;
  end;
end;

{ 0x4F9568 }
procedure TMeshObject.Sub_004F9568(Tri: Integer; var V0, V1, V2: TAffineVector);
var
  I, LastCount, Count: Integer;
  FG: TFaceGroup;
begin
  case FMode of
    momTriangles:
      begin
        V0 := FNormals.Sub_004A9D98(3 * Tri);
        V1 := FNormals.Sub_004A9D98(3 * Tri + 1);
        V2 := FNormals.Sub_004A9D98(3 * Tri + 2);
      end;
    momTriangleStrip:
      begin
        V0 := FNormals.Sub_004A9D98(Tri);
        V1 := FNormals.Sub_004A9D98(Tri + 1);
        V2 := FNormals.Sub_004A9D98(Tri + 2);
      end;
    momFaceGroups:
      begin
        Count := 0;
        for I := 0 to FFaceGroups.Count - 1 do
        begin
          LastCount := Count;
          FG := FFaceGroups.Sub_00509074(I);
          Count := Count + FG.Sub_00506734;
          if Count > Tri then
          begin
            Count := Tri - LastCount;
            FG.Sub_005077F0(Count, V0, V1, V2);
            Break;
          end;
        end;
      end;
  end;
end;

{ 0x4F96C8 }
procedure TMeshObject.Sub_004F96C8(Tri: Integer; AList: TAffineVectorList; var V0, V1, V2: TAffineVector);
var
  I, LastCount, Count: Integer;
  FG: TFGVertexIndexList;
begin
  case FMode of
    momTriangles:
      begin
        V0 := AList.Sub_004A9D98(3 * Tri);
        V1 := AList.Sub_004A9D98(3 * Tri + 1);
        V2 := AList.Sub_004A9D98(3 * Tri + 2);
      end;
    momTriangleStrip:
      begin
        V0 := AList.Sub_004A9D98(Tri);
        V1 := AList.Sub_004A9D98(Tri + 1);
        V2 := AList.Sub_004A9D98(Tri + 2);
      end;
    momFaceGroups:
      begin
        Count := 0;
        for I := 0 to FFaceGroups.Count - 1 do
        begin
          LastCount := Count;
          FG := TFGVertexIndexList(FFaceGroups.Sub_00509074(I));
          Count := Count + FG.Sub_00506734;
          if Count > Tri then
          begin
            Count := Tri - LastCount;
            case FG.FMode of
              fgmmTriangles, fgmmFlatTriangles:
                begin
                  V0 := AList.Sub_004A9D98(FG.FVertexIndices.Sub_004AA618(3 * Count));
                  V1 := AList.Sub_004A9D98(FG.FVertexIndices.Sub_004AA618(3 * Count + 1));
                  V2 := AList.Sub_004A9D98(FG.FVertexIndices.Sub_004AA618(3 * Count + 2));
                end;
              fgmmTriangleStrip:
                begin
                  V0 := AList.Sub_004A9D98(FG.FVertexIndices.Sub_004AA618(Count));
                  V1 := AList.Sub_004A9D98(FG.FVertexIndices.Sub_004AA618(Count + 1));
                  V2 := AList.Sub_004A9D98(FG.FVertexIndices.Sub_004AA618(Count + 2));
                end;
              fgmmTriangleFan:
                begin
                  V0 := AList.Sub_004A9D98(FG.FVertexIndices.Sub_004AA618(0));
                  V1 := AList.Sub_004A9D98(FG.FVertexIndices.Sub_004AA618(Count + 1));
                  V2 := AList.Sub_004A9D98(FG.FVertexIndices.Sub_004AA618(Count + 2));
                end;
              fgmmQuads:
                if Count mod 2 = 0 then
                begin
                  V0 := AList.Sub_004A9D98(FG.FVertexIndices.Sub_004AA618(4 * (Count div 2)));
                  V1 := AList.Sub_004A9D98(FG.FVertexIndices.Sub_004AA618(4 * (Count div 2) + 1));
                  V2 := AList.Sub_004A9D98(FG.FVertexIndices.Sub_004AA618(4 * (Count div 2) + 2));
                end
                else
                begin
                  V0 := AList.Sub_004A9D98(FG.FVertexIndices.Sub_004AA618(4 * (Count div 2)));
                  V1 := AList.Sub_004A9D98(FG.FVertexIndices.Sub_004AA618(4 * (Count div 2) + 2));
                  V2 := AList.Sub_004A9D98(FG.FVertexIndices.Sub_004AA618(4 * (Count div 2) + 3));
                end;
            end;
            Break;
          end;
        end;
      end;
  end;
end;

{ 0x4F9B34 }
procedure TMeshObject.Sub_004F9B34(Tri: Integer; AList: TAffineVectorList; const V0, V1, V2: TAffineVector);
var
  I, LastCount, Count: Integer;
  FG: TFGVertexIndexList;
begin
  case FMode of
    momTriangles:
      begin
        Sub_004A23F8(AList.List^[3 * Tri], V0);
        Sub_004A23F8(AList.List^[3 * Tri + 1], V1);
        Sub_004A23F8(AList.List^[3 * Tri + 2], V2);
      end;
    momTriangleStrip:
      begin
        Sub_004A23F8(AList.List^[Tri], V0);
        Sub_004A23F8(AList.List^[Tri + 1], V1);
        Sub_004A23F8(AList.List^[Tri + 2], V2);
      end;
    momFaceGroups:
      begin
        Count := 0;
        for I := 0 to FFaceGroups.Count - 1 do
        begin
          LastCount := Count;
          FG := TFGVertexIndexList(FFaceGroups.Sub_00509074(I));
          Count := Count + FG.Sub_00506734;
          if Count > Tri then
          begin
            Count := Tri - LastCount;
            case FG.FMode of
              fgmmTriangles, fgmmFlatTriangles:
                begin
                  Sub_004A23F8(AList.List^[FG.FVertexIndices.Sub_004AA618(3 * Count)], V0);
                  Sub_004A23F8(AList.List^[FG.FVertexIndices.Sub_004AA618(3 * Count + 1)], V1);
                  Sub_004A23F8(AList.List^[FG.FVertexIndices.Sub_004AA618(3 * Count + 2)], V2);
                end;
              fgmmTriangleStrip:
                begin
                  Sub_004A23F8(AList.List^[FG.FVertexIndices.Sub_004AA618(Count)], V0);
                  Sub_004A23F8(AList.List^[FG.FVertexIndices.Sub_004AA618(Count + 1)], V1);
                  Sub_004A23F8(AList.List^[FG.FVertexIndices.Sub_004AA618(Count + 2)], V2);
                end;
              fgmmTriangleFan:
                begin
                  Sub_004A23F8(AList.List^[FG.FVertexIndices.Sub_004AA618(0)], V0);
                  Sub_004A23F8(AList.List^[FG.FVertexIndices.Sub_004AA618(Count + 1)], V1);
                  Sub_004A23F8(AList.List^[FG.FVertexIndices.Sub_004AA618(Count + 2)], V2);
                end;
              fgmmQuads:
                if Count mod 2 = 0 then
                begin
                  Sub_004A23F8(AList.List^[FG.FVertexIndices.Sub_004AA618(4 * (Count div 2))], V0);
                  Sub_004A23F8(AList.List^[FG.FVertexIndices.Sub_004AA618(4 * (Count div 2) + 1)], V1);
                  Sub_004A23F8(AList.List^[FG.FVertexIndices.Sub_004AA618(4 * (Count div 2) + 2)], V2);
                end
                else
                begin
                  Sub_004A23F8(AList.List^[FG.FVertexIndices.Sub_004AA618(4 * (Count div 2))], V0);
                  Sub_004A23F8(AList.List^[FG.FVertexIndices.Sub_004AA618(4 * (Count div 2) + 2)], V1);
                  Sub_004A23F8(AList.List^[FG.FVertexIndices.Sub_004AA618(4 * (Count div 2) + 3)], V2);
                end;
            end;
            Break;
          end;
        end;
      end;
  end;
end;

{ 0x4FA014 BuildTangentSpace (with the nested routine 0x4F9E78) }
procedure TMeshObject.Sub_004FA014(BuildBinormals: Boolean; BuildTangents: Boolean);
var
  I, J: Integer;
  V, N, T: array[0..2] of TAffineVector;
  Tangent, Binormal: array[0..2] of TAffineVector;
  VT, TT: TAffineVector;
  Interp, Dot: Single;

  procedure SortVertexData(SortIdx: Integer);
  begin
    if T[0][SortIdx] < T[1][SortIdx] then
    begin
      VT := V[0]; TT := T[0];
      V[0] := V[1]; T[0] := T[1];
      V[1] := VT; T[1] := TT;
    end;
    if T[0][SortIdx] < T[2][SortIdx] then
    begin
      VT := V[0]; TT := T[0];
      V[0] := V[2]; T[0] := T[2];
      V[2] := VT; T[2] := TT;
    end;
    if T[1][SortIdx] < T[2][SortIdx] then
    begin
      VT := V[1]; TT := T[1];
      V[1] := V[2]; T[1] := T[2];
      V[2] := VT; T[2] := TT;
    end;
  end;

begin
  Sub_004F93F0.Sub_004A96C4;
  Sub_004F93D8.Sub_004A96C4;
  if BuildTangents then
    Sub_004F93F0.Sub_004A95B4(FVertices.Count);
  if BuildBinormals then
    Sub_004F93D8.Sub_004A95B4(FVertices.Count);
  for I := 0 to Sub_004F9280 - 1 do
  begin
    Sub_004F96C8(I, FVertices, V[0], V[1], V[2]);
    Sub_004F9568(I, N[0], N[1], N[2]);
    Sub_004F9408(I, T[0], T[1], T[2]);
    for J := 0 to 2 do
    begin
      if BuildTangents then
      begin
        SortVertexData(1);
        if (T[2][1] - T[0][1]) = 0 then
          Interp := 1
        else
          Interp := (T[1][1] - T[0][1]) / (T[2][1] - T[0][1]);
        VT := Sub_004A2C00(V[0], V[2], Interp);
        Interp := T[0][0] + (T[2][0] - T[0][0]) * Interp;
        VT := Sub_004A2504(VT, V[1]);
        if T[1][0] < Interp then
          VT := Sub_004A3564(VT);
        Dot := Sub_004A29D0(VT, N[J]);
        VT[0] := VT[0] - N[J][0] * Dot;
        VT[1] := VT[1] - N[J][1] * Dot;
        VT[2] := VT[2] - N[J][2] * Dot;
        Tangent[J] := Sub_004A3308(VT);
      end;
      if BuildBinormals then
      begin
        SortVertexData(0);
        if (T[2][0] - T[0][0]) = 0 then
          Interp := 1
        else
          Interp := (T[1][0] - T[0][0]) / (T[2][0] - T[0][0]);
        VT := Sub_004A2C00(V[0], V[2], Interp);
        Interp := T[0][1] + (T[2][1] - T[0][1]) * Interp;
        VT := Sub_004A2504(VT, V[1]);
        if T[1][1] < Interp then
          VT := Sub_004A3564(VT);
        Dot := Sub_004A29D0(VT, N[J]);
        VT[0] := VT[0] - N[J][0] * Dot;
        VT[1] := VT[1] - N[J][1] * Dot;
        VT[2] := VT[2] - N[J][2] * Dot;
        Binormal[J] := Sub_004A3308(VT);
      end;
    end;
    if BuildTangents then
      Sub_004F9B34(I, Sub_004F93F0, Tangent[0], Tangent[1], Tangent[2]);
    if BuildBinormals then
      Sub_004F9B34(I, Sub_004F93D8, Binormal[0], Binormal[1], Binormal[2]);
  end;
  if BuildTangents then
    Sub_004F93F0.Sub_004A9FF8;
  if BuildBinormals then
    Sub_004F93D8.Sub_004A9FF8;
end;

{ 0x4FA3E4 DeclareArraysToOpenGL }
procedure TMeshObject.Sub_004FA3E4(var mrci: TRenderContextInfo; EvenIfAlreadyDeclared: Boolean);
var
  I: Integer;
  CurrentMapping: Cardinal;
begin
  if EvenIfAlreadyDeclared or (not FArraysDeclared) then
  begin
    if FVertices.Count > 0 then
    begin
      glEnableClientState(GL_VERTEX_ARRAY);
      glVertexPointer(3, GL_FLOAT, 0, FVertices.List);
    end
    else
      glDisableClientState(GL_VERTEX_ARRAY);
    if not mrci.ignoreMaterials then
    begin
      if FNormals.Count > 0 then
      begin
        glEnableClientState(GL_NORMAL_ARRAY);
        glNormalPointer(GL_FLOAT, 0, FNormals.List);
      end
      else
        glDisableClientState(GL_NORMAL_ARRAY);
      if (FColors.Count > 0) and (not mrci.ignoreMaterials) then
      begin
        glEnableClientState(GL_COLOR_ARRAY);
        glColorPointer(4, GL_FLOAT, 0, FColors.List);
      end
      else
        glDisableClientState(GL_COLOR_ARRAY);
      if FTexCoords.Count > 0 then
      begin
        xglEnableClientState(GL_TEXTURE_COORD_ARRAY);
        xglTexCoordPointer(2, GL_FLOAT, SizeOf(TAffineVector), FTexCoords.List);
      end
      else
        xglDisableClientState(GL_TEXTURE_COORD_ARRAY);
      if GL_ARB_multitexture then
      begin
        if FLightMapTexCoords.Count > 0 then
        begin
          glClientActiveTextureARB(GL_TEXTURE1_ARB);
          glTexCoordPointer(2, GL_FLOAT, 8, FLightMapTexCoords.List);
          glEnableClientState(GL_TEXTURE_COORD_ARRAY);
        end;
        for I := 0 to FExtraTexCoords.Count - 1 do
          if Sub_004F9398(I).Count > 0 then
          begin
            glClientActiveTextureARB(GL_TEXTURE0_ARB + Cardinal(I));
            glTexCoordPointer(3, GL_FLOAT, SizeOf(TAffineVector), Sub_004F9398(I).List);
            glEnableClientState(GL_TEXTURE_COORD_ARRAY);
          end;
        glClientActiveTextureARB(GL_TEXTURE0_ARB);
      end;
    end
    else
    begin
      glDisableClientState(GL_NORMAL_ARRAY);
      glDisableClientState(GL_COLOR_ARRAY);
      xglDisableClientState(GL_TEXTURE_COORD_ARRAY);
    end;
    if GL_EXT_compiled_vertex_array and (FLightMapTexCoords.Count = 0) then
      glLockArraysEXT(0, FVertices.Count);
    FLastLightMapIndex := -1;
    FArraysDeclared := True;
    FLightMapArrayEnabled := False;
    if mrci.drawState <> dsPicking then
      FLastXOpenGLTexMapping := Sub_004BEF60;
  end
  else
  begin
    if (not mrci.ignoreMaterials) and (mrci.drawState <> dsPicking) then
      if FTexCoords.Count > 0 then
      begin
        CurrentMapping := Sub_004BEF60;
        if CurrentMapping <> FLastXOpenGLTexMapping then
        begin
          xglEnableClientState(GL_TEXTURE_COORD_ARRAY);
          xglTexCoordPointer(2, GL_FLOAT, SizeOf(TAffineVector), FTexCoords.List);
          FLastXOpenGLTexMapping := CurrentMapping;
        end;
      end;
  end;
end;

{ 0x4FA650 DisableOpenGLArrays }
procedure TMeshObject.Sub_004FA650(var mrci: TRenderContextInfo);
var
  I: Integer;
begin
  if FArraysDeclared then
  begin
    Sub_004FA7B0(mrci);
    if GL_EXT_compiled_vertex_array and (FLightMapTexCoords.Count = 0) then
      glUnlockArraysEXT;
    if FVertices.Count > 0 then
      glDisableClientState(GL_VERTEX_ARRAY);
    if not mrci.ignoreMaterials then
    begin
      if FNormals.Count > 0 then
        glDisableClientState(GL_NORMAL_ARRAY);
      if (FColors.Count > 0) and (not mrci.ignoreMaterials) then
        glDisableClientState(GL_COLOR_ARRAY);
      if FTexCoords.Count > 0 then
        xglDisableClientState(GL_TEXTURE_COORD_ARRAY);
      if GL_ARB_multitexture then
      begin
        if FLightMapTexCoords.Count > 0 then
        begin
          glClientActiveTextureARB(GL_TEXTURE1_ARB);
          glDisableClientState(GL_TEXTURE_COORD_ARRAY);
        end;
        for I := 0 to FExtraTexCoords.Count - 1 do
          if Sub_004F9398(I).Count > 0 then
          begin
            glClientActiveTextureARB(GL_TEXTURE0_ARB + Cardinal(I));
            glDisableClientState(GL_TEXTURE_COORD_ARRAY);
          end;
        glClientActiveTextureARB(GL_TEXTURE0_ARB);
      end;
    end;
    FArraysDeclared := False;
  end;
end;

{ 0x4FA768 EnableLightMapArray }
procedure TMeshObject.Sub_004FA768(var mrci: TRenderContextInfo);
begin
  if GL_ARB_multitexture and (not mrci.ignoreMaterials) then
    if not FLightMapArrayEnabled then
    begin
      glActiveTextureARB(GL_TEXTURE1_ARB);
      glEnable(GL_TEXTURE_2D);
      glActiveTextureARB(GL_TEXTURE0_ARB);
      FLightMapArrayEnabled := True;
    end;
end;

{ 0x4FA7B0 DisableLightMapArray }
procedure TMeshObject.Sub_004FA7B0(var mrci: TRenderContextInfo);
begin
  if GL_ARB_multitexture and FLightMapArrayEnabled then
  begin
    glActiveTextureARB(GL_TEXTURE1_ARB);
    glDisable(GL_TEXTURE_2D);
    glActiveTextureARB(GL_TEXTURE0_ARB);
    FLightMapArrayEnabled := False;
  end;
end;

{ 0x4FA7F0 PrepareBuildList }
procedure TMeshObject.Sub_004FA7F0(var rci: TRenderContextInfo);
var
  I: Integer;
begin
  if (FMode = momFaceGroups) and Assigned(rci.materialLibrary) then
    for I := 0 to FFaceGroups.Count - 1 do
      with TFaceGroup(FFaceGroups.List^[I]) do
        if FMaterialCache <> nil then
          FMaterialCache.Sub_004F00B0;
end;

{ 0x4FA860 BuildList }
procedure TMeshObject.Sub_004FA860(var rci: TRenderContextInfo);
var
  I, J, GroupID, NbGroups: Integer;
  GotNormals, GotTexCoords, GotColor: Boolean;
  GotTexCoordsEx: array of Boolean;
  LibMat: TOSWLibMaterial;
  FG: TFaceGroup;
begin
  FArraysDeclared := False;
  FLastXOpenGLTexMapping := 0;
  GotColor := FVertices.Count = FColors.Count;
  case FMode of
    momTriangles, momTriangleStrip:
      if FVertices.Count > 0 then
      begin
        Sub_004FA3E4(rci, False);
        GotNormals := FVertices.Count = FNormals.Count;
        GotTexCoords := FVertices.Count = FTexCoords.Count;
        SetLength(GotTexCoordsEx, FExtraTexCoords.Count);
        for I := 0 to FExtraTexCoords.Count - 1 do
          GotTexCoordsEx[I] := (Sub_004F9398(I).Count > 0) and GL_ARB_multitexture;
        if FMode = momTriangles then
          glBegin(GL_TRIANGLES)
        else
          glBegin(GL_TRIANGLE_STRIP);
        for I := 0 to FVertices.Count - 1 do
        begin
          if GotNormals then
            glNormal3fv(@FNormals.List^[I]);
          if GotColor then
            glColor4fv(@FColors.List^[I]);
          if FExtraTexCoords.Count > 0 then
          begin
            if GotTexCoordsEx[0] then
              glMultiTexCoord3fvARB(GL_TEXTURE0_ARB, @Sub_004F9398(0).List^[I])
            else if GotTexCoords then
              xglTexCoord2fv(@FTexCoords.List^[I]);
            for J := 1 to FExtraTexCoords.Count - 1 do
              if GotTexCoordsEx[J] then
                glMultiTexCoord3fvARB(GL_TEXTURE0_ARB + Cardinal(J), @Sub_004F9398(J).List^[I]);
          end
          else if GotTexCoords then
            xglTexCoord2fv(@FTexCoords.List^[I]);
          glVertex3fv(@FVertices.List^[I]);
        end;
        glEnd;
      end;
    momFaceGroups:
      if Assigned(rci.materialLibrary) then
      begin
        if moroGroupByMaterial in FRenderingOptions then
        begin
          GroupID := vNextRenderGroupID;
          Inc(vNextRenderGroupID);
          for I := 0 to FFaceGroups.Count - 1 do
            if FFaceGroups.Sub_00509074(I).FRenderGroupID <> GroupID then
            begin
              LibMat := FFaceGroups.Sub_00509074(I).FMaterialCache;
              if Assigned(LibMat) then
                LibMat.Sub_004F00DC(rci);
              repeat
                for J := I to FFaceGroups.Count - 1 do
                  with FFaceGroups.Sub_00509074(J) do
                    if (FRenderGroupID <> GroupID) and (FMaterialCache = LibMat) then
                    begin
                      FRenderGroupID := GroupID;
                      Sub_0050798C(rci);
                    end;
              until (not Assigned(LibMat)) or (not LibMat.Sub_004F025C(rci));
            end;
        end
        else
        begin
          I := 0;
          NbGroups := FFaceGroups.Count;
          while I < NbGroups do
          begin
            LibMat := FFaceGroups.Sub_00509074(I).FMaterialCache;
            if Assigned(LibMat) then
            begin
              LibMat.Sub_004F00DC(rci);
              repeat
                J := I;
                while J < NbGroups do
                begin
                  FG := FFaceGroups.Sub_00509074(J);
                  if FG.FMaterialCache <> LibMat then
                    Break;
                  FG.Sub_0050798C(rci);
                  Inc(J);
                end;
              until not LibMat.Sub_004F025C(rci);
              I := J;
            end
            else
            begin
              FFaceGroups.Sub_00509074(I).Sub_0050798C(rci);
              Inc(I);
            end;
          end;
        end;
        if stCullFace in rci.GLStates.States then
        begin
          if not rci.bufferFaceCull then
            rci.GLStates.Sub_0088F148(stCullFace);
        end
        else
        begin
          if rci.bufferFaceCull then
            rci.GLStates.Sub_0088F0F0(stCullFace);
        end;
      end
      else
        for I := 0 to FFaceGroups.Count - 1 do
          FFaceGroups.Sub_00509074(I).Sub_0050798C(rci);
  end;
  Sub_004FA650(rci);
end;

{ ---------------------------------------------------------------- TMeshObjectList }

{ 0x4FAC98 }
constructor TMeshObjectList.CreateOwned(AOwner: TOSWBaseMesh);
begin
  FOwner := AOwner;
  Field20 := 0;
  FCachedMorphCount := -1;
  FFastMorphVertices := nil;
  Create;
end;

{ 0x4FACE4 }
destructor TMeshObjectList.Destroy;
begin
  Clear;
  inherited Destroy;
end;

{ 0x4FAD10 }
procedure TMeshObjectList.ReadFromFiler(Reader: TVirtualReader);
var
  I: Integer;
  MO: TMeshObject;
begin
  inherited ReadFromFiler(Reader);
  for I := 0 to Count - 1 do
  begin
    MO := Sub_004FB2F0(I);
    MO.FOwner := Self;
    if MO is TSkinnedMeshObject then
      TSkinnedMeshObject(MO).Sub_00505EE4;
  end;
end;

{ 0x4FAD58 }
procedure TMeshObjectList.Sub_004FAD58(MatLib: TOSWMaterialLibrary);
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    TMeshObject(List^[I]).Sub_004F92E8(MatLib);
end;

{ 0x4FAD84 }
procedure TMeshObjectList.Sub_004FAD84;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    TMeshObject(List^[I]).Sub_004F92F4;
end;

{ 0x4FADA8 }
procedure TMeshObjectList.Sub_004FADA8(var rci: TRenderContextInfo);
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    with Sub_004FB2F0(I) do
      if FVisible then
        Sub_004FA7F0(rci);
end;

{ 0x4FADDC }
procedure TMeshObjectList.Sub_004FADDC(var rci: TRenderContextInfo);
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    with Sub_004FB2F0(I) do
      if FVisible then
        Sub_004FA860(rci);
end;

{ 0x4FAE10 FastMorphRender: the first mesh object, face group 0 }
procedure TMeshObjectList.Sub_004FAE10(var rci: TRenderContextInfo; Frame: Integer);
var
  MO: TMorphableMeshObject;
  FG: TFGVertexIndexList;
  Src, Dst: PAffineVectorArray;
  Idx: PIntegerArray;
  N, VCount, I: Integer;
begin
  if Count <= 0 then
    Exit;
  MO := TMorphableMeshObject(Sub_004FB2F0(0));
  if MO.FMode <> momFaceGroups then
    Exit;
  if MO.FFaceGroups.Count <= 0 then
    Exit;
  if rci.ignoreMaterials then
  begin
    Src := MO.FMorphTargets.Sub_004FB73C(Frame).FVertices.List;
    VCount := MO.FMorphTargets.Sub_004FB73C(Frame).FVertices.Count;
    Idx := TFGVertexIndexList(MO.FFaceGroups.Sub_00509074(0)).FVertexIndices.List;
    N := TFGVertexIndexList(MO.FFaceGroups.Sub_00509074(0)).FVertexIndices.Count;
    glEnableClientState(GL_VERTEX_ARRAY);
    glVertexPointer(3, GL_FLOAT, 0, Src);
    if GL_EXT_compiled_vertex_array then
      glLockArraysEXT(0, VCount);
    glDrawElements(GL_TRIANGLES, N, GL_UNSIGNED_INT, Idx);
    if GL_EXT_compiled_vertex_array then
      glUnlockArraysEXT;
    glDisableClientState(GL_VERTEX_ARRAY);
  end
  else
  begin
    if FFastMorphVertices = nil then
      FFastMorphVertices := TAffineVectorList.Create;
    FG := TFGVertexIndexList(MO.FFaceGroups.Sub_00509074(0));
    Src := MO.FMorphTargets.Sub_004FB73C(Frame).FVertices.List;
    MO.FMorphTargets.Sub_004FB73C(Frame);
    Idx := FG.FVertexIndices.List;
    N := FG.FVertexIndices.Count;
    if N <> FFastMorphVertices.Count then
      FFastMorphVertices.Sub_004A95B4(N);
    Dst := FFastMorphVertices.List;
    for I := N - 1 downto 0 do
      Dst^[I] := Src^[Idx^[I]];
    glEnableClientState(GL_VERTEX_ARRAY);
    glVertexPointer(3, GL_FLOAT, 0, Dst);
    xglEnableClientState(GL_TEXTURE_COORD_ARRAY);
    xglTexCoordPointer(2, GL_FLOAT, 12, TFGIndexTexCoordList(FG).FTexCoords.List);
    if GL_EXT_compiled_vertex_array then
      glLockArraysEXT(0, N);
    glDrawArrays(GL_TRIANGLES, 0, N);
    if GL_EXT_compiled_vertex_array then
      glUnlockArraysEXT;
    xglDisableClientState(GL_TEXTURE_COORD_ARRAY);
    glDisableClientState(GL_VERTEX_ARRAY);
  end;
end;

{ 0x4FB024 }
procedure TMeshObjectList.Sub_004FB024(Index: Integer);
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    if Sub_004FB2F0(I) is TMorphableMeshObject then
      TMorphableMeshObject(Sub_004FB2F0(I)).Sub_004FB848(Index);
end;

{ 0x4FB068 }
procedure TMeshObjectList.Sub_004FB068(Index1, Index2: Integer; Factor: Single);
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    if Sub_004FB2F0(I) is TMorphableMeshObject then
      TMorphableMeshObject(Sub_004FB2F0(I)).Sub_004FB88C(Index1, Index2, Factor);
end;

{ 0x4FB0C0 }
function TMeshObjectList.Sub_004FB0C0: Integer;
var
  I: Integer;
begin
  if FCachedMorphCount = -1 then
  begin
    FCachedMorphCount := MaxInt;
    for I := 0 to Count - 1 do
      if Sub_004FB2F0(I) is TMorphableMeshObject then
        with TMorphableMeshObject(Sub_004FB2F0(I)) do
          if MorphTargets.Count < Self.FCachedMorphCount then
            Self.FCachedMorphCount := MorphTargets.Count;
    if FCachedMorphCount = MaxInt then
      FCachedMorphCount := 0;
  end;
  Result := FCachedMorphCount;
end;

{ 0x4FB128 }
procedure TMeshObjectList.Sub_004FB128;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    Sub_004FB2F0(I).Sub_004F8DDC;
end;

{ 0x4FB150 }
procedure TMeshObjectList.Sub_004FB150;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    Sub_004FB2F0(I).Sub_004F8DEC;
end;

{ 0x4FB178 }
procedure TMeshObjectList.Sub_004FB178(Value: Integer);
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    Sub_004FB2F0(I).Sub_004F93E4(Value);
end;

{ 0x4FB1A4 }
procedure TMeshObjectList.Sub_004FB1A4(Value: Integer);
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    Sub_004FB2F0(I).Sub_004F93FC(Value);
end;

{ 0x4FB1D0 }
procedure TMeshObjectList.Sub_004FB1D0(Value: Integer);
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    if Sub_004FB2F0(I) is TSkinnedMeshObject then
      TSkinnedMeshObject(Sub_004FB2F0(I)).Sub_004FB938(Value);
end;

{ 0x4FB214 }
procedure TMeshObjectList.Sub_004FB214(Value: Integer);
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    if Sub_004FB2F0(I) is TSkinnedMeshObject then
      TSkinnedMeshObject(Sub_004FB2F0(I)).Sub_004FB9B8(Value);
end;

{ 0x4FB258 }
function TMeshObjectList.Sub_004FB258: Integer;
var
  I: Integer;
begin
  Result := 0;
  for I := 0 to Count - 1 do
    if Sub_004FB2F0(I) is TSkinnedMeshObject then
      Result := Result + TSkinnedMeshObject(Sub_004FB2F0(I)).Sub_004FB930;
end;

{ 0x4FB2A0 }
procedure TMeshObjectList.Clear;
var
  I: Integer;
begin
  Sub_004FAD84;
  for I := 0 to Count - 1 do
    with Sub_004FB2F0(I) do
    begin
      FOwner := nil;
      Free;
    end;
  Sub_0089DE2C;
  FCachedMorphCount := -1;
  FFastMorphVertices.Free;
  FFastMorphVertices := nil;
end;

function TMeshObjectList.GetOwnerMesh: TOSWBaseMesh;
begin
  Result := TOSWBaseMesh(FOwner);
end;

{ 0x4FB2F0 }
function TMeshObjectList.Sub_004FB2F0(Index: Integer): TMeshObject;
begin
  Result := TMeshObject(List^[Index]);
end;

{ 0x4FB2F8 }
procedure TMeshObjectList.Sub_004FB2F8(var Min, Max: TAffineVector);
const
  BigValue: Single = 1E30;       { 0x8F5C90 }
  SmallValue: Single = -1E30;    { 0x8F5C94 }
var
  I, K: Integer;
  LMin, LMax: TAffineVector;
begin
  Sub_004A2188(Min, BigValue, BigValue, BigValue);
  Sub_004A2188(Max, SmallValue, SmallValue, SmallValue);
  for I := 0 to Count - 1 do
  begin
    Sub_004FB2F0(I).Sub_004F74D4(LMin, LMax);
    for K := 0 to 2 do
    begin
      if LMin[K] < Min[K] then
        Min[K] := LMin[K];
      if LMax[K] > Max[K] then
        Max[K] := LMax[K];
    end;
  end;
end;

{ 0x4FB3C4 }
procedure TMeshObjectList.Sub_004FB3C4(const Delta: TAffineVector);
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    Sub_004FB2F0(I).Sub_004F7544(Delta);
end;

{ 0x4FB3F0 }
function TMeshObjectList.Sub_004FB3F0(TexCoords, Normals: TAffineVectorList): TAffineVectorList;
var
  I: Integer;
  ObjTris, ObjTexCoords, ObjNormals: TAffineVectorList;
begin
  Result := TAffineVectorList.Create;
  if Assigned(TexCoords) then
    ObjTexCoords := TAffineVectorList.Create
  else
    ObjTexCoords := nil;
  if Assigned(Normals) then
    ObjNormals := TAffineVectorList.Create
  else
    ObjNormals := nil;
  try
    for I := 0 to Count - 1 do
    begin
      ObjTris := Sub_004FB2F0(I).Sub_004F7A74(ObjTexCoords, ObjNormals);
      try
        Result.Sub_004A9D4C(ObjTris);
        if Assigned(TexCoords) then
        begin
          TexCoords.Sub_004A9D4C(ObjTexCoords);
          ObjTexCoords.Sub_004A95B4(0);
        end;
        if Assigned(Normals) then
        begin
          Normals.Sub_004A9D4C(ObjNormals);
          ObjNormals.Sub_004A95B4(0);
        end;
      finally
        ObjTris.Free;
      end;
    end;
  finally
    ObjTexCoords.Free;
    ObjNormals.Free;
  end;
end;

{ 0x4FB530 }
function TMeshObjectList.Sub_004FB530: Integer;
var
  I: Integer;
begin
  Result := 0;
  for I := 0 to Count - 1 do
    Result := Result + Sub_004FB2F0(I).Sub_004F9280;
end;

{ 0x4FB560 }
procedure TMeshObjectList.Sub_004FB560;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    Sub_004FB2F0(I).Sub_004F9300;
end;

{ ---------------------------------------------------------------- morph targets }

{ 0x4FB588 }
constructor TMeshMorphTarget.CreateOwned(AOwner: TMeshMorphTargetList);
begin
  FOwner := AOwner;
  Create;
  if Assigned(FOwner) then
    FOwner.Add(Self);
end;

{ 0x4FB5D8 }
destructor TMeshMorphTarget.Destroy;
begin
  if Assigned(FOwner) then
    FOwner.Remove(Self);
  inherited Destroy;
end;

{ 0x4FB60C }
procedure TMeshMorphTarget.WriteToFiler(Writer: TVirtualWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
end;

{ 0x4FB624 }
procedure TMeshMorphTarget.ReadFromFiler(Reader: TVirtualReader);
var
  ArchiveVersion: Integer;
begin
  inherited ReadFromFiler(Reader);
  ArchiveVersion := Reader.ReadInteger;
  if ArchiveVersion <> 0 then
    Sub_0089D870(ArchiveVersion);
end;

{ 0x4FB64C }
constructor TMeshMorphTargetList.CreateOwned(AOwner: TPersistent);
begin
  FOwner := AOwner;
  Create;
end;

{ 0x4FB684 }
destructor TMeshMorphTargetList.Destroy;
begin
  Clear;
  inherited Destroy;
end;

{ 0x4FB6B0 }
procedure TMeshMorphTargetList.ReadFromFiler(Reader: TVirtualReader);
var
  I: Integer;
begin
  inherited ReadFromFiler(Reader);
  for I := 0 to Count - 1 do
    Sub_004FB73C(I).FOwner := Self;
end;

{ 0x4FB6DC }
procedure TMeshMorphTargetList.Sub_004FB6DC(const Delta: TAffineVector);
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    Sub_004FB73C(I).Sub_004F7544(Delta);
end;

{ 0x4FB708 }
procedure TMeshMorphTargetList.Clear;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    with Sub_004FB73C(I) do
    begin
      FOwner := nil;
      Free;
    end;
  Sub_0089DE2C;
end;

{ 0x4FB73C }
function TMeshMorphTargetList.Sub_004FB73C(Index: Integer): TMeshMorphTarget;
begin
  Result := TMeshMorphTarget(List^[Index]);
end;

{ 0x4FB744 }
constructor TMorphableMeshObject.Create;
begin
  inherited Create;
  FMorphTargets := TMeshMorphTargetList.CreateOwned(Self);
end;

{ 0x4FB78C }
destructor TMorphableMeshObject.Destroy;
begin
  FMorphTargets.Free;
  inherited Destroy;
end;

{ 0x4FB7BC }
procedure TMorphableMeshObject.WriteToFiler(Writer: TVirtualWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  FMorphTargets.WriteToFiler(Writer);
end;

{ 0x4FB7E4 }
procedure TMorphableMeshObject.ReadFromFiler(Reader: TVirtualReader);
var
  ArchiveVersion: Integer;
begin
  inherited ReadFromFiler(Reader);
  ArchiveVersion := Reader.ReadInteger;
  if ArchiveVersion = 0 then
    FMorphTargets.ReadFromFiler(Reader)
  else
    Sub_0089D870(ArchiveVersion);
end;

{ 0x4FB818 }
procedure TMorphableMeshObject.Sub_004F74BC;
begin
  inherited Sub_004F74BC;
  FMorphTargets.Clear;
end;

{ 0x4FB82C }
procedure TMorphableMeshObject.Sub_004F7544(const Delta: TAffineVector);
begin
  inherited Sub_004F7544(Delta);
  FMorphTargets.Sub_004FB6DC(Delta);
end;

{ 0x4FB848 MorphTo }
procedure TMorphableMeshObject.Sub_004FB848(MorphTargetIndex: Integer);
var
  MT: TMeshMorphTarget;
begin
  if (MorphTargetIndex = 0) and (FMorphTargets.Count = 0) then
    Exit;
  MT := FMorphTargets.Sub_004FB73C(MorphTargetIndex);
  if MT.FVertices.Count > 0 then
    FVertices.Assign(MT.FVertices);
  if MT.FNormals.Count > 0 then
    FNormals.Assign(MT.FNormals);
end;

{ 0x4FB88C Lerp }
procedure TMorphableMeshObject.Sub_004FB88C(MorphTargetIndex1, MorphTargetIndex2: Integer; LerpFactor: Single);
var
  MT1, MT2: TMeshMorphTarget;
begin
  if LerpFactor = 0 then
    Sub_004FB848(MorphTargetIndex1)
  else if LerpFactor = 1 then
    Sub_004FB848(MorphTargetIndex2)
  else
  begin
    MT1 := FMorphTargets.Sub_004FB73C(MorphTargetIndex1);
    MT2 := FMorphTargets.Sub_004FB73C(MorphTargetIndex2);
    if MT1.FVertices.Count > 0 then
      FVertices.Lerp(MT1.FVertices, MT2.FVertices, LerpFactor);
    if MT1.FNormals.Count > 0 then
    begin
      FNormals.Lerp(MT1.FNormals, MT2.FNormals, LerpFactor);
      FNormals.Normalize;
    end;
  end;
end;

{ ---------------------------------------------------------------- face groups }

const
  { 0x8F5CA0 }
  cFaceGroupMeshModeToOpenGL: array[TFaceGroupMeshMode] of Cardinal =
    (GL_TRIANGLES, GL_TRIANGLE_STRIP, GL_TRIANGLES, GL_TRIANGLE_FAN, GL_QUADS);

{ 0x5060A0 }
constructor TFaceGroup.CreateOwned(AOwner: TFaceGroups);
begin
  FOwner := AOwner;
  FLightMapIndex := -1;
  Create;
  if Assigned(FOwner) then
    FOwner.Add(Self);
end;

{ 0x5060F4 }
destructor TFaceGroup.Destroy;
begin
  if Assigned(FOwner) then
    FOwner.Remove(Self);
  inherited Destroy;
end;

{ 0x506128 }
procedure TFaceGroup.WriteToFiler(Writer: TVirtualWriter);
begin
  inherited WriteToFiler(Writer);
  if FLightMapIndex < 0 then
  begin
    Writer.WriteInteger(0);
    Writer.WriteString(FMaterialName);
  end
  else
  begin
    Writer.WriteInteger(1);
    Writer.WriteString(FMaterialName);
    Writer.WriteInteger(FLightMapIndex);
  end;
end;

{ 0x506178 }
procedure TFaceGroup.ReadFromFiler(Reader: TVirtualReader);
var
  ArchiveVersion: Integer;
begin
  inherited ReadFromFiler(Reader);
  ArchiveVersion := Reader.ReadInteger;
  if (ArchiveVersion >= 0) and (ArchiveVersion < 2) then
  begin
    FMaterialName := Reader.ReadString;
    if ArchiveVersion >= 1 then
      FLightMapIndex := Reader.ReadInteger
    else
      FLightMapIndex := -1;
  end
  else
    Sub_0089D870(ArchiveVersion);
end;

{ 0x50630C }
procedure TFaceGroup.Sub_00507B94(AList: TAffineVectorList; ATexCoords: TAffineVectorList;
  ANormals: TAffineVectorList);
begin
end;

{ 0x506314 }
procedure TFaceGroup.Sub_00506314;
begin
end;

{ 0x506318 }
procedure TFaceGroup.Sub_00506318;
begin
end;

{ 0x506204 }
procedure TFaceGroup.Sub_00506204(Texture: TOSWTexture; var mrci: TRenderContextInfo);
begin
  if GL_ARB_multitexture then
  begin
    glActiveTextureARB(GL_TEXTURE1_ARB);
    mrci.GLStates.Sub_0088F8A8(1, GL_TEXTURE_2D, Texture.Sub_004ED14C);
    glTexEnvi(GL_TEXTURE_ENV, GL_TEXTURE_ENV_MODE, GL_MODULATE);
    glActiveTextureARB(GL_TEXTURE0_ARB);
  end;
end;

{ 0x506264 }
procedure TFaceGroup.Sub_00506264(var mrci: TRenderContextInfo);
var
  LibMat: TOSWLibMaterial;
begin
  if GL_ARB_multitexture and (not mrci.ignoreMaterials) and Assigned(mrci.lightmapLibrary) then
    if FOwner.FOwner.FLastLightMapIndex <> FLightMapIndex then
    begin
      FOwner.FOwner.FLastLightMapIndex := FLightMapIndex;
      if FLightMapIndex >= 0 then
      begin
        LibMat := mrci.lightmapLibrary.FMaterials.Sub_004F0BE4(FLightMapIndex);
        Sub_00506204(LibMat.FMaterial.dep_004EF158, mrci);
        FOwner.FOwner.Sub_004FA768(mrci);
      end
      else
        FOwner.FOwner.Sub_004FA7B0(mrci);
    end;
end;

{ 0x5062D8 }
procedure TFaceGroup.Sub_005062D8(MatLib: TOSWMaterialLibrary);
begin
  if (FMaterialName <> '') and Assigned(MatLib) then
    FMaterialCache := MatLib.FMaterials.Sub_004F0D48(FMaterialName)
  else
    FMaterialCache := nil;
end;

{ 0x506304 }
procedure TFaceGroup.Sub_00506304;
begin
  FMaterialCache := nil;
end;

{ 0x509114 }
function TFaceGroup.Sub_00509114: Boolean;
begin
  if Assigned(FMaterialCache) and FMaterialCache.FMaterial.Sub_004EFD28 then
    Result := False
  else
    Result := True;
end;

{ TFGVertexIndexList }

{ 0x50631C }
constructor TFGVertexIndexList.Create;
begin
  inherited Create;
  FVertexIndices := TIntegerList.Create;
  FMode := fgmmTriangles;
end;

{ 0x506364 }
destructor TFGVertexIndexList.Destroy;
begin
  FVertexIndices.Free;
  inherited Destroy;
end;

{ 0x506394 }
procedure TFGVertexIndexList.WriteToFiler(Writer: TVirtualWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  FVertexIndices.WriteToFiler(Writer);
  Writer.WriteInteger(Ord(FMode));
end;

{ 0x5063C8 }
procedure TFGVertexIndexList.ReadFromFiler(Reader: TVirtualReader);
var
  ArchiveVersion: Integer;
begin
  inherited ReadFromFiler(Reader);
  ArchiveVersion := Reader.ReadInteger;
  if ArchiveVersion = 0 then
  begin
    FVertexIndices.ReadFromFiler(Reader);
    FMode := TFaceGroupMeshMode(Byte(Reader.ReadInteger));
  end
  else
    Sub_0089D870(ArchiveVersion);
end;

{ 0x506408 BuildList }
procedure TFGVertexIndexList.Sub_0050798C(var mrci: TRenderContextInfo);
begin
  if FVertexIndices.Count <> 0 then
  begin
    FOwner.FOwner.Sub_004FA3E4(mrci, False);
    Sub_00506264(mrci);
    glDrawElements(cFaceGroupMeshModeToOpenGL[FMode], FVertexIndices.Count, GL_UNSIGNED_INT,
      FVertexIndices.List);
  end;
end;

{ 0x506454 AddToList (the "no source" branches add Count + n null vectors, as in the game) }
procedure TFGVertexIndexList.Sub_00506454(Source, Destination: TAffineVectorList; Indices: TIntegerList);
var
  I, N: Integer;
  V0, V1, V2: TAffineVector;
begin
  if not Assigned(Destination) then
    Exit;
  if Indices.Count < 3 then
    Exit;
  case FMode of
    fgmmTriangles, fgmmFlatTriangles:
      begin
        N := (Indices.Count div 3) * 3;
        if Source.Count > 0 then
        begin
          Destination.Sub_004A9670(Destination.Count + N);
          for I := 0 to N - 1 do
            Destination.Sub_004A9C10(Source.Sub_004A9D98(Indices.List^[I]));
        end
        else
          Destination.Sub_004A962C(Destination.Count + N);
      end;
    fgmmTriangleStrip:
      if Source.Count > 0 then
        Sub_004F5024(Source, Indices, Destination)
      else
        Destination.Sub_004A962C(Destination.Count + (Indices.Count - 2) * 3);
    fgmmTriangleFan:
      begin
        N := (Indices.Count - 2) * 3;
        if Source.Count > 0 then
        begin
          Destination.Sub_004A9670(Destination.Count + N);
          { PORT: 0x506577 runs to the count of the vertex indices, not of Indices: a shorter normal or
            texture coordinate index list (TFGVertexNormalTexIndexList 0x507B94) is read past its end; the port
            skips those triangles }
          for I := 2 to FVertexIndices.Count - 1 do
            if I < Indices.Count then
            begin
              V2 := Source.Sub_004A9D98(Indices.List^[I]);
              V1 := Source.Sub_004A9D98(Indices.List^[I - 1]);
              V0 := Source.Sub_004A9D98(Indices.List^[0]);
              Destination.Sub_004A9C50(V0, V1, V2);
            end;
        end
        else
          Destination.Sub_004A962C(Destination.Count + N);
      end;
    fgmmQuads:
      begin
        N := Indices.Count div 4;
        if Source.Count > 0 then
        begin
          Destination.Sub_004A9670(Destination.Count + N * 6);
          I := 0;
          while N > 0 do
          begin
            V2 := Source.Sub_004A9D98(Indices.List^[I + 2]);
            V1 := Source.Sub_004A9D98(Indices.List^[I + 1]);
            V0 := Source.Sub_004A9D98(Indices.List^[I]);
            Destination.Sub_004A9C50(V0, V1, V2);
            V2 := Source.Sub_004A9D98(Indices.List^[I + 3]);
            V1 := Source.Sub_004A9D98(Indices.List^[I + 2]);
            V0 := Source.Sub_004A9D98(Indices.List^[I]);
            Destination.Sub_004A9C50(V0, V1, V2);
            Inc(I, 4);
            Dec(N);
          end;
        end
        else
          Destination.Sub_004A962C(Destination.Count + N * 6);
      end;
  end;
end;

{ 0x5066E8 AddToTriangles }
procedure TFGVertexIndexList.Sub_00507B94(AList: TAffineVectorList; ATexCoords: TAffineVectorList;
  ANormals: TAffineVectorList);
var
  MO: TMeshObject;
begin
  MO := FOwner.FOwner;
  Sub_00506454(MO.FVertices, AList, FVertexIndices);
  Sub_00506454(MO.FTexCoords, ATexCoords, FVertexIndices);
  Sub_00506454(MO.FNormals, ANormals, FVertexIndices);
end;

{ 0x506734 TriangleCount }
function TFGVertexIndexList.Sub_00506734: Integer;
begin
  case FMode of
    fgmmTriangles, fgmmFlatTriangles:
      Result := FVertexIndices.Count div 3;
    fgmmTriangleStrip, fgmmTriangleFan:
      begin
        Result := FVertexIndices.Count - 2;
        if Result < 0 then
          Result := 0;
      end;
    fgmmQuads:
      Result := FVertexIndices.Count div 2;
  else
    Result := 0;
  end;
end;

{ 0x50678C }
procedure TFGVertexIndexList.Sub_00506314;
begin
  FVertexIndices.Sub_004A97EC;
end;

{ 0x506798 }
procedure TFGVertexIndexList.Sub_00506798(Idx: Integer);
begin
  FVertexIndices.Sub_004AA56C(Idx);
end;

{ 0x5067A4: makes the face group unindexed (every list of the mesh object reordered by the vertex indices) }
procedure TFGVertexIndexList.Sub_005067A4;
var
  M: TMeshObject;
  K, I, J: Integer;
  Idx: PIntegerArray;
  PV, PN, PT: PAffineVectorArray;
  PC: PVectorArray;
  P1, P2: PAffineVectorArray;
  HasN, HasT, HasC, HasE1, HasE2: Boolean;
  LV, LN, LT, LE1, LE2: TAffineVectorList;
  LC: TVectorList;
begin
  M := FOwner.FOwner;
  Idx := FVertexIndices.List;
  PV := M.FVertices.List;
  PN := M.FNormals.List;
  PT := M.FTexCoords.List;
  PC := M.FColors.List;
  if M.FTangentSpaceBuilt then
  begin
    if (M.FPrimaryUV > -1) and (M.FPrimaryUV < M.FTexCoords.Count) then
    begin
      P1 := M.Sub_004F93D8.List;
      HasE1 := M.Sub_004F93D8.Count = M.FVertices.Count;
    end
    else
    begin
      P1 := nil;
      HasE1 := False;
    end;
    if (M.FSecondaryUV > -1) and (M.FSecondaryUV < M.FTexCoords.Count) then
    begin
      P2 := M.Sub_004F93F0.List;
      HasE2 := M.Sub_004F93F0.Count = M.FVertices.Count;
    end
    else
    begin
      P2 := nil;
      HasE2 := False;
    end;
  end
  else
  begin
    P1 := nil;
    HasE1 := False;
    P2 := nil;
    HasE2 := False;
  end;
  HasN := M.FVertices.Count = M.FNormals.Count;
  HasT := M.FVertices.Count = M.FTexCoords.Count;
  HasC := M.FVertices.Count = M.FColors.Count;
  LV := TAffineVectorList.Create;
  LN := TAffineVectorList.Create;
  LT := TAffineVectorList.Create;
  LC := TVectorList.Create;
  LE1 := TAffineVectorList.Create;
  LE2 := TAffineVectorList.Create;
  LV.Sub_004A95B4(FVertexIndices.Count);
  if HasN then LN.Sub_004A95B4(FVertexIndices.Count);
  if HasT then LT.Sub_004A95B4(FVertexIndices.Count);
  if HasC then LC.Sub_004A95B4(FVertexIndices.Count);
  if HasE1 then LE1.Sub_004A95B4(FVertexIndices.Count);
  if HasE2 then LE2.Sub_004A95B4(FVertexIndices.Count);
  if M is TMorphableMeshObject then
  begin
    for I := 0 to FVertexIndices.Count - 1 do
    begin
      J := Idx^[I];
      if M.FVertices.Count > 0 then LV.List^[I] := PV^[J];
      if HasN and (M.FNormals.Count > 0) then LN.List^[I] := PN^[J];
      if HasT then LT.List^[I] := PT^[J];
      if HasC then LC.List^[I] := PC^[J];
      if HasE1 then LE1.List^[I] := P1^[J];
      if HasE2 then LE2.List^[I] := P2^[J];
    end;
    M.FVertices.Assign(LV);
    M.FNormals.Assign(LN);
    M.FTexCoords.Assign(LT);
    M.FColors.Assign(LC);
    if HasE1 then M.Sub_004F93D8.Assign(LE1);
    if HasE2 then M.Sub_004F93F0.Assign(LE2);
    for K := 0 to TMorphableMeshObject(M).FMorphTargets.Count - 1 do
    begin
      PV := TMorphableMeshObject(M).FMorphTargets.Sub_004FB73C(K).FVertices.List;
      PN := TMorphableMeshObject(M).FMorphTargets.Sub_004FB73C(K).FNormals.List;
      for I := 0 to FVertexIndices.Count - 1 do
      begin
        J := Idx^[I];
        LV.List^[I] := PV^[J];
        LN.List^[I] := PN^[J];
      end;
      TMorphableMeshObject(M).FMorphTargets.Sub_004FB73C(K).FVertices.Assign(LV);
      TMorphableMeshObject(M).FMorphTargets.Sub_004FB73C(K).FNormals.Assign(LN);
    end;
    for I := 0 to FVertexIndices.Count - 1 do
      Idx^[I] := I;
  end
  else
  begin
    for I := 0 to FVertexIndices.Count - 1 do
    begin
      J := Idx^[I];
      LV.List^[I] := PV^[J];
      if HasN then LN.List^[I] := PN^[J];
      if HasT then LT.List^[I] := PT^[J];
      if HasC then LC.List^[I] := PC^[J];
      if HasE1 then LE1.List^[I] := P1^[J];
      if HasE2 then LE2.List^[I] := P2^[J];
      Idx^[I] := I;
    end;
    M.FVertices.Assign(LV);
    M.FNormals.Assign(LN);
    M.FTexCoords.Assign(LT);
    M.FColors.Assign(LC);
    if HasE1 then M.Sub_004F93D8.Assign(LE1);
    if HasE2 then M.Sub_004F93F0.Assign(LE2);
  end;
  LV.Free;
  LN.Free;
  LT.Free;
  LC.Free;
  LE1.Free;
  LE2.Free;
end;

{ 0x506E60: the triangle Tri of V (through the index list L when given) }
procedure TFGVertexIndexList.Sub_00506E60(Tri: Integer; V: PAffineVectorArray; L: TIntegerList;
  var A, B, C: TAffineVector);
begin
  if L = nil then
    case FMode of
      fgmmTriangles, fgmmFlatTriangles:
        begin A := V^[Tri * 3]; B := V^[Tri * 3 + 1]; C := V^[Tri * 3 + 2]; end;
      fgmmTriangleStrip:
        begin A := V^[Tri]; B := V^[Tri + 1]; C := V^[Tri + 2]; end;
      fgmmTriangleFan:
        begin A := V^[0]; B := V^[Tri + 1]; C := V^[Tri + 2]; end;
      fgmmQuads:
        if Tri mod 2 = 0 then
        begin A := V^[(Tri div 2) * 4]; B := V^[(Tri div 2) * 4 + 1]; C := V^[(Tri div 2) * 4 + 2]; end
        else
        begin A := V^[(Tri div 2) * 4]; B := V^[(Tri div 2) * 4 + 2]; C := V^[(Tri div 2) * 4 + 3]; end;
    end
  else
    case FMode of
      fgmmTriangles, fgmmFlatTriangles:
        begin
          A := V^[L.Sub_004AA618(Tri * 3)]; B := V^[L.Sub_004AA618(Tri * 3 + 1)];
          C := V^[L.Sub_004AA618(Tri * 3 + 2)];
        end;
      fgmmTriangleStrip:
        begin A := V^[L.Sub_004AA618(Tri)]; B := V^[L.Sub_004AA618(Tri + 1)]; C := V^[L.Sub_004AA618(Tri + 2)]; end;
      fgmmTriangleFan:
        begin A := V^[L.Sub_004AA618(0)]; B := V^[L.Sub_004AA618(Tri + 1)]; C := V^[L.Sub_004AA618(Tri + 2)]; end;
      fgmmQuads:
        if Tri mod 2 = 0 then
        begin
          A := V^[L.Sub_004AA618((Tri div 2) * 4)]; B := V^[L.Sub_004AA618((Tri div 2) * 4 + 1)];
          C := V^[L.Sub_004AA618((Tri div 2) * 4 + 2)];
        end
        else
        begin
          A := V^[L.Sub_004AA618((Tri div 2) * 4)]; B := V^[L.Sub_004AA618((Tri div 2) * 4 + 2)];
          C := V^[L.Sub_004AA618((Tri div 2) * 4 + 3)];
        end;
    end;
end;

{ 0x507300: sets the triangle Tri of V }
procedure TFGVertexIndexList.Sub_00507300(Tri: Integer; V: PAffineVectorArray; L: TIntegerList;
  var A, B, C: TAffineVector);
begin
  if L = nil then
    case FMode of
      fgmmTriangles, fgmmFlatTriangles:
        begin V^[Tri * 3] := A; V^[Tri * 3 + 1] := B; V^[Tri * 3 + 2] := C; end;
      fgmmTriangleStrip:
        begin V^[Tri] := A; V^[Tri + 1] := B; V^[Tri + 2] := C; end;
      fgmmTriangleFan:
        begin V^[0] := A; V^[Tri + 1] := B; V^[Tri + 2] := C; end;
      fgmmQuads:
        if Tri mod 2 = 0 then
        begin V^[(Tri div 2) * 4] := A; V^[(Tri div 2) * 4 + 1] := B; V^[(Tri div 2) * 4 + 2] := C; end
        else
        begin V^[(Tri div 2) * 4] := A; V^[(Tri div 2) * 4 + 2] := B; V^[(Tri div 2) * 4 + 3] := C; end;
    end
  else
    case FMode of
      fgmmTriangles, fgmmFlatTriangles:
        begin
          V^[L.Sub_004AA618(Tri * 3)] := A; V^[L.Sub_004AA618(Tri * 3 + 1)] := B;
          V^[L.Sub_004AA618(Tri * 3 + 2)] := C;
        end;
      fgmmTriangleStrip:
        begin V^[L.Sub_004AA618(Tri)] := A; V^[L.Sub_004AA618(Tri + 1)] := B; V^[L.Sub_004AA618(Tri + 2)] := C; end;
      fgmmTriangleFan:
        begin V^[L.Sub_004AA618(0)] := A; V^[L.Sub_004AA618(Tri + 1)] := B; V^[L.Sub_004AA618(Tri + 2)] := C; end;
      fgmmQuads:
        if Tri mod 2 = 0 then
        begin
          V^[L.Sub_004AA618((Tri div 2) * 4)] := A; V^[L.Sub_004AA618((Tri div 2) * 4 + 1)] := B;
          V^[L.Sub_004AA618((Tri div 2) * 4 + 2)] := C;
        end
        else
        begin
          V^[L.Sub_004AA618((Tri div 2) * 4)] := A; V^[L.Sub_004AA618((Tri div 2) * 4 + 2)] := B;
          V^[L.Sub_004AA618((Tri div 2) * 4 + 3)] := C;
        end;
    end;
end;

{ 0x5077A0 .. 0x507868: the triangle accessors of the vertices / texture coordinates / normals }
procedure TFGVertexIndexList.Sub_005077A0(Tri: Integer; var V0, V1, V2: TAffineVector);
begin
  Sub_00506E60(Tri, FOwner.FOwner.FVertices.List, FVertexIndices, V0, V1, V2);
end;

procedure TFGVertexIndexList.Sub_005077C8(Tri: Integer; var V0, V1, V2: TAffineVector);
begin
  Sub_00506E60(Tri, FOwner.FOwner.FTexCoords.List, FVertexIndices, V0, V1, V2);
end;

procedure TFGVertexIndexList.Sub_005077F0(Tri: Integer; var V0, V1, V2: TAffineVector);
begin
  Sub_00506E60(Tri, FOwner.FOwner.FNormals.List, FVertexIndices, V0, V1, V2);
end;

procedure TFGVertexIndexList.Sub_00507818(Tri: Integer; var V0, V1, V2: TAffineVector);
begin
  Sub_00507300(Tri, FOwner.FOwner.FVertices.List, FVertexIndices, V0, V1, V2);
end;

procedure TFGVertexIndexList.Sub_00507840(Tri: Integer; var V0, V1, V2: TAffineVector);
begin
  Sub_00507300(Tri, FOwner.FOwner.FTexCoords.List, FVertexIndices, V0, V1, V2);
end;

procedure TFGVertexIndexList.Sub_00507868(Tri: Integer; var V0, V1, V2: TAffineVector);
begin
  Sub_00507300(Tri, FOwner.FOwner.FNormals.List, FVertexIndices, V0, V1, V2);
end;

{ TFGVertexNormalTexIndexList }

{ 0x507890 }
constructor TFGVertexNormalTexIndexList.Create;
begin
  inherited Create;
  FNormalIndices := TIntegerList.Create;
  FTexCoordIndices := TIntegerList.Create;
end;

{ 0x5078E4 }
destructor TFGVertexNormalTexIndexList.Destroy;
begin
  FTexCoordIndices.Free;
  FNormalIndices.Free;
  inherited Destroy;
end;

{ 0x50791C }
procedure TFGVertexNormalTexIndexList.WriteToFiler(Writer: TVirtualWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  FNormalIndices.WriteToFiler(Writer);
  FTexCoordIndices.WriteToFiler(Writer);
end;

{ 0x50794C }
procedure TFGVertexNormalTexIndexList.ReadFromFiler(Reader: TVirtualReader);
var
  ArchiveVersion: Integer;
begin
  inherited ReadFromFiler(Reader);
  ArchiveVersion := Reader.ReadInteger;
  if ArchiveVersion = 0 then
  begin
    FNormalIndices.ReadFromFiler(Reader);
    FTexCoordIndices.ReadFromFiler(Reader);
  end
  else
    Sub_0089D870(ArchiveVersion);
end;

{ 0x50798C BuildList (immediate mode) }
procedure TFGVertexNormalTexIndexList.Sub_0050798C(var mrci: TRenderContextInfo);
var
  M: TMeshObject;
  VertexPool, NormalPool, TexCoordPool, TanPool, BinPool: PAffineVectorArray;
  TanUnit, BinUnit: Cardinal;
  Idx, NormalIdx, TexCoordIdx: PIntegerArray;
  I: Integer;
begin
  M := FOwner.FOwner;
  VertexPool := M.FVertices.List;
  NormalPool := M.FNormals.List;
  TexCoordPool := M.FTexCoords.List;
  TanUnit := 0;
  BinUnit := 0;
  if M.FTangentSpaceBuilt then
  begin
    TanPool := M.Sub_004F93D8.List;
    BinPool := M.Sub_004F93F0.List;
    TanUnit := Cardinal(M.FPrimaryUV) + GL_TEXTURE0_ARB;
    BinUnit := Cardinal(M.FSecondaryUV) + GL_TEXTURE0_ARB;
  end
  else
  begin
    TanPool := nil;
    BinPool := nil;
  end;
  case FMode of
    fgmmTriangles, fgmmFlatTriangles: glBegin(GL_TRIANGLES);
    fgmmTriangleStrip: glBegin(GL_TRIANGLE_STRIP);
    fgmmTriangleFan: glBegin(GL_TRIANGLE_FAN);
  end;
  Idx := FVertexIndices.List;
  if FNormalIndices.Count > 0 then
    NormalIdx := FNormalIndices.List
  else
    NormalIdx := Idx;
  if FTexCoordIndices.Count > 0 then
    TexCoordIdx := FTexCoordIndices.List
  else
    TexCoordIdx := Idx;
  if TexCoordPool <> nil then
  begin
    if TanPool <> nil then
    begin
      for I := 0 to FVertexIndices.Count - 1 do
      begin
        glNormal3fv(@NormalPool^[NormalIdx^[I]]);
        xglTexCoord2fv(@TexCoordPool^[TexCoordIdx^[I]]);
        glVertex3fv(@VertexPool^[Idx^[I]]);
        glMultiTexCoord3fvARB(TanUnit, @TanPool^[Idx^[I]]);
        glMultiTexCoord3fvARB(BinUnit, @BinPool^[Idx^[I]]);
      end;
    end
    else
      for I := 0 to FVertexIndices.Count - 1 do
      begin
        glNormal3fv(@NormalPool^[NormalIdx^[I]]);
        xglTexCoord2fv(@TexCoordPool^[TexCoordIdx^[I]]);
        glVertex3fv(@VertexPool^[Idx^[I]]);
      end;
  end
  else
    for I := 0 to FVertexIndices.Count - 1 do
    begin
      glNormal3fv(@NormalPool^[NormalIdx^[I]]);
      glVertex3fv(@VertexPool^[Idx^[I]]);
    end;
  glEnd;
end;

{ 0x507B94 AddToTriangles }
procedure TFGVertexNormalTexIndexList.Sub_00507B94(AList: TAffineVectorList; ATexCoords: TAffineVectorList;
  ANormals: TAffineVectorList);
var
  MO: TMeshObject;
begin
  MO := FOwner.FOwner;
  Sub_00506454(MO.FVertices, AList, FVertexIndices);
  Sub_00506454(MO.FTexCoords, ATexCoords, FTexCoordIndices);
  Sub_00506454(MO.FNormals, ANormals, FNormalIndices);
end;

{ 0x507BE8 Add }
procedure TFGVertexNormalTexIndexList.Sub_00507BE8(VertexIdx, NormalIdx, TexCoordIdx: Integer);
begin
  Sub_00506798(VertexIdx);
  FNormalIndices.Sub_004AA56C(NormalIdx);
  FTexCoordIndices.Sub_004AA56C(TexCoordIdx);
end;

{ 0x507C14: unindex (normals and texture coordinates through their own index lists) }
procedure TFGVertexNormalTexIndexList.Sub_005067A4;
var
  M: TMeshObject;
  K, I, J: Integer;
  PV, PN, PT, E1, E2: PAffineVectorArray;
  HasN, HasT, HasE1, HasE2: Boolean;
  L1, L2, L3, L4, L5: TAffineVectorList;
  NIdx, TIdx, VIdx: PIntegerArray;
begin
  M := FOwner.FOwner;
  VIdx := FVertexIndices.List;
  if FNormalIndices.Count > 0 then NIdx := FNormalIndices.List else NIdx := VIdx;
  if FTexCoordIndices.Count > 0 then TIdx := FTexCoordIndices.List else TIdx := VIdx;
  if M.FTangentSpaceBuilt then
  begin
    if (M.FPrimaryUV > -1) and (M.FPrimaryUV < M.FTexCoords.Count) then
    begin
      E1 := M.Sub_004F93D8.List;
      HasE1 := M.Sub_004F93D8.Count = M.FVertices.Count;
    end
    else
    begin
      E1 := nil;
      HasE1 := False;
    end;
    if (M.FSecondaryUV > -1) and (M.FSecondaryUV < M.FTexCoords.Count) then
    begin
      E2 := M.Sub_004F93F0.List;
      HasE2 := M.Sub_004F93F0.Count = M.FVertices.Count;
    end
    else
    begin
      E2 := nil;
      HasE2 := False;
    end;
  end
  else
  begin
    E1 := nil;
    HasE1 := False;
    E2 := nil;
    HasE2 := False;
  end;
  PV := M.FVertices.List;
  PN := M.FNormals.List;
  PT := M.FTexCoords.List;
  HasN := PN <> nil;
  HasT := PT <> nil;
  L1 := TAffineVectorList.Create;
  L2 := TAffineVectorList.Create;
  L3 := TAffineVectorList.Create;
  L4 := TAffineVectorList.Create;
  L5 := TAffineVectorList.Create;
  L1.Sub_004A95B4(FVertexIndices.Count);
  if HasN then L2.Sub_004A95B4(FVertexIndices.Count);
  if HasT then L3.Sub_004A95B4(FVertexIndices.Count);
  if HasE1 then L4.Sub_004A95B4(FVertexIndices.Count);
  if HasE2 then L5.Sub_004A95B4(FVertexIndices.Count);
  if M is TMorphableMeshObject then
  begin
    for I := 0 to FVertexIndices.Count - 1 do
    begin
      if M.FVertices.Count > 0 then begin J := VIdx^[I]; L1.List^[I] := PV^[J]; end;
      if HasN and (M.FNormals.Count > 0) then begin J := NIdx^[I]; L2.List^[I] := PN^[J]; end;
      if HasT then begin J := TIdx^[I]; L3.List^[I] := PT^[J]; end;
      if HasE1 then begin J := VIdx^[I]; L4.List^[I] := E1^[J]; end;
      if HasE2 then begin J := VIdx^[I]; L5.List^[I] := E2^[J]; end;
    end;
    M.FVertices.Assign(L1);
    M.FNormals.Assign(L2);
    M.FTexCoords.Assign(L3);
    if HasE1 then M.Sub_004F93D8.Assign(L4);
    if HasE2 then M.Sub_004F93F0.Assign(L5);
    for K := 0 to TMorphableMeshObject(M).FMorphTargets.Count - 1 do
    begin
      PV := TMorphableMeshObject(M).FMorphTargets.Sub_004FB73C(K).FVertices.List;
      PN := TMorphableMeshObject(M).FMorphTargets.Sub_004FB73C(K).FNormals.List;
      for I := 0 to FVertexIndices.Count - 1 do
      begin
        J := VIdx^[I];
        L1.List^[I] := PV^[J];
        J := NIdx^[I];
        L2.List^[I] := PN^[J];
      end;
      TMorphableMeshObject(M).FMorphTargets.Sub_004FB73C(K).FVertices.Assign(L1);
      TMorphableMeshObject(M).FMorphTargets.Sub_004FB73C(K).FNormals.Assign(L2);
    end;
    for I := 0 to FVertexIndices.Count - 1 do
      VIdx^[I] := I;
    FTexCoordIndices.Sub_004A95B4(0);
    FNormalIndices.Sub_004A95B4(0);
  end
  else
  begin
    for I := 0 to FVertexIndices.Count - 1 do
    begin
      J := VIdx^[I];
      L1.List^[I] := PV^[J];
      if HasE1 then L4.List^[I] := E1^[J];
      if HasE2 then L5.List^[I] := E2^[J];
      if HasN then begin J := NIdx^[I]; L2.List^[I] := PN^[J]; end;
      if HasT then begin J := TIdx^[I]; L3.List^[I] := PT^[J]; end;
      VIdx^[I] := I;
    end;
    FTexCoordIndices.Sub_004A95B4(0);
    FNormalIndices.Sub_004A95B4(0);
    M.FVertices.Assign(L1);
    M.FNormals.Assign(L2);
    M.FTexCoords.Assign(L3);
    if HasE1 then M.Sub_004F93D8.Assign(L4);
    if HasE2 then M.Sub_004F93F0.Assign(L5);
  end;
  L1.Free;
  L2.Free;
  L3.Free;
  L4.Free;
  L5.Free;
end;

{ 0x508298 }
procedure TFGVertexNormalTexIndexList.Sub_005077C8(Tri: Integer; var V0, V1, V2: TAffineVector);
begin
  if FTexCoordIndices.Count > 0 then
    Sub_00506E60(Tri, FOwner.FOwner.FTexCoords.List, FTexCoordIndices, V0, V1, V2)
  else
    Sub_00506E60(Tri, FOwner.FOwner.FTexCoords.List, FVertexIndices, V0, V1, V2);
end;

{ 0x5082E8 }
procedure TFGVertexNormalTexIndexList.Sub_005077F0(Tri: Integer; var V0, V1, V2: TAffineVector);
begin
  if FNormalIndices.Count > 0 then
    Sub_00506E60(Tri, FOwner.FOwner.FNormals.List, FNormalIndices, V0, V1, V2)
  else
    Sub_00506E60(Tri, FOwner.FOwner.FNormals.List, FVertexIndices, V0, V1, V2);
end;

{ 0x508338 }
procedure TFGVertexNormalTexIndexList.Sub_00507840(Tri: Integer; var V0, V1, V2: TAffineVector);
begin
  if FTexCoordIndices.Count > 0 then
    Sub_00507300(Tri, FOwner.FOwner.FTexCoords.List, FTexCoordIndices, V0, V1, V2)
  else
    Sub_00507300(Tri, FOwner.FOwner.FTexCoords.List, FVertexIndices, V0, V1, V2);
end;

{ 0x508388 }
procedure TFGVertexNormalTexIndexList.Sub_00507868(Tri: Integer; var V0, V1, V2: TAffineVector);
begin
  if FNormalIndices.Count > 0 then
    Sub_00507300(Tri, FOwner.FOwner.FNormals.List, FNormalIndices, V0, V1, V2)
  else
    Sub_00507300(Tri, FOwner.FOwner.FNormals.List, FVertexIndices, V0, V1, V2);
end;

{ TFGIndexTexCoordList }

{ 0x5083D8 }
constructor TFGIndexTexCoordList.Create;
begin
  inherited Create;
  FTexCoords := TAffineVectorList.Create;
end;

{ 0x50841C }
destructor TFGIndexTexCoordList.Destroy;
begin
  FTexCoords.Free;
  inherited Destroy;
end;

{ 0x50844C }
procedure TFGIndexTexCoordList.WriteToFiler(Writer: TVirtualWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);
  FTexCoords.WriteToFiler(Writer);
end;

{ 0x508474 }
procedure TFGIndexTexCoordList.ReadFromFiler(Reader: TVirtualReader);
var
  ArchiveVersion: Integer;
begin
  inherited ReadFromFiler(Reader);
  ArchiveVersion := Reader.ReadInteger;
  if ArchiveVersion = 0 then
    FTexCoords.ReadFromFiler(Reader)
  else
    Sub_0089D870(ArchiveVersion);
end;

{ 0x5084A8 BuildList (immediate mode, own texture coordinates) }
procedure TFGIndexTexCoordList.Sub_0050798C(var mrci: TRenderContextInfo);
var
  TexCoordPool, VertexPool, NormalPool, T1, T2: PAffineVectorArray;
  ColorPool: PVectorArray;
  U1, U2: Cardinal;
  Idx: PIntegerArray;
  GotColor: Boolean;
  M: TMeshObject;
  I, J: Integer;
begin
  TexCoordPool := FTexCoords.List;
  Idx := FVertexIndices.List;
  M := FOwner.FOwner;
  VertexPool := M.FVertices.List;
  ColorPool := M.FColors.List;
  GotColor := M.FVertices.Count = M.FColors.Count;
  if M.FVertices.Count = M.FNormals.Count then
    NormalPool := M.FNormals.List
  else
    NormalPool := nil;
  U1 := 0;
  U2 := 0;
  if M.FTangentSpaceBuilt then
  begin
    T1 := M.Sub_004F93D8.List;
    T2 := M.Sub_004F93F0.List;
    U1 := Cardinal(M.FPrimaryUV) + GL_TEXTURE0_ARB;
    U2 := Cardinal(M.FSecondaryUV) + GL_TEXTURE0_ARB;
  end
  else
  begin
    T1 := nil;
    T2 := nil;
  end;
  case FMode of
    fgmmTriangles, fgmmFlatTriangles: glBegin(GL_TRIANGLES);
    fgmmTriangleStrip: glBegin(GL_TRIANGLE_STRIP);
    fgmmTriangleFan: glBegin(GL_TRIANGLE_FAN);
  end;
  if GotColor then
  begin
    if NormalPool <> nil then
    begin
      if T1 <> nil then
        for I := 0 to FVertexIndices.Count - 1 do
        begin
          xglTexCoord2fv(@TexCoordPool^[I]);
          J := Idx^[I];
          glColor4fv(@ColorPool^[J]);
          glNormal3fv(@NormalPool^[J]);
          glVertex3fv(@VertexPool^[J]);
          glMultiTexCoord3fvARB(U1, @T1^[J]);
          glMultiTexCoord3fvARB(U2, @T2^[J]);
        end
      else
        for I := 0 to FVertexIndices.Count - 1 do
        begin
          xglTexCoord2fv(@TexCoordPool^[I]);
          J := Idx^[I];
          glColor4fv(@ColorPool^[J]);
          glNormal3fv(@NormalPool^[J]);
          glVertex3fv(@VertexPool^[J]);
        end;
    end
    else
      for I := 0 to FVertexIndices.Count - 1 do
      begin
        xglTexCoord2fv(@TexCoordPool^[I]);
        glColor4fv(@ColorPool^[Idx^[I]]);
        glVertex3fv(@VertexPool^[Idx^[I]]);
      end;
  end
  else
  begin
    if NormalPool <> nil then
    begin
      if T1 <> nil then
        for I := 0 to FVertexIndices.Count - 1 do
        begin
          xglTexCoord2fv(@TexCoordPool^[I]);
          J := Idx^[I];
          glNormal3fv(@NormalPool^[J]);
          glVertex3fv(@VertexPool^[J]);
          glMultiTexCoord3fvARB(U1, @T1^[J]);
          glMultiTexCoord3fvARB(U2, @T2^[J]);
        end
      else
        for I := 0 to FVertexIndices.Count - 1 do
        begin
          xglTexCoord2fv(@TexCoordPool^[I]);
          J := Idx^[I];
          glNormal3fv(@NormalPool^[J]);
          glVertex3fv(@VertexPool^[J]);
        end;
    end
    else
      for I := 0 to FVertexIndices.Count - 1 do
      begin
        xglTexCoord2fv(@TexCoordPool^[I]);
        glVertex3fv(@VertexPool^[Idx^[I]]);
      end;
  end;
  glEnd;
end;

{ 0x508818 AddToTriangles (the strip branch converts ATexCoords into the own list, as in the game) }
procedure TFGIndexTexCoordList.Sub_00507B94(AList: TAffineVectorList; ATexCoords: TAffineVectorList;
  ANormals: TAffineVectorList);
var
  Own: TAffineVectorList;
  N, I: Integer;
begin
  Sub_00506454(FOwner.FOwner.FVertices, AList, FVertexIndices);
  Sub_00506454(FOwner.FOwner.FNormals, ANormals, FVertexIndices);
  Own := FTexCoords;
  case FMode of
    fgmmTriangles, fgmmFlatTriangles:
      if Assigned(ATexCoords) then
      begin
        N := (FVertexIndices.Count div 3) * 3;
        ATexCoords.Sub_004A9670(ATexCoords.Count + N);
        for I := 0 to N - 1 do
          ATexCoords.Sub_004A9C10(Own.Sub_004A9D98(I));
      end;
    fgmmTriangleStrip:
      if Assigned(ATexCoords) then
        Sub_004F4FB8(ATexCoords, Own);
    fgmmTriangleFan:
      if Assigned(ATexCoords) then
      begin
        ATexCoords.Sub_004A9670(ATexCoords.Count + (FVertexIndices.Count - 2) * 3);
        for I := 2 to FVertexIndices.Count - 1 do
          ATexCoords.Sub_004A9C50(Own.Sub_004A9D98(0), Own.Sub_004A9D98(I - 1), Own.Sub_004A9D98(I));
      end;
  end;
end;

{ 0x508954 Add }
procedure TFGIndexTexCoordList.Sub_00508954(Idx: Integer; S, T: Single);
begin
  FTexCoords.Sub_004A9D04(S, T, 0);
  Sub_00506798(Idx);
end;

{ 0x50897C: unindex (the own texture coordinates stay per corner) }
procedure TFGIndexTexCoordList.Sub_005067A4;
var
  MO: TMeshObject;
  J, I, K: Integer;
  IL: PIntegerArray;
  V, N, TC, LM: PAffineVectorArray;
  C: PVectorArray;
  HasN, HasC, HasT, HasLM: Boolean;
  NV, NN, NT, NLM: TAffineVectorList;
  NC: TVectorList;
begin
  MO := FOwner.FOwner;
  IL := FVertexIndices.List;
  V := MO.FVertices.List;
  N := MO.FNormals.List;
  C := MO.FColors.List;
  if MO.FTangentSpaceBuilt then
  begin
    if (MO.FPrimaryUV > -1) and (MO.FPrimaryUV < MO.FTexCoords.Count) then
    begin
      TC := MO.Sub_004F93D8.List;
      HasT := MO.Sub_004F93D8.Count = MO.FVertices.Count;
    end
    else
    begin
      TC := nil;
      HasT := False;
    end;
    if (MO.FSecondaryUV > -1) and (MO.FSecondaryUV < MO.FTexCoords.Count) then
    begin
      LM := MO.Sub_004F93F0.List;
      HasLM := MO.Sub_004F93F0.Count = MO.FVertices.Count;
    end
    else
    begin
      LM := nil;
      HasLM := False;
    end;
  end
  else
  begin
    TC := nil;
    HasT := False;
    LM := nil;
    HasLM := False;
  end;
  HasN := MO.FVertices.Count = MO.FNormals.Count;
  HasC := MO.FVertices.Count = MO.FColors.Count;
  NV := TAffineVectorList.Create;
  NN := TAffineVectorList.Create;
  NC := TVectorList.Create;
  NT := TAffineVectorList.Create;
  NLM := TAffineVectorList.Create;
  NV.Sub_004A95B4(FVertexIndices.Count);
  if HasN then NN.Sub_004A95B4(FVertexIndices.Count);
  if HasC then NC.Sub_004A95B4(FVertexIndices.Count);
  if HasT then NT.Sub_004A95B4(FVertexIndices.Count);
  if HasLM then NLM.Sub_004A95B4(FVertexIndices.Count);
  if MO is TMorphableMeshObject then
  begin
    for I := 0 to FVertexIndices.Count - 1 do
    begin
      K := IL^[I];
      if MO.FVertices.Count > 0 then NV.List^[I] := V^[K];
      if HasN and (MO.FNormals.Count > 0) then NN.List^[I] := N^[K];
      if HasC then NC.List^[I] := C^[K];
      if HasT then NT.List^[I] := TC^[K];
      if HasLM then NLM.List^[I] := LM^[K];
    end;
    MO.FVertices.Assign(NV);
    MO.FNormals.Assign(NN);
    MO.FColors.Assign(NC);
    if HasT then MO.Sub_004F93D8.Assign(NT);
    if HasLM then MO.Sub_004F93F0.Assign(NLM);
    for J := 0 to TMorphableMeshObject(MO).FMorphTargets.Count - 1 do
    begin
      V := TMorphableMeshObject(MO).FMorphTargets.Sub_004FB73C(J).FVertices.List;
      N := TMorphableMeshObject(MO).FMorphTargets.Sub_004FB73C(J).FNormals.List;
      for I := 0 to FVertexIndices.Count - 1 do
      begin
        K := IL^[I];
        NV.List^[I] := V^[K];
        NN.List^[I] := N^[K];
      end;
      TMorphableMeshObject(MO).FMorphTargets.Sub_004FB73C(J).FVertices.Assign(NV);
      TMorphableMeshObject(MO).FMorphTargets.Sub_004FB73C(J).FNormals.Assign(NN);
    end;
    for I := 0 to FVertexIndices.Count - 1 do
      IL^[I] := I;
  end
  else
  begin
    for I := 0 to FVertexIndices.Count - 1 do
    begin
      K := IL^[I];
      NV.List^[I] := V^[K];
      if HasN then NN.List^[I] := N^[K];
      if HasC then NC.List^[I] := C^[K];
      if HasT then NT.List^[I] := TC^[K];
      if HasLM then NLM.List^[I] := LM^[K];
      IL^[I] := I;
    end;
    MO.FVertices.Assign(NV);
    MO.FNormals.Assign(NN);
    MO.FColors.Assign(NC);
    if HasT then MO.Sub_004F93D8.Assign(NT);
    if HasLM then MO.Sub_004F93F0.Assign(NLM);
  end;
  NV.Free;
  NN.Free;
  NC.Free;
  NT.Free;
  NLM.Free;
end;

{ 0x508F6C }
procedure TFGIndexTexCoordList.Sub_005077C8(Tri: Integer; var V0, V1, V2: TAffineVector);
begin
  Sub_00506E60(Tri, FTexCoords.List, nil, V0, V1, V2);
end;

{ 0x508F8C }
procedure TFGIndexTexCoordList.Sub_00507840(Tri: Integer; var V0, V1, V2: TAffineVector);
begin
  Sub_00507300(Tri, FTexCoords.List, nil, V0, V1, V2);
end;

{ TFaceGroups }

{ 0x508FAC }
constructor TFaceGroups.CreateOwned(AOwner: TMeshObject);
begin
  FOwner := AOwner;
  Create;
end;

{ 0x508FE4 }
destructor TFaceGroups.Destroy;
begin
  Clear;
  inherited Destroy;
end;

{ 0x509010 }
procedure TFaceGroups.ReadFromFiler(Reader: TVirtualReader);
var
  I: Integer;
begin
  inherited ReadFromFiler(Reader);
  for I := 0 to Count - 1 do
    Sub_00509074(I).FOwner := Self;
end;

{ 0x50903C }
procedure TFaceGroups.Clear;
var
  I: Integer;
  FG: TFaceGroup;
begin
  for I := 0 to Count - 1 do
  begin
    FG := Sub_00509074(I);
    if Assigned(FG) then
    begin
      FG.FOwner := nil;
      FG.Free;
    end;
  end;
  inherited Clear;
end;

{ 0x509074 }
function TFaceGroups.Sub_00509074(Index: Integer): TFaceGroup;
begin
  Result := TFaceGroup(List^[Index]);
end;

{ 0x50907C }
procedure TFaceGroups.Sub_0050907C(MatLib: TOSWMaterialLibrary);
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    TFaceGroup(List^[I]).Sub_005062D8(MatLib);
end;

{ 0x5090A8 }
procedure TFaceGroups.Sub_005090A8;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    TFaceGroup(List^[I]).Sub_00506304;
end;

{ 0x5090CC }
procedure TFaceGroups.Sub_005090CC(AList, ATexCoords, ANormals: TAffineVectorList);
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    Sub_00509074(I).Sub_00507B94(AList, ATexCoords, ANormals);
end;

{ 0x509130 }
function Sub_00509130(Item1, Item2: TObject): Integer;
var
  A, B: TFaceGroup;
  OpaqueA, OpaqueB: Boolean;
begin
  A := TFaceGroup(Item1);
  B := TFaceGroup(Item2);
  OpaqueA := A.Sub_00509114;
  OpaqueB := B.Sub_00509114;
  if OpaqueA = OpaqueB then
  begin
    Result := CompareStr(A.FMaterialName, B.FMaterialName);
    if Result = 0 then
      Result := A.FLightMapIndex - B.FLightMapIndex;
  end
  else if OpaqueA then
    Result := -1
  else
    Result := 1;
end;

{ 0x509174 }
procedure TFaceGroups.Sub_00509174;
begin
  Sub_0050907C(TOSWBaseMesh(FOwner.FOwner.FOwner).FMaterialLibrary);
  Sort(Sub_00509130);
end;

{ 0x50919C }
procedure TFaceGroups.Sub_0050919C;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    TFaceGroup(List^[I]).Sub_005067A4;
end;

{ ---------------------------------------------------------------- TSkinnedMeshObject }

{ 0x4FBD24 }
constructor TSkinnedMeshObject.Create;
begin
  FSkeletonFrames := TSkeletonFrameList.Create;
  FBaseFrames := nil;
  FList80 := TAffineVectorList.Create;
  FList84 := TAffineVectorList.Create;
  FList88 := nil;
  FList8C := nil;
  FLastFrame := -1;
  FFieldF0 := -1;
  FFieldF4 := False;
  FList90 := TAffineVectorList.Create;
  FList94 := TAffineVectorList.Create;
  FList98 := TAffineVectorList.Create;
  FList9C := nil;
  FListA0 := nil;
  FArraysDeclared := True;
  FBoneMatrices := nil;
  FFieldA8 := False;
  FBuffers[0] := 0;
  FBuffers[1] := 0;
  FBuffers[2] := 0;
  FBuffers[3] := 0;
  FFieldBC := True;
  FHandles[0] := nil;
  FHandles[1] := nil;
  FHandles[2] := nil;
  FSkinVertexCount := 4;
  FSkinBoneCount := 5;
  FFieldD4 := -1;
  FUniformName := 'boneMatrices[0]';
  FMemDC := nil;
  FMemE4 := nil;
  FMemE0 := nil;
  FMemE8 := nil;
  FFrame1 := 0;
  FFrame2 := 0;
  FFrameDelta := 0;
  FInterpolate := False;
  inherited Create;
end;

{ 0x4FBEDC }
destructor TSkinnedMeshObject.Destroy;
var
  I: Integer;
begin
  Sub_004F74BC;
  FSkeletonFrames.Free;
  FList80.Free;
  FList84.Free;
  FList88.Free;
  FList8C.Free;
  FList90.Free;
  FList94.Free;
  FList98.Free;
  FList9C.Free;
  FListA0.Free;
  for I := 0 to 2 do
    FHandles[I].Free;
  inherited Destroy;
end;

function TSkinnedMeshObject.GetFrameCount: Integer;
begin
  Result := Integer(PtrInt(FBaseFrames));
end;

procedure TSkinnedMeshObject.SetFrameCount(Value: Integer);
begin
  { PORT: the native field +7C is a TList for 0x505EE4 and an integer frame count for the OSS loader }
  FBaseFrames := TList(Pointer(PtrInt(Value)));
end;

{ 0x4FB930 }
function TSkinnedMeshObject.Sub_004FB930: Integer;
begin
  Result := FSkeletonFrames.Count;
end;

procedure FreeContextHandles(var H: array of TObject);
var
  I: Integer;
begin
  for I := 0 to High(H) do
    if H[I] <> nil then
    begin
      TOSWContextHandle(H[I]).Sub_004C0710;
      H[I].Destroy;
      H[I] := nil;
    end;
end;

{ 0x4FB938 }
procedure TSkinnedMeshObject.Sub_004FB938(Value: Integer);
begin
  if Value = FSkinVertexCount then
    Exit;
  FSkinVertexCount := Value;
  FreeContextHandles(FHandles);
end;

{ 0x4FB9B8 }
procedure TSkinnedMeshObject.Sub_004FB9B8(Value: Integer);
begin
  if Value = FSkinBoneCount then
    Exit;
  FSkinBoneCount := Value;
  FreeContextHandles(FHandles);
end;

{ 0x4FBA38 }
procedure TSkinnedMeshObject.Sub_004FBA38(Value: Integer);
begin
  if Value = FVerticeBoneWeightCount then
    Exit;
  FVerticeBoneWeightCount := Value;
  if FVerticeBoneWeightCount > FVerticeBoneWeightCapacity then
    Sub_004FBA60(FVerticeBoneWeightCount + 16);
  FLastVerticeBoneWeightCount := FVerticeBoneWeightCount;
end;

{ 0x4FBA60 }
procedure TSkinnedMeshObject.Sub_004FBA60(Value: Integer);
begin
  if Value = FVerticeBoneWeightCapacity then
    Exit;
  FVerticeBoneWeightCapacity := Value;
  Sub_004FBA80;
end;

{ 0x4FBA70 }
procedure TSkinnedMeshObject.Sub_004FBA70(Value: Integer);
begin
  if Value = FBonesPerVertex then
    Exit;
  FBonesPerVertex := Value;
  Sub_004FBA80;
end;

{ 0x4FBA80: one block of Capacity * BonesPerVertex weights, rows into it }
procedure TSkinnedMeshObject.Sub_004FBA80;
var
  N, I, J, W: Integer;
  NewVBW: PVerticesBoneWeights;
begin
  N := FBonesPerVertex * FVerticeBoneWeightCapacity;
  if N = 0 then
  begin
    if FVerticesBonesWeights <> nil then
    begin
      FreeMem(FVerticesBonesWeights^[0]);
      FreeMem(FVerticesBonesWeights);
      FVerticesBonesWeights := nil;
    end;
  end
  else
  begin
    GetMem(NewVBW, FVerticeBoneWeightCapacity * SizeOf(Pointer));
    NewVBW^[0] := AllocMem(N * SizeOf(TVertexBoneWeight));
    for I := 1 to FVerticeBoneWeightCapacity - 1 do
      NewVBW^[I] := PVertexBoneWeightArray(PtrUInt(NewVBW^[0]) +
        PtrUInt(I * SizeOf(TVertexBoneWeight) * FBonesPerVertex));
    N := FLastVerticeBoneWeightCount;
    if FVerticeBoneWeightCount < N then
      N := FVerticeBoneWeightCount;
    W := FLastBonesPerVertex;
    if FBonesPerVertex < W then
      W := FBonesPerVertex;
    for I := 0 to N - 1 do
      for J := 0 to W - 1 do
        NewVBW^[I]^[J] := FVerticesBonesWeights^[I]^[J];
    if FVerticesBonesWeights <> nil then
    begin
      FreeMem(FVerticesBonesWeights^[0]);
      FreeMem(FVerticesBonesWeights);
    end;
    FVerticesBonesWeights := NewVBW;
  end;
  FLastVerticeBoneWeightCount := FVerticeBoneWeightCount;
  FLastBonesPerVertex := FBonesPerVertex;
end;

{ 0x4FBB94 }
procedure TSkinnedMeshObject.Sub_004FBB94;
begin
  if GL_ARB_vertex_buffer_object then
  begin
    if FBuffers[0] <> 0 then glDeleteBuffersARB(1, @FBuffers[0]);
    if FBuffers[1] <> 0 then glDeleteBuffersARB(1, @FBuffers[1]);
    if FBuffers[2] <> 0 then glDeleteBuffersARB(1, @FBuffers[2]);
    if FBuffers[3] <> 0 then glDeleteBuffersARB(1, @FBuffers[3]);
    FBuffers[0] := 0;
    FBuffers[1] := 0;
    FBuffers[2] := 0;
    FBuffers[3] := 0;
  end;
end;

{ 0x4FBC34 }
procedure TSkinnedMeshObject.Sub_004F8DDC;
begin
  inherited Sub_004F8DDC;
  if FList88 = nil then FList88 := TAffineVectorList.Create;
  if FList8C = nil then FList8C := TAffineVectorList.Create;
  if FList9C = nil then FList9C := TAffineVectorList.Create;
  if FListA0 = nil then FListA0 := TAffineVectorList.Create;
end;

{ 0x4FBCAC }
procedure TSkinnedMeshObject.Sub_004F8DEC;
begin
  inherited Sub_004F8DEC;
  if FList88 = nil then FList88 := TAffineVectorList.Create;
  if FList8C = nil then FList8C := TAffineVectorList.Create;
  if FList9C = nil then FList9C := TAffineVectorList.Create;
  if FListA0 = nil then FListA0 := TAffineVectorList.Create;
end;

{ 0x505C0C }
procedure TSkinnedMeshObject.Sub_004F74BC;
begin
  inherited Sub_004F74BC;
  FVerticeBoneWeightCount := 0;
  FBonesPerVertex := 0;
  Sub_004FBA80;
  FSkeletonFrames.Clear;
  FList80.Sub_004A96C4;
  FList84.Sub_004A96C4;
  if FList88 <> nil then FList88.Sub_004A96C4;
  if FList8C <> nil then FList8C.Sub_004A96C4;
  FLastFrame := -1;
  FList90.Sub_004A96C4;
  FList94.Sub_004A96C4;
  FList98.Sub_004A96C4;
  if FList9C <> nil then FList9C.Sub_004A96C4;
  if FListA0 <> nil then FListA0.Sub_004A96C4;
  Sub_00505CFC;
  Sub_004FBB94;
  FHandles[0].Free;
  FHandles[0] := nil;
  FHandles[1].Free;
  FHandles[1] := nil;
  FHandles[2].Free;
  FHandles[2] := nil;
  Sub_00505D18;
end;

{ 0x505CFC }
procedure TSkinnedMeshObject.Sub_00505CFC;
begin
  if FBoneMatrices = nil then
    Exit;
  FreeMem(FBoneMatrices);
  FBoneMatrices := nil;
end;

{ 0x505D18 }
procedure TSkinnedMeshObject.Sub_00505D18;
begin
  if FMemDC <> nil then begin FreeMem(FMemDC); FMemDC := nil; end;
  if FMemE4 <> nil then begin FreeMem(FMemE4); FMemE4 := nil; end;
  if FMemE0 <> nil then begin FreeMem(FMemE0); FMemE0 := nil; end;
  if FMemE8 <> nil then begin FreeMem(FMemE8); FMemE8 := nil; end;
end;

{ 0x505D7C }
procedure TSkinnedMeshObject.Sub_00505D7C(VertexID, WeightIndex, BoneID: Integer; Weight: Single);
begin
  FVerticesBonesWeights^[VertexID]^[WeightIndex].BoneID := BoneID;
  FVerticesBonesWeights^[VertexID]^[WeightIndex].Weight := Weight;
end;

{ 0x505D98: the extents of the vertices skinned by the frame }
procedure TSkinnedMeshObject.Sub_00505D98(Frame: Integer; var Min, Max: TAffineVector);
const
  BigValue: Single = 1E30;       { 0x8F5C98 }
  SmallValue: Single = -1E30;    { 0x8F5C9C }
var
  L, J, K: Integer;
  M: PMatrixArray;
  S: Single;
  V: TAffineVector;
begin
  Sub_004A2188(Min, BigValue, BigValue, BigValue);
  Sub_004A2188(Max, SmallValue, SmallValue, SmallValue);
  for L := FVertices.Count - 1 downto 0 do
  begin
    V := NullVector;
    for J := 0 to FBonesPerVertex - 1 do
      with FVerticesBonesWeights^[L]^[J] do
      begin
        if PInteger(@Weight)^ = 0 then
          Break;
        M := FSkeletonFrames.Sub_004F8404(BoneID).Sub_004F7CC8;
        Sub_004A2694(V, Sub_004A4910(FVertices.List^[L], M^[Frame]), Weight);
      end;
    for K := 0 to 2 do
    begin
      S := V[K];
      if S < Min[K] then
        Min[K] := S;
      if S > Max[K] then
        Max[K] := S;
    end;
  end;
end;

{ 0x505EE4: one base mesh per bone weight slot, the vertices and normals moved back by the inverted global
  matrices of the bones }
procedure TSkinnedMeshObject.Sub_00505EE4;
var
  I, J, K: Integer;
  MO: TBaseMeshObject;
  Bone: TSkeletonBone;
  M: TMatrix;
  V: TVector;
begin
  for I := 0 to FBaseFrames.Count - 1 do
    TObject(FBaseFrames[I]).Free;
  FBaseFrames.Clear;
  for J := 0 to FBonesPerVertex - 1 do
  begin
    MO := TBaseMeshObject.Create;
    FBaseFrames.Add(MO);
    MO.Sub_004F7ABC(FVertices);
    MO.Sub_004F7AC8(FNormals);
    for I := 0 to FVertices.Count - 1 do
    begin
      K := FVerticesBonesWeights^[I]^[J].BoneID;
      Bone := TOSWBaseMesh(FOwner.FOwner).FSkeleton.FRootBones.Sub_004F8540(K);
      Sub_004A22D8(V, FVertices.Sub_004A9D98(I));
      M := Bone.FGlobalMatrix;
      Sub_004A50B8(M);
      V := Sub_004A4814(V, M);
      MO.FVertices.Sub_004A9E64(I, PAffineVector(@V)^);
      Sub_004A227C(V, FNormals.Sub_004A9D98(I), 0);
      M := Bone.FGlobalMatrix;
      M[3] := NullHmgPoint;
      Sub_004A50B8(M);
      V := Sub_004A4814(V, M);
      MO.FNormals.Sub_004A9E64(I, PAffineVector(@V)^);
    end;
  end;
end;

{ 0x4FC078 BuildList: the renderer is chosen by the special tags 0 / 1 of the state cache }
procedure TSkinnedMeshObject.Sub_004FA860(var rci: TRenderContextInfo);
var
  A, B: Boolean;
begin
  A := 0 in rci.GLStates.SpecialTags;
  B := 1 in rci.GLStates.SpecialTags;
  if FInterpolate then
  begin
    if B then
    begin
      if A then
        Sub_00504308(FFrame1, FFrame2, FFrameDelta, rci)
      else
        Sub_005034D8(FFrame1, FFrame2, FFrameDelta, rci);
    end
    else if A then
      Sub_00500B58(FFrame1, FFrame2, FFrameDelta, rci)
    else
      Sub_0050057C(FFrame1, FFrame2, FFrameDelta, rci);
    Exit;
  end;
  if B then
  begin
    if A then
      Sub_005022EC(FFrame1, rci, False)
    else
      Sub_00501420(FFrame1, rci, False);
  end
  else if A then
    Sub_004FFC78(FFrame1, rci)
  else
    Sub_004FF680(FFrame1, rci);
end;

{ 0x4FBF94: both passes (with and without materials), the compile pass first when B }
procedure TSkinnedMeshObject.Sub_004FBF94(var rci: TRenderContextInfo; A: Boolean; B: Boolean);
var
  SavedIgnore: Boolean;
begin
  SavedIgnore := rci.ignoreMaterials;
  rci.ignoreMaterials := False;
  FLastFrame := -1;
  if B then
    if A then
      Sub_005022EC(0, rci, True)
    else
      Sub_00501420(0, rci, True);
  FLastFrame := -1;
  if A then
    Sub_004FFC78(0, rci)
  else
    Sub_004FF680(0, rci);
  rci.ignoreMaterials := True;
  FLastFrame := -1;
  if B then
    if A then
      Sub_005022EC(0, rci, True)
    else
      Sub_00501420(0, rci, True);
  FLastFrame := -1;
  if A then
    Sub_004FFC78(0, rci)
  else
    Sub_004FF680(0, rci);
  rci.ignoreMaterials := SavedIgnore;
end;

{ PORT: the tangent-space variants of the skinned drawing read the tangent lists (FList9C, FListA0), which only
  the actors with TangentSpace create (slots $40/$44). A mesh without them is drawn by the plain variant: drawing
  one under a tangent-space shader state crashed the game (Access violation reading $10 after the attack-area
  order of cannons; test port/tests/TestVectorFormats.pas). }
function SkinnedMeshUsesTangents(Obj: TSkinnedMeshObject; Tags: TOSWSpecialTags): Boolean;
begin
  Result := (0 in Tags) and (Obj.FList9C <> nil) and (Obj.FListA0 <> nil);
end;

function UseTangents(Obj: TSkinnedMeshObject; var rci: TRenderContextInfo): Boolean;
begin
  Result := SkinnedMeshUsesTangents(Obj, rci.GLStates.SpecialTags);
end;

{ 0x4FC164 }
procedure TSkinnedMeshObject.Sub_004FC164(Frame: Integer; var rci: TRenderContextInfo);
begin
  if 1 in rci.GLStates.SpecialTags then
  begin
    if UseTangents(Self, rci) then
      Sub_005022EC(Frame, rci, False)
    else
      Sub_00501420(Frame, rci, False);
  end
  else if UseTangents(Self, rci) then
    Sub_004FFC78(Frame, rci)
  else
    Sub_004FF680(Frame, rci);
end;

{ 0x4FC1B4 }
procedure TSkinnedMeshObject.Sub_004FC1B4(Frame1, Frame2: Integer; Delta: Single; var rci: TRenderContextInfo);
begin
  if 1 in rci.GLStates.SpecialTags then
  begin
    if UseTangents(Self, rci) then
      Sub_00504308(Frame1, Frame2, Delta, rci)
    else
      Sub_005034D8(Frame1, Frame2, Delta, rci);
  end
  else if UseTangents(Self, rci) then
    Sub_00500B58(Frame1, Frame2, Delta, rci)
  else
    Sub_0050057C(Frame1, Frame2, Delta, rci);
end;

procedure RenderWithBoneMatrices(Obj: TSkinnedMeshObject; var rci: TRenderContextInfo);
begin
  if 1 in rci.GLStates.SpecialTags then
  begin
    if UseTangents(Obj, rci) then
      Obj.Sub_004FE168(rci)
    else
      Obj.Sub_004FD314(rci);
  end
  else if UseTangents(Obj, rci) then
    Obj.Sub_004FCAB0(rci)
  else
    Obj.Sub_004FC528(rci);
end;

{ 0x4FC21C }
procedure TSkinnedMeshObject.Sub_004FC21C(BlendFrame, Frame: Integer; T: Single; var rci: TRenderContextInfo);
var
  I: Integer;
begin
  if FBoneMatrices = nil then
    FBoneMatrices := AllocMem(FSkeletonFrames.Count shl 6);
  for I := FSkeletonFrames.Count - 1 downto 0 do
    FSkeletonFrames.Sub_004F83CC(@FBoneMatrices^[I], I, Frame, BlendFrame, T);
  RenderWithBoneMatrices(Self, rci);
  Inc(G008F5C74);
end;

{ 0x4FC2E4 }
procedure TSkinnedMeshObject.Sub_004FC2E4(BlendFrame1, BlendFrame2, Frame1, Frame2: Integer; Delta, T: Single;
  var rci: TRenderContextInfo);
var
  M1, M2: TMatrix;
  I: Integer;
begin
  if FBoneMatrices = nil then
    FBoneMatrices := AllocMem(FSkeletonFrames.Count shl 6);
  for I := FSkeletonFrames.Count - 1 downto 0 do
  begin
    FSkeletonFrames.Sub_004F83CC(@M1, I, Frame1, Frame2, Delta);
    FSkeletonFrames.Sub_004F83CC(@M2, I, BlendFrame1, BlendFrame2, Delta);
    FBoneMatrices^[I] := Sub_004A2C34(M1, M2, T);
  end;
  RenderWithBoneMatrices(Self, rci);
  Inc(G008F5C78);
end;

{ 0x4FC3E0 }
procedure TSkinnedMeshObject.Sub_004FC3E0(BlendFrame, Frame: Integer; T: Single; M: PMatrix; AVertices, ANormals,
  ATexCoords: PAffineVectorArray; var ACount: Integer; var rci: TRenderContextInfo);
var
  I: Integer;
begin
  if FBoneMatrices = nil then
    FBoneMatrices := AllocMem(FSkeletonFrames.Count * 64);
  for I := FSkeletonFrames.Count - 1 downto 0 do
    FSkeletonFrames.Sub_004F83CC(@FBoneMatrices^[I], I, Frame, BlendFrame, T);
  Sub_004FF2F0(M, AVertices, ANormals, ATexCoords, ACount, rci);
  Inc(G008F5C74);
end;

{ 0x4FC468 }
procedure TSkinnedMeshObject.Sub_004FC468(BlendFrame1, BlendFrame2, Frame1, Frame2: Integer; Delta, T: Single;
  M: PMatrix; AVertices, ANormals, ATexCoords: PAffineVectorArray; var ACount: Integer; var rci: TRenderContextInfo);
var
  T1, T2: TMatrix;
  I: Integer;
begin
  if FBoneMatrices = nil then
    FBoneMatrices := AllocMem(FSkeletonFrames.Count * 64);
  for I := FSkeletonFrames.Count - 1 downto 0 do
  begin
    FSkeletonFrames.Sub_004F83CC(@T1, I, Frame1, Frame2, Delta);
    FSkeletonFrames.Sub_004F83CC(@T2, I, BlendFrame1, BlendFrame2, Delta);
    FBoneMatrices^[I] := Sub_004A2C34(T1, T2, T);
  end;
  Sub_004FF2F0(M, AVertices, ANormals, ATexCoords, ACount, rci);
  Inc(G008F5C78);
end;

{ The skinned render core (0x4FC528..0x504308): software skinning (FBoneMatrices or one skeleton frame) and
  shader skinning (bone matrices as a uniform, weights / bone indices as texture coordinates). }

{ 0x4FC528 }
procedure TSkinnedMeshObject.Sub_004FC528(var rci: TRenderContextInfo);
var
  SV, SN: PAffineVector;
  J: Integer;
  FG: TFGVertexNormalTexIndexList;
  VL, NL: PAffineVectorArray;
  V, N: PAffineVector;
  TL: PAffineVectorArray;
  NIdx, TIdx, VIdx: PIntegerArray;
  EV, EN, ET: PAffineVectorArray;
  I: Integer;
begin
  FG := TFGVertexNormalTexIndexList(FFaceGroups.Sub_00509074(0));
  VIdx := FG.FVertexIndices.List;
  if FG.FNormalIndices.Count > 0 then
    NIdx := FG.FNormalIndices.List
  else
    NIdx := VIdx;
  if FG.FTexCoordIndices.Count > 0 then
    TIdx := FG.FTexCoordIndices.List
  else
    TIdx := VIdx;
  TL := FTexCoords.List;
  if (FList80.Count <> FVertices.Count) or (FArraysDeclared and (FList90.Count <> FG.FVertexIndices.Count)) then
  begin
    FList80.Sub_004A95B4(FVertices.Count);
    FList84.Sub_004A95B4(FNormals.Count);
    if FArraysDeclared then
    begin
      FList90.Sub_004A95B4(FG.FVertexIndices.Count);
      FList94.Sub_004A95B4(FG.FVertexIndices.Count);
      FList98.Sub_004A95B4(FG.FVertexIndices.Count);
      ET := FList98.List;
      for I := FG.FVertexIndices.Count - 1 downto 0 do
        ET^[I] := TL^[TIdx^[I]];
    end;
  end;
  VL := FVertices.List;
  if not rci.ignoreMaterials then
  begin
    NL := FNormals.List;
    for I := FVertices.Count - 1 downto 0 do
    begin
      SV := @FList80.List^[I];
      SN := @FList84.List^[I];
      SV^ := NullVector;
      SN^ := NullVector;
      V := @VL^[I];
      N := @NL^[I];
      for J := 0 to FBonesPerVertex - 1 do
        with FVerticesBonesWeights^[I]^[J] do
          if PInteger(@Weight)^ <> 0 then
          begin
            Sub_004A2718(SV^, V^, FBoneMatrices^[BoneID], Weight);
            Sub_004A26B4(SN^, N^, FBoneMatrices^[BoneID], Weight);
          end
          else
            Break;
    end;
  end
  else
    for I := FVertices.Count - 1 downto 0 do
    begin
      SV := @FList80.List^[I];
      SV^ := NullVector;
      V := @VL^[I];
      for J := 0 to FBonesPerVertex - 1 do
        with FVerticesBonesWeights^[I]^[J] do
          if PInteger(@Weight)^ <> 0 then
            Sub_004A2718(SV^, V^, FBoneMatrices^[BoneID], Weight)
          else
            Break;
    end;
  VL := FList80.List;
  NL := FList84.List;
  if FArraysDeclared then
  begin
    if not rci.ignoreMaterials then
    begin
      EV := FList90.List;
      EN := FList94.List;
      ET := FList98.List;
      for I := FList90.Count - 1 downto 0 do
      begin
        EN^[I] := NL^[NIdx^[I]];
        EV^[I] := VL^[VIdx^[I]];
      end;
      glEnableClientState($8074);
      glVertexPointer(3, $1406, 0, EV);
      glEnableClientState($8075);
      glNormalPointer($1406, 0, EN);
      xglEnableClientState($8078);
      xglTexCoordPointer(2, $1406, 12, ET);
      if GL_EXT_compiled_vertex_array then
        glLockArraysEXT(0, FList90.Count);
      glDrawArrays(4, 0, FList90.Count);
      if GL_EXT_compiled_vertex_array then
        glUnlockArraysEXT;
      xglDisableClientState($8078);
      glDisableClientState($8075);
      glDisableClientState($8074);
    end
    else
    begin
      glEnableClientState($8074);
      glVertexPointer(3, $1406, 0, VL);
      if GL_EXT_compiled_vertex_array then
        glLockArraysEXT(0, FList80.Count);
      glDrawElements(4, FG.FVertexIndices.Count, $1405, VIdx);
      if GL_EXT_compiled_vertex_array then
        glUnlockArraysEXT;
      glDisableClientState($8074);
    end;
  end
  else
  begin
    glBegin(4);
    if not rci.ignoreMaterials then
      for I := 0 to FG.FVertexIndices.Count - 1 do
      begin
        glNormal3fv(@NL^[NIdx^[I]]);
        xglTexCoord2fv(@TL^[TIdx^[I]]);
        glVertex3fv(@VL^[VIdx^[I]]);
      end
    else
      for I := 0 to FG.FVertexIndices.Count - 1 do
        glVertex3fv(@VL^[VIdx^[I]]);
    glEnd;
  end;
  FLastFrame := -1;
  FFieldF0 := -1;
  Inc(G008F5C70);
  Inc(G008F5C7C, FSkeletonFrames.Count);
end;

{ 0x4FCAB0 }
procedure TSkinnedMeshObject.Sub_004FCAB0(var rci: TRenderContextInfo);
var
  SV, SN, STg, SBn: PAffineVector;
  J: Integer;
  FG: TFGVertexNormalTexIndexList;
  VL, NL, TgL, BnL: PAffineVectorArray;
  V, N, Tg, Bn: PAffineVector;
  TL: PAffineVectorArray;
  NIdx, TIdx, VIdx: PIntegerArray;
  EV, EN, ETg, EBn, ET: PAffineVectorArray;
  I: Integer;
begin
  FG := TFGVertexNormalTexIndexList(FFaceGroups.Sub_00509074(0));
  VIdx := FG.FVertexIndices.List;
  if FG.FNormalIndices.Count > 0 then
    NIdx := FG.FNormalIndices.List
  else
    NIdx := VIdx;
  if FG.FTexCoordIndices.Count > 0 then
    TIdx := FG.FTexCoordIndices.List
  else
    TIdx := VIdx;
  TL := FTexCoords.List;
  if (FList80.Count <> FVertices.Count) or (FArraysDeclared and (FList90.Count <> FG.FVertexIndices.Count)) then
  begin
    FList80.Sub_004A95B4(FVertices.Count);
    FList84.Sub_004A95B4(FNormals.Count);
    FList88.Sub_004A95B4(FVertices.Count);
    FList8C.Sub_004A95B4(FVertices.Count);
    if FArraysDeclared then
    begin
      FList90.Sub_004A95B4(FG.FVertexIndices.Count);
      FList94.Sub_004A95B4(FG.FVertexIndices.Count);
      FList98.Sub_004A95B4(FG.FVertexIndices.Count);
      FList9C.Sub_004A95B4(FG.FVertexIndices.Count);
      FListA0.Sub_004A95B4(FG.FVertexIndices.Count);
      ET := FList98.List;
      for I := FG.FVertexIndices.Count - 1 downto 0 do
        ET^[I] := TL^[TIdx^[I]];
    end;
  end;
  if FVertices.Count <> FList88.Count then
  begin
    FList88.Sub_004A95B4(FVertices.Count);
    FList8C.Sub_004A95B4(FVertices.Count);
    if FArraysDeclared then
    begin
      FList9C.Sub_004A95B4(FG.FVertexIndices.Count);
      FListA0.Sub_004A95B4(FG.FVertexIndices.Count);
    end;
  end;
  VL := FVertices.List;
  if not rci.ignoreMaterials then
  begin
    NL := FNormals.List;
    TgL := Sub_004F93D8.List;
    BnL := Sub_004F93F0.List;
    for I := FVertices.Count - 1 downto 0 do
    begin
      SV := @FList80.List^[I];
      SN := @FList84.List^[I];
      STg := @FList88.List^[I];
      SBn := @FList8C.List^[I];
      SV^ := NullVector;
      SN^ := NullVector;
      STg^ := NullVector;
      SBn^ := NullVector;
      V := @VL^[I];
      N := @NL^[I];
      Tg := @TgL^[I];
      Bn := @BnL^[I];
      for J := 0 to FBonesPerVertex - 1 do
        with FVerticesBonesWeights^[I]^[J] do
          if PInteger(@Weight)^ <> 0 then
          begin
            Sub_004A2718(SV^, V^, FBoneMatrices^[BoneID], Weight);
            Sub_004A26B4(SN^, N^, FBoneMatrices^[BoneID], Weight);
            Sub_004A26B4(STg^, Tg^, FBoneMatrices^[BoneID], Weight);
            Sub_004A26B4(SBn^, Bn^, FBoneMatrices^[BoneID], Weight);
          end
          else
            Break;
    end;
  end
  else
    for I := FVertices.Count - 1 downto 0 do
    begin
      SV := @FList80.List^[I];
      SV^ := NullVector;
      V := @VL^[I];
      for J := 0 to FBonesPerVertex - 1 do
        with FVerticesBonesWeights^[I]^[J] do
          if PInteger(@Weight)^ <> 0 then
            Sub_004A2718(SV^, V^, FBoneMatrices^[BoneID], Weight)
          else
            Break;
    end;
  VL := FList80.List;
  NL := FList84.List;
  TgL := FList88.List;
  BnL := FList8C.List;
  if FArraysDeclared then
  begin
    if not rci.ignoreMaterials then
    begin
      EV := FList90.List;
      EN := FList94.List;
      ET := FList98.List;
      ETg := FList9C.List;
      EBn := FListA0.List;
      for I := FList90.Count - 1 downto 0 do
      begin
        EN^[I] := NL^[NIdx^[I]];
        EV^[I] := VL^[VIdx^[I]];
        ETg^[I] := TgL^[VIdx^[I]];
        EBn^[I] := BnL^[VIdx^[I]];
      end;
      glEnableClientState($8074);
      glVertexPointer(3, $1406, 0, EV);
      glEnableClientState($8075);
      glNormalPointer($1406, 0, EN);
      xglEnableClientState($8078);
      xglTexCoordPointer(2, $1406, 12, ET);
      glClientActiveTextureARB($84C0 + FPrimaryUV);
      glTexCoordPointer(3, $1406, 12, ETg);
      glEnableClientState($8078);
      glClientActiveTextureARB($84C0 + FSecondaryUV);
      glTexCoordPointer(3, $1406, 12, EBn);
      glEnableClientState($8078);
      glClientActiveTextureARB($84C0);
      if GL_EXT_compiled_vertex_array then
        glLockArraysEXT(0, FList90.Count);
      glDrawArrays(4, 0, FList90.Count);
      if GL_EXT_compiled_vertex_array then
        glUnlockArraysEXT;
      glClientActiveTextureARB($84C0 + FSecondaryUV);
      glDisableClientState($8078);
      glClientActiveTextureARB($84C0 + FPrimaryUV);
      glDisableClientState($8078);
      glClientActiveTextureARB($84C0);
      xglDisableClientState($8078);
      glDisableClientState($8075);
      glDisableClientState($8074);
    end
    else
    begin
      glEnableClientState($8074);
      glVertexPointer(3, $1406, 0, VL);
      if GL_EXT_compiled_vertex_array then
        glLockArraysEXT(0, FList80.Count);
      glDrawElements(4, FG.FVertexIndices.Count, $1405, VIdx);
      if GL_EXT_compiled_vertex_array then
        glUnlockArraysEXT;
      glDisableClientState($8074);
    end;
  end
  else
  begin
    glBegin(4);
    if not rci.ignoreMaterials then
      for I := 0 to FG.FVertexIndices.Count - 1 do
      begin
        glNormal3fv(@NL^[NIdx^[I]]);
        xglTexCoord2fv(@TL^[TIdx^[I]]);
        glVertex3fv(@VL^[VIdx^[I]]);
        glMultiTexCoord3fvARB($84C0 + FPrimaryUV, @TgL^[VIdx^[I]]);
        glMultiTexCoord3fvARB($84C0 + FSecondaryUV, @BnL^[VIdx^[I]]);
      end
    else
      for I := 0 to FG.FVertexIndices.Count - 1 do
        glVertex3fv(@VL^[VIdx^[I]]);
    glEnd;
  end;
  FLastFrame := -1;
  FFieldF0 := -1;
  Inc(G008F5C70);
  Inc(G008F5C7C, FSkeletonFrames.Count);
end;

{ 0x4FD314 }
procedure TSkinnedMeshObject.Sub_004FD314(var rci: TRenderContextInfo);
var
  FG: TFGVertexNormalTexIndexList;
  VL, NL, TL: PAffineVectorArray;
  NI, TI, VI: PIntegerArray;
  A1, A2, A3: PAffineVectorArray;
  Cnt: Single;
  NB: Integer;
  W, B: TVector;
  I, J: Integer;
begin
  if rci.GLStates.Sub_0088F1A0 = nil then
    Exit;
  if not TOSWShader(rci.GLStates.Sub_0088F1A0).FEnabled then
    Exit;
  if rci.GLStates.F10C >= 0 then
    FFieldD4 := rci.GLStates.F10C
  else if FFieldD4 < 0 then
    FFieldD4 := TOSWShader(rci.GLStates.Sub_0088F1A0).Sub_VMT64(FUniformName);
  if FFieldD4 = -1 then
    Exit;
  glUniformMatrix4fvARB(FFieldD4, FSkeletonFrames.Count, False, PGLfloat(FBoneMatrices));
  if FFieldBC then
  begin
    if not rci.ignoreMaterials then
    begin
      if (FHandles[0] = nil) or (TOSWContextHandle(FHandles[0]).Handle = 0) then
      begin
        if FHandles[0] = nil then
          FHandles[0] := PortNewSkinListHandle;
        TOSWContextHandle(FHandles[0]).Sub_004C06C0;
        glNewList(TOSWContextHandle(FHandles[0]).Handle, $1300);
      end
      else
      begin
        glCallList(TOSWContextHandle(FHandles[0]).Handle);
        FLastFrame := -1;
        FFieldF0 := -1;
        FFieldF4 := rci.ignoreMaterials;
        Inc(G008F5C84);
        Inc(G008F5C88, FSkeletonFrames.Count);
        Exit;
      end;
    end
    else
    begin
      if (FHandles[2] = nil) or (TOSWContextHandle(FHandles[2]).Handle = 0) then
      begin
        if FHandles[2] = nil then
          FHandles[2] := PortNewSkinListHandle;
        TOSWContextHandle(FHandles[2]).Sub_004C06C0;
        glNewList(TOSWContextHandle(FHandles[2]).Handle, $1300);
      end
      else
      begin
        glCallList(TOSWContextHandle(FHandles[2]).Handle);
        FLastFrame := -1;
        FFieldF0 := -1;
        FFieldF4 := rci.ignoreMaterials;
        Inc(G008F5C84);
        Inc(G008F5C88, FSkeletonFrames.Count);
        Exit;
      end;
    end;
  end;
  NB := FBonesPerVertex;
  if NB > 4 then
    NB := 4;
  FG := TFGVertexNormalTexIndexList(FFaceGroups.Sub_00509074(0));
  VI := FG.FVertexIndices.List;
  if FG.FNormalIndices.Count > 0 then
    NI := FG.FNormalIndices.List
  else
    NI := VI;
  if FG.FTexCoordIndices.Count > 0 then
    TI := FG.FTexCoordIndices.List
  else
    TI := VI;
  if ((FList90.Count <> FG.FVertexIndices.Count) or FFieldBC) and FArraysDeclared then
  begin
    FLastFrame := -1;
    if FFieldBC then
    begin
      FList90.Sub_004A95B4(FG.FVertexIndices.Count + 3);
      FList94.Sub_004A95B4(FG.FVertexIndices.Count + 3);
      FList98.Sub_004A95B4(FG.FVertexIndices.Count + 3);
      FList90.Sub_004A9E64(FList90.Count - 3, NullVector);
      FList90.Sub_004A9E64(FList90.Count - 2, NullVector);
      FList90.Sub_004A9E64(FList90.Count - 1, NullVector);
      FList94.Sub_004A9E64(FList90.Count - 3, XVector);
      FList94.Sub_004A9E64(FList90.Count - 2, XVector);
      FList94.Sub_004A9E64(FList90.Count - 1, XVector);
      FList98.Sub_004A9E64(FList90.Count - 3, NullVector);
      FList98.Sub_004A9E64(FList90.Count - 2, NullVector);
      FList98.Sub_004A9E64(FList90.Count - 1, NullVector);
    end
    else
    begin
      FList90.Sub_004A95B4(FG.FVertexIndices.Count);
      FList94.Sub_004A95B4(FG.FVertexIndices.Count);
      FList98.Sub_004A95B4(FG.FVertexIndices.Count);
    end;
    VL := FVertices.List;
    NL := FNormals.List;
    TL := FTexCoords.List;
    A1 := FList90.List;
    A2 := FList94.List;
    A3 := FList98.List;
    for I := FG.FVertexIndices.Count - 1 downto 0 do
    begin
      A3^[I] := TL^[TI^[I]];
      A2^[I] := NL^[NI^[I]];
      A1^[I] := VL^[VI^[I]];
    end;
  end;
  if (FMemDC = nil) and FArraysDeclared then
  begin
    if FMemDC = nil then
      FMemDC := AllocMem(FList90.Count shl 4);
    if FMemE4 = nil then
      FMemE4 := AllocMem(FList90.Count shl 4);
    if FFieldBC then
    begin
      PVectorArray(FMemDC)^[FList90.Count - 3] := NullHmgVector;
      PVectorArray(FMemE4)^[FList90.Count - 3] := NullHmgVector;
      PVectorArray(FMemDC)^[FList90.Count - 2] := NullHmgVector;
      PVectorArray(FMemE4)^[FList90.Count - 2] := NullHmgVector;
      PVectorArray(FMemDC)^[FList90.Count - 1] := NullHmgVector;
      PVectorArray(FMemE4)^[FList90.Count - 1] := NullHmgVector;
    end;
    for I := FG.FVertexIndices.Count - 1 downto 0 do
    begin
      Cnt := 0;
      W := NullHmgVector;
      B := NullHmgVector;
      for J := 0 to NB - 1 do
        with FVerticesBonesWeights^[VI^[I]]^[J] do
        begin
          if Weight = 0 then
            Break;
          W[J] := Weight;
          B[J] := BoneID;
          Cnt := Cnt + 1;
        end;
      PVectorArray(FMemDC)^[I] := W;
      PVectorArray(FMemE4)^[I] := B;
    end;
    if FMemE0 = nil then
      FMemE0 := AllocMem(FVertices.Count shl 4);
    if FMemE8 = nil then
      FMemE8 := AllocMem(FVertices.Count shl 4);
    for I := FVertices.Count - 1 downto 0 do
    begin
      Cnt := 0;
      W := NullHmgVector;
      B := NullHmgVector;
      for J := 0 to NB - 1 do
        with FVerticesBonesWeights^[I]^[J] do
        begin
          if Weight = 0 then
            Break;
          W[J] := Weight;
          B[J] := BoneID;
          Cnt := Cnt + 1;
        end;
      PVectorArray(FMemE0)^[I] := W;
      PVectorArray(FMemE8)^[I] := B;
    end;
  end;
  VL := FVertices.List;
  NL := FNormals.List;
  TL := FTexCoords.List;
  A1 := FList90.List;
  A2 := FList94.List;
  A3 := FList98.List;
  if FArraysDeclared then
  begin
    if not rci.ignoreMaterials then
    begin
      glEnableClientState($8074);
      glVertexPointer(3, $1406, 0, A1);
      glEnableClientState($8075);
      glNormalPointer($1406, 0, A2);
      glClientActiveTextureARB($84C0);
      glEnableClientState($8078);
      glTexCoordPointer(2, $1406, 12, A3);
      glClientActiveTextureARB(FSkinVertexCount + $84C0);
      glEnableClientState($8078);
      glTexCoordPointer(4, $1406, 0, FMemDC);
      glClientActiveTextureARB(FSkinBoneCount + $84C0);
      glEnableClientState($8078);
      glTexCoordPointer(4, $1406, 0, FMemE4);
      glClientActiveTextureARB($84C0);
      if GL_EXT_compiled_vertex_array then
        glLockArraysEXT(0, FList90.Count);
      glDrawArrays(4, 0, FList90.Count);
      if GL_EXT_compiled_vertex_array then
        glUnlockArraysEXT;
      glClientActiveTextureARB(FSkinBoneCount + $84C0);
      glDisableClientState($8078);
      glClientActiveTextureARB(FSkinVertexCount + $84C0);
      glDisableClientState($8078);
      glClientActiveTextureARB($84C0);
      glDisableClientState($8078);
      glDisableClientState($8075);
      glDisableClientState($8074);
    end
    else
    begin
      glEnableClientState($8074);
      glVertexPointer(3, $1406, 0, VL);
      glClientActiveTextureARB(FSkinVertexCount + $84C0);
      glEnableClientState($8078);
      glTexCoordPointer(4, $1406, 0, FMemE0);
      glClientActiveTextureARB(FSkinBoneCount + $84C0);
      glEnableClientState($8078);
      glTexCoordPointer(4, $1406, 0, FMemE8);
      glClientActiveTextureARB($84C0);
      if GL_EXT_compiled_vertex_array then
        glLockArraysEXT(0, FList80.Count);
      glDrawElements(4, FG.FVertexIndices.Count, $1405, VI);
      if GL_EXT_compiled_vertex_array then
        glUnlockArraysEXT;
      glClientActiveTextureARB(FSkinBoneCount + $84C0);
      glDisableClientState($8078);
      glClientActiveTextureARB(FSkinVertexCount + $84C0);
      glDisableClientState($8078);
      glClientActiveTextureARB($84C0);
      glDisableClientState($8074);
    end;
  end
  else
  begin
    glBegin(4);
    if not rci.ignoreMaterials then
      for I := 0 to FG.FVertexIndices.Count - 1 do
      begin
        glNormal3fv(@NL^[NI^[I]]);
        xglTexCoord2fv(@TL^[TI^[I]]);
        glVertex3fv(@VL^[VI^[I]]);
        Cnt := 0;
        W := NullHmgVector;
        B := NullHmgVector;
        for J := 0 to NB - 1 do
          with FVerticesBonesWeights^[VI^[I]]^[J] do
          begin
            if Weight = 0 then
              Break;
            W[J] := Weight;
            B[J] := BoneID;
            Cnt := Cnt + 1;
          end;
        glMultiTexCoord4fvARB(FSkinVertexCount + $84C0, @W);
        glMultiTexCoord4fvARB(FSkinBoneCount + $84C0, @B);
      end
    else
      for I := 0 to FG.FVertexIndices.Count - 1 do
      begin
        glVertex3fv(@VL^[VI^[I]]);
        Cnt := 0;
        W := NullHmgVector;
        B := NullHmgVector;
        for J := 0 to NB - 1 do
          with FVerticesBonesWeights^[VI^[I]]^[J] do
          begin
            if Weight = 0 then
              Break;
            W[J] := Weight;
            B[J] := BoneID;
            Cnt := Cnt + 1;
          end;
        glMultiTexCoord4fvARB(FSkinVertexCount + $84C0, @W);
        glMultiTexCoord4fvARB(FSkinBoneCount + $84C0, @B);
      end;
    glEnd;
  end;
  if FFieldBC then
    glEndList;
  FLastFrame := -1;
  FFieldF0 := -1;
  FFieldF4 := rci.ignoreMaterials;
  Inc(G008F5C84);
  Inc(G008F5C88, FSkeletonFrames.Count);
end;

{ 0x4FE168 }
procedure TSkinnedMeshObject.Sub_004FE168(var rci: TRenderContextInfo);
var
  FG: TFGVertexNormalTexIndexList;
  VL, NL, WL, XL, TL: PAffineVectorArray;
  NIdx, TIdx, VIdx: PIntegerArray;
  EV, EN, EW, EX, ET: PAffineVectorArray;
  Cnt: Single;
  BPV: Integer;
  I, J: Integer;
  W, Ids: TVector;
begin
  if (rci.GLStates.Sub_0088F1A0 <> nil) and TOSWShader(rci.GLStates.Sub_0088F1A0).FEnabled then
  begin
    if rci.GLStates.F10C >= 0 then
      FFieldD4 := rci.GLStates.F10C
    else if FFieldD4 < 0 then
      FFieldD4 := TOSWShader(rci.GLStates.Sub_0088F1A0).Sub_VMT64(FUniformName);
    if FFieldD4 = -1 then Exit;
    glUniformMatrix4fvARB(FFieldD4, FSkeletonFrames.Count, False, PGLfloat(FBoneMatrices));
    if FFieldBC then
      if not rci.ignoreMaterials then
      begin
        if (FHandles[1] = nil) or (TOSWContextHandle(FHandles[1]).Handle = 0) then
        begin
          if FHandles[1] = nil then
            FHandles[1] := PortNewSkinListHandle;
          TOSWContextHandle(FHandles[1]).Sub_004C06C0;
          glNewList(TOSWContextHandle(FHandles[1]).Handle, $1300);
        end
        else
        begin
          glCallList(TOSWContextHandle(FHandles[1]).Handle);
          FLastFrame := -1;
          FFieldF0 := -1;
          FFieldF4 := rci.ignoreMaterials;
          Inc(G008F5C84);
          Inc(G008F5C88, FSkeletonFrames.Count);
          Exit;
        end;
      end
      else
      begin
        if (FHandles[2] = nil) or (TOSWContextHandle(FHandles[2]).Handle = 0) then
        begin
          if FHandles[2] = nil then
            FHandles[2] := PortNewSkinListHandle;
          TOSWContextHandle(FHandles[2]).Sub_004C06C0;
          glNewList(TOSWContextHandle(FHandles[2]).Handle, $1300);
        end
        else
        begin
          glCallList(TOSWContextHandle(FHandles[2]).Handle);
          FLastFrame := -1;
          FFieldF0 := -1;
          FFieldF4 := rci.ignoreMaterials;
          Inc(G008F5C84);
          Inc(G008F5C88, FSkeletonFrames.Count);
          Exit;
        end;
      end;
    BPV := FBonesPerVertex;
    if BPV > 4 then
      BPV := 4;
    FG := TFGVertexNormalTexIndexList(FFaceGroups.Sub_00509074(0));
    VIdx := FG.FVertexIndices.List;
    if FG.FNormalIndices.Count > 0 then
      NIdx := FG.FNormalIndices.List
    else
      NIdx := VIdx;
    if FG.FTexCoordIndices.Count > 0 then
      TIdx := FG.FTexCoordIndices.List
    else
      TIdx := VIdx;
    if ((FList90.Count <> FG.FVertexIndices.Count) or FFieldBC) and FArraysDeclared then
    begin
      FLastFrame := -1;
      if FFieldBC then
      begin
        FList90.Sub_004A95B4(FG.FVertexIndices.Count + 3);
        FList94.Sub_004A95B4(FG.FVertexIndices.Count + 3);
        FList98.Sub_004A95B4(FG.FVertexIndices.Count + 3);
        FList90.Sub_004A9E64(FList90.Count - 3, NullVector);
        FList90.Sub_004A9E64(FList90.Count - 2, NullVector);
        FList90.Sub_004A9E64(FList90.Count - 1, NullVector);
        FList94.Sub_004A9E64(FList90.Count - 3, XVector);
        FList94.Sub_004A9E64(FList90.Count - 2, XVector);
        FList94.Sub_004A9E64(FList90.Count - 1, XVector);
        FList98.Sub_004A9E64(FList90.Count - 3, NullVector);
        FList98.Sub_004A9E64(FList90.Count - 2, NullVector);
        FList98.Sub_004A9E64(FList90.Count - 1, NullVector);
      end
      else
      begin
        FList90.Sub_004A95B4(FG.FVertexIndices.Count);
        FList94.Sub_004A95B4(FG.FVertexIndices.Count);
        FList98.Sub_004A95B4(FG.FVertexIndices.Count);
      end;
      EV := FList90.List;
      EN := FList94.List;
      ET := FList98.List;
      VL := FVertices.List;
      NL := FNormals.List;
      TL := FTexCoords.List;
      for I := FG.FVertexIndices.Count - 1 downto 0 do
      begin
        ET^[I] := TL^[TIdx^[I]];
        EN^[I] := NL^[NIdx^[I]];
        EV^[I] := VL^[VIdx^[I]];
      end;
    end;
    if ((FList9C.Count <> FG.FVertexIndices.Count) or FFieldBC) and FArraysDeclared then
    begin
      FLastFrame := -1;
      if FFieldBC then
      begin
        FList9C.Sub_004A95B4(FG.FVertexIndices.Count + 3);
        FListA0.Sub_004A95B4(FG.FVertexIndices.Count + 3);
        FList9C.Sub_004A9E64(FList9C.Count - 3, XVector);
        FList9C.Sub_004A9E64(FList9C.Count - 2, XVector);
        FList9C.Sub_004A9E64(FList9C.Count - 1, XVector);
        FListA0.Sub_004A9E64(FList9C.Count - 3, XVector);
        FListA0.Sub_004A9E64(FList9C.Count - 2, XVector);
        FListA0.Sub_004A9E64(FList9C.Count - 1, XVector);
      end
      else
      begin
        FList9C.Sub_004A95B4(FG.FVertexIndices.Count);
        FListA0.Sub_004A95B4(FG.FVertexIndices.Count);
      end;
      EW := FList9C.List;
      EX := FListA0.List;
      WL := Sub_004F93D8.List;
      XL := Sub_004F93F0.List;
      for I := FG.FVertexIndices.Count - 1 downto 0 do
      begin
        EW^[I] := WL^[VIdx^[I]];
        EX^[I] := XL^[VIdx^[I]];
      end;
    end;
    if (FMemDC = nil) and FArraysDeclared then
    begin
      if FMemDC = nil then
        FMemDC := AllocMem(FList90.Count * SizeOf(TVector));
      if FMemE4 = nil then
        FMemE4 := AllocMem(FList90.Count * SizeOf(TVector));
      if FFieldBC then
      begin
        PVectorArray(FMemDC)^[FList90.Count - 3] := NullHmgVector;
        PVectorArray(FMemE4)^[FList90.Count - 3] := NullHmgVector;
        PVectorArray(FMemDC)^[FList90.Count - 2] := NullHmgVector;
        PVectorArray(FMemE4)^[FList90.Count - 2] := NullHmgVector;
        PVectorArray(FMemDC)^[FList90.Count - 1] := NullHmgVector;
        PVectorArray(FMemE4)^[FList90.Count - 1] := NullHmgVector;
      end;
      for I := FG.FVertexIndices.Count - 1 downto 0 do
      begin
        Cnt := 0;
        W := NullHmgVector;
        Ids := NullHmgVector;
        for J := 0 to BPV - 1 do
          with FVerticesBonesWeights^[VIdx^[I]]^[J] do
          begin
            if Weight = 0 then Break;
            W[J] := Weight;
            Ids[J] := BoneID;
            Cnt := Cnt + 1;
          end;
        PVectorArray(FMemDC)^[I] := W;
        PVectorArray(FMemE4)^[I] := Ids;
      end;
      if FMemE0 = nil then
        FMemE0 := AllocMem(FVertices.Count * SizeOf(TVector));
      if FMemE8 = nil then
        FMemE8 := AllocMem(FVertices.Count * SizeOf(TVector));
      for I := FVertices.Count - 1 downto 0 do
      begin
        Cnt := 0;
        W := NullHmgVector;
        Ids := NullHmgVector;
        for J := 0 to BPV - 1 do
          with FVerticesBonesWeights^[I]^[J] do
          begin
            if Weight = 0 then Break;
            W[J] := Weight;
            Ids[J] := BoneID;
            Cnt := Cnt + 1;
          end;
        PVectorArray(FMemE0)^[I] := W;
        PVectorArray(FMemE8)^[I] := Ids;
      end;
    end;
    VL := FVertices.List;
    NL := FNormals.List;
    WL := Sub_004F93D8.List;
    XL := Sub_004F93F0.List;
    TL := FTexCoords.List;
    EV := FList90.List;
    EN := FList94.List;
    EW := FList9C.List;
    EX := FListA0.List;
    ET := FList98.List;
    if FArraysDeclared then
    begin
      if not rci.ignoreMaterials then
      begin
        glEnableClientState($8074);
        glVertexPointer(3, $1406, 0, EV);
        glEnableClientState($8075);
        glNormalPointer($1406, 0, EN);
        glClientActiveTextureARB($84C0);
        glEnableClientState($8078);
        glTexCoordPointer(2, $1406, 12, ET);
        glClientActiveTextureARB(FSkinVertexCount + $84C0);
        glEnableClientState($8078);
        glTexCoordPointer(4, $1406, 0, FMemDC);
        glClientActiveTextureARB(FSkinBoneCount + $84C0);
        glEnableClientState($8078);
        glTexCoordPointer(4, $1406, 0, FMemE4);
        glClientActiveTextureARB(FPrimaryUV + $84C0);
        glTexCoordPointer(3, $1406, 12, EW);
        glEnableClientState($8078);
        glClientActiveTextureARB(FSecondaryUV + $84C0);
        glTexCoordPointer(3, $1406, 12, EX);
        glEnableClientState($8078);
        glClientActiveTextureARB($84C0);
        if GL_EXT_compiled_vertex_array then
          glLockArraysEXT(0, FList90.Count);
        glDrawArrays(4, 0, FList90.Count);
        if GL_EXT_compiled_vertex_array then
          glUnlockArraysEXT;
        glClientActiveTextureARB(FSecondaryUV + $84C0);
        glDisableClientState($8078);
        glClientActiveTextureARB(FPrimaryUV + $84C0);
        glDisableClientState($8078);
        glClientActiveTextureARB($84C0);
        glClientActiveTextureARB(FSkinBoneCount + $84C0);
        glDisableClientState($8078);
        glClientActiveTextureARB(FSkinVertexCount + $84C0);
        glDisableClientState($8078);
        glClientActiveTextureARB($84C0);
        glDisableClientState($8078);
        glDisableClientState($8075);
        glDisableClientState($8074);
      end
      else
      begin
        glEnableClientState($8074);
        glVertexPointer(3, $1406, 0, VL);
        glClientActiveTextureARB(FSkinVertexCount + $84C0);
        glEnableClientState($8078);
        glTexCoordPointer(4, $1406, 0, FMemE0);
        glClientActiveTextureARB(FSkinBoneCount + $84C0);
        glEnableClientState($8078);
        glTexCoordPointer(4, $1406, 0, FMemE8);
        glClientActiveTextureARB($84C0);
        if GL_EXT_compiled_vertex_array then
          glLockArraysEXT(0, FList80.Count);
        glDrawElements(4, FG.FVertexIndices.Count, $1405, VIdx);
        if GL_EXT_compiled_vertex_array then
          glUnlockArraysEXT;
        glClientActiveTextureARB(FSkinBoneCount + $84C0);
        glDisableClientState($8078);
        glClientActiveTextureARB(FSkinVertexCount + $84C0);
        glDisableClientState($8078);
        glClientActiveTextureARB($84C0);
        glDisableClientState($8074);
      end;
    end
    else
    begin
      glBegin(4);
      if not rci.ignoreMaterials then
        for I := 0 to FG.FVertexIndices.Count - 1 do
        begin
          glNormal3fv(@NL^[NIdx^[I]]);
          xglTexCoord2fv(@TL^[TIdx^[I]]);
          glVertex3fv(@VL^[VIdx^[I]]);
          glMultiTexCoord3fvARB(FPrimaryUV + $84C0, @WL^[VIdx^[I]]);
          glMultiTexCoord3fvARB(FSecondaryUV + $84C0, @XL^[VIdx^[I]]);
          Cnt := 0;
          W := NullHmgVector;
          Ids := NullHmgVector;
          for J := 0 to BPV - 1 do
            with FVerticesBonesWeights^[VIdx^[I]]^[J] do
            begin
              if Weight = 0 then Break;
              W[J] := Weight;
              Ids[J] := BoneID;
              Cnt := Cnt + 1;
            end;
          glMultiTexCoord4fvARB(FSkinVertexCount + $84C0, @W);
          glMultiTexCoord4fvARB(FSkinBoneCount + $84C0, @Ids);
        end
      else
        for I := 0 to FG.FVertexIndices.Count - 1 do
        begin
          glVertex3fv(@VL^[VIdx^[I]]);
          Cnt := 0;
          W := NullHmgVector;
          Ids := NullHmgVector;
          for J := 0 to BPV - 1 do
            with FVerticesBonesWeights^[VIdx^[I]]^[J] do
            begin
              if Weight = 0 then Break;
              W[J] := Weight;
              Ids[J] := BoneID;
              Cnt := Cnt + 1;
            end;
          glMultiTexCoord4fvARB(FSkinVertexCount + $84C0, @W);
          glMultiTexCoord4fvARB(FSkinBoneCount + $84C0, @Ids);
        end;
      glEnd;
    end;
    if FFieldBC then
      glEndList;
    FLastFrame := -1;
    FFieldF0 := -1;
    FFieldF4 := rci.ignoreMaterials;
    Inc(G008F5C84);
    Inc(G008F5C88, FSkeletonFrames.Count);
  end;
end;

{ 0x4FF2F0: software skinning with FBoneMatrices into FList80/FList84 (vertices/normals), then the face group 0
  corners transformed by M appended to the caller's pools at Count }
procedure TSkinnedMeshObject.Sub_004FF2F0(M: PMatrix; AVertices, ANormals, ATexCoords: PAffineVectorArray;
  var ACount: Integer; var rci: TRenderContextInfo);
var
  NM: TMatrix;
  FG: TFGVertexNormalTexIndexList;
  I, J: Integer;
  SV, SN, V, N: PAffineVector;
  VL, NL, TL: PAffineVectorArray;
  VIdx, NIdx, TIdx: PIntegerArray;
begin
  NM := M^;
  NM[3] := NullHmgPoint;
  FG := TFGVertexNormalTexIndexList(FFaceGroups.Sub_00509074(0));
  if FVertices.Count <> FList80.Count then
  begin
    FList80.Sub_004A95B4(FVertices.Count);
    FList84.Sub_004A95B4(FNormals.Count);
    FFieldF0 := -1;
  end;
  if rci.ignoreMaterials <> FFieldF4 then
    FLastFrame := -1;
  if not rci.ignoreMaterials then
  begin
    for I := FVertices.Count - 1 downto 0 do
    begin
      SV := @FList80.List^[I];
      SN := @FList84.List^[I];
      SV^ := NullVector;
      SN^ := NullVector;
      V := @FVertices.List^[I];
      N := @FNormals.List^[I];
      for J := 0 to FBonesPerVertex - 1 do
        with FVerticesBonesWeights^[I]^[J] do
        begin
          if PInteger(@Weight)^ = 0 then
            Break;
          Sub_004A2718(SV^, V^, FBoneMatrices^[BoneID], Weight);
          Sub_004A26B4(SN^, N^, FBoneMatrices^[BoneID], Weight);
        end;
    end;
  end
  else
    for I := FVertices.Count - 1 downto 0 do
    begin
      SV := @FList80.List^[I];
      SV^ := NullVector;
      V := @FVertices.List^[I];
      for J := 0 to FBonesPerVertex - 1 do
        with FVerticesBonesWeights^[I]^[J] do
        begin
          if PInteger(@Weight)^ = 0 then
            Break;
          Sub_004A2718(SV^, V^, FBoneMatrices^[BoneID], Weight);
        end;
    end;
  VL := FList80.List;
  NL := FList84.List;
  TL := FTexCoords.List;
  VIdx := FG.FVertexIndices.List;
  if FG.FNormalIndices.Count > 0 then
    NIdx := FG.FNormalIndices.List
  else
    NIdx := VIdx;
  if FG.FTexCoordIndices.Count > 0 then
    TIdx := FG.FTexCoordIndices.List
  else
    TIdx := VIdx;
  if not rci.ignoreMaterials then
    for I := 0 to FG.FVertexIndices.Count - 1 do
    begin
      Sub_004A4A04(ANormals^[ACount], NL^[NIdx^[I]], NM);
      Sub_004A4964(AVertices^[ACount], VL^[VIdx^[I]], M^);
      ATexCoords^[ACount] := TL^[TIdx^[I]];
      Inc(ACount);
    end
  else
    for I := 0 to FG.FVertexIndices.Count - 1 do
    begin
      Sub_004A4964(AVertices^[ACount], VL^[VIdx^[I]], M^);
      Inc(ACount);
    end;
  FLastFrame := -1;
  FFieldF0 := -1;
  FFieldF4 := rci.ignoreMaterials;
  Inc(G008F5C70);
  Inc(G008F5C7C, FSkeletonFrames.Count);
end;

{ 0x4FF680 }
procedure TSkinnedMeshObject.Sub_004FF680(Frame: Integer; var rci: TRenderContextInfo);
var
  SV, SN: PAffineVector;
  J: Integer;
  FG: TFGVertexNormalTexIndexList;
  BM: PMatrixArray;
  VL, NL: PAffineVectorArray;
  V, N: PAffineVector;
  TL: PAffineVectorArray;
  NIdx, TIdx, VIdx: PIntegerArray;
  EV, EN, ET: PAffineVectorArray;
  I: Integer;
begin
  FG := TFGVertexNormalTexIndexList(FFaceGroups.Sub_00509074(0));
  VIdx := FG.FVertexIndices.List;
  if FG.FNormalIndices.Count > 0 then
    NIdx := FG.FNormalIndices.List
  else
    NIdx := VIdx;
  if FG.FTexCoordIndices.Count > 0 then
    TIdx := FG.FTexCoordIndices.List
  else
    TIdx := VIdx;
  TL := FTexCoords.List;
  if (FList80.Count <> FVertices.Count) or (FArraysDeclared and (FList90.Count <> FG.FVertexIndices.Count)) then
  begin
    FList80.Sub_004A95B4(FVertices.Count);
    FList84.Sub_004A95B4(FNormals.Count);
    FLastFrame := -1;
    if FArraysDeclared then
    begin
      FList90.Sub_004A95B4(FG.FVertexIndices.Count);
      FList94.Sub_004A95B4(FG.FVertexIndices.Count);
      FList98.Sub_004A95B4(FG.FVertexIndices.Count);
      ET := FList98.List;
      for I := FG.FVertexIndices.Count - 1 downto 0 do
        ET^[I] := TL^[TIdx^[I]];
    end;
  end;
  if rci.ignoreMaterials <> FFieldF4 then
    FLastFrame := -1;
  if FLastFrame <> Frame then
  begin
    VL := FVertices.List;
    if not rci.ignoreMaterials then
    begin
      NL := FNormals.List;
      for I := FVertices.Count - 1 downto 0 do
      begin
        SV := @FList80.List^[I];
        SN := @FList84.List^[I];
        SV^ := NullVector;
        SN^ := NullVector;
        V := @VL^[I];
        N := @NL^[I];
        for J := 0 to FBonesPerVertex - 1 do
          with FVerticesBonesWeights^[I]^[J] do
            if PInteger(@Weight)^ <> 0 then
            begin
              BM := FSkeletonFrames.Sub_004F8404(BoneID).Sub_004F7CC8;
              Sub_004A2718(SV^, V^, BM^[Frame], Weight);
              Sub_004A26B4(SN^, N^, BM^[Frame], Weight);
            end
            else
              Break;
      end;
    end
    else
      for I := FVertices.Count - 1 downto 0 do
      begin
        SV := @FList80.List^[I];
        SV^ := NullVector;
        V := @VL^[I];
        for J := 0 to FBonesPerVertex - 1 do
          with FVerticesBonesWeights^[I]^[J] do
            if PInteger(@Weight)^ <> 0 then
            begin
              BM := FSkeletonFrames.Sub_004F8404(BoneID).Sub_004F7CC8;
              Sub_004A2718(SV^, V^, BM^[Frame], Weight);
            end
            else
              Break;
      end;
  end;
  VL := FList80.List;
  NL := FList84.List;
  if FArraysDeclared then
  begin
    if not rci.ignoreMaterials then
    begin
      EV := FList90.List;
      EN := FList94.List;
      ET := FList98.List;
      if FLastFrame <> Frame then
        for I := FList90.Count - 1 downto 0 do
        begin
          EN^[I] := NL^[NIdx^[I]];
          EV^[I] := VL^[VIdx^[I]];
        end;
      glEnableClientState($8074);
      glVertexPointer(3, $1406, 0, EV);
      glEnableClientState($8075);
      glNormalPointer($1406, 0, EN);
      xglEnableClientState($8078);
      xglTexCoordPointer(2, $1406, 12, ET);
      if GL_EXT_compiled_vertex_array then
        glLockArraysEXT(0, FList90.Count);
      glDrawArrays(4, 0, FList90.Count);
      if GL_EXT_compiled_vertex_array then
        glUnlockArraysEXT;
      xglDisableClientState($8078);
      glDisableClientState($8075);
      glDisableClientState($8074);
    end
    else
    begin
      glEnableClientState($8074);
      glVertexPointer(3, $1406, 0, VL);
      if GL_EXT_compiled_vertex_array then
        glLockArraysEXT(0, FList80.Count);
      glDrawElements(4, FG.FVertexIndices.Count, $1405, VIdx);
      if GL_EXT_compiled_vertex_array then
        glUnlockArraysEXT;
      glDisableClientState($8074);
    end;
  end
  else
  begin
    glBegin(4);
    if not rci.ignoreMaterials then
      for I := 0 to FG.FVertexIndices.Count - 1 do
      begin
        glNormal3fv(@NL^[NIdx^[I]]);
        xglTexCoord2fv(@TL^[TIdx^[I]]);
        glVertex3fv(@VL^[VIdx^[I]]);
      end
    else
      for I := 0 to FG.FVertexIndices.Count - 1 do
        glVertex3fv(@VL^[VIdx^[I]]);
    glEnd;
  end;
  FLastFrame := Frame;
  FFieldF0 := -1;
  FFieldF4 := rci.ignoreMaterials;
  Inc(G008F5C6C);
  Inc(G008F5C7C, FSkeletonFrames.Count);
end;

{ 0x4FFC78 }
procedure TSkinnedMeshObject.Sub_004FFC78(Frame: Integer; var rci: TRenderContextInfo);
var
  SV, SN, STg, SBn: PAffineVector;
  J: Integer;
  FG: TFGVertexNormalTexIndexList;
  BM: PMatrixArray;
  VL, NL, TgL, BnL: PAffineVectorArray;
  V, N, Tg, Bn: PAffineVector;
  TL: PAffineVectorArray;
  NIdx, TIdx, VIdx: PIntegerArray;
  EV, EN, ETg, EBn, ET: PAffineVectorArray;
  I: Integer;
begin
  FG := TFGVertexNormalTexIndexList(FFaceGroups.Sub_00509074(0));
  VIdx := FG.FVertexIndices.List;
  if FG.FNormalIndices.Count > 0 then
    NIdx := FG.FNormalIndices.List
  else
    NIdx := VIdx;
  if FG.FTexCoordIndices.Count > 0 then
    TIdx := FG.FTexCoordIndices.List
  else
    TIdx := VIdx;
  TL := FTexCoords.List;
  if (FList80.Count <> FVertices.Count) or (FArraysDeclared and (FList90.Count <> FG.FVertexIndices.Count)) then
  begin
    FList80.Sub_004A95B4(FVertices.Count);
    FList84.Sub_004A95B4(FNormals.Count);
    FList88.Sub_004A95B4(FVertices.Count);
    FList8C.Sub_004A95B4(FVertices.Count);
    FLastFrame := -1;
    if FArraysDeclared then
    begin
      FList90.Sub_004A95B4(FG.FVertexIndices.Count);
      FList94.Sub_004A95B4(FG.FVertexIndices.Count);
      FList98.Sub_004A95B4(FG.FVertexIndices.Count);
      FList9C.Sub_004A95B4(FG.FVertexIndices.Count);
      FListA0.Sub_004A95B4(FG.FVertexIndices.Count);
      ET := FList98.List;
      for I := FG.FVertexIndices.Count - 1 downto 0 do
        ET^[I] := TL^[TIdx^[I]];
    end;
  end;
  if FVertices.Count <> FList88.Count then
  begin
    FList88.Sub_004A95B4(FVertices.Count);
    FList8C.Sub_004A95B4(FVertices.Count);
    FLastFrame := -1;
    if FArraysDeclared then
    begin
      FList9C.Sub_004A95B4(FG.FVertexIndices.Count);
      FListA0.Sub_004A95B4(FG.FVertexIndices.Count);
    end;
  end;
  if rci.ignoreMaterials <> FFieldF4 then
    FLastFrame := -1;
  if FLastFrame <> Frame then
  begin
    VL := FVertices.List;
    if not rci.ignoreMaterials then
    begin
      NL := FNormals.List;
      TgL := Sub_004F93D8.List;
      BnL := Sub_004F93F0.List;
      for I := FVertices.Count - 1 downto 0 do
      begin
        SV := @FList80.List^[I];
        SN := @FList84.List^[I];
        STg := @FList88.List^[I];
        SBn := @FList8C.List^[I];
        SV^ := NullVector;
        SN^ := NullVector;
        STg^ := NullVector;
        SBn^ := NullVector;
        V := @VL^[I];
        N := @NL^[I];
        Tg := @TgL^[I];
        Bn := @BnL^[I];
        for J := 0 to FBonesPerVertex - 1 do
          with FVerticesBonesWeights^[I]^[J] do
            if PInteger(@Weight)^ <> 0 then
            begin
              BM := FSkeletonFrames.Sub_004F8404(BoneID).Sub_004F7CC8;
              Sub_004A2718(SV^, V^, BM^[Frame], Weight);
              Sub_004A26B4(SN^, N^, BM^[Frame], Weight);
              Sub_004A26B4(STg^, Tg^, BM^[Frame], Weight);
              Sub_004A26B4(SBn^, Bn^, BM^[Frame], Weight);
            end
            else
              Break;
      end;
    end
    else
      for I := FVertices.Count - 1 downto 0 do
      begin
        SV := @FList80.List^[I];
        SV^ := NullVector;
        V := @VL^[I];
        for J := 0 to FBonesPerVertex - 1 do
          with FVerticesBonesWeights^[I]^[J] do
            if PInteger(@Weight)^ <> 0 then
            begin
              BM := FSkeletonFrames.Sub_004F8404(BoneID).Sub_004F7CC8;
              Sub_004A2718(SV^, V^, BM^[Frame], Weight);
            end
            else
              Break;
      end;
  end;
  VL := FList80.List;
  NL := FList84.List;
  TgL := FList88.List;
  BnL := FList8C.List;
  if FArraysDeclared then
  begin
    if not rci.ignoreMaterials then
    begin
      EV := FList90.List;
      EN := FList94.List;
      ET := FList98.List;
      ETg := FList9C.List;
      EBn := FListA0.List;
      if FLastFrame <> Frame then
        for I := FList90.Count - 1 downto 0 do
        begin
          EN^[I] := NL^[NIdx^[I]];
          EV^[I] := VL^[VIdx^[I]];
          ETg^[I] := TgL^[VIdx^[I]];
          EBn^[I] := BnL^[VIdx^[I]];
        end;
      glEnableClientState($8074);
      glVertexPointer(3, $1406, 0, EV);
      glEnableClientState($8075);
      glNormalPointer($1406, 0, EN);
      xglEnableClientState($8078);
      xglTexCoordPointer(2, $1406, 12, ET);
      glClientActiveTextureARB($84C0 + FPrimaryUV);
      glTexCoordPointer(3, $1406, 12, ETg);
      glEnableClientState($8078);
      glClientActiveTextureARB($84C0 + FSecondaryUV);
      glTexCoordPointer(3, $1406, 12, EBn);
      glEnableClientState($8078);
      glClientActiveTextureARB($84C0);
      if GL_EXT_compiled_vertex_array then
        glLockArraysEXT(0, FList90.Count);
      glDrawArrays(4, 0, FList90.Count);
      if GL_EXT_compiled_vertex_array then
        glUnlockArraysEXT;
      glClientActiveTextureARB($84C0 + FSecondaryUV);
      glDisableClientState($8078);
      glClientActiveTextureARB($84C0 + FPrimaryUV);
      glDisableClientState($8078);
      glClientActiveTextureARB($84C0);
      xglDisableClientState($8078);
      glDisableClientState($8075);
      glDisableClientState($8074);
    end
    else
    begin
      glEnableClientState($8074);
      glVertexPointer(3, $1406, 0, VL);
      if GL_EXT_compiled_vertex_array then
        glLockArraysEXT(0, FList80.Count);
      glDrawElements(4, FG.FVertexIndices.Count, $1405, VIdx);
      if GL_EXT_compiled_vertex_array then
        glUnlockArraysEXT;
      glDisableClientState($8074);
    end;
  end
  else
  begin
    glBegin(4);
    if not rci.ignoreMaterials then
      for I := 0 to FG.FVertexIndices.Count - 1 do
      begin
        glNormal3fv(@NL^[NIdx^[I]]);
        xglTexCoord2fv(@TL^[TIdx^[I]]);
        glVertex3fv(@VL^[VIdx^[I]]);
        glMultiTexCoord3fvARB($84C0 + FPrimaryUV, @TgL^[VIdx^[I]]);
        glMultiTexCoord3fvARB($84C0 + FSecondaryUV, @BnL^[VIdx^[I]]);
      end
    else
      for I := 0 to FG.FVertexIndices.Count - 1 do
        glVertex3fv(@VL^[VIdx^[I]]);
    glEnd;
  end;
  FLastFrame := Frame;
  FFieldF0 := -1;
  FFieldF4 := rci.ignoreMaterials;
  Inc(G008F5C6C);
  Inc(G008F5C7C, FSkeletonFrames.Count);
end;

{ 0x50057C }
procedure TSkinnedMeshObject.Sub_0050057C(Frame1, Frame2: Integer; Delta: Single; var rci: TRenderContextInfo);
var
  SV, SN: PAffineVector;
  J: Integer;
  FG: TFGVertexNormalTexIndexList;
  VL, NL: PAffineVectorArray;
  V, N: PAffineVector;
  TL: PAffineVectorArray;
  NIdx, TIdx, VIdx: PIntegerArray;
  EV, EN, ET: PAffineVectorArray;
  I: Integer;
begin
  if FBoneMatrices = nil then
    FBoneMatrices := AllocMem(FSkeletonFrames.Count * SizeOf(TMatrix));
  for I := FSkeletonFrames.Count - 1 downto 0 do
    FSkeletonFrames.Sub_004F83CC(@FBoneMatrices^[I], I, Frame1, Frame2, Delta);
  FG := TFGVertexNormalTexIndexList(FFaceGroups.Sub_00509074(0));
  VIdx := FG.FVertexIndices.List;
  if FG.FNormalIndices.Count > 0 then
    NIdx := FG.FNormalIndices.List
  else
    NIdx := VIdx;
  if FG.FTexCoordIndices.Count > 0 then
    TIdx := FG.FTexCoordIndices.List
  else
    TIdx := VIdx;
  TL := FTexCoords.List;
  if (FList80.Count <> FVertices.Count) or (FArraysDeclared and (FList90.Count <> FG.FVertexIndices.Count)) then
  begin
    FList80.Sub_004A95B4(FVertices.Count);
    FList84.Sub_004A95B4(FNormals.Count);
    if FArraysDeclared then
    begin
      FList90.Sub_004A95B4(FG.FVertexIndices.Count);
      FList94.Sub_004A95B4(FG.FVertexIndices.Count);
      FList98.Sub_004A95B4(FG.FVertexIndices.Count);
      ET := FList98.List;
      for I := FG.FVertexIndices.Count - 1 downto 0 do
        ET^[I] := TL^[TIdx^[I]];
    end;
  end;
  VL := FVertices.List;
  if not rci.ignoreMaterials then
  begin
    NL := FNormals.List;
    for I := FVertices.Count - 1 downto 0 do
    begin
      SV := @FList80.List^[I];
      SN := @FList84.List^[I];
      SV^ := NullVector;
      SN^ := NullVector;
      V := @VL^[I];
      N := @NL^[I];
      for J := 0 to FBonesPerVertex - 1 do
        with FVerticesBonesWeights^[I]^[J] do
          if PInteger(@Weight)^ <> 0 then
          begin
            Sub_004A2718(SV^, V^, FBoneMatrices^[BoneID], Weight);
            Sub_004A26B4(SN^, N^, FBoneMatrices^[BoneID], Weight);
          end
          else
            Break;
    end;
  end
  else
    for I := FVertices.Count - 1 downto 0 do
    begin
      SV := @FList80.List^[I];
      SV^ := NullVector;
      V := @VL^[I];
      for J := 0 to FBonesPerVertex - 1 do
        with FVerticesBonesWeights^[I]^[J] do
          if PInteger(@Weight)^ <> 0 then
            Sub_004A2718(SV^, V^, FBoneMatrices^[BoneID], Weight)
          else
            Break;
    end;
  VL := FList80.List;
  NL := FList84.List;
  if FArraysDeclared then
  begin
    if not rci.ignoreMaterials then
    begin
      EV := FList90.List;
      EN := FList94.List;
      ET := FList98.List;
      for I := FList90.Count - 1 downto 0 do
      begin
        EN^[I] := NL^[NIdx^[I]];
        EV^[I] := VL^[VIdx^[I]];
      end;
      glEnableClientState($8074);
      glVertexPointer(3, $1406, 0, EV);
      glEnableClientState($8075);
      glNormalPointer($1406, 0, EN);
      xglEnableClientState($8078);
      xglTexCoordPointer(2, $1406, 12, ET);
      if GL_EXT_compiled_vertex_array then
        glLockArraysEXT(0, FList90.Count);
      glDrawArrays(4, 0, FList90.Count);
      if GL_EXT_compiled_vertex_array then
        glUnlockArraysEXT;
      xglDisableClientState($8078);
      glDisableClientState($8075);
      glDisableClientState($8074);
    end
    else
    begin
      glEnableClientState($8074);
      glVertexPointer(3, $1406, 0, VL);
      if GL_EXT_compiled_vertex_array then
        glLockArraysEXT(0, FList80.Count);
      glDrawElements(4, FG.FVertexIndices.Count, $1405, VIdx);
      if GL_EXT_compiled_vertex_array then
        glUnlockArraysEXT;
      glDisableClientState($8074);
    end;
  end
  else
  begin
    glBegin(4);
    if not rci.ignoreMaterials then
      for I := 0 to FG.FVertexIndices.Count - 1 do
      begin
        glNormal3fv(@NL^[NIdx^[I]]);
        xglTexCoord2fv(@TL^[TIdx^[I]]);
        glVertex3fv(@VL^[VIdx^[I]]);
      end
    else
      for I := 0 to FG.FVertexIndices.Count - 1 do
        glVertex3fv(@VL^[VIdx^[I]]);
    glEnd;
  end;
  FLastFrame := -1;
  FFieldF0 := -1;
  Inc(G008F5C70);
  Inc(G008F5C7C, FSkeletonFrames.Count);
end;

{ 0x500B58 }
procedure TSkinnedMeshObject.Sub_00500B58(Frame1, Frame2: Integer; Delta: Single; var rci: TRenderContextInfo);
var
  SV, SN, STg, SBn: PAffineVector;
  J: Integer;
  FG: TFGVertexNormalTexIndexList;
  VL, NL, TgL, BnL: PAffineVectorArray;
  V, N, Tg, Bn: PAffineVector;
  TL: PAffineVectorArray;
  NIdx, TIdx, VIdx: PIntegerArray;
  EV, EN, ETg, EBn, ET: PAffineVectorArray;
  I: Integer;
begin
  if FBoneMatrices = nil then
    FBoneMatrices := AllocMem(FSkeletonFrames.Count * SizeOf(TMatrix));
  for I := FSkeletonFrames.Count - 1 downto 0 do
    FSkeletonFrames.Sub_004F83CC(@FBoneMatrices^[I], I, Frame1, Frame2, Delta);
  FG := TFGVertexNormalTexIndexList(FFaceGroups.Sub_00509074(0));
  VIdx := FG.FVertexIndices.List;
  if FG.FNormalIndices.Count > 0 then
    NIdx := FG.FNormalIndices.List
  else
    NIdx := VIdx;
  if FG.FTexCoordIndices.Count > 0 then
    TIdx := FG.FTexCoordIndices.List
  else
    TIdx := VIdx;
  TL := FTexCoords.List;
  if (FList80.Count <> FVertices.Count) or (FArraysDeclared and (FList90.Count <> FG.FVertexIndices.Count)) then
  begin
    FList80.Sub_004A95B4(FVertices.Count);
    FList84.Sub_004A95B4(FNormals.Count);
    FList88.Sub_004A95B4(FVertices.Count);
    FList8C.Sub_004A95B4(FVertices.Count);
    if FArraysDeclared then
    begin
      FList90.Sub_004A95B4(FG.FVertexIndices.Count);
      FList94.Sub_004A95B4(FG.FVertexIndices.Count);
      FList98.Sub_004A95B4(FG.FVertexIndices.Count);
      FList9C.Sub_004A95B4(FG.FVertexIndices.Count);
      FListA0.Sub_004A95B4(FG.FVertexIndices.Count);
      ET := FList98.List;
      for I := FG.FVertexIndices.Count - 1 downto 0 do
        ET^[I] := TL^[TIdx^[I]];
    end;
  end;
  if FVertices.Count <> FList88.Count then
  begin
    FList88.Sub_004A95B4(FVertices.Count);
    FList8C.Sub_004A95B4(FVertices.Count);
    if FArraysDeclared then
    begin
      FList9C.Sub_004A95B4(FG.FVertexIndices.Count);
      FListA0.Sub_004A95B4(FG.FVertexIndices.Count);
    end;
  end;
  VL := FVertices.List;
  if not rci.ignoreMaterials then
  begin
    NL := FNormals.List;
    TgL := Sub_004F93D8.List;
    BnL := Sub_004F93F0.List;
    for I := FVertices.Count - 1 downto 0 do
    begin
      SV := @FList80.List^[I];
      SN := @FList84.List^[I];
      STg := @FList88.List^[I];
      SBn := @FList8C.List^[I];
      SV^ := NullVector;
      SN^ := NullVector;
      STg^ := NullVector;
      SBn^ := NullVector;
      V := @VL^[I];
      N := @NL^[I];
      Tg := @TgL^[I];
      Bn := @BnL^[I];
      for J := 0 to FBonesPerVertex - 1 do
        with FVerticesBonesWeights^[I]^[J] do
          if PInteger(@Weight)^ <> 0 then
          begin
            Sub_004A2718(SV^, V^, FBoneMatrices^[BoneID], Weight);
            Sub_004A26B4(SN^, N^, FBoneMatrices^[BoneID], Weight);
            Sub_004A26B4(STg^, Tg^, FBoneMatrices^[BoneID], Weight);
            Sub_004A26B4(SBn^, Bn^, FBoneMatrices^[BoneID], Weight);
          end
          else
            Break;
    end;
  end
  else
    for I := FVertices.Count - 1 downto 0 do
    begin
      SV := @FList80.List^[I];
      SV^ := NullVector;
      V := @VL^[I];
      for J := 0 to FBonesPerVertex - 1 do
        with FVerticesBonesWeights^[I]^[J] do
          if PInteger(@Weight)^ <> 0 then
            Sub_004A2718(SV^, V^, FBoneMatrices^[BoneID], Weight)
          else
            Break;
    end;
  VL := FList80.List;
  NL := FList84.List;
  TgL := FList88.List;
  BnL := FList8C.List;
  if FArraysDeclared then
  begin
    if not rci.ignoreMaterials then
    begin
      EV := FList90.List;
      EN := FList94.List;
      ET := FList98.List;
      ETg := FList9C.List;
      EBn := FListA0.List;
      for I := FList90.Count - 1 downto 0 do
      begin
        EN^[I] := NL^[NIdx^[I]];
        EV^[I] := VL^[VIdx^[I]];
        ETg^[I] := TgL^[VIdx^[I]];
        EBn^[I] := BnL^[VIdx^[I]];
      end;
      glEnableClientState($8074);
      glVertexPointer(3, $1406, 0, EV);
      glEnableClientState($8075);
      glNormalPointer($1406, 0, EN);
      xglEnableClientState($8078);
      xglTexCoordPointer(2, $1406, 12, ET);
      glClientActiveTextureARB($84C0 + FPrimaryUV);
      glTexCoordPointer(3, $1406, 12, ETg);
      glEnableClientState($8078);
      glClientActiveTextureARB($84C0 + FSecondaryUV);
      glTexCoordPointer(3, $1406, 12, EBn);
      glEnableClientState($8078);
      glClientActiveTextureARB($84C0);
      if GL_EXT_compiled_vertex_array then
        glLockArraysEXT(0, FList90.Count);
      glDrawArrays(4, 0, FList90.Count);
      if GL_EXT_compiled_vertex_array then
        glUnlockArraysEXT;
      glClientActiveTextureARB($84C0 + FSecondaryUV);
      glDisableClientState($8078);
      glClientActiveTextureARB($84C0 + FPrimaryUV);
      glDisableClientState($8078);
      glClientActiveTextureARB($84C0);
      xglDisableClientState($8078);
      glDisableClientState($8075);
      glDisableClientState($8074);
    end
    else
    begin
      glEnableClientState($8074);
      glVertexPointer(3, $1406, 0, VL);
      if GL_EXT_compiled_vertex_array then
        glLockArraysEXT(0, FList80.Count);
      glDrawElements(4, FG.FVertexIndices.Count, $1405, VIdx);
      if GL_EXT_compiled_vertex_array then
        glUnlockArraysEXT;
      glDisableClientState($8074);
    end;
  end
  else
  begin
    glBegin(4);
    if not rci.ignoreMaterials then
      for I := 0 to FG.FVertexIndices.Count - 1 do
      begin
        glNormal3fv(@NL^[NIdx^[I]]);
        xglTexCoord2fv(@TL^[TIdx^[I]]);
        glVertex3fv(@VL^[VIdx^[I]]);
        glMultiTexCoord3fvARB($84C0 + FPrimaryUV, @TgL^[VIdx^[I]]);
        glMultiTexCoord3fvARB($84C0 + FSecondaryUV, @BnL^[VIdx^[I]]);
      end
    else
      for I := 0 to FG.FVertexIndices.Count - 1 do
        glVertex3fv(@VL^[VIdx^[I]]);
    glEnd;
  end;
  FLastFrame := -1;
  FFieldF0 := -1;
  Inc(G008F5C70);
  Inc(G008F5C7C, FSkeletonFrames.Count);
end;

{ 0x501420 }
procedure TSkinnedMeshObject.Sub_00501420(Frame: Integer; var rci: TRenderContextInfo; Compile: Boolean);
var
  Mesh: TFGVertexNormalTexIndexList;
  Pos, Nrm, Tex: PAffineVectorArray;
  NIdx, TIdx, VIdx: PIntegerArray;
  DV, DN, DT: PAffineVectorArray;
  Cnt: Single;
  MaxW: Integer;
  I, J: Integer;
  W4, B4: TVector;
begin
  if not Compile then begin
    if (rci.GLStates.Sub_0088F1A0 = nil) or not TOSWShader(rci.GLStates.Sub_0088F1A0).FEnabled then Exit;
    if rci.GLStates.F10C >= 0 then FFieldD4 := rci.GLStates.F10C
    else if FFieldD4 < 0 then FFieldD4 := TOSWShader(rci.GLStates.Sub_0088F1A0).Sub_VMT64(FUniformName);
    if FFieldD4 = -1 then Exit;
    if rci.ignoreMaterials <> FFieldF4 then FLastFrame := -1;
    if FBoneMatrices = nil then FBoneMatrices := AllocMem(FSkeletonFrames.Count * 64);
    if FLastFrame <> Frame then
      for I := FSkeletonFrames.Count - 1 downto 0 do
        FBoneMatrices^[I] := FSkeletonFrames.Sub_004F8404(I).Sub_004F7CC8^[Frame];
    glUniformMatrix4fvARB(FFieldD4, FSkeletonFrames.Count, False, PGLfloat(FBoneMatrices));
  end else begin
    if FBoneMatrices = nil then FBoneMatrices := AllocMem(FSkeletonFrames.Count * 64);
    for I := FSkeletonFrames.Count - 1 downto 0 do
      FBoneMatrices^[I] := FSkeletonFrames.Sub_004F8404(I).Sub_004F7CC8^[Frame];
  end;
  if FFieldBC then
    if not rci.ignoreMaterials then begin
      if (FHandles[0] = nil) or (TOSWContextHandle(FHandles[0]).Handle = 0) then begin
        if FHandles[0] = nil then FHandles[0] := PortNewSkinListHandle;
        TOSWContextHandle(FHandles[0]).Sub_004C06C0;
        glNewList(TOSWContextHandle(FHandles[0]).Handle, $1300);
      end else begin
        glCallList(TOSWContextHandle(FHandles[0]).Handle);
        FLastFrame := Frame;
        FFieldF0 := -1;
        FFieldF4 := rci.ignoreMaterials;
        Inc(G008F5C80);
        Inc(G008F5C88, FSkeletonFrames.Count);
        Exit;
      end;
    end else begin
      if (FHandles[2] = nil) or (TOSWContextHandle(FHandles[2]).Handle = 0) then begin
        if FHandles[2] = nil then FHandles[2] := PortNewSkinListHandle;
        TOSWContextHandle(FHandles[2]).Sub_004C06C0;
        glNewList(TOSWContextHandle(FHandles[2]).Handle, $1300);
      end else begin
        glCallList(TOSWContextHandle(FHandles[2]).Handle);
        FLastFrame := Frame;
        FFieldF0 := -1;
        FFieldF4 := rci.ignoreMaterials;
        Inc(G008F5C80);
        Inc(G008F5C88, FSkeletonFrames.Count);
        Exit;
      end;
    end;
  MaxW := FBonesPerVertex;
  if MaxW > 4 then MaxW := 4;
  Mesh := TFGVertexNormalTexIndexList(FFaceGroups.Sub_00509074(0));
  VIdx := Mesh.FVertexIndices.List;
  if Mesh.FNormalIndices.Count > 0 then NIdx := Mesh.FNormalIndices.List else NIdx := VIdx;
  if Mesh.FTexCoordIndices.Count > 0 then TIdx := Mesh.FTexCoordIndices.List else TIdx := VIdx;
  if ((FList90.Count <> Mesh.FVertexIndices.Count) or FFieldBC) and FArraysDeclared then begin
    FLastFrame := -1;
    if FFieldBC then begin
      FList90.Sub_004A95B4(Mesh.FVertexIndices.Count + 3);
      FList94.Sub_004A95B4(Mesh.FVertexIndices.Count + 3);
      FList98.Sub_004A95B4(Mesh.FVertexIndices.Count + 3);
      FList90.Sub_004A9E64(FList90.Count - 3, NullVector);
      FList90.Sub_004A9E64(FList90.Count - 2, NullVector);
      FList90.Sub_004A9E64(FList90.Count - 1, NullVector);
      FList94.Sub_004A9E64(FList90.Count - 3, XVector);
      FList94.Sub_004A9E64(FList90.Count - 2, XVector);
      FList94.Sub_004A9E64(FList90.Count - 1, XVector);
      FList98.Sub_004A9E64(FList90.Count - 3, NullVector);
      FList98.Sub_004A9E64(FList90.Count - 2, NullVector);
      FList98.Sub_004A9E64(FList90.Count - 1, NullVector);
    end else begin
      FList90.Sub_004A95B4(Mesh.FVertexIndices.Count);
      FList94.Sub_004A95B4(Mesh.FVertexIndices.Count);
      FList98.Sub_004A95B4(Mesh.FVertexIndices.Count);
    end;
    Pos := FVertices.List;
    Nrm := FNormals.List;
    Tex := FTexCoords.List;
    DV := FList90.List;
    DN := FList94.List;
    DT := FList98.List;
    for I := Mesh.FVertexIndices.Count - 1 downto 0 do begin
      DT^[I] := Tex^[TIdx^[I]];
      DN^[I] := Nrm^[NIdx^[I]];
      DV^[I] := Pos^[VIdx^[I]];
    end;
  end;
  if (FMemDC = nil) and FArraysDeclared then begin
    if FMemDC = nil then FMemDC := AllocMem(FList90.Count * 16);
    if FMemE4 = nil then FMemE4 := AllocMem(FList90.Count * 16);
    if FFieldBC then begin
      PVectorArray(FMemDC)^[FList90.Count - 3] := NullHmgVector;
      PVectorArray(FMemE4)^[FList90.Count - 3] := NullHmgVector;
      PVectorArray(FMemDC)^[FList90.Count - 2] := NullHmgVector;
      PVectorArray(FMemE4)^[FList90.Count - 2] := NullHmgVector;
      PVectorArray(FMemDC)^[FList90.Count - 1] := NullHmgVector;
      PVectorArray(FMemE4)^[FList90.Count - 1] := NullHmgVector;
    end;
    for I := Mesh.FVertexIndices.Count - 1 downto 0 do begin
      Cnt := 0;
      W4 := NullHmgVector;
      B4 := NullHmgVector;
      for J := 0 to MaxW - 1 do
        with FVerticesBonesWeights^[VIdx^[I]]^[J] do begin
          if Weight = 0 then Break;
          W4[J] := Weight;
          B4[J] := BoneID;
          Cnt := Cnt + 1;
        end;
      PVectorArray(FMemDC)^[I] := W4;
      PVectorArray(FMemE4)^[I] := B4;
    end;
    if FMemE0 = nil then FMemE0 := AllocMem(FVertices.Count * 16);
    if FMemE8 = nil then FMemE8 := AllocMem(FVertices.Count * 16);
    for I := FVertices.Count - 1 downto 0 do begin
      Cnt := 0;
      W4 := NullHmgVector;
      B4 := NullHmgVector;
      for J := 0 to MaxW - 1 do
        with FVerticesBonesWeights^[I]^[J] do begin
          if Weight = 0 then Break;
          W4[J] := Weight;
          B4[J] := BoneID;
          Cnt := Cnt + 1;
        end;
      PVectorArray(FMemE0)^[I] := W4;
      PVectorArray(FMemE8)^[I] := B4;
    end;
  end;
  Pos := FVertices.List;
  Nrm := FNormals.List;
  Tex := FTexCoords.List;
  DV := FList90.List;
  DN := FList94.List;
  DT := FList98.List;
  if FArraysDeclared then begin
    if not rci.ignoreMaterials then begin
      glEnableClientState($8074);
      glVertexPointer(3, $1406, 0, DV);
      glEnableClientState($8075);
      glNormalPointer($1406, 0, DN);
      glClientActiveTextureARB($84C0);
      glEnableClientState($8078);
      glTexCoordPointer(2, $1406, 12, DT);
      glClientActiveTextureARB(FSkinVertexCount + $84C0);
      glEnableClientState($8078);
      glTexCoordPointer(4, $1406, 0, FMemDC);
      glClientActiveTextureARB(FSkinBoneCount + $84C0);
      glEnableClientState($8078);
      glTexCoordPointer(4, $1406, 0, FMemE4);
      glClientActiveTextureARB($84C0);
      if GL_EXT_compiled_vertex_array then glLockArraysEXT(0, FList90.Count);
      glDrawArrays(4, 0, FList90.Count);
      if GL_EXT_compiled_vertex_array then glUnlockArraysEXT;
      glClientActiveTextureARB(FSkinBoneCount + $84C0);
      glDisableClientState($8078);
      glClientActiveTextureARB(FSkinVertexCount + $84C0);
      glDisableClientState($8078);
      glClientActiveTextureARB($84C0);
      glDisableClientState($8078);
      glDisableClientState($8075);
      glDisableClientState($8074);
    end else begin
      glEnableClientState($8074);
      glVertexPointer(3, $1406, 0, Pos);
      glClientActiveTextureARB(FSkinVertexCount + $84C0);
      glEnableClientState($8078);
      glTexCoordPointer(4, $1406, 0, FMemE0);
      glClientActiveTextureARB(FSkinBoneCount + $84C0);
      glEnableClientState($8078);
      glTexCoordPointer(4, $1406, 0, FMemE8);
      glClientActiveTextureARB($84C0);
      if GL_EXT_compiled_vertex_array then glLockArraysEXT(0, FList80.Count);
      glDrawElements(4, Mesh.FVertexIndices.Count, $1405, VIdx);
      if GL_EXT_compiled_vertex_array then glUnlockArraysEXT;
      glClientActiveTextureARB(FSkinBoneCount + $84C0);
      glDisableClientState($8078);
      glClientActiveTextureARB(FSkinVertexCount + $84C0);
      glDisableClientState($8078);
      glClientActiveTextureARB($84C0);
      glDisableClientState($8074);
    end;
  end else begin
    glBegin(4);
    if not rci.ignoreMaterials then
      for I := 0 to Mesh.FVertexIndices.Count - 1 do begin
        glNormal3fv(@Nrm^[NIdx^[I]]);
        xglTexCoord2fv(@Tex^[TIdx^[I]]);
        glVertex3fv(@Pos^[VIdx^[I]]);
        Cnt := 0;
        W4 := NullHmgVector;
        B4 := NullHmgVector;
        for J := 0 to MaxW - 1 do
          with FVerticesBonesWeights^[VIdx^[I]]^[J] do begin
            if Weight = 0 then Break;
            W4[J] := Weight;
            B4[J] := BoneID;
            Cnt := Cnt + 1;
          end;
        glMultiTexCoord4fvARB(FSkinVertexCount + $84C0, @W4);
        glMultiTexCoord4fvARB(FSkinBoneCount + $84C0, @B4);
      end
    else
      for I := 0 to Mesh.FVertexIndices.Count - 1 do begin
        glVertex3fv(@Pos^[VIdx^[I]]);
        Cnt := 0;
        W4 := NullHmgVector;
        B4 := NullHmgVector;
        for J := 0 to MaxW - 1 do
          with FVerticesBonesWeights^[VIdx^[I]]^[J] do begin
            if Weight = 0 then Break;
            W4[J] := Weight;
            B4[J] := BoneID;
            Cnt := Cnt + 1;
          end;
        glMultiTexCoord4fvARB(FSkinVertexCount + $84C0, @W4);
        glMultiTexCoord4fvARB(FSkinBoneCount + $84C0, @B4);
      end;
    glEnd;
  end;
  if FFieldBC then glEndList;
  FLastFrame := Frame;
  FFieldF0 := -1;
  FFieldF4 := rci.ignoreMaterials;
  Inc(G008F5C80);
  Inc(G008F5C88, FSkeletonFrames.Count);
end;

{ 0x5022EC }
procedure TSkinnedMeshObject.Sub_005022EC(Frame: Integer; var rci: TRenderContextInfo; Compile: Boolean);
var FG: TFGVertexNormalTexIndexList; VL, NL, T1, T2, TL: PAffineVectorArray; NI, TI, IL: PIntegerArray; OV, ONr, OT1, OT2, OT: PAffineVectorArray; Cnt: Single; NB: Integer;
  I, J: Integer; Wt, Bn: TVector;
begin
  if not Compile then begin
    if rci.GLStates.Sub_0088F1A0 = nil then Exit;
    if not TOSWShader(rci.GLStates.Sub_0088F1A0).FEnabled then Exit;
    if rci.GLStates.F10C >= 0 then
      FFieldD4 := rci.GLStates.F10C
    else if FFieldD4 < 0 then
      FFieldD4 := TOSWShader(rci.GLStates.Sub_0088F1A0).Sub_VMT64(FUniformName);
    if FFieldD4 = -1 then Exit;
    if rci.ignoreMaterials <> FFieldF4 then FLastFrame := -1;
    if FBoneMatrices = nil then FBoneMatrices := AllocMem(FSkeletonFrames.Count shl 6);
    if FLastFrame <> Frame then
      for I := FSkeletonFrames.Count - 1 downto 0 do
        FBoneMatrices^[I] := FSkeletonFrames.Sub_004F8404(I).Sub_004F7CC8^[Frame];
    glUniformMatrix4fvARB(FFieldD4, FSkeletonFrames.Count, False, PGLfloat(FBoneMatrices));
  end else begin
    if FBoneMatrices = nil then FBoneMatrices := AllocMem(FSkeletonFrames.Count shl 6);
    for I := FSkeletonFrames.Count - 1 downto 0 do
      FBoneMatrices^[I] := FSkeletonFrames.Sub_004F8404(I).Sub_004F7CC8^[Frame];
  end;
  if FFieldBC then begin
    if not rci.ignoreMaterials then begin
      if (FHandles[1] = nil) or (TOSWContextHandle(FHandles[1]).Handle = 0) then begin
        if FHandles[1] = nil then FHandles[1] := PortNewSkinListHandle;
        TOSWContextHandle(FHandles[1]).Sub_004C06C0;
        glNewList(TOSWContextHandle(FHandles[1]).Handle, $1300);
      end else begin
        glCallList(TOSWContextHandle(FHandles[1]).Handle);
        FLastFrame := Frame;
        FFieldF0 := -1;
        FFieldF4 := rci.ignoreMaterials;
        Inc(G008F5C80);
        Inc(G008F5C88, FSkeletonFrames.Count);
        Exit;
      end;
    end else begin
      if (FHandles[2] = nil) or (TOSWContextHandle(FHandles[2]).Handle = 0) then begin
        if FHandles[2] = nil then FHandles[2] := PortNewSkinListHandle;
        TOSWContextHandle(FHandles[2]).Sub_004C06C0;
        glNewList(TOSWContextHandle(FHandles[2]).Handle, $1300);
      end else begin
        glCallList(TOSWContextHandle(FHandles[2]).Handle);
        FLastFrame := Frame;
        FFieldF0 := -1;
        FFieldF4 := rci.ignoreMaterials;
        Inc(G008F5C80);
        Inc(G008F5C88, FSkeletonFrames.Count);
        Exit;
      end;
    end;
  end;
  NB := FBonesPerVertex;
  if NB > 4 then NB := 4;
  FG := TFGVertexNormalTexIndexList(FFaceGroups.Sub_00509074(0));
  IL := FG.FVertexIndices.List;
  if FG.FNormalIndices.Count > 0 then NI := FG.FNormalIndices.List else NI := IL;
  if FG.FTexCoordIndices.Count > 0 then TI := FG.FTexCoordIndices.List else TI := IL;
  if ((FList90.Count <> FG.FVertexIndices.Count) or FFieldBC) and FArraysDeclared then begin
    FLastFrame := -1;
    if FFieldBC then begin
      FList90.Sub_004A95B4(FG.FVertexIndices.Count + 3);
      FList94.Sub_004A95B4(FG.FVertexIndices.Count + 3);
      FList98.Sub_004A95B4(FG.FVertexIndices.Count + 3);
      FList90.Sub_004A9E64(FList90.Count - 3, NullVector);
      FList90.Sub_004A9E64(FList90.Count - 2, NullVector);
      FList90.Sub_004A9E64(FList90.Count - 1, NullVector);
      FList94.Sub_004A9E64(FList90.Count - 3, XVector);
      FList94.Sub_004A9E64(FList90.Count - 2, XVector);
      FList94.Sub_004A9E64(FList90.Count - 1, XVector);
      FList98.Sub_004A9E64(FList90.Count - 3, NullVector);
      FList98.Sub_004A9E64(FList90.Count - 2, NullVector);
      FList98.Sub_004A9E64(FList90.Count - 1, NullVector);
    end else begin
      FList90.Sub_004A95B4(FG.FVertexIndices.Count);
      FList94.Sub_004A95B4(FG.FVertexIndices.Count);
      FList98.Sub_004A95B4(FG.FVertexIndices.Count);
    end;
    VL := FVertices.List;
    NL := FNormals.List;
    TL := FTexCoords.List;
    OV := FList90.List;
    ONr := FList94.List;
    OT := FList98.List;
    for I := FG.FVertexIndices.Count - 1 downto 0 do begin
      OT^[I] := TL^[TI^[I]];
      ONr^[I] := NL^[NI^[I]];
      OV^[I] := VL^[IL^[I]];
    end;
  end;
  if ((FList9C.Count <> FG.FVertexIndices.Count) or FFieldBC) and FArraysDeclared then begin
    FLastFrame := -1;
    if FFieldBC then begin
      FList9C.Sub_004A95B4(FG.FVertexIndices.Count + 3);
      FListA0.Sub_004A95B4(FG.FVertexIndices.Count + 3);
      FList9C.Sub_004A9E64(FList9C.Count - 3, XVector);
      FList9C.Sub_004A9E64(FList9C.Count - 2, XVector);
      FList9C.Sub_004A9E64(FList9C.Count - 1, XVector);
      FListA0.Sub_004A9E64(FList9C.Count - 3, XVector);
      FListA0.Sub_004A9E64(FList9C.Count - 2, XVector);
      FListA0.Sub_004A9E64(FList9C.Count - 1, XVector);
    end else begin
      FList9C.Sub_004A95B4(FG.FVertexIndices.Count);
      FListA0.Sub_004A95B4(FG.FVertexIndices.Count);
    end;
    OT1 := FList9C.List;
    OT2 := FListA0.List;
    T1 := Sub_004F93D8.List;
    T2 := Sub_004F93F0.List;
    for I := FG.FVertexIndices.Count - 1 downto 0 do begin
      OT1^[I] := T1^[IL^[I]];
      OT2^[I] := T2^[IL^[I]];
    end;
  end;
  if (FMemDC = nil) and FArraysDeclared then begin
    if FMemDC = nil then FMemDC := AllocMem(FList90.Count shl 4);
    if FMemE4 = nil then FMemE4 := AllocMem(FList90.Count shl 4);
    if FFieldBC then begin
      PVectorArray(FMemDC)^[FList90.Count - 3] := NullHmgVector;
      PVectorArray(FMemE4)^[FList90.Count - 3] := NullHmgVector;
      PVectorArray(FMemDC)^[FList90.Count - 2] := NullHmgVector;
      PVectorArray(FMemE4)^[FList90.Count - 2] := NullHmgVector;
      PVectorArray(FMemDC)^[FList90.Count - 1] := NullHmgVector;
      PVectorArray(FMemE4)^[FList90.Count - 1] := NullHmgVector;
    end;
    for I := FG.FVertexIndices.Count - 1 downto 0 do begin
      Cnt := 0;
      Wt := NullHmgVector;
      Bn := NullHmgVector;
      for J := 0 to NB - 1 do
        with FVerticesBonesWeights^[IL^[I]]^[J] do begin
          if Weight = 0 then Break;
          Wt[J] := Weight;
          Bn[J] := BoneID;
          Cnt := Cnt + 1;
        end;
      PVectorArray(FMemDC)^[I] := Wt;
      PVectorArray(FMemE4)^[I] := Bn;
    end;
    if FMemE0 = nil then FMemE0 := AllocMem(FVertices.Count shl 4);
    if FMemE8 = nil then FMemE8 := AllocMem(FVertices.Count shl 4);
    for I := FVertices.Count - 1 downto 0 do begin
      Cnt := 0;
      Wt := NullHmgVector;
      Bn := NullHmgVector;
      for J := 0 to NB - 1 do
        with FVerticesBonesWeights^[I]^[J] do begin
          if Weight = 0 then Break;
          Wt[J] := Weight;
          Bn[J] := BoneID;
          Cnt := Cnt + 1;
        end;
      PVectorArray(FMemE0)^[I] := Wt;
      PVectorArray(FMemE8)^[I] := Bn;
    end;
  end;
  VL := FVertices.List;
  NL := FNormals.List;
  T1 := Sub_004F93D8.List;
  T2 := Sub_004F93F0.List;
  TL := FTexCoords.List;
  OV := FList90.List;
  ONr := FList94.List;
  OT1 := FList9C.List;
  OT2 := FListA0.List;
  OT := FList98.List;
  if FArraysDeclared then begin
    if not rci.ignoreMaterials then begin
      glEnableClientState($8074);
      glVertexPointer(3, $1406, 0, OV);
      glEnableClientState($8075);
      glNormalPointer($1406, 0, ONr);
      glClientActiveTextureARB($84C0);
      glEnableClientState($8078);
      glTexCoordPointer(2, $1406, 12, OT);
      glClientActiveTextureARB(FSkinVertexCount + $84C0);
      glEnableClientState($8078);
      glTexCoordPointer(4, $1406, 0, FMemDC);
      glClientActiveTextureARB(FSkinBoneCount + $84C0);
      glEnableClientState($8078);
      glTexCoordPointer(4, $1406, 0, FMemE4);
      glClientActiveTextureARB(FPrimaryUV + $84C0);
      glTexCoordPointer(3, $1406, 12, OT1);
      glEnableClientState($8078);
      glClientActiveTextureARB(FSecondaryUV + $84C0);
      glTexCoordPointer(3, $1406, 12, OT2);
      glEnableClientState($8078);
      glClientActiveTextureARB($84C0);
      if GL_EXT_compiled_vertex_array then glLockArraysEXT(0, FList90.Count);
      glDrawArrays(4, 0, FList90.Count);
      if GL_EXT_compiled_vertex_array then glUnlockArraysEXT;
      glClientActiveTextureARB(FSecondaryUV + $84C0);
      glDisableClientState($8078);
      glClientActiveTextureARB(FPrimaryUV + $84C0);
      glDisableClientState($8078);
      glClientActiveTextureARB($84C0);
      glClientActiveTextureARB(FSkinBoneCount + $84C0);
      glDisableClientState($8078);
      glClientActiveTextureARB(FSkinVertexCount + $84C0);
      glDisableClientState($8078);
      glClientActiveTextureARB($84C0);
      glDisableClientState($8078);
      glDisableClientState($8075);
      glDisableClientState($8074);
    end else begin
      glEnableClientState($8074);
      glVertexPointer(3, $1406, 0, VL);
      glClientActiveTextureARB(FSkinVertexCount + $84C0);
      glEnableClientState($8078);
      glTexCoordPointer(4, $1406, 0, FMemE0);
      glClientActiveTextureARB(FSkinBoneCount + $84C0);
      glEnableClientState($8078);
      glTexCoordPointer(4, $1406, 0, FMemE8);
      glClientActiveTextureARB($84C0);
      if GL_EXT_compiled_vertex_array then glLockArraysEXT(0, FList80.Count);
      glDrawElements(4, FG.FVertexIndices.Count, $1405, IL);
      if GL_EXT_compiled_vertex_array then glUnlockArraysEXT;
      glClientActiveTextureARB(FSkinBoneCount + $84C0);
      glDisableClientState($8078);
      glClientActiveTextureARB(FSkinVertexCount + $84C0);
      glDisableClientState($8078);
      glClientActiveTextureARB($84C0);
      glDisableClientState($8074);
    end;
  end else begin
    glBegin(4);
    if not rci.ignoreMaterials then begin
      for I := 0 to FG.FVertexIndices.Count - 1 do begin
        glNormal3fv(@NL^[NI^[I]]);
        xglTexCoord2fv(@TL^[TI^[I]]);
        glVertex3fv(@VL^[IL^[I]]);
        glMultiTexCoord3fvARB(FPrimaryUV + $84C0, @T1^[IL^[I]]);
        glMultiTexCoord3fvARB(FSecondaryUV + $84C0, @T2^[IL^[I]]);
        Cnt := 0;
        Wt := NullHmgVector;
        Bn := NullHmgVector;
        for J := 0 to NB - 1 do
          with FVerticesBonesWeights^[IL^[I]]^[J] do begin
            if Weight = 0 then Break;
            Wt[J] := Weight;
            Bn[J] := BoneID;
            Cnt := Cnt + 1;
          end;
        glMultiTexCoord4fvARB(FSkinVertexCount + $84C0, @Wt);
        glMultiTexCoord4fvARB(FSkinBoneCount + $84C0, @Bn);
      end;
    end else
      for I := 0 to FG.FVertexIndices.Count - 1 do begin
        glVertex3fv(@VL^[IL^[I]]);
        Cnt := 0;
        Wt := NullHmgVector;
        Bn := NullHmgVector;
        for J := 0 to NB - 1 do
          with FVerticesBonesWeights^[IL^[I]]^[J] do begin
            if Weight = 0 then Break;
            Wt[J] := Weight;
            Bn[J] := BoneID;
            Cnt := Cnt + 1;
          end;
        glMultiTexCoord4fvARB(FSkinVertexCount + $84C0, @Wt);
        glMultiTexCoord4fvARB(FSkinBoneCount + $84C0, @Bn);
      end;
    glEnd;
  end;
  if FFieldBC then glEndList;
  FLastFrame := Frame;
  FFieldF0 := -1;
  FFieldF4 := rci.ignoreMaterials;
  Inc(G008F5C80);
  Inc(G008F5C88, FSkeletonFrames.Count);
end;

{ 0x5034D8 }
procedure TSkinnedMeshObject.Sub_005034D8(Frame1, Frame2: Integer; Delta: Single; var rci: TRenderContextInfo);
var
  L8: TFGVertexNormalTexIndexList;
  Vtx, Nrm, Col: PAffineVectorArray;
  VN, VT, VC: PIntegerArray;
  D90, D94, D98: PAffineVectorArray;
  Cnt: Single;
  MaxB: Integer;
  I, J: Integer;
  Wts, Bones: TVector;
begin
  if rci.GLStates.Sub_0088F1A0 = nil then Exit;
  if not TOSWShader(rci.GLStates.Sub_0088F1A0).FEnabled then Exit;
  if rci.GLStates.F10C >= 0 then
    FFieldD4 := rci.GLStates.F10C
  else if FFieldD4 < 0 then
    FFieldD4 := TOSWShader(rci.GLStates.Sub_0088F1A0).Sub_VMT64(FUniformName);
  if FFieldD4 = -1 then Exit;
  if FBoneMatrices = nil then
    FBoneMatrices := AllocMem(FSkeletonFrames.Count shl 6);
  for I := FSkeletonFrames.Count - 1 downto 0 do
    FSkeletonFrames.Sub_004F83CC(@FBoneMatrices^[I], I, Frame1, Frame2, Delta);
  glUniformMatrix4fvARB(FFieldD4, FSkeletonFrames.Count, False, PGLfloat(FBoneMatrices));
  if FFieldBC then begin
    if not rci.ignoreMaterials then begin
      if (FHandles[0] = nil) or (TOSWContextHandle(FHandles[0]).Handle = 0) then begin
        if FHandles[0] = nil then FHandles[0] := PortNewSkinListHandle;
        TOSWContextHandle(FHandles[0]).Sub_004C06C0;
        glNewList(TOSWContextHandle(FHandles[0]).Handle, $1300);
      end else begin
        glCallList(TOSWContextHandle(FHandles[0]).Handle);
        FLastFrame := -1;
        FFieldF0 := -1;
        FFieldF4 := rci.ignoreMaterials;
        Inc(G008F5C84);
        Inc(G008F5C88, FSkeletonFrames.Count);
        Exit;
      end;
    end else begin
      if (FHandles[2] = nil) or (TOSWContextHandle(FHandles[2]).Handle = 0) then begin
        if FHandles[2] = nil then FHandles[2] := PortNewSkinListHandle;
        TOSWContextHandle(FHandles[2]).Sub_004C06C0;
        glNewList(TOSWContextHandle(FHandles[2]).Handle, $1300);
      end else begin
        glCallList(TOSWContextHandle(FHandles[2]).Handle);
        FLastFrame := -1;
        FFieldF0 := -1;
        FFieldF4 := rci.ignoreMaterials;
        Inc(G008F5C84);
        Inc(G008F5C88, FSkeletonFrames.Count);
        Exit;
      end;
    end;
  end;
  MaxB := FBonesPerVertex;
  if MaxB > 4 then MaxB := 4;
  L8 := TFGVertexNormalTexIndexList(FFaceGroups.Sub_00509074(0));
  VC := L8.FVertexIndices.List;
  if L8.FNormalIndices.Count > 0 then VN := L8.FNormalIndices.List else VN := VC;
  if L8.FTexCoordIndices.Count > 0 then VT := L8.FTexCoordIndices.List else VT := VC;
  if ((FList90.Count <> L8.FVertexIndices.Count) or FFieldBC) and FArraysDeclared then begin
    FLastFrame := -1;
    if FFieldBC then begin
      FList90.Sub_004A95B4(L8.FVertexIndices.Count + 3);
      FList94.Sub_004A95B4(L8.FVertexIndices.Count + 3);
      FList98.Sub_004A95B4(L8.FVertexIndices.Count + 3);
      FList90.Sub_004A9E64(FList90.Count - 3, NullVector);
      FList90.Sub_004A9E64(FList90.Count - 2, NullVector);
      FList90.Sub_004A9E64(FList90.Count - 1, NullVector);
      FList94.Sub_004A9E64(FList90.Count - 3, XVector);
      FList94.Sub_004A9E64(FList90.Count - 2, XVector);
      FList94.Sub_004A9E64(FList90.Count - 1, XVector);
      FList98.Sub_004A9E64(FList90.Count - 3, NullVector);
      FList98.Sub_004A9E64(FList90.Count - 2, NullVector);
      FList98.Sub_004A9E64(FList90.Count - 1, NullVector);
    end else begin
      FList90.Sub_004A95B4(L8.FVertexIndices.Count);
      FList94.Sub_004A95B4(L8.FVertexIndices.Count);
      FList98.Sub_004A95B4(L8.FVertexIndices.Count);
    end;
    Vtx := FVertices.List;
    Nrm := FNormals.List;
    Col := FTexCoords.List;
    D90 := FList90.List;
    D94 := FList94.List;
    D98 := FList98.List;
    for I := L8.FVertexIndices.Count - 1 downto 0 do begin
      D98^[I] := Col^[VT^[I]];
      D94^[I] := Nrm^[VN^[I]];
      D90^[I] := Vtx^[VC^[I]];
    end;
  end;
  if (FMemDC = nil) and FArraysDeclared then begin
    if FMemDC = nil then FMemDC := AllocMem(FList90.Count shl 4);
    if FMemE4 = nil then FMemE4 := AllocMem(FList90.Count shl 4);
    if FFieldBC then begin
      PVectorArray(FMemDC)^[FList90.Count - 3] := NullHmgVector;
      PVectorArray(FMemE4)^[FList90.Count - 3] := NullHmgVector;
      PVectorArray(FMemDC)^[FList90.Count - 2] := NullHmgVector;
      PVectorArray(FMemE4)^[FList90.Count - 2] := NullHmgVector;
      PVectorArray(FMemDC)^[FList90.Count - 1] := NullHmgVector;
      PVectorArray(FMemE4)^[FList90.Count - 1] := NullHmgVector;
    end;
    for I := L8.FVertexIndices.Count - 1 downto 0 do begin
      Cnt := 0;
      Wts := NullHmgVector;
      Bones := NullHmgVector;
      for J := 0 to MaxB - 1 do
        with FVerticesBonesWeights^[VC^[I]]^[J] do begin
          if Weight = 0 then Break;
          Wts[J] := Weight;
          Bones[J] := BoneID;
          Cnt := Cnt + 1;
        end;
      PVectorArray(FMemDC)^[I] := Wts;
      PVectorArray(FMemE4)^[I] := Bones;
    end;
    if FMemE0 = nil then FMemE0 := AllocMem(FVertices.Count shl 4);
    if FMemE8 = nil then FMemE8 := AllocMem(FVertices.Count shl 4);
    for I := FVertices.Count - 1 downto 0 do begin
      Cnt := 0;
      Wts := NullHmgVector;
      Bones := NullHmgVector;
      for J := 0 to MaxB - 1 do
        with FVerticesBonesWeights^[I]^[J] do begin
          if Weight = 0 then Break;
          Wts[J] := Weight;
          Bones[J] := BoneID;
          Cnt := Cnt + 1;
        end;
      PVectorArray(FMemE0)^[I] := Wts;
      PVectorArray(FMemE8)^[I] := Bones;
    end;
  end;
  Vtx := FVertices.List;
  Nrm := FNormals.List;
  Col := FTexCoords.List;
  D90 := FList90.List;
  D94 := FList94.List;
  D98 := FList98.List;
  if FArraysDeclared then begin
    if not rci.ignoreMaterials then begin
      glEnableClientState($8074);
      glVertexPointer(3, $1406, 0, D90);
      glEnableClientState($8075);
      glNormalPointer($1406, 0, D94);
      glClientActiveTextureARB($84C0);
      glEnableClientState($8078);
      glTexCoordPointer(2, $1406, 12, D98);
      glClientActiveTextureARB(FSkinVertexCount + $84C0);
      glEnableClientState($8078);
      glTexCoordPointer(4, $1406, 0, FMemDC);
      glClientActiveTextureARB(FSkinBoneCount + $84C0);
      glEnableClientState($8078);
      glTexCoordPointer(4, $1406, 0, FMemE4);
      glClientActiveTextureARB($84C0);
      if GL_EXT_compiled_vertex_array then glLockArraysEXT(0, FList90.Count);
      glDrawArrays(4, 0, FList90.Count);
      if GL_EXT_compiled_vertex_array then glUnlockArraysEXT;
      glClientActiveTextureARB(FSkinBoneCount + $84C0);
      glDisableClientState($8078);
      glClientActiveTextureARB(FSkinVertexCount + $84C0);
      glDisableClientState($8078);
      glClientActiveTextureARB($84C0);
      glDisableClientState($8078);
      glDisableClientState($8075);
      glDisableClientState($8074);
    end else begin
      glEnableClientState($8074);
      glVertexPointer(3, $1406, 0, Vtx);
      glClientActiveTextureARB(FSkinVertexCount + $84C0);
      glEnableClientState($8078);
      glTexCoordPointer(4, $1406, 0, FMemE0);
      glClientActiveTextureARB(FSkinBoneCount + $84C0);
      glEnableClientState($8078);
      glTexCoordPointer(4, $1406, 0, FMemE8);
      glClientActiveTextureARB($84C0);
      if GL_EXT_compiled_vertex_array then glLockArraysEXT(0, FList80.Count);
      glDrawElements(4, L8.FVertexIndices.Count, $1405, VC);
      if GL_EXT_compiled_vertex_array then glUnlockArraysEXT;
      glClientActiveTextureARB(FSkinBoneCount + $84C0);
      glDisableClientState($8078);
      glClientActiveTextureARB(FSkinVertexCount + $84C0);
      glDisableClientState($8078);
      glClientActiveTextureARB($84C0);
      glDisableClientState($8074);
    end;
  end else begin
    glBegin(4);
    if not rci.ignoreMaterials then begin
      for I := 0 to L8.FVertexIndices.Count - 1 do begin
        glNormal3fv(@Nrm^[VN^[I]]);
        xglTexCoord2fv(@Col^[VT^[I]]);
        glVertex3fv(@Vtx^[VC^[I]]);
        Cnt := 0;
        Wts := NullHmgVector;
        Bones := NullHmgVector;
        for J := 0 to MaxB - 1 do
          with FVerticesBonesWeights^[VC^[I]]^[J] do begin
            if Weight = 0 then Break;
            Wts[J] := Weight;
            Bones[J] := BoneID;
            Cnt := Cnt + 1;
          end;
        glMultiTexCoord4fvARB(FSkinVertexCount + $84C0, @Wts);
        glMultiTexCoord4fvARB(FSkinBoneCount + $84C0, @Bones);
      end;
    end else
      for I := 0 to L8.FVertexIndices.Count - 1 do begin
        glVertex3fv(@Vtx^[VC^[I]]);
        Cnt := 0;
        Wts := NullHmgVector;
        Bones := NullHmgVector;
        for J := 0 to MaxB - 1 do
          with FVerticesBonesWeights^[VC^[I]]^[J] do begin
            if Weight = 0 then Break;
            Wts[J] := Weight;
            Bones[J] := BoneID;
            Cnt := Cnt + 1;
          end;
        glMultiTexCoord4fvARB(FSkinVertexCount + $84C0, @Wts);
        glMultiTexCoord4fvARB(FSkinBoneCount + $84C0, @Bones);
      end;
    glEnd;
  end;
  if FFieldBC then glEndList;
  FLastFrame := -1;
  FFieldF0 := -1;
  FFieldF4 := rci.ignoreMaterials;
  Inc(G008F5C84);
  Inc(G008F5C88, FSkeletonFrames.Count);
end;

{ 0x504308 }
procedure TSkinnedMeshObject.Sub_00504308(Frame1, Frame2: Integer; Delta: Single; var rci: TRenderContextInfo);
var
  FG: TFGVertexNormalTexIndexList;
  VL, NL, WL, XL, TL: PAffineVectorArray;
  NIdx, TIdx, VIdx: PIntegerArray;
  EV, EN, EW, EX, ET: PAffineVectorArray;
  Cnt: Single;
  BPV: Integer;
  I, J: Integer;
  W, Ids: TVector;
begin
  if (rci.GLStates.Sub_0088F1A0 <> nil) and TOSWShader(rci.GLStates.Sub_0088F1A0).FEnabled then
  begin
    if rci.GLStates.F10C >= 0 then
      FFieldD4 := rci.GLStates.F10C
    else if FFieldD4 < 0 then
      FFieldD4 := TOSWShader(rci.GLStates.Sub_0088F1A0).Sub_VMT64(FUniformName);
    if FFieldD4 = -1 then Exit;
    if FBoneMatrices = nil then
      FBoneMatrices := AllocMem(FSkeletonFrames.Count * SizeOf(TMatrix));
    for I := FSkeletonFrames.Count - 1 downto 0 do
      FSkeletonFrames.Sub_004F83CC(@FBoneMatrices^[I], I, Frame1, Frame2, Delta);
    glUniformMatrix4fvARB(FFieldD4, FSkeletonFrames.Count, False, PGLfloat(FBoneMatrices));
    if FFieldBC then
      if not rci.ignoreMaterials then
      begin
        if (FHandles[1] = nil) or (TOSWContextHandle(FHandles[1]).Handle = 0) then
        begin
          if FHandles[1] = nil then
            FHandles[1] := PortNewSkinListHandle;
          TOSWContextHandle(FHandles[1]).Sub_004C06C0;
          glNewList(TOSWContextHandle(FHandles[1]).Handle, $1300);
        end
        else
        begin
          glCallList(TOSWContextHandle(FHandles[1]).Handle);
          FLastFrame := -1;
          FFieldF0 := -1;
          FFieldF4 := rci.ignoreMaterials;
          Inc(G008F5C84);
          Inc(G008F5C88, FSkeletonFrames.Count);
          Exit;
        end;
      end
      else
      begin
        if (FHandles[2] = nil) or (TOSWContextHandle(FHandles[2]).Handle = 0) then
        begin
          if FHandles[2] = nil then
            FHandles[2] := PortNewSkinListHandle;
          TOSWContextHandle(FHandles[2]).Sub_004C06C0;
          glNewList(TOSWContextHandle(FHandles[2]).Handle, $1300);
        end
        else
        begin
          glCallList(TOSWContextHandle(FHandles[2]).Handle);
          FLastFrame := -1;
          FFieldF0 := -1;
          FFieldF4 := rci.ignoreMaterials;
          Inc(G008F5C84);
          Inc(G008F5C88, FSkeletonFrames.Count);
          Exit;
        end;
      end;
    BPV := FBonesPerVertex;
    if BPV > 4 then
      BPV := 4;
    FG := TFGVertexNormalTexIndexList(FFaceGroups.Sub_00509074(0));
    VIdx := FG.FVertexIndices.List;
    if FG.FNormalIndices.Count > 0 then
      NIdx := FG.FNormalIndices.List
    else
      NIdx := VIdx;
    if FG.FTexCoordIndices.Count > 0 then
      TIdx := FG.FTexCoordIndices.List
    else
      TIdx := VIdx;
    if ((FList90.Count <> FG.FVertexIndices.Count) or FFieldBC) and FArraysDeclared then
    begin
      FLastFrame := -1;
      if FFieldBC then
      begin
        FList90.Sub_004A95B4(FG.FVertexIndices.Count + 3);
        FList94.Sub_004A95B4(FG.FVertexIndices.Count + 3);
        FList98.Sub_004A95B4(FG.FVertexIndices.Count + 3);
        FList90.Sub_004A9E64(FList90.Count - 3, NullVector);
        FList90.Sub_004A9E64(FList90.Count - 2, NullVector);
        FList90.Sub_004A9E64(FList90.Count - 1, NullVector);
        FList94.Sub_004A9E64(FList90.Count - 3, XVector);
        FList94.Sub_004A9E64(FList90.Count - 2, XVector);
        FList94.Sub_004A9E64(FList90.Count - 1, XVector);
        FList98.Sub_004A9E64(FList90.Count - 3, NullVector);
        FList98.Sub_004A9E64(FList90.Count - 2, NullVector);
        FList98.Sub_004A9E64(FList90.Count - 1, NullVector);
      end
      else
      begin
        FList90.Sub_004A95B4(FG.FVertexIndices.Count);
        FList94.Sub_004A95B4(FG.FVertexIndices.Count);
        FList98.Sub_004A95B4(FG.FVertexIndices.Count);
      end;
      EV := FList90.List;
      EN := FList94.List;
      ET := FList98.List;
      VL := FVertices.List;
      NL := FNormals.List;
      TL := FTexCoords.List;
      for I := FG.FVertexIndices.Count - 1 downto 0 do
      begin
        ET^[I] := TL^[TIdx^[I]];
        EN^[I] := NL^[NIdx^[I]];
        EV^[I] := VL^[VIdx^[I]];
      end;
    end;
    if ((FList9C.Count <> FG.FVertexIndices.Count) or FFieldBC) and FArraysDeclared then
    begin
      FLastFrame := -1;
      if FFieldBC then
      begin
        FList9C.Sub_004A95B4(FG.FVertexIndices.Count + 3);
        FListA0.Sub_004A95B4(FG.FVertexIndices.Count + 3);
        FList9C.Sub_004A9E64(FList9C.Count - 3, XVector);
        FList9C.Sub_004A9E64(FList9C.Count - 2, XVector);
        FList9C.Sub_004A9E64(FList9C.Count - 1, XVector);
        FListA0.Sub_004A9E64(FList9C.Count - 3, XVector);
        FListA0.Sub_004A9E64(FList9C.Count - 2, XVector);
        FListA0.Sub_004A9E64(FList9C.Count - 1, XVector);
      end
      else
      begin
        FList9C.Sub_004A95B4(FG.FVertexIndices.Count);
        FListA0.Sub_004A95B4(FG.FVertexIndices.Count);
      end;
      EW := FList9C.List;
      EX := FListA0.List;
      WL := Sub_004F93D8.List;
      XL := Sub_004F93F0.List;
      for I := FG.FVertexIndices.Count - 1 downto 0 do
      begin
        EW^[I] := WL^[VIdx^[I]];
        EX^[I] := XL^[VIdx^[I]];
      end;
    end;
    if (FMemDC = nil) and FArraysDeclared then
    begin
      if FMemDC = nil then
        FMemDC := AllocMem(FList90.Count * SizeOf(TVector));
      if FMemE4 = nil then
        FMemE4 := AllocMem(FList90.Count * SizeOf(TVector));
      if FFieldBC then
      begin
        PVectorArray(FMemDC)^[FList90.Count - 3] := NullHmgVector;
        PVectorArray(FMemE4)^[FList90.Count - 3] := NullHmgVector;
        PVectorArray(FMemDC)^[FList90.Count - 2] := NullHmgVector;
        PVectorArray(FMemE4)^[FList90.Count - 2] := NullHmgVector;
        PVectorArray(FMemDC)^[FList90.Count - 1] := NullHmgVector;
        PVectorArray(FMemE4)^[FList90.Count - 1] := NullHmgVector;
      end;
      for I := FG.FVertexIndices.Count - 1 downto 0 do
      begin
        Cnt := 0;
        W := NullHmgVector;
        Ids := NullHmgVector;
        for J := 0 to BPV - 1 do
          with FVerticesBonesWeights^[VIdx^[I]]^[J] do
          begin
            if Weight = 0 then Break;
            W[J] := Weight;
            Ids[J] := BoneID;
            Cnt := Cnt + 1;
          end;
        PVectorArray(FMemDC)^[I] := W;
        PVectorArray(FMemE4)^[I] := Ids;
      end;
      if FMemE0 = nil then
        FMemE0 := AllocMem(FVertices.Count * SizeOf(TVector));
      if FMemE8 = nil then
        FMemE8 := AllocMem(FVertices.Count * SizeOf(TVector));
      for I := FVertices.Count - 1 downto 0 do
      begin
        Cnt := 0;
        W := NullHmgVector;
        Ids := NullHmgVector;
        for J := 0 to BPV - 1 do
          with FVerticesBonesWeights^[I]^[J] do
          begin
            if Weight = 0 then Break;
            W[J] := Weight;
            Ids[J] := BoneID;
            Cnt := Cnt + 1;
          end;
        PVectorArray(FMemE0)^[I] := W;
        PVectorArray(FMemE8)^[I] := Ids;
      end;
    end;
    VL := FVertices.List;
    NL := FNormals.List;
    WL := Sub_004F93D8.List;
    XL := Sub_004F93F0.List;
    TL := FTexCoords.List;
    EV := FList90.List;
    EN := FList94.List;
    EW := FList9C.List;
    EX := FListA0.List;
    ET := FList98.List;
    if FArraysDeclared then
    begin
      if not rci.ignoreMaterials then
      begin
        glEnableClientState($8074);
        glVertexPointer(3, $1406, 0, EV);
        glEnableClientState($8075);
        glNormalPointer($1406, 0, EN);
        glClientActiveTextureARB($84C0);
        glEnableClientState($8078);
        glTexCoordPointer(2, $1406, 12, ET);
        glClientActiveTextureARB(FSkinVertexCount + $84C0);
        glEnableClientState($8078);
        glTexCoordPointer(4, $1406, 0, FMemDC);
        glClientActiveTextureARB(FSkinBoneCount + $84C0);
        glEnableClientState($8078);
        glTexCoordPointer(4, $1406, 0, FMemE4);
        glClientActiveTextureARB(FPrimaryUV + $84C0);
        glTexCoordPointer(3, $1406, 12, EW);
        glEnableClientState($8078);
        glClientActiveTextureARB(FSecondaryUV + $84C0);
        glTexCoordPointer(3, $1406, 12, EX);
        glEnableClientState($8078);
        glClientActiveTextureARB($84C0);
        if GL_EXT_compiled_vertex_array then
          glLockArraysEXT(0, FList90.Count);
        glDrawArrays(4, 0, FList90.Count);
        if GL_EXT_compiled_vertex_array then
          glUnlockArraysEXT;
        glClientActiveTextureARB(FSecondaryUV + $84C0);
        glDisableClientState($8078);
        glClientActiveTextureARB(FPrimaryUV + $84C0);
        glDisableClientState($8078);
        glClientActiveTextureARB($84C0);
        glClientActiveTextureARB(FSkinBoneCount + $84C0);
        glDisableClientState($8078);
        glClientActiveTextureARB(FSkinVertexCount + $84C0);
        glDisableClientState($8078);
        glClientActiveTextureARB($84C0);
        glDisableClientState($8078);
        glDisableClientState($8075);
        glDisableClientState($8074);
      end
      else
      begin
        glEnableClientState($8074);
        glVertexPointer(3, $1406, 0, VL);
        glClientActiveTextureARB(FSkinVertexCount + $84C0);
        glEnableClientState($8078);
        glTexCoordPointer(4, $1406, 0, FMemE0);
        glClientActiveTextureARB(FSkinBoneCount + $84C0);
        glEnableClientState($8078);
        glTexCoordPointer(4, $1406, 0, FMemE8);
        glClientActiveTextureARB($84C0);
        if GL_EXT_compiled_vertex_array then
          glLockArraysEXT(0, FList80.Count);
        glDrawElements(4, FG.FVertexIndices.Count, $1405, VIdx);
        if GL_EXT_compiled_vertex_array then
          glUnlockArraysEXT;
        glClientActiveTextureARB(FSkinBoneCount + $84C0);
        glDisableClientState($8078);
        glClientActiveTextureARB(FSkinVertexCount + $84C0);
        glDisableClientState($8078);
        glClientActiveTextureARB($84C0);
        glDisableClientState($8074);
      end;
    end
    else
    begin
      glBegin(4);
      if not rci.ignoreMaterials then
        for I := 0 to FG.FVertexIndices.Count - 1 do
        begin
          glNormal3fv(@NL^[NIdx^[I]]);
          xglTexCoord2fv(@TL^[TIdx^[I]]);
          glVertex3fv(@VL^[VIdx^[I]]);
          glMultiTexCoord3fvARB(FPrimaryUV + $84C0, @WL^[VIdx^[I]]);
          glMultiTexCoord3fvARB(FSecondaryUV + $84C0, @XL^[VIdx^[I]]);
          Cnt := 0;
          W := NullHmgVector;
          Ids := NullHmgVector;
          for J := 0 to BPV - 1 do
            with FVerticesBonesWeights^[VIdx^[I]]^[J] do
            begin
              if Weight = 0 then Break;
              W[J] := Weight;
              Ids[J] := BoneID;
              Cnt := Cnt + 1;
            end;
          glMultiTexCoord4fvARB(FSkinVertexCount + $84C0, @W);
          glMultiTexCoord4fvARB(FSkinBoneCount + $84C0, @Ids);
        end
      else
        for I := 0 to FG.FVertexIndices.Count - 1 do
        begin
          glVertex3fv(@VL^[VIdx^[I]]);
          Cnt := 0;
          W := NullHmgVector;
          Ids := NullHmgVector;
          for J := 0 to BPV - 1 do
            with FVerticesBonesWeights^[VIdx^[I]]^[J] do
            begin
              if Weight = 0 then Break;
              W[J] := Weight;
              Ids[J] := BoneID;
              Cnt := Cnt + 1;
            end;
          glMultiTexCoord4fvARB(FSkinVertexCount + $84C0, @W);
          glMultiTexCoord4fvARB(FSkinBoneCount + $84C0, @Ids);
        end;
      glEnd;
    end;
    if FFieldBC then
      glEndList;
    FLastFrame := -1;
    FFieldF0 := -1;
    FFieldF4 := rci.ignoreMaterials;
    Inc(G008F5C84);
    Inc(G008F5C88, FSkeletonFrames.Count);
  end;
end;

{ 0x505458: as 0x4FF2F0 with the matrices of one skeleton frame; the skinned vertices are kept while the frame
  stays the same }
procedure TSkinnedMeshObject.Sub_00505458(Frame: Integer; M: PMatrix; AVertices, ANormals,
  ATexCoords: PAffineVectorArray; var ACount: Integer; var rci: TRenderContextInfo);
var
  NM: TMatrix;
  FG: TFGVertexNormalTexIndexList;
  I, J: Integer;
  SV, SN, V, N: PAffineVector;
  BM: PMatrixArray;
  VL, NL, TL: PAffineVectorArray;
  VIdx, NIdx, TIdx: PIntegerArray;
begin
  NM := M^;
  NM[3] := NullHmgPoint;
  FG := TFGVertexNormalTexIndexList(FFaceGroups.Sub_00509074(0));
  if FVertices.Count <> FList80.Count then
  begin
    FList80.Sub_004A95B4(FVertices.Count);
    FList84.Sub_004A95B4(FNormals.Count);
    FFieldF0 := -1;
  end;
  if rci.ignoreMaterials <> FFieldF4 then
    FLastFrame := -1;
  if FFieldF0 <> Frame then
  begin
    if not rci.ignoreMaterials then
    begin
      for I := FVertices.Count - 1 downto 0 do
      begin
        SV := @FList80.List^[I];
        SN := @FList84.List^[I];
        SV^ := NullVector;
        SN^ := NullVector;
        V := @FVertices.List^[I];
        N := @FNormals.List^[I];
        for J := 0 to FBonesPerVertex - 1 do
          with FVerticesBonesWeights^[I]^[J] do
          begin
            if PInteger(@Weight)^ = 0 then
              Break;
            BM := FSkeletonFrames.Sub_004F8404(BoneID).Sub_004F7CC8;
            Sub_004A2718(SV^, V^, BM^[Frame], Weight);
            Sub_004A26B4(SN^, N^, BM^[Frame], Weight);
          end;
      end;
    end
    else
      for I := FVertices.Count - 1 downto 0 do
      begin
        SV := @FList80.List^[I];
        SV^ := NullVector;
        V := @FVertices.List^[I];
        for J := 0 to FBonesPerVertex - 1 do
          with FVerticesBonesWeights^[I]^[J] do
          begin
            if PInteger(@Weight)^ = 0 then
              Break;
            BM := FSkeletonFrames.Sub_004F8404(BoneID).Sub_004F7CC8;
            Sub_004A2718(SV^, V^, BM^[Frame], Weight);
          end;
      end;
  end;
  VL := FList80.List;
  NL := FList84.List;
  TL := FTexCoords.List;
  VIdx := FG.FVertexIndices.List;
  if FG.FNormalIndices.Count > 0 then
    NIdx := FG.FNormalIndices.List
  else
    NIdx := VIdx;
  if FG.FTexCoordIndices.Count > 0 then
    TIdx := FG.FTexCoordIndices.List
  else
    TIdx := VIdx;
  if not rci.ignoreMaterials then
    for I := 0 to FG.FVertexIndices.Count - 1 do
    begin
      Sub_004A4A04(ANormals^[ACount], NL^[NIdx^[I]], NM);
      Sub_004A4964(AVertices^[ACount], VL^[VIdx^[I]], M^);
      ATexCoords^[ACount] := TL^[TIdx^[I]];
      Inc(ACount);
    end
  else
    for I := 0 to FG.FVertexIndices.Count - 1 do
    begin
      Sub_004A4964(AVertices^[ACount], VL^[VIdx^[I]], M^);
      Inc(ACount);
    end;
  FLastFrame := -1;
  FFieldF0 := Frame;
  FFieldF4 := rci.ignoreMaterials;
  Inc(G008F5C6C);
  Inc(G008F5C7C, FSkeletonFrames.Count);
end;

{ 0x505828: the bone matrices lerped between two frames, then the body of 0x4FF2F0 (inlined in the game) }
procedure TSkinnedMeshObject.Sub_00505828(Frame1, Frame2: Integer; Delta: Single; M: PMatrix; AVertices, ANormals,
  ATexCoords: PAffineVectorArray; var ACount: Integer; var rci: TRenderContextInfo);
var
  I: Integer;
begin
  if FBoneMatrices = nil then
    FBoneMatrices := AllocMem(FSkeletonFrames.Count shl 6);
  for I := FSkeletonFrames.Count - 1 downto 0 do
    FSkeletonFrames.Sub_004F83CC(@FBoneMatrices^[I], I, Frame1, Frame2, Delta);
  Sub_004FF2F0(M, AVertices, ANormals, ATexCoords, ACount, rci);
end;


{ ---------------------------------------------------------------- TVectorFile }

{ 0x5091C0 }
constructor TVectorFile.Create(AOwner: TPersistent);
begin
  inherited Create(AOwner);
  FDefaultModeValue := 1;
end;

{ 0x5091FC }
function TVectorFile.Sub_005091FC: TOSWBaseMesh;
begin
  Result := TOSWBaseMesh(GetOwner);
end;

{ 0x509210 }
procedure TVectorFile.Sub_00509210(Value: TMeshNormalsOrientation);
begin
  FNormalsOrientation := Value;
end;

{ ---------------------------------------------------------------- TOSWBaseMesh }

{ 0x509214 }
constructor TOSWBaseMesh.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FObjectStyle := FObjectStyle + [osDoesTemperWithColorsOrFaceWinding];
  if FMeshObjects = nil then
    FMeshObjects := TMeshObjectList.CreateOwned(Self);
  if FSkeleton = nil then
    FSkeleton := TSkeleton.CreateOwned(Self);
  FUseMeshMaterials := True;
  FAutoCentering := [];
  FField0225[0] := -1;
  FAutoScaling := TOSWCoordinates.Create(Self, XYZWHmgVector, csUnknown);
end;

{ 0x5092D0 }
destructor TOSWBaseMesh.Destroy;
begin
  FConnectivity.Free;
  Sub_00509C48;
  FSkeleton.Free;
  FMeshObjects.Free;
  FAutoScaling.Free;
  inherited Destroy;
end;

{ 0x509328 }
procedure TOSWBaseMesh.Assign(Source: TPersistent);
begin
  if Source is TOSWBaseMesh then
  begin
    FSkeleton.Sub_004F8DA8;
    FNormalsOrientation := TOSWBaseMesh(Source).FNormalsOrientation;
    FMaterialLibrary := TOSWBaseMesh(Source).FMaterialLibrary;
    FLightmapLibrary := TOSWBaseMesh(Source).FLightmapLibrary;
    FField0225[0] := TOSWBaseMesh(Source).FField0225[0];
    FUseMeshMaterials := TOSWBaseMesh(Source).FUseMeshMaterials;
    FOverlaySkeleton := TOSWBaseMesh(Source).FOverlaySkeleton;
    FIgnoreMissingTextures := TOSWBaseMesh(Source).FIgnoreMissingTextures;
    FAutoCentering := TOSWBaseMesh(Source).FAutoCentering;
    FAutoScaling.Assign(TOSWBaseMesh(Source).FAutoScaling);
    FSkeleton.Assign(TOSWBaseMesh(Source).FSkeleton);
    FSkeleton.FRootBones.Sub_004F85A8;
    FMeshObjects.Assign(TOSWBaseMesh(Source).FMeshObjects);
  end;
  inherited Assign(Source);
end;

{ 0x509408 }
procedure TOSWBaseMesh.Sub_00509408(const AFileName: String);
var
  Fs: TStream;
begin
  if AFileName = '' then
    Exit;
  Fs := Sub_004C32FC(AFileName, fmOpenRead + fmShareDenyWrite, False);
  try
    Sub_00509468(AFileName, Fs);
  finally
    Fs.Free;
  end;
end;

{ 0x509468 }
procedure TOSWBaseMesh.Sub_00509468(const AFileName: String; AStream: TStream);
var
  NewVectorFile: TVectorFile;
begin
  if AFileName = '' then
    Exit;
  Sub_00509C98.Clear;
  FSkeleton.Sub_004F8DA8;
  NewVectorFile := Sub_004F7094.Sub_004F722C(AFileName).Create(Self);
  try
    NewVectorFile.ResourceName := AFileName;
    Sub_00509AAC(NewVectorFile);
    if Assigned(FScene) then
      FScene.Sub_004CFEF4;
    try
      NewVectorFile.LoadFromStream(AStream);
    finally
      if Assigned(FScene) then
        FScene.Sub_004CFEF8;
    end;
  finally
    NewVectorFile.Free;
  end;
  Sub_00509B78;
  Sub_00509ABC;
  Sub_00509C08;
end;

{ 0x50956C }
procedure TOSWBaseMesh.Sub_0050956C(const AFileName: String);
var
  Fs: TStream;
begin
  if AFileName = '' then
    Exit;
  Fs := Sub_004C32FC(AFileName, $FFFF, False);  { the Delphi fmCreate }
  try
    Sub_005095CC(AFileName, Fs);
  finally
    Fs.Free;
  end;
end;

{ 0x5095CC }
procedure TOSWBaseMesh.Sub_005095CC(const AFileName: String; AStream: TStream);
var
  NewVectorFile: TVectorFile;
begin
  if AFileName = '' then
    Exit;
  NewVectorFile := Sub_004F7094.Sub_004F722C(AFileName).Create(Self);
  try
    NewVectorFile.ResourceName := AFileName;
    Sub_00509AAC(NewVectorFile);
    NewVectorFile.SaveToStream(AStream);
  finally
    NewVectorFile.Free;
  end;
end;

{ 0x509648 }
procedure TOSWBaseMesh.Sub_00509648(const AFileName: String);
var
  Fs: TStream;
begin
  if AFileName = '' then
    Exit;
  Fs := Sub_004C32FC(AFileName, fmOpenRead + fmShareDenyWrite, False);
  try
    Sub_005096A8(AFileName, Fs);
  finally
    Fs.Free;
  end;
end;

{ 0x5096A8 }
procedure TOSWBaseMesh.Sub_005096A8(const AFileName: String; AStream: TStream);
var
  NewVectorFile: TVectorFile;
begin
  if AFileName = '' then
    Exit;
  NewVectorFile := Sub_004F7094.Sub_004F722C(AFileName).Create(Self);
  NewVectorFile.ResourceName := AFileName;
  Sub_00509AAC(NewVectorFile);
  try
    if Assigned(FScene) then
      FScene.Sub_004CFEF4;
    NewVectorFile.LoadFromStream(AStream);
    if Assigned(FScene) then
      FScene.Sub_004CFEF8;
  finally
    NewVectorFile.Free;
  end;
  Sub_00509C08;
end;

{ 0x509758 }
procedure TOSWBaseMesh.Sub_00509758(var Min, Max: TAffineVector);
const
  BigValue: Single = 1E30;       { 0x8F5CB4 }
  SmallValue: Single = -1E30;    { 0x8F5CB8 }
var
  I, K: Integer;
  LMin, LMax: TAffineVector;
begin
  Sub_004A2188(Min, BigValue, BigValue, BigValue);
  Sub_004A2188(Max, SmallValue, SmallValue, SmallValue);
  for I := 0 to Sub_00509C98.Count - 1 do
  begin
    Sub_00509C98.Sub_004FB2F0(I).Sub_004F74D4(LMin, LMax);
    for K := 0 to 2 do
    begin
      if LMin[K] < Min[K] then
        Min[K] := LMin[K];
      if LMax[K] > Max[K] then
        Max[K] := LMax[K];
    end;
  end;
end;

{ 0x509834 }
procedure TOSWBaseMesh.Sub_00509834(var Result_: TAffineVector);
var
  I, Nb: Integer;
begin
  Result_ := NullVector;
  Nb := 0;
  for I := 0 to Sub_00509C98.Count - 1 do
    Sub_00509C98.Sub_004FB2F0(I).Sub_004F7514(Result_, Nb);
  if Nb > 0 then
    Sub_004A35D4(Result_, 1 / Nb);
end;

{ 0x5098C4 }
procedure TOSWBaseMesh.SetMaterialLibrary(Value: TOSWMaterialLibrary);
begin
  if FMaterialLibrary = Value then
    Exit;
  if FField0465 then
    Sub_00509C48;
  if FMaterialLibrary <> nil then
  begin
    Sub_004C99A8;
    Sub_00890844(FMaterialLibrary, Self);
  end;
  FMaterialLibrary := Value;
  if FMaterialLibrary <> nil then
    FMaterialLibrary.FreeNotification(Self);
  Sub_004CB85C;
end;

{ 0x509920 }
procedure TOSWBaseMesh.SetLightmapLibrary(Value: TOSWMaterialLibrary);
begin
  if FLightmapLibrary = Value then
    Exit;
  if FLightmapLibrary <> nil then
  begin
    Sub_004C99A8;
    Sub_00890844(FLightmapLibrary, Self);
  end;
  FLightmapLibrary := Value;
  if FLightmapLibrary <> nil then
    FLightmapLibrary.FreeNotification(Self);
  Sub_004CB85C;
end;

{ 0x509968 }
procedure TOSWBaseMesh.SetNormalsOrientation(Value: TMeshNormalsOrientation);
begin
  if Value <> FNormalsOrientation then
  begin
    FNormalsOrientation := Value;
    Sub_004CB85C;
  end;
end;

{ 0x509980 }
procedure TOSWBaseMesh.Notification(AComponent: TComponent; Operation: TOperation);
begin
  if Operation = opRemove then
  begin
    if AComponent = FMaterialLibrary then
      SetMaterialLibrary(nil)
    else if AComponent = FLightmapLibrary then
      SetLightmapLibrary(nil);
  end;
  inherited Notification(AComponent, Operation);
end;

{ 0x5099C4 }
function TOSWBaseMesh.Sub_004CA690: TVector;
var
  DMin, DMax: TAffineVector;
begin
  if FField0225[0] < 0 then
  begin
    Sub_00509C98.Sub_004FB2F8(DMin, DMax);
    FField0225[0] := Sub_004A6C14(Abs(DMin[0]), Abs(DMax[0]));
    FField0225[1] := Sub_004A6C14(Abs(DMin[1]), Abs(DMax[1]));
    FField0225[2] := Sub_004A6C14(Abs(DMin[2]), Abs(DMax[2]));
  end;
  Sub_004A229C(Result, FField0225);
end;

{ 0x509A80 }
procedure TOSWBaseMesh.Sub_004C99A8;
begin
  if Assigned(FMaterialLibrary) then
    FMaterialLibrary.Sub_004F0E78;
  if Assigned(FLightmapLibrary) then
    FLightmapLibrary.Sub_004F0E78;
  inherited Sub_004C99A8;
end;

{ 0x509AAC }
procedure TOSWBaseMesh.Sub_00509AAC(AFile: TVectorFile);
begin
  AFile.NormalsOrientation := FNormalsOrientation;
end;

{ 0x509ABC }
procedure TOSWBaseMesh.Sub_00509ABC;
var
  Delta, Min, Max: TAffineVector;
  C: TAffineVector;
begin
  if macUseBarycenter in FAutoCentering then
  begin
    Sub_00509834(C);
    Delta := Sub_004A3564(C);
  end
  else
  begin
    Sub_00509758(Min, Max);
    if macCenterX in FAutoCentering then
      Delta[0] := (Min[0] + Max[0]) * -0.5
    else
      Delta[0] := 0;
    if macCenterY in FAutoCentering then
      Delta[1] := (Min[1] + Max[1]) * -0.5
    else
      Delta[1] := 0;
    if macCenterZ in FAutoCentering then
      Delta[2] := (Min[2] + Max[2]) * -0.5
    else
      Delta[2] := 0;
  end;
  Sub_00509C98.Sub_004FB3C4(Delta);
end;

{ 0x509B78 }
procedure TOSWBaseMesh.Sub_00509B78;
var
  I: Integer;
  Scale: TAffineVector;
begin
  if (FAutoScaling.FCoords[0] <> 1) or (FAutoScaling.FCoords[1] <> 1) or (FAutoScaling.FCoords[2] <> 1) then
  begin
    Sub_004A22F4(Scale, FAutoScaling.FCoords[0], FAutoScaling.FCoords[1], FAutoScaling.FCoords[2]);
    for I := 0 to Sub_00509C98.Count - 1 do
      Sub_00509C98.Sub_004FB2F0(I).FVertices.Sub_004AA0B4(Scale);
  end;
end;

{ 0x509C08 }
procedure TOSWBaseMesh.Sub_00509C08;
begin
  Sub_004CB85C;
end;

{ 0x509C14 }
procedure TOSWBaseMesh.Sub_00509C14;
begin
  if FField0465 then
    Sub_00509C48;
  Sub_00509C98.Sub_004FAD58(FMaterialLibrary);
  FField0465 := True;
end;

{ 0x509C48 }
procedure TOSWBaseMesh.Sub_00509C48;
begin
  if not FField0465 then
    Exit;
  Sub_00509C98.Sub_004FAD84;
  FField0465 := False;
end;

{ 0x509C6C PrepareBuildList }
procedure TOSWBaseMesh.Sub_00509C6C(var rci: TRenderContextInfo);
begin
  Sub_00509C98.Sub_004FADA8(rci);
  if FLightmapLibrary = nil then
    Exit;
  FLightmapLibrary.FMaterials.Sub_004F0DC8;
end;

{ 0x509C98 }
function TOSWBaseMesh.Sub_00509C98: TMeshObjectList;
begin
  Result := FMeshObjects;
end;

{ 0x509CA0 }
procedure TOSWBaseMesh.Sub_00509CA0(Source: TPersistent);
begin
  FMeshObjects.Assign(Source);
end;

{ 0x509CAC }
procedure TOSWBaseMesh.SetUseMeshMaterials(Value: Boolean);
begin
  if Value <> FUseMeshMaterials then
  begin
    FUseMeshMaterials := Value;
    if FField0465 and (not Value) then
      Sub_00509C48;
    Sub_004CB85C;
  end;
end;

{ 0x509CE0 }
procedure TOSWBaseMesh.Sub_004C9A0C(var rci: TRenderContextInfo);
begin
  Sub_00509C98.Sub_004FADDC(rci);
end;

{ 0x509CFC }
procedure TOSWBaseMesh.Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean);
begin
  if FLightmapLibrary <> nil then
    Sub_004BE9E8;
  if ARenderSelf then
  begin
    if FNormalsOrientation = mnoInvert then
      rci.GLStates.Sub_0088F970;
    if not rci.ignoreMaterials then
    begin
      if FUseMeshMaterials and (FMaterialLibrary <> nil) then
      begin
        rci.materialLibrary := FMaterialLibrary;
        if not FField0465 then
          Sub_00509C14;
      end
      else
        rci.materialLibrary := nil;
      if FLightmapLibrary <> nil then
        rci.lightmapLibrary := FLightmapLibrary
      else
        rci.lightmapLibrary := nil;
      if rci.amalgamating or not (Sub_004C998C or (osDirectDraw in FObjectStyle)) then
        Sub_00509C6C(rci);
      Material.Sub_004EF810(rci);
      repeat
        if (osDirectDraw in FObjectStyle) or rci.amalgamating then
          Sub_004C9A0C(rci)
        else
          glCallList(Sub_004C9928(rci));
      until not Material.Sub_004EFAFC(rci);
      rci.materialLibrary := nil;
    end
    else
    begin
      if (osDirectDraw in FObjectStyle) or rci.amalgamating then
        Sub_004C9A0C(rci)
      else
        glCallList(Sub_004C9928(rci));
    end;
    if FNormalsOrientation <> mnoDefault then
      rci.GLStates.Sub_0088F970;
  end;
  if FLightmapLibrary <> nil then
    Sub_004BE9F0;
  if ARenderChildren and (Sub_004C9D90 > 0) then
    Sub_004CBFB4(0, Sub_004C9D90 - 1, rci);
end;

{ 0x509E78 }
procedure TOSWBaseMesh.Sub_004CB85C;
begin
  FField0225[0] := -1;
  Sub_00509C48;
  Sub_00509C98.Sub_004FB560;
  inherited Sub_004CB85C;
end;

{ 0x509EA4 }
function TOSWBaseMesh.Sub_004CA8F4(const RayStart, RayVector: TVector; IntersectPoint: PVector;
  IntersectNormal: PVector): Boolean;
var
  I: Integer;
  Tris: TAffineVectorList;
  LocRayStart, LocRayVector, IPoint, INormal: TVector;
  D, MinD: Single;
begin
  Tris := Sub_00509C98.Sub_004FB3F0(nil, nil);
  try
    Sub_004A229C(LocRayStart, Sub_004CA4D8(RayStart));
    Sub_004A229C(LocRayVector, Sub_004CA4D8(RayVector));
    MinD := -1;
    I := 0;
    while I < Tris.Count do
    begin
      if Sub_004A758C(LocRayStart, LocRayVector, Tris.List^[I], Tris.List^[I + 1], Tris.List^[I + 2],
        @IPoint, @INormal) then
      begin
        D := Sub_004A396C(LocRayStart, IPoint);
        if (D < MinD) or (MinD < 0) then
        begin
          MinD := D;
          if IntersectPoint <> nil then
            IntersectPoint^ := IPoint;
          if IntersectNormal <> nil then
            IntersectNormal^ := INormal;
        end;
      end;
      Inc(I, 3);
    end;
  finally
    Tris.Free;
  end;
  Result := MinD >= 0;
  if Result then
  begin
    if IntersectPoint <> nil then
      Sub_004A229C(IntersectPoint^, Sub_004CA518(IntersectPoint^));
    if IntersectNormal <> nil then
    begin
      Sub_004A229C(IntersectNormal^, Sub_004CA518(IntersectNormal^));
      if FNormalsOrientation = mnoInvert then
        Sub_004A35B4(IntersectNormal^);
    end;
  end;
end;

{ 0x50A048 }
function TOSWBaseMesh.Sub_004CA980(const SilhouetteParameters: TOSWSilhouetteParameters): TOSWSilhouette;
var
  Connectivity: TOSWBaseMeshConnectivity;
begin
  Result := nil;
  if Assigned(FConnectivity) then
    TBaseConnectivity(FConnectivity).CreateSilhouette(SilhouetteParameters, Result, True)
  else
  begin
    Connectivity := TOSWBaseMeshConnectivity.Sub_004F5534(Self);
    try
      Connectivity.CreateSilhouette(SilhouetteParameters, Result, True);
    finally
      Connectivity.Free;
    end;
  end;
end;

const
  { 0x8F5CBC (not read by the game; finalized with the unit) }
  cMeshObjectKinds: array[0..1] of AnsiString = ('morph', 'skeleton');

initialization

finalization
  { 0x50A0EC }
  vVectorFileFormats.Free;
  G00902EEC.Free;

end.
