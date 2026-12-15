// Adapted from GLScene LWObjects, Brian Johns, under the Mozilla Public License.
// The OSW build retains the LightWave 6 object decoder and chunk registry.
unit filelwo;

interface

uses Classes;

type

  TID4 = array[0..3] of char;
  PID4 = ^TID4;
  TID4DynArray = array of TID4;

const

  ID_LWSC: TID4 = 'LWSC';
  ID_FORM: TID4 = 'FORM';
  ID_LWOB: TID4 = 'LWOB';
  ID_LWLO: TID4 = 'LWLO';
  ID_LAYR: TID4 = 'LAYR'; // @addr $8F6224
  ID_PNTS: TID4 = 'PNTS'; // @addr $8F6228
  ID_SRFS: TID4 = 'SRFS';
  ID_POLS: TID4 = 'POLS'; // @addr $8F622C
  ID_CRVS: TID4 = 'CRVS';
  ID_PCHS: TID4 = 'PCHS';
  ID_SURF: TID4 = 'SURF'; // @addr $8F6230

  ID_COLR: TID4 = 'COLR'; // @addr $8F6234
  ID_FLAG: TID4 = 'FLAG';
  ID_LUMI: TID4 = 'LUMI'; // @addr $8F6238
  ID_DIFF: TID4 = 'DIFF'; // @addr $8F623C
  ID_SPEC: TID4 = 'SPEC'; // @addr $8F6240
  ID_REFL: TID4 = 'REFL'; // @addr $8F6244
  ID_TRAN: TID4 = 'TRAN'; // @addr $8F6248
  ID_VLUM: TID4 = 'VLUM';
  ID_VDIF: TID4 = 'VDIF';
  ID_VSPC: TID4 = 'VSPC';
  ID_VRFL: TID4 = 'VRFL';
  ID_VTRN: TID4 = 'VTRN';
  ID_GLOS: TID4 = 'GLOS'; // @addr $8F624C

  ID_SIDE: TID4 = 'SIDE'; // @addr $8F6250

  ID_RFLT: TID4 = 'RFLT';
  ID_RFOP: TID4 = 'RFOP'; // @addr $8F6254

  ID_RIMG: TID4 = 'RIMG'; // @addr $8F6258
  ID_RSAN: TID4 = 'RSAN';
  ID_RIND: TID4 = 'RIND';
  ID_EDGE: TID4 = 'EDGE';
  ID_SMAN: TID4 = 'SMAN'; // @addr $8F625C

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
  ID_LWO2: TID4 = 'LWO2';
  ID_VMAP: TID4 = 'VMAP'; // @addr $8F6260
  ID_TAGS: TID4 = 'TAGS'; // @addr $8F6264
  ID_PTAG: TID4 = 'PTAG'; // @addr $8F6268
  ID_VMAD: TID4 = 'VMAD'; // @addr $8F626C
  ID_ENVL: TID4 =  'ENVL';
  ID_CLIP: TID4 = 'CLIP'; // @addr $8F6270

  ID_BBOX: TID4 =  'BBOX';
  ID_DESC: TID4 =  'DESC';
  ID_TEXT: TID4 =  'TEXT';
  ID_ICON: TID4 =  'ICON';
  ENVL_PRE: TID4  = 'PRE'#0;   // PRE-BEHAVIOUR
  ENVL_POST: TID4 = 'POST';    // POST
  ENVL_KEY: TID4  = 'KEY'#0;   // KEY
  ENVL_SPAN: TID4 = 'SPAN';    // SPAN
  ENVL_CHAN: TID4 = 'CHAN';    // CHAN
  ENVL_NAME: TID4 = 'NAME';    // NAME

  ID_STIL: TID4 = 'STIL'; // @addr $8F6274

  ID_ISEQ: TID4   = 'ISEQ';
  ID_ANIM: TID4   = 'ANIM';
  ID_STCC: TID4   = 'STCC';
  ID_CONT: TID4   = 'CONT';
  ID_BRIT: TID4   = 'BRIT';
  ID_SATR: TID4   = 'SATR';
  ID_HUE: TID4    = 'HUE'#0;
  ID_GAMMA: TID4  = 'GAMM';
  ID_NEGA: TID4   = 'NEGA';
  ID_IFLT: TID4   = 'IFLT';
  ID_PFLT: TID4   = 'PFLT';
  POLS_TYPE_FACE: TID4 = 'FACE'; // @addr $8F6278
  POLS_TYPE_CURV: TID4 = 'CURV'; // @addr $8F627C
  POLS_TYPE_PTCH: TID4 = 'PTCH'; // @addr $8F6280
  POLS_TYPE_MBAL: TID4 = 'MBAL'; // @addr $8F6284
  POLS_TYPE_BONE: TID4 = 'BONE'; // @addr $8F6288

  VMAP_TYPE_PICK: TID4 = 'PICK';  // SELECTION SET
  VMAP_TYPE_WGHT: TID4 = 'WGHT'; // @addr $8F628C
  VMAP_TYPE_MNVW: TID4 = 'MNVW';  // SUBPATCH WEIGHT MAP
  VMAP_TYPE_TXUV: TID4 = 'TXUV'; // @addr $8F6290
  VMAP_TYPE_RGB: TID4  = 'RGB'#0; // RGB MAP
  VMAP_TYPE_RGBA: TID4 = 'RGBA';  // RGBA MAP
  VMAP_TYPE_MORF: TID4 = 'MORF'; // @addr $8F6294
  VMAP_TYPE_SPOT: TID4 = 'SPOT'; // @addr $8F6298

  PTAG_TYPE_SURF: TID4 = 'SURF'; // @addr $8F629C
  PTAG_TYPE_PART: TID4 = 'PART'; // @addr $8F62A0
  PTAG_TYPE_SMGP: TID4 = 'SMGP'; // @addr $8F62A4

  PRE_POST_RESET         = 0; // RESET
  PRE_POST_CONSTANT      = 1; // CONSTANT
  PRE_POST_REPEAT        = 2; // REPEAT
  PRE_POST_OSCILLATE     = 3; // OSCILLATE
  PRE_POST_OFFSET        = 4; // OFFSET REPEAT
  PRE_POST_LINEAR        = 5; // LINEAR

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

  TS0 = PChar;

  TVec12 = array[0..2] of  TF4;
  PVec12 = ^TVec12;

  TVec12Array = array [0..65534] of TVec12;
  PVec12Array = ^TVec12Array;
  TVec12DynArray = array of TVec12;

  TColr12 = TVec12;
  PColr12 = ^TColr12;

  TColr12DynArray = array of TColr12;

  TColr4 = array[0..3] of TU1;
  PColr4 = ^TColr4;



  PLWChunkRec = ^TLWChunkRec;
  TLWChunkRec = record // @size $0C
    ID: TID4; // @offset $00
    Size: TU4; // @offset $04
    Data: Pointer; // @offset $08
  end;

  PLWSubChunkRec = ^TLWSubChunkRec;
  TLWSubChunkRec = record // @size $0C
    ID: TID4; // @offset $00
    Size: TU2; // @offset $04
    Data: Pointer; // @offset $08
  end;

  TLWPolsInfo = record // @size $12
    norm: TVec12; // @offset $00
    vnorms: TVec12DynArray; // @offset $0C
    surfid: TU2; // @offset $10
  end;
  TLWPolsInfoDynArray = array of TLWPolsInfo;

  TLWPntsInfo = record // @size $08
    npols: TU2; // @offset $00
    pols: TU2DynArray; // @offset $04
  end;
  TLWPntsInfoDynArray = array of TLWPntsInfo;

  TLWPolsDynArray = TU2DynArray;

  TLWPolyTagMapDynArray = TU2DynArray;
  TLWPolyTagMap = record // @size $04
     poly: TU2; // @offset $00
     tag: TU2; // @offset $02
  end;
  PLWPolyTagMap = ^TLWPolyTagMap;

  { Value Map }
  TLWVertexMap = record // @size $08
    vert: TU2; // @offset $00
    values: TF4DynArray; // @offset $04
  end;
  TLWVertexMapDynArray = array of TLWVertexMap;

  TLWChunkList = class;
  TLWParentChunk = class;

  TLWOReadCallback = procedure(Chunk: TLWChunkRec; Data: Pointer); cdecl;

  TLWChunk = class(TPersistent) // @size $18
  private
    FData: Pointer; // @offset $04
    FID: TID4; // @offset $08
    FSize: TU4; // @offset $0C
    FParentChunk: TLWParentChunk; // @offset $10
    FOwner: TLWChunkList; // @offset $14
    function GetIndex: Integer; // @unbound
    function GetRootChunks: TLWChunkList; // @addr $556C58
  protected
    procedure Clear; virtual; // @addr $5555C0 @slot $0C
    procedure LoadData(AStream: TStream; DataStart, DataSize: LongWord); virtual; // @addr $5555F0 @slot $10
    procedure Loaded; virtual; // @addr $556CD4 @slot $14
  public
    destructor Destroy; override; // @addr $555594
    class function GetID: TID4; virtual; // @addr $5555DC @slot $18 @ida "int __usercall $name@<eax>(void *VMT@<eax>);"
    procedure LoadFromStream(AStream: TStream); virtual; // @addr $555620 @slot $1C
    property Data: Pointer read FData;
    property ID: TID4 read FID;
    property Size: TU4 read FSize;
    { ParentChunk may be nil indicating this is a root chunk. ie. TLWLayr }
    property ParentChunk: TLWParentChunk read FParentChunk;
    property RootChunks: TLWChunkList read GetRootChunks;
    property Owner: TLWChunkList read FOwner;
    property Index: Integer read GetIndex;
  end;

  TLWChunkClass = class of TLWChunk;

  TLWSubChunk = class(TLWChunk) // @size $18
  public
    procedure LoadFromStream(AStream: TStream); override; // @addr $5563B0 @slot $1C
  end;

  TLWChunkFind = procedure(AChunk: TLWChunk; Criteria: Pointer; var Found: boolean);

  TLWChunkList = class(TList) // @size $18
  private
    FOwnsItems: Boolean; // @offset $10
    FOwner: TObject; // @offset $14
    function GetItem(Index: Integer): TLWChunk; // @addr $555718
  protected
    procedure Loaded; virtual; // @addr $556CD8 @slot $10
  public
    constructor Create(AOwnsItems: boolean; AOwner: TObject); // @addr $555674
    destructor Destroy; override; // @addr $5556A4
    function Add(AChunk: TLWChunk): Integer; // @addr $5569A8
    procedure Clear; override; // @addr $5556D0 @slot $08
    procedure Delete(Index: Integer); // @addr $5556F0
    function FindChunk(ChunkFind: TLWChunkFind; Criteria: Pointer; StartIndex: Integer = 0): Integer; // @addr $556C80
    property Items[Index: Integer]: TLWChunk read GetItem; default;
    property OwnsItems: Boolean read FOwnsItems;
    property Owner: TObject read FOwner;
  end;

  TLWParentChunk = class(TLWChunk) // @size $1C
  private
    FItems: TLWChunkList; // @offset $18
    function GetLongParam(Param: TID4): LongWord; // @unbound
    function GetItems: TLWChunkList; // @addr $556944
    function GetFloatParam(Param: TID4): Single; // @addr $556908 @ida "float __usercall $name@<st0>(void *Self@<eax>, const void *Param@<edx>);"
    function GetWordParam(Param: TID4): Word; // @addr $556D70 @ida "unsigned short __usercall $name@<eax>(void *Self@<eax>, const void *Param@<edx>);"
    function GetVec3Param(Param: TID4): TVec12; // @addr $556D00 @ida "void __usercall $name(void *Self@<eax>, const void *Param@<edx>, void *Result@<ecx>);"
    function GetVXParam(Param: TID4): Word; // @addr $556D4C @ida "unsigned short __usercall $name@<eax>(void *Self@<eax>, const void *Param@<edx>);"
  protected
    function GetParamAddr(Param: TID4): Pointer; virtual; // @addr $556964 @slot $20 @ida "void * __usercall $name@<eax>(void *Self@<eax>, const void *Param@<edx>);"
    procedure Clear; override; // @addr $5568F4 @slot $0C
    procedure Loaded; override; // @addr $556DB0 @slot $14
  public
    property Items: TLWChunkList read GetItems;
    property ParamAddr[Param: TID4]: Pointer read GetParamAddr;
    property FloatParam[Param: TID4]: Single read GetFloatParam;
    property WordParam[Param: TID4]: Word read GetWordParam;
    property LongParam[Param: TID4]: LongWord read GetLongParam;
    property Vec3Param[Param: TID4]: TVec12 read GetVec3Param;
    property VXParam[Param: TID4]: Word read GetVXParam;
  end;

  TLWVMap = class;

  TLWPnts = class(TLWParentChunk) // @size $24
  private
    FPnts: TVEC12DynArray; // @offset $1C
    FPntsInfo: TLWPntsInfoDynArray; // @offset $20
    function GetPntsCount: LongWord; // @addr $555D20
    function AddPoly(PntIdx, PolyIdx: Integer): Integer; // @addr $555C40
  protected
    procedure Clear; override; // @addr $555CB4 @slot $0C
    procedure LoadData(AStream: TStream; DataStart, DataSize: LongWord); override; // @addr $555D3C @slot $10
  public
    function GetVMap(VMapID: TID4; out VMap: TLWVMap): Boolean; // @unbound
    class function GetID: TID4; override; // @addr $555D2C @slot $18 @ida "int __usercall $name@<eax>(void *VMT@<eax>);"
    property PntsCount: LongWord read GetPntsCount;
    property Pnts: TVEC12DynArray read FPnts;
    property PntsInfo: TLWPntsInfoDynArray read FPntsInfo;
  end;

  TLWPols = class(TLWParentChunk) // @size $2C
  private
    FPolsType: TID4; // @offset $1C
    FPols: TLWPolsDynArray; // @offset $20
    FPolsInfo: TLWPolsInfoDynArray; // @offset $24
    FPolsCount: Integer; // @offset $28
    function GetPolsByIndex(Index: TU2): Integer; // @addr $555FB8
    function GetIndiceCount: TU4; // @addr $556020
    function GetIndice(Index: Integer): TU2; // @addr $55602C
    function GetPolsCount: Integer; // @addr $556034
    procedure CalcPolsNormals; // @addr $555DA4
    procedure CalcPntsNormals; // @addr $5569DC
  protected
    procedure Clear; override; // @addr $555F50 @slot $0C
    procedure LoadData(AStream: TStream; DataStart, DataSize: LongWord); override; // @addr $556038 @slot $10
    procedure Loaded; override; // @addr $556DC4 @slot $14
  public
    function GetPolsByPntIdx(VertIdx: TU2; var VertPolys: TU2DynArray): Integer; // @unbound
    class function GetID: TID4; override; // @addr $556010 @slot $18 @ida "int __usercall $name@<eax>(void *VMT@<eax>);"
    property PolsByIndex[Index: TU2]: Integer read GetPolsByIndex;
    property IndiceCount: TU4 read GetIndiceCount;
    property Indices[Index: Integer]: TU2 read GetIndice;
    property PolsType: TID4 read FPolsType;
    property PolsCount: Integer read GetPolsCount;
    property PolsInfo: TLWPolsInfoDynArray read FPolsInfo;
  end;

  TLWVMap = class(TLWChunk) // @size $28
  private
    FDimensions: TU2; // @offset $18
    FName: AnsiString; // @offset $1C
    FValues: TLWVertexMapDynArray; // @offset $20
    FVMapType: TID4; // @offset $24
    function GetValue(Index: TU2): TLWVertexMap; // @addr $55619C @ida "void __usercall $name(void *Self@<eax>, unsigned short Index@<edx>, void *Result@<ecx>);"
    function GetValueCount: Integer; // @addr $5561C0
  protected
    procedure Clear; override; // @addr $556138 @slot $0C
    procedure LoadData(AStream: TStream; DataStart, DataSize: LongWord); override; // @addr $5561CC @slot $10
  public
    class function GetID: TID4; override; // @addr $55618C @slot $18 @ida "int __usercall $name@<eax>(void *VMT@<eax>);"
    property Dimensions: TU2 read FDimensions;
    property Name: AnsiString read FName;
    property Value[Index: TU2]: TLWVertexMap read GetValue;
    property ValueCount: Integer read GetValueCount;
    property VMapType: TID4 read FVMapType;
  end;

  TLWTags = class(TLWChunk) // @size $1C
  private
    FTags: TStrings; // @offset $18
    function GetTags: TStrings; // @addr $5562F4
  protected
    procedure Clear; override; // @addr $5562D8 @slot $0C
    procedure LoadData(AStream: TStream; DataStart, DataSize: LongWord); override; // @addr $556314 @slot $10
  public
    destructor Destroy; override; // @addr $5562B0
    class function GetId: TID4; override; // @addr $5562E4 @slot $18 @ida "int __usercall $name@<eax>(void *VMT@<eax>);"
    function TagToName(Tag: TU2): AnsiString; // @addr $556390
    property Tags: TStrings read GetTags;
  end;

  TLWSurf = class(TLWParentChunk) // @size $24
  private
    FName: AnsiString; // @offset $1C
    FSource: AnsiString; // @offset $20
    function GetSurfId: Integer; // @addr $556558
  protected
    function GetParamAddr(Param: TID4): Pointer; override; // @addr $5564FC @slot $20 @ida "void * __usercall $name@<eax>(void *Self@<eax>, const void *Param@<edx>);"
    procedure LoadData(AStream: TStream; DataStart, DataSize: LongWord); override; // @addr $5565A8 @slot $10
  public
    destructor Destroy; override; // @addr $5564C4
    class function GetId: TID4; override; // @addr $5564EC @slot $18 @ida "int __usercall $name@<eax>(void *VMT@<eax>);"
    property SurfId: Integer read GetSurfId;
    property Name: AnsiString read FName;
    property Source: AnsiString read FSource;
  end;

  TLWLayr = class(TLWParentChunk) // @size $34
  private
    FFlags: TU2; // @offset $1C
    FName: AnsiString; // @offset $20
    FNumber: TU2; // @offset $24
    FParent: TU2; // @offset $26
    FPivot: TVec12; // @offset $28
  protected
    procedure LoadData(AStream: TStream; DataStart, DataSize: LongWord); override; // @addr $556448 @slot $10
  public
    destructor Destroy; override; // @addr $556410
    class function GetId: TID4; override; // @addr $556438 @slot $18 @ida "int __usercall $name@<eax>(void *VMT@<eax>);"
    property Flags: TU2 read FFlags;
    property Name: AnsiString read FName;
    property Number: TU2 read FNumber;
    property Parent: TU2 read FParent;
    property Pivot: TVec12 read FPivot;
  end;

  TLWPTag = class(TLWChunk) // @size $24
  public
    constructor Create; // @unbound
  private
    FMapType: TID4; // @offset $18
    FTagMaps: TLWPolyTagMapDynArray; // @offset $1C
    FTags: TU2DynArray; // @offset $20
    function AddTag(Value: TU2): Integer; // @addr $556650
    function GetTag(Index: Integer): TU2; // @addr $5567A0
    function GetTagCount: Integer; // @addr $5567B8
    function GetTagMapCount: Integer; // @addr $5567CC
    function GetTagMaps(Index: Integer): TLWPolyTagMap; // @addr $5567E0
    procedure ValidateTagInfo; // @addr $5568B4
  protected
    procedure Clear; override; // @addr $5566B8 @slot $0C
    procedure LoadData(AStream: TStream; DataStart, DataSize: LongWord);  override; // @addr $5567F4 @slot $10
  public
    function GetPolsByTag(Tag: TU2; var PolyIndices: TU2DynArray): Integer; // @addr $556734
    class function GetId: TID4; override; // @addr $556790 @slot $18 @ida "int __usercall $name@<eax>(void *VMT@<eax>);"
    property MapType: TID4 read FMapType;
    property TagCount: Integer read GetTagCount;
    property TagMapCount: Integer read GetTagMapCount;
    property TagMaps[Index: Integer]: TLWPolyTagMap read GetTagMaps; default;
    property Tags[Index: Integer]: TU2 read GetTag;
  end;

  TLWObjectFile = class(TObject) // @size $C
  private
    FChunks: TLWChunkList; // @offset $04
    FFileName: AnsiString; // @offset $08
    function GetCount: Integer; // @unbound
    function GetChunks: TLWChunkList; // @addr $555794
    function GetSurfaceByName(Index: AnsiString): TLWSurf; // @addr $5557B4
    function GetSurfaceByTag(Index: TU2): TLWSurf; // @addr $555834
  public
    procedure LoadFromFile(const AFilename: AnsiString); // @unbound
    constructor Create; // @addr $55572C
    destructor Destroy; override; // @addr $555764
    function TagToName(Tag: TU2): AnsiString; // @addr $556DD8
    procedure LoadFromStream(AStream: TStream); // @addr $55588C
    property Chunks: TLWChunkList read GetChunks;
    property Count: Integer read GetCount;
    property FileName: AnsiString read FFileName;
    property SurfaceByName[Index: AnsiString]: TLWSurf read GetSurfaceByName;
    property SurfaceByTag[Index: TU2]: TLWSurf read GetSurfaceByTag;
  end;

  TLWClip = class(TLWParentChunk) // @size $20
  private
    FClipIndex: TU4; // @offset $1C
  protected
    procedure LoadData(AStream: TStream; DataStart, DataSize: LongWord); override; // @addr $556E30 @slot $10
  public
    class function GetId: TID4; override; // @addr $556E20 @slot $18 @ida "int __usercall $name@<eax>(void *VMT@<eax>);"
    property ClipIndex: TU4 read FClipIndex;
  end;

  TLWContentNotify = procedure(Sender: TObject; var Content: AnsiString) of object;

  TLWContentDir = class(TObject) // @size $C
  private
    FSubDirs: TStrings; // @offset $04
    FRoot: AnsiString; // @offset $08
    procedure SetRoot(const Value: AnsiString); // @unbound
    procedure SetSubDirs(const Value: TStrings); // @unbound
    function GetSubDirs: TStrings; // @addr $557030

  public
    destructor Destroy; override; // @addr $556EC8
    function FindContent(AFilename: AnsiString): AnsiString; // @addr $556EF8
    property Root: AnsiString read FRoot write SetRoot;
    property SubDirs: TStrings read GetSubDirs write SetSubDirs;
  end;

function ToDosPath(const Path: AnsiString): AnsiString; // @addr $554E28
function GetContentDir: TLWContentDir; // @addr $554E68
procedure FindChunkById(AChunk: TLWChunk; Data: Pointer; var Found: boolean); // @addr $554E88
procedure FindClipByClipIndex(AChunk: TLWChunk; AIndex: Pointer; var Found: boolean); // @addr $554EB0
procedure FindSurfaceByName(AChunk: TLWChunk; AName: Pointer; var Found: boolean); // @addr $554EDC
procedure FindSurfaceByTag(AChunk: TLWChunk; ATag: Pointer; var Found: boolean); // @addr $554F48
function ArcTan2(const y, x : Single) : Single; // @addr $554F78
function ArcCos(X: Single): Single; // @addr $554F88
function VecAdd(v1,v2: TVec12):TVec12; // @addr $554FB8 @ida "void __usercall $name(const void *A@<eax>, const void *B@<edx>, void *Result@<ecx>);"
function VecSub(v1,v2: TVec12): TVec12; // @addr $554FF8 @ida "void __usercall $name(const void *A@<eax>, const void *B@<edx>, void *Result@<ecx>);"
function VecCross(v1,v2: TVec12): TVec12; // @addr $555038 @ida "void __usercall $name(const void *A@<eax>, const void *B@<edx>, void *Result@<ecx>);"
function VecDot(v1, v2: TVec12): TF4; // @addr $555094 @ida "float __usercall $name@<st0>(const void *A@<eax>, const void *B@<edx>);"
function VecNorm(v: TVec12) : TVec12; // @addr $5550D4 @ida "void __usercall $name(const void *V@<eax>, void *Result@<edx>);"
function CalcPlaneNormal(v1,v2,v3: TVec12): TVec12; // @addr $555144 @ida "void __usercall $name(const void *A@<eax>, const void *B@<edx>, const void *C@<ecx>, void *Result@<^0>);"
function GetChunkClasses: TList; // @addr $5551B8
procedure RegisterChunkClass(ChunkClass: TLWChunkClass); // @addr $5551D8
function GetChunkClass(ChunkID: TID4; ADefault: TLWChunkClass): TLWChunkClass; // @addr $5551EC @ida "void * __usercall $name@<eax>(const void *ChunkID@<eax>, void *Default@<edx>);"
procedure ReverseByteOrder(ValueIn: Pointer; Size: Integer; Count: Integer = 1); // @addr $555258
procedure ReadMotorolaNumber(Stream: TStream; Data: Pointer; ElementSize: Integer; Count: Integer = 1); // @addr $55535C
function ReadS0(Stream: TStream; out Str: AnsiString): Integer; // @addr $555398
function ValueOfVX(VX: Pointer): TU4; // @addr $555484
function ReadVXAsU2(Stream: TStream; Data: Pointer; Count: Integer = 1): Integer; // @addr $5554D8

function ToUnixPath(const Path: AnsiString): AnsiString; // @unbound

procedure FindVMapByName(AChunk: TLWChunk; AName: Pointer; var Found: boolean); // @unbound

procedure FindSurfByName(Chunk: TLWChunk; var Found: boolean); // @unbound

procedure UnRegisterChunkClasses; // @unbound

procedure Tokenize(const Src: AnsiString; Delimiter: Char; Dst: TStrings); // @unbound

function LoadLW0FromStream(Stream: TStream; ReadCallback: TLWOReadCallback; UserData: Pointer): LongWord; cdecl; // @unbound

function LoadLWOFromFile(const aFilename : AnsiString; readCallback : TLWOReadCallback; userData : Pointer) : LongWord; // @unbound

function WriteMotorolaNumber(Stream: TStream; Data: Pointer; ElementSize: Integer; Count: Integer = 1): Integer; // @unbound

function ReadVXAsU4(Stream: TStream; Data: Pointer; Count: Integer = 1): Integer; // @unbound

procedure WriteS0(Stream: TStream; Data: AnsiString); // @unbound

procedure WriteU4AsVX(Stream:TStream; Data: Pointer; Count: Integer); // @unbound

function ID4ToInt(const Id: TId4): Integer; // @unbound

implementation

// @unit-initialization $557094
// @unit-finalization $557050

uses SysUtils, OSWApplicationFileIO;

type
  TRegisteredChunkClass = class of TLWChunk;

var
  ChunkClasses: TList; // @addr $9030A4
  ContentDir: TLWContentDir; // @addr $9030A8

{ @routine $554E28 ToDosPath }
function ToDosPath(const Path: AnsiString): AnsiString;
var
  i: Integer;
begin
  result := Path;
  for i := 1 to Length(result) do
    if result[i] = '/' then
      result[i] := '\';
end;
{ @end $554E28 }

function ToUnixPath(const Path: AnsiString): AnsiString;
var
  i: Integer;
begin
  result := Path;
  for i := 1 to Length(result) do
    if result[i] = '\' then
      result[i] := '/';
end;

{ @routine $554E68 GetContentDir }
function GetContentDir: TLWContentDir;
begin
  if ContentDir = nil then
    ContentDir := TLWContentDir.Create;
  result := ContentDir;
end;
{ @end $554E68 }

{ @routine $554E88 FindChunkById }
procedure FindChunkById(AChunk: TLWChunk; Data: Pointer; var Found: boolean);
begin
  if AChunk.FID = PID4(Data)^ then
    Found := true
  else
    Found := false;
end;
{ @end $554E88 }

{ @routine $554EB0 FindClipByClipIndex }
procedure FindClipByClipIndex(AChunk: TLWChunk; AIndex: Pointer; var Found: boolean);
begin
  if (AChunk is TLWClip) and
    (TLWClip(AChunk).ClipIndex = PU2(AIndex)^) then
      Found := true;
end;
{ @end $554EB0 }

{ @routine $554EDC FindSurfaceByName }
procedure FindSurfaceByName(AChunk: TLWChunk; AName: Pointer; var Found: boolean);
begin
  if (AChunk is TLWSurf) and
    (TLWSurf(AChunk).Name = PChar(AName)) then
      Found := true;
end;
{ @end $554EDC }

{ @routine $554F48 FindSurfaceByTag }
procedure FindSurfaceByTag(AChunk: TLWChunk; ATag: Pointer; var Found: boolean);
begin
  if (AChunk is TLWSurf) and
    (TLWSurf(AChunk).SurfId = PU2(ATag)^) then
      Found := true;
end;
{ @end $554F48 }

procedure FindVMapByName(AChunk: TLWChunk; AName: Pointer; var Found: boolean);
begin
  if (AChunk is TLWVMap) and
    (TLWVMap(AChunk).Name = PChar(AName)) then
      Found := true;
end;

{ @routine $554F78 ArcTan2 }
function ArcTan2(const y, x : Single) : Single;
{$IFDEF CPUX86_64}
begin
  if x > 0 then
    Result := ArcTan(y / x)
  else if x < 0 then
  begin
    if y >= 0 then
      Result := ArcTan(y / x) + Pi
    else
      Result := ArcTan(y / x) - Pi;
  end
  else
  begin
    if y > 0 then
      Result := Pi * 0.5
    else if y < 0 then
      Result := -Pi * 0.5
    else
      Result := 0;
  end;
end;
{$ELSE}
asm
      FLD  Y
      FLD  X
      FPATAN
end;
{$ENDIF}
{ @end $554F78 }

{ @routine $554F88 ArcCos }
function ArcCos(X: Single): Single;
begin
  Result:=ArcTan2(Sqrt(1 - Sqr(X)), X);
end;
{ @end $554F88 }

{ @routine $554FB8 VecAdd }
function VecAdd(v1,v2: TVec12):TVec12;
begin
  result[0]:=v1[0]+v2[0];
  result[1]:=v1[1]+v2[1];
  result[2]:=v1[2]+v2[2];
end;
{ @end $554FB8 }

{ @routine $554FF8 VecSub }
function VecSub(v1,v2: TVec12): TVec12;
begin
  result[0]:=v1[0]-v2[0];
  result[1]:=v1[1]-v2[1];
  result[2]:=v1[2]-v2[2];
end;
{ @end $554FF8 }

{ @routine $555038 VecCross }
function VecCross(v1,v2: TVec12): TVec12;
begin
  result[0]:=v1[1]*v2[2]-v1[2]*v2[1];
  result[1]:=v1[2]*v2[0]-v1[0]*v2[2];
  result[2]:=v1[0]*v2[1]-v1[1]*v2[0];
end;
{ @end $555038 }

{ @routine $555094 VecDot }
function VecDot(v1, v2: TVec12): TF4;
begin
  result:=v1[0]*v2[0]+v1[1]*v2[1]+v1[2]*v2[2];
end;
{ @end $555094 }

{ @routine $5550D4 VecNorm }
function VecNorm(v: TVec12) : TVec12;
var
  mag: TF4;
begin
  mag := Sqrt(VecDot(v,v));

  if mag >0 then mag := 1/mag;

  result[0]:=v[0]*mag;
  result[1]:=v[1]*mag;
  result[2]:=v[2]*mag;
end;
{ @end $5550D4 }

{ @routine $555144 CalcPlaneNormal }
function CalcPlaneNormal(v1,v2,v3: TVec12): TVec12;
var
  e1, e2: TVec12;
begin
  e1:=VecSub(v2,v1);
  e2:=VecSub(v3,v1);
  result:=VecCross(e1,e2);
  result:=VecNorm(result);
end;
{ @end $555144 }

procedure FindSurfByName(Chunk: TLWChunk; var Found: boolean);
begin
  { The original callback leaves Found unchanged. }
end;

{ @routine $5551B8 GetChunkClasses }
function GetChunkClasses: TList;
begin
  if ChunkClasses=nil then
    ChunkClasses:=TList.Create;
  result:=ChunkClasses;
end;
{ @end $5551B8 }

procedure UnRegisterChunkClasses;
var
  i: Integer;
begin
  with GetChunkClasses do
    for i:=0 to Count-1 do
      UnregisterClass(TPersistentClass(Items[i]));
end;

{ @routine $5551D8 RegisterChunkClass }
procedure RegisterChunkClass(ChunkClass: TLWChunkClass);
begin
  GetChunkClasses.Add(ChunkClass);

end;
{ @end $5551D8 }

{ @routine $5551EC GetChunkClass }
function GetChunkClass(ChunkID: TID4; ADefault: TLWChunkClass): TLWChunkClass;
var
  i: Integer;
begin

  if ADefault = nil then
    result:=TLWChunk
  else
    result:=ADefault;

  for i:=0 to ChunkClasses.Count-1 do
  begin

    if TRegisteredChunkClass(ChunkClasses.Items[i]).GetID=ChunkID then
    begin

      result:=TLWChunkClass(ChunkClasses.Items[i]);
      Exit;

    end;

  end;

end;
{ @end $5551EC }

procedure Tokenize(const Src: AnsiString; Delimiter: Char; Dst: TStrings);
var
  i,L,SL: Integer;
  SubStr: string;
begin
  if Dst=nil then Exit;

  L:=Length(Src);
  if (L=0) or (Dst=nil) then Exit;

  for i:=1 to L do
  begin
    if (Src[i]<>Delimiter) then SubStr:=SubStr+Src[i] else
    begin
      SL:=Length(SubStr);
      if SL>0 then
      begin
        Dst.Add(SubStr);
        SubStr:='';
      end;
    end;
  end;
  if Length(SubStr)>0 then Dst.Add(SubStr);
end;

function LoadLW0FromStream(Stream: TStream; ReadCallback: TLWOReadCallback; UserData: Pointer): LongWord; cdecl;
var
  Chunk: TLWChunkRec;
  CurId: TID4;
  StartPos, CurSize: TU4;

begin
  try
    Stream.Read(CurId,4);

    ReadMotorolaNumber(Stream,@CurSize,4);

    if UpperCase(CurId) = 'FORM' then
    begin

      Stream.Read(CurId,4);

    end else raise Exception.Create('Invalid magic number. Not a valid Lightwave Object');

    with Stream do while Position < Size do
    begin

      Read(Chunk,8);

      ReverseByteOrder(@Chunk.size,4);

      StartPos:=Position;

      GetMem(Chunk.data,Chunk.size);

      try
        Stream.ReadBuffer(Chunk.Data^, Chunk.Size);
        if Assigned(ReadCallback) then ReadCallback(Chunk, UserData);
      finally
        FreeMem(Chunk.Data, Chunk.Size);
      end;

      Position:=StartPos+Chunk.size+(StartPos+Chunk.size) mod 2;

    end;
    Stream.Free;
    result:=High(LongWord);
  except
    On E: Exception do
    begin
      Stream.Free;
      result := 0;
    end;
  end;
end;

function LoadLWOFromFile(const aFilename : AnsiString; readCallback : TLWOReadCallback; userData : Pointer) : LongWord;
begin
  Result := LoadLW0FromStream(CreateFileStream(aFilename, fmOpenRead, False), ReadCallback, UserData);
end;

{ @routine $555258 ReverseByteOrder }
procedure ReverseByteOrder(ValueIn: Pointer; Size: Integer; Count: Integer = 1);
var
  W: Word;
  L: LongWord;
  i: Integer;
begin
  i:=0;

  case Size of
    2: begin

      while i < Count do
      begin

        W := PU2Array(ValueIn)^[i];

        {$IFDEF CPUX86_64}
        W := (W shr 8) or (W shl 8);
        {$ELSE}
        asm

          mov ax,w;   { move w into ax register }
          xchg al,ah; { swap lo and hi byte of word }
          mov w,ax;   { move "swapped" ax back to w }

        end;
        {$ENDIF}

        PU2Array(ValueIn)^[i] := w;

        Inc(i);

      end;

    end;

    4: begin

      while i < Count do
      begin

        L := PU4Array(ValueIn)^[i];

        {$IFDEF CPUX86_64}
        L := ((L and $000000FF) shl 24) or ((L and $0000FF00) shl 8) or
          ((L and $00FF0000) shr 8) or ((L and $FF000000) shr 24);
        {$ELSE}
        asm

          mov eax,l; { move l into eax register }
          BSWAP eax; { reverse the order of bytes in eax }
          mov l,eax; { move "swapped" eax back to 1 }

        end;
        {$ENDIF}

        PU4Array(ValueIn)^[i] := l;

        Inc(i);

      end;

    end;

  else
    raise Exception.Create('Lightwave.ReverseByteOrder: Invalid Size = ' + IntToStr(Size));

  end;

end;
{ @end $555258 }

{ @routine $55535C ReadMotorolaNumber }
procedure ReadMotorolaNumber(Stream: TStream; Data: Pointer; ElementSize:
        Integer; Count: Integer = 1);
begin

  Stream.Read(Data^,Count * ElementSize);

  if (ElementSize = 2) or (ElementSize = 4) then
    ReverseByteOrder(Data,ElementSize,Count);

end;
{ @end $55535C }

function WriteMotorolaNumber(Stream: TStream; Data: Pointer; ElementSize: Integer; Count: Integer): Integer;
var
  Buffer: Pointer;
  ByteCount: Integer;
begin
  Result := 0;
  if (Data = nil) or (ElementSize <= 0) or (Count <= 0) then Exit;
  if Count > High(Integer) div ElementSize then
    raise EStreamError.Create('LightWave numeric buffer too large');
  ByteCount := ElementSize * Count;
  GetMem(Buffer, ByteCount);
  try
    Move(Data^, Buffer^, ByteCount);
    if (ElementSize = 2) or (ElementSize = 4) then ReverseByteOrder(Buffer, ElementSize, Count);
    Result := Stream.Write(Buffer^, ByteCount);
  finally
    FreeMem(Buffer);
  end;
end;

{ @routine $555398 ReadS0 }
function ReadS0(Stream: TStream; out Str: AnsiString): Integer;
var
  Buf: array[0..1] of char;
  StrBuf: AnsiString;
begin

  Stream.Read(Buf,2);

  while Buf[1] <> #0 do
  begin
    StrBuf := StrBuf + AnsiString(Buf);
    Stream.Read(Buf,2);
  end;

  if Buf[0] <> #0 then StrBuf := StrBuf + Buf[0];

  Str := Copy(StrBuf,1,Length(StrBuf));

  result := Length(Str) + 1;

  result := result + (result mod 2);

end;
{ @end $555398 }

{ @routine $555484 ValueOfVX }
function ValueOfVX(VX: Pointer): TU4;
var
  TmpU2: TU2;
  TmpU4: TU4;
begin
  if PU1(VX)^ = $FF then
  begin
    TmpU4 := TU4(PU1(VX)^) and $FFFFFFF0;
    ReverseByteOrder(@TmpU4,4);
  end else
  begin
    TmpU2 := TU2(PU2(VX)^);
    ReverseByteOrder(@TmpU2,2);
    TmpU4 := TmpU2;
  end;
  result := TmpU4;
end;
{ @end $555484 }

function ReadVXAsU4(Stream: TStream; Data: Pointer; Count: Integer): Integer;
var
  i, ReadCount: Integer;
  BufByte: byte;
  TempU2: TU2;
begin
  ReadCount := 0;
  for i := 0 to Count -1 do
  begin

    Stream.Read(BufByte,1);
    Stream.Position := Stream.Position - 1;

    if  BufByte = 255 then
    begin
      Stream.Read(Data^,SizeOf(TU4));
      PU4Array(Data)^[i] := PU4Array(Data)^[i] and $FFFFFFF0;
      ReverseByteOrder(Data,SizeOf(TU4));
      Inc(ReadCount,4);
    end else
    begin
      Stream.Read(TempU2,SizeOf(TU2));
      ReverseByteOrder(@TempU2,SizeOf(TU2));
      PU4Array(Data)^[i] := TempU2;
      Inc(ReadCount,2);
    end;

  end;
  result := ReadCount;
end;

{ @routine $5554D8 ReadVXAsU2 }
function ReadVXAsU2(Stream: TStream; Data: Pointer; Count: Integer = 1): Integer;
var
  i, ReadCount: Integer;
  BufByte: byte;
  TempU2: TU2;
begin
  ReadCount := 0;
  for i := 0 to Count -1 do
  begin

    Stream.Read(BufByte,1);
    Stream.Position := Stream.Position - 1;

    if  BufByte = 255 then
    begin
      Stream.Position := Stream.Position + 4;
      PU2Array(Data)^[i] := 0;
      Inc(ReadCount,4);
    end else
    begin
      Stream.Read(TempU2,SizeOf(TU2));
      ReverseByteOrder(@TempU2,SizeOf(TU2));
      PU2Array(Data)^[i] := TempU2;
      Inc(ReadCount,2);
    end;

  end;
  result := ReadCount;
end;
{ @end $5554D8 }

procedure WriteS0(Stream: TStream; Data: AnsiString);
begin
  { The original writer emits no string data. }
end;

procedure WriteU4AsVX(Stream:TStream; Data: Pointer; Count: Integer);
var
  I: Integer;
  ShortIndex: TU2;
  LongIndex: TU4;
begin
  for I := 0 to Count - 1 do
    if PU4Array(Data)^[I] < $FF00 then
    begin
      ShortIndex := PU4Array(Data)^[I];
      WriteMotorolaNumber(Stream, @ShortIndex, SizeOf(ShortIndex));
    end
    else
    begin
      LongIndex := $FF000000 or PU4Array(Data)^[I];
      WriteMotorolaNumber(Stream, @LongIndex, SizeOf(LongIndex));
    end;
end;

function ID4ToInt(const Id: TId4): Integer;
var
  Name: AnsiString;
begin
  Name := Id;
  Name := UpperCase(Id);
  Result := PInteger(@Name)^;
end;

{ @routine $555594 TLWChunk_Destroy }
destructor TLWChunk.Destroy;
begin
  Clear;
  inherited;
end;
{ @end $555594 }

{ @routine $5555C0 TLWChunk_Clear }
procedure TLWChunk.Clear;
begin
  FreeMem(FData,FSize);
  FSize := 0;
  FData := nil;
end;
{ @end $5555C0 }

{ @routine $5555DC TLWChunk_GetID }
class function TLWChunk.GetID: TID4;
begin
  result := #0#0#0#0;
end;
{ @end $5555DC }

{ @routine $5555F0 TLWChunk_LoadData }
procedure TLWChunk.LoadData(AStream: TStream; DataStart, DataSize: LongWord);
begin
  GetMem(FData,DataSize);
  AStream.Read(PByteArray(FData)^[0],DataSize);
end;
{ @end $5555F0 }

{ @routine $555620 TLWChunk_LoadFromStream }
procedure TLWChunk.LoadFromStream(AStream: TStream);
var
  DataStart: Integer;
  DataSize: TU4;
begin
  with AStream do
  begin

    ReadMotorolaNumber(AStream,@DataSize,4);

    DataStart := Position;

    FSize := DataSize;

    LoadData(AStream, DataStart,DataSize);

    Position := Cardinal(DataStart) + DataSize + (Cardinal(DataStart) + DataSize) mod 2;

  end;
end;
{ @end $555620 }

{ @routine $555674 TLWChunkList_Create }
constructor TLWChunkList.Create(AOwnsItems: boolean; AOwner: TObject);
begin
  FOwnsItems := AOwnsItems;
  FOwner := AOwner;
end;
{ @end $555674 }

{ @routine $5556A4 TLWChunkList_Destroy }
destructor TLWChunkList.Destroy;
begin

  Clear;

  inherited;

end;
{ @end $5556A4 }

{ @routine $5556D0 TLWChunkList_Clear }
procedure TLWChunkList.Clear;
begin
  while Count > 0 do
    Delete(Count - 1);
  inherited;
end;
{ @end $5556D0 }

{ @routine $5556F0 TLWChunkList_Delete }
procedure TLWChunkList.Delete(Index: Integer);
begin
  if FOwnsItems then
    Items[Index].Free;
  inherited Delete(Index);
end;
{ @end $5556F0 }

{ @routine $555718 TLWChunkList_GetItem }
function TLWChunkList.GetItem(Index: Integer): TLWChunk;
begin
  result := TLWChunk(inherited Items[Index]);
end;
{ @end $555718 }

{ @routine $55572C TLWObjectFile_Create }
constructor TLWObjectFile.Create;
begin

  inherited;

end;
{ @end $55572C }

{ @routine $555764 TLWObjectFile_Destroy }
destructor TLWObjectFile.Destroy;
begin

  FreeAndNil(FChunks);

  inherited;

end;
{ @end $555764 }

{ @routine $555794 TLWObjectFile_GetChunks }
function TLWObjectFile.GetChunks: TLWChunkList;
begin

  if FChunks = nil then
    FChunks := TLWChunkList.Create(true,Self);

  result := FChunks;

end;
{ @end $555794 }

function TLWObjectFile.GetCount: Integer;
begin
  result := Chunks.Count;
end;

{ @routine $5557B4 TLWObjectFile_GetSurfaceByName }
function TLWObjectFile.GetSurfaceByName(Index: AnsiString): TLWSurf;
var
  SurfIdx: Integer;
begin
  SurfIdx := Chunks.FindChunk(FindSurfaceByName,PChar(Index),0);
  if SurfIdx <> -1 then
    result := TLWSurf(Chunks[SurfIdx])
  else
    result := nil;
end;
{ @end $5557B4 }

{ @routine $555834 TLWObjectFile_GetSurfaceByTag }
function TLWObjectFile.GetSurfaceByTag(Index: TU2): TLWSurf;
var
  TagName: AnsiString;
begin
  TagName := TagToName(Index);
  result := SurfaceByName[TagName];
end;
{ @end $555834 }

procedure TLWObjectFile.LoadFromFile(const AFilename: AnsiString);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(AFilename, fmOpenRead or fmShareDenyNone, False);
  try
    LoadFromStream(Stream);
    FFileName := AFilename;
  finally
    Stream.Free;
  end;
end;

{ @routine $55588C TLWObjectFile_LoadFromStream }
procedure TLWObjectFile.LoadFromStream(AStream: TStream);
var
  CurId: TID4;
  CurSize: LongWord;
  CurPnts, CurPols, CurItems: TLWChunkList;
begin
   CurPols:=nil;
   CurPnts:=nil;

  AStream.Read(CurId,4);

  ReadMotorolaNumber(AStream,@CurSize,4);

  if UpperCase(CurId) = 'FORM' then
  begin

    AStream.Read(CurId,4);

    if CurId <> 'LWO2' then
      raise Exception.Create('Only Version 6.0+ version objects are supported.');

  end else raise Exception.Create('Invalid magic number. Not a valid Lightwave Object');

  CurItems := Chunks;

  while AStream.Position < AStream.Size do
  begin
    AStream.Read(CurId,4);

    if (CurId = ID_PTAG) then
    begin
      CurPols.Add(TRegisteredChunkClass(GetChunkClass(CurId, TLWChunk)).Create);

      with CurPols[CurPols.Count - 1] do
      begin
        FID := CurId;
        LoadFromStream(AStream);
      end;

    end else
    if (CurId = ID_VMAP) or (CurId = ID_VMAD) then
    begin
      CurPnts.Add(TRegisteredChunkClass(GetChunkClass(CurId, TLWChunk)).Create);

      with CurPnts[CurPnts.Count - 1] do
      begin

        FID := CurId;
        LoadFromStream(AStream);

      end;
    end else

    begin

      if (CurId = ID_LAYR) or (CurId = ID_SURF) or
        (CurId = ID_TAGS) or (CurId = ID_CLIP) then CurItems := Chunks;

      CurItems.Add(TRegisteredChunkClass(GetChunkClass(CurId, TLWChunk)).Create);

      with CurItems[CurItems.Count - 1] do
      begin
        FID := CurId;
        LoadFromStream(AStream);
      end;

    end;

    if CurId = ID_LAYR then
      CurItems := TLWParentChunk(CurItems[CurItems.Count - 1]).Items
    else if CurId = ID_POLS then
      CurPols := TLWParentChunk(CurItems[CurItems.Count - 1]).Items
    else if CurId = ID_PNTS then
      CurPnts := TLWParentChunk(CurItems[CurItems.Count - 1]).Items;
  end;
  Chunks.Loaded;
end;
{ @end $55588C }

{ @routine $555C40 TLWPnts_AddPoly }
function TLWPnts.AddPoly(PntIdx, PolyIdx: Integer): Integer;
var
  i,L: Integer;
begin
  {DONE: Pnts.AddPoly}

  for i := 0 to FPntsInfo[PntIdx].npols -1 do
  begin
    if FPntsInfo[PntIdx].pols[i] = PolyIdx then
    begin
      result := i;
      Exit;
    end;
  end;

  L := Length(FPntsInfo[PntIdx].pols);
  SetLength(FPntsInfo[PntIdx].pols,L + 1);
  FPntsInfo[PntIdx].npols := L + 1;
  FPntsInfo[PntIdx].pols[L] := PolyIdx;
  result := L;
end;
{ @end $555C40 }

{ @routine $555CB4 TLWPnts_Clear }
procedure TLWPnts.Clear;
var
  i: Integer;
begin
  for i := 0 to PntsCount -1 do
    SetLength(FPntsInfo[i].pols,0);
  SetLength(FPntsInfo,0);
  SetLength(FPnts,0);
end;
{ @end $555CB4 }

{ @routine $555D20 TLWPnts_GetPntsCount }
function TLWPnts.GetPntsCount: LongWord;
begin
  result := Length(FPnts);
end;
{ @end $555D20 }

{ @routine $555D2C TLWPnts_GetID }
class function TLWPnts.GetID: TID4;
begin
  result := ID_PNTS;
end;
{ @end $555D2C }

function TLWPnts.GetVMap(VMapID: TID4; out VMap: TLWVMap): Boolean;
var
  i: Integer;
begin
  result := false;
  for i := 0 to Items.Count - 1 do
  begin
    if (Items[i] is TLWVMap) and (TLWVMap(Items[i]).VMapType = VMapID) then
    begin

      result := true;
      VMap := TLWVMap(Items[i]);
      Exit;
    end;

  end;

end;

{ @routine $555D3C TLWPnts_LoadData }
procedure TLWPnts.LoadData(AStream: TStream; DataStart, DataSize: LongWord);
begin
  SetLength(FPnts,DataSize div 12); // allocate storage for DataSize div 12 points
  SetLength(FPntsInfo,DataSize div 12); // Point info
  ReadMotorolaNumber(AStream,@FPnts[0],4,DataSize div 4); // read the point data
end;
{ @end $555D3C }

{ @routine $555DA4 TLWPols_CalcPolsNormals }
procedure TLWPols.CalcPolsNormals;
var
  i,j,PolyIdx: Integer;
  Pnts: TLWPnts;
begin
  if IndiceCount = 0 then Exit;

  with ParentChunk as TLWLayr do
    Pnts := TLWPnts(Items[Items.FindChunk(FindChunkById,@ID_PNTS,0)]);

  for PolyIdx := 0 to FPolsCount - 1 do
  begin
    {DONE: call Pnts.AddPoly}
    i := PolsByIndex[PolyIdx];

    with Pnts do
    begin

      for j := 1 to Indices[i] do
        AddPoly(Indices[i + j],PolyIdx);

      SetLength(FPolsInfo[PolyIdx].vnorms,Indices[i]);

      if Indices[PolyIdx]>2 then
        FPolsInfo[PolyIdx].norm:=CalcPlaneNormal(Pnts[Indices[i+1]],Pnts[Indices[i+2]],Pnts[Indices[i+3]])
      else
        FPolsInfo[PolyIdx].norm := VecNorm(Pnts[Indices[i+1]]);
    end;
  end;
end;
{ @end $555DA4 }

{ @routine $555F50 TLWPols_Clear }
procedure TLWPols.Clear;
var
  i: Integer;
begin
  for i := 0 to FPolsCount-1 do
    SetLength(FPolsInfo[i].vnorms,0);
  SetLength(FPolsInfo,0);
  SetLength(FPols,0);
end;
{ @end $555F50 }

{ @routine $555FB8 TLWPols_GetPolsByIndex }
function TLWPols.GetPolsByIndex(Index: TU2): Integer;
var
  i, cnt: Cardinal;
begin
  result := -1;
  i := 0;
  cnt := 0;

  if Index = 0 then
  begin
    result := 0;
    Exit;
  end;

  while (i < IndiceCount - 1) and (cnt <> Index) do
  begin
    Inc(i,Indices[i]+1);
    Inc(cnt);
  end;
  if cnt = Index then
    result := i;
end;
{ @end $555FB8 }

{ @routine $556010 TLWPols_GetID }
class function TLWPols.GetID: TID4;
begin
  result := ID_POLS;
end;
{ @end $556010 }

{ @routine $556020 TLWPols_GetIndiceCount }
function TLWPols.GetIndiceCount: TU4;
begin
  result := Length(FPols);
end;
{ @end $556020 }

{ @routine $55602C TLWPols_GetIndice }
function TLWPols.GetIndice(Index: Integer): TU2;
begin
  result := FPols[Index];
end;
{ @end $55602C }

{ @routine $556034 TLWPols_GetPolsCount }
function TLWPols.GetPolsCount: Integer;
begin
  result := FPolsCount;
end;
{ @end $556034 }

{ @routine $556038 TLWPols_LoadData }
procedure TLWPols.LoadData(AStream: TStream; DataStart, DataSize: LongWord);
var
  EndPos: Integer;
  Idx: TU4;
  TmpU2: TU2;
begin

  Idx := 0;
  EndPos := DataStart + DataSize;

  with AStream do
  begin

    Read(FPolsType,4);

    SetLength(FPols,(DataSize - 4) div 2);

    while Position < EndPos do
    begin

      ReadMotorolaNumber(AStream,@FPols[Idx],2);
      TmpU2 := FPols[Idx] and POLS_VCOUNT_MASK;

      ReadVXAsU2(AStream,@FPols[Idx + 1],TmpU2);
      Inc(Idx,FPols[Idx] + 1);
      Inc(FPolsCount);
    end;

    if (Idx + 1) < Cardinal(Length(FPols)) then
      SetLength(FPols,Idx + 1);

  end;

  SetLength(FPolsInfo,FPolsCount);

  CalcPolsNormals;

end;
{ @end $556038 }

{ @routine $556138 TLWVMap_Clear }
procedure TLWVMap.Clear;
var
  i: Integer;
begin
  for i := 0 to Length(FValues) - 1 do
    SetLength(FValues[i].values,0);

  SetLength(FValues,0);
end;
{ @end $556138 }

{ @routine $55618C TLWVMap_GetID }
class function TLWVMap.GetID: TID4;
begin

  result := ID_VMAP;

end;
{ @end $55618C }

{ @routine $55619C TLWVMap_GetValue }
function TLWVMap.GetValue(Index: TU2): TLWVertexMap;
begin

  result := FValues[Index];

end;
{ @end $55619C }

{ @routine $5561C0 TLWVMap_GetValueCount }
function TLWVMap.GetValueCount: Integer;
begin
  result := Length(FValues);
end;
{ @end $5561C0 }

{ @routine $5561CC TLWVMap_LoadData }
procedure TLWVMap.LoadData(AStream: TStream; DataStart, DataSize: LongWord);
var
  Idx: TU4;
begin
  Idx := 0;

  with AStream do
  begin

    Read(FVMapType,4);
    ReadMotorolaNumber(AStream,@FDimensions,2);

    ReadS0(AStream,FName);

    if FDimensions > 0 then
    begin

      while Cardinal(Position) < (DataStart + DataSize) do
      begin
        SetLength(FValues,Length(FValues) + 1);

        ReadVXAsU2(AStream,@FValues[Idx].vert,1);
        SetLength(FValues[Idx].values,Dimensions * 4);
        ReadMotorolaNumber(AStream,@FValues[Idx].values[0],4,Dimensions);

        Inc(Idx);
      end;

    end;

  end;
end;
{ @end $5561CC }

{ @routine $5562B0 TLWTags_Destroy }
destructor TLWTags.Destroy;
begin
  inherited;
end;
{ @end $5562B0 }

{ @routine $5562D8 TLWTags_Clear }
procedure TLWTags.Clear;
begin
  FreeAndNil(FTags);
end;
{ @end $5562D8 }

{ @routine $5562E4 TLWTags_GetId }
class function TLWTags.GetId: TID4;
begin
  result := ID_TAGS;
end;
{ @end $5562E4 }

{ @routine $5562F4 TLWTags_GetTags }
function TLWTags.GetTags: TStrings;
begin
  if FTags = nil then
    FTags := TStringList.Create;
  result := FTags;
end;
{ @end $5562F4 }

{ @routine $556314 TLWTags_LoadData }
procedure TLWTags.LoadData(AStream: TStream; DataStart, DataSize: LongWord);
var
  EndPos: TU4;
  TmpStr: AnsiString;
begin
  EndPos := DataStart + DataSize;
  while Cardinal(AStream.Position) < Cardinal(EndPos) do
  begin
    ReadS0(AStream,TmpStr);
    Tags.Add(TmpStr);
    TmpStr := '';
  end;
end;
{ @end $556314 }

{ @routine $556390 TLWTags_TagToName }
function TLWTags.TagToName(Tag: TU2): AnsiString;
begin
  result := Tags[Tag];
end;
{ @end $556390 }

{ @routine $5563B0 TLWSubChunk_LoadFromStream }
procedure TLWSubChunk.LoadFromStream(AStream: TStream);
var
  DataStart: Integer;
  DataSize: TU2;
begin

  with AStream do
  begin

    ReadMotorolaNumber(AStream,@DataSize,2);

    DataStart := Position;

    FSize := DataSize;

    LoadData(AStream,DataStart,DataSize);

    Position := DataStart + DataSize + (DataStart + DataSize) mod 2;

  end;

end;
{ @end $5563B0 }

{ @routine $556410 TLWLayr_Destroy }
destructor TLWLayr.Destroy;
begin
  inherited;
end;
{ @end $556410 }

{ @routine $556438 TLWLayr_GetId }
class function TLWLayr.GetId: TID4;
begin
  result := ID_LAYR;
end;
{ @end $556438 }

{ @routine $556448 TLWLayr_LoadData }
procedure TLWLayr.LoadData(AStream: TStream; DataStart, DataSize: LongWord);
begin

  ReadMotorolaNumber(AStream,@FNumber,2);
  ReadMotorolaNumber(AStream,@FFlags,2);
  ReadMotorolaNumber(AStream,@FPivot,4,3);
  ReadS0(AStream,FName);

   if ((DataStart + DataSize) - Cardinal(AStream.Position)) > 2 then
      ReadMotorolaNumber(AStream,@FParent,2);
end;
{ @end $556448 }

{ @routine $5564C4 TLWSurf_Destroy }
destructor TLWSurf.Destroy;
begin
  inherited;
end;
{ @end $5564C4 }

{ @routine $5564EC TLWSurf_GetId }
class function TLWSurf.GetId: TID4;
begin
  result := ID_SURF;
end;
{ @end $5564EC }

{ @routine $5564FC TLWSurf_GetParamAddr }
function TLWSurf.GetParamAddr(Param: TID4): Pointer;
var
  Idx: Integer;
begin
  result:=inherited GetParamAddr(Param);

  if (result=nil) and (Source<>'') then
  begin
    Idx:=RootChunks.FindChunk(FindSurfaceByName,@Param,0);

    if Idx<>-1 then
      result:=TLWSurf(RootChunks[Idx]).ParamAddr[Param];
  end;
end;
{ @end $5564FC }

{ @routine $556558 TLWSurf_GetSurfId }
function TLWSurf.GetSurfId: Integer;
var
  c, SurfIdx: Integer;
begin
  c := 0;
  SurfIdx := Owner.FindChunk(FindChunkById,@ID_SURF);

  while (SurfIdx <> -1) and (Owner[SurfIdx] <> Self) do
  begin
    SurfIdx := Owner.FindChunk(FindChunkById,@ID_SURF,SurfIdx + 1);
    Inc(c);
  end;
  result := c;
end;
{ @end $556558 }

{ @routine $5565A8 TLWSurf_LoadData }
procedure TLWSurf.LoadData(AStream: TStream; DataStart, DataSize: LongWord);
var
  CurId: TID4;
begin

  ReadS0(AStream,FName);

  ReadS0(AStream,FSource);

  while Cardinal(AStream.Position) < (DataStart + DataSize) do
  begin

    AStream.Read(CurId,4);

    Items.Add(TRegisteredChunkClass(GetChunkClass(CurId, TLWSubChunk)).Create);

    with Items[Items.Count - 1] do
    begin

      FID:=CurId;
      LoadFromStream(AStream);

    end;

  end;

end;
{ @end $5565A8 }

constructor TLWPTag.Create;
begin
  inherited;
end;

{ @routine $556650 TLWPTag_AddTag }
function TLWPTag.AddTag(Value: TU2): Integer;
var
  i, L: Integer;
begin
  result := -1;
  L := Length(FTags);

  for i := 0 to L - 1 do
    if Value = FTags[i] then
    begin
      result := i;
      Exit;
    end;

  if result = -1 then
  begin

    SetLength(FTags,L + 1);
    FTags[L] := Value;
    result := L;

  end;

end;
{ @end $556650 }

{ @routine $5566B8 TLWPTag_Clear }
procedure TLWPTag.Clear;
begin
  SetLength(FTagMaps,0);
  SetLength(FTags,0);
end;
{ @end $5566B8 }

{ @routine $556734 TLWPTag_GetPolsByTag }
function TLWPTag.GetPolsByTag(Tag: TU2; var PolyIndices: TU2DynArray): Integer;
var
  i: Integer;

  // @nested $5566F0 AddPoly
  procedure AddPoly(Value: TU2); // @addr $5566F0
  var
    L: Integer;

  begin

    L := Length(PolyIndices);
    SetLength(PolyIndices,L+1);
    PolyIndices[L] := Value;

  end;

begin

  for i := 0 to TagMapCount -1 do

    if TagMaps[i].tag = Tag then

      AddPoly(TagMaps[i].poly);

  result := Length(PolyIndices);

end;
{ @end $556734 }

{ @routine $556790 TLWPTag_GetId }
class function TLWPTag.GetId: TID4;
begin
  result := ID_PTAG;
end;
{ @end $556790 }

{ @routine $5567A0 TLWPTag_GetTag }
function TLWPTag.GetTag(Index: Integer): TU2;
begin
  ValidateTagInfo;
  result := FTags[Index];
end;
{ @end $5567A0 }

{ @routine $5567B8 TLWPTag_GetTagCount }
function TLWPTag.GetTagCount: Integer;
begin
  ValidateTagInfo;
  result := Length(FTags);
end;
{ @end $5567B8 }

{ @routine $5567CC TLWPTag_GetTagMapCount }
function TLWPTag.GetTagMapCount: Integer;
begin
  result := Length(FTagMaps) div 2;
end;
{ @end $5567CC }

{ @routine $5567E0 TLWPTag_GetTagMaps }
function TLWPTag.GetTagMaps(Index: Integer): TLWPolyTagMap;
begin
  result := PLWPolyTagMap(@FTagMaps[Index * 2])^;
end;
{ @end $5567E0 }

{ @routine $5567F4 TLWPTag_LoadData }
procedure TLWPTag.LoadData(AStream: TStream; DataStart, DataSize: LongWord);
var
  Idx: Integer;
begin

  Idx := 0;

  with AStream do
  begin
    Read(FMapType,4);

    SetLength(FTagMaps,(DataSize - 4) div 2);

    while Cardinal(Position) < (DataStart + DataSize) do
    begin
      ReadVXAsU2(AStream, @FTagMaps[Idx]);
      ReadMotorolaNumber(AStream,@FTagMaps[Idx + 1],2);
      Inc(Idx, 2);
    end;

    if (Idx + 1) < Length(FTagMaps) then
      SetLength(FTagMaps,Idx + 1);

  end;

end;
{ @end $5567F4 }

{ @routine $5568B4 TLWPTag_ValidateTagInfo }
procedure TLWPTag.ValidateTagInfo;
var
  i: Integer;

begin

  if Length(FTags) > 0 then Exit;

  for i := 0 to TagMapCount -1 do
    AddTag(TagMaps[i].tag);

end;
{ @end $5568B4 }

{ @routine $5568F4 TLWParentChunk_Clear }
procedure TLWParentChunk.Clear;
begin
  FreeAndNil(FItems);
  inherited;
end;
{ @end $5568F4 }

{ @routine $556908 TLWParentChunk_GetFloatParam }
function TLWParentChunk.GetFloatParam(Param: TID4): Single;
var
  pdata: Pointer;
begin
  pdata:=ParamAddr[Param];
  if pdata <> nil then
  begin

    result:=PF4(pdata)^;
    ReverseByteOrder(@result,4);

  end else

    result:=0.0;
end;
{ @end $556908 }

{ @routine $556944 TLWParentChunk_GetItems }
function TLWParentChunk.GetItems: TLWChunkList;
begin
  if FItems = nil then
    FItems := TLWChunkList.Create(true,Self);
  result := FItems;
end;
{ @end $556944 }

function TLWParentChunk.GetLongParam(Param: TID4): LongWord;
var
  pdata: Pointer;
begin
  pdata:=ParamAddr[Param];
  if pdata <> nil then
  begin

    result:=PU4(pdata)^;
    ReverseByteOrder(@result,4);

  end else

    result:=0;
end;

{ @routine $556964 TLWParentChunk_GetParamAddr }
function TLWParentChunk.GetParamAddr(Param: TID4): Pointer;
var
  Idx: Integer;
begin

  result := nil;

  Idx := Items.FindChunk(FindChunkById,@Param,0);
  if Idx <> -1 then
    result := Items[Idx].Data;
end;
{ @end $556964 }

function TLWPols.GetPolsByPntIdx(VertIdx: TU2; var VertPolys: TU2DynArray): Integer;
var
  i,j,L: Integer;
begin
   L:=0;

  if Length(VertPolys) >0 then
    SetLength(VertPolys,0);

  for i := 0 to PolsCount -1 do
  begin

    for j := 1 to Indices[PolsByIndex[i]] do
    begin

      if Indices[PolsByIndex[i] + j] = VertIdx then
      begin

        L := Length(VertPolys);
        SetLength(VertPolys, L + 1);
        VertPolys[L] := i;

      end;

    end;

  end;

  result := L;

end;

{ @routine $5569A8 TLWChunkList_Add }
function TLWChunkList.Add(AChunk: TLWChunk): Integer;
begin
  if (FOwner<>nil) and (FOwner is TLWParentChunk) then
    AChunk.FParentChunk := TLWParentChunk(FOwner);

  AChunk.FOwner := self;
  result := inherited Add(AChunk);
end;
{ @end $5569A8 }

{ @routine $5569DC TLWPols_CalcPntsNormals }
procedure TLWPols.CalcPntsNormals;
var
  i,j,k,PntIdx,PolyIdx,SurfIdx: Integer;
  Pnts: TLWPnts;

  TmpAddr: Pointer;
  sman: TF4;
begin
  {Todo: CalcPntsNormals}

  if IndiceCount = 0 then Exit;

  with ParentChunk as TLWLayr do
    Pnts := TLWPnts(Items[Items.FindChunk(FindChunkById,@ID_PNTS,0)]);

  for PolyIdx := 0 to PolsCount-1 do
  begin
    i := PolsByIndex[PolyIdx];

    SurfIdx := RootChunks.FindChunk(FindSurfaceByTag,@FPolsInfo[PolyIdx].surfid);

    TmpAddr := TLWSurf(RootChunks[SurfIdx]).ParamAddr[ID_SMAN];

    if TmpAddr <> nil then
    begin
      sman := PF4(TmpAddr)^;
      ReverseByteOrder(@sman,4);
    end else
      sman := 0;

    for j := 1 to Indices[i] do
    begin

      FPolsInfo[PolyIdx].vnorms[j-1] := FPolsInfo[PolyIdx].norm;

      if sman <= 0 then continue;

      PntIdx := Indices[i + j];

      for k := 0 to Pnts.PntsInfo[PntIdx].npols -1 do
      begin
        if Pnts.PntsInfo[PntIdx].pols[k] = PolyIdx then continue;

        if ArcCos(VecDot(FPolsInfo[PolyIdx].norm,FPolsInfo[Pnts.PntsInfo[PntIdx].pols[k]].norm)) > sman then continue;

        FPolsInfo[PolyIdx].vnorms[j-1]:=VecAdd(FPolsInfo[PolyIdx].vnorms[j-1],FPolsInfo[Pnts.PntsInfo[PntIdx].pols[k]].norm);
      end;

      FPolsInfo[PolyIdx].vnorms[j-1]:=VecNorm(FPolsInfo[PolyIdx].vnorms[j-1]);

    end;
  end;
end;
{ @end $5569DC }

{ @routine $556C58 TLWChunk_GetRootChunks }
function TLWChunk.GetRootChunks: TLWChunkList;
var
  Parent: TLWParentChunk;
begin
  result := nil;
  if (FParentChunk = nil) then
  begin

    if (FOwner is TLWChunkList) then
    begin
      result := FOwner;
      Exit;
    end;

  end else
  begin
    Parent := FParentChunk;
    while not(Parent.ParentChunk = nil) do
      Parent := Parent.ParentChunk;
    result := Parent.Owner;
  end;
end;
{ @end $556C58 }

{ @routine $556C80 TLWChunkList_FindChunk }
function TLWChunkList.FindChunk(ChunkFind: TLWChunkFind; Criteria: Pointer; StartIndex: Integer): Integer;
var
  Found: boolean;
begin
  Found := false;
  result := -1;
  while (StartIndex < Count) and (not Found) do
  begin
    ChunkFind(Items[StartIndex],Criteria,Found);
    if Found then
    begin
      result := StartIndex;
      Exit;
    end;
    Inc(StartIndex);
  end;
end;
{ @end $556C80 }

function TLWChunk.GetIndex: Integer;
begin
  result := Owner.IndexOf(Self);
end;

{ @routine $556CD4 TLWChunk_Loaded }
procedure TLWChunk.Loaded;
begin

end;
{ @end $556CD4 }

{ @routine $556CD8 TLWChunkList_Loaded }
procedure TLWChunkList.Loaded;
var
  i: Integer;
begin
  for i := 0 to Count-1 do
  begin
    Items[i].Loaded;
  end;
end;
{ @end $556CD8 }

{ @routine $556D00 TLWParentChunk_GetVec3Param }
function TLWParentChunk.GetVec3Param(Param: TID4): TVec12;
var
  pdata: Pointer;
begin
  pdata:=ParamAddr[Param];
  if pdata <> nil then
  begin

    result:=PVec12(pdata)^;
    ReverseByteOrder(@result,4,3);

  end else
  begin

    result[0]:=0;
    result[1]:=1;
    result[2]:=2;

  end;
end;
{ @end $556D00 }

{ @routine $556D4C TLWParentChunk_GetVXParam }
function TLWParentChunk.GetVXParam(Param: TID4): Word;
var
  pdata: Pointer;
begin
  pdata:=ParamAddr[Param];
  if pdata <> nil then

    result:=ValueOfVX(pdata)

  else

    result:=0;

end;
{ @end $556D4C }

{ @routine $556D70 TLWParentChunk_GetWordParam }
function TLWParentChunk.GetWordParam(Param: TID4): Word;
var
  pdata: Pointer;
begin
  pdata:=ParamAddr[Param];
  if pdata <> nil then
  begin

    result:=PU4(pdata)^;
    ReverseByteOrder(@result,2);

  end else

    result:=0;
end;
{ @end $556D70 }

{ @routine $556DB0 TLWParentChunk_Loaded }
procedure TLWParentChunk.Loaded;
begin
  Items.Loaded;
end;
{ @end $556DB0 }

{ @routine $556DC4 TLWPols_Loaded }
procedure TLWPols.Loaded;
begin
  inherited;
  CalcPntsNormals;
end;
{ @end $556DC4 }

{ @routine $556DD8 TLWObjectFile_TagToName }
function TLWObjectFile.TagToName(Tag: TU2): AnsiString;
var
  TagsIdx: Integer;
begin
  TagsIdx := Chunks.FindChunk(FindChunkById,@ID_TAGS);
  if TagsIdx <> -1 then
    result := TLWTags(Chunks[TagsIdx]).TagToName(Tag);
end;
{ @end $556DD8 }

{ @routine $556E20 TLWClip_GetId }
class function TLWClip.GetId: TID4;
begin
  result := ID_CLIP;
end;
{ @end $556E20 }

{ @routine $556E30 TLWClip_LoadData }
procedure TLWClip.LoadData(AStream: TStream; DataStart,
  DataSize: LongWord);
var
  CurId: TID4;
begin
  ReadMotorolaNumber(AStream,@FClipIndex,4);
  while Cardinal(AStream.Position) < (DataStart + DataSize) do
  begin

    AStream.Read(CurId,4);

    Items.Add(TRegisteredChunkClass(GetChunkClass(CurId, TLWSubChunk)).Create);

    with Items[Items.Count - 1] do
    begin

      FID:=CurId;
      LoadFromStream(AStream);

    end;

  end;

end;
{ @end $556E30 }

{ @routine $556EC8 TLWContentDir_Destroy }
destructor TLWContentDir.Destroy;
begin
  FreeAndNil(FSubDirs);
  inherited;
end;
{ @end $556EC8 }

{ @routine $556EF8 TLWContentDir_FindContent }
function TLWContentDir.FindContent(AFilename: AnsiString): AnsiString;
var
  i: Integer;
begin

  if not FileStreamExists(AFilename) then
  begin

    result := ExtractFileName(AFilename);

    if not FileStreamExists(result) then
    begin

      for i := 0 to SubDirs.Count - 1 do
      begin

        if FileStreamExists(Root+'\'+SubDirs[i]+'\'+result) then
        begin
          result:=Root+'\'+SubDirs[i]+'\'+result;
          Exit;
        end;

      end;
      result := '';

    end;

  end;
end;
{ @end $556EF8 }

{ @routine $557030 TLWContentDir_GetSubDirs }
function TLWContentDir.GetSubDirs: TStrings;
begin
  if FSubDirs = nil then
   FSubDirs := TStringList.Create;
  result := FSubDirs;
end;
{ @end $557030 }

procedure TLWContentDir.SetRoot(const Value: AnsiString);
begin
  FRoot := Value;
end;

procedure TLWContentDir.SetSubDirs(const Value: TStrings);
begin
  SubDirs.Assign(Value);
end;

initialization
  RegisterChunkClass(TLWPnts);
  RegisterChunkClass(TLWPols);
  RegisterChunkClass(TLWVMap);
  RegisterChunkClass(TLWTags);
  RegisterChunkClass(TLWPTag);
  RegisterChunkClass(TLWSurf);
  RegisterChunkClass(TLWLayr);
  RegisterChunkClass(TLWClip);

finalization
  FreeAndNil(ChunkClasses);
  FreeAndNil(ContentDir);

end.
