unit XHeightField;

interface

uses Wave4Part4Base;

type
  TMaterialDepth = (tex1, tex2, tex3, tex4);
  TTexPointQuad = array[0..3] of TTexPoint;

  TMultMaterialLayer = record
    MaterialIndex: Integer;
    Mode: TMaterialDepth;
    TextureCoords: TTexPointQuad;
    SecondTextureCoords: TTexPointQuad;
  end;
  TMultMaterialLayerArray = array[0..4] of TMultMaterialLayer;

  TXTerrainDrawMode = (tdmTextured, tdmWireframe, tdmHidden);
  TXTerrainGridElement = (tgeNone, tgeSector, tgeLarge, tgeMedium, tgeSmall, tgeNormals);
  TXTerrainGridElements = set of TXTerrainGridElement;
  TXTerrainDataChange = procedure(x, y: Single) of object;
  TMultMaterialEvent = procedure(X, Y: Single; var Faces: TMultMaterialLayerArray; var Count: Byte) of object;

  TMultMaterialVertexData = record
    Position: TVector4f;
    Color: TVector4f;
    Normal: TVector3f;
  end;
  TMultMaterialVertexDataArray = array of TMultMaterialVertexData;

  TMultMaterialQuadData = record
    Vertices: array[0..3] of Integer;
    TextureCoords: TTexPointQuad;
    SecondTextureCoords: TTexPointQuad;
  end;
  TMultMaterialQuadDataArray = array of TMultMaterialQuadData;

  TMultMaterialGroupData = record
    MaterialIndex: Integer;
    Mode: TMaterialDepth;
    Faces: TMultMaterialQuadDataArray;
    Count: Integer;
  end;
  TMultMaterialGroupDataArray = array of TMultMaterialGroupData;

  TCacheCellData = record
    X: Single;
    Y: Single;
    Z: Single;
    Color: TVector4f;
    TextureCoord: THeightFieldTexCoord;
    Normal: TVector3f;
  end;
  TCacheCellsLine = array of TCacheCellData;

  TXHeightField = class;

  TXHeightFieldCacheInfo = class(TObject)
  public
    Cells: array of TCacheCellsLine;
    Size: Integer;
    Row: Integer;
    Column: Integer;
    MinX: Single;
    MinY: Single;
    MaxX: Single;
    MaxY: Single;
    StepX: Single;
    StepY: Single;
    InvStepX: Single;
    InvStepY: Single;
    MaterialLists: TPersistentObjectList;
    ActiveList: TPersistentObjectList;
    OnGetFaces: TMultMaterialEvent;
    OnGetHeight: THeightFieldGetHeightEvent;
    Layers: TMultMaterialLayerArray;
    Vertices: TMultMaterialVertexDataArray;
    VertexCount: Integer;
    Groups: TMultMaterialGroupDataArray;
    GroupCount: Integer;
    Owner: TXHeightField;
  end;

  THeightFieldState = (hfsDataSourceResized);
  THeightFieldStates = set of THeightFieldState;

  TXHeightField = class(TOSWBaseSceneObject)
  public
    TerrainData: TObject;
    TerrainSet: TObject;
    Map: TObject;
    MaterialLibrary: TObject;
    OnGetFaces: TMultMaterialEvent;
    OnGetHeight: THeightFieldGetHeightEvent;
    OnSample: THeightFieldGetHeight2Event;
    FacesEnabled: Boolean;
    TerrainMode: TXTerrainDrawMode;
    DebugFlags: TXTerrainGridElements;
    VisibleQuad: TFrustumQuad;
    ClipQuad: TFrustumQuad;
    Cache: TXHeightFieldCacheInfo;
    Sectors: array of array of TObject;
    SectorColumns: Integer;
    SectorRows: Integer;
    SectorSize: Integer;
    MaterialCache: array of array of SmallInt;
    CliffCache: array of array of ShortInt;
    DirtyFlags: THeightFieldStates;
    Options: THeightFieldOptions;
    TriangleCount: Integer;
    DrawMode: THeightFieldColorMode;
    StepX: Single;
    StepY: Single;
    UpwardNormals: Boolean;
    OnTerrainChange: TXTerrainDataChange;
    CacheMode: Boolean;
    ChangedFlag: Boolean;
    FieldMaterial: TObject;
    Framebuffer: TObject;
    UseFramebuffer: Boolean;
    ShadowMap: TObject;
    CoverManager: TObject;
    FCoverEnabled: Boolean;
    FCoverPPLEnabled: Boolean;
    CoverSeason: Byte;
    SuppressFog: Boolean;
    FSelfShadowing: Boolean;
    SelfShadowOffset: Single;
    VisibleMinimum: TAffineVector;
    VisibleMaximum: TAffineVector;
  end;

implementation

end.
