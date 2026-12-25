unit XTerrain;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWVectorTypes, OSWGeometry, OSWTexture, OSWScene, OSWObjects, XMath, XShaderLOD, XWater, XCliff,
  XTerrainData, XHeightField, XTerrainBorders;

type
  TXTerrain = class;
  PRampType = ^TRampType;
  TRampType = (rtNone, rtLinear, rtQuadratic);

  { InstanceSize 240 }
  TXTerrain = class(TOSWDummyCube)
  public
    FTerrainData: TXTerrainData; // +C8
    FHeightField: TXHeightField; // +CC
    FTerrainSet: TXTerrainSet; // +D0
    FWidth: Integer; // +D4
    FHeight: Integer; // +D8
    FParentSceneObject: TOSWBaseSceneObject; // +DC
    FWaterManager: TXWaterManager; // +E0
    FE4: TXShaderLODList; // +E4
    FE8: TXTerrainBorders; // +E8
    FRayCastPrecision: Single; // +EC
    constructor Create(AOwner: TComponent); override; // @00988418
    procedure ResetTerrain; // @00988554
    function Blended: Boolean; override; // @00988598
    destructor Destroy; override; // @0098859C
    procedure RemoveHeightField;
    procedure SetSize(Index, Index2: Integer); // @009885D8
    procedure SetWidth(Value: Integer); // @0098862C
    procedure SetHeight(Value: Integer); // @00988638
    procedure SetTerrainSet(Value: TXTerrainSet); // @00988648
    procedure Reset(AValue: Byte); // @00988660
    procedure ResetRandomHeight;
    procedure CheckRampBlocks(Index, Index2: Integer);
    procedure Update; // @009886D8
    procedure UpdateCliffProxy(Index, Index2: Integer); // @00988794
    procedure UpdateCliffProxyHeight(Index, Index2: Integer); // @00988CE0
    procedure FillCell(Index, Index2: Integer; const AName: string); // @0098948C
    function GetVertexValue(Index, Index2: Integer): ShortInt; // @00989858
    function GetRampVertexValue(Index, Index2: Integer): Boolean; // @009898BC
    function IsLocalEXTRemum(Index, Index2: Integer): Boolean;
    function IsSolidRampCorrect(Index, Index2: Integer; Flag: PRampType; AValue: PVector4i): Boolean; // @00989920
    procedure RemoveRamp(Index, Index2: Integer); // @0098A2E4
    procedure PaintTerrain(const Value: Single; Value2: Single; const ATerrainBrush: TXTerrainBrush; Value3: Boolean); // @0098A5B8
    procedure RaiseTerrain(Index, Index2: Integer; Round: Boolean; Radius: Byte; Delta: Single); // @0098AB5C
    procedure LowerTerrain(Index, Index2: Integer; Round: Boolean; Radius: Byte; Delta: Single); // @0098AC90
    procedure Plateau(Index, Index2: Integer; Round: Boolean; Radius: Byte; Reproduce: Boolean); // @0098ADC4
    procedure Smooth(Index, Index2: Integer; Round: Boolean; Radius: Byte); // @0098AEFC
    procedure RandomHeight(Index, Index2: Integer; Round: Boolean; Radius: Byte; Delta: Single); // @0098B02C
    procedure LoadAsBinary(Stream: TStream; Value: Boolean); // @0098B160
    procedure SaveAsBinary(Stream: TStream); // @0098B1E0
    procedure AddCliff(AProxy: TXCliffProxy); // @0098B234
    procedure AddWater(AWater: TXWaterProxy); // @0098B2F8
    function RaycastIntersectBorders(Value, Value2: Single): Single; // @0098B368
    function RayCastIntersect(Value, Value2: Single): Single; overload; // @0098B694
    function RaycastIntersect2(Value, Value2: Single): Single; // @0098BB4C
    procedure GetMinmaxHeightInQuad(var MinH, MaxH: Single; var AQuadrangle: TXQuadrangle); // @0098C020
    function RayCastIntersect(const RayStart, RayVector: TVector; IntersectPoint, IntersectNormal: PVector): Boolean; overload; override; // @0098C224
    function RaycastIntersectFast(Value, Value2: Single): Single; // @0098C840
    function GetNormal(Value, Value2: Single): TAffineVector; // @0098C938
    procedure DoRenderCover(var rci: TRenderContextInfo); // @0098CB1C
    procedure GetOnTriVertsBorders(const V: TAffineVector; var V2: TAffineVector; const V3, V4: TAffineVector); // @0098CB6C
    procedure GetOnTriVerts(const P1: TAffineVector; var P2, A1, A2: TAffineVector); // @0098D030
    function GetOnAngleByAxisx(Value, Value2, Step: Single): Single; // @0098D524
    function GetOnAngleByAxisz(Value, Value2, Step: Single): Single; // @0098D588
    function GetOnRaycastNone(Value, Value2, Value3, Value4: Single): Single;
    function GetOnRaycastGround(Value, Value2, Value3, Offset: Single): Single; // @0098D5EC
    function GetOnRaycastWater(Value, Value2, Value3, Offset: Single): Single; // @0098D61C
    function GetOnRaycastGroundWater(Value, Value2, Value3, Offset: Single): Single; // @0098D79C
    property HeightField: TXHeightField read FHeightField;
    property Width: Integer read FWidth write SetWidth;
    property Height: Integer read FHeight write SetHeight;
    property TerrainSet: TXTerrainSet read FTerrainSet write SetTerrainSet;
    property TerrainData: TXTerrainData read FTerrainData;
    property ParentSceneObject: TOSWBaseSceneObject read FParentSceneObject write FParentSceneObject;
    property WaterManager: TXWaterManager read FWaterManager write FWaterManager;
    property RayCastPrecision: Single read FRayCastPrecision write FRayCastPrecision;
    property VertexValue[Index: Integer; Index2: Integer]: ShortInt read GetVertexValue; // ?
    property RampVertexValue[Index: Integer; Index2: Integer]: Boolean read GetRampVertexValue; // ?
    property Normal[Value: Single; Value2: Single]: TAffineVector read GetNormal; // ?
    property Borders: TXTerrainBorders read FE8 write FE8;
    property FFieldE8: TXTerrainBorders read FE8 write FE8;
    property FieldE8: TXTerrainBorders read FE8 write FE8;
  end;


implementation

constructor TXTerrain.Create(AOwner: TComponent); {@00988418}
begin
end;

procedure TXTerrain.ResetTerrain; {@00988554}
begin
end;

function TXTerrain.Blended: Boolean; {@00988598}
begin
end;

destructor TXTerrain.Destroy; {@0098859C}
begin
end;

procedure TXTerrain.RemoveHeightField;
begin
end;

procedure TXTerrain.SetSize(Index, Index2: Integer); {@009885D8}
begin
end;

procedure TXTerrain.SetWidth(Value: Integer); {@0098862C}
begin
end;

procedure TXTerrain.SetHeight(Value: Integer); {@00988638}
begin
end;

procedure TXTerrain.SetTerrainSet(Value: TXTerrainSet); {@00988648}
begin
end;

procedure TXTerrain.Reset(AValue: Byte); {@00988660}
begin
end;

procedure TXTerrain.ResetRandomHeight;
begin
  if (FTerrainData <> nil) and (FHeightField <> nil) then
  begin
    FTerrainData.ResetRandomHeight;
    FE8.ResetRandomHeight;
    FHeightField.StructureChanged;
  end;
end;

procedure TXTerrain.CheckRampBlocks(Index, Index2: Integer);
begin
end;

procedure TXTerrain.Update; {@009886D8}
begin
end;

procedure TXTerrain.UpdateCliffProxy(Index, Index2: Integer); {@00988794}
begin
end;

procedure TXTerrain.UpdateCliffProxyHeight(Index, Index2: Integer); {@00988CE0}
begin
end;

procedure TXTerrain.FillCell(Index, Index2: Integer; const AName: string); {@0098948C}
begin
end;

function TXTerrain.GetVertexValue(Index, Index2: Integer): ShortInt; {@00989858}
begin
end;

function TXTerrain.GetRampVertexValue(Index, Index2: Integer): Boolean; {@009898BC}
begin
end;

function TXTerrain.IsLocalEXTRemum(Index, Index2: Integer): Boolean;
begin
end;

function TXTerrain.IsSolidRampCorrect(Index, Index2: Integer; Flag: PRampType; AValue: PVector4i): Boolean; {@00989920}
begin
end;

procedure TXTerrain.RemoveRamp(Index, Index2: Integer); {@0098A2E4}
begin
end;

procedure TXTerrain.PaintTerrain(const Value: Single; Value2: Single; const ATerrainBrush: TXTerrainBrush; Value3: Boolean); {@0098A5B8}
begin
end;

procedure TXTerrain.RaiseTerrain(Index, Index2: Integer; Round: Boolean; Radius: Byte; Delta: Single); {@0098AB5C}
begin
end;

procedure TXTerrain.LowerTerrain(Index, Index2: Integer; Round: Boolean; Radius: Byte; Delta: Single); {@0098AC90}
begin
end;

procedure TXTerrain.Plateau(Index, Index2: Integer; Round: Boolean; Radius: Byte; Reproduce: Boolean); {@0098ADC4}
begin
end;

procedure TXTerrain.Smooth(Index, Index2: Integer; Round: Boolean; Radius: Byte); {@0098AEFC}
begin
end;

procedure TXTerrain.RandomHeight(Index, Index2: Integer; Round: Boolean; Radius: Byte; Delta: Single); {@0098B02C}
begin
end;

procedure TXTerrain.LoadAsBinary(Stream: TStream; Value: Boolean); {@0098B160}
begin
end;

procedure TXTerrain.SaveAsBinary(Stream: TStream); {@0098B1E0}
begin
end;

procedure TXTerrain.AddCliff(AProxy: TXCliffProxy); {@0098B234}
begin
end;

procedure TXTerrain.AddWater(AWater: TXWaterProxy); {@0098B2F8}
begin
end;

function TXTerrain.RaycastIntersectBorders(Value, Value2: Single): Single; {@0098B368}
begin
end;

function TXTerrain.RayCastIntersect(Value, Value2: Single): Single; {@0098B694}
begin
end;

function TXTerrain.RaycastIntersect2(Value, Value2: Single): Single; {@0098BB4C}
begin
end;

procedure TXTerrain.GetMinmaxHeightInQuad(var MinH, MaxH: Single; var AQuadrangle: TXQuadrangle); {@0098C020}
begin
end;

function TXTerrain.RayCastIntersect(const RayStart, RayVector: TVector; IntersectPoint, IntersectNormal: PVector): Boolean; {@0098C224}
begin
end;

function TXTerrain.RaycastIntersectFast(Value, Value2: Single): Single; {@0098C840}
begin
end;

function TXTerrain.GetNormal(Value, Value2: Single): TAffineVector; {@0098C938}
begin
end;

procedure TXTerrain.DoRenderCover(var rci: TRenderContextInfo); {@0098CB1C}
begin
end;

procedure TXTerrain.GetOnTriVertsBorders(const V: TAffineVector; var V2: TAffineVector; const V3, V4: TAffineVector); {@0098CB6C}
begin
end;

procedure TXTerrain.GetOnTriVerts(const P1: TAffineVector; var P2, A1, A2: TAffineVector); {@0098D030}
begin
end;

function TXTerrain.GetOnAngleByAxisx(Value, Value2, Step: Single): Single; {@0098D524}
begin
end;

function TXTerrain.GetOnAngleByAxisz(Value, Value2, Step: Single): Single; {@0098D588}
begin
end;

function TXTerrain.GetOnRaycastNone(Value, Value2, Value3, Value4: Single): Single;
begin
end;

function TXTerrain.GetOnRaycastGround(Value, Value2, Value3, Offset: Single): Single; {@0098D5EC}
begin
end;

function TXTerrain.GetOnRaycastWater(Value, Value2, Value3, Offset: Single): Single; {@0098D61C}
begin
end;

function TXTerrain.GetOnRaycastGroundWater(Value, Value2, Value3, Offset: Single): Single; {@0098D79C}
begin
end;

end.
