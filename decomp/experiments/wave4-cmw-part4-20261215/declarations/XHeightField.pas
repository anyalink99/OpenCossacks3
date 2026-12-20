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
    Member1161: TTexPointQuad;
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
    Member1161: TTexPointQuad;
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
    TextureCoord: TDeclType1218;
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
    Member1044: Single;
    Member1045: Single;
    Member1055: TPersistentObjectList;
    ActiveList: TPersistentObjectList;
    OnEvent1083: TMultMaterialEvent;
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
    OnEvent1083: TMultMaterialEvent;
    OnGetHeight: THeightFieldGetHeightEvent;
    OnEvent1086: THeightFieldGetHeight2Event;
    Member0092: Boolean;
    Member1212: TXTerrainDrawMode;
    Member0065: TXTerrainGridElements;
    Member1260: TFrustumQuad;
    Member0053: TFrustumQuad;
    Cache: TXHeightFieldCacheInfo;
    Sectors: array of array of TObject;
    Member1162: Integer;
    Member1163: Integer;
    Member1164: Integer;
    MaterialCache: array of array of SmallInt;
    Member0050: array of array of ShortInt;
    DirtyFlags: THeightFieldStates;
    Options: THeightFieldOptions;
    TriangleCount: Integer;
    Member0082: THeightFieldColorMode;
    StepX: Single;
    StepY: Single;
    Member1238: Boolean;
    OnEvent1087: TXTerrainDataChange;
    CacheMode: Boolean;
    Member0049: Boolean;
    Member0388: TObject;
    Framebuffer: TObject;
    Member1244: Boolean;
    ShadowMap: TObject;
    CoverManager: TObject;
    FCoverEnabled: Boolean;
    FCoverPPLEnabled: Boolean;
    Member0057: Byte;
    Member1204: Boolean;
    FSelfShadowing: Boolean;
    Member1169: Single;
    Member1259: TAffineVector;
    Member1258: TAffineVector;
  end;

implementation

end.
