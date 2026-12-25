unit XDecal;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWVectorTypes, OSWPersistentClasses, OSWSerializer, OSWTexture, OSWScene, OSWGraph, XSeasonType,
  XMaterialLibraryInterface, XShaderLOD, XHeightField;

type
  TXDecal = class;
  TXDecalItem = class;
  TXDecalCollection = class;
  TXDecalManager = class;

  { InstanceSize 344 }
  TXDecal = class(TOSWCustomSceneObject)
  public
    FName: string; // +A8
    FHeightField: TXHeightField; // +AC
    FWidth: Single; // +B0
    FHeight: Single; // +B4
    TexOffset: TAffineVector; // +B8
    Scale: TAffineVector; // +C4
    TexScale: TAffineVector; // +D0
    Center: TAffineVector; // +DC
    FTexRollAngle: Single; // +E8
    FPadEC: array[0..3] of Byte; // +EC
    FTexRollSin: Extended; // +F0
    FPadFA: array[0..5] of Byte; // +FA
    FTexRollCos: Extended; // +100
    FEpsilon: Single; // +10C
    FTexRotateEnable: Boolean; // +110
    FTexScaleEnable: Boolean; // +111
    FTexOffsetEnable: Boolean; // +112
    FTexOffsetByRotate: Boolean; // +113
    FTexFlipVertical: Boolean; // +114
    FSelectionOffset: Single; // +118
    FSelected: Boolean; // +11C
    SelectionColor: TVector; // +120
    FSamplingScaleX: TOSWSamplingScale; // +130
    FSamplingScaleY: TOSWSamplingScale; // +134
    FManager: TXDecalManager; // +138
    FSummerLibMaterialName: string; // +13C
    FAutumnLibMaterialName: string; // +140
    FWinterLibMaterialName: string; // +144
    FSpringLibMaterialName: string; // +148
    FTriangleCount: Integer; // +14C
    FReserved150: Double; // +150
    procedure Assign(Source: TPersistent); override; // @00985118
    constructor Create(AOwner: TComponent); override; // @00984F68
    function Blended: Boolean; override; // @00985354
    function AxisAlignedDimensionsUnscaled: TVector; override; // @009860E4
    procedure BuildList(var rci: TRenderContextInfo); override; // @009856DC
    procedure DoRender(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override; // @00985358
    procedure StructureChanged; override; // @00986270
    procedure TransformationChanged; override; // @00986258
    destructor Destroy; override; // @009850CC
    procedure SetTexRollAngle(Value: Single); // @00985304
    function GetTexRollAngle: Single; // @00985344
    procedure SeasonChanged; // @0098613C
    procedure SetScaleFactor(const Value: TAffineVector); // @00986278
    procedure SetWidth(Value: Single); // @009862A4
    procedure SetHeight(Value: Single); // @009862BC
    procedure SetEpsilon(Value: Single); // @009862D4
    function GetSeasonLibMaterialName: string; // @009862EC
    procedure LoadFromBinStream(Stream: TStream); // @009863C8
    procedure SaveToBinStream(Stream: TStream); // @00986630
    property HeightField: TXHeightField read FHeightField write FHeightField;
    property Width: Single read FWidth write SetWidth;
    property Height: Single read FHeight write SetHeight;
    property TexRollAngle: Single read GetTexRollAngle write SetTexRollAngle;
    property Epsilon: Single read FEpsilon write SetEpsilon;
    property TexRotateEnable: Boolean read FTexRotateEnable write FTexRotateEnable;
    property TexScaleEnable: Boolean read FTexScaleEnable write FTexScaleEnable;
    property TexOffsetEnable: Boolean read FTexOffsetEnable write FTexOffsetEnable;
    property TexOffsetByRotate: Boolean read FTexOffsetByRotate write FTexOffsetByRotate;
    property TexFlipVertical: Boolean read FTexFlipVertical write FTexFlipVertical;
    property SelectionOffset: Single read FSelectionOffset write FSelectionOffset;
    property Selected: Boolean read FSelected write FSelected;
    property Name: string read FName write FName;
    property SummerLibMaterialName: string read FSummerLibMaterialName write FSummerLibMaterialName;
    property AutumnLibMaterialName: string read FAutumnLibMaterialName write FAutumnLibMaterialName;
    property WinterLibMaterialName: string read FWinterLibMaterialName write FWinterLibMaterialName;
    property SpringLibMaterialName: string read FSpringLibMaterialName write FSpringLibMaterialName;
    property SeasonLibMaterialName: string read GetSeasonLibMaterialName;
    property FField110: Boolean read FTexRotateEnable write FTexRotateEnable;
    property FField111: Boolean read FTexScaleEnable write FTexScaleEnable;
    property FField112: Boolean read FTexOffsetEnable write FTexOffsetEnable;
    property FField113: Boolean read FTexOffsetByRotate write FTexOffsetByRotate;
    property FField13C: string read FSummerLibMaterialName write FSummerLibMaterialName;
    property FField140: string read FAutumnLibMaterialName write FAutumnLibMaterialName;
    property FField144: string read FWinterLibMaterialName write FWinterLibMaterialName;
    property FField148: string read FSpringLibMaterialName write FSpringLibMaterialName;
    property FFieldA8: string read FName write FName;
    property Manager: TXDecalManager read FManager write FManager;
    property Reserved150: Double read FReserved150 write FReserved150; // ?
    property SamplingScaleX: TOSWSamplingScale read FSamplingScaleX write FSamplingScaleX;
    property SamplingScaleY: TOSWSamplingScale read FSamplingScaleY write FSamplingScaleY;
    property TexRollCos: Extended read FTexRollCos write FTexRollCos; // ?
    property TexRollSin: Extended read FTexRollSin write FTexRollSin; // ?
    property TriangleCount: Integer read FTriangleCount write FTriangleCount;
    property ScaleFactor: TAffineVector write SetScaleFactor; // ?
  end;

  { InstanceSize 20 }
  TXDecalItem = class(TCollectionItem)
  public
    FName: string; // +C
    FDecal: TXDecal; // +10
    procedure Assign(Source: TPersistent); override; // @009868B4
    constructor Create(Collection: TCollection); override; // @00986804
    destructor Destroy; override; // @00986884
    function LoadFromStruct(Struct: TOSWParserStruct): Boolean; // @009868E8
    function SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; // @00986E48
    property Name: string read FName write FName;
    property Decal: TXDecal read FDecal write FDecal;
  end;

  { InstanceSize 40 }
  TXDecalCollection = class(TCollection)
  public
    FFileName: string; // +18
    FMaterialLibraryInterface: TXMaterialLibraryInterface; // +1C
    FHeightField: TXHeightField; // +20
    FManager: TXDecalManager; // +24
    destructor Destroy; override; // @009872F8
    constructor Create; // @009872A4
    procedure Assign(Source: TPersistent); // @00987328
    function AddDecalItem: TXDecalItem; // @00987368
    function GetDecalItem(Index: Integer): TXDecalItem; // @00987408
    procedure DeleteDecalItem(Index: Integer); // @00987430
    function GetDecalIndex(S: string): Integer; // @00987454
    function GetDecal(S: string): TXDecal; overload; // @009874D8
    function GetDecal(Index: Integer): TXDecal; overload; // @00987568
    function AddNewDecal(AParent: TOSWBaseSceneObject; AName: string): TXDecal; overload; // @00987594
    function AddNewDecal(const ABaseSceneObject: TOSWBaseSceneObject; Index: Integer): TXDecal; overload; // @00987664
    procedure LoadFromStream(Stream: TStream); // @009876C4
    procedure SaveToFile(const S: string); // @0098772C
    procedure SaveToStream(Stream: TStream); // @0098777C
    property FileName: string read FFileName write FFileName;
    property MaterialLibraryInterface: TXMaterialLibraryInterface read FMaterialLibraryInterface;
    property HeightField: TXHeightField read FHeightField write FHeightField;
    property DecalItem[Index: Integer]: TXDecalItem read GetDecalItem; // ?
    property DecalIndex[S: string]: Integer read GetDecalIndex; // ?
    property Manager: TXDecalManager read FManager write FManager;
  end;

  { InstanceSize 36 }
  TXDecalManager = class(TObject)
  public
    FDecals: TPersistentObjectList; // +4
    Collection: TCollection; // +8
    Scene: TOSWBaseSceneObject; // +C
    FMap: TObject; // +10
    Member0068: TObject; // +14
    Member0059: TObject; // +18
    Member1079: Integer; // +1C
    Member0063: TPersistentObjectList; // +20
    procedure CreateShaderAsSets; // @009877E0
    procedure DestroyShaderAsSets; // @00987804
    procedure ClearShaderAsSets; // @00987820
    function GetOrCreateShaderLODListByID(Index: Integer): TXShaderLODList; // @00987834
    function GetSeasonType: TXSeasonType; // @009878DC
    procedure CalcShaderLODListMaxDist; // @009878F0
    function GetShaderLODListMaxDist: Single; // @009879EC
    procedure SetShaderLODListMaxDist(Value: Single); // @00987A78
    constructor Create; // @00987AE8
    destructor Destroy; // @00987BE0
    procedure Clear; // @00987C40
    function AddNewDecal(const S: string): TXDecal; overload; // @00987C4C
    function AddNewDecal(ABaseSceneObject: TOSWBaseSceneObject; S: string): TXDecal; overload; // @00987CFC
    function AddNewDecal(AParent: TOSWBaseSceneObject; const AName: Integer): TXDecal; overload; // @00987DA4
    procedure DeleteDecalAndFree(ADecal: TXDecal); overload; // @00987E4C
    procedure DeleteDecalAndFree(Index: Integer); overload; // @00987E68
    procedure DeleteDecal(ADecal: TXDecal); overload; // @00987EA0
    procedure DeleteDecal(Index: Integer); overload; // @00987EBC
    function GetDecal(Index: Integer): TXDecal; overload; // @00987ED4
    function GetDecal(AName: string): TXDecal; overload; // @00987EF0
    function GetDecal(AName, AMaterialName: string): TXDecal; overload; // @00987F80
    function GetDecalIndex(ADecal: TXDecal): Integer; // @00988048
    procedure SetDecalCollection(ADecalCollection: TXDecalCollection); // @00988054
    procedure SetParent(ABaseSceneObject: TOSWBaseSceneObject); // @00988060
    procedure SeasonChanged; // @00988064
    function GetDecalCount: Integer; // @00988090
    procedure LoadFromBinStream(Stream: TStream); // @00988098
    procedure SaveToBinStream(Stream: TStream); // @009880EC
    property OrCreateShaderLODListByID[Index: Integer]: TXShaderLODList read GetOrCreateShaderLODListByID; // ?
    property SeasonType: TXSeasonType read GetSeasonType; // ?
    property ShaderLODListMaxDist: Single read GetShaderLODListMaxDist write SetShaderLODListMaxDist;
    property DecalIndex[ADecal: TXDecal]: Integer read GetDecalIndex; // ?
    property DecalCount: Integer read GetDecalCount; // ?
    property DecalCollection: TCollection read Collection write Collection; // ?
    property Decals: TPersistentObjectList read FDecals write FDecals;
    property Map: TObject read FMap write FMap;
    property Parent: TOSWBaseSceneObject read Scene write SetParent;
  end;


implementation

uses
  OSWGeometry, OSWApplicationFileIO;


constructor TXDecal.Create(AOwner: TComponent); {@00984F68}
begin
end;

destructor TXDecal.Destroy; {@009850CC}
begin
end;

procedure TXDecal.Assign(Source: TPersistent); {@00985118}
begin
end;

procedure TXDecal.SetTexRollAngle(Value: Single); {@00985304}
begin
end;

function TXDecal.GetTexRollAngle: Single; {@00985344}
begin
end;

function TXDecal.Blended: Boolean; {@00985354}
begin
end;

procedure TXDecal.DoRender(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); {@00985358}
begin
end;

procedure TXDecal.BuildList(var rci: TRenderContextInfo); {@009856DC}
begin
end;

function TXDecal.AxisAlignedDimensionsUnscaled: TVector; {@009860E4}
begin
end;

procedure TXDecal.SeasonChanged; {@0098613C}
begin
end;

procedure TXDecal.TransformationChanged; {@00986258}
begin
end;

procedure TXDecal.StructureChanged; {@00986270}
begin
end;

procedure TXDecal.SetScaleFactor(const Value: TAffineVector); {@00986278}
begin
end;

procedure TXDecal.SetWidth(Value: Single); {@009862A4}
begin
end;

procedure TXDecal.SetHeight(Value: Single); {@009862BC}
begin
end;

procedure TXDecal.SetEpsilon(Value: Single); {@009862D4}
begin
end;

function TXDecal.GetSeasonLibMaterialName: string; {@009862EC}
begin
end;

procedure TXDecal.LoadFromBinStream(Stream: TStream); {@009863C8}
begin
end;

procedure TXDecal.SaveToBinStream(Stream: TStream); {@00986630}
begin
end;

constructor TXDecalItem.Create(Collection: TCollection); {@00986804}
begin
end;

destructor TXDecalItem.Destroy; {@00986884}
begin
end;

procedure TXDecalItem.Assign(Source: TPersistent); {@009868B4}
begin
end;

function TXDecalItem.LoadFromStruct(Struct: TOSWParserStruct): Boolean; {@009868E8}
begin
end;

function TXDecalItem.SaveToStruct(AParserStruct: TOSWParserStruct): Boolean;
var
  S: string;
  F: Single;
  B: Boolean;
  V: TVector;
begin
  Result := False;
  if AParserStruct <> nil then
  begin
    S := FDecal.Name;
    AParserStruct.DoAsString(S, 'name');
    AParserStruct := AParserStruct.AddChild('Decal');
    S := FDecal.Material.LibMaterialName;
    AParserStruct.DoAsString(S, 'material.libmaterialname');
    AParserStruct.WriteAsString('SummerLibMaterialName', FDecal.SummerLibMaterialName);
    AParserStruct.WriteAsString('AutumnLibMaterialName', FDecal.AutumnLibMaterialName);
    AParserStruct.WriteAsString('WinterLibMaterialName', FDecal.WinterLibMaterialName);
    AParserStruct.WriteAsString('SpringLibMaterialName', FDecal.SpringLibMaterialName);
    F := FDecal.Width;
    AParserStruct.DoAsSingle(F, 'width');
    F := FDecal.Height;
    AParserStruct.DoAsSingle(F, 'height');
    B := FDecal.Selected;
    AParserStruct.DoAsBoolean(B, 'selected');
    V := FDecal.Position.FCoords;
    AParserStruct.DoAsVector(V, 'position', 2);
    AParserStruct.WriteAsAffineVector('texoffset', FDecal.TexOffset, 2);
    AParserStruct.WriteAsAffineVector('scalefactor', FDecal.Scale, 2);
    AParserStruct.WriteAsAffineVector('texscale', FDecal.TexScale, 2);
    F := FDecal.TexRollAngle;
    AParserStruct.DoAsSingle(F, 'texrollangle');
    F := FDecal.Epsilon;
    AParserStruct.DoAsSingle(F, 'epsilon');
    B := FDecal.TexRotateEnable;
    AParserStruct.DoAsBoolean(B, 'texrotateenable');
    B := FDecal.TexScaleEnable;
    AParserStruct.DoAsBoolean(B, 'texscaleenable');
    B := FDecal.TexOffsetEnable;
    AParserStruct.DoAsBoolean(B, 'texoffsetenable');
    B := FDecal.TexOffsetByRotate;
    AParserStruct.DoAsBoolean(B, 'texoffsetbyrotate');
    B := FDecal.TexFlipVertical;
    AParserStruct.DoAsBoolean(B, 'texflipvertical');
    Result := True;
  end;
end;

constructor TXDecalCollection.Create; {@009872A4}
begin
end;

destructor TXDecalCollection.Destroy; {@009872F8}
begin
end;

procedure TXDecalCollection.Assign(Source: TPersistent); {@00987328}
begin
end;

function TXDecalCollection.AddDecalItem: TXDecalItem; {@00987368}
begin
end;

function TXDecalCollection.GetDecalItem(Index: Integer): TXDecalItem;
begin
  if (Index >= 0) and (Index < Count) then
    Result := TXDecalItem(Items[Index]);
end;

procedure TXDecalCollection.DeleteDecalItem(Index: Integer);
begin
  if (Index >= 0) and (Index < Count) then
    Delete(Index);
end;

function TXDecalCollection.GetDecalIndex(S: string): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to Count - 1 do
    if SameText(TXDecalItem(Items[I]).FName, S) then
    begin
      Result := I;
      Break;
    end;
end;

function TXDecalCollection.GetDecal(S: string): TXDecal; {@009874D8}
begin
end;

function TXDecalCollection.GetDecal(Index: Integer): TXDecal;
begin
  if (Index >= 0) and (Index < Count) then
    Result := TXDecalItem(Items[Index]).FDecal
  else
    Result := nil;
end;

function TXDecalCollection.AddNewDecal(AParent: TOSWBaseSceneObject; AName: string): TXDecal; {@00987594}
begin
end;

function TXDecalCollection.AddNewDecal(const ABaseSceneObject: TOSWBaseSceneObject; Index: Integer): TXDecal; {@00987664}
begin
end;

procedure TXDecalCollection.LoadFromStream(Stream: TStream); {@009876C4}
begin
end;

procedure TXDecalCollection.SaveToFile(const S: string);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(S, fmCreate);
  try
    SaveToStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXDecalCollection.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  I: Integer;
begin
  Parser := TOSWParserEx.Create;
  for I := 0 to Count - 1 do
    TXDecalItem(Items[I]).SaveToStruct(Parser.AddSection(nil, '', '', ''));
  Parser.SaveToStream(Stream);
  Parser.Free;
end;

procedure TXDecalManager.CreateShaderAsSets; {@009877E0}
begin
end;

procedure TXDecalManager.DestroyShaderAsSets; {@00987804}
begin
end;

procedure TXDecalManager.ClearShaderAsSets; {@00987820}
begin
end;

function TXDecalManager.GetOrCreateShaderLODListByID(Index: Integer): TXShaderLODList; {@00987834}
begin
end;

function TXDecalManager.GetSeasonType: TXSeasonType; {@009878DC}
begin
end;

procedure TXDecalManager.CalcShaderLODListMaxDist; {@009878F0}
begin
end;

function TXDecalManager.GetShaderLODListMaxDist: Single; {@009879EC}
begin
end;

procedure TXDecalManager.SetShaderLODListMaxDist(Value: Single); {@00987A78}
begin
end;

constructor TXDecalManager.Create; {@00987AE8}
begin
end;

destructor TXDecalManager.Destroy; {@00987BE0}
begin
end;

procedure TXDecalManager.Clear; {@00987C40}
begin
end;

function TXDecalManager.AddNewDecal(const S: string): TXDecal; {@00987C4C}
begin
end;

function TXDecalManager.AddNewDecal(ABaseSceneObject: TOSWBaseSceneObject; S: string): TXDecal; {@00987CFC}
begin
end;

function TXDecalManager.AddNewDecal(AParent: TOSWBaseSceneObject; const AName: Integer): TXDecal; {@00987DA4}
begin
end;

procedure TXDecalManager.DeleteDecalAndFree(ADecal: TXDecal); {@00987E4C}
begin
end;

procedure TXDecalManager.DeleteDecalAndFree(Index: Integer); {@00987E68}
begin
end;

procedure TXDecalManager.DeleteDecal(ADecal: TXDecal); {@00987EA0}
begin
end;

procedure TXDecalManager.DeleteDecal(Index: Integer); {@00987EBC}
begin
end;

function TXDecalManager.GetDecal(Index: Integer): TXDecal; {@00987ED4}
begin
end;

function TXDecalManager.GetDecal(AName: string): TXDecal; {@00987EF0}
begin
end;

function TXDecalManager.GetDecal(AName, AMaterialName: string): TXDecal; {@00987F80}
begin
end;

function TXDecalManager.GetDecalIndex(ADecal: TXDecal): Integer; {@00988048}
begin
end;

procedure TXDecalManager.SetDecalCollection(ADecalCollection: TXDecalCollection); {@00988054}
begin
end;

procedure TXDecalManager.SetParent(ABaseSceneObject: TOSWBaseSceneObject); {@00988060}
begin
end;

procedure TXDecalManager.SeasonChanged; {@00988064}
begin
end;

function TXDecalManager.GetDecalCount: Integer; {@00988090}
begin
end;

procedure TXDecalManager.LoadFromBinStream(Stream: TStream); {@00988098}
begin
end;

procedure TXDecalManager.SaveToBinStream(Stream: TStream); {@009880EC}
begin
end;

end.
