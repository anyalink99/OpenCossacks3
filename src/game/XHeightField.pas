unit XHeightField;

{$IFDEF FPC}
  {$IFNDEF LINUX}
    {$DEFINE HF_USE_VBO}
  {$ENDIF}
{$ENDIF}

interface

uses OSWVectorTypes, Classes, XTile, OSWMisc, XCover, XSeason, OSWState, OSWContext, XShadowMap, OSWGraph, XViewFrustum, Math, OSWScene, OSWGeometry, OSWTexture, OSWPersistentClasses, XTerrainData;

type
  TMaterialDepth = (tex1, tex2, tex3, tex4); // @size $01
  TXHeightField = class;
  TXHeightFieldSector = class;
  TTexPointQuad = array[0..3] of TTexPoint;
  TMultMaterialLayer = record // @size $48
    MaterialIndex: Integer; // @offset $00
    Mode: TMaterialDepth; // @offset $04
    TextureCoords: TTexPointQuad; // @offset $05
    SecondTextureCoords: TTexPointQuad; // @offset $25
  end;
  TTileIndexSet = set of 0..255; // @size $20
  TMultMaterialLayerArray = array[0..4] of TMultMaterialLayer;
  TXTerrainDrawMode = (tdmTextured, tdmWireframe, tdmHidden); // @size $01
  TXTerrainGridElement = (tgeNone, tgeSector, tgeLarge, tgeMedium, tgeSmall, tgeNormals); // @size $01
  TXTerrainGridElements = set of TXTerrainGridElement; // @size $01
  TXTerrainDataChange = procedure(x, y: Single) of object;
  TMultMaterialEvent = procedure(X, Y: Single; var Faces: TMultMaterialLayerArray; var Count: Byte) of object;
  TMultMaterialVertexData = record // @size $2C
    Position: TVector4f; // @offset $00
    Color: TVector4f; // @offset $10
    Normal: TVector3f; // @offset $20
  end;
  TMultMaterialVertexDataArray = array of TMultMaterialVertexData;
  TMultMaterialQuadData = record // @size $50
    Vertices: array[0..3] of Integer; // @offset $00
    TextureCoords: TTexPointQuad; // @offset $10
    SecondTextureCoords: TTexPointQuad; // @offset $30
  end;
  TMultMaterialQuadDataArray = array of TMultMaterialQuadData;
{$IFDEF HF_USE_VBO}
  PMultMaterialVertexData = ^TMultMaterialVertexData;
  PMultMaterialQuadData = ^TMultMaterialQuadData;

  TXHeightFieldDetailVertex = packed record
    Pos: TVector3f;       // offset  0, 12 bytes
    Normal: TVector3f;    // offset 12, 12 bytes
    Color: TVector4f;     // offset 24, 16 bytes
    UV0: TTexPoint;       // offset 40,  8 bytes
    UV1: TTexPoint;       // offset 48,  8 bytes
  end;                    // total  56 bytes
  PXHeightFieldDetailVertex = ^TXHeightFieldDetailVertex;

  TXHeightFieldDepthVertex = packed record
    Pos: TVector3f;       // offset  0, 12 bytes
    Normal: TVector3f;    // offset 12, 12 bytes
    Color: TVector4f;     // offset 24, 16 bytes
    UV0: TTexPoint;       // offset 40,  8 bytes
  end;                    // total  48 bytes
  PXHeightFieldDepthVertex = ^TXHeightFieldDepthVertex;
{$ENDIF}
  TMultMaterialGroupData = record // @size $10
    MaterialIndex: Integer; // @offset $00
    Mode: TMaterialDepth; // @offset $04
    Faces: TMultMaterialQuadDataArray; // @offset $08
    Count: Integer; // @offset $0C
  end;
  TMultMaterialGroupDataArray = array of TMultMaterialGroupData;

  TCacheCellData = record // @size $30
    X: Single; // @offset $00
    Y: Single; // @offset $04
    Z: Single; // @offset $08
    Color: TVector4f; // @offset $0C
    TextureCoord: THeightFieldTexCoord; // @offset $1C
    Normal: TVector3f; // @offset $24
  end;
  TCacheCellsLine = array of TCacheCellData;
  TXHeightFieldCacheInfo = class(TObject) // @size $1CC
  public
    function Texture2Name(Index: Integer): Boolean; // @addr $81AC70
    procedure MultMaterial2Field(X, Y: Single; var Count: Byte); // @addr $81AC54
  public
    Cells: array of TCacheCellsLine; // @offset $04
    Size: Integer; // @offset $08
    Row: Integer; // @offset $0C
    Column: Integer; // @offset $10
    MinX: Single; // @offset $14
    MinY: Single; // @offset $18
    MaxX: Single; // @offset $1C
    MaxY: Single; // @offset $20
    StepX: Single; // @offset $24
    StepY: Single; // @offset $28
    InvStepX: Single; // @offset $2C
    InvStepY: Single; // @offset $30
    MaterialLists: TPersistentObjectList; // @offset $34
    ActiveList: TPersistentObjectList; // @offset $38
    OnGetFaces: TMultMaterialEvent; // @offset $40
    OnGetHeight: THeightFieldGetHeightEvent; // @offset $48
    Layers: TMultMaterialLayerArray; // @offset $50
    Vertices: TMultMaterialVertexDataArray; // @offset $1B8
    VertexCount: Integer; // @offset $1BC
    Groups: TMultMaterialGroupDataArray; // @offset $1C0
    GroupCount: Integer; // @offset $1C4
    Owner: TXHeightField; // @offset $1C8
{$IFDEF HF_USE_VBO}
    DetailVBOScratch: array of TXHeightFieldDetailVertex;
    DepthVBOScratch: array of TXHeightFieldDepthVertex;
    CliffProxyFlags: array of Boolean;
{$ENDIF}
    constructor Create(AOwner: TXHeightField); // @addr $81A918
    destructor Destroy; override; // @addr $81A978
    procedure AddQuad(Face: TMultMaterialQuadData; MaterialIndex: Integer; Mode: TMaterialDepth); // @addr $81AA3C @ida "void __userpurge $name(void* Self@<eax>, TMultMaterialQuadData* Face@<edx>, int MaterialIndex@<ecx>, unsigned char Mode);"
    procedure AddVertex(Cell: TCacheCellData); // @addr $81AB9C @ida "void __usercall TXHeightFieldCacheInfo_AddVertex(void* Self@<eax>, TCacheCellData* Cell@<edx>);"
    procedure Initialize(DX, DY: Single; NewSize: Integer); // @addr $81AC98
    procedure InitializeIgnoreMaterials(DX, DY: Single; NewSize: Integer); // @addr $81ADF8
    procedure SetColumnInfo(Index: Integer; Minimum, Maximum: Single); // @addr $81AE94
    procedure SetRowInfoAndPrepare(Index: Integer; Minimum, Maximum: Single); // @addr $81AEAC
    function GetRow(Index: Integer): TCacheCellsLine; // @addr $81AF84 @ida "void __usercall TXHeightFieldCacheInfo_GetRow(void* Self@<eax>, int Index@<edx>, void* Result@<ecx>);"
  end;
  TXHeightFieldFaceGroup = class(TObject) // @size $10
  public
    function GetHandle: Cardinal; // @addr $81A8E4
    destructor Destroy; override; // @addr $81A8B0
    constructor Create; // @addr $81A87C
  public
    MaterialIndex: Integer; // @offset $04
    DisplayList: TOSWListHandle; // @offset $08
    Sector: TXHeightFieldSector; // @offset $0C
{$IFDEF HF_USE_VBO}
    VBOFirstVertex: Integer;
    VBOVertexCount: Integer;
    IsMultiTex: Boolean;
{$ENDIF}
  end;

  TXHeightFieldSector = class(TObject) // @size $30
  public
    procedure BuildSectorRow(LastColumn: Integer; const Previous, Current: TCacheCellsLine; Cache: TXHeightFieldCacheInfo); // @addr $818824 @ida "void __userpurge $name(void *Self@<eax>, int LastColumn@<edx>, TCacheCellData *Previous@<ecx>, TCacheCellData *Current, void *Cache);"
    function GetFaceGroupsCount: Integer; // @addr $81881C
    function GetFaceGroup(Index: Integer): TXHeightFieldFaceGroup; // @addr $818808
    function AddNewFaceGroup: TXHeightFieldFaceGroup; // @addr $8187E4
    destructor Destroy; override; // @addr $8187AC
    constructor Create; // @addr $818738
    function GetHandle: Cardinal; // @addr $81A85C
    procedure RebuildSectorDepth(Cache: TXHeightFieldCacheInfo); // @addr $819E58
    procedure RebuildSector(Cache: TXHeightFieldCacheInfo; Mode: Boolean); // @addr $818920
  public
    MinX: Single; // @offset $04
    MinY: Single; // @offset $08
    MaxX: Single; // @offset $0C
    MaxY: Single; // @offset $10
    Columns: Integer; // @offset $14
    Rows: Integer; // @offset $18
    FaceGroups: TPersistentObjectList; // @offset $1C
    DisplayList: TOSWListHandle; // @offset $20
    Dirty: Boolean; // @offset $24
    DetailTriangleCount: Integer; // @offset $28
    TriangleCount: Integer; // @offset $2C
{$IFDEF HF_USE_VBO}
    DetailVBO: TOSWVBOArrayBufferHandle;
    DepthVBO: TOSWVBOArrayBufferHandle;
    DepthVertexCount: Integer;
{$ENDIF}
  end;
  THeightFieldState = (hfsDataSourceResized); // @size $01
  THeightFieldStates = set of THeightFieldState; // @size $01

  TXHeightField = class(TOSWBaseSceneObject) // @size $1A4
  public
    procedure SetMultTextureMode(Value: Boolean); // @unbound
    procedure SetOnGetHeight2(const Value: THeightFieldGetHeight2Event); // @unbound
    procedure SetHorizonFBOEnable(Value: Boolean); // @unbound
    procedure SetSectorSize(Value: Integer); // @unbound
    procedure SetOptions(const Value: THeightFieldOptions); // @unbound
    procedure SetXStep(Value: Single); // @unbound
    procedure SetYStep(Value: Single); // @unbound
    function IsCachedInfo: Boolean; // @unbound
    function GetNoCachedTileBlock(X, Y: Single): TXTileBlock; // @unbound
    procedure RenderCoverAdvance(var RCI: TRenderContextInfo; const Minimum, Maximum: TAffineVector); // @addr $816F70
    procedure RenderCoverLight(var RCI: TRenderContextInfo; const Minimum, Maximum: TAffineVector); // @addr $816258
    procedure RenderCover(var RCI: TRenderContextInfo; const Minimum, Maximum: TAffineVector); // @addr $815A78
    destructor Destroy; override; // @addr $812A54
    constructor Create(AOwner: TComponent); override; // @addr $8127E0
    function GetSeasonSet: TXSeasonSet; // @addr $81872C
    function GetCoverNeeded: Boolean; // @addr $818708
    procedure SetOnGetHeight(const Value: THeightFieldGetHeightEvent); // @addr $8186E4
    procedure SetColorMode(const mode: THeightFieldColorMode); // @addr $818690
    procedure DefaultHeightField(const X, Y: Single; var Height: Single; var Color: TVector4f; var TexCoord: THeightFieldTexCoord); // @addr $818554
    procedure OnDestroyTerrainDataEvent(Sender: TObject); // @addr $81854C
    procedure OnChangeTerrainDataQuadEvent(const TD: TXTerrainData; X, Y: Integer); // @addr $8184D8
    procedure SetTerrainData(Value: TXTerrainData); // @addr $817DF4
    procedure SetTerrainSet(Value: TXTerrainSet); // @addr $817DBC
    procedure DoProgress(const Times: TProgressTimes); override; // @addr $817A50
    procedure DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); override; // @addr $8179C4
    procedure BuildSector(X, Y: Integer); // @addr $8177F0
{$IFDEF HF_USE_VBO}
    procedure BuildAllSectorsParallel;
{$ENDIF}
    procedure BuildList(var RCI: TRenderContextInfo); override; // @addr $8139A0
    function Blended: Boolean; override; // @addr $81868C @slot $48
    procedure PrepareHorizonMaterial; // @addr $8137A4
    procedure FBOPrepareImage(Sender: TObject; Target: Cardinal); // @addr $8136E0
    procedure PrepareHorizonTexturePBO; // @addr $8136B4
    procedure PrepareHorizonTextureFBO; // @addr $813688
    function GetHorizonFBOEnable: Boolean; // @addr $81366C
    function GetMultTextureMode: Boolean; // @addr $81364C
    procedure Assign(Source: TPersistent); override; // @addr $8133D0
    procedure SetMultMaterialLibrary(Value: TOSWMaterialLibrary); // @addr $8133C8
    procedure SetOnGetMultMaterial(const Value: TMultMaterialEvent); // @addr $812AE0
    procedure DestroyMultMaterialLibrary; // @addr $8127D8
    procedure CreateMultMaterialLibrary; // @addr $8127B8
    procedure BuildListMultTexture(var RCI: TRenderContextInfo); // @addr $814EF8
    procedure IssuePointMultiTexture(X, Y, Z: Single; Color: TVector4f; UV, SecondUV: TTexPoint; Normal: TVector3f); // @addr $818428 @ida "void __userpurge $name(void *Self@<eax>, float X, float Y, float Z, float *Color@<edx>, float *UV@<ecx>, float *SecondUV, float *Normal);"
    procedure IssuePoint(X, Y, Z: Single; Color: TVector4f; UV: TTexPoint; Normal: TVector3f); // @addr $81831C @ida "void __userpurge $name(void *Self@<eax>, float X, float Y, float Z, float *Color@<edx>, float *UV@<ecx>, float *Normal);"
    procedure BuildListMultTextureDepth(var RCI: TRenderContextInfo); // @addr $813FF0
    procedure BuildListMultTextureDepthExt(var RCI: TRenderContextInfo); // @addr $813AC8
    function PositionYToIndexSector(Value: Single): Integer; // @addr $8182CC
    function PositionXToIndexSector(Value: Single): Integer; // @addr $81827C
    procedure Height2Field(const X, Y: Single; var Height: Single; var Color: TVector4f; var TexCoord: THeightFieldTexCoord); // @addr $8185C0
    procedure MultMaterial2Field(X, Y: Single; var Faces: TMultMaterialLayerArray; var Count: Byte); // @addr $812E34
  public
    TerrainData: TXTerrainData; // @offset $A0
    TerrainSet: TXTerrainSet; // @offset $A4
    Map: TObject; // @offset $A8
    MaterialLibrary: TOSWMaterialLibrary; // @offset $AC
    OnGetFaces: TMultMaterialEvent; // @offset $B0
    OnGetHeight: THeightFieldGetHeightEvent; // @offset $B8
    OnSample: THeightFieldGetHeight2Event; // @offset $C0
    FacesEnabled: Boolean; // @offset $C8
    TerrainMode: TXTerrainDrawMode; // @offset $C9
    DebugFlags: TXTerrainGridElements; // @offset $CA
    VisibleQuad: TFrustumQuad; // @offset $CC
    ClipQuad: TFrustumQuad; // @offset $FC
    Cache: TXHeightFieldCacheInfo; // @offset $12C
    Sectors: array of array of TXHeightFieldSector; // @offset $130
    SectorColumns: Integer; // @offset $134
    SectorRows: Integer; // @offset $138
    SectorSize: Integer; // @offset $13C
    MaterialCache: array of array of SmallInt; // @offset $140
    CliffCache: array of array of ShortInt; // @offset $144
    DirtyFlags: THeightFieldStates; // @offset $148
    Options: THeightFieldOptions; // @offset $149
    TriangleCount: Integer; // @offset $14C
    DrawMode: THeightFieldColorMode; // @offset $150
    StepX: Single; // @offset $154
    StepY: Single; // @offset $158
    UpwardNormals: Boolean; // @offset $15C
    OnTerrainChange: TXTerrainDataChange; // @offset $160
    CacheMode: Boolean; // @offset $168
    ChangedFlag: Boolean; // @offset $169
    FieldMaterial: TOSWMaterial; // @offset $16C
    Framebuffer: TOSWFBOHandle; // @offset $170
    UseFramebuffer: Boolean; // @offset $174
    ShadowMap: TXShadowMap; // @offset $178
    CoverManager: TXCoverManager; // @offset $17C
    FCoverEnabled: Boolean; // @offset $180
    FCoverPPLEnabled: Boolean; // @offset $181
    CoverSeason: Byte; // @offset $182
    SuppressFog: Boolean; // @offset $183
    FSelfShadowing: Boolean; // @offset $184
    SelfShadowOffset: Single; // @offset $188
    VisibleMinimum: TAffineVector; // @offset $18C
    VisibleMaximum: TAffineVector; // @offset $198
    function GetTileBlock(X, Y: Single): TXTileBlock; // @addr $815868
    function IsRamped(X, Y: Integer): Boolean; // @addr $81348C
    function GetHeightValue(X, Y: Single): Single; // @addr $817C30
    procedure GetHeight(const X, Y: Single; var Value: Single; var Color: TVector4f; var TexCoord: THeightFieldTexCoord); // @addr $817A64
    procedure NotifyTerrainDataChangedQuad(X, Y: Integer); // @addr $817E2C
    procedure DoChangeSectors; // @addr $817F70
    procedure DoInitializeSectors; // @addr $81805C
    function IndexSectorXToPosition(Index: Integer): Single; // @addr $8181F4
    function IndexSectorYToPosition(Index: Integer): Single; // @addr $818238
    procedure NotifyTerrainDataDestroy; // @addr $8185F0
    procedure DoReleaseSectors; // @addr $8185E8
  end;

implementation

uses Types, XCliff, OSWXOpenGL, XBaseActor, OSWOpenGL, XMap, XLightShader, XTerrain, XTerrainBorders, XMath{$IFDEF HF_USE_VBO}, XBatchRenderer{$ENDIF};

{$IFDEF HF_USE_VBO}
const
  HF_GL_TRIANGLES           = $0004;
  HF_GL_TRIANGLE_STRIP      = $0005;
  HF_GL_FLOAT               = $1406;
  HF_GL_VERTEX_ARRAY        = $8074;
  HF_GL_NORMAL_ARRAY        = $8075;
  HF_GL_COLOR_ARRAY         = $8076;
  HF_GL_TEXTURE_COORD_ARRAY = $8078;
  HF_GL_TEXTURE0_ARB        = $84C0;
  HF_GL_TEXTURE1_ARB        = $84C1;
  HF_GL_ARRAY_BUFFER_ARB    = $8892;
  HF_GL_STATIC_DRAW_ARB     = $88E4;

function CanUseTerrainVBO: Boolean; inline;
begin
  Result := GL_ARB_vertex_buffer_object and
            Assigned(glGenBuffersARB) and
            Assigned(glBindBufferARB) and
            Assigned(glBufferDataARB) and
            Assigned(glDeleteBuffersARB) and
            Assigned(glClientActiveTextureARB);
end;

type
  TSectorGroupMeta = record
    MaterialIndex: Integer;
    VBOFirstVertex: Integer;
    VBOVertexCount: Integer;
    IsMultiTex: Boolean;
  end;

  PSectorPreparedData = ^TSectorPreparedData;
  TSectorPreparedData = record
    WasBuilt: Boolean;
    MinX, MinY, MaxX, MaxY: Single;
    Columns, Rows: Integer;
    DetailTriangleCount: Integer;
    TriangleCount: Integer;
    Groups: array of TSectorGroupMeta;
    DetailVerts: array of TXHeightFieldDetailVertex;
    DepthVerts: array of TXHeightFieldDepthVertex;
  end;

  PCliffPrepassCtx = ^TCliffPrepassCtx;
  TCliffPrepassCtx = record
    Field: TXHeightField;
    Terrain: TXTerrainData;
    SubHeight: Integer;
  end;

  PTerrainParallelBuildCtx = ^TTerrainParallelBuildCtx;
  TTerrainParallelBuildCtx = record
    Field: TXHeightField;
    Terrain: TXTerrainData;
    SectorColumns: Integer;
    SectorRows: Integer;
    SectorSize: Integer;
    HalfW: Integer;
    HalfH: Integer;
    HalfWf: Single;
    HalfHf: Single;
    UpwardNormals: Boolean;
    CacheMode: Boolean;
    MaterialHasTex2: array of Boolean;
    WorkerCaches: array[0..FRAME_POOL_MAX_WORKERS] of TXHeightFieldCacheInfo;
    Prepared: array of TSectorPreparedData;
  end;

procedure CliffCachePrepassWorker(StartIdx, EndIdx, WorkerIdx: Integer; Context: Pointer);
var
  Ctx: PCliffPrepassCtx;
  Field: TXHeightField;
  Terrain: TXTerrainData;
  CX, CY, TileX, SubX, SubH: Integer;
begin
  Ctx := PCliffPrepassCtx(Context);
  Field := Ctx^.Field;
  Terrain := Ctx^.Terrain;
  SubH := Ctx^.SubHeight;
  for CX := StartIdx to EndIdx - 1 do
  begin
    TileX := CX shr 1;
    SubX := CX and 1;
    for CY := 0 to SubH - 1 do
    begin
      if Field.CliffCache[CX, CY] < 0 then
      begin
        if not Terrain.Cliffs[TileX, CY shr 1].Flags[SubX, CY and 1] then
          Field.CliffCache[CX, CY] := 0
        else
          Field.IsRamped(CX, CY);
      end;
    end;
  end;
end;

procedure BuildTerrainSectorChunkWorker(StartIdx, EndIdx, WorkerIdx: Integer; Context: Pointer);
var
  Ctx: PTerrainParallelBuildCtx;
  WorkerCache: TXHeightFieldCacheInfo;
  Terrain: TXTerrainData;
  Sector: TXHeightFieldSector;
  Prep: PSectorPreparedData;
  SecIdx, Col, Row: Integer;
  LastX, LastY, I, J, K, FaceIndex, NX, NY, HalfW, HalfH, GX, GYCur, GYNext: Integer;
  SlopeX, SlopeY, HalfWf, HalfHf, InvStepX, InvStepY, X, Y, NormalZ: Single;
  Previous, Current, Next: TCacheCellsLine;
  CliffProxy: TXCliffProxy;
  HasMasterCL, HasMasterNL, HasMasterCC, HasMasterNC: Boolean;
  TotalDetailVerts, ActiveGroupCount, GrpIdx, CurVert, MaxDepthVerts, DepthVerts, VIdx: Integer;
  I0, I1, I2, I3, MatIdx: Integer;
  IsMulti: Boolean;
  HalfSlopeX, InvSlopeX: Single;
  PVert: PXHeightFieldDetailVertex;
  PDepthVert: PXHeightFieldDepthVertex;
  FacePtr: PMultMaterialQuadData;
  V0, V1, V2, V3: PMultMaterialVertexData;
  Vert0, Vert1, Vert2, Vert3: TXHeightFieldDetailVertex;
begin
  Ctx := PTerrainParallelBuildCtx(Context);
  WorkerCache := Ctx^.WorkerCaches[WorkerIdx];
  if WorkerCache = nil then Exit;
  Terrain := Ctx^.Terrain;
  HalfW := Ctx^.HalfW;
  HalfH := Ctx^.HalfH;
  HalfWf := Ctx^.HalfWf;
  HalfHf := Ctx^.HalfHf;
  InvStepX := WorkerCache.InvStepX;
  InvStepY := WorkerCache.InvStepY;
  if not Ctx^.UpwardNormals then NormalZ := -1 else NormalZ := 1;

  for SecIdx := StartIdx to EndIdx - 1 do
  begin
    Col := SecIdx div Ctx^.SectorRows;
    Row := SecIdx mod Ctx^.SectorRows;
    Sector := Ctx^.Field.Sectors[Col, Row];
    if (Sector = nil) or (not Sector.Dirty) then Continue;

    Prep := @Ctx^.Prepared[SecIdx];
    Prep^.DetailTriangleCount := 0;
    Prep^.TriangleCount := 0;

    WorkerCache.SetColumnInfo(Col, Col * Ctx^.SectorSize - HalfW, (Col + 1) * Ctx^.SectorSize - HalfW);
    WorkerCache.SetRowInfoAndPrepare(Row, -(Row + 1) * Ctx^.SectorSize + HalfH, -Row * Ctx^.SectorSize + HalfH);

    Prep^.MinX := WorkerCache.MinX;
    Prep^.MinY := WorkerCache.MinY;
    Prep^.MaxX := WorkerCache.MaxX;
    Prep^.MaxY := WorkerCache.MaxY;
    Prep^.Columns := OSWGeometry.Round((WorkerCache.MaxX - WorkerCache.MinX) / WorkerCache.StepX);
    Prep^.Rows := OSWGeometry.Round((WorkerCache.MaxY - WorkerCache.MinY) / WorkerCache.StepY);
    LastY := Prep^.Rows + 2;
    LastX := Prep^.Columns + 2;

    Y := WorkerCache.MinY - WorkerCache.StepY;
    for J := 0 to LastY do
    begin
      Current := WorkerCache.GetRow(J);
      X := WorkerCache.MinX - WorkerCache.StepX;
      for I := 0 to LastX do
      begin
        Current[I].X := X;
        Current[I].Y := Y;
        Current[I].TextureCoord.S := X;
        Current[I].TextureCoord.T := Y;
        if X < -HalfWf then
          WorkerCache.OnGetHeight(Current[I].X + WorkerCache.StepX, Current[I].Y, Current[I].Z, Current[I].Color, Current[I].TextureCoord)
        else if X > HalfWf then
          WorkerCache.OnGetHeight(Current[I].X - WorkerCache.StepX, Current[I].Y, Current[I].Z, Current[I].Color, Current[I].TextureCoord)
        else if Y < -HalfHf then
          WorkerCache.OnGetHeight(Current[I].X, Current[I].Y + WorkerCache.StepY, Current[I].Z, Current[I].Color, Current[I].TextureCoord)
        else if Y > HalfHf then
          WorkerCache.OnGetHeight(Current[I].X, Current[I].Y - WorkerCache.StepY, Current[I].Z, Current[I].Color, Current[I].TextureCoord)
        else
          WorkerCache.OnGetHeight(Current[I].X, Current[I].Y, Current[I].Z, Current[I].Color, Current[I].TextureCoord);
        X := X + WorkerCache.StepX;
      end;
      Y := Y + WorkerCache.StepY;
    end;

    LastX := LastX - 1;
    LastY := LastY - 1;
    for J := 1 to LastY do
    begin
      Previous := WorkerCache.GetRow(J - 1);
      Current := WorkerCache.GetRow(J);
      Next := WorkerCache.GetRow(J + 1);
      GYCur := HalfH - OSWGeometry.Round(Current[0].Y);
      GYNext := HalfH - OSWGeometry.Round(Next[0].Y);
      GX := OSWGeometry.Round(Current[0].X) + HalfW;
      CliffProxy := Terrain.GetCliffProxy(GX, GYCur);
      HasMasterCL := Assigned(CliffProxy) and Assigned(CliffProxy.MasterObject);
      CliffProxy := Terrain.GetCliffProxy(GX, GYNext);
      HasMasterNL := Assigned(CliffProxy) and Assigned(CliffProxy.MasterObject);
      for I := 1 to LastX do
      begin
        NX := 0;
        NY := 0;
        SlopeX := 0;
        SlopeY := 0;
        GX := OSWGeometry.Round(Current[I].X) + HalfW;
        CliffProxy := Terrain.GetCliffProxy(GX, GYCur);
        HasMasterCC := Assigned(CliffProxy) and Assigned(CliffProxy.MasterObject);
        CliffProxy := Terrain.GetCliffProxy(GX, GYNext);
        HasMasterNC := Assigned(CliffProxy) and Assigned(CliffProxy.MasterObject);
        if (not HasMasterCL) or (not HasMasterNL) then
        begin
          SlopeX := (Current[I - 1].Z - Current[I].Z) * InvStepX;
          Inc(NX);
        end;
        if (not HasMasterCC) or (not HasMasterNC) then
        begin
          SlopeX := SlopeX + (Current[I].Z - Current[I + 1].Z) * InvStepX;
          Inc(NX);
        end;
        if (not HasMasterCL) or (not HasMasterCC) then
        begin
          SlopeY := (Previous[I].Z - Current[I].Z) * InvStepY;
          Inc(NY);
        end;
        if (not HasMasterNL) or (not HasMasterNC) then
        begin
          SlopeY := SlopeY + (Current[I].Z - Next[I].Z) * InvStepY;
          Inc(NY);
        end;
        if (NX > 0) and (NY > 0) then
          Current[I].Normal := VectorNormalize(AffineVectorMake(SlopeX / NX, SlopeY / NY, NormalZ))
        else
          Current[I].Normal := ZVector;
        HasMasterCL := HasMasterCC;
        HasMasterNL := HasMasterNC;
      end;
      if J > 1 then Sector.BuildSectorRow(LastX, Previous, Current, WorkerCache);
    end;

    TotalDetailVerts := 0;
    ActiveGroupCount := 0;
    for K := WorkerCache.GroupCount - 1 downto 0 do
      if (WorkerCache.Groups[K].Count > 0) and (WorkerCache.Groups[K].Mode = tex1) then
      begin
        Inc(TotalDetailVerts, WorkerCache.Groups[K].Count * 6);
        Inc(ActiveGroupCount);
      end;

    if TotalDetailVerts > 0 then
    begin
      SetLength(Prep^.DetailVerts, TotalDetailVerts);
      SetLength(Prep^.Groups, ActiveGroupCount);
      if Length(WorkerCache.CliffProxyFlags) < WorkerCache.VertexCount then
        SetLength(WorkerCache.CliffProxyFlags, WorkerCache.VertexCount);
      for VIdx := 0 to WorkerCache.VertexCount - 1 do
      begin
        GX := OSWGeometry.Trunc(WorkerCache.Vertices[VIdx].Position[0]) + HalfW;
        GYCur := OSWGeometry.Trunc(-WorkerCache.Vertices[VIdx].Position[1]) + HalfH;
        WorkerCache.CliffProxyFlags[VIdx] :=
          Assigned(Terrain.GetCliffProxy(GX, GYCur)) or
          Assigned(Terrain.GetCliffProxy(GX - 1, GYCur)) or
          Assigned(Terrain.GetCliffProxy(GX, GYCur - 1)) or
          Assigned(Terrain.GetCliffProxy(GX - 1, GYCur - 1));
      end;

      CurVert := 0;
      GrpIdx := 0;
      PVert := @Prep^.DetailVerts[0];
      for K := WorkerCache.GroupCount - 1 downto 0 do
        if (WorkerCache.Groups[K].Count > 0) and (WorkerCache.Groups[K].Mode = tex1) then
        begin
          MatIdx := WorkerCache.Groups[K].MaterialIndex;
          IsMulti := (MatIdx >= 0) and (MatIdx < Length(Ctx^.MaterialHasTex2)) and Ctx^.MaterialHasTex2[MatIdx];
          Prep^.Groups[GrpIdx].MaterialIndex := MatIdx;
          Prep^.Groups[GrpIdx].IsMultiTex := IsMulti;
          Prep^.Groups[GrpIdx].VBOFirstVertex := CurVert;
          Prep^.Groups[GrpIdx].VBOVertexCount := WorkerCache.Groups[K].Count * 6;
          Inc(GrpIdx);
          Prep^.DetailTriangleCount := Prep^.DetailTriangleCount + WorkerCache.Groups[K].Count * 2;
          if not IsMulti then
          begin
            for FaceIndex := 0 to WorkerCache.Groups[K].Count - 1 do
            begin
              FacePtr := @WorkerCache.Groups[K].Faces[FaceIndex];
              I0 := FacePtr^.Vertices[0];
              I1 := FacePtr^.Vertices[1];
              I2 := FacePtr^.Vertices[2];
              I3 := FacePtr^.Vertices[3];
              V0 := @WorkerCache.Vertices[I0];
              V1 := @WorkerCache.Vertices[I1];
              V2 := @WorkerCache.Vertices[I2];
              V3 := @WorkerCache.Vertices[I3];

              Vert1.Pos[0] := V1^.Position[0]; Vert1.Pos[1] := V1^.Position[1]; Vert1.Pos[2] := V1^.Position[2];
              if WorkerCache.CliffProxyFlags[I1] then Vert1.Normal := ZVector else Vert1.Normal := V1^.Normal;
              Vert1.Color := V1^.Color;
              Vert1.UV0 := FacePtr^.TextureCoords[1];
              Vert1.UV1 := NullTexPoint;

              Vert0.Pos[0] := V0^.Position[0]; Vert0.Pos[1] := V0^.Position[1]; Vert0.Pos[2] := V0^.Position[2];
              if WorkerCache.CliffProxyFlags[I0] then Vert0.Normal := ZVector else Vert0.Normal := V0^.Normal;
              Vert0.Color := V0^.Color;
              Vert0.UV0 := FacePtr^.TextureCoords[0];
              Vert0.UV1 := NullTexPoint;

              Vert2.Pos[0] := V2^.Position[0]; Vert2.Pos[1] := V2^.Position[1]; Vert2.Pos[2] := V2^.Position[2];
              if WorkerCache.CliffProxyFlags[I2] then Vert2.Normal := ZVector else Vert2.Normal := V2^.Normal;
              Vert2.Color := V2^.Color;
              Vert2.UV0 := FacePtr^.TextureCoords[2];
              Vert2.UV1 := NullTexPoint;

              Vert3.Pos[0] := V3^.Position[0]; Vert3.Pos[1] := V3^.Position[1]; Vert3.Pos[2] := V3^.Position[2];
              if WorkerCache.CliffProxyFlags[I3] then Vert3.Normal := ZVector else Vert3.Normal := V3^.Normal;
              Vert3.Color := V3^.Color;
              Vert3.UV0 := FacePtr^.TextureCoords[3];
              Vert3.UV1 := NullTexPoint;

              PVert^ := Vert1; Inc(PVert);
              PVert^ := Vert0; Inc(PVert);
              PVert^ := Vert2; Inc(PVert);
              PVert^ := Vert2; Inc(PVert);
              PVert^ := Vert0; Inc(PVert);
              PVert^ := Vert3; Inc(PVert);
              Inc(CurVert, 6);
            end;
          end
          else
          begin
            for FaceIndex := 0 to WorkerCache.Groups[K].Count - 1 do
            begin
              FacePtr := @WorkerCache.Groups[K].Faces[FaceIndex];
              I0 := FacePtr^.Vertices[0];
              I1 := FacePtr^.Vertices[1];
              I2 := FacePtr^.Vertices[2];
              I3 := FacePtr^.Vertices[3];
              V0 := @WorkerCache.Vertices[I0];
              V1 := @WorkerCache.Vertices[I1];
              V2 := @WorkerCache.Vertices[I2];
              V3 := @WorkerCache.Vertices[I3];

              Vert1.Pos[0] := V1^.Position[0]; Vert1.Pos[1] := V1^.Position[1]; Vert1.Pos[2] := V1^.Position[2];
              Vert1.Normal := V1^.Normal;
              Vert1.Color := V1^.Color;
              Vert1.UV0 := FacePtr^.TextureCoords[1];
              Vert1.UV1 := FacePtr^.SecondTextureCoords[1];

              Vert0.Pos[0] := V0^.Position[0]; Vert0.Pos[1] := V0^.Position[1]; Vert0.Pos[2] := V0^.Position[2];
              Vert0.Normal := V0^.Normal;
              Vert0.Color := V0^.Color;
              Vert0.UV0 := FacePtr^.TextureCoords[0];
              Vert0.UV1 := FacePtr^.SecondTextureCoords[0];

              Vert2.Pos[0] := V2^.Position[0]; Vert2.Pos[1] := V2^.Position[1]; Vert2.Pos[2] := V2^.Position[2];
              Vert2.Normal := V2^.Normal;
              Vert2.Color := V2^.Color;
              Vert2.UV0 := FacePtr^.TextureCoords[2];
              Vert2.UV1 := FacePtr^.SecondTextureCoords[2];

              Vert3.Pos[0] := V3^.Position[0]; Vert3.Pos[1] := V3^.Position[1]; Vert3.Pos[2] := V3^.Position[2];
              Vert3.Normal := V3^.Normal;
              Vert3.Color := V3^.Color;
              Vert3.UV0 := FacePtr^.TextureCoords[3];
              Vert3.UV1 := FacePtr^.SecondTextureCoords[3];

              PVert^ := Vert1; Inc(PVert);
              PVert^ := Vert0; Inc(PVert);
              PVert^ := Vert2; Inc(PVert);
              PVert^ := Vert2; Inc(PVert);
              PVert^ := Vert0; Inc(PVert);
              PVert^ := Vert3; Inc(PVert);
              Inc(CurVert, 6);
            end;
          end;
        end;
    end;

    if Ctx^.CacheMode then
    begin
      SlopeX := Max(Terrain.Width, Terrain.Height);
      HalfSlopeX := SlopeX * 0.5;
      InvSlopeX := 1.0 / SlopeX;
      MaxDepthVerts := (LastY div 2) * (((LastX + 1) div 2) * 2 + 2);
      if MaxDepthVerts > 0 then
      begin
        if Length(WorkerCache.DepthVBOScratch) < MaxDepthVerts then
          SetLength(WorkerCache.DepthVBOScratch, MaxDepthVerts);
        PDepthVert := @WorkerCache.DepthVBOScratch[0];
        DepthVerts := 0;
        for J := 1 to LastY - 1 do
          if (J and 1) <> 0 then
          begin
            Current := WorkerCache.GetRow(J);
            Next := WorkerCache.GetRow(J + 2);
            for I := 1 to LastX do
              if (I and 1) <> 0 then
              begin
                PDepthVert^.Pos[0] := Next[I].X;
                PDepthVert^.Pos[1] := Next[I].Y;
                PDepthVert^.Pos[2] := Next[I].Z;
                PDepthVert^.Normal := Next[I].Normal;
                PDepthVert^.Color := Next[I].Color;
                PDepthVert^.UV0.S := (Next[I].X + HalfSlopeX) * InvSlopeX;
                PDepthVert^.UV0.T := (Next[I].Y + HalfSlopeX) * InvSlopeX;
                Inc(PDepthVert);
                PDepthVert^.Pos[0] := Current[I].X;
                PDepthVert^.Pos[1] := Current[I].Y;
                PDepthVert^.Pos[2] := Current[I].Z;
                PDepthVert^.Normal := Current[I].Normal;
                PDepthVert^.Color := Current[I].Color;
                PDepthVert^.UV0.S := (Current[I].X + HalfSlopeX) * InvSlopeX;
                PDepthVert^.UV0.T := (Current[I].Y + HalfSlopeX) * InvSlopeX;
                Inc(PDepthVert);
                Inc(DepthVerts, 2);
              end;
            if J < LastY - 2 then
            begin
              PDepthVert^.Pos[0] := Current[LastX].X;
              PDepthVert^.Pos[1] := Current[LastX].Y;
              PDepthVert^.Pos[2] := Current[LastX].Z;
              PDepthVert^.Normal := Current[LastX].Normal;
              PDepthVert^.Color := Current[LastX].Color;
              PDepthVert^.UV0.S := (Current[LastX].X + HalfSlopeX) * InvSlopeX;
              PDepthVert^.UV0.T := (Current[LastX].Y + HalfSlopeX) * InvSlopeX;
              Inc(PDepthVert);
              Next := WorkerCache.GetRow(J + 4);
              PDepthVert^.Pos[0] := Next[1].X;
              PDepthVert^.Pos[1] := Next[1].Y;
              PDepthVert^.Pos[2] := Next[1].Z;
              PDepthVert^.Normal := Next[1].Normal;
              PDepthVert^.Color := Next[1].Color;
              PDepthVert^.UV0.S := (Next[1].X + HalfSlopeX) * InvSlopeX;
              PDepthVert^.UV0.T := (Next[1].Y + HalfSlopeX) * InvSlopeX;
              Inc(PDepthVert);
              Inc(DepthVerts, 2);
            end;
            Prep^.TriangleCount := Prep^.TriangleCount + 2 * LastX;
          end;
        if DepthVerts > 0 then
        begin
          SetLength(Prep^.DepthVerts, DepthVerts);
          Move(WorkerCache.DepthVBOScratch[0], Prep^.DepthVerts[0], DepthVerts * SizeOf(TXHeightFieldDepthVertex));
        end;
      end;
    end;

    Prep^.WasBuilt := True;
  end;
end;
{$ENDIF}

{ @routine $8127B8 TXHeightField_CreateMultMaterialLibrary }
procedure TXHeightField.CreateMultMaterialLibrary;
begin
  if not Assigned(MaterialLibrary) then
  begin
    MaterialLibrary := nil;
    SetOnGetMultMaterial(MultMaterial2Field);
  end;
end;
{ @end $8127B8 }

{ @routine $8127D8 TXHeightField_DestroyMultMaterialLibrary }
procedure TXHeightField.DestroyMultMaterialLibrary;
begin
  FacesEnabled := False;
end;
{ @end $8127D8 }

{ @routine $8127E0 TXHeightField_Create }
constructor TXHeightField.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  SetVisibilityCulling(vcNone);
  ObjectStyle := [osDirectDraw, osNoVisibilityCulling];
  CreateMultMaterialLibrary;
  TerrainData := nil;
  TerrainSet := nil;
  Map := nil;
  DirtyFlags := [];
  Options := [hfoTextureCoordinates];
  TerrainMode := tdmTextured;
  DebugFlags := [tgeNone];
  StepX := 1;
  StepY := 1;
  FDirection.AsVector := PointMake(0, 1, 0);
  FPosition.AsVector := PointMake(0, 0, 0);
  SetOnGetHeight(GetHeight);
  TriangleCount := 0;
  Sectors := nil;
  SectorColumns := 0;
  SectorRows := 0;
  MaterialCache := nil;
  CliffCache := nil;
  SectorSize := 16;
  UpwardNormals := True;
  OnTerrainChange := nil;
  Cache := TXHeightFieldCacheInfo.Create(Self);
  CacheMode := True;
  ChangedFlag := True;
  UseFramebuffer := True;
  Framebuffer := TOSWFBOHandle.Create;
  FieldMaterial := TOSWMaterial.Create(nil);
  FieldMaterial.RegUserEnabled := False;
  FieldMaterial.NotifyTexEnabled := False;
  FieldMaterial.GetTexture.SetTextureFormat(tfRGB);
  FieldMaterial.BlendingMode := bmOpaque;
  FieldMaterial.GetTexture.SetImageClassName('TOSWBlankImage');
  TOSWBlankImage(FieldMaterial.GetTexture.Image).SetWidth(1024);
  TOSWBlankImage(FieldMaterial.GetTexture.Image).SetHeight(1024);
  PrepareHorizonMaterial;
  ShadowMap := nil;
  CoverManager := nil;
  FCoverEnabled := False;
  FCoverPPLEnabled := False;
  SuppressFog := False;
  FSelfShadowing := False;
  SelfShadowOffset := -0.7;
end;
{ @end $8127E0 }

{ @routine $812A54 TXHeightField_Destroy }
destructor TXHeightField.Destroy;
begin
  DestroyMultMaterialLibrary;
  NotifyTerrainDataDestroy;
  Sectors := nil;
  MaterialCache := nil;
  CliffCache := nil;
  Cache.Free;
  FieldMaterial.Destroy;
  Framebuffer.Destroy;
  inherited Destroy;
end;
{ @end $812A54 }

{ @routine $812AE0 TXHeightField_SetOnGetMultMaterial }
procedure TXHeightField.SetOnGetMultMaterial(const Value: TMultMaterialEvent);
begin
  FacesEnabled := False;
  OnGetFaces := Value;
  if Assigned(OnGetFaces) then FacesEnabled := True;
end;
{ @end $812AE0 }

{ @routine $812E34 TXHeightField_MultMaterial2Field }
procedure TXHeightField.MultMaterial2Field(X, Y: Single; var Faces: TMultMaterialLayerArray; var Count: Byte);
var
  OffsetX, OffsetY: Single;
  DistinctCount, I, J: Integer;
  Cell: TXTileInf;
  Cliff: TXCliffInf;
  UsedTiles: TTileIndexSet;
  Values: array[0..3] of Byte;
  Mask, Variant, SrcX, SrcY, TileIndex: Integer;
  CornerX, CornerY, LayerCount: Byte;
  Found: Boolean;
  Tile: TXTileBlock;
{$IFDEF HF_USE_VBO}
  TileX, RawY, TileY: Integer;
  CliffProxy: TXCliffProxy;
{$ENDIF}

  // @nested $812B4C IssueMultMatArElement
  procedure IssueMultMatArElement(Index, Material: Byte; Width, Height, TileSize: Integer; U, V: Single; Rotation: Byte; FlipV, Reverse: Boolean; LayerMode: TMaterialDepth); // @addr $812B4C
    // @nested $812B14 Shifted
    function Shifted(Corner: Byte): Byte; // @addr $812B14
    begin
      if not Reverse then Result := (Corner + Rotation) mod 4
      else Result := 3 - ((Corner + Rotation) mod 4);
    end;

  begin
    with Faces[Index] do
    begin
      MaterialIndex := Material;
      Mode := LayerMode;
      with TextureCoords[Shifted(0)] do
      begin
        S := U / Width;
        T := V / Height;
        if FlipV then T := 1 - T;
      end;
      with TextureCoords[Shifted(1)] do
      begin
        S := (TileSize + U) / Width;
        T := V / Height;
        if FlipV then T := 1 - T;
      end;
      with TextureCoords[Shifted(2)] do
      begin
        S := (TileSize + U) / Width;
        T := (TileSize + V) / Height;
        if FlipV then T := 1 - T;
      end;
      with TextureCoords[Shifted(3)] do
      begin
        S := U / Width;
        T := (TileSize + V) / Height;
        if FlipV then T := 1 - T;
      end;
    end;
  end;

  // @nested $812CCC IssueMultAlphaMatArElement
  procedure IssueMultAlphaMatArElement(Index, Material: Byte; Width, Height, TileSize: Integer; U, V: Single; Rotation: Byte; FlipV, Reverse: Boolean; LayerMode: TMaterialDepth); // @addr $812CCC
    // @nested $812C94 Shifted
    function Shifted(Corner: Byte): Byte; // @addr $812C94
    begin
      if not Reverse then Result := (Corner + Rotation) mod 4
      else Result := 3 - ((Corner + Rotation) mod 4);
    end;

  begin
    with Faces[Index] do
    begin
      with SecondTextureCoords[Shifted(0)] do
      begin
        S := U / Width + OffsetX;
        T := V / Height + OffsetY;
        if FlipV then T := 1 - T;
      end;
      with SecondTextureCoords[Shifted(1)] do
      begin
        S := (TileSize + U) / Width - OffsetX;
        T := V / Height + OffsetY;
        if FlipV then T := 1 - T;
      end;
      with SecondTextureCoords[Shifted(2)] do
      begin
        S := (TileSize + U) / Width - OffsetX;
        T := (TileSize + V) / Height - OffsetY;
        if FlipV then T := 1 - T;
      end;
      with SecondTextureCoords[Shifted(3)] do
      begin
        S := U / Width + OffsetX;
        T := (TileSize + V) / Height - OffsetY;
        if FlipV then T := 1 - T;
      end;
    end;
  end;

begin
  Count := 0;
  if not Assigned(TerrainData) then Exit;
  if not Assigned(TerrainSet) then Exit;
{$IFDEF HF_USE_VBO}
  TileX := OSWGeometry.Round(X) + TerrainData.Width div 2;
  RawY := OSWGeometry.Round(Y) + TerrainData.Height div 2;
  TileY := TerrainData.Height - RawY;
  CliffProxy := TerrainData.GetCliffProxy(TileX, TileY);
  if Assigned(CliffProxy) and Assigned(CliffProxy.MasterObject) then Exit;
  Cell := TerrainData.GetTileInf(TileX, TileY);
  for CornerX := 0 to 1 do
    for CornerY := 0 to 1 do
      TerrainData.CliffInNeighbourhood(TileX * 2 + CornerX,
        (TileY + CornerY) * 2, Cell.Corners[CornerX, CornerY]);
{$ELSE}
  Cliff := TerrainData.GetCliffInf(OSWGeometry.Round(X) + TerrainData.Width div 2, TerrainData.Height - (OSWGeometry.Round(Y) + TerrainData.Height div 2));
  NormalizeCliffInf(Cliff);
  if Assigned(TerrainData.GetCliffProxy(OSWGeometry.Round(X) + TerrainData.Width div 2, TerrainData.Height - (OSWGeometry.Round(Y) + TerrainData.Height div 2))) and
     Assigned(TerrainData.GetCliffProxy(OSWGeometry.Round(X) + TerrainData.Width div 2, TerrainData.Height - (OSWGeometry.Round(Y) + TerrainData.Height div 2)).MasterObject) then Exit;
  UsedTiles := [];
  DistinctCount := 0;
  Cell := TerrainData.GetTileInf(OSWGeometry.Round(X) + TerrainData.Width div 2, TerrainData.Height - (OSWGeometry.Round(Y) + TerrainData.Height div 2));
  for CornerX := 0 to 1 do
    for CornerY := 0 to 1 do
      TerrainData.CliffInNeighbourhood((OSWGeometry.Round(X) + TerrainData.Width div 2) * 2 + CornerX,
        (TerrainData.Height - (OSWGeometry.Round(Y) + TerrainData.Height div 2) + CornerY) * 2, Cell.Corners[CornerX, CornerY]);
{$ENDIF}
  DistinctCount := 0;
  for I := 0 to 3 do
  begin
    CornerX := Cell.Corners[I div 2, I mod 2];
    Found := False;
    for J := 0 to DistinctCount - 1 do
      if Values[J] = CornerX then
      begin
        Found := True;
        Break;
      end;
    if not Found then
    begin
      Values[DistinctCount] := CornerX;
      Inc(DistinctCount);
    end;
  end;
  for I := 0 to DistinctCount - 1 do
    for J := I + 1 to DistinctCount - 1 do
      if Values[I] > Values[J] then
      begin
        CornerX := Values[I];
        Values[I] := Values[J];
        Values[J] := CornerX;
      end;
  LayerCount := 0;
  for J := 0 to DistinctCount - 1 do
  begin
    Mask := 0;
    TileIndex := Values[J];
    if Values[J] = Cell.Corners[0, 0] then Inc(Mask, 8);
    if Values[J] = Cell.Corners[1, 0] then Inc(Mask, 4);
    if Values[J] = Cell.Corners[0, 1] then Inc(Mask, 2);
    if Values[J] = Cell.Corners[1, 1] then Inc(Mask);
    Tile := TerrainSet.GetTileBlock(TileIndex);
    case Tile.FTileScheme of
      tsSingle:
        begin
          if (DistinctCount = 1) or (J = 0) then Mask := 15;
          Variant := MaskToTile(Mask, Cell.Variant, XMath.TXTileType(Tile.FTileType));
          case Tile.FTileType of
            XTile.ttUsual:
              begin
                SrcX := (Variant div Tile.FCols) * Tile.FTileSize;
                SrcY := (Variant mod Tile.FCols) * Tile.FTileSize;
              end;
            XTile.ttExtended:
              begin
                SrcX := (Variant div Tile.FCols) * Tile.FTileSize;
                SrcY := (Variant mod Tile.FCols) * Tile.FTileSize;
              end;
          end;
          IssueMultMatArElement(LayerCount, Tile.FLibMatIndex, Tile.TileWidth, Tile.TileHeight, Tile.FTileSize, SrcX, SrcY, 0, True, False, tex1);
          Inc(LayerCount);
        end;
      tsDouble:
        begin
{$IFDEF HF_USE_VBO}
          SrcX := (TileX mod Tile.FRows) * Tile.FTileSize;
          SrcY := (RawY mod Tile.FRows) * Tile.FTileSize;
{$ELSE}
          SrcX := ((OSWGeometry.Round(X) + TerrainData.Width div 2) mod Tile.FRows) * Tile.FTileSize;
          SrcY := ((OSWGeometry.Round(Y) + TerrainData.Height div 2) mod Tile.FRows) * Tile.FTileSize;
{$ENDIF}
          IssueMultMatArElement(LayerCount, Tile.FLibMatIndex, Tile.TileWidth, Tile.TileHeight, Tile.FTileSize, SrcX, SrcY, 0, False, True, tex1);
          if J = 0 then
          begin
            Mask := 0;
            Variant := Mask2ToTile(Mask, Cell.Variant);
          end
          else
          begin
            if Mask = 15 then Mask := 0;
            Variant := Mask2ToTile(Mask, Cell.Variant);
          end;
          SrcX := (Variant div Tile.FAlphaCols) * Tile.FAlphaTileSize;
          SrcY := (Variant mod Tile.FAlphaCols) * Tile.FAlphaTileSize;
          if Mask = 0 then
          begin
            OffsetX := Tile.FXOffset;
            OffsetY := Tile.FYOffset;
          end
          else
          begin
            OffsetX := 0;
            OffsetY := 0;
          end;
          IssueMultAlphaMatArElement(LayerCount, Tile.FAlphaLibMatIndex, Tile.FAlphaRows * Tile.FAlphaTileSize, Tile.FAlphaCols * Tile.FAlphaTileSize, Tile.FAlphaTileSize, SrcX, SrcY, 2, True, False, tex2);
          Inc(LayerCount);
        end;
    end;
  end;
  Count := LayerCount;
end;
{ @end $812E34 }

{ @routine $8133C8 TXHeightField_SetMultMaterialLibrary }
procedure TXHeightField.SetMultMaterialLibrary(Value: TOSWMaterialLibrary);
begin
  MaterialLibrary := Value;
end;
{ @end $8133C8 }

{ @routine $8133D0 TXHeightField_Assign }
procedure TXHeightField.Assign(Source: TPersistent);
begin
  inherited Assign(Source);
  if Source is TXHeightField then
  begin
    MaterialLibrary := TXHeightField(Source).MaterialLibrary;
    OnGetFaces := TXHeightField(Source).OnGetFaces;
    FacesEnabled := TXHeightField(Source).FacesEnabled;
    OnGetHeight := TXHeightField(Source).OnGetHeight;
    Options := TXHeightField(Source).Options;
    DrawMode := TXHeightField(Source).DrawMode;
    UpwardNormals := TXHeightField(Source).UpwardNormals;
    OnTerrainChange := TXHeightField(Source).OnTerrainChange;
    ChangedFlag := TXHeightField(Source).ChangedFlag;
  end;
end;
{ @end $8133D0 }

{ @routine $81348C TXHeightField_IsRamped }
function TXHeightField.IsRamped(X, Y: Integer): Boolean;
var I, J, OtherX, OtherY: Integer;
  Level: ShortInt;
  Terrain: TXTerrainData;
begin
  if (X < 0) or (Y < 0) or (X >= TerrainData.Width * 2) or
     (Y >= TerrainData.Height * 2) or not Assigned(CliffCache) then
  begin
    Result := False;
    Exit;
  end;
  Level := CliffCache[X, Y];
  if Level > -1 then
    Result := Boolean(Level)
  else
  begin
    Terrain := TerrainData;
    Level := Terrain.GetCliffInf(X shr 1, Y shr 1).Corners[X and 1, Y and 1];
    for I := -1 to 1 do
      for J := -1 to 1 do
        if (I <> 0) or (J <> 0) then
        begin
          OtherX := X + I * 2;
          OtherY := Y + J * 2;
          if (Terrain.GetCliffInf(OtherX shr 1, OtherY shr 1).Corners[OtherX and 1, OtherY and 1] = Level + 1) and
             (Terrain.GetCliffInf(OtherX shr 1, OtherY shr 1).Flags[OtherX and 1, OtherY and 1]) then
          begin
            Result := Terrain.GetCliffInf(X shr 1, Y shr 1).Flags[X and 1, Y and 1];
            CliffCache[X, Y] := ShortInt(Result);
            Exit;
          end;
        end;
    Result := False;
    CliffCache[X, Y] := ShortInt(Result);
  end;
end;
{ @end $81348C }

{ @routine $81364C TXHeightField_GetMultTextureMode }
function TXHeightField.GetMultTextureMode: Boolean;
begin
  if Assigned(MaterialLibrary) and Assigned(OnGetFaces) then Result := FacesEnabled else Result := False;
end;
{ @end $81364C }

procedure TXHeightField.SetMultTextureMode(Value: Boolean);
begin
  FacesEnabled := Value;
end;

{ @routine $81366C TXHeightField_GetHorizonFBOEnable }
function TXHeightField.GetHorizonFBOEnable: Boolean;
begin
  Result := UseFramebuffer and GL_EXT_framebuffer_object;
end;
{ @end $81366C }

{ @routine $813688 TXHeightField_PrepareHorizonTextureFBO }
procedure TXHeightField.PrepareHorizonTextureFBO;
begin
  FieldMaterial.GetTexture.OnAllocate := FBOPrepareImage;
  FieldMaterial.GetTexture.SetCompression(tcNone);
end;
{ @end $813688 }

{ @routine $8136B4 TXHeightField_PrepareHorizonTexturePBO }
procedure TXHeightField.PrepareHorizonTexturePBO;
begin
  FieldMaterial.GetTexture.OnAllocate := nil;
  FieldMaterial.GetTexture.SetCompression(tcHighSpeed);
end;
{ @end $8136B4 }

procedure TXHeightField.SetHorizonFBOEnable(Value: Boolean);
begin
  if UseFramebuffer <> Value then
  begin
    UseFramebuffer := Value;
    if Value then PrepareHorizonTextureFBO else PrepareHorizonTexturePBO;
  end;
end;

{ @routine $8136E0 TXHeightField_FBOPrepareImage }
procedure TXHeightField.FBOPrepareImage(Sender: TObject; Target: Cardinal);
var
  Format: Integer;
begin
  if not GL_EXT_framebuffer_object then
  begin
    UseFramebuffer := False;
    PrepareHorizonTexturePBO;
    TOSWTexture(Sender).PrepareImage(Target);
    Exit;
  end;
  with TOSWTexture(Sender) do
  begin
    Format := OpenGLTextureFormat;
    glTexImage2D(Target, 0, Format, Image.GetWidth, Image.GetHeight, 0, $1908, $1401, nil);
    if IsMipMapped then glGenerateMipmapEXT(Target);
    Framebuffer.DestroyHandle;
    Framebuffer.Initialize(Target, GetHandle, Image.GetWidth, Image.GetHeight, Framebuffer.DepthBuffer, False);
  end;
end;
{ @end $8136E0 }

{ @routine $8137A4 TXHeightField_PrepareHorizonMaterial }
procedure TXHeightField.PrepareHorizonMaterial;
var
  Index: Integer;
  Default: TOSWMaterial;
begin
  Default := nil;
  Index := 1;
  if Assigned(TerrainSet) and (TerrainSet.GetDefaultTileBlock <> nil) then Index := TerrainSet.GetDefaultTileBlock.FLibMatIndex;
  if Assigned(MaterialLibrary) and (Index < MaterialLibrary.Materials.Count) then
    Default := MaterialLibrary.Materials.GetItems(Index).Material;
  if Assigned(Default) then
  begin
    FieldMaterial.GetTexture.SetFilteringQuality(Default.GetTexture.FilteringQuality);
    FieldMaterial.GetTexture.SetTextureFormat(tfRGB);
    FieldMaterial.FrontProperties.Assign(Default.FrontProperties);
    FieldMaterial.BackProperties.Assign(Default.BackProperties);
    FieldMaterial.FrontProperties.Diffuse.SetColorVector(clrWhite);
    FieldMaterial.BackProperties.Diffuse.SetColorVector(clrWhite);
    FieldMaterial.GetTexture.SetImageAlpha(Default.GetTexture.ImageAlpha);
    FieldMaterial.GetTexture.SetMinFilter(miLinearMipmapLinear);
    FieldMaterial.GetTexture.SetMagFilter(maLinear);
    FieldMaterial.GetTexture.SetDisabled(Default.GetTexture.Disabled);
    FieldMaterial.GetTexture.SetTextureMode(Default.GetTexture.TextureMode);
  end
  else
  begin
    FieldMaterial.GetTexture.SetDisabled(False);
    FieldMaterial.GetTexture.SetTextureMode(tmModulate);
    FieldMaterial.FrontProperties.Diffuse.SetColorVector(clrWhite);
    FieldMaterial.BackProperties.Diffuse.SetColorVector(clrWhite);
    FieldMaterial.GetTexture.SetMinFilter(miLinearMipmapLinear);
    FieldMaterial.GetTexture.SetMagFilter(maLinear);
  end;
  if GetHorizonFBOEnable then PrepareHorizonTextureFBO else PrepareHorizonTexturePBO;
end;
{ @end $8137A4 }

{ @routine $8139A0 TXHeightField_BuildList }
procedure TXHeightField.BuildList(var RCI: TRenderContextInfo);
begin
  if not Assigned(TerrainData) or (TerrainData.Width = 0) or (TerrainData.Height = 0) or not Assigned(MaterialLibrary) then Exit;
  if not RCI.IgnoreMaterials then
  begin
    if RCI.States.DrawState = 1 then
    begin
      if ShadowMap.LightShader.Enabled and ShadowMap.LightShader.GetGLSLSupport then
      begin
        ShadowMap.LightShader.SetShaderTarget(stNon);
        RCI.States.ApplyShader(ShadowMap.LightShader, @RCI, Self);
      end;
      BuildListMultTextureDepthExt(RCI);
      if ShadowMap.LightShader.Enabled and ShadowMap.LightShader.GetGLSLSupport then
        RCI.States.UnApplyShader(ShadowMap.LightShader, @RCI);
    end
    else BuildListMultTexture(RCI);
  end
  else if FSelfShadowing then
  begin
    glMatrixMode($1700);
    glPushMatrix;
    glTranslatef(0, 0, SelfShadowOffset);
    BuildListMultTextureDepthExt(RCI);
    glMatrixMode($1700);
    glPopMatrix;
  end;
end;
{ @end $8139A0 }

{ @routine $813AC8 TXHeightField_BuildListMultTextureDepthExt }
procedure TXHeightField.BuildListMultTextureDepthExt(var RCI: TRenderContextInfo);
const
  TerrainColorMaterialModes: array[1..4] of Cardinal = ($1600, $1200, $1201, $1602); // @addr $8FA684
var
  Minimum, Maximum: TAffineVector;
  BoundsFirst, BoundsLast: TPoint;
  X, Y, I, HalfW, HalfH, ActiveCount: Integer;
  Sector: TXHeightFieldSector;
  WasColorMaterial, WasCullFace: Boolean;
  FrontMode, BackMode, OldFace, OldMode: Cardinal;
  ActiveListPtr: PPointerObjectList;
{$IFDEF HF_USE_VBO}
  UseVBO, UseNormalsAndTex, UseColorArray, NeedDepth: Boolean;
{$ENDIF}
begin
  if not Assigned(TerrainData) or (TerrainData.Width = 0) or (TerrainData.Height = 0) or not Assigned(MaterialLibrary) then Exit;
  if Assigned(OnGetHeight) then Cache.OnGetHeight := OnGetHeight
  else if Assigned(OnSample) then Cache.OnGetHeight := Height2Field
  else Cache.OnGetHeight := DefaultHeightField;
  if Assigned(OnGetFaces) then Cache.OnGetFaces := OnGetFaces else Cache.OnGetFaces := MultMaterial2Field;
  if hfsDataSourceResized in DirtyFlags then DoInitializeSectors;
  GetQuadrangleExtents(VisibleQuad, Minimum, Maximum);
  BoundsFirst.X := PositionXToIndexSector(Minimum[0]);
  BoundsFirst.Y := PositionYToIndexSector(Minimum[2]);
  BoundsLast.X := PositionXToIndexSector(Maximum[0]);
  BoundsLast.Y := PositionYToIndexSector(Maximum[2]);
  Cache.InitializeIgnoreMaterials(StepX, StepY, SectorSize);
  HalfW := TerrainData.Width div 2;
  HalfH := TerrainData.Height div 2;
{$IFDEF HF_USE_VBO}
  UseVBO := CanUseTerrainVBO;
{$ENDIF}
  for X := BoundsFirst.X to BoundsLast.X do
  begin
    Cache.SetColumnInfo(X, X * SectorSize - HalfW, (X + 1) * SectorSize - HalfW);
    for Y := BoundsFirst.Y to BoundsLast.Y do
    begin
      Sector := Sectors[X, Y];
      if Sector.Dirty then
      begin
        Cache.SetRowInfoAndPrepare(Y, -(Y + 1) * SectorSize + HalfH, -Y * SectorSize + HalfH);
        Sector.RebuildSector(Cache, CacheMode);
      end
      else
      begin
{$IFDEF HF_USE_VBO}
        if UseVBO then
          NeedDepth := (not Assigned(Sector.DepthVBO)) or (Sector.DepthVBO.Handle = 0) or (Sector.DepthVertexCount <= 0)
        else
          NeedDepth := Sector.GetHandle = 0;
        if NeedDepth then
{$ELSE}
        if Sector.GetHandle = 0 then
{$ENDIF}
        begin
          Cache.SetRowInfoAndPrepare(Y, -(Y + 1) * SectorSize + HalfH, -Y * SectorSize + HalfH);
          Sector.RebuildSectorDepth(Cache);
        end;
      end;
      Cache.ActiveList.Add(Sector);
      TriangleCount := TriangleCount + Sector.TriangleCount;
    end;
  end;
  if (not RCI.IgnoreMaterials) and ((hfoTwoSided in Options) or (DrawMode <> hfcmNone)) then
  begin
    if hfoTwoSided in Options then
    begin
      WasCullFace := stCullFace in RCI.States.EnabledStates;
      FrontMode := RCI.States.FrontPolygonMode;
      BackMode := RCI.States.BackPolygonMode;
      RCI.States.Disable(stCullFace);
      RCI.States.SetGLPolygonMode($408, $1B02);
    end;
    if DrawMode <> hfcmNone then
    begin
      WasColorMaterial := stColorMaterial in RCI.States.EnabledStates;
      OldFace := RCI.States.ColorMaterialFace;
      OldMode := RCI.States.ColorMaterialMode;
      RCI.States.Enable(stColorMaterial);
      RCI.States.SetGLColorMaterial($408, TerrainColorMaterialModes[Ord(DrawMode)]);
      RCI.States.ResetGLMaterialColors;
    end;
  end;
  ActiveCount := Cache.ActiveList.Count;
  if (TerrainMode <> tdmHidden) and (ActiveCount > 0) then
  begin
    if not RCI.IgnoreMaterials then FieldMaterial.Apply(RCI);
    ActiveListPtr := Cache.ActiveList.List;
{$IFDEF HF_USE_VBO}
    if UseVBO then
    begin
      UseNormalsAndTex := not RCI.IgnoreMaterials;
      UseColorArray := UseNormalsAndTex and (DrawMode <> hfcmNone);
      glEnableClientState(HF_GL_VERTEX_ARRAY);
      if UseNormalsAndTex then
      begin
        glEnableClientState(HF_GL_NORMAL_ARRAY);
        glClientActiveTextureARB(HF_GL_TEXTURE0_ARB);
        glEnableClientState(HF_GL_TEXTURE_COORD_ARRAY);
      end;
      if UseColorArray then
        glEnableClientState(HF_GL_COLOR_ARRAY);
      try
        for I := 0 to ActiveCount - 1 do
        begin
          Sector := TXHeightFieldSector(ActiveListPtr^[I]);
          if Assigned(Sector.DepthVBO) and (Sector.DepthVBO.Handle <> 0) and (Sector.DepthVertexCount > 0) then
          begin
            glBindBufferARB(HF_GL_ARRAY_BUFFER_ARB, Cardinal(Sector.DepthVBO.Handle));
            glVertexPointer(3, HF_GL_FLOAT, SizeOf(TXHeightFieldDepthVertex), Pointer(PtrUInt(0)));
            if UseNormalsAndTex then
            begin
              glNormalPointer(HF_GL_FLOAT, SizeOf(TXHeightFieldDepthVertex), Pointer(PtrUInt(12)));
              glTexCoordPointer(2, HF_GL_FLOAT, SizeOf(TXHeightFieldDepthVertex), Pointer(PtrUInt(40)));
            end;
            if UseColorArray then
              glColorPointer(4, HF_GL_FLOAT, SizeOf(TXHeightFieldDepthVertex), Pointer(PtrUInt(24)));
            glDrawArrays(HF_GL_TRIANGLE_STRIP, 0, Sector.DepthVertexCount);
          end;
          vMeshesRenderCount := vMeshesRenderCount + 1;
          vMeshesTriangleCount := vMeshesTriangleCount + Sector.TriangleCount;
        end;
      finally
        glBindBufferARB(HF_GL_ARRAY_BUFFER_ARB, 0);
        if UseColorArray then
          glDisableClientState(HF_GL_COLOR_ARRAY);
        if UseNormalsAndTex then
        begin
          glClientActiveTextureARB(HF_GL_TEXTURE0_ARB);
          glDisableClientState(HF_GL_TEXTURE_COORD_ARRAY);
          glDisableClientState(HF_GL_NORMAL_ARRAY);
        end;
        glDisableClientState(HF_GL_VERTEX_ARRAY);
      end;
    end
    else
{$ENDIF}
    for I := 0 to ActiveCount - 1 do
    begin
      Sector := TXHeightFieldSector(ActiveListPtr^[I]);
      glCallList(Sector.GetHandle);
      vMeshesRenderCount := vMeshesRenderCount + 1;
      vMeshesTriangleCount := vMeshesTriangleCount + Sector.TriangleCount;
    end;
    if not RCI.IgnoreMaterials then FieldMaterial.UnApply(RCI);
  end;
  if (not RCI.IgnoreMaterials) and ((hfoTwoSided in Options) or (DrawMode <> hfcmNone)) then
  begin
    if hfoTwoSided in Options then
    begin
      RCI.States.SetGLState(stCullFace, WasCullFace);
      if FrontMode > 0 then RCI.States.SetGLPolygonMode($404, FrontMode);
      if BackMode > 0 then RCI.States.SetGLPolygonMode($405, BackMode);
    end;
    if DrawMode <> hfcmNone then
    begin
      RCI.States.SetGLState(stColorMaterial, WasColorMaterial);
      RCI.States.SetGLColorMaterial(OldFace, OldMode);
    end;
  end;
end;
{ @end $813AC8 }

{ @routine $813FF0 TXHeightField_BuildListMultTextureDepth }
procedure TXHeightField.BuildListMultTextureDepth(var RCI: TRenderContextInfo);
const
  ClippedColorMaterialModes: array[1..4] of Cardinal = ($1600, $1200, $1201, $1602); // @addr $8FA694
var
  Minimum, Maximum: TAffineVector;
  BoundsFirst, BoundsLast: TPoint;
  VisibleMinimum, VisibleMaximum: TAffineVector;
  VisibleBoundsFirst, VisibleBoundsLast: TPoint;
  X, Y, I, HalfW, HalfH, ActiveCount: Integer;
  Sector: TXHeightFieldSector;
  WasColorMaterial, WasCullFace: Boolean;
  FrontMode, BackMode, OldFace, OldMode: Cardinal;
  Center: TAffineVector;
  Radius, HalfWf, HalfHf, HalfSector: Single;
  ActiveListPtr: PPointerObjectList;
{$IFDEF HF_USE_VBO}
  UseVBO, UseColorArray, NeedDepth: Boolean;
{$ENDIF}
begin
  if not Assigned(TerrainData) or (TerrainData.Width = 0) or (TerrainData.Height = 0) or not Assigned(MaterialLibrary) then Exit;
  if Assigned(OnGetHeight) then Cache.OnGetHeight := OnGetHeight
  else if Assigned(OnSample) then Cache.OnGetHeight := Height2Field
  else Cache.OnGetHeight := DefaultHeightField;
  if Assigned(OnGetFaces) then Cache.OnGetFaces := OnGetFaces else Cache.OnGetFaces := MultMaterial2Field;
  if hfsDataSourceResized in DirtyFlags then DoInitializeSectors;
  GetQuadrangleExtents(ClipQuad, Minimum, Maximum);
  BoundsFirst.X := PositionXToIndexSector(Minimum[0]);
  BoundsFirst.Y := PositionYToIndexSector(Minimum[2]);
  BoundsLast.X := PositionXToIndexSector(Maximum[0]);
  BoundsLast.Y := PositionYToIndexSector(Maximum[2]);
  GetQuadrangleExtents(VisibleQuad, VisibleMinimum, VisibleMaximum);
  VisibleBoundsFirst.X := PositionXToIndexSector(VisibleMinimum[0]);
  VisibleBoundsFirst.Y := PositionYToIndexSector(VisibleMinimum[2]);
  VisibleBoundsLast.X := PositionXToIndexSector(VisibleMaximum[0]);
  VisibleBoundsLast.Y := PositionYToIndexSector(VisibleMaximum[2]);
  Cache.InitializeIgnoreMaterials(StepX, StepY, SectorSize);
  HalfW := TerrainData.Width div 2;
  HalfH := TerrainData.Height div 2;
  HalfWf := TerrainData.Width * 0.5;
  HalfHf := TerrainData.Height * 0.5;
  HalfSector := SectorSize * 0.5;
  Radius := Sqrt(Sqr(SectorSize) * 0.5);
  Center[1] := 0;
{$IFDEF HF_USE_VBO}
  UseVBO := CanUseTerrainVBO;
{$ENDIF}
  for X := BoundsFirst.X to BoundsLast.X do
  begin
    Cache.SetColumnInfo(X, X * SectorSize - HalfW, (X + 1) * SectorSize - HalfW);
    Center[0] := X * SectorSize - HalfWf + HalfSector;
    for Y := BoundsFirst.Y to BoundsLast.Y do
    begin
      Center[2] := Y * SectorSize - HalfHf + HalfSector;
      if (X < VisibleBoundsFirst.X) or (X > VisibleBoundsLast.X) or (Y < VisibleBoundsFirst.Y) or (Y > VisibleBoundsLast.Y) or
         (PlaneEvaluatePoint1(RCI.Frustum.Planes.pFar, Center) <= Radius) then
      begin
        Sector := Sectors[X, Y];
        if Sector.Dirty then
        begin
          Cache.SetRowInfoAndPrepare(Y, -(Y + 1) * SectorSize + HalfH, -Y * SectorSize + HalfH);
          Sector.RebuildSector(Cache, CacheMode);
        end
        else
        begin
{$IFDEF HF_USE_VBO}
          if UseVBO then
            NeedDepth := (not Assigned(Sector.DepthVBO)) or (Sector.DepthVBO.Handle = 0) or (Sector.DepthVertexCount <= 0)
          else
            NeedDepth := Sector.GetHandle = 0;
          if NeedDepth then
{$ELSE}
          if Sector.GetHandle = 0 then
{$ENDIF}
          begin
            Cache.SetRowInfoAndPrepare(Y, -(Y + 1) * SectorSize + HalfH, -Y * SectorSize + HalfH);
            Sector.RebuildSectorDepth(Cache);
          end;
        end;
        Cache.ActiveList.Add(Sector);
        TriangleCount := TriangleCount + Sector.TriangleCount;
      end;
    end;
  end;
  if ((hfoTwoSided in Options) or (DrawMode <> hfcmNone)) then
  begin
    if hfoTwoSided in Options then
    begin
      WasCullFace := stCullFace in RCI.States.EnabledStates;
      FrontMode := RCI.States.FrontPolygonMode;
      BackMode := RCI.States.BackPolygonMode;
      RCI.States.Disable(stCullFace);
      RCI.States.SetGLPolygonMode($408, $1B02);
    end;
    if DrawMode <> hfcmNone then
    begin
      WasColorMaterial := stColorMaterial in RCI.States.EnabledStates;
      OldFace := RCI.States.ColorMaterialFace;
      OldMode := RCI.States.ColorMaterialMode;
      RCI.States.Enable(stColorMaterial);
      RCI.States.SetGLColorMaterial($408, ClippedColorMaterialModes[Ord(DrawMode)]);
      RCI.States.ResetGLMaterialColors;
    end;
  end;
  ActiveCount := Cache.ActiveList.Count;
  if (TerrainMode <> tdmHidden) and (ActiveCount > 0) then
  begin
    FieldMaterial.Apply(RCI);
    ActiveListPtr := Cache.ActiveList.List;
{$IFDEF HF_USE_VBO}
    if UseVBO then
    begin
      UseColorArray := (DrawMode <> hfcmNone);
      glEnableClientState(HF_GL_VERTEX_ARRAY);
      glEnableClientState(HF_GL_NORMAL_ARRAY);
      glClientActiveTextureARB(HF_GL_TEXTURE0_ARB);
      glEnableClientState(HF_GL_TEXTURE_COORD_ARRAY);
      if UseColorArray then
        glEnableClientState(HF_GL_COLOR_ARRAY);
      try
        for I := 0 to ActiveCount - 1 do
        begin
          Sector := TXHeightFieldSector(ActiveListPtr^[I]);
          if Assigned(Sector.DepthVBO) and (Sector.DepthVBO.Handle <> 0) and (Sector.DepthVertexCount > 0) then
          begin
            glBindBufferARB(HF_GL_ARRAY_BUFFER_ARB, Cardinal(Sector.DepthVBO.Handle));
            glVertexPointer(3, HF_GL_FLOAT, SizeOf(TXHeightFieldDepthVertex), Pointer(PtrUInt(0)));
            glNormalPointer(HF_GL_FLOAT, SizeOf(TXHeightFieldDepthVertex), Pointer(PtrUInt(12)));
            glTexCoordPointer(2, HF_GL_FLOAT, SizeOf(TXHeightFieldDepthVertex), Pointer(PtrUInt(40)));
            if UseColorArray then
              glColorPointer(4, HF_GL_FLOAT, SizeOf(TXHeightFieldDepthVertex), Pointer(PtrUInt(24)));
            glDrawArrays(HF_GL_TRIANGLE_STRIP, 0, Sector.DepthVertexCount);
          end;
          vMeshesRenderCount := vMeshesRenderCount + 1;
          vMeshesTriangleCount := vMeshesTriangleCount + Sector.TriangleCount;
        end;
      finally
        glBindBufferARB(HF_GL_ARRAY_BUFFER_ARB, 0);
        if UseColorArray then
          glDisableClientState(HF_GL_COLOR_ARRAY);
        glClientActiveTextureARB(HF_GL_TEXTURE0_ARB);
        glDisableClientState(HF_GL_TEXTURE_COORD_ARRAY);
        glDisableClientState(HF_GL_NORMAL_ARRAY);
        glDisableClientState(HF_GL_VERTEX_ARRAY);
      end;
    end
    else
{$ENDIF}
    for I := 0 to ActiveCount - 1 do
    begin
      Sector := TXHeightFieldSector(ActiveListPtr^[I]);
      glCallList(Sector.GetHandle);
      vMeshesRenderCount := vMeshesRenderCount + 1;
      vMeshesTriangleCount := vMeshesTriangleCount + Sector.TriangleCount;
    end;
    FieldMaterial.UnApply(RCI);
  end;
  if ((hfoTwoSided in Options) or (DrawMode <> hfcmNone)) then
  begin
    if hfoTwoSided in Options then
    begin
      RCI.States.SetGLState(stCullFace, WasCullFace);
      if FrontMode > 0 then RCI.States.SetGLPolygonMode($404, FrontMode);
      if BackMode > 0 then RCI.States.SetGLPolygonMode($405, BackMode);
    end;
    if DrawMode <> hfcmNone then
    begin
      RCI.States.SetGLState(stColorMaterial, WasColorMaterial);
      RCI.States.SetGLColorMaterial(OldFace, OldMode);
    end;
  end;
end;
{ @end $813FF0 }

{ @routine $814EF8 TXHeightField_BuildListMultTexture }
procedure TXHeightField.BuildListMultTexture(var RCI: TRenderContextInfo);
const
  DetailColorMaterialModes: array[1..4] of Cardinal = ($1600, $1200, $1201, $1602); // @addr $8FA6A4
var
  BoundsFirst, BoundsLast: TPoint;
  X, Y, I, J, HalfW, HalfH, MatCount, GroupCount: Integer;
  Sector: TXHeightFieldSector;
  Group: TXHeightFieldFaceGroup;
  Groups: TPersistentObjectList;
  MatLists, SectorGroups, GroupList: PPointerObjectList;
  SeasonSet: TXSeasonSet;
  TexMatIdentity: Boolean;
  OldDepth: TComparisonFunction;
  SavedColor: TVector;
  OldWidth: Single;
  WasColorMaterial, WasCullFace, WasLighting: Boolean;
  FrontMode, BackMode, OldFace, OldMode: Cardinal;
  Material: TOSWLibMaterial;
  ProgramObject: TObject;
  ShaderID: Integer;
  Target: TXShaderTarget;
{$IFDEF HF_USE_VBO}
  UseVBO, UseColorArray, UseTexCoords, IsMultiTex, Tex1ArrayEnabled: Boolean;
  BoundVBO, VBOHandle: Cardinal;
{$ENDIF}
  // @nested $8145E4 RenderGrid
  procedure RenderGrid(XStride, YStride: Integer; LineColor: TVector; Lift: Single); // @addr $8145E4 @ida "void __userpurge $name(int XStride@<eax>, int YStride@<edx>, float *LineColor@<ecx>, float Lift);"
  var
    I: Integer;
    Sector: TXHeightFieldSector;
    DX, DY: Single;
    Cell: TCacheCellData;
  begin
    glColor3fv(@LineColor);
    for I := Cache.ActiveList.Count - 1 downto 0 do
    begin
      Sector := TXHeightFieldSector(Cache.ActiveList[I]);
      DX := (Sector.MaxX - Sector.MinX) / Sector.Columns;
      DY := (Sector.MaxY - Sector.MinY) / Sector.Rows;
      Cell.X := Sector.MinX;
      while Cell.X <= Sector.MaxX do
      begin
        glBegin(3);
        Cell.Y := Sector.MinY;
        while Cell.Y <= Sector.MaxY do
        begin
          Cache.OnGetHeight(Cell.X, Cell.Y, Cell.Z, Cell.Color, Cell.TextureCoord);
          glVertex3f(Cell.X, Cell.Y, Cell.Z + Lift);
          Cell.Y := Cell.Y + DY;
        end;
        glEnd;
        Cell.X := Cell.X + XStride * DX;
      end;
      Cell.Y := Sector.MinY;
      while Cell.Y <= Sector.MaxY do
      begin
        glBegin(3);
        Cell.X := Sector.MinX;
        while Cell.X <= Sector.MaxX do
        begin
          Cache.OnGetHeight(Cell.X, Cell.Y, Cell.Z, Cell.Color, Cell.TextureCoord);
          glVertex3f(Cell.X, Cell.Y, Cell.Z + Lift);
          Cell.X := Cell.X + DX;
        end;
        glEnd;
        Cell.Y := Cell.Y + YStride * DY;
      end;
    end;
  end;

  // @nested $814770 RenderNormals
  procedure RenderNormals(LineColor: TVector; LineLength: Single); // @addr $814770 @ida "void __userpurge $name(float *LineColor@<eax>, float LineLength);"
  var
    I: Integer;
    Sector: TXHeightFieldSector;
    DX, DY: Single;
    Cell: TCacheCellData;
    Left, Bottom, Right, Top: Single;
    SlopeX, SlopeY: Single;
    NX, NY, NormalZ: Integer;
  begin
    glColor3fv(@LineColor);
    if not UpwardNormals then NormalZ := -1 else NormalZ := 1;
    for I := Cache.ActiveList.Count - 1 downto 0 do
    begin
      Sector := TXHeightFieldSector(Cache.ActiveList[I]);
      DX := (Sector.MaxX - Sector.MinX) / Sector.Columns;
      DY := (Sector.MaxY - Sector.MinY) / Sector.Rows;
      Cell.X := Sector.MinX;
      while Cell.X <= Sector.MaxX do
      begin
        glBegin(1);
        Cell.Y := Sector.MinY;
        with TerrainData do
          while Cell.Y <= Sector.MaxY do
          begin
            Cache.OnGetHeight(Cell.X, Cell.Y, Cell.Z, Cell.Color, Cell.TextureCoord);
            Cache.OnGetHeight(Cell.X - DX, Cell.Y, Left, Cell.Color, Cell.TextureCoord);
            Cache.OnGetHeight(Cell.X + DX, Cell.Y, Right, Cell.Color, Cell.TextureCoord);
            Cache.OnGetHeight(Cell.X, Cell.Y - DY, Bottom, Cell.Color, Cell.TextureCoord);
            Cache.OnGetHeight(Cell.X, Cell.Y + DY, Top, Cell.Color, Cell.TextureCoord);
            NX := 0;
            NY := 0;
            SlopeX := 0;
            SlopeY := 0;
            if not Assigned(GetCliffProxy(OSWGeometry.Round(Cell.X - 1) + Width div 2, Height div 2 - OSWGeometry.Round(Cell.Y))) or
               not Assigned(GetCliffProxy(OSWGeometry.Round(Cell.X - 1) + Width div 2, Height div 2 - OSWGeometry.Round(Cell.Y)).MasterObject) or
               not Assigned(GetCliffProxy(OSWGeometry.Round(Cell.X - 1) + Width div 2, Height div 2 - OSWGeometry.Round(Cell.Y + 1))) or
               not Assigned(GetCliffProxy(OSWGeometry.Round(Cell.X - 1) + Width div 2, Height div 2 - OSWGeometry.Round(Cell.Y + 1)).MasterObject) then
            begin
              SlopeX := (Left - Cell.Z) * 1;
              Inc(NX);
            end;
            if not Assigned(GetCliffProxy(OSWGeometry.Round(Cell.X) + Width div 2, Height div 2 - OSWGeometry.Round(Cell.Y))) or
               not Assigned(GetCliffProxy(OSWGeometry.Round(Cell.X) + Width div 2, Height div 2 - OSWGeometry.Round(Cell.Y)).MasterObject) or
               not Assigned(GetCliffProxy(OSWGeometry.Round(Cell.X) + Width div 2, Height div 2 - OSWGeometry.Round(Cell.Y + 1))) or
               not Assigned(GetCliffProxy(OSWGeometry.Round(Cell.X) + Width div 2, Height div 2 - OSWGeometry.Round(Cell.Y + 1)).MasterObject) then
            begin
              SlopeX := SlopeX + (Cell.Z - Right) * 1;
              Inc(NX);
            end;
            if not Assigned(GetCliffProxy(OSWGeometry.Round(Cell.X - 1) + Width div 2, Height div 2 - OSWGeometry.Round(Cell.Y))) or
               not Assigned(GetCliffProxy(OSWGeometry.Round(Cell.X - 1) + Width div 2, Height div 2 - OSWGeometry.Round(Cell.Y)).MasterObject) or
               not Assigned(GetCliffProxy(OSWGeometry.Round(Cell.X) + Width div 2, Height div 2 - OSWGeometry.Round(Cell.Y))) or
               not Assigned(GetCliffProxy(OSWGeometry.Round(Cell.X) + Width div 2, Height div 2 - OSWGeometry.Round(Cell.Y)).MasterObject) then
            begin
              SlopeY := (Bottom - Cell.Z) * 1;
              Inc(NY);
            end;
            if not Assigned(GetCliffProxy(OSWGeometry.Round(Cell.X - 1) + Width div 2, Height div 2 - OSWGeometry.Round(Cell.Y + 1))) or
               not Assigned(GetCliffProxy(OSWGeometry.Round(Cell.X - 1) + Width div 2, Height div 2 - OSWGeometry.Round(Cell.Y + 1)).MasterObject) or
               not Assigned(GetCliffProxy(OSWGeometry.Round(Cell.X) + Width div 2, Height div 2 - OSWGeometry.Round(Cell.Y + 1))) or
               not Assigned(GetCliffProxy(OSWGeometry.Round(Cell.X) + Width div 2, Height div 2 - OSWGeometry.Round(Cell.Y + 1)).MasterObject) then
            begin
              SlopeY := SlopeY + (Cell.Z - Top) * 1;
              Inc(NY);
            end;
            if (NX > 0) and (NY > 0) then
              Cell.Normal := VectorNormalize(AffineVectorMake(SlopeX / NX, SlopeY / NY, NormalZ))
            else Cell.Normal := ZVector;
            glVertex3f(Cell.X, Cell.Y, Cell.Z);
            glVertex3f(Cell.X + Cell.Normal[0] * LineLength,
              Cell.Y + Cell.Normal[1] * LineLength, Cell.Z + Cell.Normal[2] * LineLength);
            Cell.Y := Cell.Y + DY;
          end;
        glEnd;
        Cell.X := Cell.X + DX;
      end;
    end;
  end;

begin
  if not Assigned(TerrainData) or (TerrainData.Width = 0) or (TerrainData.Height = 0) or not Assigned(MaterialLibrary) then Exit;
  if Assigned(OnGetHeight) then Cache.OnGetHeight := OnGetHeight
  else if Assigned(OnSample) then Cache.OnGetHeight := Height2Field
  else Cache.OnGetHeight := DefaultHeightField;
  if Assigned(OnGetFaces) then Cache.OnGetFaces := OnGetFaces else Cache.OnGetFaces := MultMaterial2Field;
  if hfsDataSourceResized in DirtyFlags then DoInitializeSectors;
  GetQuadrangleExtents(VisibleQuad, VisibleMinimum, VisibleMaximum);
  BoundsFirst.X := PositionXToIndexSector(VisibleMinimum[0]);
  BoundsFirst.Y := PositionYToIndexSector(VisibleMinimum[2]);
  BoundsLast.X := PositionXToIndexSector(VisibleMaximum[0]);
  BoundsLast.Y := PositionYToIndexSector(VisibleMaximum[2]);
  Cache.Initialize(StepX, StepY, SectorSize);
  HalfW := TerrainData.Width div 2;
  HalfH := TerrainData.Height div 2;
  MatLists := Cache.MaterialLists.List;
  MatCount := Cache.MaterialLists.Count;
{$IFDEF HF_USE_VBO}
  UseVBO := CanUseTerrainVBO;
{$ENDIF}
  if Assigned(Sectors) then
    for X := BoundsFirst.X to BoundsLast.X do
  begin
    Cache.SetColumnInfo(X, X * SectorSize - HalfW, (X + 1) * SectorSize - HalfW);
    for Y := BoundsFirst.Y to BoundsLast.Y do
    begin
      Sector := Sectors[X, Y];
{$IFDEF HF_USE_VBO}
      if UseVBO then
      begin
        if (not Sector.Dirty) and (Sector.FaceGroups.Count > 0) and
           ((not Assigned(Sector.DetailVBO)) or (Sector.DetailVBO.Handle = 0)) then
          Sector.Dirty := True;
        if Sector.Dirty then
        begin
          Cache.SetRowInfoAndPrepare(Y, -(Y + 1) * SectorSize + HalfH, -Y * SectorSize + HalfH);
          Sector.RebuildSector(Cache, CacheMode);
        end;
        if (Sector.FaceGroups.Count > 0) and Assigned(Sector.DetailVBO) and (Sector.DetailVBO.Handle <> 0) then
        begin
          SectorGroups := Sector.FaceGroups.List;
          for I := Sector.FaceGroups.Count - 1 downto 0 do
          begin
            Group := TXHeightFieldFaceGroup(SectorGroups^[I]);
            if (Group.MaterialIndex >= 0) and (Group.MaterialIndex < MatCount) then
              TPersistentObjectList(MatLists^[Group.MaterialIndex]).Add(Group);
          end;
        end;
      end
      else
      begin
        if Sector.Dirty then
        begin
          Cache.SetRowInfoAndPrepare(Y, -(Y + 1) * SectorSize + HalfH, -Y * SectorSize + HalfH);
          Sector.RebuildSector(Cache, CacheMode);
        end;
        SectorGroups := Sector.FaceGroups.List;
        for I := Sector.FaceGroups.Count - 1 downto 0 do
        begin
          Group := TXHeightFieldFaceGroup(SectorGroups^[I]);
          if not Assigned(Group.DisplayList) or (Group.DisplayList.Handle = 0) then
          begin
            Sector.Dirty := True;
            Break;
          end;
          if (Group.MaterialIndex >= 0) and (Group.MaterialIndex < MatCount) then
            TPersistentObjectList(MatLists^[Group.MaterialIndex]).Add(Group);
        end;
        if Sector.Dirty then
        begin
          Cache.SetRowInfoAndPrepare(Y, -(Y + 1) * SectorSize + HalfH, -Y * SectorSize + HalfH);
          Sector.RebuildSector(Cache, CacheMode);
          SectorGroups := Sector.FaceGroups.List;
          for I := Sector.FaceGroups.Count - 1 downto 0 do
          begin
            Group := TXHeightFieldFaceGroup(SectorGroups^[I]);
            if (Group.MaterialIndex >= 0) and (Group.MaterialIndex < MatCount) then
              TPersistentObjectList(MatLists^[Group.MaterialIndex]).Add(Group);
          end;
        end;
      end;
{$ELSE}
      if Sector.Dirty then
      begin
        Cache.SetRowInfoAndPrepare(Y, -(Y + 1) * SectorSize + HalfH, -Y * SectorSize + HalfH);
        Sector.RebuildSector(Cache, CacheMode);
      end;
      SectorGroups := Sector.FaceGroups.List;
      for I := Sector.FaceGroups.Count - 1 downto 0 do
      begin
        Group := TXHeightFieldFaceGroup(SectorGroups^[I]);
        if not Assigned(Group.DisplayList) or (Group.DisplayList.Handle = 0) then
        begin
          Sector.Dirty := True;
          Break;
        end;
        if (Group.MaterialIndex >= 0) and (Group.MaterialIndex < MatCount) then
          TPersistentObjectList(MatLists^[Group.MaterialIndex]).Add(Group);
      end;
      if Sector.Dirty then
      begin
        Cache.SetRowInfoAndPrepare(Y, -(Y + 1) * SectorSize + HalfH, -Y * SectorSize + HalfH);
        Sector.RebuildSector(Cache, CacheMode);
        SectorGroups := Sector.FaceGroups.List;
        for I := Sector.FaceGroups.Count - 1 downto 0 do
        begin
          Group := TXHeightFieldFaceGroup(SectorGroups^[I]);
          if (Group.MaterialIndex >= 0) and (Group.MaterialIndex < MatCount) then
            TPersistentObjectList(MatLists^[Group.MaterialIndex]).Add(Group);
        end;
      end;
{$ENDIF}
      Cache.ActiveList.Add(Sector);
      TriangleCount := TriangleCount + Sector.DetailTriangleCount;
    end;
  end;
  if ((hfoTwoSided in Options) or (DrawMode <> hfcmNone)) then
  begin
    if hfoTwoSided in Options then
    begin
      WasCullFace := stCullFace in RCI.States.EnabledStates;
      FrontMode := RCI.States.FrontPolygonMode;
      BackMode := RCI.States.BackPolygonMode;
      RCI.States.Disable(stCullFace);
      RCI.States.SetGLPolygonMode($408, $1B02);
    end;
    if DrawMode <> hfcmNone then
    begin
      WasColorMaterial := stColorMaterial in RCI.States.EnabledStates;
      OldFace := RCI.States.ColorMaterialFace;
      OldMode := RCI.States.ColorMaterialMode;
      RCI.States.Enable(stColorMaterial);
      RCI.States.SetGLColorMaterial($408, DetailColorMaterialModes[Ord(DrawMode)]);
      RCI.States.ResetGLMaterialColors;
    end;
  end;
  if TerrainMode <> tdmHidden then
  begin
    OldDepth := RCI.States.DepthFunc;
    RCI.States.SetDepthFunc(cfLEqual);
    if Assigned(Map) then
    begin
      SeasonSet := TXMap(Map).FSeasonSet;
      TexMatIdentity := SeasonSet.TextureMatrixIdentity;
    end
    else
    begin
      SeasonSet := nil;
      TexMatIdentity := True;
    end;
{$IFDEF HF_USE_VBO}
    if UseVBO then
    begin
      UseColorArray := (DrawMode <> hfcmNone);
      UseTexCoords := (hfoTextureCoordinates in Options);
      Tex1ArrayEnabled := False;
      BoundVBO := 0;
      glEnableClientState(HF_GL_VERTEX_ARRAY);
      glEnableClientState(HF_GL_NORMAL_ARRAY);
      if UseColorArray then
        glEnableClientState(HF_GL_COLOR_ARRAY);
      if UseTexCoords then
      begin
        glClientActiveTextureARB(HF_GL_TEXTURE0_ARB);
        glEnableClientState(HF_GL_TEXTURE_COORD_ARRAY);
      end;
      try
        for I := 0 to MatCount - 1 do
        begin
          Groups := TPersistentObjectList(MatLists^[I]);
          GroupCount := Groups.Count;
          if GroupCount > 0 then
          begin
            Material := MaterialLibrary.Materials.GetItems(I);
            if TexMatIdentity then Material.Apply(RCI)
            else Material.ApplyCustTexMatrix(RCI, SeasonSet.TextureMatrix);
            IsMultiTex := Cache.Texture2Name(I);
            if not IsMultiTex then
            begin
              glTexParameteri($DE1, $2802, $812F);
              glTexParameteri($DE1, $2803, $812F);
            end;
            if TerrainMode = tdmWireframe then RCI.States.SetGLPolygonMode($408, $1B01);
            if UseTexCoords and (IsMultiTex <> Tex1ArrayEnabled) then
            begin
              glClientActiveTextureARB(HF_GL_TEXTURE1_ARB);
              if IsMultiTex then
              begin
                glEnableClientState(HF_GL_TEXTURE_COORD_ARRAY);
                BoundVBO := 0;
              end
              else
                glDisableClientState(HF_GL_TEXTURE_COORD_ARRAY);
              glClientActiveTextureARB(HF_GL_TEXTURE0_ARB);
              Tex1ArrayEnabled := IsMultiTex;
            end;
            GroupList := Groups.List;
            for J := GroupCount - 1 downto 0 do
            begin
              Group := TXHeightFieldFaceGroup(GroupList^[J]);
              if (Group.VBOVertexCount > 0) and Assigned(Group.Sector) and
                 Assigned(Group.Sector.DetailVBO) and (Group.Sector.DetailVBO.Handle <> 0) then
              begin
                VBOHandle := Cardinal(Group.Sector.DetailVBO.Handle);
                if VBOHandle <> BoundVBO then
                begin
                  glBindBufferARB(HF_GL_ARRAY_BUFFER_ARB, VBOHandle);
                  BoundVBO := VBOHandle;
                  glVertexPointer(3, HF_GL_FLOAT, SizeOf(TXHeightFieldDetailVertex), Pointer(PtrUInt(0)));
                  glNormalPointer(HF_GL_FLOAT, SizeOf(TXHeightFieldDetailVertex), Pointer(PtrUInt(12)));
                  if UseColorArray then
                    glColorPointer(4, HF_GL_FLOAT, SizeOf(TXHeightFieldDetailVertex), Pointer(PtrUInt(24)));
                  if UseTexCoords then
                  begin
                    glClientActiveTextureARB(HF_GL_TEXTURE0_ARB);
                    glTexCoordPointer(2, HF_GL_FLOAT, SizeOf(TXHeightFieldDetailVertex), Pointer(PtrUInt(40)));
                    if IsMultiTex then
                    begin
                      glClientActiveTextureARB(HF_GL_TEXTURE1_ARB);
                      glTexCoordPointer(2, HF_GL_FLOAT, SizeOf(TXHeightFieldDetailVertex), Pointer(PtrUInt(48)));
                      glClientActiveTextureARB(HF_GL_TEXTURE0_ARB);
                    end;
                  end;
                end;
                glDrawArrays(HF_GL_TRIANGLES, Group.VBOFirstVertex, Group.VBOVertexCount);
              end;
              vMeshesRenderCount := vMeshesRenderCount + 1;
            end;
            if TexMatIdentity then Material.UnApply(RCI)
            else Material.UnApplyCustTexMatrix(RCI);
          end;
        end;
      finally
        glBindBufferARB(HF_GL_ARRAY_BUFFER_ARB, 0);
        if UseTexCoords then
        begin
          if Tex1ArrayEnabled then
          begin
            glClientActiveTextureARB(HF_GL_TEXTURE1_ARB);
            glDisableClientState(HF_GL_TEXTURE_COORD_ARRAY);
          end;
          glClientActiveTextureARB(HF_GL_TEXTURE0_ARB);
          glDisableClientState(HF_GL_TEXTURE_COORD_ARRAY);
        end;
        if UseColorArray then
          glDisableClientState(HF_GL_COLOR_ARRAY);
        glDisableClientState(HF_GL_NORMAL_ARRAY);
        glDisableClientState(HF_GL_VERTEX_ARRAY);
      end;
    end
    else
{$ENDIF}
    for I := 0 to MatCount - 1 do
    begin
      Groups := TPersistentObjectList(MatLists^[I]);
      GroupCount := Groups.Count;
      if GroupCount > 0 then
      begin
        Material := MaterialLibrary.Materials.GetItems(I);
        if TexMatIdentity then Material.Apply(RCI)
        else Material.ApplyCustTexMatrix(RCI, SeasonSet.TextureMatrix);
        if not Cache.Texture2Name(I) then
        begin
          glTexParameteri($DE1, $2802, $812F);
          glTexParameteri($DE1, $2803, $812F);
        end;
        if TerrainMode = tdmWireframe then RCI.States.SetGLPolygonMode($408, $1B01);
        GroupList := Groups.List;
        for J := GroupCount - 1 downto 0 do
        begin
          glCallList(TXHeightFieldFaceGroup(GroupList^[J]).GetHandle);
          vMeshesRenderCount := vMeshesRenderCount + 1;
        end;
        if TexMatIdentity then Material.UnApply(RCI)
        else Material.UnApplyCustTexMatrix(RCI);
      end;
    end;
    RCI.States.SetDepthFunc(OldDepth);
    vMeshesTriangleCount := vMeshesTriangleCount + TriangleCount;
  end;
  if not (tgeNone in DebugFlags) and (DebugFlags <> []) then
  begin
    ProgramObject := ShadowMap.LightShader.GetAppliedShader;
    ShaderID := ShadowMap.LightShader.ShaderID;
    Target := ShadowMap.LightShader.ShaderTarget;
    if Assigned(ProgramObject) then RCI.States.UnApplyShader(ShadowMap.LightShader, @RCI);
    WasLighting := stLighting in RCI.States.EnabledStates;
    OldWidth := RCI.States.LineWidth;
    OldDepth := RCI.States.DepthFunc;
    glGetFloatv($B00, @SavedColor);
    RCI.States.Disable(stLighting);
    RCI.States.SetLineWidth(1);
    RCI.States.SetDepthFunc(cfLEqual);
    if tgeSmall in DebugFlags then RenderGrid(1, 1, clrWhite, 0.05);
    if tgeMedium in DebugFlags then RenderGrid(2, 2, clrDarkSlateBlue, 0.05);
    if tgeLarge in DebugFlags then RenderGrid(4, 4, clrYellow, 0.05);
    if tgeSector in DebugFlags then RenderGrid(SectorSize, SectorSize, clrRed, 0.05);
    if tgeNormals in DebugFlags then RenderNormals(OSWTexture.clrBlack, 1.5);
    glColor4fv(@SavedColor);
    RCI.States.SetDepthFunc(OldDepth);
    RCI.States.SetLineWidth(OldWidth);
    RCI.States.SetGLState(stLighting, WasLighting);
    if Assigned(ProgramObject) then
    begin
      ShadowMap.LightShader.ShaderID := ShaderID;
      ShadowMap.LightShader.SetShaderTarget(Target);
      RCI.States.ApplyShader(ShadowMap.LightShader, @RCI, Self);
    end;
  end;
  if ((hfoTwoSided in Options) or (DrawMode <> hfcmNone)) then
  begin
    if hfoTwoSided in Options then
    begin
      RCI.States.SetGLState(stCullFace, WasCullFace);
      if FrontMode > 0 then RCI.States.SetGLPolygonMode($404, FrontMode);
      if BackMode > 0 then RCI.States.SetGLPolygonMode($405, BackMode);
    end;
    if DrawMode <> hfcmNone then
    begin
      RCI.States.SetGLState(stColorMaterial, WasColorMaterial);
      RCI.States.SetGLColorMaterial(OldFace, OldMode);
    end;
  end;
end;
{ @end $814EF8 }

{ @routine $815868 TXHeightField_GetTileBlock }
function TXHeightField.GetTileBlock(X, Y: Single): TXTileBlock;
var
  I, J, Count, Frequency: Integer;
  Value: Byte;
  Found: Boolean;
  Cell: TXTileInf;
  Values: array[0..3] of Byte;
  W, H, BestCount, GridX, GridY: Integer;
  Cached: SmallInt;
begin
  Result := nil;
  W := TerrainData.Width div 2;
  H := TerrainData.Height div 2;
  GridX := OSWGeometry.Floor(X);
  GridY := OSWGeometry.Floor(Y);
  if (Abs(GridX) >= W) or (Abs(GridY) >= H) then Exit;
  if Assigned(TerrainData.GetWaterProxy(GridX + W, GridY + H)) then Exit;
  Cached := MaterialCache[GridX + W, GridY + H];
  if Cached > -1 then
  begin
    Result := TerrainSet.GetTileBlock(Cached);
    Exit;
  end;
  if Cached = -1 then Exit;
  MaterialCache[GridX + W, GridY + H] := -1;
  BestCount := 0;
  Cell := TerrainData.GetTileInf(GridX + W, GridY + H);
  Count := 0;
  for I := 0 to 3 do
  begin
    Value := Cell.Corners[I div 2, I mod 2];
    Found := False;
    for J := 0 to Count - 1 do
      if Values[J] = Value then
      begin
        Found := True;
        Break;
      end;
    if not Found then
    begin
      Values[Count] := Value;
      Inc(Count);
    end;
  end;
  for I := 0 to Count - 1 do
    for J := I + 1 to Count - 1 do
      if Values[I] > Values[J] then
      begin
        Value := Values[I];
        Values[I] := Values[J];
        Values[J] := Value;
      end;
  for J := 0 to Count - 1 do
  begin
    Frequency := 0;
    if Values[J] = Cell.Corners[0, 0] then Frequency := Frequency + 1;
    if Values[J] = Cell.Corners[1, 0] then Frequency := Frequency + 1;
    if Values[J] = Cell.Corners[0, 1] then Frequency := Frequency + 1;
    if Values[J] = Cell.Corners[1, 1] then Frequency := Frequency + 1;
    if Frequency > BestCount then
    begin
      MaterialCache[GridX + W, GridY + H] := Values[J];
      Result := TerrainSet.GetTileBlock(Values[J]);
      BestCount := Frequency;
    end;
  end;
end;
{ @end $815868 }

function TXHeightField.GetNoCachedTileBlock(X, Y: Single): TXTileBlock;
var
  W, H, GridX, GridY: Integer;
  Cell: TXTileInf;
begin
  Result := nil;
  W := TerrainData.Width div 2;
  H := TerrainData.Height div 2;
  GridX := OSWGeometry.Floor(X);
  GridY := OSWGeometry.Floor(Y);
  if (Abs(GridX) < W) and (Abs(GridY) < H) then
    if not Assigned(TerrainData.GetWaterProxy(GridX + W, GridY + H)) then
    begin
      Cell := TerrainData.GetTileInf(GridX + W, GridY + H);
      if (X - GridX <= 0.5) and (Y - GridY <= 0.5) then Result := TerrainSet.GetTileBlock(Cell.Corners[0, 0])
      else if (X - GridX <= 0.5) and (Y - GridY > 0.5) then Result := TerrainSet.GetTileBlock(Cell.Corners[0, 1])
      else if (X - GridX > 0.5) and (Y - GridY <= 0.5) then Result := TerrainSet.GetTileBlock(Cell.Corners[1, 0])
      else if (X - GridX > 0.5) and (Y - GridY > 0.5) then Result := TerrainSet.GetTileBlock(Cell.Corners[1, 1]);
    end;
end;

{ @routine $815A78 TXHeightField_RenderCover }
procedure TXHeightField.RenderCover(var RCI: TRenderContextInfo; const Minimum, Maximum: TAffineVector);
begin
  if not Assigned(TerrainData) or (TerrainData.Width = 0) or (TerrainData.Height = 0) or
    not Assigned(MaterialLibrary) then Exit;
  if CoverManager.AdvanceMode then RenderCoverAdvance(RCI, Minimum, Maximum)
  else RenderCoverLight(RCI, Minimum, Maximum);
end;
{ @end $815A78 }

{ @routine $816258 TXHeightField_RenderCoverLight }
procedure TXHeightField.RenderCoverLight(var RCI: TRenderContextInfo; const Minimum, Maximum: TAffineVector);
var
  HalfWidth, HalfHeight: Integer;
  GroupIndex: Integer;
  Cover: TXCoverObj;
  Position, WorldPosition: TVector;
  X, Y, InstanceCount, BestCell, I, J: Integer;
  CoverTypes: TXCoverObjLibrary;
  Tile: TXTileBlock;
  U, V, Radius, Distance, Density: Single;

  function GetFreq(MaxFreq, MinFreq, LerpPower, Depth, Distance: Single): Single;
  begin
    if Distance > Depth then Result := 0
    else Result := Sqr(1 / (OSWGeometry.Power(Distance / Depth, LerpPower) * (MinFreq - MaxFreq) + MaxFreq));
  end;

  procedure SetH(var Point: TVector);
  var
    Terrain: TXTerrainData;
    X, Y, GridX, GridY, CellX, CellY, SubcellX, SubcellY: Integer;
  begin
    Terrain := TerrainData;
    X := OSWGeometry.Floor(Point[0]);
    Y := OSWGeometry.Floor(Point[1]);
    GridX := X + HalfWidth;
    GridY := Y + HalfHeight;
    CellX := Min(GridX, Terrain.Width - 1);
    CellY := Min(GridY, Terrain.Height - 1);
    if Point[0] - X < 0.5 then SubcellX := CellX * 2 else SubcellX := CellX * 2 + 1;
    if Point[1] - Y < 0.5 then SubcellY := CellY * 2 else SubcellY := CellY * 2 + 1;
    if IsRamped(SubcellX, SubcellY) then
      Point[2] := Terrain.GetHeightData(GridX, GridY) + MinCellValue(Terrain.GetCliffInf(CellX, CellY)) + 0.5
    else Point[2] := Terrain.GetHeightData(GridX, GridY) + Terrain.GetCliffInf(CellX, CellY).Corners[0, 0];
  end;

  // @nested $815AC4 GetH
  function GetH(GridX, GridY: Integer): Single; // @addr $815AC4
  var
    CellX, CellY: Integer;
  begin
    with TerrainData do
    begin
      CellX := Min(GridX, Width - 1);
      CellY := Min(GridY, Height - 1);
      if IsRamped(CellX * 2, (Height - CellY) * 2) then
        Result := GetHeightData(GridX, GridY) + MinCellValue(GetCliffInf(CellX, Height - CellY)) + 0.5
      else Result := GetHeightData(GridX, GridY) + GetCliffInf(CellX, Height - CellY).Corners[0, 0];
    end;
  end;

  // @nested $815BA0 DrawCover
  procedure DrawCover(var U, V: Single); // @addr $815BA0
  var
    DistSquared, Seed, Offset, Angle, Temp: Single;
    H00, H10, H11, H01: Single;
    Mesh: TXCoverMesh;
    Material: TOSWLibMaterial;
    MeshIndex, MaterialIndex, CellX, CellY, GridX, GridY: Integer;
    Direction, Up: TVector;
    Normal: TAffineVector;
    FracX, FracY: Single;
    A, B, C: TAffineVector;
  begin
    Seed := (U + 100) * (-V + 100);
    if U + V <> -10 then Seed := Seed / (U + V + 10) / 0.12
    else Seed := Seed / 10 / 0.12;
    Angle := (GroupIndex + 1) * Seed;
    Offset := Seed - OSWGeometry.Floor(Seed / 1);
    U := U + Sin(Angle) * (Offset * Cover.Rand);
    V := V - Cos(Angle) * (Offset * Cover.Rand);
    SetVector(Position, U, -V, 0, 1);
    with TerrainData do CellX := OSWGeometry.Floor(U) + HalfWidth;
    CellY := OSWGeometry.Floor(-V) + HalfHeight;
    FracX := U + HalfWidth - CellX;
    FracY := -V + HalfHeight - CellY;
    H00 := GetH(CellX, CellY);
    H10 := GetH(CellX + 1, CellY);
    H11 := GetH(CellX + 1, CellY + 1);
    H01 := GetH(CellX, CellY + 1);
    if (Abs(H00 - H10) > 1) or (Abs(H00 - H11) > 1) or (Abs(H00 - H01) > 1) then Exit;
    Position[2] := (1 - FracX) * H00 * (1 - FracY) + H10 * FracX * (1 - FracY) +
      H11 * FracX * FracY + (1 - FracX) * H01 * FracY;
    DistSquared := VectorDistance2(RCI.CameraPosition, VectorTransform(Position, AbsoluteMatrix));
    MeshIndex := Abs(OSWGeometry.Floor(Seed) mod Cover.MeshIndices.Count);
    MaterialIndex := OSWGeometry.Floor(Sqr(U + 100) + Sqr(-V + 100)) mod Cover.MaterialIndices.Count;
    Mesh := CoverManager.Meshes.Get(Cover.MeshIndices.Data^[MeshIndex]);
    if DistSquared <= Mesh.DMaxSquared then
    begin
      with TerrainData do CellX := OSWGeometry.Floor(U);
      CellY := OSWGeometry.Floor(V);
      GridX := CellX + HalfWidth;
      GridY := OSWGeometry.Floor(-V) + HalfHeight;
      SetVector(A, CellX + 1, GetH(GridX + 1, GridY), CellY + 1);
      SetVector(B, CellX, GetH(GridX, GridY + 1), CellY);
      if U - CellX > V - CellY then
      begin
        SetVector(C, CellX + 1, GetH(GridX + 1, GridY + 1), CellY);
        Normal := VectorNormalize(VectorCrossProduct(VectorSubtract(A, C), VectorSubtract(B, C)));
      end
      else
      begin
        SetVector(C, CellX, GetH(GridX, GridY), CellY + 1);
        Normal := VectorNormalize(VectorCrossProduct(VectorSubtract(C, A), VectorSubtract(B, A)));
      end;
      Normal[0] := -Normal[0];
      Temp := Normal[2];
      Normal[2] := -Normal[1];
      Normal[1] := Temp;
      Material := CoverManager.Materials.Materials.GetItems(Cover.MaterialIndices.Data^[MaterialIndex]);
      Angle := DegToRad(Angle);
      Up := Mesh.FUp.FCoords;
      SetVector(Direction, Normal, 0);
      Up := VectorCrossProduct(Direction, VectorCrossProduct(Up, Direction));
      RotateVector(Up, Normal, Angle);
      NormalizeVector(Up);
      RotateVector(Direction, Normal, Angle);
      NormalizeVector(Direction);
      Mesh.MeshIndex := Mesh.LODIndexByDistance2(DistSquared);
      if FCoverPPLEnabled then
        if Mesh.FadeScale then Mesh.DoRenderMeshPoolWaved(Position, Direction, Up, DistSquared)
        else Mesh.DoRenderMeshPoolWaved(Position, Direction, Up)
      else if Mesh.FadeScale then Mesh.DoRenderMeshPool(Position, Direction, Up, DistSquared)
      else Mesh.DoRenderMeshPool(Position, Direction, Up);
    end;
  end;

begin
  if not FCoverPPLEnabled and ShadowMap.GetShadowed and not ShadowMap.RenderingShadow then
  begin
    glActiveTextureARB($84C3);
    glDisable($0DE1);
    glActiveTextureARB($84C0);
  end;
  HalfWidth := TerrainData.Width div 2;
  HalfHeight := TerrainData.Height div 2;
  CoverManager.BeginMeshPoolRender(RCI);
  Density := 0;
  for X := OSWGeometry.Floor(Minimum[0]) to OSWGeometry.Floor(Maximum[0]) do
    for Y := OSWGeometry.Floor(Minimum[2]) to OSWGeometry.Floor(Maximum[2]) do
    begin
      with TerrainData do SetVector(Position, X, -Y, GetH(X + HalfWidth, -Y + HalfHeight), 0);
      WorldPosition := VectorTransform(Position, AbsoluteMatrixAsAddress^);
      Distance := VectorDistance(WorldPosition, RCI.CameraPosition);
      if (Distance < CoverManager.DepthMax) and IsAroundPointClipped(WorldPosition, RCI.Frustum.Planes, 1) then
      begin
        Tile := GetTileBlock(X, Y);
        if Assigned(Tile) and (Tile.FLibMatIndex < CoverManager.Covers.Count) then
          CoverTypes := CoverManager.Covers.Get(Tile.FLibMatIndex)
        else CoverTypes := nil;
        if Assigned(CoverTypes) and (CoverTypes.Count > 0) then
          for GroupIndex := 0 to CoverTypes.Count - 1 do
            if CoverTypes.Get(GroupIndex).Season = CoverSeason then
            begin
              Cover := CoverTypes.Get(GroupIndex);
              if (Cover.MeshIndices.Count > 0) and (Cover.MaterialIndices.Count > 0) then
              begin
                if Distance > Cover.Depth then Density := 0
                else Density := Sqr(1 / (Cover.MaxFreq + OSWGeometry.Power(Distance / Cover.Depth, Cover.LerpPower) * (Cover.MinFreq - Cover.MaxFreq)));
                if Density > 0 then
                begin
                  InstanceCount := OSWGeometry.Trunc(Density);
                  if (Abs(Frac((X + Y) * Density)) < Frac(Density)) and (Density < 1) then InstanceCount := InstanceCount + 1;
                  for I := 0 to InstanceCount - 1 do
                  begin
                    Radius := Abs(Sin(Sqr(X + 1000) * (I + 1) + Sqr(Y + 1000))) * 0.3 + 0.4;
                    if Abs(Sin((I + 1) * (X + 1000) * (Y + 1000))) > 0.1 then
                    begin
                      U := Abs(Sin((I + 1) * (X + 1000) * (Y + 1000))) * Radius + 0.5;
                      V := Cos((I + 1) * (X + 1000) * (Y + 1000)) * Radius + 0.5;
                    end
                    else
                    begin
                      U := Abs(Sin((I + 1) * (X + 1000) * (Y + 1000) + Pi * 0.21)) * Radius + 0.5;
                      V := Cos((I + 1) * (X + 1000) * (Y + 1000) + Pi * 0.21) * Radius + 0.5;
                    end;
                    U := X + U;
                    V := Y + V;
                    DrawCover(U, V);
                  end;
                end;
              end;
            end;
      end;
    end;
  CoverManager.EndMeshPoolRender(RCI);
  vMeshesTriangleCount := vMeshesTriangleCount + CoverManager.Meshes.TrianglesRendered;
  if not FCoverPPLEnabled and ShadowMap.GetShadowed and not ShadowMap.RenderingShadow then
  begin
    glActiveTextureARB($84C3);
    glEnable($0DE1);
    glActiveTextureARB($84C0);
  end;
end;
{ @end $816258 }

{ @routine $816F70 TXHeightField_RenderCoverAdvance }
procedure TXHeightField.RenderCoverAdvance(var RCI: TRenderContextInfo; const Minimum, Maximum: TAffineVector);
var
  HalfWidth, HalfHeight: Integer;
  GroupIndex: Integer;
  Cover: TXCoverObj;
  Position, WorldPosition: TVector;
  X, Y, InstanceCount, BestCell, I, J: Integer;
  CoverTypes: TXCoverObjLibrary;
  Tile: TXTileBlock;
  U, V, Radius, Distance, Density, Weight, DistanceRange, Angle, FadeDepth: Single;
  BestCount, Division, NumCells, FirstCell: Integer;
  Counts: array[0..24] of Integer;

  function GetFreq(MaxFreq, MinFreq, LerpPower, Depth, Distance: Single): Single;
  begin
    if Distance > Depth then Result := 0
    else Result := Sqr(1 / (OSWGeometry.Power(Distance / Depth, LerpPower) * (MinFreq - MaxFreq) + MaxFreq));
  end;

  procedure SetH(var Point: TVector);
  var
    Terrain: TXTerrainData;
    X, Y, GridX, GridY, CellX, CellY, SubcellX, SubcellY: Integer;
  begin
    Terrain := TerrainData;
    X := Floor(Point[0]);
    Y := Floor(Point[1]);
    GridX := X + HalfWidth;
    GridY := Y + HalfHeight;
    CellX := Min(GridX, Terrain.Width - 1);
    CellY := Min(GridY, Terrain.Height - 1);
    if Point[0] - X < 0.5 then SubcellX := CellX * 2 else SubcellX := CellX * 2 + 1;
    if Point[1] - Y < 0.5 then SubcellY := CellY * 2 else SubcellY := CellY * 2 + 1;
    if IsRamped(SubcellX, SubcellY) then
      Point[2] := Terrain.GetHeightData(GridX, GridY) + MinCellValue(Terrain.GetCliffInf(CellX, CellY)) + 0.5
    else Point[2] := Terrain.GetHeightData(GridX, GridY) + Terrain.GetCliffInf(CellX, CellY).Corners[0, 0];
  end;

  // @nested $8167C8 GetH
  function GetH(GridX, GridY: Integer): Single; // @addr $8167C8
  var
    CellX, CellY: Integer;
  begin
    with TerrainData do
    begin
      CellX := Min(GridX, Width - 1);
      CellY := Min(GridY, Height - 1);
      if IsRamped(CellX * 2, (Height - CellY) * 2) then
        Result := GetHeightData(GridX, GridY) + MinCellValue(GetCliffInf(CellX, Height - CellY)) + 0.5
      else Result := GetHeightData(GridX, GridY) + GetCliffInf(CellX, Height - CellY).Corners[0, 0];
    end;
  end;

  // @nested $8168A4 DrawCover
  procedure DrawCover(var U, V: Single); // @addr $8168A4
  var
    DistSquared, Seed, Angle, Temp: Single;
    Weight, TotalWeight: Single;
    H00, H10, H11, H01: Single;
    Mesh: TXCoverMesh;
    Material: TOSWLibMaterial;
    MeshIndex, MaterialIndex, CellX, CellY, GridX, GridY: Integer;
    Direction, Up: TVector;
    Normal: TAffineVector;
    FracX, FracY: Single;
    A, B, C: TAffineVector;
  begin
    Seed := (U + 100) * (-V + 100);
    Angle := (GroupIndex + 1) * Seed;
    SetVector(Position, U, -V, 0, 1);
    with TerrainData do CellX := Floor(U) + HalfWidth;
    CellY := Floor(-V) + HalfHeight;
    FracX := U + HalfWidth - CellX;
    FracY := -V + HalfHeight - CellY;
    H00 := GetH(CellX, CellY);
    H10 := GetH(CellX + 1, CellY);
    H11 := GetH(CellX + 1, CellY + 1);
    H01 := GetH(CellX, CellY + 1);
    if (Abs(H00 - H10) > 1) or (Abs(H00 - H11) > 1) or (Abs(H00 - H01) > 1) then Exit;
    Position[2] := (1 - FracX) * H00 * (1 - FracY) + H10 * FracX * (1 - FracY) +
      H11 * FracX * FracY + (1 - FracX) * H01 * FracY;
    DistSquared := VectorDistance2(RCI.CameraPosition, VectorTransform(Position, AbsoluteMatrix));
    if Cover.MeshFreqs.Count <> Cover.MeshIndices.Count then
      MeshIndex := Abs(Floor(Seed) mod Cover.MeshIndices.Count)
    else
    begin
      Weight := Abs(Sin(Seed));
      TotalWeight := 0;
      for MeshIndex := 0 to Cover.MeshFreqs.Count - 1 do
      begin
        TotalWeight := TotalWeight + Cover.MeshFreqs.Get(MeshIndex) / Cover.TotalFreq;
        if TotalWeight >= Weight then Break;
      end;
    end;
    MaterialIndex := Floor(Sqr(U + 100) + Sqr(-V + 100)) mod Cover.MaterialIndices.Count;
    Mesh := CoverManager.Meshes.Get(Cover.MeshIndices.Data^[MeshIndex]);
    if DistSquared <= Mesh.DMaxSquared then
    begin
      with TerrainData do CellX := Floor(U);
      CellY := Floor(V);
      GridX := CellX + HalfWidth;
      GridY := Floor(-V) + HalfHeight;
      SetVector(A, CellX + 1, GetH(GridX + 1, GridY), CellY + 1);
      SetVector(B, CellX, GetH(GridX, GridY + 1), CellY);
      if U - CellX > V - CellY then
      begin
        SetVector(C, CellX + 1, GetH(GridX + 1, GridY + 1), CellY);
        Normal := VectorNormalize(VectorCrossProduct(VectorSubtract(A, C), VectorSubtract(B, C)));
      end
      else
      begin
        SetVector(C, CellX, GetH(GridX, GridY), CellY + 1);
        Normal := VectorNormalize(VectorCrossProduct(VectorSubtract(C, A), VectorSubtract(B, A)));
      end;
      Normal[0] := -Normal[0];
      Temp := Normal[2];
      Normal[2] := -Normal[1];
      Normal[1] := Temp;
      Material := CoverManager.Materials.Materials.GetItems(Cover.MaterialIndices.Data^[MaterialIndex]);
      Up := Mesh.FUp.FCoords;
      SetVector(Direction, Normal, 0);
      Up := VectorCrossProduct(Direction, VectorCrossProduct(Up, Direction));
      RotateVector(Up, Normal, Angle);
      NormalizeVector(Up);
      RotateVector(Direction, Normal, Angle);
      NormalizeVector(Direction);
      Mesh.MeshIndex := Mesh.LODIndexByDistance2(DistSquared);
      FadeDepth := FadeDepth + Sqrt(DistSquared) - Distance;
      DistSquared := Sqr(Cover.Depth / FadeDepth) * DistSquared;
      if FCoverPPLEnabled then
        if Mesh.FadeScale then Mesh.DoRenderMeshPoolWaved(Position, Direction, Up, DistSquared)
        else Mesh.DoRenderMeshPoolWaved(Position, Direction, Up)
      else if Mesh.FadeScale then Mesh.DoRenderMeshPool(Position, Direction, Up, DistSquared)
      else Mesh.DoRenderMeshPool(Position, Direction, Up);
    end;
  end;

begin
  if not FCoverPPLEnabled and ShadowMap.GetShadowed and not ShadowMap.RenderingShadow then
  begin
    glActiveTextureARB($84C3);
    glDisable($0DE1);
    glActiveTextureARB($84C0);
  end;
  HalfWidth := TerrainData.Width div 2;
  HalfHeight := TerrainData.Height div 2;
  CoverManager.BeginMeshPoolRender(RCI);
  Density := 0;
  for X := Floor(Minimum[0]) - 1 to Floor(Maximum[0]) + 1 do
    for Y := Floor(Minimum[2]) - 1 to Floor(Maximum[2]) + 1 do
    begin
      with TerrainData do SetVector(Position, X, -Y, GetH(X + HalfWidth, -Y + HalfHeight), 0);
      WorldPosition := VectorTransform(Position, AbsoluteMatrixAsAddress^);
      Distance := VectorDistance(WorldPosition, RCI.CameraPosition);
      if (Distance < CoverManager.DepthMax) and IsAroundPointClipped(WorldPosition, RCI.Frustum.Planes, 1) then
      begin
        Tile := GetTileBlock(X, Y);
        if Assigned(Tile) and (Tile.FLibMatIndex < CoverManager.Covers.Count) then
          CoverTypes := CoverManager.Covers.Get(Tile.FLibMatIndex)
        else CoverTypes := nil;
        if Assigned(CoverTypes) and (CoverTypes.Count > 0) then
          for GroupIndex := 0 to CoverTypes.Count - 1 do
            if CoverTypes.Get(GroupIndex).Season = CoverSeason then
            begin
              Cover := CoverTypes.Get(GroupIndex);
              if (Cover.MeshIndices.Count > 0) and (Cover.MaterialIndices.Count > 0) then
              begin
                if Distance > Cover.Depth then Density := 0
                else if Distance > Cover.AverageDist then
                  Density := Sqr(1 / (Cover.AverageFreq + OSWGeometry.Power((Distance - Cover.AverageDist) / (Cover.Depth - Cover.AverageDist), Cover.LerpPower) * (Cover.MinFreq - Cover.AverageFreq)))
                else Density := Sqr(1 / (Cover.MaxFreq + OSWGeometry.Power(Distance / Cover.AverageDist, Cover.LerpPower) * (Cover.AverageFreq - Cover.MaxFreq)));
                if Density > 0 then
                begin
                  InstanceCount := OSWGeometry.Trunc(Density);
                  if (Abs(Frac((X + Y) * Density)) < Frac(Density)) and (Density < 1) then InstanceCount := InstanceCount + 1;
                  Division := Cover.NumCells;
                  NumCells := Sqr(Division);
                  if NumCells - 1 > High(Counts) then NumCells := Length(Counts);
                  FillChar(Counts, NumCells * SizeOf(Integer), 0);
                  for I := 0 to InstanceCount - 1 do
                  begin
                    FirstCell := Floor(Abs(Sin(Sqr(I + 1) * (X + 1000) * (Y + 1000))) * NumCells);
                    BestCount := High(Integer);
                    BestCell := -1;
                    for J := FirstCell to FirstCell + NumCells - 1 do
                      if Counts[J mod NumCells] < BestCount then
                      begin
                        BestCell := J mod NumCells;
                        BestCount := Counts[J mod NumCells];
                      end;
                    Inc(Counts[BestCell]);
                    U := (BestCell div Division + 0.5) * (1 / Division);
                    V := (BestCell mod Division + 0.5) * (1 / Division);
                    Angle := Sqr(I + 1) * Sqr(X + 1000) * Sqr(Y + 1000);
                    if (Abs(Sin(Angle)) < 0.1) or (Abs(Sin(Angle)) > 0.9) or
                       (Abs(Cos(Angle)) < 0.1) or (Abs(Cos(Angle)) > 0.9) then Angle := Angle + Pi / 4;
                    U := U + Sin(Angle) * (Cover.Rand * 0.5 * 1 / Division);
                    V := V + Cos(Angle) * (Cover.Rand * 0.5 * 1 / Division);
                    U := X + U;
                    V := Y + V;
                    if Distance > Cover.AverageDist then
                    begin
                      if Cover.MinFreq = Cover.AverageFreq then FadeDepth := Cover.Depth
                      else
                      begin
                        DistanceRange := Cover.Depth - Cover.AverageDist;
                        Weight := Power((1 / Sqrt(I + 1) - Cover.AverageFreq) / (Cover.MinFreq - Cover.AverageFreq), 1 / Cover.LerpPower) * DistanceRange;
                        FadeDepth := Weight + Cover.AverageDist;
                      end;
                    end
                    else if Distance < Cover.AverageDist then
                    begin
                      if Cover.AverageFreq = Cover.MaxFreq then FadeDepth := Cover.Depth
                      else
                      begin
                        DistanceRange := Cover.AverageDist;
                        FadeDepth := Power((1 / Sqrt(I + 1) - Cover.MaxFreq) / (Cover.AverageFreq - Cover.MaxFreq), 1 / Cover.LerpPower) * DistanceRange;
                      end;
                      if FadeDepth > Cover.AverageDist then
                      begin
                        DistanceRange := Cover.Depth - Cover.AverageDist;
                        Weight := Power((1 / Sqrt(I + 1) - Cover.AverageFreq) / (Cover.MinFreq - Cover.AverageFreq), 1 / Cover.LerpPower) * DistanceRange;
                        FadeDepth := Weight + Cover.AverageDist;
                      end;
                    end;
                    FadeDepth := ClampValue(FadeDepth, 0, Cover.Depth);
                    DrawCover(U, V);
                  end;
                end;
              end;
            end;
      end;
    end;
  CoverManager.EndMeshPoolRender(RCI);
  vMeshesTriangleCount := CoverManager.Meshes.TrianglesRendered + vMeshesTriangleCount;
  if not FCoverPPLEnabled and ShadowMap.GetShadowed and not ShadowMap.RenderingShadow then
  begin
    glActiveTextureARB($84C3);
    glEnable($0DE1);
    glActiveTextureARB($84C0);
  end;
end;
{ @end $816F70 }

{ @routine $8177F0 TXHeightField_BuildSector }
procedure TXHeightField.BuildSector(X, Y: Integer);
begin
  if (X < 0) or (X >= SectorColumns) or (Y < 0) or (Y >= SectorRows) then Exit;
  if Assigned(OnGetHeight) and not (csDesigning in ComponentState) then Cache.OnGetHeight := OnGetHeight
  else if Assigned(OnSample) and not (csDesigning in ComponentState) then Cache.OnGetHeight := Height2Field
  else Cache.OnGetHeight := DefaultHeightField;
  if Assigned(OnGetFaces) and not (csDesigning in ComponentState) then Cache.OnGetFaces := OnGetFaces else Cache.OnGetFaces := MultMaterial2Field;
  if hfsDataSourceResized in DirtyFlags then DoInitializeSectors;
  Cache.Initialize(StepX, StepY, SectorSize);
  if Sectors[X, Y].Dirty then
  begin
    Cache.SetColumnInfo(X, X * SectorSize - TerrainData.Width div 2, (X + 1) * SectorSize - TerrainData.Width div 2);
    Cache.SetRowInfoAndPrepare(Y, -(Y + 1) * SectorSize + TerrainData.Height div 2, -Y * SectorSize + TerrainData.Height div 2);
    Sectors[X, Y].RebuildSector(Cache, CacheMode);
  end;
end;
{ @end $8177F0 }

{$IFDEF HF_USE_VBO}
procedure TXHeightField.BuildAllSectorsParallel;
var
  HeightFn: THeightFieldGetHeightEvent;
  FacesFn: TMultMaterialEvent;
  TotalSectors, MatCount, I, G, SecIdx, Col, Row: Integer;
  UseParallel: Boolean;
  CliffCtx: TCliffPrepassCtx;
  Ctx: TTerrainParallelBuildCtx;
  Sector: TXHeightFieldSector;
  Group: TXHeightFieldFaceGroup;
  Prep: PSectorPreparedData;
begin
  if not Assigned(TerrainData) or not Assigned(MaterialLibrary) then Exit;
  if hfsDataSourceResized in DirtyFlags then DoInitializeSectors;
  if (SectorColumns <= 0) or (SectorRows <= 0) then Exit;

  if Assigned(OnGetHeight) and not (csDesigning in ComponentState) then HeightFn := OnGetHeight
  else if Assigned(OnSample) and not (csDesigning in ComponentState) then HeightFn := Height2Field
  else HeightFn := DefaultHeightField;
  if Assigned(OnGetFaces) and not (csDesigning in ComponentState) then FacesFn := OnGetFaces
  else FacesFn := MultMaterial2Field;

  TotalSectors := SectorColumns * SectorRows;
  UseParallel := GL_ARB_multitexture and CanUseTerrainVBO and (TotalSectors > 1) and
                 ((TMethod(HeightFn).Code = @TXHeightField.GetHeight) or
                  (TMethod(HeightFn).Code = @TXHeightField.DefaultHeightField)) and
                 (TMethod(FacesFn).Code = @TXHeightField.MultMaterial2Field);

  if not UseParallel then
  begin
    for Col := SectorColumns - 1 downto 0 do
      for Row := SectorRows - 1 downto 0 do
        BuildSector(Col, Row);
    Exit;
  end;

  { Pre-populate CliffCache across disjoint X columns so IsRamped is 100% read-only during parallel sector builds }
  if Assigned(CliffCache) and (TerrainData.Width > 0) and (TerrainData.Height > 0) then
  begin
    CliffCtx.Field := Self;
    CliffCtx.Terrain := TerrainData;
    CliffCtx.SubHeight := TerrainData.Height * 2;
    FramePoolParallelFor(TerrainData.Width * 2, 16, @CliffCachePrepassWorker, @CliffCtx);
  end;

  for I := 0 to FRAME_POOL_MAX_WORKERS do
    Ctx.WorkerCaches[I] := nil;
  Ctx.Field := Self;
  Ctx.Terrain := TerrainData;
  Ctx.SectorColumns := SectorColumns;
  Ctx.SectorRows := SectorRows;
  Ctx.SectorSize := SectorSize;
  Ctx.HalfW := TerrainData.Width div 2;
  Ctx.HalfH := TerrainData.Height div 2;
  Ctx.HalfWf := TerrainData.Width * 0.5;
  Ctx.HalfHf := TerrainData.Height * 0.5;
  Ctx.UpwardNormals := UpwardNormals;
  Ctx.CacheMode := CacheMode;

  MatCount := MaterialLibrary.Materials.Count;
  SetLength(Ctx.MaterialHasTex2, MatCount);
  for I := 0 to MatCount - 1 do
    Ctx.MaterialHasTex2[I] := MaterialLibrary.Materials.GetItems(I).Texture2Name <> '';

  SetLength(Ctx.Prepared, TotalSectors);
  try
    for I := 0 to FRAME_POOL_MAX_WORKERS do
    begin
      Ctx.WorkerCaches[I] := TXHeightFieldCacheInfo.Create(Self);
      Ctx.WorkerCaches[I].OnGetHeight := HeightFn;
      Ctx.WorkerCaches[I].OnGetFaces := FacesFn;
      Ctx.WorkerCaches[I].InitializeIgnoreMaterials(StepX, StepY, SectorSize);
    end;

    { Phase 1: Pure CPU vertex/normal/UV/material-group computation in parallel across all cores }
    FramePoolParallelFor(TotalSectors, 4, @BuildTerrainSectorChunkWorker, @Ctx);

    { Phase 2: Main-thread OpenGL VBO upload in one tight loop }
    for SecIdx := 0 to TotalSectors - 1 do
    begin
      Prep := @Ctx.Prepared[SecIdx];
      if not Prep^.WasBuilt then Continue;

      Col := SecIdx div SectorRows;
      Row := SecIdx mod SectorRows;
      Sector := Sectors[Col, Row];

      Sector.DetailTriangleCount := Prep^.DetailTriangleCount;
      Sector.TriangleCount := Prep^.TriangleCount;
      Sector.FaceGroups.Clean;
      Sector.DisplayList.Free;
      Sector.DisplayList := nil;
      Sector.DepthVertexCount := 0;
      Sector.MinX := Prep^.MinX;
      Sector.MinY := Prep^.MinY;
      Sector.MaxX := Prep^.MaxX;
      Sector.MaxY := Prep^.MaxY;
      Sector.Columns := Prep^.Columns;
      Sector.Rows := Prep^.Rows;

      for G := 0 to High(Prep^.Groups) do
      begin
        Group := Sector.AddNewFaceGroup;
        Group.MaterialIndex := Prep^.Groups[G].MaterialIndex;
        Group.IsMultiTex := Prep^.Groups[G].IsMultiTex;
        Group.VBOFirstVertex := Prep^.Groups[G].VBOFirstVertex;
        Group.VBOVertexCount := Prep^.Groups[G].VBOVertexCount;
      end;

      if Length(Prep^.DetailVerts) > 0 then
      begin
        if not Assigned(Sector.DetailVBO) then
          Sector.DetailVBO := TOSWVBOArrayBufferHandle.Create;
        if Sector.DetailVBO.Handle = 0 then
          Sector.DetailVBO.AllocateHandle;
        if Sector.DetailVBO.Handle <> 0 then
        begin
          glBindBufferARB(HF_GL_ARRAY_BUFFER_ARB, Cardinal(Sector.DetailVBO.Handle));
          glBufferDataARB(HF_GL_ARRAY_BUFFER_ARB,
            PtrInt(Length(Prep^.DetailVerts)) * SizeOf(TXHeightFieldDetailVertex),
            @Prep^.DetailVerts[0], HF_GL_STATIC_DRAW_ARB);
        end;
      end
      else if Assigned(Sector.DetailVBO) then
      begin
        Sector.DetailVBO.Free;
        Sector.DetailVBO := nil;
      end;

      if Length(Prep^.DepthVerts) > 0 then
      begin
        if not Assigned(Sector.DepthVBO) then
          Sector.DepthVBO := TOSWVBOArrayBufferHandle.Create;
        if Sector.DepthVBO.Handle = 0 then
          Sector.DepthVBO.AllocateHandle;
        if Sector.DepthVBO.Handle <> 0 then
        begin
          glBindBufferARB(HF_GL_ARRAY_BUFFER_ARB, Cardinal(Sector.DepthVBO.Handle));
          glBufferDataARB(HF_GL_ARRAY_BUFFER_ARB,
            PtrInt(Length(Prep^.DepthVerts)) * SizeOf(TXHeightFieldDepthVertex),
            @Prep^.DepthVerts[0], HF_GL_STATIC_DRAW_ARB);
          Sector.DepthVertexCount := Length(Prep^.DepthVerts);
        end;
      end;

      Sector.Dirty := False;
      Prep^.DetailVerts := nil;
      Prep^.DepthVerts := nil;
      Prep^.Groups := nil;
    end;
    glBindBufferARB(HF_GL_ARRAY_BUFFER_ARB, 0);
  finally
    for I := 0 to FRAME_POOL_MAX_WORKERS do
      Ctx.WorkerCaches[I].Free;
  end;
end;
{$ENDIF}

{ @routine $8179C4 TXHeightField_DoRender }
procedure TXHeightField.DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean);
var
  WasLighting: Boolean;
begin
  TriangleCount := 0;
  if GL_ARB_multitexture then
  begin
    if SuppressFog then
    begin
      WasLighting := stLighting in RCI.States.EnabledStates;
      if WasLighting then RCI.States.PerformDisable(stLighting);
    end;
    if not GetMultTextureMode then inherited DoRender(RCI, RenderSelf, RenderChildren)
    else if RenderSelf then BuildList(RCI);
    if SuppressFog and WasLighting then RCI.States.PerformEnable(stLighting);
  end;
end;
{ @end $8179C4 }

{ @routine $817A50 TXHeightField_DoProgress }
procedure TXHeightField.DoProgress(const Times: TProgressTimes);
begin
  CoverManager.Meshes.ElapsedTime := Times.NewTime;
end;
{ @end $817A50 }

{ @routine $817A64 TXHeightField_GetHeight }
procedure TXHeightField.GetHeight(const X, Y: Single; var Value: Single; var Color: TVector4f; var TexCoord: THeightFieldTexCoord);
var Terrain: TXTerrainData;
  GridX, GridY, CellX, CellY, FloorX, FloorY, HeightY, SubcellX, SubcellY: Integer;
begin
  Terrain := TerrainData;
  FloorX := OSWGeometry.Floor(X);
  FloorY := OSWGeometry.Floor(-Y);
  GridX := FloorX + Terrain.Width div 2;
  GridY := FloorY + Terrain.Height div 2;
  CellX := Min(GridX, Terrain.Width - 1);
  CellY := Min(GridY, Terrain.Height - 1);
  if X - FloorX < 0.5 then SubcellX := CellX * 2 else SubcellX := CellX * 2 + 1;
  if -Y - FloorY < 0.5 then SubcellY := CellY * 2 else SubcellY := CellY * 2 + 1;
  if -Y - FloorY < XViewFrustum.Epsilon then HeightY := -FloorY else HeightY := -FloorY - 1;
  if IsRamped(SubcellX, SubcellY) then
    Value := Terrain.GetHeightData(GridX, HeightY + Terrain.Height div 2) + MinCellValue(TerrainData.GetCliffInf(CellX, CellY)) + 0.5
  else Value := Terrain.GetHeightData(GridX, HeightY + Terrain.Height div 2) + Terrain.GetCliffInf(CellX, CellY).Corners[0, 0];
  if DrawMode = hfcmNone then Color := XYZWHmgVector
  else Color := Terrain.GetColorData(GridX, GridY);
end;
{ @end $817A64 }

{ @routine $817C30 TXHeightField_GetHeightValue }
function TXHeightField.GetHeightValue(X, Y: Single): Single;
var Terrain: TXTerrainData;
  GridX, GridY, CellX, CellY, FloorX, FloorY, HeightY, SubcellX, SubcellY: Integer;
begin
  Terrain := TerrainData;
  FloorX := OSWGeometry.Floor(X);
  FloorY := OSWGeometry.Floor(-Y);
  GridX := FloorX + Terrain.Width div 2;
  GridY := FloorY + Terrain.Height div 2;
  CellX := Min(GridX, Terrain.Width - 1);
  CellY := Min(GridY, Terrain.Height - 1);
  if X - FloorX < 0.5 then SubcellX := CellX * 2 else SubcellX := CellX * 2 + 1;
  if -Y - FloorY < 0.5 then SubcellY := CellY * 2 else SubcellY := CellY * 2 + 1;
  if -Y - FloorY < XViewFrustum.Epsilon then HeightY := -FloorY else HeightY := -FloorY - 1;
  if IsRamped(SubcellX, SubcellY) then
    Result := Terrain.GetHeightData(GridX, HeightY + Terrain.Height div 2) + MinCellValue(TerrainData.GetCliffInf(CellX, CellY)) + 0.5
  else Result := Terrain.GetHeightData(GridX, HeightY + Terrain.Height div 2) + Terrain.GetCliffInf(CellX, CellY).Corners[0, 0];
end;
{ @end $817C30 }

{ @routine $817DBC TXHeightField_SetTerrainSet }
procedure TXHeightField.SetTerrainSet(Value: TXTerrainSet);
begin
  TerrainSet := Value;
  if TerrainSet.Count > 0 then SetMultMaterialLibrary(TerrainSet.GetTileBlock(0).FMaterialLibrary);
  NotifyTerrainDataDestroy;
end;
{ @end $817DBC }

{ @routine $817DF4 TXHeightField_SetTerrainData }
procedure TXHeightField.SetTerrainData(Value: TXTerrainData);
begin
  if Value <> TerrainData then
  begin
    NotifyTerrainDataDestroy;
    TerrainData := Value;
    if Assigned(TerrainData) then
    begin
      TerrainData.OnChange := OnDestroyTerrainDataEvent;
      TerrainData.OnCellChange := OnChangeTerrainDataQuadEvent;
    end;
  end;
end;
{ @end $817DF4 }

procedure TXHeightField.SetSectorSize(Value: Integer);
begin
  if SectorSize <> Value then
  begin
    NotifyTerrainDataDestroy;
    SectorSize := Value;
  end;
end;

{ @routine $817E2C TXHeightField_NotifyTerrainDataChangedQuad }
procedure TXHeightField.NotifyTerrainDataChangedQuad(X, Y: Integer);
var
  I, J, SectorX, SectorY: Integer;
begin
  for I := X - 1 to X + 1 do
    for J := Y - 1 to Y + 1 do
    begin
      SectorX := I div SectorSize;
      SectorY := J div SectorSize;
      if (SectorX < 0) or (SectorY < 0) or
         (SectorColumns <= SectorX) or (SectorRows <= SectorY) then Continue;
      if (I >= 0) and (J >= 0) and
         (I < TerrainData.Width) and (J < TerrainData.Height) then
      begin
        if Assigned(MaterialCache) then MaterialCache[I, J] := -2;
        if Assigned(CliffCache) then
        begin
          CliffCache[I * 2, J * 2] := -1;
          CliffCache[I * 2, J * 2 + 1] := -1;
          CliffCache[I * 2 + 1, J * 2] := -1;
          CliffCache[I * 2 + 1, J * 2 + 1] := -1;
        end;
      end;
      Sectors[SectorX, SectorY].Dirty := True;
      ChangedFlag := True;
    end;
end;
{ @end $817E2C }

{ @routine $817F70 TXHeightField_DoChangeSectors }
procedure TXHeightField.DoChangeSectors;
var
  X, Y: Integer;
begin
  if Assigned(Sectors) then
    for X := SectorColumns - 1 downto 0 do
      for Y := SectorRows - 1 downto 0 do
        Sectors[X, Y].Dirty := True;
  if Assigned(MaterialCache) and Assigned(CliffCache) then
    for X := TerrainData.Width - 1 downto 0 do
      for Y := TerrainData.Height - 1 downto 0 do
      begin
        MaterialCache[X, Y] := -2;
        CliffCache[X * 2, Y * 2] := -1;
        CliffCache[X * 2, Y * 2 + 1] := -1;
        CliffCache[X * 2 + 1, Y * 2] := -1;
        CliffCache[X * 2 + 1, Y * 2 + 1] := -1;
      end;
  ChangedFlag := True;
end;
{ @end $817F70 }

{ @routine $81805C TXHeightField_DoInitializeSectors }
procedure TXHeightField.DoInitializeSectors;
var
  X, Y: Integer;
begin
  if hfsDataSourceResized in DirtyFlags then
  begin
    NotifyTerrainDataDestroy;
    SectorColumns := TerrainData.Width div SectorSize;
    SectorRows := TerrainData.Height div SectorSize;
    SetLength(Sectors, SectorColumns, SectorRows);
    for X := SectorColumns - 1 downto 0 do
      for Y := SectorRows - 1 downto 0 do
        Sectors[X, Y] := TXHeightFieldSector.Create;
    DirtyFlags := DirtyFlags - [hfsDataSourceResized];
    SetLength(MaterialCache, TerrainData.Width, TerrainData.Height);
    SetLength(CliffCache, TerrainData.Width * 2, TerrainData.Height * 2);
    for X := TerrainData.Width - 1 downto 0 do
      for Y := TerrainData.Height - 1 downto 0 do
        MaterialCache[X, Y] := -2;
    if TerrainData.Height > 0 then
      for X := TerrainData.Width * 2 - 1 downto 0 do
        FillChar(CliffCache[X][0], TerrainData.Height * 2, $FF);
  end;
end;
{ @end $81805C }

{ @routine $8181F4 TXHeightField_IndexSectorXToPosition }
function TXHeightField.IndexSectorXToPosition(Index: Integer): Single;
begin
  Result := Index * SectorSize - TerrainData.Width * 0.5 + SectorSize * 0.5;
end;
{ @end $8181F4 }

{ @routine $818238 TXHeightField_IndexSectorYToPosition }
function TXHeightField.IndexSectorYToPosition(Index: Integer): Single;
begin
  Result := Index * SectorSize - TerrainData.Height * 0.5 + SectorSize * 0.5;
end;
{ @end $818238 }

{ @routine $81827C TXHeightField_PositionXToIndexSector }
function TXHeightField.PositionXToIndexSector(Value: Single): Integer;
begin
  Result := OSWGeometry.Trunc(Value + TerrainData.Width div 2) div SectorSize;
  if Result >= SectorColumns then Result := SectorColumns - 1
  else if Result < 0 then Result := 0;
end;
{ @end $81827C }

{ @routine $8182CC TXHeightField_PositionYToIndexSector }
function TXHeightField.PositionYToIndexSector(Value: Single): Integer;
begin
  Result := OSWGeometry.Trunc(Value + TerrainData.Height div 2) div SectorSize;
  if Result >= SectorRows then Result := SectorRows - 1
  else if Result < 0 then Result := 0;
end;
{ @end $8182CC }

{ @routine $81831C TXHeightField_IssuePoint }
procedure TXHeightField.IssuePoint(X, Y, Z: Single; Color: TVector4f; UV: TTexPoint; Normal: TVector3f);
var
  GridX, GridY: Integer;
begin
  GridX := OSWGeometry.Trunc(X) + TerrainData.Width div 2;
  GridY := OSWGeometry.Trunc(-Y) + TerrainData.Height div 2;
  with TerrainData do
    if Assigned(GetCliffProxy(GridX, GridY)) or Assigned(GetCliffProxy(GridX - 1, GridY)) or
       Assigned(GetCliffProxy(GridX, GridY - 1)) or Assigned(GetCliffProxy(GridX - 1, GridY - 1)) then
      glNormal3fv(@ZVector)
    else glNormal3fv(@Normal);
  if DrawMode <> hfcmNone then glColor4fv(@Color);
  if hfoTextureCoordinates in Options then xglTexCoord2fv(@UV);
  glVertex4f(X, Y, Z, 1);
end;
{ @end $81831C }

{ @routine $818428 TXHeightField_IssuePointMultiTexture }
procedure TXHeightField.IssuePointMultiTexture(X, Y, Z: Single; Color: TVector4f; UV, SecondUV: TTexPoint; Normal: TVector3f);
var
  GridX, GridY: Integer;
begin
  GridX := OSWGeometry.Trunc(X) + TerrainData.Width div 2;
  GridY := OSWGeometry.Trunc(-Y) + TerrainData.Height div 2;
  glNormal3fv(@Normal);
  if DrawMode <> hfcmNone then glColor4fv(@Color);
  if hfoTextureCoordinates in Options then
  begin
    glMultiTexCoord2fARB($84C0, UV.S, UV.T);
    glMultiTexCoord2fARB($84C1, SecondUV.S, SecondUV.T);
  end;
  glVertex4f(X, Y, Z, 1);
end;
{ @end $818428 }

{ @routine $8184D8 TXHeightField_OnChangeTerrainDataQuadEvent }
procedure TXHeightField.OnChangeTerrainDataQuadEvent(const TD: TXTerrainData; X, Y: Integer);
begin
  NotifyTerrainDataChangedQuad(X, Y);
  if Assigned(OnTerrainChange) then OnTerrainChange(X - TerrainData.Width / 2, Y - TerrainData.Height / 2);
end;
{ @end $8184D8 }

{ @routine $81854C TXHeightField_OnDestroyTerrainDataEvent }
procedure TXHeightField.OnDestroyTerrainDataEvent(Sender: TObject);
begin
  NotifyTerrainDataDestroy;
end;
{ @end $81854C }

{ @routine $818554 TXHeightField_DefaultHeightField }
procedure TXHeightField.DefaultHeightField(const X, Y: Single; var Height: Single; var Color: TVector4f; var TexCoord: THeightFieldTexCoord);
begin
  Height := VectorNorm(X, Y);
  Height := Cos(Height * 12) / (2 * (Height * 6.28 + 1));
  Color := OSWTexture.clrGray80;
end;
{ @end $818554 }

{ @routine $8185C0 TXHeightField_Height2Field }
procedure TXHeightField.Height2Field(const X, Y: Single; var Height: Single; var Color: TVector4f; var TexCoord: THeightFieldTexCoord);
begin
  OnSample(Self, X, Y, Height, Color, TexCoord);
end;
{ @end $8185C0 }

{ @routine $8185E8 TXHeightField_DoReleaseSectors }
procedure TXHeightField.DoReleaseSectors;
begin
  NotifyTerrainDataDestroy;
end;
{ @end $8185E8 }

{ @routine $8185F0 TXHeightField_NotifyTerrainDataDestroy }
procedure TXHeightField.NotifyTerrainDataDestroy;
var
  X, Y: Integer;
begin
  for X := SectorColumns - 1 downto 0 do
    for Y := SectorRows - 1 downto 0 do
    begin
      Sectors[X, Y].Free;
      Sectors[X, Y] := nil;
    end;
  SectorColumns := 0;
  SectorRows := 0;
  MaterialCache := nil;
  CliffCache := nil;
  DirtyFlags := DirtyFlags + [hfsDataSourceResized];
  ChangedFlag := True;
end;
{ @end $8185F0 }

{ @routine $81868C TXHeightField_Blended }
function TXHeightField.Blended: Boolean;
begin
  Result := False;
end;
{ @end $81868C }

{ @routine $818690 TXHeightField_SetColorMode }
procedure TXHeightField.SetColorMode(const mode: THeightFieldColorMode);
begin
  if mode <> DrawMode then
  begin
    DrawMode := mode;
    if Assigned(FParent) and (FParent is TXTerrain) and Assigned(TXTerrain(FParent).Borders) then TXTerrainBorders(TXTerrain(FParent).Borders).UpdateTerrainData;
    DoChangeSectors;
    StructureChanged;
  end;
end;
{ @end $818690 }

{ @routine $8186E4 TXHeightField_SetOnGetHeight }
procedure TXHeightField.SetOnGetHeight(const Value: THeightFieldGetHeightEvent);
begin
  OnGetHeight := Value;
  StructureChanged;
end;
{ @end $8186E4 }

procedure TXHeightField.SetOnGetHeight2(const Value: THeightFieldGetHeight2Event);
begin
  OnSample := Value;
  StructureChanged;
end;

procedure TXHeightField.SetOptions(const Value: THeightFieldOptions);
begin
  if Options <> Value then
  begin
    Options := Value;
    StructureChanged;
  end;
end;

procedure TXHeightField.SetXStep(Value: Single);
begin
  if (StepX = Value) or (StepX < XViewFrustum.Epsilon) then Exit;
  StepX := Value;
end;

procedure TXHeightField.SetYStep(Value: Single);
begin
  if (StepY = Value) or (StepY < XViewFrustum.Epsilon) then Exit;
  StepY := Value;
end;

function TXHeightField.IsCachedInfo: Boolean;
begin
  Result := not (hfsDataSourceResized in DirtyFlags) and Assigned(MaterialCache);
end;

{ @routine $818708 TXHeightField_GetCoverNeeded }
function TXHeightField.GetCoverNeeded: Boolean;
begin
  Result := FCoverEnabled and not TXMap(Map).FSeasonSet.DisableTerrainCover;
end;
{ @end $818708 }

{ @routine $81872C TXHeightField_GetSeasonSet }
function TXHeightField.GetSeasonSet: TXSeasonSet;
begin
  Result := TXMap(Map).FSeasonSet;
end;
{ @end $81872C }

{ @routine $818738 TXHeightFieldSector_Create }
constructor TXHeightFieldSector.Create;
begin
  FaceGroups := TPersistentObjectList.Create;
  FaceGroups.ReleaseStorageOnClear := False;
  DisplayList := nil;
  Dirty := True;
  MinX := 0;
  MinY := 0;
  MaxX := 0;
  MaxY := 0;
  Columns := 0;
  Rows := 0;
  DetailTriangleCount := 0;
  TriangleCount := 0;
{$IFDEF HF_USE_VBO}
  DetailVBO := nil;
  DepthVBO := nil;
  DepthVertexCount := 0;
{$ENDIF}
end;
{ @end $818738 }

{ @routine $8187AC TXHeightFieldSector_Destroy }
destructor TXHeightFieldSector.Destroy;
begin
  FaceGroups.CleanFree;
  DisplayList.Free;
{$IFDEF HF_USE_VBO}
  DetailVBO.Free;
  DepthVBO.Free;
{$ENDIF}
  inherited Destroy;
end;
{ @end $8187AC }

{ @routine $8187E4 TXHeightFieldSector_AddNewFaceGroup }
function TXHeightFieldSector.AddNewFaceGroup: TXHeightFieldFaceGroup;
begin
  Result := TXHeightFieldFaceGroup.Create;
  Result.Sector := Self;
  FaceGroups.Add(Result);
end;
{ @end $8187E4 }

{ @routine $818808 TXHeightFieldSector_GetFaceGroup }
function TXHeightFieldSector.GetFaceGroup(Index: Integer): TXHeightFieldFaceGroup;
begin
  Result := TXHeightFieldFaceGroup(FaceGroups[Index]);
end;
{ @end $818808 }

{ @routine $81881C TXHeightFieldSector_GetFaceGroupsCount }
function TXHeightFieldSector.GetFaceGroupsCount: Integer;
begin
  Result := FaceGroups.Count;
end;
{ @end $81881C }

{ @routine $818824 TXHeightFieldSector_BuildSectorRow }
procedure TXHeightFieldSector.BuildSectorRow(LastColumn: Integer; const Previous, Current: TCacheCellsLine; Cache: TXHeightFieldCacheInfo);
var
  I, J: Integer;
  Quad: TMultMaterialQuadData;
  Count: Byte;
begin
  Cache.AddVertex(Current[1]);
  Cache.AddVertex(Previous[1]);
  for I := 2 to LastColumn do
  begin
    Cache.MultMaterial2Field(Current[I - 1].X, Current[I].Y, Count);
    Cache.AddVertex(Current[I]);
    Cache.AddVertex(Previous[I]);
    for J := 0 to Count - 1 do
    begin
      Quad.Vertices[0] := Cache.VertexCount - 4;
      Quad.Vertices[1] := Cache.VertexCount - 2;
      Quad.Vertices[2] := Cache.VertexCount - 1;
      Quad.Vertices[3] := Cache.VertexCount - 3;
      Quad.TextureCoords := Cache.Layers[J].TextureCoords;
      Quad.SecondTextureCoords := Cache.Layers[J].SecondTextureCoords;
      Cache.AddQuad(Quad, Cache.Layers[J].MaterialIndex, Cache.Layers[J].Mode);
    end;
  end;
end;
{ @end $818824 }

{ @routine $818920 TXHeightFieldSector_RebuildSector }
procedure TXHeightFieldSector.RebuildSector(Cache: TXHeightFieldCacheInfo; Mode: Boolean);
var
  Group: TXHeightFieldFaceGroup;
  LastX, LastY, SectorX, SectorY: Integer;
  Previous, Current, Next: TCacheCellsLine;
  I, J, K, FaceIndex, NX, NY, HalfW, HalfH, GX, GYCur, GYNext: Integer;
  SlopeX, SlopeY, HalfWf, HalfHf, InvStepX, InvStepY: Single;
  X, Y, NormalZ: Single;
  UV: TVector2f;
  Terrain: TXTerrainData;
  CliffProxy: TXCliffProxy;
  HasMasterCL, HasMasterNL, HasMasterCC, HasMasterNC: Boolean;
{$IFDEF HF_USE_VBO}
  UseVBO, IsMulti: Boolean;
  TotalDetailVerts, CurVert, MaxDepthVerts, DepthVerts, VIdx, I0, I1, I2, I3: Integer;
  HalfSlopeX, InvSlopeX: Single;
  PVert: PXHeightFieldDetailVertex;
  PDepthVert: PXHeightFieldDepthVertex;
  FacePtr: PMultMaterialQuadData;
  V0, V1, V2, V3: PMultMaterialVertexData;
  Vert0, Vert1, Vert2, Vert3: TXHeightFieldDetailVertex;
{$ENDIF}
begin
  if Dirty and GL_ARB_multitexture then
  begin
    DetailTriangleCount := 0;
    TriangleCount := 0;
    FaceGroups.Clean;
    DisplayList.Free;
    DisplayList := nil;
{$IFDEF HF_USE_VBO}
    DepthVertexCount := 0;
{$ENDIF}
    MinX := Cache.MinX;
    MinY := Cache.MinY;
    MaxX := Cache.MaxX;
    MaxY := Cache.MaxY;
    Columns := OSWGeometry.Round((Cache.MaxX - Cache.MinX) / Cache.StepX);
    Rows := OSWGeometry.Round((Cache.MaxY - Cache.MinY) / Cache.StepY);
    SectorX := Cache.Owner.PositionXToIndexSector((MinX + MaxX) / 2);
    SectorY := Cache.Owner.PositionXToIndexSector((MinY + MaxY) / 2);
    if (SectorX = 0) and (SectorY = 0) then LastY := Rows + 2;
    LastY := Rows + 2;
    LastX := Columns + 2;
    if not Cache.Owner.UpwardNormals then NormalZ := -1 else NormalZ := 1;
    Terrain := Cache.Owner.TerrainData;
    HalfW := Terrain.Width div 2;
    HalfH := Terrain.Height div 2;
    HalfWf := Terrain.Width * 0.5;
    HalfHf := Terrain.Height * 0.5;
    InvStepX := Cache.InvStepX;
    InvStepY := Cache.InvStepY;
    Y := Cache.MinY - Cache.StepY;
    for J := 0 to LastY do
    begin
      Current := Cache.GetRow(J);
      X := Cache.MinX - Cache.StepX;
      for I := 0 to LastX do
      begin
        Current[I].X := X;
        Current[I].Y := Y;
        Current[I].TextureCoord.S := X;
        Current[I].TextureCoord.T := Y;
        if X < -HalfWf then
          Cache.OnGetHeight(Current[I].X + Cache.StepX, Current[I].Y, Current[I].Z, Current[I].Color, Current[I].TextureCoord)
        else if X > HalfWf then
          Cache.OnGetHeight(Current[I].X - Cache.StepX, Current[I].Y, Current[I].Z, Current[I].Color, Current[I].TextureCoord)
        else if Y < -HalfHf then
          Cache.OnGetHeight(Current[I].X, Current[I].Y + Cache.StepY, Current[I].Z, Current[I].Color, Current[I].TextureCoord)
        else if Y > HalfHf then
          Cache.OnGetHeight(Current[I].X, Current[I].Y - Cache.StepY, Current[I].Z, Current[I].Color, Current[I].TextureCoord)
        else Cache.OnGetHeight(Current[I].X, Current[I].Y, Current[I].Z, Current[I].Color, Current[I].TextureCoord);
        X := X + Cache.StepX;
      end;
      Y := Y + Cache.StepY;
    end;
    LastX := LastX - 1;
    LastY := LastY - 1;
    for J := 1 to LastY do
    begin
      Previous := Cache.GetRow(J - 1);
      Current := Cache.GetRow(J);
      Next := Cache.GetRow(J + 1);
      GYCur := HalfH - OSWGeometry.Round(Current[0].Y);
      GYNext := HalfH - OSWGeometry.Round(Next[0].Y);
      GX := OSWGeometry.Round(Current[0].X) + HalfW;
      CliffProxy := Terrain.GetCliffProxy(GX, GYCur);
      HasMasterCL := Assigned(CliffProxy) and Assigned(CliffProxy.MasterObject);
      CliffProxy := Terrain.GetCliffProxy(GX, GYNext);
      HasMasterNL := Assigned(CliffProxy) and Assigned(CliffProxy.MasterObject);
      for I := 1 to LastX do
      begin
        NX := 0;
        NY := 0;
        SlopeX := 0;
        SlopeY := 0;
        GX := OSWGeometry.Round(Current[I].X) + HalfW;
        CliffProxy := Terrain.GetCliffProxy(GX, GYCur);
        HasMasterCC := Assigned(CliffProxy) and Assigned(CliffProxy.MasterObject);
        CliffProxy := Terrain.GetCliffProxy(GX, GYNext);
        HasMasterNC := Assigned(CliffProxy) and Assigned(CliffProxy.MasterObject);
        if (not HasMasterCL) or (not HasMasterNL) then
        begin
          SlopeX := (Current[I - 1].Z - Current[I].Z) * InvStepX;
          Inc(NX);
        end;
        if (not HasMasterCC) or (not HasMasterNC) then
        begin
          SlopeX := SlopeX + (Current[I].Z - Current[I + 1].Z) * InvStepX;
          Inc(NX);
        end;
        if (not HasMasterCL) or (not HasMasterCC) then
        begin
          SlopeY := (Previous[I].Z - Current[I].Z) * InvStepY;
          Inc(NY);
        end;
        if (not HasMasterNL) or (not HasMasterNC) then
        begin
          SlopeY := SlopeY + (Current[I].Z - Next[I].Z) * InvStepY;
          Inc(NY);
        end;
        if (NX > 0) and (NY > 0) then
          Current[I].Normal := VectorNormalize(AffineVectorMake(SlopeX / NX, SlopeY / NY, NormalZ))
        else Current[I].Normal := ZVector;
        HasMasterCL := HasMasterCC;
        HasMasterNL := HasMasterNC;
      end;
      if J > 1 then BuildSectorRow(LastX, Previous, Current, Cache);
    end;
{$IFDEF HF_USE_VBO}
    UseVBO := CanUseTerrainVBO;
    if UseVBO then
    begin
      TotalDetailVerts := 0;
      for K := Cache.GroupCount - 1 downto 0 do
        if (Cache.Groups[K].Count > 0) and (Cache.Groups[K].Mode = tex1) then
          Inc(TotalDetailVerts, Cache.Groups[K].Count * 6);
      if TotalDetailVerts > 0 then
      begin
        if Length(Cache.DetailVBOScratch) < TotalDetailVerts then
          SetLength(Cache.DetailVBOScratch, TotalDetailVerts);
        if Length(Cache.CliffProxyFlags) < Cache.VertexCount then
          SetLength(Cache.CliffProxyFlags, Cache.VertexCount);
        for VIdx := 0 to Cache.VertexCount - 1 do
        begin
          GX := OSWGeometry.Trunc(Cache.Vertices[VIdx].Position[0]) + HalfW;
          GYCur := OSWGeometry.Trunc(-Cache.Vertices[VIdx].Position[1]) + HalfH;
          Cache.CliffProxyFlags[VIdx] :=
            Assigned(Terrain.GetCliffProxy(GX, GYCur)) or
            Assigned(Terrain.GetCliffProxy(GX - 1, GYCur)) or
            Assigned(Terrain.GetCliffProxy(GX, GYCur - 1)) or
            Assigned(Terrain.GetCliffProxy(GX - 1, GYCur - 1));
        end;
        CurVert := 0;
        PVert := @Cache.DetailVBOScratch[0];
        for K := Cache.GroupCount - 1 downto 0 do
          if (Cache.Groups[K].Count > 0) and (Cache.Groups[K].Mode = tex1) then
          begin
            Group := AddNewFaceGroup;
            Group.MaterialIndex := Cache.Groups[K].MaterialIndex;
            IsMulti := Cache.Texture2Name(Group.MaterialIndex);
            Group.IsMultiTex := IsMulti;
            Group.VBOFirstVertex := CurVert;
            Group.VBOVertexCount := Cache.Groups[K].Count * 6;
            DetailTriangleCount := DetailTriangleCount + Cache.Groups[K].Count * 2;
            if not IsMulti then
            begin
              for FaceIndex := 0 to Cache.Groups[K].Count - 1 do
              begin
                FacePtr := @Cache.Groups[K].Faces[FaceIndex];
                I0 := FacePtr^.Vertices[0];
                I1 := FacePtr^.Vertices[1];
                I2 := FacePtr^.Vertices[2];
                I3 := FacePtr^.Vertices[3];
                V0 := @Cache.Vertices[I0];
                V1 := @Cache.Vertices[I1];
                V2 := @Cache.Vertices[I2];
                V3 := @Cache.Vertices[I3];

                Vert1.Pos[0] := V1^.Position[0]; Vert1.Pos[1] := V1^.Position[1]; Vert1.Pos[2] := V1^.Position[2];
                if Cache.CliffProxyFlags[I1] then Vert1.Normal := ZVector else Vert1.Normal := V1^.Normal;
                Vert1.Color := V1^.Color;
                Vert1.UV0 := FacePtr^.TextureCoords[1];
                Vert1.UV1 := NullTexPoint;

                Vert0.Pos[0] := V0^.Position[0]; Vert0.Pos[1] := V0^.Position[1]; Vert0.Pos[2] := V0^.Position[2];
                if Cache.CliffProxyFlags[I0] then Vert0.Normal := ZVector else Vert0.Normal := V0^.Normal;
                Vert0.Color := V0^.Color;
                Vert0.UV0 := FacePtr^.TextureCoords[0];
                Vert0.UV1 := NullTexPoint;

                Vert2.Pos[0] := V2^.Position[0]; Vert2.Pos[1] := V2^.Position[1]; Vert2.Pos[2] := V2^.Position[2];
                if Cache.CliffProxyFlags[I2] then Vert2.Normal := ZVector else Vert2.Normal := V2^.Normal;
                Vert2.Color := V2^.Color;
                Vert2.UV0 := FacePtr^.TextureCoords[2];
                Vert2.UV1 := NullTexPoint;

                Vert3.Pos[0] := V3^.Position[0]; Vert3.Pos[1] := V3^.Position[1]; Vert3.Pos[2] := V3^.Position[2];
                if Cache.CliffProxyFlags[I3] then Vert3.Normal := ZVector else Vert3.Normal := V3^.Normal;
                Vert3.Color := V3^.Color;
                Vert3.UV0 := FacePtr^.TextureCoords[3];
                Vert3.UV1 := NullTexPoint;

                PVert^ := Vert1; Inc(PVert);
                PVert^ := Vert0; Inc(PVert);
                PVert^ := Vert2; Inc(PVert);
                PVert^ := Vert2; Inc(PVert);
                PVert^ := Vert0; Inc(PVert);
                PVert^ := Vert3; Inc(PVert);
                Inc(CurVert, 6);
              end;
            end
            else
            begin
              for FaceIndex := 0 to Cache.Groups[K].Count - 1 do
              begin
                FacePtr := @Cache.Groups[K].Faces[FaceIndex];
                I0 := FacePtr^.Vertices[0];
                I1 := FacePtr^.Vertices[1];
                I2 := FacePtr^.Vertices[2];
                I3 := FacePtr^.Vertices[3];
                V0 := @Cache.Vertices[I0];
                V1 := @Cache.Vertices[I1];
                V2 := @Cache.Vertices[I2];
                V3 := @Cache.Vertices[I3];

                Vert1.Pos[0] := V1^.Position[0]; Vert1.Pos[1] := V1^.Position[1]; Vert1.Pos[2] := V1^.Position[2];
                Vert1.Normal := V1^.Normal;
                Vert1.Color := V1^.Color;
                Vert1.UV0 := FacePtr^.TextureCoords[1];
                Vert1.UV1 := FacePtr^.SecondTextureCoords[1];

                Vert0.Pos[0] := V0^.Position[0]; Vert0.Pos[1] := V0^.Position[1]; Vert0.Pos[2] := V0^.Position[2];
                Vert0.Normal := V0^.Normal;
                Vert0.Color := V0^.Color;
                Vert0.UV0 := FacePtr^.TextureCoords[0];
                Vert0.UV1 := FacePtr^.SecondTextureCoords[0];

                Vert2.Pos[0] := V2^.Position[0]; Vert2.Pos[1] := V2^.Position[1]; Vert2.Pos[2] := V2^.Position[2];
                Vert2.Normal := V2^.Normal;
                Vert2.Color := V2^.Color;
                Vert2.UV0 := FacePtr^.TextureCoords[2];
                Vert2.UV1 := FacePtr^.SecondTextureCoords[2];

                Vert3.Pos[0] := V3^.Position[0]; Vert3.Pos[1] := V3^.Position[1]; Vert3.Pos[2] := V3^.Position[2];
                Vert3.Normal := V3^.Normal;
                Vert3.Color := V3^.Color;
                Vert3.UV0 := FacePtr^.TextureCoords[3];
                Vert3.UV1 := FacePtr^.SecondTextureCoords[3];

                PVert^ := Vert1; Inc(PVert);
                PVert^ := Vert0; Inc(PVert);
                PVert^ := Vert2; Inc(PVert);
                PVert^ := Vert2; Inc(PVert);
                PVert^ := Vert0; Inc(PVert);
                PVert^ := Vert3; Inc(PVert);
                Inc(CurVert, 6);
              end;
            end;
          end;
        if not Assigned(DetailVBO) then
          DetailVBO := TOSWVBOArrayBufferHandle.Create;
        if DetailVBO.Handle = 0 then
          DetailVBO.AllocateHandle;
        if DetailVBO.Handle <> 0 then
        begin
          glBindBufferARB(HF_GL_ARRAY_BUFFER_ARB, Cardinal(DetailVBO.Handle));
          glBufferDataARB(HF_GL_ARRAY_BUFFER_ARB, PtrInt(TotalDetailVerts) * SizeOf(TXHeightFieldDetailVertex),
            @Cache.DetailVBOScratch[0], HF_GL_STATIC_DRAW_ARB);
          glBindBufferARB(HF_GL_ARRAY_BUFFER_ARB, 0);
        end;
      end
      else if Assigned(DetailVBO) then
      begin
        DetailVBO.Free;
        DetailVBO := nil;
      end;
    end
    else
{$ENDIF}
    for K := Cache.GroupCount - 1 downto 0 do
      if (Cache.Groups[K].Count > 0) and (Cache.Groups[K].Mode = tex1) then
      begin
        Group := AddNewFaceGroup;
        Group.MaterialIndex := Cache.Groups[K].MaterialIndex;
        glNewList(Group.GetHandle, $1300);
        try
          if not Cache.Texture2Name(Group.MaterialIndex) then
            for FaceIndex := 0 to Cache.Groups[K].Count - 1 do
            begin
              glBegin(5);
              Cache.Owner.IssuePoint(Cache.Vertices[Cache.Groups[K].Faces[FaceIndex].Vertices[1]].Position[0],
                Cache.Vertices[Cache.Groups[K].Faces[FaceIndex].Vertices[1]].Position[1], Cache.Vertices[Cache.Groups[K].Faces[FaceIndex].Vertices[1]].Position[2],
                Cache.Vertices[Cache.Groups[K].Faces[FaceIndex].Vertices[1]].Color, Cache.Groups[K].Faces[FaceIndex].TextureCoords[1],
                Cache.Vertices[Cache.Groups[K].Faces[FaceIndex].Vertices[1]].Normal);
              Cache.Owner.IssuePoint(Cache.Vertices[Cache.Groups[K].Faces[FaceIndex].Vertices[0]].Position[0],
                Cache.Vertices[Cache.Groups[K].Faces[FaceIndex].Vertices[0]].Position[1], Cache.Vertices[Cache.Groups[K].Faces[FaceIndex].Vertices[0]].Position[2],
                Cache.Vertices[Cache.Groups[K].Faces[FaceIndex].Vertices[0]].Color, Cache.Groups[K].Faces[FaceIndex].TextureCoords[0],
                Cache.Vertices[Cache.Groups[K].Faces[FaceIndex].Vertices[0]].Normal);
              Cache.Owner.IssuePoint(Cache.Vertices[Cache.Groups[K].Faces[FaceIndex].Vertices[2]].Position[0],
                Cache.Vertices[Cache.Groups[K].Faces[FaceIndex].Vertices[2]].Position[1], Cache.Vertices[Cache.Groups[K].Faces[FaceIndex].Vertices[2]].Position[2],
                Cache.Vertices[Cache.Groups[K].Faces[FaceIndex].Vertices[2]].Color, Cache.Groups[K].Faces[FaceIndex].TextureCoords[2],
                Cache.Vertices[Cache.Groups[K].Faces[FaceIndex].Vertices[2]].Normal);
              Cache.Owner.IssuePoint(Cache.Vertices[Cache.Groups[K].Faces[FaceIndex].Vertices[3]].Position[0],
                Cache.Vertices[Cache.Groups[K].Faces[FaceIndex].Vertices[3]].Position[1], Cache.Vertices[Cache.Groups[K].Faces[FaceIndex].Vertices[3]].Position[2],
                Cache.Vertices[Cache.Groups[K].Faces[FaceIndex].Vertices[3]].Color, Cache.Groups[K].Faces[FaceIndex].TextureCoords[3],
                Cache.Vertices[Cache.Groups[K].Faces[FaceIndex].Vertices[3]].Normal);
              glEnd;
              DetailTriangleCount := DetailTriangleCount + 2;
            end
          else
            for FaceIndex := 0 to Cache.Groups[K].Count - 1 do
            begin
              glBegin(5);
              Cache.Owner.IssuePointMultiTexture(Cache.Vertices[Cache.Groups[K].Faces[FaceIndex].Vertices[1]].Position[0],
                Cache.Vertices[Cache.Groups[K].Faces[FaceIndex].Vertices[1]].Position[1], Cache.Vertices[Cache.Groups[K].Faces[FaceIndex].Vertices[1]].Position[2],
                Cache.Vertices[Cache.Groups[K].Faces[FaceIndex].Vertices[1]].Color, Cache.Groups[K].Faces[FaceIndex].TextureCoords[1],
                Cache.Groups[K].Faces[FaceIndex].SecondTextureCoords[1], Cache.Vertices[Cache.Groups[K].Faces[FaceIndex].Vertices[1]].Normal);
              Cache.Owner.IssuePointMultiTexture(Cache.Vertices[Cache.Groups[K].Faces[FaceIndex].Vertices[0]].Position[0],
                Cache.Vertices[Cache.Groups[K].Faces[FaceIndex].Vertices[0]].Position[1], Cache.Vertices[Cache.Groups[K].Faces[FaceIndex].Vertices[0]].Position[2],
                Cache.Vertices[Cache.Groups[K].Faces[FaceIndex].Vertices[0]].Color, Cache.Groups[K].Faces[FaceIndex].TextureCoords[0],
                Cache.Groups[K].Faces[FaceIndex].SecondTextureCoords[0], Cache.Vertices[Cache.Groups[K].Faces[FaceIndex].Vertices[0]].Normal);
              Cache.Owner.IssuePointMultiTexture(Cache.Vertices[Cache.Groups[K].Faces[FaceIndex].Vertices[2]].Position[0],
                Cache.Vertices[Cache.Groups[K].Faces[FaceIndex].Vertices[2]].Position[1], Cache.Vertices[Cache.Groups[K].Faces[FaceIndex].Vertices[2]].Position[2],
                Cache.Vertices[Cache.Groups[K].Faces[FaceIndex].Vertices[2]].Color, Cache.Groups[K].Faces[FaceIndex].TextureCoords[2],
                Cache.Groups[K].Faces[FaceIndex].SecondTextureCoords[2], Cache.Vertices[Cache.Groups[K].Faces[FaceIndex].Vertices[2]].Normal);
              Cache.Owner.IssuePointMultiTexture(Cache.Vertices[Cache.Groups[K].Faces[FaceIndex].Vertices[3]].Position[0],
                Cache.Vertices[Cache.Groups[K].Faces[FaceIndex].Vertices[3]].Position[1], Cache.Vertices[Cache.Groups[K].Faces[FaceIndex].Vertices[3]].Position[2],
                Cache.Vertices[Cache.Groups[K].Faces[FaceIndex].Vertices[3]].Color, Cache.Groups[K].Faces[FaceIndex].TextureCoords[3],
                Cache.Groups[K].Faces[FaceIndex].SecondTextureCoords[3], Cache.Vertices[Cache.Groups[K].Faces[FaceIndex].Vertices[3]].Normal);
              glEnd;
              DetailTriangleCount := DetailTriangleCount + 2;
            end;
        finally
          glEndList;
        end;
      end;
    if Mode then
    begin
      SlopeX := Max(Terrain.Width, Terrain.Height);
{$IFDEF HF_USE_VBO}
      if UseVBO then
      begin
        HalfSlopeX := SlopeX * 0.5;
        InvSlopeX := 1.0 / SlopeX;
        MaxDepthVerts := (LastY div 2) * (((LastX + 1) div 2) * 2 + 2);
        if MaxDepthVerts > 0 then
        begin
          if Length(Cache.DepthVBOScratch) < MaxDepthVerts then
            SetLength(Cache.DepthVBOScratch, MaxDepthVerts);
          PDepthVert := @Cache.DepthVBOScratch[0];
          DepthVerts := 0;
          for J := 1 to LastY - 1 do
            if (J and 1) <> 0 then
            begin
              Current := Cache.GetRow(J);
              Next := Cache.GetRow(J + 2);
              for I := 1 to LastX do
                if (I and 1) <> 0 then
                begin
                  PDepthVert^.Pos[0] := Next[I].X;
                  PDepthVert^.Pos[1] := Next[I].Y;
                  PDepthVert^.Pos[2] := Next[I].Z;
                  PDepthVert^.Normal := Next[I].Normal;
                  PDepthVert^.Color := Next[I].Color;
                  PDepthVert^.UV0.S := (Next[I].X + HalfSlopeX) * InvSlopeX;
                  PDepthVert^.UV0.T := (Next[I].Y + HalfSlopeX) * InvSlopeX;
                  Inc(PDepthVert);
                  PDepthVert^.Pos[0] := Current[I].X;
                  PDepthVert^.Pos[1] := Current[I].Y;
                  PDepthVert^.Pos[2] := Current[I].Z;
                  PDepthVert^.Normal := Current[I].Normal;
                  PDepthVert^.Color := Current[I].Color;
                  PDepthVert^.UV0.S := (Current[I].X + HalfSlopeX) * InvSlopeX;
                  PDepthVert^.UV0.T := (Current[I].Y + HalfSlopeX) * InvSlopeX;
                  Inc(PDepthVert);
                  Inc(DepthVerts, 2);
                end;
              if J < LastY - 2 then
              begin
                PDepthVert^.Pos[0] := Current[LastX].X;
                PDepthVert^.Pos[1] := Current[LastX].Y;
                PDepthVert^.Pos[2] := Current[LastX].Z;
                PDepthVert^.Normal := Current[LastX].Normal;
                PDepthVert^.Color := Current[LastX].Color;
                PDepthVert^.UV0.S := (Current[LastX].X + HalfSlopeX) * InvSlopeX;
                PDepthVert^.UV0.T := (Current[LastX].Y + HalfSlopeX) * InvSlopeX;
                Inc(PDepthVert);
                Next := Cache.GetRow(J + 4);
                PDepthVert^.Pos[0] := Next[1].X;
                PDepthVert^.Pos[1] := Next[1].Y;
                PDepthVert^.Pos[2] := Next[1].Z;
                PDepthVert^.Normal := Next[1].Normal;
                PDepthVert^.Color := Next[1].Color;
                PDepthVert^.UV0.S := (Next[1].X + HalfSlopeX) * InvSlopeX;
                PDepthVert^.UV0.T := (Next[1].Y + HalfSlopeX) * InvSlopeX;
                Inc(PDepthVert);
                Inc(DepthVerts, 2);
              end;
              TriangleCount := TriangleCount + 2 * LastX;
            end;
          if DepthVerts > 0 then
          begin
            if not Assigned(DepthVBO) then
              DepthVBO := TOSWVBOArrayBufferHandle.Create;
            if DepthVBO.Handle = 0 then
              DepthVBO.AllocateHandle;
            if DepthVBO.Handle <> 0 then
            begin
              glBindBufferARB(HF_GL_ARRAY_BUFFER_ARB, Cardinal(DepthVBO.Handle));
              glBufferDataARB(HF_GL_ARRAY_BUFFER_ARB, PtrInt(DepthVerts) * SizeOf(TXHeightFieldDepthVertex),
                @Cache.DepthVBOScratch[0], HF_GL_STATIC_DRAW_ARB);
              glBindBufferARB(HF_GL_ARRAY_BUFFER_ARB, 0);
              DepthVertexCount := DepthVerts;
            end;
          end;
        end;
      end
      else
{$ENDIF}
      begin
        DisplayList := TOSWListHandle.Create;
        DisplayList.AllocateHandle;
        glNewList(GetHandle, $1300);
        glBegin(5);
        for J := 1 to LastY - 1 do
          if J mod 2 <> 0 then
          begin
            Current := Cache.GetRow(J);
            Next := Cache.GetRow(J + 2);
            for I := 1 to LastX do
              if I mod 2 <> 0 then
              begin
                if Cache.Owner.DrawMode <> hfcmNone then glColor4fv(@Next[I].Color);
                glNormal3fv(@Next[I].Normal);
                UV[0] := (Next[I].X + SlopeX / 2) / SlopeX;
                UV[1] := (Next[I].Y + SlopeX / 2) / SlopeX;
                xglTexCoord2fv(@UV);
                glVertex4f(Next[I].X, Next[I].Y, Next[I].Z, 1);
                if Cache.Owner.DrawMode <> hfcmNone then glColor4fv(@Current[I].Color);
                glNormal3fv(@Current[I].Normal);
                UV[0] := (Current[I].X + SlopeX / 2) / SlopeX;
                UV[1] := (Current[I].Y + SlopeX / 2) / SlopeX;
                xglTexCoord2fv(@UV);
                glVertex4f(Current[I].X, Current[I].Y, Current[I].Z, 1);
              end;
            if J < LastY - 2 then
            begin
              glVertex4f(Current[LastX].X, Current[LastX].Y, Current[LastX].Z, 1);
              Next := Cache.GetRow(J + 4);
              glVertex4f(Next[1].X, Next[1].Y, Next[1].Z, 1);
            end;
            TriangleCount := TriangleCount + 2 * LastX;
          end;
        glEnd;
        glEndList;
      end;
    end;
    Dirty := False;
  end;
end;
{ @end $818920 }

{ @routine $819E58 TXHeightFieldSector_RebuildSectorDepth }
procedure TXHeightFieldSector.RebuildSectorDepth(Cache: TXHeightFieldCacheInfo);
var
  I, J, LastX, LastY: Integer;
  Current, Next, Previous: TCacheCellsLine;
  SectorX, SectorY: Integer;
  NX, NY, HalfW, HalfH, GX, GYCur, GYNext: Integer;
  SlopeX, SlopeY, InvStepX, InvStepY: Single;
  UV: TVector2f;
  SampleX, SampleY, NormalZ: Single;
  Terrain: TXTerrainData;
  CliffProxy: TXCliffProxy;
  HasMasterCL, HasMasterNL, HasMasterCC, HasMasterNC: Boolean;
{$IFDEF HF_USE_VBO}
  MaxDepthVerts, DepthVerts: Integer;
  HalfSlopeX, InvSlopeX: Single;
  PDepthVert: PXHeightFieldDepthVertex;
{$ENDIF}
begin
  DisplayList.Free;
  DisplayList := nil;
{$IFDEF HF_USE_VBO}
  DepthVertexCount := 0;
{$ENDIF}
  TriangleCount := 0;
  MinX := Cache.MinX;
  MinY := Cache.MinY;
  MaxX := Cache.MaxX;
  MaxY := Cache.MaxY;
  Columns := OSWGeometry.Round((Cache.MaxX - Cache.MinX) / Cache.StepX);
  Rows := OSWGeometry.Round((Cache.MaxY - Cache.MinY) / Cache.StepY);
  LastY := Rows + 2;
  LastX := Columns + 2;
  if not Cache.Owner.UpwardNormals then NormalZ := -1 else NormalZ := 1;
  Terrain := Cache.Owner.TerrainData;
  HalfW := Terrain.Width div 2;
  HalfH := Terrain.Height div 2;
  InvStepX := Cache.InvStepX;
  InvStepY := Cache.InvStepY;
  SampleY := Cache.MinY - Cache.StepY;
  for J := 0 to LastY do
  begin
    Current := Cache.GetRow(J);
    SampleX := Cache.MinX - Cache.StepX;
    for I := 0 to LastX do
    begin
      with Current[I] do
      begin
        X := SampleX;
        Y := SampleY;
        with TextureCoord do
        begin
          S := SampleX;
          T := SampleY;
        end;
        Cache.OnGetHeight(X, Y, Z, Color, TextureCoord);
      end;
      SampleX := SampleX + Cache.StepX;
    end;
    SampleY := SampleY + Cache.StepY;
  end;
  LastX := LastX - 1;
  LastY := LastY - 1;
  for J := 1 to LastY do
  begin
    Previous := Cache.GetRow(J - 1);
    Current := Cache.GetRow(J);
    Next := Cache.GetRow(J + 1);
    GYCur := HalfH - OSWGeometry.Round(Current[0].Y);
    GYNext := HalfH - OSWGeometry.Round(Next[0].Y);
    GX := OSWGeometry.Round(Current[0].X) + HalfW;
    CliffProxy := Terrain.GetCliffProxy(GX, GYCur);
    HasMasterCL := Assigned(CliffProxy) and Assigned(CliffProxy.MasterObject);
    CliffProxy := Terrain.GetCliffProxy(GX, GYNext);
    HasMasterNL := Assigned(CliffProxy) and Assigned(CliffProxy.MasterObject);
    for I := 1 to LastX do
    begin
      NX := 0;
      NY := 0;
      SlopeX := 0;
      SlopeY := 0;
      GX := OSWGeometry.Round(Current[I].X) + HalfW;
      CliffProxy := Terrain.GetCliffProxy(GX, GYCur);
      HasMasterCC := Assigned(CliffProxy) and Assigned(CliffProxy.MasterObject);
      CliffProxy := Terrain.GetCliffProxy(GX, GYNext);
      HasMasterNC := Assigned(CliffProxy) and Assigned(CliffProxy.MasterObject);
      if (not HasMasterCL) or (not HasMasterNL) then
      begin
        SlopeX := (Current[I - 1].Z - Current[I].Z) * InvStepX;
        Inc(NX);
      end;
      if (not HasMasterCC) or (not HasMasterNC) then
      begin
        SlopeX := SlopeX + (Current[I].Z - Current[I + 1].Z) * InvStepX;
        Inc(NX);
      end;
      if (not HasMasterCL) or (not HasMasterCC) then
      begin
        SlopeY := (Previous[I].Z - Current[I].Z) * InvStepY;
        Inc(NY);
      end;
      if (not HasMasterNL) or (not HasMasterNC) then
      begin
        SlopeY := SlopeY + (Current[I].Z - Next[I].Z) * InvStepY;
        Inc(NY);
      end;
      if (NX > 0) and (NY > 0) then
        Current[I].Normal := VectorNormalize(AffineVectorMake(SlopeX / NX, SlopeY / NY, NormalZ))
      else Current[I].Normal := ZVector;
      HasMasterCL := HasMasterCC;
      HasMasterNL := HasMasterNC;
    end;
{$IFNDEF HF_USE_VBO}
    if J > 1 then BuildSectorRow(LastX, Previous, Current, Cache);
{$ENDIF}
  end;
  SlopeX := Max(Terrain.Width, Terrain.Height);
{$IFDEF HF_USE_VBO}
  if CanUseTerrainVBO then
  begin
    HalfSlopeX := SlopeX * 0.5;
    InvSlopeX := 1.0 / SlopeX;
    MaxDepthVerts := (LastY div 2) * (((LastX + 1) div 2) * 2 + 2);
    if MaxDepthVerts > 0 then
    begin
      if Length(Cache.DepthVBOScratch) < MaxDepthVerts then
        SetLength(Cache.DepthVBOScratch, MaxDepthVerts);
      PDepthVert := @Cache.DepthVBOScratch[0];
      DepthVerts := 0;
      for J := 1 to LastY - 1 do
      begin
        if (J and 1) = 0 then Continue;
        Current := Cache.GetRow(J);
        Next := Cache.GetRow(J + 2);
        for I := 1 to LastX do
        begin
          if (I and 1) = 0 then Continue;
          PDepthVert^.Pos[0] := Next[I].X;
          PDepthVert^.Pos[1] := Next[I].Y;
          PDepthVert^.Pos[2] := Next[I].Z;
          PDepthVert^.Normal := Next[I].Normal;
          PDepthVert^.Color := Next[I].Color;
          PDepthVert^.UV0.S := (Next[I].X + HalfSlopeX) * InvSlopeX;
          PDepthVert^.UV0.T := (Next[I].Y + HalfSlopeX) * InvSlopeX;
          Inc(PDepthVert);
          PDepthVert^.Pos[0] := Current[I].X;
          PDepthVert^.Pos[1] := Current[I].Y;
          PDepthVert^.Pos[2] := Current[I].Z;
          PDepthVert^.Normal := Current[I].Normal;
          PDepthVert^.Color := Current[I].Color;
          PDepthVert^.UV0.S := (Current[I].X + HalfSlopeX) * InvSlopeX;
          PDepthVert^.UV0.T := (Current[I].Y + HalfSlopeX) * InvSlopeX;
          Inc(PDepthVert);
          Inc(DepthVerts, 2);
        end;
        if J < LastY - 2 then
        begin
          PDepthVert^.Pos[0] := Current[LastX].X;
          PDepthVert^.Pos[1] := Current[LastX].Y;
          PDepthVert^.Pos[2] := Current[LastX].Z;
          PDepthVert^.Normal := Current[LastX].Normal;
          PDepthVert^.Color := Current[LastX].Color;
          PDepthVert^.UV0.S := (Current[LastX].X + HalfSlopeX) * InvSlopeX;
          PDepthVert^.UV0.T := (Current[LastX].Y + HalfSlopeX) * InvSlopeX;
          Inc(PDepthVert);
          Next := Cache.GetRow(J + 4);
          PDepthVert^.Pos[0] := Next[1].X;
          PDepthVert^.Pos[1] := Next[1].Y;
          PDepthVert^.Pos[2] := Next[1].Z;
          PDepthVert^.Normal := Next[1].Normal;
          PDepthVert^.Color := Next[1].Color;
          PDepthVert^.UV0.S := (Next[1].X + HalfSlopeX) * InvSlopeX;
          PDepthVert^.UV0.T := (Next[1].Y + HalfSlopeX) * InvSlopeX;
          Inc(PDepthVert);
          Inc(DepthVerts, 2);
        end;
        TriangleCount := TriangleCount + 2 * LastX;
      end;
      if DepthVerts > 0 then
      begin
        if not Assigned(DepthVBO) then
          DepthVBO := TOSWVBOArrayBufferHandle.Create;
        if DepthVBO.Handle = 0 then
          DepthVBO.AllocateHandle;
        if DepthVBO.Handle <> 0 then
        begin
          glBindBufferARB(HF_GL_ARRAY_BUFFER_ARB, Cardinal(DepthVBO.Handle));
          glBufferDataARB(HF_GL_ARRAY_BUFFER_ARB, PtrInt(DepthVerts) * SizeOf(TXHeightFieldDepthVertex),
            @Cache.DepthVBOScratch[0], HF_GL_STATIC_DRAW_ARB);
          glBindBufferARB(HF_GL_ARRAY_BUFFER_ARB, 0);
          DepthVertexCount := DepthVerts;
        end;
      end;
    end;
    Exit;
  end;
{$ENDIF}
  DisplayList := TOSWListHandle.Create;
  DisplayList.AllocateHandle;
  glNewList(GetHandle, $1300);
  glBegin(5);
  for J := 1 to LastY - 1 do
    begin
    if J mod 2 = 0 then Continue;
      Current := Cache.GetRow(J);
      Next := Cache.GetRow(J + 2);
      for I := 1 to LastX do
        begin
        if I mod 2 = 0 then Continue;
          glNormal3fv(@Next[I].Normal);
          UV[0] := (Next[I].X + SlopeX / 2) / SlopeX;
          UV[1] := (Next[I].Y + SlopeX / 2) / SlopeX;
          xglTexCoord2fv(@UV);
          glVertex4f(Next[I].X, Next[I].Y, Next[I].Z, 1);
          glNormal3fv(@Current[I].Normal);
          UV[0] := (Current[I].X + SlopeX / 2) / SlopeX;
          UV[1] := (Current[I].Y + SlopeX / 2) / SlopeX;
          xglTexCoord2fv(@UV);
          glVertex4f(Current[I].X, Current[I].Y, Current[I].Z, 1);
        end;
      if J < LastY - 2 then
      begin
        glVertex4f(Current[LastX].X, Current[LastX].Y, Current[LastX].Z, 1);
        Next := Cache.GetRow(J + 4);
        glVertex4f(Next[1].X, Next[1].Y, Next[1].Z, 1);
      end;
      TriangleCount := TriangleCount + 2 * LastX;
    end;
  glEnd;
  glEndList;
end;
{ @end $819E58 }

{ @routine $81A85C TXHeightFieldSector_GetHandle }
function TXHeightFieldSector.GetHandle: Cardinal;
begin
  if not Assigned(DisplayList) then DisplayList := TOSWListHandle.Create;
  Result := DisplayList.Handle;
end;
{ @end $81A85C }

{ @routine $81A87C TXHeightFieldFaceGroup_Create }
constructor TXHeightFieldFaceGroup.Create;
begin
  MaterialIndex := -1;
  DisplayList := nil;
  Sector := nil;
{$IFDEF HF_USE_VBO}
  VBOFirstVertex := 0;
  VBOVertexCount := 0;
  IsMultiTex := False;
{$ENDIF}
end;
{ @end $81A87C }

{ @routine $81A8B0 TXHeightFieldFaceGroup_Destroy }
destructor TXHeightFieldFaceGroup.Destroy;
begin
  if Assigned(DisplayList) then DisplayList.Free;
  inherited Destroy;
end;
{ @end $81A8B0 }

{ @routine $81A8E4 TXHeightFieldFaceGroup_GetHandle }
function TXHeightFieldFaceGroup.GetHandle: Cardinal;
begin
  if not Assigned(DisplayList) then DisplayList := TOSWListHandle.Create;
  Result := DisplayList.Handle;
  if Result = 0 then
  begin
    DisplayList.AllocateHandle;
    Result := DisplayList.Handle;
  end;
end;
{ @end $81A8E4 }

{ @routine $81A918 TXHeightFieldCacheInfo_Create }
constructor TXHeightFieldCacheInfo.Create(AOwner: TXHeightField);
begin
  Owner := AOwner;
  MaterialLists := TPersistentObjectList.Create;
  MaterialLists.ReleaseStorageOnClear := False;
  ActiveList := TPersistentObjectList.Create;
  ActiveList.ReleaseStorageOnClear := False;
end;
{ @end $81A918 }

{ @routine $81A978 TXHeightFieldCacheInfo_Destroy }
destructor TXHeightFieldCacheInfo.Destroy;
var I: Integer;
begin
  MaterialLists.CleanFree;
  ActiveList.Free;
  for I := 0 to Length(Cells) - 1 do Cells[I] := nil;
  Cells := nil;
  Vertices := nil;
  for I := 0 to Length(Groups) - 1 do Groups[I].Faces := nil;
  Groups := nil;
{$IFDEF HF_USE_VBO}
  DetailVBOScratch := nil;
  DepthVBOScratch := nil;
  CliffProxyFlags := nil;
{$ENDIF}
  inherited Destroy;
end;
{ @end $81A978 }

{ @routine $81AA3C TXHeightFieldCacheInfo_AddQuad }
procedure TXHeightFieldCacheInfo.AddQuad(Face: TMultMaterialQuadData; MaterialIndex: Integer; Mode: TMaterialDepth);
var
  NewCount, CurCap, NewCap: Integer;
begin
  if MaterialIndex < Owner.MaterialLibrary.Materials.Count then
  begin
    NewCount := Groups[MaterialIndex].Count + 1;
    Groups[MaterialIndex].Count := NewCount;
    CurCap := Length(Groups[MaterialIndex].Faces);
    if CurCap < NewCount then
    begin
      NewCap := CurCap * 2;
      if NewCap < 64 then NewCap := 64;
      if NewCap < NewCount then NewCap := NewCount;
      SetLength(Groups[MaterialIndex].Faces, NewCap);
    end;
    Groups[MaterialIndex].Mode := Mode;
    Groups[MaterialIndex].Faces[NewCount - 1] := Face;
  end;
end;
{ @end $81AA3C }

{ @routine $81AB9C TXHeightFieldCacheInfo_AddVertex }
procedure TXHeightFieldCacheInfo.AddVertex(Cell: TCacheCellData);
begin
  Inc(VertexCount);
  if Length(Vertices) < VertexCount then SetLength(Vertices, VertexCount + 100);
  SetVector(Vertices[VertexCount - 1].Position, Cell.X, Cell.Y, Cell.Z, 1);
  Vertices[VertexCount - 1].Color := Cell.Color;
  Vertices[VertexCount - 1].Normal := Cell.Normal;
end;
{ @end $81AB9C }

{ @routine $81AC54 TXHeightFieldCacheInfo_MultMaterial2Field }
procedure TXHeightFieldCacheInfo.MultMaterial2Field(X, Y: Single; var Count: Byte);
begin
  OnGetFaces(X, Y, Layers, Count);
end;
{ @end $81AC54 }

{ @routine $81AC70 TXHeightFieldCacheInfo_Texture2Name }
function TXHeightFieldCacheInfo.Texture2Name(Index: Integer): Boolean;
begin
  Result := Owner.MaterialLibrary.Materials.GetItems(Index).Texture2Name <> '';
end;
{ @end $81AC70 }

{ @routine $81AC98 TXHeightFieldCacheInfo_Initialize }
procedure TXHeightFieldCacheInfo.Initialize(DX, DY: Single; NewSize: Integer);
var I: Integer;
begin
  StepX := DX;
  StepY := DY;
  InvStepX := 1 / DX;
  InvStepY := 1 / DY;
  Size := NewSize;
  Size := NewSize + 3;
  if Length(Cells) < Size then
  begin
    for I := 0 to Length(Cells) - 1 do Cells[I] := nil;
    SetLength(Cells, Size, Size);
  end;
  if MaterialLists.Count < Owner.MaterialLibrary.Materials.Count then
  begin
    MaterialLists.Clean;
    MaterialLists.Count := Owner.MaterialLibrary.Materials.Count;
    for I := 0 to MaterialLists.Count - 1 do MaterialLists[I] := nil;
  end;
  for I := Owner.MaterialLibrary.Materials.Count - 1 downto 0 do
    if not Assigned(MaterialLists.List^[I]) then
    begin
      MaterialLists[I] := TPersistentObjectList.Create;
      TPersistentObjectList(MaterialLists.List^[I]).ReleaseStorageOnClear := False;
    end
    else TPersistentObjectList(MaterialLists.List^[I]).Clear;
  ActiveList.Clear;
end;
{ @end $81AC98 }

{ @routine $81ADF8 TXHeightFieldCacheInfo_InitializeIgnoreMaterials }
procedure TXHeightFieldCacheInfo.InitializeIgnoreMaterials(DX, DY: Single; NewSize: Integer);
var I: Integer;
begin
  StepX := DX;
  StepY := DY;
  InvStepX := 1 / DX;
  InvStepY := 1 / DY;
  Size := NewSize;
  NewSize := NewSize + 3;
  Size := NewSize;
  if Length(Cells) < Size then
  begin
    for I := 0 to Length(Cells) - 1 do Cells[I] := nil;
    SetLength(Cells, Size, Size);
  end;
  ActiveList.Clear;
end;
{ @end $81ADF8 }

{ @routine $81AE94 TXHeightFieldCacheInfo_SetColumnInfo }
procedure TXHeightFieldCacheInfo.SetColumnInfo(Index: Integer; Minimum, Maximum: Single);
begin
  Row := Index;
  MinX := Minimum;
  MaxX := Maximum;
end;
{ @end $81AE94 }

{ @routine $81AEAC TXHeightFieldCacheInfo_SetRowInfoAndPrepare }
procedure TXHeightFieldCacheInfo.SetRowInfoAndPrepare(Index: Integer; Minimum, Maximum: Single);
var I: Integer;
begin
  Column := Index;
  MinY := Minimum;
  MaxY := Maximum;
  VertexCount := 0;
  GroupCount := 0;
  GroupCount := Owner.MaterialLibrary.Materials.Count;
  if Length(Groups) < Owner.MaterialLibrary.Materials.Count then
    SetLength(Groups, Owner.MaterialLibrary.Materials.Count);
  for I := 0 to Owner.MaterialLibrary.Materials.Count - 1 do
  begin
    Groups[I].MaterialIndex := I;
    Groups[I].Count := 0;
  end;
end;
{ @end $81AEAC }

{ @routine $81AF84 TXHeightFieldCacheInfo_GetRow }
function TXHeightFieldCacheInfo.GetRow(Index: Integer): TCacheCellsLine;
begin
  Result := Cells[Index];
end;
{ @end $81AF84 }

// @unit-initialization $81AFD4
// @unit-finalization $81AFA4
initialization
end.
