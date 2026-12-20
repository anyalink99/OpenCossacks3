unit FileLWO;
{$I oc3.inc}

{ The LightWave object (LWO2) reader of the native unit FILELWO (code 0x554E28..0x5570EF, RTTI/symbol unit name
  FILELWO; the game's Linux build names it FILELWO$_$...). It reads the IFF FORM/LWO2 chunk graph: layers, points,
  polygons, polygon tags, vertex maps, tags, surfaces and clips, keeps the big-endian payloads, resolves tags and
  material names and computes polygon and smoothed point normals. OSWFileLWO turns the graph into mesh objects.
  Bodies: the Pascal recovery under decomp/recovered/pascal-lwo-model (relocation-checked against the game image),
  plus the routines it lacks (ArcTan2 0x554F78, ReverseByteOrder 0x555258, the two constructors, GetIndice,
  GetPolsCount, TLWChunk.Loaded, unit initialization/finalization) from the game disassembly. Only the routines
  present in the game are kept. The file is read byte for byte as by the original (same reads, same seeks). }

interface

uses
  Classes, SysUtils;

type
  TID4 = array[0..3] of AnsiChar;
  PID4 = ^TID4;
  TID4DynArray = array of TID4;

const
  ID_NULL = '#0#0#0#0';

  ID_LWSC: TID4 = 'LWSC';
  ID_FORM: TID4 = 'FORM';
  ID_LWOB: TID4 = 'LWOB';
  ID_LWLO: TID4 = 'LWLO';
  ID_LAYR: TID4 = 'LAYR';                          { 0x8F6224 }
  ID_PNTS: TID4 = 'PNTS';                          { 0x8F6228 }
  ID_SRFS: TID4 = 'SRFS';
  ID_POLS: TID4 = 'POLS';                          { 0x8F622C }
  ID_CRVS: TID4 = 'CRVS';
  ID_PCHS: TID4 = 'PCHS';
  ID_SURF: TID4 = 'SURF';                          { 0x8F6230 }
  ID_COLR: TID4 = 'COLR';                          { 0x8F6234 }
  ID_FLAG: TID4 = 'FLAG';
  ID_LUMI: TID4 = 'LUMI';                          { 0x8F6238 }
  ID_DIFF: TID4 = 'DIFF';                          { 0x8F623C }
  ID_SPEC: TID4 = 'SPEC';                          { 0x8F6240 }
  ID_REFL: TID4 = 'REFL';                          { 0x8F6244 }
  ID_TRAN: TID4 = 'TRAN';                          { 0x8F6248 }
  ID_VLUM: TID4 = 'VLUM';
  ID_VDIF: TID4 = 'VDIF';
  ID_VSPC: TID4 = 'VSPC';
  ID_VRFL: TID4 = 'VRFL';
  ID_VTRN: TID4 = 'VTRN';
  ID_GLOS: TID4 = 'GLOS';                          { 0x8F624C }
  ID_SIDE: TID4 = 'SIDE';                          { 0x8F6250 }
  ID_RFLT: TID4 = 'RFLT';
  ID_RFOP: TID4 = 'RFOP';                          { 0x8F6254 }
  ID_RIMG: TID4 = 'RIMG';                          { 0x8F6258 }
  ID_RSAN: TID4 = 'RSAN';
  ID_RIND: TID4 = 'RIND';
  ID_EDGE: TID4 = 'EDGE';
  ID_SMAN: TID4 = 'SMAN';                          { 0x8F625C }
  ID_ALPH: TID4 = 'ALPH';
  ID_CTEX: TID4 = 'CTEX';
  ID_DTEX: TID4 = 'DTEX';
  ID_STEX: TID4 = 'STEX';
  ID_RTEX: TID4 = 'RTEX';
  ID_TTEX: TID4 = 'TTEX';
  ID_LTEX: TID4 = 'LTEX';
  ID_BTEX: TID4 = 'BTEX';
  ID_TFLG: TID4 = 'TFLG';
  ID_TSIZ: TID4 = 'TSIZ';
  ID_TCTR: TID4 = 'TCTR';
  ID_TFAL: TID4 = 'TFAL';
  ID_TVEL: TID4 = 'TVAL';
  ID_TREF: TID4 = 'TREF';
  ID_TCLR: TID4 = 'TCLR';
  ID_TVAL: TID4 = 'TVAL';
  ID_TAMP: TID4 = 'TAMP';
  ID_TFP0: TID4 = 'TFP0';
  ID_TFP1: TID4 = 'TFP1';
  ID_TFP2: TID4 = 'TFP2';
  ID_TIP0: TID4 = 'TIP0';
  ID_TIP1: TID4 = 'TIP1';
  ID_TIP2: TID4 = 'TIP2';
  ID_TSP0: TID4 = 'TSP0';
  ID_TSP1: TID4 = 'TSP1';
  ID_TSP2: TID4 = 'TSP2';
  ID_TFRQ: TID4 = 'TFRQ';
  ID_TIMG: TID4 = 'TIMG';
  ID_TALP: TID4 = 'TALP';
  ID_TWRP: TID4 = 'TWRP';
  ID_TAAS: TID4 = 'TAAS';
  ID_TOPC: TID4 = 'TOPC';
  ID_SHDR: TID4 = 'SHDR';
  ID_SDAT: TID4 = 'SDAT';
  ID_IMSQ: TID4 = 'IMSQ';
  ID_FLYR: TID4 = 'FLYR';
  ID_IMCC: TID4 = 'IMCC';

  SURF_FLAG_LUMINOUS        =     1;
  SURF_FLAG_OUTLINE         =     2;
  SURF_FLAG_SMOOTHING       =     4;
  SURF_FLAG_COLORHIGHLIGHTS =     8;
  SURF_FLAG_COLORFILTER     =    16;
  SURF_FLAG_OPAQUEEDGE      =    32;
  SURF_FLAG_TRANSPARENTEDGE =    64;
  SURF_FLAG_SHARPTERMINATOR =   128;
  SURF_FLAG_DOUBLESIDED     =   256;
  SURF_FLAG_ADDITIVE        =   512;
  SURF_FLAG_SHADOWALPHA     =  1024;

  CURV_CONTINUITY_FIRST = 1;
  CURV_CONTINUITY_LAST  = 2;

  IMSQ_FLAG_LOOP      = 1;
  IMSQ_FLAG_INTERLACE = 2;

  ID_LWO2: TID4 = 'LWO2';
  ID_VMAP: TID4 = 'VMAP';                          { 0x8F6260 }
  ID_TAGS: TID4 = 'TAGS';                          { 0x8F6264 }
  ID_PTAG: TID4 = 'PTAG';                          { 0x8F6268 }
  ID_VMAD: TID4 = 'VMAD';                          { 0x8F626C }
  ID_ENVL: TID4 = 'ENVL';
  ID_CLIP: TID4 = 'CLIP';                          { 0x8F6270 }
  ID_BBOX: TID4 = 'BBOX';
  ID_DESC: TID4 = 'DESC';
  ID_TEXT: TID4 = 'TEXT';
  ID_ICON: TID4 = 'ICON';

  ENVL_PRE: TID4  = 'PRE'#0;
  ENVL_POST: TID4 = 'POST';
  ENVL_KEY: TID4  = 'KEY'#0;
  ENVL_SPAN: TID4 = 'SPAN';
  ENVL_CHAN: TID4 = 'CHAN';
  ENVL_NAME: TID4 = 'NAME';

  ID_STIL: TID4 = 'STIL';                          { 0x8F6274 }
  ID_ISEQ: TID4 = 'ISEQ';
  ID_ANIM: TID4 = 'ANIM';
  ID_STCC: TID4 = 'STCC';
  ID_CONT: TID4 = 'CONT';
  ID_BRIT: TID4 = 'BRIT';
  ID_SATR: TID4 = 'SATR';
  ID_HUE: TID4  = 'HUE'#0;
  ID_GAMMA: TID4 = 'GAMM';
  ID_NEGA: TID4 = 'NEGA';
  ID_IFLT: TID4 = 'IFLT';
  ID_PFLT: TID4 = 'PFLT';

  POLS_TYPE_FACE: TID4 = 'FACE';                   { 0x8F6278 }
  POLS_TYPE_CURV: TID4 = 'CURV';                   { 0x8F627C }
  POLS_TYPE_PTCH: TID4 = 'PTCH';                   { 0x8F6280 }
  POLS_TYPE_MBAL: TID4 = 'MBAL';                   { 0x8F6284 }
  POLS_TYPE_BONE: TID4 = 'BONE';                   { 0x8F6288 }

  VMAP_TYPE_PICK: TID4 = 'PICK';
  VMAP_TYPE_WGHT: TID4 = 'WGHT';                   { 0x8F628C }
  VMAP_TYPE_MNVW: TID4 = 'MNVW';
  VMAP_TYPE_TXUV: TID4 = 'TXUV';                   { 0x8F6290 }
  VMAP_TYPE_RGB: TID4  = 'RGB'#0;
  VMAP_TYPE_RGBA: TID4 = 'RGBA';
  VMAP_TYPE_MORF: TID4 = 'MORF';                   { 0x8F6294 }
  VMAP_TYPE_SPOT: TID4 = 'SPOT';                   { 0x8F6298 }

  PTAG_TYPE_SURF: TID4 = 'SURF';                   { 0x8F629C }
  PTAG_TYPE_PART: TID4 = 'PART';                   { 0x8F62A0 }
  PTAG_TYPE_SMGP: TID4 = 'SMGP';                   { 0x8F62A4 }

  PRE_POST_RESET         = 0;
  PRE_POST_CONSTANT      = 1;
  PRE_POST_REPEAT        = 2;
  PRE_POST_OSCILLATE     = 3;
  PRE_POST_OFFSET        = 4;
  PRE_POST_LINEAR        = 5;

  POLS_VCOUNT_MASK       = $3FF;
  POLS_FLAGS_MASK        = $FC00;

  SIDE_FRONT = 1;
  SIDE_BACK  = 2;
  SIDE_FRONT_AND_BACK = SIDE_FRONT and SIDE_BACK;

  RFOP_BACKDROP                = 0;
  RFOP_RAYTRACEANDBACKDROP     = 1;
  RFOP_SPHERICALMAP            = 2;
  RFOP_RAYTRACEANDSPHERICALMAP = 3;

type
  TI1 = ShortInt;
  PI1 = ^TI1;
  TI2 = SmallInt;
  PI2 = ^TI2;
  TI4 = LongInt;
  PI4 = ^TI4;
  TU1 = Byte;
  PU1 = ^TU1;
  TU1DynArray = array of TU1;
  TU2 = Word;
  PU2 = ^TU2;
  TU2Array = array [0..65534] of TU2;
  PU2Array = ^TU2Array;
  TU2DynArray = array of TU2;
  TU4 = LongWord;
  PU4 = ^TU4;
  TU4Array = array [0..65534] of TU4;
  PU4Array = ^TU4Array;
  TU4DynArray = array of TU4;
  TF4 = Single;
  PF4 = ^TF4;
  TF4Array = array [0..65534] of TF4;
  PF4Array = ^TF4Array;
  TF4DynArray = array of TF4;
  TANG4 = TF4;
  PANG4 = ^TANG4;
  TS0 = PAnsiChar;

  TVec12 = array[0..2] of TF4;
  PVec12 = ^TVec12;
  TVec12Array = array [0..65534] of TVec12;
  PVec12Array = ^TVec12Array;
  TVec12DynArray = array of TVec12;
  TColr12 = TVec12;
  PColr12 = ^TColr12;
  TColr12DynArray = array of TColr12;
  TColr4 = array[0..3] of TU1;
  PColr4 = ^TColr4;

  { polygon info: 20 bytes as in the original (norm 0, vnorms 0C, surfid 10) }
  TLWPolsInfo = record
    norm: TVec12;
    vnorms: TVec12DynArray;
    surfid: TU2;
  end;
  TLWPolsInfoDynArray = array of TLWPolsInfo;

  { point info: npols 0, pols 4 }
  TLWPntsInfo = record
    npols: TU2;
    pols: TU2DynArray;
  end;
  TLWPntsInfoDynArray = array of TLWPntsInfo;

  TLWPolsDynArray = TU2DynArray;
  TLWPolyTagMapDynArray = TU2DynArray;
  TLWPolyTagMap = record
    poly: TU2;
    tag: TU2;
  end;
  PLWPolyTagMap = ^TLWPolyTagMap;

  { vertex map value: vert 0, values 4 }
  TLWVertexMap = record
    vert: TU2;
    values: TF4DynArray;
  end;
  TLWVertexMapDynArray = array of TLWVertexMap;

  TLWChunkList = class;
  TLWParentChunk = class;

  { VMT 0x5545D4 (via 0x554588); virtual slots after TPersistent: Clear 0C, LoadData 10, Loaded 14, GetID 18,
    LoadFromStream 1C }
  TLWChunk = class(TPersistent)
  public
    FData: Pointer;                              { 04 }
    FID: TID4;                                   { 08 }
    FSize: TU4;                                  { 0C }
    FParentChunk: TLWParentChunk;                { 10 }
    FOwner: TLWChunkList;                        { 14 }
    function GetRootChunks: TLWChunkList;                                       { 0x556C58 }
  public
    procedure Clear; virtual;                                                   { 0x5555C0 }
    procedure LoadData(AStream: TStream; DataStart, DataSize: LongWord); virtual; { 0x5555F0 }
    procedure Loaded; virtual;                                                  { 0x556CD4 }
  public
    destructor Destroy; override;                                               { 0x555594 }
    class function GetID: TID4; virtual;                                        { 0x5555DC }
    procedure LoadFromStream(AStream: TStream); virtual;                        { 0x555620 }
    property Data: Pointer read FData;
    property ID: TID4 read FID;
    property Size: TU4 read FSize;
    property ParentChunk: TLWParentChunk read FParentChunk;
    property RootChunks: TLWChunkList read GetRootChunks;
    property Owner: TLWChunkList read FOwner;
  end;

  TLWChunkClass = class of TLWChunk;

  TLWSubChunk = class(TLWChunk)
  public
    procedure LoadFromStream(AStream: TStream); override;                       { 0x5563B0 }
  end;

  TLWChunkFind = procedure(AChunk: TLWChunk; Criteria: Pointer; var Found: Boolean);

  TLWChunkList = class(TList)
  public
    FOwnsItems: Boolean;                         { 10 }
    FOwner: TObject;                             { 14 }
    function GetItem(Index: Integer): TLWChunk;                                 { 0x555718 }
  public
    procedure Loaded; virtual;                                                  { 0x556CD8 }
  public
    constructor Create(AOwnsItems: Boolean; AOwner: TObject);                   { 0x555674 }
    destructor Destroy; override;                                               { 0x5556A4 }
    function Add(AChunk: TLWChunk): Integer;                                    { 0x5569A8 }
    procedure Clear; override;                                                  { 0x5556D0 }
    procedure Delete(Index: Integer);                                           { 0x5556F0 }
    function FindChunk(ChunkFind: TLWChunkFind; Criteria: Pointer; StartIndex: Integer = 0): Integer; { 0x556C80 }
    property Items[Index: Integer]: TLWChunk read GetItem; default;
    property OwnsItems: Boolean read FOwnsItems;
    property Owner: TObject read FOwner;
  end;

  TLWParentChunk = class(TLWChunk)
  public
    FItems: TLWChunkList;                        { 18 }
    function GetItems: TLWChunkList;                                            { 0x556944 }
    function GetFloatParam(Param: TID4): Single;                                { 0x556908 }
    function GetWordParam(Param: TID4): Word;                                   { 0x556D70 }
    function GetVec3Param(Param: TID4): TVec12;                                 { 0x556D00 }
    function GetVXParam(Param: TID4): Word;                                     { 0x556D4C }
  public
    function GetParamAddr(Param: TID4): Pointer; virtual;                       { slot 20, 0x556964 }
    procedure Clear; override;                                                  { 0x5568F4 }
    procedure Loaded; override;                                                 { 0x556DB0 }
  public
    property Items: TLWChunkList read GetItems;
    property ParamAddr[Param: TID4]: Pointer read GetParamAddr;
    property FloatParam[Param: TID4]: Single read GetFloatParam;
    property WordParam[Param: TID4]: Word read GetWordParam;
    property Vec3Param[Param: TID4]: TVec12 read GetVec3Param;
    property VXParam[Param: TID4]: Word read GetVXParam;
  end;

  TLWVMap = class;

  TLWPnts = class(TLWParentChunk)
  public
    FPnts: TVec12DynArray;                       { 1C }
    FPntsInfo: TLWPntsInfoDynArray;              { 20 }
    function GetPntsCount: LongWord;                                            { 0x555D20 }
    function AddPoly(PntIdx, PolyIdx: Integer): Integer;                        { 0x555C40 }
  public
    procedure Clear; override;                                                  { 0x555CB4 }
    procedure LoadData(AStream: TStream; DataStart, DataSize: LongWord); override; { 0x555D3C }
  public
    class function GetID: TID4; override;                                       { 0x555D2C }
    property PntsCount: LongWord read GetPntsCount;
    property Pnts: TVec12DynArray read FPnts;
    property PntsInfo: TLWPntsInfoDynArray read FPntsInfo;
  end;

  TLWPols = class(TLWParentChunk)
  public
    FPolsType: TID4;                             { 1C }
    FPols: TLWPolsDynArray;                      { 20 }
    FPolsInfo: TLWPolsInfoDynArray;              { 24 }
    FPolsCount: Integer;                         { 28 }
    function GetPolsByIndex(Index: TU2): Integer;                               { 0x555FB8 }
    function GetIndiceCount: TU4;                                               { 0x556020 }
    function GetIndice(Index: Integer): TU2;                                    { 0x55602C }
    function GetPolsCount: Integer;                                             { 0x556034 }
    procedure CalcPolsNormals;                                                  { 0x555DA4 }
    procedure CalcPntsNormals;                                                  { 0x5569DC }
  public
    procedure Clear; override;                                                  { 0x555F50 }
    procedure LoadData(AStream: TStream; DataStart, DataSize: LongWord); override; { 0x556038 }
    procedure Loaded; override;                                                 { 0x556DC4 }
  public
    class function GetID: TID4; override;                                       { 0x556010 }
    property PolsByIndex[Index: TU2]: Integer read GetPolsByIndex;
    property IndiceCount: TU4 read GetIndiceCount;
    property Indices[Index: Integer]: TU2 read GetIndice;
    property PolsType: TID4 read FPolsType;
    property PolsCount: Integer read GetPolsCount;
    property PolsInfo: TLWPolsInfoDynArray read FPolsInfo;
  end;

  TLWVMap = class(TLWChunk)
  public
    FDimensions: TU2;                            { 18 }
    FName: String;                               { 1C }
    FValues: TLWVertexMapDynArray;               { 20 }
    FVMapType: TID4;                             { 24 }
    function GetValue(Index: TU2): TLWVertexMap;                                { 0x55619C }
    function GetValueCount: Integer;                                            { 0x5561C0 }
  public
    procedure Clear; override;                                                  { 0x556138 }
    procedure LoadData(AStream: TStream; DataStart, DataSize: LongWord); override; { 0x5561CC }
  public
    class function GetID: TID4; override;                                       { 0x55618C }
    property Dimensions: TU2 read FDimensions;
    property Name: String read FName;
    property Value[Index: TU2]: TLWVertexMap read GetValue;
    property ValueCount: Integer read GetValueCount;
    property VMapType: TID4 read FVMapType;
  end;

  TLWTags = class(TLWChunk)
  public
    FTags: TStrings;                             { 18 }
    function GetTags: TStrings;                                                 { 0x5562F4 }
  public
    procedure Clear; override;                                                  { 0x5562D8 }
    procedure LoadData(AStream: TStream; DataStart, DataSize: LongWord); override; { 0x556314 }
  public
    destructor Destroy; override;                                               { 0x5562B0 }
    class function GetID: TID4; override;                                       { 0x5562E4 }
    function TagToName(Tag: TU2): String;                                       { 0x556390 }
    property Tags: TStrings read GetTags;
  end;

  TLWSurf = class(TLWParentChunk)
  public
    FName: String;                               { 1C }
    FSource: String;                             { 20 }
    function GetSurfId: Integer;                                                { 0x556558 }
  public
    function GetParamAddr(Param: TID4): Pointer; override;                      { 0x5564FC }
    procedure LoadData(AStream: TStream; DataStart, DataSize: LongWord); override; { 0x5565A8 }
  public
    destructor Destroy; override;                                               { 0x5564C4 }
    class function GetID: TID4; override;                                       { 0x5564EC }
    property SurfId: Integer read GetSurfId;
    property Name: String read FName;
    property Source: String read FSource;
  end;

  TLWLayr = class(TLWParentChunk)
  public
    FFlags: TU2;                                 { 1C }
    FName: String;                               { 20 }
    FNumber: TU2;                                { 24 }
    FParent: TU2;                                { 26 }
    FPivot: TVec12;                              { 28 }
  public
    procedure LoadData(AStream: TStream; DataStart, DataSize: LongWord); override; { 0x556448 }
  public
    destructor Destroy; override;                                               { 0x556410 }
    class function GetID: TID4; override;                                       { 0x556438 }
    property Flags: TU2 read FFlags;
    property Name: String read FName;
    property Number: TU2 read FNumber;
    property Parent: TU2 read FParent;
    property Pivot: TVec12 read FPivot;
  end;

  TLWPTag = class(TLWChunk)
  public
    FMapType: TID4;                              { 18 }
    FTagMaps: TLWPolyTagMapDynArray;             { 1C }
    FTags: TU2DynArray;                          { 20 }
    function AddTag(Value: TU2): Integer;                                       { 0x556650 }
    function GetTag(Index: Integer): TU2;                                       { 0x5567A0 }
    function GetTagCount: Integer;                                              { 0x5567B8 }
    function GetTagMapCount: Integer;                                           { 0x5567CC }
    function GetTagMaps(Index: Integer): TLWPolyTagMap;                         { 0x5567E0 }
    procedure ValidateTagInfo;                                                  { 0x5568B4 }
  public
    procedure Clear; override;                                                  { 0x5566B8 }
    procedure LoadData(AStream: TStream; DataStart, DataSize: LongWord); override; { 0x5567F4 }
  public
    function GetPolsByTag(Tag: TU2; var PolyIndices: TU2DynArray): Integer;     { 0x556734 }
    class function GetID: TID4; override;                                       { 0x556790 }
    property MapType: TID4 read FMapType;
    property TagCount: Integer read GetTagCount;
    property TagMapCount: Integer read GetTagMapCount;
    property TagMaps[Index: Integer]: TLWPolyTagMap read GetTagMaps; default;
    property Tags[Index: Integer]: TU2 read GetTag;
  end;

  { VMT 0x554D00 (via 0x554CB4) }
  TLWObjectFile = class(TObject)
  public
    FChunks: TLWChunkList;                       { 04 }
    FFileName: String;                           { 08 }
    function GetChunks: TLWChunkList;                                           { 0x555794 }
    function GetSurfaceByName(Index: String): TLWSurf;                          { 0x5557B4 }
    function GetSurfaceByTag(Index: TU2): TLWSurf;                              { 0x555834 }
  public
    constructor Create;                                                         { 0x55572C }
    destructor Destroy; override;                                               { 0x555764 }
    function TagToName(Tag: TU2): String;                                       { 0x556DD8 }
    procedure LoadFromStream(AStream: TStream);                                 { 0x55588C }
    property Chunks: TLWChunkList read GetChunks;
    property FileName: String read FFileName;
    property SurfaceByName[Index: String]: TLWSurf read GetSurfaceByName;
    property SurfaceByTag[Index: TU2]: TLWSurf read GetSurfaceByTag;
  end;

  TLWClip = class(TLWParentChunk)
  public
    FClipIndex: TU4;                             { 1C }
  public
    procedure LoadData(AStream: TStream; DataStart, DataSize: LongWord); override; { 0x556E30 }
  public
    class function GetID: TID4; override;                                       { 0x556E20 }
    property ClipIndex: TU4 read FClipIndex;
  end;

  TLWContentDir = class
  public
    FSubDirs: TStrings;                          { 04 }
    FRoot: String;                               { 08 }
    function GetSubDirs: TStrings;                                              { 0x557030 }
  public
    destructor Destroy; override;                                               { 0x556EC8 }
    function FindContent(AFilename: String): String;                            { 0x556EF8 }
    property Root: String read FRoot;
    property SubDirs: TStrings read GetSubDirs;
  end;

procedure RegisterChunkClass(ChunkClass: TLWChunkClass);                        { 0x5551D8 }
procedure ReadMotorolaNumber(Stream: TStream; Data: Pointer; ElementSize: Integer; Count: Integer = 1); { 0x55535C }
function ReadS0(Stream: TStream; out Str: String): Integer;                    { 0x555398 }
procedure ReverseByteOrder(ValueIn: Pointer; Size: Integer; Count: Integer = 1); { 0x555258 }
function ToDosPath(const Path: String): String;                                { 0x554E28 }
procedure FindChunkById(AChunk: TLWChunk; Data: Pointer; var Found: Boolean);  { 0x554E88 }
procedure FindSurfaceByName(AChunk: TLWChunk; AName: Pointer; var Found: Boolean); { 0x554EDC }
procedure FindSurfaceByTag(AChunk: TLWChunk; ATag: Pointer; var Found: Boolean); { 0x554F48 }
procedure FindClipByClipIndex(AChunk: TLWChunk; AIndex: Pointer; var Found: Boolean); { 0x554EB0 }
function GetContentDir: TLWContentDir;                                         { 0x554E68 }
function ArcTan2(const y, x: Single): Single;                                  { 0x554F78 }
function ArcCos(X: Single): Single;                                            { 0x554F88 }
function VecAdd(v1, v2: TVec12): TVec12;                                       { 0x554FB8 }
function VecSub(v1, v2: TVec12): TVec12;                                       { 0x554FF8 }
function VecCross(v1, v2: TVec12): TVec12;                                     { 0x555038 }
function VecDot(v1, v2: TVec12): TF4;                                          { 0x555094 }
function VecNorm(v: TVec12): TVec12;                                           { 0x5550D4 }
function CalcPlaneNormal(v1, v2, v3: TVec12): TVec12;                          { 0x555144 }
function GetChunkClasses: TList;                                               { 0x5551B8 }
function GetChunkClass(ChunkID: TID4; ADefault: TLWChunkClass): TLWChunkClass; { 0x5551EC }
function ValueOfVX(VX: Pointer): TU4;                                          { 0x555484 }
function ReadVXAsU2(Stream: TStream; Data: Pointer; Count: Integer = 1): Integer; { 0x5554D8 }

{ the original compared TID4 values with a 4-byte string compare (System.@AStrCmp, count 4) }
function SameID4(const A, B: TID4): Boolean; inline;

{ names of the IDR map (cross-unit callers) }
function Sub_00554E28(const Path: String): String; inline;
function Sub_00554E68: TLWContentDir; inline;
procedure Sub_00554E88(AChunk: TLWChunk; Data: Pointer; var Found: Boolean);
procedure Sub_00554EB0(AChunk: TLWChunk; AIndex: Pointer; var Found: Boolean);
procedure Sub_00554F48(AChunk: TLWChunk; ATag: Pointer; var Found: Boolean);

implementation

uses
  Math, OSWApplicationFileIO;

var
  ChunkClasses: TList;                           { 0x9030A4 }
  ContentDir: TLWContentDir;                     { 0x9030A8 }

function SameID4(const A, B: TID4): Boolean;
begin
  Result := PLongWord(@A)^ = PLongWord(@B)^;
end;

{ Delphi 7 System.@LStrFromArray: the characters of the array up to the first #0 }
function ArrToStr(const A; MaxLen: Integer): String;
var
  L: Integer;
begin
  L := 0;
  while (L < MaxLen) and (PAnsiChar(@A)[L] <> #0) do
    Inc(L);
  SetString(Result, PAnsiChar(@A), L);
end;

function Sub_00554E28(const Path: String): String; begin Result := ToDosPath(Path); end;
function Sub_00554E68: TLWContentDir; begin Result := GetContentDir; end;
procedure Sub_00554E88(AChunk: TLWChunk; Data: Pointer; var Found: Boolean); begin FindChunkById(AChunk, Data, Found); end;
procedure Sub_00554EB0(AChunk: TLWChunk; AIndex: Pointer; var Found: Boolean); begin FindClipByClipIndex(AChunk, AIndex, Found); end;
procedure Sub_00554F48(AChunk: TLWChunk; ATag: Pointer; var Found: Boolean); begin FindSurfaceByTag(AChunk, ATag, Found); end;

{ 0x554E28 }
function ToDosPath(const Path: String): String;
var
  i: Integer;
begin
  Result := Path;
  for i := 1 to Length(Result) do
    if Result[i] = '/' then
      Result[i] := '\';
end;

{ 0x554E68 }
function GetContentDir: TLWContentDir;
begin
  if ContentDir = nil then
    ContentDir := TLWContentDir.Create;
  Result := ContentDir;
end;

{ 0x554E88 }
procedure FindChunkById(AChunk: TLWChunk; Data: Pointer; var Found: Boolean);
begin
  if SameID4(AChunk.FID, PID4(Data)^) then
    Found := True
  else
    Found := False;
end;

{ 0x554EB0 }
procedure FindClipByClipIndex(AChunk: TLWChunk; AIndex: Pointer; var Found: Boolean);
begin
  if (AChunk is TLWClip) and (TLWClip(AChunk).ClipIndex = PU2(AIndex)^) then
    Found := True;
end;

{ 0x554EDC }
procedure FindSurfaceByName(AChunk: TLWChunk; AName: Pointer; var Found: Boolean);
begin
  if (AChunk is TLWSurf) and (TLWSurf(AChunk).Name = String(PAnsiChar(AName))) then
    Found := True;
end;

{ 0x554F48 }
procedure FindSurfaceByTag(AChunk: TLWChunk; ATag: Pointer; var Found: Boolean);
begin
  if (AChunk is TLWSurf) and (TLWSurf(AChunk).SurfId = PU2(ATag)^) then
    Found := True;
end;

{ 0x554F78: fld y; fld x; fpatan }
function ArcTan2(const y, x: Single): Single;
begin
  Result := Math.ArcTan2(y, x);
end;

{ 0x554F88 }
function ArcCos(X: Single): Single;
begin
  Result := ArcTan2(Sqrt(1 - Sqr(X)), X);
end;

{ 0x554FB8 }
function VecAdd(v1, v2: TVec12): TVec12;
begin
  Result[0] := v1[0] + v2[0];
  Result[1] := v1[1] + v2[1];
  Result[2] := v1[2] + v2[2];
end;

{ 0x554FF8 }
function VecSub(v1, v2: TVec12): TVec12;
begin
  Result[0] := v1[0] - v2[0];
  Result[1] := v1[1] - v2[1];
  Result[2] := v1[2] - v2[2];
end;

{ 0x555038 }
function VecCross(v1, v2: TVec12): TVec12;
begin
  Result[0] := v1[1] * v2[2] - v1[2] * v2[1];
  Result[1] := v1[2] * v2[0] - v1[0] * v2[2];
  Result[2] := v1[0] * v2[1] - v1[1] * v2[0];
end;

{ 0x555094 }
function VecDot(v1, v2: TVec12): TF4;
begin
  Result := v1[0] * v2[0] + v1[1] * v2[1] + v1[2] * v2[2];
end;

{ 0x5550D4 }
function VecNorm(v: TVec12): TVec12;
var
  mag: TF4;
begin
  mag := Sqrt(VecDot(v, v));
  if mag > 0 then mag := 1 / mag;
  Result[0] := v[0] * mag;
  Result[1] := v[1] * mag;
  Result[2] := v[2] * mag;
end;

{ 0x555144 }
function CalcPlaneNormal(v1, v2, v3: TVec12): TVec12;
var
  e1, e2: TVec12;
begin
  e1 := VecSub(v2, v1);
  e2 := VecSub(v3, v1);
  Result := VecCross(e1, e2);
  Result := VecNorm(Result);
end;

{ 0x5551B8 }
function GetChunkClasses: TList;
begin
  if ChunkClasses = nil then
    ChunkClasses := TList.Create;
  Result := ChunkClasses;
end;

{ 0x5551D8 }
procedure RegisterChunkClass(ChunkClass: TLWChunkClass);
begin
  GetChunkClasses.Add(ChunkClass);
end;

{ 0x5551EC: reads the class list variable directly (not through GetChunkClasses) }
function GetChunkClass(ChunkID: TID4; ADefault: TLWChunkClass): TLWChunkClass;
var
  i: Integer;
  Id: TID4;
begin
  if ADefault = nil then
    Result := TLWChunk
  else
    Result := ADefault;
  for i := 0 to ChunkClasses.Count - 1 do
  begin
    Id := TLWChunkClass(ChunkClasses.Items[i]).GetID;
    if SameID4(Id, ChunkID) then
    begin
      Result := TLWChunkClass(ChunkClasses.Items[i]);
      Exit;
    end;
  end;
end;

{ 0x555258 }
procedure ReverseByteOrder(ValueIn: Pointer; Size: Integer; Count: Integer = 1);
var
  W: Word;
  L: LongWord;
  i: Integer;
begin
  i := 0;
  case Size of
    2:
      while i < Count do
      begin
        W := PU2Array(ValueIn)^[i];
        W := Word((W shr 8) or (W shl 8));
        PU2Array(ValueIn)^[i] := W;
        Inc(i);
      end;
    4:
      while i < Count do
      begin
        L := PU4Array(ValueIn)^[i];
        L := (L shr 24) or ((L shr 8) and $FF00) or ((L shl 8) and $FF0000) or LongWord(L shl 24);
        PU4Array(ValueIn)^[i] := L;
        Inc(i);
      end;
  else
    raise Exception.Create('Lightwave.ReverseByteOrder: Invalid Size = ' + IntToStr(Size));
  end;
end;

{ 0x55535C }
procedure ReadMotorolaNumber(Stream: TStream; Data: Pointer; ElementSize: Integer; Count: Integer = 1);
begin
  Stream.Read(Data^, Count * ElementSize);
  if (ElementSize = 2) or (ElementSize = 4) then
    ReverseByteOrder(Data, ElementSize, Count);
end;

{ 0x555398: a zero-terminated string padded to an even length }
function ReadS0(Stream: TStream; out Str: String): Integer;
var
  Buf: array[0..1] of AnsiChar;
  StrBuf: String;
begin
  StrBuf := '';
  Stream.Read(Buf, 2);
  while Buf[1] <> #0 do
  begin
    StrBuf := StrBuf + ArrToStr(Buf, 2);
    Stream.Read(Buf, 2);
  end;
  if Buf[0] <> #0 then StrBuf := StrBuf + Buf[0];
  Str := Copy(StrBuf, 1, Length(StrBuf));
  Result := Length(Str) + 1;
  Result := Result + (Result mod 2);
end;

{ 0x555484 }
function ValueOfVX(VX: Pointer): TU4;
var
  TmpU2: TU2;
  TmpU4: TU4;
begin
  if PU1(VX)^ = $FF then
  begin
    TmpU4 := TU4(PU1(VX)^) and $FFFFFFF0;
    ReverseByteOrder(@TmpU4, 4);
  end
  else
  begin
    TmpU2 := TU2(PU2(VX)^);
    ReverseByteOrder(@TmpU2, 2);
    TmpU4 := TmpU2;
  end;
  Result := TmpU4;
end;

{ 0x5554D8: a VX index; 4-byte indices are skipped and stored as 0 }
function ReadVXAsU2(Stream: TStream; Data: Pointer; Count: Integer = 1): Integer;
var
  i, ReadCount: Integer;
  BufByte: Byte;
  TempU2: TU2;
begin
  ReadCount := 0;
  for i := 0 to Count - 1 do
  begin
    Stream.Read(BufByte, 1);
    Stream.Position := Stream.Position - 1;
    if BufByte = 255 then
    begin
      Stream.Position := Stream.Position + 4;
      PU2Array(Data)^[i] := 0;
      Inc(ReadCount, 4);
    end
    else
    begin
      Stream.Read(TempU2, SizeOf(TU2));
      ReverseByteOrder(@TempU2, SizeOf(TU2));
      PU2Array(Data)^[i] := TempU2;
      Inc(ReadCount, 2);
    end;
  end;
  Result := ReadCount;
end;

{ TLWChunk }

{ 0x555594 }
destructor TLWChunk.Destroy;
begin
  Clear;
  inherited;
end;

{ 0x5555C0 }
procedure TLWChunk.Clear;
begin
  FreeMem(FData, FSize);
  FSize := 0;
  FData := nil;
end;

{ 0x5555DC }
class function TLWChunk.GetID: TID4;
begin
  Result := #0#0#0#0;
end;

{ 0x5555F0 }
procedure TLWChunk.LoadData(AStream: TStream; DataStart, DataSize: LongWord);
begin
  GetMem(FData, DataSize);
  AStream.Read(PByteArray(FData)^[0], DataSize);
end;

{ 0x555620: 4-byte big-endian size, then the data, then seek to the even end }
procedure TLWChunk.LoadFromStream(AStream: TStream);
var
  DataStart: Integer;
  DataSize: TU4;
begin
  ReadMotorolaNumber(AStream, @DataSize, 4);
  DataStart := AStream.Position;
  FSize := DataSize;
  LoadData(AStream, DataStart, DataSize);
  AStream.Position := LongWord(Cardinal(DataStart) + DataSize + (Cardinal(DataStart) + DataSize) mod 2);
end;

{ 0x556C58 }
function TLWChunk.GetRootChunks: TLWChunkList;
var
  Parent: TLWParentChunk;
begin
  Result := nil;
  if FParentChunk = nil then
  begin
    if FOwner is TLWChunkList then
    begin
      Result := FOwner;
      Exit;
    end;
  end
  else
  begin
    Parent := FParentChunk;
    while not (Parent.ParentChunk = nil) do
      Parent := Parent.ParentChunk;
    Result := Parent.Owner;
  end;
end;

{ 0x556CD4 }
procedure TLWChunk.Loaded;
begin
end;

{ TLWSubChunk }

{ 0x5563B0: 2-byte big-endian size }
procedure TLWSubChunk.LoadFromStream(AStream: TStream);
var
  DataStart: Integer;
  DataSize: TU2;
begin
  ReadMotorolaNumber(AStream, @DataSize, 2);
  DataStart := AStream.Position;
  FSize := DataSize;
  LoadData(AStream, DataStart, DataSize);
  AStream.Position := DataStart + DataSize + (DataStart + DataSize) mod 2;
end;

{ TLWChunkList }

{ 0x555674 }
constructor TLWChunkList.Create(AOwnsItems: Boolean; AOwner: TObject);
begin
  // PORT: the Delphi 7 TList needs no constructor call; the FPC TList creates its internal list in Create
  inherited Create;
  FOwnsItems := AOwnsItems;
  FOwner := AOwner;
end;

{ 0x5556A4 }
destructor TLWChunkList.Destroy;
begin
  Clear;
  inherited;
end;

{ 0x5556D0 }
procedure TLWChunkList.Clear;
begin
  while Count > 0 do
    Delete(Count - 1);
  inherited;
end;

{ 0x5556F0 }
procedure TLWChunkList.Delete(Index: Integer);
begin
  if FOwnsItems then
    Items[Index].Free;
  inherited Delete(Index);
end;

{ 0x555718 }
function TLWChunkList.GetItem(Index: Integer): TLWChunk;
begin
  Result := TLWChunk(inherited Items[Index]);
end;

{ 0x5569A8 }
function TLWChunkList.Add(AChunk: TLWChunk): Integer;
begin
  if (FOwner <> nil) and (FOwner is TLWParentChunk) then
    AChunk.FParentChunk := TLWParentChunk(FOwner);
  AChunk.FOwner := Self;
  Result := inherited Add(AChunk);
end;

{ 0x556C80 }
function TLWChunkList.FindChunk(ChunkFind: TLWChunkFind; Criteria: Pointer; StartIndex: Integer): Integer;
var
  Found: Boolean;
begin
  Found := False;
  Result := -1;
  while (StartIndex < Count) and (not Found) do
  begin
    ChunkFind(Items[StartIndex], Criteria, Found);
    if Found then
    begin
      Result := StartIndex;
      Exit;
    end;
    Inc(StartIndex);
  end;
end;

{ 0x556CD8 }
procedure TLWChunkList.Loaded;
var
  i: Integer;
begin
  for i := 0 to Count - 1 do
    Items[i].Loaded;
end;

{ TLWObjectFile }

{ 0x55572C }
constructor TLWObjectFile.Create;
begin
  inherited;
end;

{ 0x555764 }
destructor TLWObjectFile.Destroy;
begin
  FreeAndNil(FChunks);
  inherited;
end;

{ 0x555794 }
function TLWObjectFile.GetChunks: TLWChunkList;
begin
  if FChunks = nil then
    FChunks := TLWChunkList.Create(True, Self);
  Result := FChunks;
end;

{ 0x5557B4 }
function TLWObjectFile.GetSurfaceByName(Index: String): TLWSurf;
var
  SurfIdx: Integer;
begin
  SurfIdx := Chunks.FindChunk(FindSurfaceByName, PAnsiChar(Index), 0);
  if SurfIdx <> -1 then
    Result := TLWSurf(Chunks[SurfIdx])
  else
    Result := nil;
end;

{ 0x555834 }
function TLWObjectFile.GetSurfaceByTag(Index: TU2): TLWSurf;
var
  TagName: String;
begin
  TagName := TagToName(Index);
  Result := SurfaceByName[TagName];
end;

{ 0x55588C: FORM/LWO2 header, then the chunks: PTAG goes to the last POLS, VMAP/VMAD to the last PNTS, LAYR/
  SURF/TAGS/CLIP to the root list, anything else to the current list (root, or the items of the last LAYR) }
procedure TLWObjectFile.LoadFromStream(AStream: TStream);
var
  CurId: TID4;
  CurSize: LongWord;
  CurPnts, CurPols, CurItems: TLWChunkList;
  Chunk: TLWChunk;
begin
  CurPols := nil;
  CurPnts := nil;
  AStream.Read(CurId, 4);
  ReadMotorolaNumber(AStream, @CurSize, 4);
  if UpperCase(ArrToStr(CurId, 4)) = 'FORM' then
  begin
    AStream.Read(CurId, 4);
    if ArrToStr(CurId, 4) <> 'LWO2' then
      raise Exception.Create('Only Version 6.0+ version objects are supported.');
  end
  else
    raise Exception.Create('Invalid magic number. Not a valid Lightwave Object');

  CurItems := Chunks;
  while AStream.Position < AStream.Size do
  begin
    AStream.Read(CurId, 4);
    if SameID4(CurId, ID_PTAG) then
    begin
      CurPols.Add(GetChunkClass(CurId, TLWChunk).Create);
      Chunk := CurPols[CurPols.Count - 1];
      Chunk.FID := CurId;
      Chunk.LoadFromStream(AStream);
    end
    else if SameID4(CurId, ID_VMAP) or SameID4(CurId, ID_VMAD) then
    begin
      CurPnts.Add(GetChunkClass(CurId, TLWChunk).Create);
      Chunk := CurPnts[CurPnts.Count - 1];
      Chunk.FID := CurId;
      Chunk.LoadFromStream(AStream);
    end
    else
    begin
      if SameID4(CurId, ID_LAYR) or SameID4(CurId, ID_SURF) or SameID4(CurId, ID_TAGS) or
        SameID4(CurId, ID_CLIP) then
        CurItems := Chunks;
      CurItems.Add(GetChunkClass(CurId, TLWChunk).Create);
      Chunk := CurItems[CurItems.Count - 1];
      Chunk.FID := CurId;
      Chunk.LoadFromStream(AStream);
    end;

    if SameID4(CurId, ID_LAYR) then
      CurItems := TLWParentChunk(CurItems[CurItems.Count - 1]).Items
    else if SameID4(CurId, ID_POLS) then
      CurPols := TLWParentChunk(CurItems[CurItems.Count - 1]).Items
    else if SameID4(CurId, ID_PNTS) then
      CurPnts := TLWParentChunk(CurItems[CurItems.Count - 1]).Items;
  end;
  Chunks.Loaded;
end;

{ 0x556DD8 }
function TLWObjectFile.TagToName(Tag: TU2): String;
var
  TagsIdx: Integer;
begin
  Result := '';
  TagsIdx := Chunks.FindChunk(FindChunkById, @ID_TAGS);
  if TagsIdx <> -1 then
    Result := TLWTags(Chunks[TagsIdx]).TagToName(Tag);
end;

{ TLWPnts }

{ 0x555C40 }
function TLWPnts.AddPoly(PntIdx, PolyIdx: Integer): Integer;
var
  i, L: Integer;
begin
  for i := 0 to FPntsInfo[PntIdx].npols - 1 do
  begin
    if FPntsInfo[PntIdx].pols[i] = PolyIdx then
    begin
      Result := i;
      Exit;
    end;
  end;
  L := Length(FPntsInfo[PntIdx].pols);
  SetLength(FPntsInfo[PntIdx].pols, L + 1);
  FPntsInfo[PntIdx].npols := L + 1;
  FPntsInfo[PntIdx].pols[L] := PolyIdx;
  Result := L;
end;

{ 0x555CB4 }
procedure TLWPnts.Clear;
var
  i: Integer;
begin
  for i := 0 to Integer(PntsCount) - 1 do
    SetLength(FPntsInfo[i].pols, 0);
  SetLength(FPntsInfo, 0);
  SetLength(FPnts, 0);
end;

{ 0x555D20 }
function TLWPnts.GetPntsCount: LongWord;
begin
  Result := Length(FPnts);
end;

{ 0x555D2C }
class function TLWPnts.GetID: TID4;
begin
  Result := ID_PNTS;
end;

{ 0x555D3C }
procedure TLWPnts.LoadData(AStream: TStream; DataStart, DataSize: LongWord);
begin
  SetLength(FPnts, DataSize div 12);
  SetLength(FPntsInfo, DataSize div 12);
  ReadMotorolaNumber(AStream, @FPnts[0], 4, DataSize div 4);
end;

{ TLWPols }

{ 0x555DA4 }
procedure TLWPols.CalcPolsNormals;
var
  i, j, PolyIdx: Integer;
  Pnts: TLWPnts;
  Layr: TLWLayr;
begin
  if IndiceCount = 0 then Exit;
  Layr := ParentChunk as TLWLayr;
  Pnts := TLWPnts(Layr.Items[Layr.Items.FindChunk(FindChunkById, @ID_PNTS, 0)]);
  for PolyIdx := 0 to FPolsCount - 1 do
  begin
    i := PolsByIndex[TU2(PolyIdx)];
    for j := 1 to Indices[i] do
      Pnts.AddPoly(Indices[i + j], PolyIdx);
    SetLength(FPolsInfo[PolyIdx].vnorms, Indices[i]);
    { the original tests Indices[PolyIdx] here (not Indices[i]) }
    if Indices[PolyIdx] > 2 then
      FPolsInfo[PolyIdx].norm := CalcPlaneNormal(Pnts.FPnts[Indices[i + 1]], Pnts.FPnts[Indices[i + 2]],
        Pnts.FPnts[Indices[i + 3]])
    else
      FPolsInfo[PolyIdx].norm := VecNorm(Pnts.FPnts[Indices[i + 1]]);
  end;
end;

{ 0x555F50 }
procedure TLWPols.Clear;
var
  i: Integer;
begin
  for i := 0 to FPolsCount - 1 do
    SetLength(FPolsInfo[i].vnorms, 0);
  SetLength(FPolsInfo, 0);
  SetLength(FPols, 0);
end;

{ 0x555FB8: index into the indices of polygon Index (walks the count prefixes) }
function TLWPols.GetPolsByIndex(Index: TU2): Integer;
var
  i, cnt: Cardinal;
begin
  Result := -1;
  i := 0;
  cnt := 0;
  if Index = 0 then
  begin
    Result := 0;
    Exit;
  end;
  while (i < LongWord(IndiceCount - 1)) and (cnt <> Index) do
  begin
    Inc(i, Indices[i] + 1);
    Inc(cnt);
  end;
  if cnt = Index then
    Result := i;
end;

{ 0x556010 }
class function TLWPols.GetID: TID4;
begin
  Result := ID_POLS;
end;

{ 0x556020 }
function TLWPols.GetIndiceCount: TU4;
begin
  Result := Length(FPols);
end;

{ 0x55602C }
function TLWPols.GetIndice(Index: Integer): TU2;
begin
  Result := FPols[Index];
end;

{ 0x556034 }
function TLWPols.GetPolsCount: Integer;
begin
  Result := FPolsCount;
end;

{ 0x556038 }
procedure TLWPols.LoadData(AStream: TStream; DataStart, DataSize: LongWord);
var
  EndPos: Integer;
  Idx: TU4;
  TmpU2: TU2;
begin
  Idx := 0;
  EndPos := DataStart + DataSize;
  AStream.Read(FPolsType, 4);
  SetLength(FPols, LongWord(DataSize - 4) div 2);
  while AStream.Position < EndPos do
  begin
    ReadMotorolaNumber(AStream, @FPols[Idx], 2);
    TmpU2 := FPols[Idx] and POLS_VCOUNT_MASK;
    ReadVXAsU2(AStream, @FPols[Idx + 1], TmpU2);
    Inc(Idx, FPols[Idx] + 1);
    Inc(FPolsCount);
  end;
  if (Idx + 1) < Cardinal(Length(FPols)) then
    SetLength(FPols, Idx + 1);
  SetLength(FPolsInfo, FPolsCount);
  CalcPolsNormals;
end;

{ 0x5569DC: per-corner normals, smoothed with the neighbours within the surface's SMAN angle }
procedure TLWPols.CalcPntsNormals;
var
  i, j, k, PntIdx, PolyIdx, SurfIdx: Integer;
  Pnts: TLWPnts;
  Layr: TLWLayr;
  TmpAddr: Pointer;
  sman: TF4;
begin
  if IndiceCount = 0 then Exit;
  Layr := ParentChunk as TLWLayr;
  Pnts := TLWPnts(Layr.Items[Layr.Items.FindChunk(FindChunkById, @ID_PNTS, 0)]);
  for PolyIdx := 0 to PolsCount - 1 do
  begin
    i := PolsByIndex[TU2(PolyIdx)];
    SurfIdx := RootChunks.FindChunk(FindSurfaceByTag, @FPolsInfo[PolyIdx].surfid);
    TmpAddr := TLWSurf(RootChunks[SurfIdx]).ParamAddr[ID_SMAN];
    if TmpAddr <> nil then
    begin
      sman := PF4(TmpAddr)^;
      ReverseByteOrder(@sman, 4);
    end
    else
      sman := 0;
    for j := 1 to Indices[i] do
    begin
      FPolsInfo[PolyIdx].vnorms[j - 1] := FPolsInfo[PolyIdx].norm;
      if sman <= 0 then Continue;
      PntIdx := Indices[i + j];
      for k := 0 to Pnts.PntsInfo[PntIdx].npols - 1 do
      begin
        if Pnts.PntsInfo[PntIdx].pols[k] = PolyIdx then Continue;
        if ArcCos(VecDot(FPolsInfo[PolyIdx].norm, FPolsInfo[Pnts.PntsInfo[PntIdx].pols[k]].norm)) > sman then
          Continue;
        FPolsInfo[PolyIdx].vnorms[j - 1] := VecAdd(FPolsInfo[PolyIdx].vnorms[j - 1],
          FPolsInfo[Pnts.PntsInfo[PntIdx].pols[k]].norm);
      end;
      FPolsInfo[PolyIdx].vnorms[j - 1] := VecNorm(FPolsInfo[PolyIdx].vnorms[j - 1]);
    end;
  end;
end;

{ 0x556DC4 }
procedure TLWPols.Loaded;
begin
  inherited;
  CalcPntsNormals;
end;

{ TLWVMap }

{ 0x556138 }
procedure TLWVMap.Clear;
var
  i: Integer;
begin
  for i := 0 to Length(FValues) - 1 do
    SetLength(FValues[i].values, 0);
  SetLength(FValues, 0);
end;

{ 0x55618C }
class function TLWVMap.GetID: TID4;
begin
  Result := ID_VMAP;
end;

{ 0x55619C }
function TLWVMap.GetValue(Index: TU2): TLWVertexMap;
begin
  Result := FValues[Index];
end;

{ 0x5561C0 }
function TLWVMap.GetValueCount: Integer;
begin
  Result := Length(FValues);
end;

{ 0x5561CC: type, dimension, name, then (VX vertex, Dimensions floats) pairs; each value array is allocated
  with Dimensions * 4 elements as in the original }
procedure TLWVMap.LoadData(AStream: TStream; DataStart, DataSize: LongWord);
var
  Idx: TU4;
begin
  Idx := 0;
  AStream.Read(FVMapType, 4);
  ReadMotorolaNumber(AStream, @FDimensions, 2);
  ReadS0(AStream, FName);
  if FDimensions > 0 then
  begin
    while Cardinal(AStream.Position) < LongWord(DataStart + DataSize) do
    begin
      SetLength(FValues, Length(FValues) + 1);
      ReadVXAsU2(AStream, @FValues[Idx].vert, 1);
      SetLength(FValues[Idx].values, Dimensions * 4);
      ReadMotorolaNumber(AStream, @FValues[Idx].values[0], 4, Dimensions);
      Inc(Idx);
    end;
  end;
end;

{ TLWTags }

{ 0x5562B0 }
destructor TLWTags.Destroy;
begin
  inherited;
end;

{ 0x5562D8 }
procedure TLWTags.Clear;
begin
  FreeAndNil(FTags);
end;

{ 0x5562E4 }
class function TLWTags.GetID: TID4;
begin
  Result := ID_TAGS;
end;

{ 0x5562F4 }
function TLWTags.GetTags: TStrings;
begin
  if FTags = nil then
    FTags := TStringList.Create;
  Result := FTags;
end;

{ 0x556314 }
procedure TLWTags.LoadData(AStream: TStream; DataStart, DataSize: LongWord);
var
  EndPos: TU4;
  TmpStr: String;
begin
  EndPos := DataStart + DataSize;
  while Cardinal(AStream.Position) < Cardinal(EndPos) do
  begin
    ReadS0(AStream, TmpStr);
    Tags.Add(TmpStr);
    TmpStr := '';
  end;
end;

{ 0x556390 }
function TLWTags.TagToName(Tag: TU2): String;
begin
  Result := Tags[Tag];
end;

{ TLWLayr }

{ 0x556410 }
destructor TLWLayr.Destroy;
begin
  inherited;
end;

{ 0x556438 }
class function TLWLayr.GetID: TID4;
begin
  Result := ID_LAYR;
end;

{ 0x556448 }
procedure TLWLayr.LoadData(AStream: TStream; DataStart, DataSize: LongWord);
begin
  ReadMotorolaNumber(AStream, @FNumber, 2);
  ReadMotorolaNumber(AStream, @FFlags, 2);
  ReadMotorolaNumber(AStream, @FPivot, 4, 3);
  ReadS0(AStream, FName);
  if LongWord((DataStart + DataSize) - Cardinal(AStream.Position)) > 2 then
    ReadMotorolaNumber(AStream, @FParent, 2);
end;

{ TLWSurf }

{ 0x5564C4 }
destructor TLWSurf.Destroy;
begin
  inherited;
end;

{ 0x5564EC }
class function TLWSurf.GetID: TID4;
begin
  Result := ID_SURF;
end;

{ 0x5564FC }
function TLWSurf.GetParamAddr(Param: TID4): Pointer;
var
  Idx: Integer;
begin
  Result := inherited GetParamAddr(Param);
  if (Result = nil) and (Source <> '') then
  begin
    { the original passes the address of the 4-byte Param as the PChar name to compare (not zero-terminated) }
    Idx := RootChunks.FindChunk(FindSurfaceByName, @Param, 0);
    if Idx <> -1 then
      Result := TLWSurf(RootChunks[Idx]).ParamAddr[Param];
  end;
end;

{ 0x556558: the number of SURF chunks before this one in its list }
function TLWSurf.GetSurfId: Integer;
var
  c, SurfIdx: Integer;
begin
  c := 0;
  SurfIdx := Owner.FindChunk(FindChunkById, @ID_SURF);
  while (SurfIdx <> -1) and (Owner[SurfIdx] <> Self) do
  begin
    SurfIdx := Owner.FindChunk(FindChunkById, @ID_SURF, SurfIdx + 1);
    Inc(c);
  end;
  Result := c;
end;

{ 0x5565A8 }
procedure TLWSurf.LoadData(AStream: TStream; DataStart, DataSize: LongWord);
var
  CurId: TID4;
  Chunk: TLWChunk;
begin
  ReadS0(AStream, FName);
  ReadS0(AStream, FSource);
  while Cardinal(AStream.Position) < LongWord(DataStart + DataSize) do
  begin
    AStream.Read(CurId, 4);
    Items.Add(GetChunkClass(CurId, TLWSubChunk).Create);
    Chunk := Items[Items.Count - 1];
    Chunk.FID := CurId;
    Chunk.LoadFromStream(AStream);
  end;
end;

{ TLWPTag }

{ 0x556650 }
function TLWPTag.AddTag(Value: TU2): Integer;
var
  i, L: Integer;
begin
  Result := -1;
  L := Length(FTags);
  for i := 0 to L - 1 do
    if Value = FTags[i] then
    begin
      Result := i;
      Exit;
    end;
  if Result = -1 then
  begin
    SetLength(FTags, L + 1);
    FTags[L] := Value;
    Result := L;
  end;
end;

{ 0x5566B8 }
procedure TLWPTag.Clear;
begin
  SetLength(FTagMaps, 0);
  SetLength(FTags, 0);
end;

{ 0x556734 (nested AddPoly 0x5566F0) }
function TLWPTag.GetPolsByTag(Tag: TU2; var PolyIndices: TU2DynArray): Integer;
var
  i: Integer;

  procedure AddPoly(Value: TU2);
  var
    L: Integer;
  begin
    L := Length(PolyIndices);
    SetLength(PolyIndices, L + 1);
    PolyIndices[L] := Value;
  end;

begin
  for i := 0 to TagMapCount - 1 do
    if TagMaps[i].tag = Tag then
      AddPoly(TagMaps[i].poly);
  Result := Length(PolyIndices);
end;

{ 0x556790 }
class function TLWPTag.GetID: TID4;
begin
  Result := ID_PTAG;
end;

{ 0x5567A0 }
function TLWPTag.GetTag(Index: Integer): TU2;
begin
  ValidateTagInfo;
  Result := FTags[Index];
end;

{ 0x5567B8 }
function TLWPTag.GetTagCount: Integer;
begin
  ValidateTagInfo;
  Result := Length(FTags);
end;

{ 0x5567CC }
function TLWPTag.GetTagMapCount: Integer;
begin
  Result := Length(FTagMaps) div 2;
end;

{ 0x5567E0 }
function TLWPTag.GetTagMaps(Index: Integer): TLWPolyTagMap;
begin
  Result := PLWPolyTagMap(@FTagMaps[Index * 2])^;
end;

{ 0x5567F4: (VX polygon, U2 tag) pairs; the length estimate is trimmed to Idx + 1 as in the original }
procedure TLWPTag.LoadData(AStream: TStream; DataStart, DataSize: LongWord);
var
  Idx: Integer;
begin
  Idx := 0;
  AStream.Read(FMapType, 4);
  SetLength(FTagMaps, LongWord(DataSize - 4) div 2);
  while Cardinal(AStream.Position) < LongWord(DataStart + DataSize) do
  begin
    ReadVXAsU2(AStream, @FTagMaps[Idx]);
    ReadMotorolaNumber(AStream, @FTagMaps[Idx + 1], 2);
    Inc(Idx, 2);
  end;
  if (Idx + 1) < Length(FTagMaps) then
    SetLength(FTagMaps, Idx + 1);
end;

{ 0x5568B4 }
procedure TLWPTag.ValidateTagInfo;
var
  i: Integer;
begin
  if Length(FTags) > 0 then Exit;
  for i := 0 to TagMapCount - 1 do
    AddTag(TagMaps[i].tag);
end;

{ TLWParentChunk }

{ 0x5568F4 }
procedure TLWParentChunk.Clear;
begin
  FreeAndNil(FItems);
  inherited;
end;

{ 0x556908 }
function TLWParentChunk.GetFloatParam(Param: TID4): Single;
var
  pdata: Pointer;
begin
  pdata := ParamAddr[Param];
  if pdata <> nil then
  begin
    Result := PF4(pdata)^;
    ReverseByteOrder(@Result, 4);
  end
  else
    Result := 0.0;
end;

{ 0x556944 }
function TLWParentChunk.GetItems: TLWChunkList;
begin
  if FItems = nil then
    FItems := TLWChunkList.Create(True, Self);
  Result := FItems;
end;

{ 0x556964 }
function TLWParentChunk.GetParamAddr(Param: TID4): Pointer;
var
  Idx: Integer;
begin
  Result := nil;
  Idx := Items.FindChunk(FindChunkById, @Param, 0);
  if Idx <> -1 then
    Result := Items[Idx].Data;
end;

{ 0x556D00: default (0, 1, 2) as in the original }
function TLWParentChunk.GetVec3Param(Param: TID4): TVec12;
var
  pdata: Pointer;
begin
  pdata := ParamAddr[Param];
  if pdata <> nil then
  begin
    Result := PVec12(pdata)^;
    ReverseByteOrder(@Result, 4, 3);
  end
  else
  begin
    Result[0] := 0;
    Result[1] := 1;
    Result[2] := 2;
  end;
end;

{ 0x556D4C }
function TLWParentChunk.GetVXParam(Param: TID4): Word;
var
  pdata: Pointer;
begin
  pdata := ParamAddr[Param];
  if pdata <> nil then
    Result := Word(ValueOfVX(pdata))
  else
    Result := 0;
end;

{ 0x556D70: reads the low word of a 4-byte load, then swaps its two bytes }
function TLWParentChunk.GetWordParam(Param: TID4): Word;
var
  pdata: Pointer;
begin
  pdata := ParamAddr[Param];
  if pdata <> nil then
  begin
    Result := Word(PU4(pdata)^);
    ReverseByteOrder(@Result, 2);
  end
  else
    Result := 0;
end;

{ 0x556DB0 }
procedure TLWParentChunk.Loaded;
begin
  Items.Loaded;
end;

{ TLWClip }

{ 0x556E20 }
class function TLWClip.GetID: TID4;
begin
  Result := ID_CLIP;
end;

{ 0x556E30 }
procedure TLWClip.LoadData(AStream: TStream; DataStart, DataSize: LongWord);
var
  CurId: TID4;
  Chunk: TLWChunk;
begin
  ReadMotorolaNumber(AStream, @FClipIndex, 4);
  while Cardinal(AStream.Position) < LongWord(DataStart + DataSize) do
  begin
    AStream.Read(CurId, 4);
    Items.Add(GetChunkClass(CurId, TLWSubChunk).Create);
    Chunk := Items[Items.Count - 1];
    Chunk.FID := CurId;
    Chunk.LoadFromStream(AStream);
  end;
end;

{ TLWContentDir }

{ 0x556EC8 }
destructor TLWContentDir.Destroy;
begin
  FreeAndNil(FSubDirs);
  inherited;
end;

{ 0x556EF8: existence checks go through the game's file layer (paks/mods). The original never assigns the
  result when AFilename exists; its only caller (OSWFileLWO.AddSurf) passes a fresh empty temporary, so the
  result is '' then, as here. }
function TLWContentDir.FindContent(AFilename: String): String;
var
  i: Integer;
begin
  Result := '';
  if not OSWApplicationFileIO.Sub_004C3618(AFilename) then
  begin
    Result := ExtractFileName(AFilename);
    if not OSWApplicationFileIO.Sub_004C3618(Result) then
    begin
      for i := 0 to SubDirs.Count - 1 do
      begin
        if OSWApplicationFileIO.Sub_004C3618(Root + '\' + SubDirs[i] + '\' + Result) then
        begin
          Result := Root + '\' + SubDirs[i] + '\' + Result;
          Exit;
        end;
      end;
      Result := '';
    end;
  end;
end;

{ 0x557030 }
function TLWContentDir.GetSubDirs: TStrings;
begin
  if FSubDirs = nil then
    FSubDirs := TStringList.Create;
  Result := FSubDirs;
end;

initialization
  { 0x557094 }
  RegisterChunkClass(TLWPnts);
  RegisterChunkClass(TLWPols);
  RegisterChunkClass(TLWVMap);
  RegisterChunkClass(TLWTags);
  RegisterChunkClass(TLWPTag);
  RegisterChunkClass(TLWSurf);
  RegisterChunkClass(TLWLayr);
  RegisterChunkClass(TLWClip);

finalization
  { 0x557050 }
  FreeAndNil(ChunkClasses);
  FreeAndNil(ContentDir);

end.
