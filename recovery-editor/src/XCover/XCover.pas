unit XCover;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWVectorTypes, OSWPersistentClasses, OSWVectorLists, OSWSerializer, OSWTexture, OSWVectorFileObjects;

type
  TXLODData = class;
  TXLODDataList = class;
  TXCoverMesh = class;
  TXCoverMeshLibrary = class;
  TXCoverObj = class;
  TXCoverObjLibrary = class;
  TXCoverLibrary = class;
  TXCoverManager = class;

  { InstanceSize 28 }
  TXLODData = class(TObject)
  public
    FDMin: Single; // +4
    FDMax: Single; // +8
    FDMinSquared: Single; // +C
    FDMaxSquared: Single; // +10
    FIndex: Integer; // +14
    FFile: string; // +18
    procedure SetDMin(Value: Single); // @00589420
    procedure SetDMax(Value: Single); // @0058943C
    property DMax: Single read FDMax write SetDMax;
    property DMaxSquared: Single read FDMaxSquared write FDMaxSquared; // ?
    property DMin: Single read FDMin write SetDMin;
    property DMinSquared: Single read FDMinSquared write FDMinSquared; // ?
    property Index: Integer read FIndex write FIndex; // ?
  end;

  { InstanceSize 8 }
  TXLODDataList = class(TObject)
  public
    FItems: TPersistentObjectList; // +4
    constructor Create;
    destructor Destroy; overload; override; // @0058949C
    function Add: TXLODData; // @005894D4
    procedure Delete(Index: Integer);
    function Insert(Index: Integer): TXLODData;
    function Remove(ALODData: TXLODData): Integer;
    function Count: Integer; // @00589514
    procedure Clear; // @0058951C
    function IndexOf(ALODDataList: TXLODDataList): Integer; overload;
    function IndexOf(Value: Single): Integer; overload;
    function Get(Index: Integer): TXLODData; // @00589528
    property Items[Index: Integer]: TXLODData read Get; default;
  end;

  { InstanceSize 308 }
  TXCoverMesh = class(TOSWBaseMesh)
  public
    FLibrary: TXCoverMeshLibrary; // +E0
    FLODList: TXLODDataList; // +E4
    FHandles: TPersistentObjectList; // +E8
    FMeshIndex: Integer; // +EC
    FDMax: Single; // +F0
    FDMaxSquared: Single; // +F4
    FFadeScale: Boolean; // +F8
    FFadeDMin: Single; // +FC
    FFadeDMinSquared: Single; // +100
    FFadePower: Single; // +104
    FFadeMaxScaleX: Single; // +108
    FFadeMinScaleX: Single; // +10C
    FFadeMaxScaleY: Single; // +110
    FFadeMinScaleY: Single; // +114
    FFadeMaxScaleZ: Single; // +118
    FFadeMinScaleZ: Single; // +11C
    FWavingFreq: Single; // +120
    FWavingAmp: Single; // +124
    Translate: TAffineVector; // +128
    function GetHandle(const AValue: TRenderContextInfo): Cardinal; override; // @0058953C
    procedure DestroyHandle; override; // @00589690
    procedure SetDMax(Value: Single); // @005896F0
    procedure SetFadeDMin(Value: Single); // @00589714
    constructor Create(AOwner: TComponent); override; // @00589738
    destructor Destroy; override; // @00589840
    procedure BuildList(var rci: TRenderContextInfo); override; // @00589884
    procedure DoRender(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override; // @005898C4
    procedure FromParserStruct(Node: TOSWParserStruct); // @00589920
    procedure ToParserStruct(AParserStruct: TOSWParserStruct);
    function LODIndexByDistance2(DistSquared: Single): Integer; // @00589DC8
    procedure DoRenderMesh(const AValue: TRenderContextInfo; const V, V2, V3, V4: TVector);
    procedure DoRenderMeshPool(const Pos, Dir, Up: TVector); overload; // @00589E1C
    procedure DoRenderMeshPool(const Pos, Dir, Up: TVector; DistSquared: Single); overload; // @00589F8C
    procedure DoRenderMeshPoolWaved(const Pos, Dir, Up: TVector); overload; // @0058A1C8
    procedure DoRenderMeshPoolWaved(const Pos, Dir, Up: TVector; DistSquared: Single); overload; // @0058A3A0
    function TriangleCount: Integer; // @0058A648
    property DMax: Single read FDMax write SetDMax;
    property DMaxSquared: Single read FDMaxSquared write FDMaxSquared; // ?
    property FadeDMin: Single read FFadeDMin write SetFadeDMin;
    property FadeDMinSquared: Single read FFadeDMinSquared write FFadeDMinSquared; // ?
    property FadeMaxScaleX: Single read FFadeMaxScaleX write FFadeMaxScaleX; // ?
    property FadeMaxScaleY: Single read FFadeMaxScaleY write FFadeMaxScaleY; // ?
    property FadeMaxScaleZ: Single read FFadeMaxScaleZ write FFadeMaxScaleZ; // ?
    property FadeMinScaleX: Single read FFadeMinScaleX write FFadeMinScaleX; // ?
    property FadeMinScaleY: Single read FFadeMinScaleY write FFadeMinScaleY; // ?
    property FadeMinScaleZ: Single read FFadeMinScaleZ write FFadeMinScaleZ; // ?
    property FadePower: Single read FFadePower write FFadePower; // ?
    property FadeScale: Boolean read FFadeScale write FFadeScale; // ?
    property Handles: TPersistentObjectList read FHandles write FHandles; // ?
    property LODList: TXLODDataList read FLODList write FLODList; // ?
    property MeshIndex: Integer read FMeshIndex write FMeshIndex; // ?
    property WavingAmp: Single read FWavingAmp write FWavingAmp; // ?
    property WavingFreq: Single read FWavingFreq write FWavingFreq; // ?
  end;

  { InstanceSize 20 }
  TXCoverMeshLibrary = class(TObject)
  public
    FItems: TPersistentObjectList; // +4
    F8: Single; // +8
    RenderMeshCount: Integer; // +C
    RenderTrisCount: Integer; // +10
    constructor Create; // @0058A688
    destructor Destroy; override; // @0058A6DC
    function Add: TXCoverMesh; // @0058A714
    procedure Delete(Index: Integer);
    function Insert(Index: Integer): TXCoverMesh;
    function Remove(ACoverMesh: TXCoverMesh): Integer;
    function Count: Integer;
    procedure Clear; // @0058A748
    function IndexOf(ACoverMesh: TXCoverMesh): Integer;
    function Get(Index: Integer): TXCoverMesh; // @0058A754
    procedure FromParserStruct(AParserStruct: TOSWParserStruct); // @0058A768
    procedure ToParserStruct(AParserStruct: TOSWParserStruct);
    property Items[Index: Integer]: TXCoverMesh read Get; default;
  end;

  { InstanceSize 56 }
  TXCoverObj = class(TObject)
  public
    MeshIndices: TIntegerList; // +4
    MeshFreqs: TSingleList; // +8
    MaterialIndices: TIntegerList; // +C
    MaxFreq: Single; // +10
    AverageFreq: Single; // +14
    MinFreq: Single; // +18
    LerpPower: Single; // +1C
    Depth: Single; // +20
    AverageDist: Single; // +24
    Rand: Single; // +28
    Season: Integer; // +2C
    NumCells: Integer; // +30
    F34: Single; // +34
    destructor Destroy; override; // @0058A870
    constructor Create; // @0058A7D4
    procedure FromParserStruct(Node: TOSWParserStruct); // @0058A8B0
    procedure ToParserStruct(AParserStruct: TOSWParserStruct);
  end;

  { InstanceSize 8 }
  TXCoverObjLibrary = class(TObject)
  public
    FItems: TPersistentObjectList; // +4
    constructor Create;
    destructor Destroy; overload; override; // @0058ABDC
    function Add: TXCoverObj; // @0058AC14
    procedure Delete(Index: Integer);
    function Insert(Index: Integer): TXCoverObj;
    function Remove(ACoverObj: TXCoverObj): Integer;
    function Count: Integer; // @0058AC38
    procedure Clear; // @0058AC40
    function IndexOf(ACoverObj: TXCoverObj): Integer;
    function Get(Index: Integer): TXCoverObj; // @0058AC4C
    procedure FromParserStruct(Node: TOSWParserStruct); // @0058AC60
    procedure ToParserStruct(AParserStruct: TOSWParserStruct);
    property Items[Index: Integer]: TXCoverObj read Get; default;
  end;

  { InstanceSize 8 }
  TXCoverLibrary = class(TObject)
  public
    FItems: TPersistentObjectList; // +4
    constructor Create;
    destructor Destroy; overload; override; // @0058AD10
    function Add: TXCoverObjLibrary; // @0058AD48
    procedure Delete(Index: Integer);
    function Insert(Index: Integer): TXCoverObjLibrary;
    function Remove(ACoverObjLibrary: TXCoverObjLibrary): Integer;
    function Count: Integer; // @0058AD6C
    procedure Clear; // @0058AD74
    function IndexOf(ACoverObjLibrary: TXCoverObjLibrary): Integer;
    function Get(Index: Integer): TXCoverObjLibrary; // @0058AD80
    procedure FromParserStruct(Node: TOSWParserStruct); // @0058AD94
    procedure ToParserStruct(AParserStruct: TOSWParserStruct);
    property Items[Index: Integer]: TXCoverObjLibrary read Get; default;
  end;

  { InstanceSize 172 }
  TXCoverManager = class(TObject)
  public
    Materials: TOSWMaterialLibrary; // +4
    FMatLibFile: string; // +8
    FDepthMax: Single; // +C
    DepthMaxSquared: Single; // +10
    Covers: TXCoverLibrary; // +14
    Meshes: TXCoverMeshLibrary; // +18
    Member0002: TOSWLibMaterial; // +1C
    Member0705: TVector; // +20
    Member0706: TVector; // +30
    Member0707: TVector; // +40
    Member0710: TVector; // +50
    Member0019: TVector; // +60
    Member0020: TVector; // +70
    Member0021: TVector; // +80
    Member0023: TVector; // +90
    FTwoSideLightLerp: Boolean; // +A0
    Member1231: Single; // +A4
    FAdvanceMode: Boolean; // +A8
    function IsMeshPooled: Boolean;
    procedure BeginMeshPoolRender(var rci: TRenderContextInfo); // @0058AE00
    procedure EndMeshPoolRender(var rci: TRenderContextInfo); // @0058B00C
    procedure SetDepthMax(P0: Single); // @0058B0D4
    destructor Destroy; override; // @0058B17C
    constructor Create; // @0058B0F0
    procedure SaveToTextFile(const S: string);
    procedure LoadFromTextFile(const FileName: string); // @0058B1BC
    procedure FromParserStruct(Node: TOSWParserStruct); // @0058B214
    procedure ToParserStruct(AParserStruct: TOSWParserStruct);
    property AdvanceMode: Boolean read FAdvanceMode write FAdvanceMode; // ?
    property DepthMax: Single read FDepthMax write SetDepthMax;
    property MatLibFile: string read FMatLibFile write FMatLibFile; // ?
    property TwoSideLightLerp: Boolean read FTwoSideLightLerp write FTwoSideLightLerp; // ?
  end;


implementation

procedure TXLODData.SetDMin(Value: Single); {@00589420}
begin
end;

procedure TXLODData.SetDMax(Value: Single); {@0058943C}
begin
end;

constructor TXLODDataList.Create;
begin
end;

destructor TXLODDataList.Destroy; {@0058949C}
begin
end;

function TXLODDataList.Add: TXLODData; {@005894D4}
begin
end;

procedure TXLODDataList.Delete(Index: Integer);
begin
end;

function TXLODDataList.Insert(Index: Integer): TXLODData;
begin
end;

function TXLODDataList.Remove(ALODData: TXLODData): Integer;
begin
end;

function TXLODDataList.Count: Integer; {@00589514}
begin
end;

procedure TXLODDataList.Clear; {@0058951C}
begin
end;

function TXLODDataList.IndexOf(ALODDataList: TXLODDataList): Integer;
begin
end;

function TXLODDataList.IndexOf(Value: Single): Integer;
begin
end;

function TXLODDataList.Get(Index: Integer): TXLODData; {@00589528}
begin
end;

function TXCoverMesh.GetHandle(const AValue: TRenderContextInfo): Cardinal; {@0058953C}
begin
end;

procedure TXCoverMesh.DestroyHandle; {@00589690}
begin
end;

procedure TXCoverMesh.SetDMax(Value: Single); {@005896F0}
begin
end;

procedure TXCoverMesh.SetFadeDMin(Value: Single); {@00589714}
begin
end;

constructor TXCoverMesh.Create(AOwner: TComponent); {@00589738}
begin
end;

destructor TXCoverMesh.Destroy; {@00589840}
begin
end;

procedure TXCoverMesh.BuildList(var rci: TRenderContextInfo); {@00589884}
begin
end;

procedure TXCoverMesh.DoRender(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); {@005898C4}
begin
end;

procedure TXCoverMesh.FromParserStruct(Node: TOSWParserStruct); {@00589920}
begin
end;

procedure TXCoverMesh.ToParserStruct(AParserStruct: TOSWParserStruct);
begin
end;

function TXCoverMesh.LODIndexByDistance2(DistSquared: Single): Integer; {@00589DC8}
begin
end;

procedure TXCoverMesh.DoRenderMesh(const AValue: TRenderContextInfo; const V, V2, V3, V4: TVector);
begin
end;

procedure TXCoverMesh.DoRenderMeshPool(const Pos, Dir, Up: TVector); {@00589E1C}
begin
end;

procedure TXCoverMesh.DoRenderMeshPool(const Pos, Dir, Up: TVector; DistSquared: Single); {@00589F8C}
begin
end;

procedure TXCoverMesh.DoRenderMeshPoolWaved(const Pos, Dir, Up: TVector); {@0058A1C8}
begin
end;

procedure TXCoverMesh.DoRenderMeshPoolWaved(const Pos, Dir, Up: TVector; DistSquared: Single); {@0058A3A0}
begin
end;

function TXCoverMesh.TriangleCount: Integer; {@0058A648}
begin
end;

constructor TXCoverMeshLibrary.Create; {@0058A688}
begin
end;

destructor TXCoverMeshLibrary.Destroy; {@0058A6DC}
begin
end;

function TXCoverMeshLibrary.Add: TXCoverMesh; {@0058A714}
begin
end;

procedure TXCoverMeshLibrary.Delete(Index: Integer);
begin
end;

function TXCoverMeshLibrary.Insert(Index: Integer): TXCoverMesh;
begin
end;

function TXCoverMeshLibrary.Remove(ACoverMesh: TXCoverMesh): Integer;
begin
end;

function TXCoverMeshLibrary.Count: Integer;
begin
  Result := FItems.Count;
end;

procedure TXCoverMeshLibrary.Clear; {@0058A748}
begin
end;

function TXCoverMeshLibrary.IndexOf(ACoverMesh: TXCoverMesh): Integer;
begin
end;

function TXCoverMeshLibrary.Get(Index: Integer): TXCoverMesh; {@0058A754}
begin
end;

procedure TXCoverMeshLibrary.FromParserStruct(AParserStruct: TOSWParserStruct); {@0058A768}
begin
end;

procedure TXCoverMeshLibrary.ToParserStruct(AParserStruct: TOSWParserStruct);
begin
end;

destructor TXCoverObj.Destroy; {@0058A870}
begin
end;

constructor TXCoverObj.Create; {@0058A7D4}
begin
end;

procedure TXCoverObj.FromParserStruct(Node: TOSWParserStruct); {@0058A8B0}
begin
end;

procedure TXCoverObj.ToParserStruct(AParserStruct: TOSWParserStruct);
begin
end;

constructor TXCoverObjLibrary.Create;
begin
end;

destructor TXCoverObjLibrary.Destroy; {@0058ABDC}
begin
end;

function TXCoverObjLibrary.Add: TXCoverObj; {@0058AC14}
begin
end;

procedure TXCoverObjLibrary.Delete(Index: Integer);
begin
end;

function TXCoverObjLibrary.Insert(Index: Integer): TXCoverObj;
begin
end;

function TXCoverObjLibrary.Remove(ACoverObj: TXCoverObj): Integer;
begin
end;

function TXCoverObjLibrary.Count: Integer; {@0058AC38}
begin
end;

procedure TXCoverObjLibrary.Clear; {@0058AC40}
begin
end;

function TXCoverObjLibrary.IndexOf(ACoverObj: TXCoverObj): Integer;
begin
end;

function TXCoverObjLibrary.Get(Index: Integer): TXCoverObj; {@0058AC4C}
begin
end;

procedure TXCoverObjLibrary.FromParserStruct(Node: TOSWParserStruct); {@0058AC60}
begin
end;

procedure TXCoverObjLibrary.ToParserStruct(AParserStruct: TOSWParserStruct);
begin
end;

constructor TXCoverLibrary.Create;
begin
end;

destructor TXCoverLibrary.Destroy; {@0058AD10}
begin
end;

function TXCoverLibrary.Add: TXCoverObjLibrary; {@0058AD48}
begin
end;

procedure TXCoverLibrary.Delete(Index: Integer);
begin
end;

function TXCoverLibrary.Insert(Index: Integer): TXCoverObjLibrary;
begin
end;

function TXCoverLibrary.Remove(ACoverObjLibrary: TXCoverObjLibrary): Integer;
begin
end;

function TXCoverLibrary.Count: Integer; {@0058AD6C}
begin
end;

procedure TXCoverLibrary.Clear; {@0058AD74}
begin
end;

function TXCoverLibrary.IndexOf(ACoverObjLibrary: TXCoverObjLibrary): Integer;
begin
end;

function TXCoverLibrary.Get(Index: Integer): TXCoverObjLibrary; {@0058AD80}
begin
end;

procedure TXCoverLibrary.FromParserStruct(Node: TOSWParserStruct); {@0058AD94}
begin
end;

procedure TXCoverLibrary.ToParserStruct(AParserStruct: TOSWParserStruct);
begin
end;

function TXCoverManager.IsMeshPooled: Boolean;
begin
end;

procedure TXCoverManager.BeginMeshPoolRender(var rci: TRenderContextInfo); {@0058AE00}
begin
end;

procedure TXCoverManager.EndMeshPoolRender(var rci: TRenderContextInfo); {@0058B00C}
begin
end;

procedure TXCoverManager.SetDepthMax(P0: Single); {@0058B0D4}
begin
end;

destructor TXCoverManager.Destroy; {@0058B17C}
begin
end;

constructor TXCoverManager.Create; {@0058B0F0}
begin
end;

procedure TXCoverManager.SaveToTextFile(const S: string);
begin
end;

procedure TXCoverManager.LoadFromTextFile(const FileName: string); {@0058B1BC}
begin
end;

procedure TXCoverManager.FromParserStruct(Node: TOSWParserStruct); {@0058B214}
begin
end;

procedure TXCoverManager.ToParserStruct(AParserStruct: TOSWParserStruct);
begin
end;

end.
