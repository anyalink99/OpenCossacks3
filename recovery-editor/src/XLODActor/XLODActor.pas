unit XLODActor;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWVectorTypes, OSWGeometry, OSWPersistentClasses, OSWSerializer, OSWTexture, XLightShader,
  OSWVectorFileObjects, OSWImposter, OSWOctree, XShaderLOD, XBaseActor, XMeshObjectsLibrary;

type
  TXLODActorItem = class;
  TXLODActorCollection = class;
  TXLODActor = class;

  TXLODActorItem = class(TObject)
  public
    FOwner: TXLODActorCollection;
    FIndex: Integer;
    FFileName: string;
    Dimensions: TVector;
    FDimensionsValid: Boolean;
    Minimum: TAffineVector;
    Maximum: TAffineVector;
    FBoundsValid: Boolean;
    Center: TAffineVector;
    FCenterValid: Boolean;
    FDistanceMin: Single;
    FDistanceMin2: Single;
    FDistanceMax: Single;
    FDistanceMax2: Single;
    FMeshData: TXMeshObjectsData;
    FMeshDataOwned: Boolean;
    FFrameScale: Integer;
    FTangentSpace: Boolean;
    FTangentSpaceFake: Boolean;
    FBinormalsTexCoordIndex: Integer;
    FTangentsTexCoordIndex: Integer;
    FWeightsTexCoordIndex: Integer;
    FMatIndicesTexCoordIndex: Integer;
    FTangentSpaceFileName: string;
    FShaderLODFallback: Boolean;
    FFrameInterpolation: TActorFrameInterpolation;
    constructor Create(P0: TXLODActorCollection); // @00574A1C
    destructor Destroy; override; // @00574ACC
    procedure SetDistanceMin(Value: Single); // @00574B00
    procedure SetDistanceMax(Value: Single); // @00574B28
    procedure Assign(ALODActorItem: TXLODActorItem);
    procedure ClearHandleList;
    procedure DestroyHandleList; // @00574B50
    function AxisAlignedDimensionsUnscaled: TVector; // @00574B64
    procedure CalculateExtents; // @00574BFC
    procedure GetExtents(var AMin, AMax: TAffineVector); // @00574E78
    procedure GetExtentsFrame(Frame: Integer; var AMin, AMax: TAffineVector); // @00574EA8
    function GetMinExtent: TAffineVector;
    function GetMaxExtent: TAffineVector; // @00574FF8
    function GetBarycenter: TAffineVector; // @00575020
    procedure LoadFromFile(const AFileName: string); // @005750C4
    procedure LoadFromStream(const AFileName: string; AStream: TStream); // @00575128
    procedure AddFromFile(const S: string);
    procedure AddFromStream(const S: string; Stream: TStream);
    procedure SaveToFile(const S: string);
    procedure SaveToStream(const S: string; Stream: TStream);
    procedure DeleteMorphTarget(Index: Integer);
    function GetFirstMorphAbleMeshObject: TMorphableMeshObject; // @00575450
    procedure StructureChanged; // @005754A4
    function RayCastIntersect(const RayStart, RayVector: TVector; IntersectPoint, IntersectNormal: PVector): Boolean; // @005754BC
    function OwnerBaseMesh: TOSWBaseMesh; // @00575674
    property MaxExtent: TAffineVector read GetMaxExtent;
    property Barycenter: TAffineVector read GetBarycenter;
    property FirstMorphAbleMeshObject: TMorphableMeshObject read GetFirstMorphAbleMeshObject;
    property BinormalsTexCoordIndex: Integer read FBinormalsTexCoordIndex write FBinormalsTexCoordIndex;
    property BoundsValid: Boolean read FBoundsValid write FBoundsValid;
    property CenterValid: Boolean read FCenterValid write FCenterValid;
    property DimensionsValid: Boolean read FDimensionsValid write FDimensionsValid;
    property DistanceMax: Single read FDistanceMax write SetDistanceMax;
    property DistanceMax2: Single read FDistanceMax2 write FDistanceMax2;
    property DistanceMin: Single read FDistanceMin write SetDistanceMin;
    property DistanceMin2: Single read FDistanceMin2 write FDistanceMin2;
    property FileName: string read FFileName write FFileName;
    property FrameInterpolation: TActorFrameInterpolation read FFrameInterpolation write FFrameInterpolation;
    property FrameScale: Integer read FFrameScale write FFrameScale;
    property Index: Integer read FIndex write FIndex;
    property MatIndicesTexCoordIndex: Integer read FMatIndicesTexCoordIndex write FMatIndicesTexCoordIndex;
    property MeshData: TXMeshObjectsData read FMeshData write FMeshData;
    property MeshDataOwned: Boolean read FMeshDataOwned write FMeshDataOwned;
    property Owner: TXLODActorCollection read FOwner write FOwner;
    property ScaleFrames: Integer read FFrameScale write FFrameScale;
    property ShaderLODFallback: Boolean read FShaderLODFallback write FShaderLODFallback;
    property TangentSpace: Boolean read FTangentSpace write FTangentSpace;
    property TangentSpaceFake: Boolean read FTangentSpaceFake write FTangentSpaceFake;
    property TangentSpaceFileName: string read FTangentSpaceFileName write FTangentSpaceFileName;
    property TangentsTexCoordIndex: Integer read FTangentsTexCoordIndex write FTangentsTexCoordIndex;
    property WeightsTexCoordIndex: Integer read FWeightsTexCoordIndex write FWeightsTexCoordIndex;
  end;

  TXLODActorCollection = class(TObject)
  public
    FOwner: TXLODActor;
    FName: string;
    FItems: TPersistentObjectList;
    FIndex: Integer;
    FOctree: TOctree;
    FPrepared: Boolean;
    FImposterBuilder: TOSWStaticImposterBuilder;
    FImpostored: Boolean;
    FImposterFrame: Integer;
    FCollisionMeshIndex: Integer;
    constructor Create(ALODActor: TXLODActor); // @0057567C
    destructor Destroy; override; // @005756D8
    function AddFromStruct(AParserStruct: TOSWParserStruct): Boolean;
    function LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; // @00575714
    function SaveToStruct(Node: TOSWParserStruct): Boolean; // @00575AC4
    procedure Assign(ALODActorCollection: TXLODActorCollection);
    procedure ClearLODList; // @005761A4
    procedure AssignLODList(AValue: TPersistentObjectList);
    function AddLOD: TXLODActorItem; // @005761F4
    procedure RemoveLOD(Index: Integer); // @00576220
    function GetLowerLOD(Index, Range: Integer): TXLODActorItem; // @00576268
    function GetLowerLODIndex(Index, Index2: Integer): Integer;
    function GetLOD(Index: Integer): TXLODActorItem; // @005762C8
    function GetLODByDistance(Value: Single): TXLODActorItem;
    function GetLODIndexByDistance(const Distance2: Single): Integer; // @005762E4
    function GetLODIndexMeshPoolByDistance(const Distance2: Single): Integer; // @00576320
    function GetLODEqualDistance(const DMin, DMax: Single): TXLODActorItem; // @0057636C
    function GetCountLOD: Integer; // @005763C0
    procedure RebuildLODListIndex; // @005763C8
    procedure ClearLODHandleList;
    procedure DestroyLODHandleList; // @005763F0
    function AxisAlignedDimensionsUnscaled: TVector; // @00576424
    procedure GetExtents(var AMin, AMax: TAffineVector); // @00576460
    procedure GetExtentsFrame(Frame: Integer; var AMin, AMax: TAffineVector); // @005764A8
    function GetBarycenter: TAffineVector;
    function RayCastIntersect(const RayStart, RayVector: TVector; IntersectPoint, IntersectNormal: PVector): Boolean; // @005764F8
    procedure SetLODListToStrings(Value: TStrings);
    procedure BuildOctree(TreeDepth: Integer); // @00576524
    procedure DestroyOctree; // @005765CC
    procedure DeleteMorphTarget(Index: Integer);
    procedure OctreeRaycastIntersectTriInfo(P0: TObject; P1, P2, P3, P4, P5: Integer); // @005765E0
    function OctreeRayCastIntersect(const RayStart, RayVector: TVector; IntersectPoint, IntersectNormal: PVector): Boolean; // @00576720
    function OctreePointInMesh(const V: TVector): Boolean;
    function OctreeTriangleIntersect(const V, V2, V3: TAffineVector): Boolean;
    procedure SetImpostored(Value: Boolean); // @0057693C
    property LowerLOD[Index: Integer; Range: Integer]: TXLODActorItem read GetLowerLOD;
    property LOD[Index: Integer]: TXLODActorItem read GetLOD;
    property LODIndexByDistance[const Distance2: Single]: Integer read GetLODIndexByDistance;
    property LODIndexMeshPoolByDistance[const Distance2: Single]: Integer read GetLODIndexMeshPoolByDistance;
    property LODEqualDistance[const DMin: Single; const DMax: Single]: TXLODActorItem read GetLODEqualDistance;
    property CountLOD: Integer read GetCountLOD;
    property CollisionMeshIndex: Integer read FCollisionMeshIndex write FCollisionMeshIndex;
    property Count: Integer read GetCountLOD;
    property ImposterBuilder: TOSWStaticImposterBuilder read FImposterBuilder write FImposterBuilder;
    property ImposterFrame: Integer read FImposterFrame write FImposterFrame;
    property Impostored: Boolean read FImpostored write SetImpostored;
    property Index: Integer read FIndex write FIndex;
    property Items: TPersistentObjectList read FItems write FItems;
    property Name: string read FName write FName;
    property Octree: TOctree read FOctree write FOctree;
    property Owner: TXLODActor read FOwner write FOwner;
    property Prepared: Boolean read FPrepared write FPrepared;
  end;

  TXLODActor = class(TXBaseActor)
  public
    FActors: TPersistentObjectList;
    FActorIndex: Integer;
    FLODIndex: Integer;
    FSqrDistanceToCamera: Single;
    FDistanceMax: Single;
    FDistanceMax2: Single;
    FCurrentItem: TXLODActorItem;
    FLibActorName: string;
    FFileNameTransformationFrameList: string;
    FMeshObjectsLibrary: TXMeshObjectsLibrary;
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
    FShaderLODList: TXShaderLODList;
    FShaderLODChecked: Boolean;
    FDynamicUniforms: TXDynamicUniforms;
    FAAGroup: Integer;
    FAAGroups: TPersistentObjectList;
    FLibItemOwner: TObject;
    FCustomExtents: Boolean;
    CustomExtentsMin: TAffineVector;
    CustomExtentsMax: TAffineVector;
    constructor Create(AOwner: TComponent); override; // @00576A98
    procedure PrepareBuildActorData; // @00576B78
    procedure CreateActorList; // @00576C5C
    procedure DestroyActorList;
    destructor Destroy; override; // @00576C88
    procedure Assign(Source: TPersistent); override; // @00576CE8
    procedure AddFromFile(const S: string);
    procedure AddFromStream(const S: string; Stream: TStream);
    procedure LoadFromFile(const AFileName: string); override; // @00576E90
    procedure LoadFromStream(const AFileName: string; AStream: TStream); override; // @00576EF4
    procedure AddTransformationFrameListFromFile(const S: string);
    procedure LoadTransformationFrameListFromFile(const AFileName: string); // @005785FC
    procedure SaveTransformationFrameListToFile(const S: string);
  protected
    procedure SaveToFile(const AFileName: string); override; // @00578664
  public
    procedure SaveToStream(const AFileName: string; AStream: TStream); override; // @005786C8
    function AxisAlignedDimensionsUnscaled: TVector; override; // @005791C8
    procedure GetExtents(const V, V2: TAffineVector);
    procedure PerformAutoCentering; override; // @005791F8
    procedure PerformAutoScaling; override; // @00579354
    procedure PrepareColorMaterial; // @00579448
    procedure DestroyHandle; override; // @0057964C
    function GetLODCount: Integer; // @00579684
    function GetActorCount: Integer; // @00579698
    procedure SetActorIndex(Value: Integer); // @005796AC
    function GetActorName: string; // @005796BC
    procedure SetActorName(const Value: string); // @005796EC
    procedure SetLODIndex(Value: Integer); // @00579734
    function AddActor: TXLODActorCollection; // @00579744
    procedure RemoveActor(Index: Integer); // @00579770
    procedure ClearActorList; // @005797B0
    procedure RebuildActorListIndex; // @005797F8
    function AddLOD(Index: Integer): TXLODActorItem;
    procedure RemoveLOD(Index, Index2: Integer); // @00579840
    procedure ClearLODList(Index: Integer);
    procedure RebuildLODListIndex(Index: Integer);
    function GetActorExists(Index: Integer): Boolean; // @00579878
    function GetLODExists(Actor, LOD: Integer): Boolean; // @00579894
    function GetCurrentLODActorCollection: TXLODActorCollection; // @005798CC
    function GetLowerCurrentLODActorItem(Index: Integer): TXLODActorItem;
    function GetLowerCurrentLODActorIndex(Index: Integer): Integer;
    procedure LowerCurrentLODActor(Range: Integer); // @005798F4
    function GetCurrentLODActorItem: TXLODActorItem; // @00579940
    function GetHandleList: TPersistentObjectList; override; // @00579994
    function GetMeshObjectsByIndex(Actor, LOD: Integer): TMeshObjectList; // @005799BC
    function GetMeshObjects: TMeshObjectList; override; // @005799F8
    function GetMeshObjectsData: TXMeshObjectsData; // @00579A20
    procedure SetDistanceMax(Value: Single); // @00579A40
    procedure SetMeshPoolMinDist(Value: Single); // @00579A70
    procedure SetMeshPoolMaxDist(Value: Single); // @00579AA0
    procedure SetMeshChildPoolMaxDist(Value: Single); // @00579AD0
    function GetActor(Index: Integer): TXLODActorCollection; overload; // @00579B00
    function GetActor(const AName: string): TXLODActorCollection; overload; // @00579B10
    function GetLOD(Actor, LOD: Integer): TXLODActorItem; // @00579B64
    procedure DoRender(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override; // @00579B78
    procedure DoLODRender(var rci: TRenderContextInfo); // @00579B80
    procedure DoRenderPrepare(var rci: TRenderContextInfo); // @00579C18
    procedure DoFullRenderPrepare(var rci: TRenderContextInfo); // @00579DBC
    procedure SetActorListToStrings(Value: TStrings);
    function RayCastIntersect(Actor: Integer; const RayStart, RayVector: TVector; IntersectPoint, IntersectNormal: PVector): Boolean; // @00579E9C
    procedure OctreeRaycastIntersectTriInfo(Actor, AValue, S0, IntersectPoint, IntersectNormal, S3: Integer); // @00579ECC
    function OctreeRayCastIntersect(Actor: Integer; const RayStart, RayVector: TVector; IntersectPoint, IntersectNormal: PVector): Boolean; // @00579F20
    procedure DeleteMorphTarget(Index: Integer);
    function RequestImposterFor(Actor: Integer; AMaterial: TOSWLibMaterial): TImposter; // @00579FC8
    procedure UnRequestImposterFor(Index: Integer; ALibMaterial: TOSWLibMaterial);
    procedure UnRequestImposter(AImposter: TImposter); // @0057A024
    function ImposterBoundingSphereRadius(AImposter: TObject): Single; // @0057A038
    procedure ImposterRender(var rci: TRenderContextInfo; AImposter: TObject); // @0057A074
    procedure BeginPoolRender(const AValue: TRenderContextInfo);
    procedure DoPoolRender(const AValue: TRenderContextInfo; const AValue2: TMatrix);
    procedure EndPoolRender(const AValue: TRenderContextInfo);
    procedure BeginPoolRenderDrawArrays(var rci: TRenderContextInfo; Count: Integer); // @0057A284
    procedure DoPoolRenderDrawArrays(var rci: TRenderContextInfo; var AValue: TMatrix); // @0057A3AC
    procedure EndPoolRenderDrawArrays(var rci: TRenderContextInfo); // @0057B084
    procedure GetMeshPoolDistim; // @0057B270
    procedure DoShaderLODTestGPU(AShader: TOSWShader); // @0057B4A4
    function ToString: string; override; // @0057B55C
    procedure DestroyImposterHandles; // @0057B5DC
    procedure PrepareDistanceMax; // @0057B63C
    procedure ResetCurrentLODActorItem; // @0057B6E8
    property LODCount: Integer read GetLODCount;
    property LODIndex: Integer read FLODIndex write SetLODIndex;
    property DirectLODIndex: Integer read FLODIndex write FLODIndex;
    property ActorCount: Integer read GetActorCount;
    property ActorIndex: Integer read FActorIndex write SetActorIndex;
    property DirectActorIndex: Integer read FActorIndex write FActorIndex;
    property ActorName: string read GetActorName write SetActorName;
    property SqrDistanceToCamera: Single read FSqrDistanceToCamera write FSqrDistanceToCamera;
    property DistanceMax: Single read FDistanceMax write SetDistanceMax;
    property DistanceMax2: Single read FDistanceMax2;
    property CurrentLODActorItem: TXLODActorItem read GetCurrentLODActorItem;
    property CurrentLODActorCollection: TXLODActorCollection read GetCurrentLODActorCollection;
    property LibActorName: string read FLibActorName write FLibActorName;
    property FileNameTransformationFrameList: string read FFileNameTransformationFrameList write FFileNameTransformationFrameList;
    property MeshObjectsLibrary: TXMeshObjectsLibrary read FMeshObjectsLibrary write FMeshObjectsLibrary;
    property HorizonRadiusFactor: Single read FHorizonRadiusFactor write FHorizonRadiusFactor;
    property SortID: Integer read FSortID write FSortID;
    property MeshPooled: Boolean read FMeshPooled write FMeshPooled;
    property MeshChildPooled: TXPoolOption read FMeshChildPooled write FMeshChildPooled;
    property MeshPoolMinDist: Single read FMeshPoolMinDist write SetMeshPoolMinDist;
    property MeshPoolMinDist2: Single read FMeshPoolMinDist2;
    property MeshPoolMaxDist: Single read FMeshPoolMaxDist write SetMeshPoolMaxDist;
    property MeshPoolMaxDist2: Single read FMeshPoolMaxDist2;
    property MeshPoolMinDistIM2: Single read FMeshPoolMinDistIM2;
    property MeshPoolMaxDistIM2: Single read FMeshPoolMaxDistIM2;
    property MeshChildPoolMaxDist: Single read FMeshChildPoolMaxDist write SetMeshChildPoolMaxDist;
    property MeshChildPoolMaxDist2: Single read FMeshChildPoolMaxDist2;
    property ShaderLODList: TXShaderLODList read FShaderLODList;
    property DynamicUniforms: TXDynamicUniforms read FDynamicUniforms;
    property AAGroup: Integer read FAAGroup write FAAGroup;
    property AAGroups: TPersistentObjectList read FAAGroups;
    property LibItemOwner: TObject read FLibItemOwner write FLibItemOwner;
    property ActorExists[Index: Integer]: Boolean read GetActorExists;
    property LODExists[Actor: Integer; LOD: Integer]: Boolean read GetLODExists;
    property MeshObjectsByIndex[Actor: Integer; LOD: Integer]: TMeshObjectList read GetMeshObjectsByIndex;
    property MeshObjectsData: TXMeshObjectsData read GetMeshObjectsData;
    property LOD[Actor: Integer; LOD: Integer]: TXLODActorItem read GetLOD;
    property Actors: TPersistentObjectList read FActors write FActors;
    property CurrentItem: TXLODActorItem read GetCurrentLODActorItem write FCurrentItem;
    property CustomExtents: Boolean read FCustomExtents write FCustomExtents;
    property ShaderLODChecked: Boolean read FShaderLODChecked write FShaderLODChecked;
  end;

var
  ctImposterOptions: array[TImposterOption] of string; // @00A2A478

function GetCurrentDrawMeshObjectsData: TXMeshObjectsData; // @00574A14

implementation

uses
  OSWScene, XConst, OSWMisc, XTypes, OSWApplicationFileIO, debug, OSWOpenGL, OSWXOpenGL;

function GetCurrentDrawMeshObjectsData: TXMeshObjectsData; {@00574A14}
begin
end;

constructor TXLODActorItem.Create(P0: TXLODActorCollection); {@00574A1C}
begin
end;

destructor TXLODActorItem.Destroy; {@00574ACC}
begin
end;

procedure TXLODActorItem.SetDistanceMin(Value: Single); {@00574B00}
begin
end;

procedure TXLODActorItem.SetDistanceMax(Value: Single); {@00574B28}
begin
end;

procedure TXLODActorItem.DestroyHandleList; {@00574B50}
begin
end;

function TXLODActorItem.AxisAlignedDimensionsUnscaled: TVector; {@00574B64}
begin
end;

procedure TXLODActorItem.CalculateExtents; {@00574BFC}
begin
end;

procedure TXLODActorItem.GetExtents(var AMin, AMax: TAffineVector); {@00574E78}
begin
end;

procedure TXLODActorItem.GetExtentsFrame(Frame: Integer; var AMin, AMax: TAffineVector); {@00574EA8}
begin
end;

function TXLODActorItem.GetMaxExtent: TAffineVector; {@00574FF8}
begin
end;

function TXLODActorItem.GetBarycenter: TAffineVector; {@00575020}
begin
end;

procedure TXLODActorItem.LoadFromFile(const AFileName: string); {@005750C4}
begin
end;

procedure TXLODActorItem.LoadFromStream(const AFileName: string; AStream: TStream); {@00575128}
begin
end;

function TXLODActorItem.GetFirstMorphAbleMeshObject: TMorphableMeshObject; {@00575450}
begin
end;

procedure TXLODActorItem.StructureChanged; {@005754A4}
begin
end;

function TXLODActorItem.RayCastIntersect(const RayStart, RayVector: TVector; IntersectPoint, IntersectNormal: PVector): Boolean; {@005754BC}
begin
end;

function TXLODActorItem.OwnerBaseMesh: TOSWBaseMesh; {@00575674}
begin
end;

constructor TXLODActorCollection.Create(ALODActor: TXLODActor); {@0057567C}
begin
end;

destructor TXLODActorCollection.Destroy; {@005756D8}
begin
end;

function TXLODActorCollection.LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean;
var
  S: string;
  DistanceMin, DistanceMax: Single;
  I, ScaleFrames: Integer;
  WeightsTexCoordIndex, TangentsTexCoordIndex, BinormalsTexCoordIndex, MatIndicesTexCoordIndex: Integer;
  TangentSpace, TangentSpaceFake: Boolean;
  Node: TOSWParserStruct;
  Item: TXLODActorItem;
begin
  Result := False;
  if AParserStruct <> nil then
  begin
    for I := 0 to AParserStruct.GetCount - 1 do
    begin
      Node := AParserStruct.GetChildByIndex(I);
      DistanceMin := 0;
      DistanceMax := 0;
      if not Node.DoAsSingle(DistanceMin, 'DistanceMin') or not Node.DoAsSingle(DistanceMax, 'DistanceMax') then
        Continue;
      DistanceMin := DistanceMin * vConstLODFactor;
      DistanceMax := DistanceMax * vConstLODFactor;
      Item := GetLODEqualDistance(DistanceMin, DistanceMax);
      if Item = nil then
      begin
        Item := AddLOD;
        Item.SetDistanceMin(DistanceMin);
        Item.SetDistanceMax(DistanceMax);
      end;
      ScaleFrames := 1;
      Node.DoAsInteger(ScaleFrames, 'ScaleFrames');
      Item.FFrameScale := ScaleFrames;
      S := '';
      Node.DoAsString(S, 'FrameInterpolation');
      Item.FFrameInterpolation := TActorFrameInterpolation(GetEnumByName(ctActorFrameInterpolation, S,
        Ord(Item.FFrameInterpolation)));
      TangentSpace := False;
      Node.DoAsBoolean(TangentSpace, 'TangentSpace');
      Item.FTangentSpace := TangentSpace;
      TangentSpaceFake := False;
      Node.DoAsBoolean(TangentSpaceFake, 'TangentSpaceFake');
      Item.FTangentSpaceFake := TangentSpaceFake;
      BinormalsTexCoordIndex := 1;
      Node.DoAsInteger(BinormalsTexCoordIndex, 'BinormalsTexCoordIndex');
      Item.FBinormalsTexCoordIndex := BinormalsTexCoordIndex;
      TangentsTexCoordIndex := 2;
      Node.DoAsInteger(TangentsTexCoordIndex, 'TangentsTexCoordIndex');
      Item.FTangentsTexCoordIndex := TangentsTexCoordIndex;
      WeightsTexCoordIndex := 4;
      Node.DoAsInteger(WeightsTexCoordIndex, 'WeightsTexCoordIndex');
      Item.FWeightsTexCoordIndex := WeightsTexCoordIndex;
      MatIndicesTexCoordIndex := 5;
      Node.DoAsInteger(MatIndicesTexCoordIndex, 'MatIndicesTexCoordIndex');
      Item.FMatIndicesTexCoordIndex := MatIndicesTexCoordIndex;
      S := '';
      Node.DoAsString(S, 'TangentSpaceFileName');
      Item.FTangentSpaceFileName := S;
      S := '';
      Node.DoAsString(S, 'MeshObjects.LoadFromFile');
      if FileStreamExists(S) then
        Item.LoadFromFile(S);
    end;
    FPrepared := False;
    Result := True;
  end;
end;

function TXLODActorCollection.SaveToStruct(Node: TOSWParserStruct): Boolean; {@00575AC4}
begin
end;

procedure TXLODActorCollection.ClearLODList; {@005761A4}
begin
end;

function TXLODActorCollection.AddLOD: TXLODActorItem; {@005761F4}
begin
end;

procedure TXLODActorCollection.RemoveLOD(Index: Integer);
begin
  if (Index >= 0) and (Index < FItems.Count) then
  begin
    if Index = 0 then
      DestroyOctree;
    FItems.Get(Index).Destroy;
    FItems.Delete(Index);
    RebuildLODListIndex;
    FPrepared := False;
  end;
end;

function TXLODActorCollection.GetLowerLOD(Index, Range: Integer): TXLODActorItem; {@00576268}
begin
end;

function TXLODActorCollection.GetLOD(Index: Integer): TXLODActorItem; {@005762C8}
begin
end;

function TXLODActorCollection.GetLODIndexByDistance(const Distance2: Single): Integer; {@005762E4}
begin
end;

function TXLODActorCollection.GetLODIndexMeshPoolByDistance(const Distance2: Single): Integer; {@00576320}
begin
end;

function TXLODActorCollection.GetLODEqualDistance(const DMin, DMax: Single): TXLODActorItem; {@0057636C}
begin
end;

function TXLODActorCollection.GetCountLOD: Integer; {@005763C0}
begin
end;

procedure TXLODActorCollection.RebuildLODListIndex;
var
  I: Integer;
begin
  for I := 0 to GetCountLOD - 1 do
    TXLODActorItem(FItems.List^[I]).FIndex := I;
end;

procedure TXLODActorCollection.DestroyLODHandleList; {@005763F0}
begin
end;

function TXLODActorCollection.AxisAlignedDimensionsUnscaled: TVector; {@00576424}
begin
end;

procedure TXLODActorCollection.GetExtents(var AMin, AMax: TAffineVector); {@00576460}
begin
end;

procedure TXLODActorCollection.GetExtentsFrame(Frame: Integer; var AMin, AMax: TAffineVector); {@005764A8}
begin
end;

function TXLODActorCollection.RayCastIntersect(const RayStart, RayVector: TVector; IntersectPoint, IntersectNormal: PVector): Boolean; {@005764F8}
begin
end;

procedure TXLODActorCollection.BuildOctree(TreeDepth: Integer); {@00576524}
begin
end;

procedure TXLODActorCollection.DestroyOctree; {@005765CC}
begin
end;

procedure TXLODActorCollection.OctreeRaycastIntersectTriInfo(P0: TObject; P1, P2, P3, P4, P5: Integer); {@005765E0}
begin
end;

function TXLODActorCollection.OctreeRayCastIntersect(const RayStart, RayVector: TVector; IntersectPoint, IntersectNormal: PVector): Boolean; {@00576720}
begin
end;

procedure TXLODActorCollection.SetImpostored(Value: Boolean);
begin
  if Value <> FImpostored then
    if Value then
    begin
      FImpostored := True;
      FImposterFrame := 0;
      if FImposterBuilder <> nil then
      begin
        FImposterBuilder.CleanImposterRegister;
        FImposterBuilder.Free;
        FImposterBuilder := nil;
      end;
      FImposterBuilder := TOSWStaticImposterBuilder.Create(FOwner);
      FImposterBuilder.PixelBuffer := FOwner.FMeshObjectsLibrary.FPixelBuffer;
      FImposterBuilder.SampleSize := 64;
      FImposterBuilder.SamplingRatioBias := 1.5;
      if FImposterBuilder.Coronas.Count > 0 then
      begin
        FImposterBuilder.Coronas.GetItems(0).Elevation := 0;
        FImposterBuilder.Coronas.GetItems(0).Samples := 8;
      end;
      FImposterBuilder.Lighting := siblLocalLighting;
      FImposterBuilder.SamplesAlphaScale := 1;
      FImposterBuilder.BackColor.FColor := clrTransparent;
      FImposterBuilder.BuildOffset.SetDirectAffine(NullVector);
      FImposterBuilder.ImposterOptions := [impoAlphaTest, impoRotated];
      FImposterBuilder.ImposterReference := irCenter;
      FImposterBuilder.AlphaTreshold := 0.3;
      FImposterBuilder.Compression := tcNone;
      FImposterBuilder.MagFilter := maLinear;
      FImposterBuilder.MinFilter := miLinear;
      FImposterBuilder.MinDistance := 0;
      FImposterBuilder.MinDistance := FImposterBuilder.MinDistance * vConstLODFactor;
    end
    else
    begin
      FImpostored := False;
      if FImposterBuilder <> nil then
      begin
        FImposterBuilder.CleanImposterRegister;
        FImposterBuilder.Free;
        FImposterBuilder := nil;
      end;
    end;
end;

constructor TXLODActor.Create(AOwner: TComponent); {@00576A98}
begin
end;

procedure TXLODActor.PrepareBuildActorData; {@00576B78}
begin
end;

procedure TXLODActor.CreateActorList; {@00576C5C}
begin
end;

destructor TXLODActor.Destroy; {@00576C88}
begin
end;

procedure TXLODActor.Assign(Source: TPersistent); {@00576CE8}
begin
end;

procedure TXLODActor.LoadFromFile(const AFileName: string); {@00576E90}
begin
end;

procedure TXLODActor.LoadFromStream(const AFileName: string; AStream: TStream);
var
  Doc: TOSWParserEx;
  LN, Child, Cor, Section: TOSWParserStruct;
  LODIdx, ActorIdx, CurFrame: Integer;
  CurDelta: Single;
  StartFr, EndFr: Integer;
  S1, S2: string;
  O1: TMeshAutoCenterings;
  O2: TXActorOptions;
  O3: TXBaseActorRenderOptimizeOptions;
  O4: TOSWObjectStyles;
  F: Single;
  S: string;
  B: Boolean;
  I, J: Integer;
  Opts: TImposterOptions;
  V4: TVector;
  V3: TAffineVector;
  Node, P1: TOSWParserStruct;
  Item: TXLODActorCollection;
begin
  if AFileName <> '' then
  begin
    ClearActorList;
    PrepareMesh;
    PrepareBuildActorData;
    S1 := '';
    S2 := '';
    FFileNameTransformationFrameList := '';
    Doc := TOSWParserEx.Create;
    Doc.LoadFromStream(AStream);
    Node := Doc.GetSection(0);
    if Node <> nil then
    begin
      F := 1;
      Node.DoAsSingle(F, 'HorizonRadiusFactor');
      FHorizonRadiusFactor := F;
      I := 0;
      Node.DoAsInteger(I, 'SortID');
      FSortID := I;
      B := False;
      Node.DoAsBoolean(B, 'CustomExtents');
      FCustomExtents := B;
      if FCustomExtents then
      begin
        SetVector(V3, -0.5, -0.5, -0.5);
        Node.DoAsAffineVector(V3, 'CustomExtentsMin', 3);
        CustomExtentsMin := V3;
        SetVector(V3, 0.5, 0.5, 0.5);
        Node.DoAsAffineVector(V3, 'CustomExtentsMax', 3);
        CustomExtentsMax := V3;
      end;
      B := False;
      Node.DoAsBoolean(B, 'MeshPooled');
      FMeshPooled := B;
      S := '';
      Node.DoAsString(S, 'MeshChildPooled');
      FMeshChildPooled := TXPoolOption(GetEnumByName(ctXPoolOption, S, Ord(FMeshChildPooled)));
      F := 0;
      Node.DoAsSingle(F, 'MeshPoolMinDist');
      SetMeshPoolMinDist(F);
      F := 0;
      Node.DoAsSingle(F, 'MeshPoolMaxDist');
      SetMeshPoolMaxDist(F);
      F := 0;
      Node.DoAsSingle(F, 'MeshChildPoolMaxDist');
      SetMeshChildPoolMaxDist(F);
      SetMeshPoolMinDist(FMeshPoolMinDist * vConstLODFactor);
      SetMeshPoolMaxDist(FMeshPoolMaxDist * vConstLODFactor);
      SetMeshChildPoolMaxDist(FMeshChildPoolMaxDist * vConstLODFactor);
      FShaderLODChecked := False;
      FShaderLODList.Clear;
      if Node.GetChild('MatPooled') = nil then
        FShaderLODList.LoadFromStruct(Node.GetChild('ShaderLODList'))
      else
      begin
        B := False;
        Node.DoAsBoolean(B, 'MatPooled');
        FShaderLODList.Enabled := B;
        S := '';
        Node.DoAsString(S, 'MatChildPooled');
        FShaderLODList.ChildPooled := GetEnumByName(ctXPoolOption, S,
          FShaderLODList.ChildPooled);
        if FShaderLODList.Enabled then
        begin
          FShaderLODList.Add;
          F := 0;
          Node.DoAsSingle(F, 'MatPoolMinDist');
          FShaderLODList.Get(0).MinDist := F;
          FShaderLODList.Get(0).MinDistIM := F;
          F := 0;
          Node.DoAsSingle(F, 'MatPoolMaxDist');
          FShaderLODList.Get(0).MaxDist := F;
          FShaderLODList.Get(0).MaxDistIM := F;
          FShaderLODList.Get(0).MinDist := FShaderLODList.Get(0).FMinDist * vConstLODFactor;
          FShaderLODList.Get(0).MinDistIM := FShaderLODList.Get(0).FMinDistIM * vConstLODFactor;
          FShaderLODList.Get(0).MaxDist := FShaderLODList.Get(0).FMaxDist * vConstLODFactor;
          FShaderLODList.Get(0).MaxDistIM := FShaderLODList.Get(0).FMaxDistIM * vConstLODFactor;
          FShaderLODList.Get(0).ShaderID := -1;
          FShaderLODList.Get(0).ShaderIDIM := -2;
        end;
        F := 0;
        Node.DoAsSingle(F, 'MatChildPoolMaxDist');
        FShaderLODList.ChildPoolMax := F;
        FShaderLODList.ChildPoolMax := FShaderLODList.ChildPoolMax * vConstLODFactor;
        FShaderLODList.CalcMinmax;
      end;
      FDynamicUniforms.LoadFromStruct(Node.GetChild('DynamicUniforms'));
      F := 100;
      Node.DoAsSingle(F, 'DistanceMax');
      SetDistanceMax(F);
      SetDistanceMax(FDistanceMax * vConstLODFactor);
      F := 0;
      Node.DoAsSingle(F, 'RollAngle');
      RollAngle := F;
      F := 0;
      Node.DoAsSingle(F, 'PitchAngle');
      PitchAngle := F;
      F := 0;
      Node.DoAsSingle(F, 'TurnAngle');
      TurnAngle := F;
      B := False;
      Node.DoAsBoolean(B, 'ShowAxes');
      ShowAxes := B;
      I := 0;
      Node.DoAsInteger(I, 'Tag');
      Tag := I;
      F := 0;
      Node.DoAsSingle(F, 'TagFloat');
      TagFloat := F;
      TagFloat := TagFloat * vConstLODFactor;
      S := '';
      Node.DoAsString(S, 'VisibilityCulling');
      VisibilityCulling := TOSWVisibilityCulling(GetEnumByName(ctOSWVisibilityCulling, S,
        Ord(VisibilityCulling)));
      B := False;
      Node.DoAsBoolean(B, 'Visible');
      Visible := B;
      S := '';
      Node.DoAsString(S, 'NormalsOrientation');
      NormalsOrientation := TMeshNormalsOrientation(GetEnumByName(ctMeshNormalsOrientation, S, Ord(FNormalsOrientation)));
      S := '';
      Node.DoAsString(S, 'ObjectsSorting');
      ObjectsSorting := TOSWObjectsSorting(GetEnumByName(ctOSWObjectsSorting, S, Ord(ObjectsSorting)));
      S := '';
      Node.DoAsString(S, 'AnimationMode');
      FAnimationMode := TActorAnimationMode(GetEnumByName(cActorAnimationMode, S, Ord(FAnimationMode)));
      I := 0;
      Node.DoAsInteger(I, 'CurrentFrame');
      CurFrame := I;
      F := 0;
      Node.DoAsSingle(F, 'CurrentFrameDelta');
      CurDelta := F;
      I := 0;
      Node.DoAsInteger(I, 'StartFrame');
      StartFr := I;
      I := 0;
      Node.DoAsInteger(I, 'EndFrame');
      EndFr := I;
      S := '';
      Node.DoAsString(S, 'FrameInterpolation');
      FFrameInterpolation := TActorFrameInterpolation(GetEnumByName(ctActorFrameInterpolation, S,
        Ord(FFrameInterpolation)));
      I := 100;
      Node.DoAsInteger(I, 'Interval');
      FInterval := I;
      FOrignInterval := I;
      S := '';
      Node.DoAsString(S, 'Reference');
      FReference := TActorAnimationReference(GetEnumByName(ctActorAnimationReference, S, Ord(FReference)));
      B := False;
      Node.DoAsBoolean(B, 'UseMeshMaterials');
      UseMeshMaterials := B;
      B := True;
      Node.DoAsBoolean(B, 'IgnoreMissingTextures');
      FIgnoreMissingTextures := B;
      I := 0;
      Node.DoAsInteger(I, 'LODIndex');
      LODIdx := I;
      I := 0;
      Node.DoAsInteger(I, 'ActorIndex');
      ActorIdx := I;
      O1 := [];
      LN := Node.GetChild('AutoCentering');
      if LN <> nil then
        for I := 0 to LN.GetCount - 1 do
          if ISinSetFromStruct(ctMeshAutoCentering, LN.GetChildByIndex(I), J) then
            O1 := O1 + [TMeshAutoCentering(J)];
      FAutoCentering := O1;
      V4 := YHmgVector;
      Node.DoAsVector(V4, 'Direction', 3);
      FDirection.SetAsVector(V4);
      V4 := NullHmgVector;
      V4[2] := -1;
      Node.DoAsVector(V4, 'Up', 3);
      FUp.SetAsVector(V4);
      V4 := NullHmgVector;
      Node.DoAsVector(V4, 'Position', 3);
      FPosition.SetAsVector(V4);
      V4 := XYZWHmgVector;
      Node.DoAsVector(V4, 'Scale', 3);
      FScale.SetAsVector(V4);
      O2 := [];
      LN := Node.GetChild('Options');
      if LN <> nil then
        for I := 0 to LN.GetCount - 1 do
          if ISinSetFromStruct(ctXActorOption, LN.GetChildByIndex(I), J) then
            O2 := O2 + [TXActorOption(J)];
      Options := O2;
      O3 := [];
      LN := Node.GetChild('RenderOptimizeOptions');
      if LN <> nil then
        for I := 0 to LN.GetCount - 1 do
          if ISinSetFromStruct(ctXBaseActorRenderOptimizeOption, LN.GetChildByIndex(I), J) then
            O3 := O3 + [TXBaseActorRenderOptimizeOption(J)];
      RenderOptimizeOptions := O3;
      O4 := [];
      LN := Node.GetChild('ObjectStyle');
      if LN <> nil then
        for I := 0 to LN.GetCount - 1 do
          if ISinSetFromStruct(ctOSWObjectStyle, LN.GetChildByIndex(I), J) then
            O4 := O4 + [TOSWObjectStyle(J)];
      FObjectStyle := O4;
      S1 := '';
      Node.DoAsString(S1, 'Animations.LoadFromFile');
      if FileStreamExists(S1) then
        FAnimations.LoadFromFile(S1);
      S2 := '';
      Node.DoAsString(S2, 'TransformationFrameList.LoadFromFile');
      LN := Node.GetChild('ActorList.Items');
      Item := nil;
      for I := 0 to LN.GetCount - 1 do
      begin
        if LN.GetChildByIndex(I).DoAsString(S, 'name') then
          Item := GetActor(S);
        if Item = nil then
        begin
          Item := AddActor;
          Item.FName := S;
        end;
        Item.FCollisionMeshIndex := LN.GetChildByIndex(I).ReadAsInteger('collisionmeshindex', 0);
        Item.LoadFromStruct(LN.GetChildByIndex(I).GetChild('LODList.items'));
        P1 := LN.GetChildByIndex(I).GetChild('ImposterBuilder');
        if (P1 <> nil) and (Item.FImposterBuilder = nil) and P1.ReadAsBoolean('Impostored', False) then
        begin
          Item.FImpostored := True;
          Item.FImposterFrame := P1.ReadAsInteger('ImposterFrame', 0);
          Item.FImposterBuilder := TOSWStaticImposterBuilder.Create(Self);
          Item.FImposterBuilder.PixelBuffer := FMeshObjectsLibrary.FPixelBuffer;
          Item.FImposterBuilder.SampleSize := P1.ReadAsInteger('SampleSize', 64);
          Item.FImposterBuilder.SamplingRatioBias := P1.ReadAsSingle('SamplingRatioBias', 1.5);
          Item.FImposterBuilder.Coronas.GetItems(0).Samples := P1.ReadAsInteger('Samples', 8);
          Cor := P1.GetChild('Coronas');
          if Cor <> nil then
          begin
            if Cor.GetCount > 0 then
            begin
              Item.FImposterBuilder.Coronas.GetItems(0).Elevation := Cor.GetChildByIndex(0).ReadAsSingle('Elevation', 0);
              Item.FImposterBuilder.Coronas.GetItems(0).Samples := Cor.GetChildByIndex(0).ReadAsInteger('Samples', 8);
            end;
            for J := 1 to Cor.GetCount - 1 do
              Item.FImposterBuilder.Coronas.Add(Cor.GetChildByIndex(J).ReadAsSingle('Elevation', 0),
                Cor.GetChildByIndex(J).ReadAsInteger('Samples', 0));
          end;
          Item.FImposterBuilder.Lighting := TSIBLigthing(P1.ReadAsInteger('Lighting', 2));
          if Item.FImposterBuilder.Lighting <> siblLocalLighting then
            Item.FImposterBuilder.Lighting := siblLocalLighting;
          Item.FImposterBuilder.SamplesAlphaScale := P1.ReadAsSingle('SamplesAlphaScale', 1);
          Item.FImposterBuilder.BackColor.FColor := P1.ReadAsColor('BackColor', clrTransparent, 4);
          Item.FImposterBuilder.BuildOffset.SetDirectAffine(P1.ReadAsAffineVector('BuildOffset', NullVector, 3));
          P1.ReadAsEnumerate('ImposterOptions', ctImposterOptions, Opts, 1);
          if not (impoRotated in Opts) then
            Opts := Opts + [impoRotated];
          Item.FImposterBuilder.ImposterOptions := Opts;
          Item.FImposterBuilder.ImposterReference := TImposterReference(P1.ReadAsInteger('ImposterReference', 0));
          Item.FImposterBuilder.AlphaTreshold := P1.ReadAsSingle('AlphaTreshold', 0.3);
          S := P1.ReadAsString('Compression', ctOSWTextureCompression[TOSWTextureCompression(1)]);
          Item.FImposterBuilder.Compression := TOSWTextureCompression(GetEnumByName(
            ctOSWTextureCompression, S, Ord(Item.FImposterBuilder.Compression)));
          S := P1.ReadAsString('MagFilter', ctGLMagFilter[TGLMagFilter(1)]);
          Item.FImposterBuilder.MagFilter := TGLMagFilter(GetEnumByName(ctGLMagFilter, S,
            Ord(Item.FImposterBuilder.MagFilter)));
          S := P1.ReadAsString('MinFilter', ctGLMinFilter[TGLMinFilter(1)]);
          Item.FImposterBuilder.MinFilter := TGLMinFilter(GetEnumByName(ctGLMinFilter, S,
            Ord(Item.FImposterBuilder.MinFilter)));
          Item.FImposterBuilder.MinDistance := P1.ReadAsSingle('MinDistance', Item.FImposterBuilder.MinDistance);
          Item.FImposterBuilder.MinDistance := Item.FImposterBuilder.MinDistance * vConstLODFactor;
        end;
      end;
    end;
    if FileStreamExists(S2) then
      LoadTransformationFrameListFromFile(S2);
    TransformationChanged;
    RebuildMatrix;
    PerformAutoScaling;
    PerformAutoCentering;
    PrepareColorMaterial;
    SetActorIndex(ActorIdx);
    SetLODIndex(LODIdx);
    StartFrame := StartFr;
    EndFrame := EndFr;
    CurrentFrame := CurFrame;
    FCurrentFrameBlend := -1;
    FCurrentFrameDelta := CurDelta;
    Doc.Free;
    GetMeshPoolDistim;
    PrepareDistanceMax;
  end;
end;

procedure TXLODActor.LoadTransformationFrameListFromFile(const AFileName: string); {@005785FC}
begin
end;

procedure TXLODActor.SaveToFile(const AFileName: string); {@00578664}
begin
end;

procedure TXLODActor.SaveToStream(const AFileName: string; AStream: TStream); {@005786C8}
begin
end;

function TXLODActor.AxisAlignedDimensionsUnscaled: TVector; {@005791C8}
begin
end;

procedure TXLODActor.PerformAutoCentering; {@005791F8}
begin
end;

procedure TXLODActor.PerformAutoScaling; {@00579354}
begin
end;

procedure TXLODActor.PrepareColorMaterial; {@00579448}
begin
end;

procedure TXLODActor.DestroyHandle; {@0057964C}
begin
end;

function TXLODActor.GetLODCount: Integer; {@00579684}
begin
end;

function TXLODActor.GetActorCount: Integer; {@00579698}
begin
end;

procedure TXLODActor.SetActorIndex(Value: Integer); {@005796AC}
begin
end;

function TXLODActor.GetActorName: string; {@005796BC}
begin
end;

procedure TXLODActor.SetActorName(const Value: string); {@005796EC}
begin
end;

procedure TXLODActor.SetLODIndex(Value: Integer); {@00579734}
begin
end;

function TXLODActor.AddActor: TXLODActorCollection; {@00579744}
begin
end;

procedure TXLODActor.RemoveActor(Index: Integer);
begin
  if GetActorExists(Index) then
  begin
    FActors.Get(Index).Destroy;
    FActors.Delete(Index);
    RebuildActorListIndex;
  end;
end;

procedure TXLODActor.ClearActorList; {@005797B0}
begin
end;

procedure TXLODActor.RebuildActorListIndex;
var
  I: Integer;
begin
  for I := 0 to GetActorCount - 1 do
  begin
    TXLODActorCollection(FActors.Get(I)).FIndex := I;
    TXLODActorCollection(FActors.Get(I)).RebuildLODListIndex;
  end;
  FCurrentItem := nil;
end;

procedure TXLODActor.RemoveLOD(Index, Index2: Integer);
begin
  if GetActorExists(Index) then
    TXLODActorCollection(FActors.Get(Index)).RemoveLOD(Index2);
  FCurrentItem := nil;
end;

function TXLODActor.GetActorExists(Index: Integer): Boolean; {@00579878}
begin
end;

function TXLODActor.GetLODExists(Actor, LOD: Integer): Boolean; {@00579894}
begin
end;

function TXLODActor.GetCurrentLODActorCollection: TXLODActorCollection; {@005798CC}
begin
end;

procedure TXLODActor.LowerCurrentLODActor(Range: Integer); {@005798F4}
begin
end;

function TXLODActor.GetCurrentLODActorItem: TXLODActorItem; {@00579940}
begin
end;

function TXLODActor.GetHandleList: TPersistentObjectList; {@00579994}
begin
end;

function TXLODActor.GetMeshObjectsByIndex(Actor, LOD: Integer): TMeshObjectList; {@005799BC}
begin
end;

function TXLODActor.GetMeshObjects: TMeshObjectList; {@005799F8}
begin
end;

function TXLODActor.GetMeshObjectsData: TXMeshObjectsData; {@00579A20}
begin
end;

procedure TXLODActor.SetDistanceMax(Value: Single); {@00579A40}
begin
end;

procedure TXLODActor.SetMeshPoolMinDist(Value: Single); {@00579A70}
begin
end;

procedure TXLODActor.SetMeshPoolMaxDist(Value: Single); {@00579AA0}
begin
end;

procedure TXLODActor.SetMeshChildPoolMaxDist(Value: Single); {@00579AD0}
begin
end;

function TXLODActor.GetActor(Index: Integer): TXLODActorCollection; {@00579B00}
begin
end;

function TXLODActor.GetActor(const AName: string): TXLODActorCollection; {@00579B10}
begin
end;

function TXLODActor.GetLOD(Actor, LOD: Integer): TXLODActorItem; {@00579B64}
begin
end;

procedure TXLODActor.DoRender(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); {@00579B78}
begin
end;

procedure TXLODActor.DoLODRender(var rci: TRenderContextInfo); {@00579B80}
begin
end;

procedure TXLODActor.DoRenderPrepare(var rci: TRenderContextInfo); {@00579C18}
begin
end;

procedure TXLODActor.DoFullRenderPrepare(var rci: TRenderContextInfo); {@00579DBC}
begin
end;

function TXLODActor.RayCastIntersect(Actor: Integer; const RayStart, RayVector: TVector; IntersectPoint, IntersectNormal: PVector): Boolean; {@00579E9C}
begin
end;

procedure TXLODActor.OctreeRaycastIntersectTriInfo(Actor, AValue, S0, IntersectPoint, IntersectNormal, S3: Integer); {@00579ECC}
begin
end;

function TXLODActor.OctreeRayCastIntersect(Actor: Integer; const RayStart, RayVector: TVector; IntersectPoint, IntersectNormal: PVector): Boolean; {@00579F20}
begin
end;

function TXLODActor.RequestImposterFor(Actor: Integer; AMaterial: TOSWLibMaterial): TImposter; {@00579FC8}
begin
end;

procedure TXLODActor.UnRequestImposter(AImposter: TImposter); {@0057A024}
begin
end;

function TXLODActor.ImposterBoundingSphereRadius(AImposter: TObject): Single; {@0057A038}
begin
end;

procedure TXLODActor.ImposterRender(var rci: TRenderContextInfo; AImposter: TObject); {@0057A074}
begin
end;

procedure TXLODActor.BeginPoolRenderDrawArrays(var rci: TRenderContextInfo; Count: Integer); {@0057A284}
begin
end;

procedure TXLODActor.DoPoolRenderDrawArrays(var rci: TRenderContextInfo; var AValue: TMatrix); {@0057A3AC}
begin
end;

procedure TXLODActor.EndPoolRenderDrawArrays(var rci: TRenderContextInfo); {@0057B084}
begin
end;

procedure TXLODActor.GetMeshPoolDistim; {@0057B270}
begin
end;

procedure TXLODActor.DoShaderLODTestGPU(AShader: TOSWShader); {@0057B4A4}
begin
end;

function TXLODActor.ToString: string; {@0057B55C}
begin
end;

procedure TXLODActor.DestroyImposterHandles; {@0057B5DC}
begin
end;

procedure TXLODActor.PrepareDistanceMax; {@0057B63C}
begin
end;

procedure TXLODActor.ResetCurrentLODActorItem; {@0057B6E8}
begin
end;

procedure TXLODActorItem.Assign(ALODActorItem: TXLODActorItem);
begin
end;

procedure TXLODActorItem.ClearHandleList;
begin
end;

function TXLODActorItem.GetMinExtent: TAffineVector;
begin
end;

procedure TXLODActorItem.AddFromFile(const S: string);
begin
end;

procedure TXLODActorItem.AddFromStream(const S: string; Stream: TStream);
begin
end;

procedure TXLODActorItem.SaveToFile(const S: string);
begin
end;

procedure TXLODActorItem.SaveToStream(const S: string; Stream: TStream);
begin
end;

procedure TXLODActorItem.DeleteMorphTarget(Index: Integer);
begin
end;

function TXLODActorCollection.AddFromStruct(AParserStruct: TOSWParserStruct): Boolean;
begin
end;

procedure TXLODActorCollection.Assign(ALODActorCollection: TXLODActorCollection);
begin
end;

procedure TXLODActorCollection.AssignLODList(AValue: TPersistentObjectList);
begin
end;

function TXLODActorCollection.GetLowerLODIndex(Index, Index2: Integer): Integer;
begin
end;

function TXLODActorCollection.GetLODByDistance(Value: Single): TXLODActorItem;
begin
end;

procedure TXLODActorCollection.ClearLODHandleList;
begin
end;

function TXLODActorCollection.GetBarycenter: TAffineVector;
begin
end;

procedure TXLODActorCollection.SetLODListToStrings(Value: TStrings);
begin
end;

procedure TXLODActorCollection.DeleteMorphTarget(Index: Integer);
begin
end;

function TXLODActorCollection.OctreePointInMesh(const V: TVector): Boolean;
begin
end;

function TXLODActorCollection.OctreeTriangleIntersect(const V, V2, V3: TAffineVector): Boolean;
begin
end;

procedure TXLODActor.DestroyActorList;
begin
end;

procedure TXLODActor.AddFromFile(const S: string);
begin
end;

procedure TXLODActor.AddFromStream(const S: string; Stream: TStream);
begin
end;

procedure TXLODActor.AddTransformationFrameListFromFile(const S: string);
begin
end;

procedure TXLODActor.SaveTransformationFrameListToFile(const S: string);
begin
end;

procedure TXLODActor.GetExtents(const V, V2: TAffineVector);
begin
end;

function TXLODActor.AddLOD(Index: Integer): TXLODActorItem;
begin
end;

procedure TXLODActor.ClearLODList(Index: Integer);
begin
end;

procedure TXLODActor.RebuildLODListIndex(Index: Integer);
begin
end;

function TXLODActor.GetLowerCurrentLODActorItem(Index: Integer): TXLODActorItem;
begin
end;

function TXLODActor.GetLowerCurrentLODActorIndex(Index: Integer): Integer;
begin
end;

procedure TXLODActor.SetActorListToStrings(Value: TStrings);
begin
end;

procedure TXLODActor.DeleteMorphTarget(Index: Integer);
begin
end;

procedure TXLODActor.UnRequestImposterFor(Index: Integer; ALibMaterial: TOSWLibMaterial);
begin
end;

procedure TXLODActor.BeginPoolRender(const AValue: TRenderContextInfo);
begin
end;

procedure TXLODActor.DoPoolRender(const AValue: TRenderContextInfo; const AValue2: TMatrix);
begin
end;

procedure TXLODActor.EndPoolRender(const AValue: TRenderContextInfo);
begin
end;

end.
