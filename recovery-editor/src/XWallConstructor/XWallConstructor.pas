unit XWallConstructor;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWVectorTypes, OSWPersistentClasses, XGameObject, XPlayer, XCastleCollection;

type
  TXWallConstructor = class;

  { InstanceSize 128 }
  TXWallConstructor = class(TObject)
  public
    FProject: TObject; // +4
    Member0398: TAffineVector; // +8
    Member1047: TAffineVector; // +14
    Member0397: string; // +20
    Member1046: string; // +24
    FPlayers: TXPlayers; // +28
    FCastleTypes: TXCastleCollection; // +2C
    FCastles: TCollection; // +30
    FCurrentCastle: TXCastleItem; // +34
    Member1166: TCollectionItem; // +38
    Member1195: TCollectionItem; // +3C
    EndBlock: TCollectionItem; // +40
    Member1167: TCollectionItem; // +44
    Member1198: TCollectionItem; // +48
    Member1265: TCollectionItem; // +4C
    Member0088: TCollectionItem; // +50
    FConstructorMode: Byte; // +54
    SelectionCount: Integer; // +58
    Member1104: TAffineVector; // +5C
    Member1102: Boolean; // +68
    Member1239: Boolean; // +69
    Member1247: Boolean; // +6A
    StartAngle: Single; // +6C
    Member1243: Boolean; // +70
    EndAngle: Single; // +74
    Member0006: Boolean; // +78
    Member0045: TPersistentObjectList; // +7C
    constructor Create; // @008B3B2C
    destructor Destroy; override; // @008B3BE0
    procedure Assign(AWallConstructor: TXWallConstructor);
    function GetCurrentCastle: TXCastleItem;
    function GetCurrentMainWallBlock: TXMainWallBlockItem; // @008B3C28
    function GetCurrentMainWallBlockType: TXMainWallBlockItem; // @008B3C58
    procedure SetDefaultPosition(var Value: TAffineVector); // @008B3C78
    function AddCastle(Name: string): TXCastleItem; // @008B3C90
    function IsFirstTower: Boolean; // @008B3D00
    function CheckBlockPosition(Apply: Boolean): Boolean; // @008B3D38
    function SelectedObject: TXGameObject;
    function CastlePlayer(Index: Integer): TXPlayer; overload; // @008B3F68
    function CastlePlayer(const Name: string): TXPlayer; overload; // @008B3FA0
    function GetGameObjectByWallBlock(Block: TXMainWallBlockItem): TXGameObject; // @008B3FC4
    function CurrentCastleType: TXCastleItem; // @008B3FF0
    function AddNewObject(Player: TXPlayer; RaceName, BaseName: string; Position: TAffineVector): TXGameObject; // @008B400C
    procedure RotateGameObject(AGameObject: TXGameObject; Angle: Single; Value2: Boolean);
    procedure OffsetWall(AMainWallBlockItem: TXMainWallBlockItem; Height: Single);
    procedure SetVariation(var Block: TXMainWallBlockItem; Variation: TXBlockVariationItem); overload; // @008B41DC
    procedure SetVariation(var Block: TXMainWallBlockItem; Index: Integer); overload; // @008B4590
    procedure ClearCurrentMainWallBlock(Index: Integer);
    procedure ChangePickedObjectsList; // @008B45D8
    function NullEDy(const Src: TAffineVector): TAffineVector; // @008B45EC
    function AddTower(P1, Value: Single; A2: Boolean): TXMainWallBlockItem; overload; // @008B4608
    function AddTower(Variation, Value: Single; ABlockVariationItem: TXBlockVariationItem; Value2: Boolean): TXMainWallBlockItem; overload; // @008B4F9C
    procedure AddWall(AMainWallBlockItem, AMainWallBlockItem2, WallType: TXMainWallBlockItem); // @008B4FD8
    procedure UpdateWall(Block: TXMainWallBlockItem; Variation: TXBlockVariationItem); // @008B53BC
    procedure FlipWall(Block: TXMainWallBlockItem); // @008B548C
    procedure ResetLastTowerPositions; // @008B55D0
    function RaceExists(const S: string): Boolean;
    procedure DeleteWrongCastles; // @008B55FC
    procedure SetUndefinedVariations; // @008B571C
    procedure SaveToBinStream(Stream: TStream); // @008B588C
    procedure AfterLoading; // @008B5B24
    procedure LoadFromBinStream(Stream: TStream); // @008B5C8C
    procedure Reset; // @008B6034
    function GetWallBlockByGameObjectCustomName(S: string): TXMainWallBlockItem; // @008B6050
    function IsSegmentWallsIntersect(const V, V2: TAffineVector; var Hit: TAffineVector): Boolean; // @008B6108
    function IsPointInsideCastle(const V: TAffineVector): Boolean; // @008B6474
    procedure BreakWallByGameObjectCustomName(S: string); // @008B6548
    function GetWallByWallBlock(Block: TXMainWallBlockItem): TXCastleWall; // @008B6CD8
    function CreateWallByWallBlocks(AMainWallBlockItem, AMainWallBlockItem2: TXMainWallBlockItem): TXCastleWall; // @008B6D4C
    property CurrentMainWallBlock: TXMainWallBlockItem read GetCurrentMainWallBlock; // ?
    property CurrentMainWallBlockType: TXMainWallBlockItem read GetCurrentMainWallBlockType; // ?
    property GameObjectByWallBlock[Block: TXMainWallBlockItem]: TXGameObject read GetGameObjectByWallBlock; // ?
    property WallBlockByGameObjectCustomName[S: string]: TXMainWallBlockItem read GetWallBlockByGameObjectCustomName; // ?
    property WallByWallBlock[Block: TXMainWallBlockItem]: TXCastleWall read GetWallByWallBlock; // ?
    property Castles: TCollection read FCastles write FCastles; // ?
    property CastleTypes: TXCastleCollection read FCastleTypes write FCastleTypes; // ?
    property ConstructorMode: Byte read FConstructorMode write FConstructorMode; // ?
    property CurrentCastle: TXCastleItem read FCurrentCastle write FCurrentCastle; // ?
    property FField30: TCollection read FCastles write FCastles;
    property Field_30: TCollection read FCastles write FCastles;
    property Players: TXPlayers read FPlayers write FPlayers; // ?
    property Project: TObject read FProject write FProject; // ?
  end;


implementation

uses
  OSWGeometry, XManager, XProject;

constructor TXWallConstructor.Create; {@008B3B2C}
begin
end;

destructor TXWallConstructor.Destroy; {@008B3BE0}
begin
end;

procedure TXWallConstructor.Assign(AWallConstructor: TXWallConstructor);
begin
end;

function TXWallConstructor.GetCurrentCastle: TXCastleItem;
begin
end;

function TXWallConstructor.GetCurrentMainWallBlock: TXMainWallBlockItem; {@008B3C28}
begin
end;

function TXWallConstructor.GetCurrentMainWallBlockType: TXMainWallBlockItem; {@008B3C58}
begin
end;

procedure TXWallConstructor.SetDefaultPosition(var Value: TAffineVector); {@008B3C78}
begin
end;

function TXWallConstructor.AddCastle(Name: string): TXCastleItem; {@008B3C90}
begin
end;

function TXWallConstructor.IsFirstTower: Boolean; {@008B3D00}
begin
end;

function TXWallConstructor.CheckBlockPosition(Apply: Boolean): Boolean; {@008B3D38}
begin
end;

function TXWallConstructor.SelectedObject: TXGameObject;
var
  I: Integer;
begin
  Result := nil;
  if TXProject(FProject).FEditManager.FField0164.CountOfPickedObjects > 0 then
    for I := 0 to TXProject(FProject).FEditManager.FField0164.CountOfPickedObjects - 1 do
      if TXProject(FProject).FEditManager.FField0164.FObjects[I] is TXGameObject then
        Result := TXGameObject(TXProject(FProject).FEditManager.FField0164.FObjects[I]);
end;

function TXWallConstructor.CastlePlayer(Index: Integer): TXPlayer; {@008B3F68}
begin
end;

function TXWallConstructor.CastlePlayer(const Name: string): TXPlayer; {@008B3FA0}
begin
end;

function TXWallConstructor.GetGameObjectByWallBlock(Block: TXMainWallBlockItem): TXGameObject; {@008B3FC4}
begin
end;

function TXWallConstructor.CurrentCastleType: TXCastleItem; {@008B3FF0}
begin
end;

function TXWallConstructor.AddNewObject(Player: TXPlayer; RaceName, BaseName: string; Position: TAffineVector): TXGameObject; {@008B400C}
begin
end;

procedure TXWallConstructor.RotateGameObject(AGameObject: TXGameObject; Angle: Single; Value2: Boolean);
var
  Up: TVector;
begin
  if AGameObject <> nil then
  begin
    Up := AGameObject.AbsoluteUp;
    RotateVector(Up, YHmgVector, Pi * Angle / 180);
    AGameObject.AbsoluteUp := Up;
  end;
end;

procedure TXWallConstructor.OffsetWall(AMainWallBlockItem: TXMainWallBlockItem; Height: Single);
var
  Block: TXMainWallBlockItem;
  GameObject: TXGameObject;
  Position: TVector;
begin
  Block := AMainWallBlockItem;
  while Block.FPreviousBlock <> nil do
    Block := Block.FPreviousBlock;
  while Block <> nil do
  begin
    GameObject := GetGameObjectByWallBlock(Block);
    if GameObject = nil then
      Break;
    Position := GameObject.AbsolutePosition;
    Position[1] := Height;
    GameObject.AbsolutePosition := Position;
    Block := Block.FNextBlock;
  end;
end;

procedure TXWallConstructor.SetVariation(var Block: TXMainWallBlockItem; Variation: TXBlockVariationItem); {@008B41DC}
begin
end;

procedure TXWallConstructor.SetVariation(var Block: TXMainWallBlockItem; Index: Integer); {@008B4590}
begin
end;

procedure TXWallConstructor.ClearCurrentMainWallBlock(Index: Integer);
begin
end;

procedure TXWallConstructor.ChangePickedObjectsList; {@008B45D8}
begin
end;

function TXWallConstructor.NullEDy(const Src: TAffineVector): TAffineVector; {@008B45EC}
begin
end;

function TXWallConstructor.AddTower(P1, Value: Single; A2: Boolean): TXMainWallBlockItem; {@008B4608}
begin
end;

function TXWallConstructor.AddTower(Variation, Value: Single; ABlockVariationItem: TXBlockVariationItem; Value2: Boolean): TXMainWallBlockItem; {@008B4F9C}
begin
end;

procedure TXWallConstructor.AddWall(AMainWallBlockItem, AMainWallBlockItem2, WallType: TXMainWallBlockItem); {@008B4FD8}
begin
end;

procedure TXWallConstructor.UpdateWall(Block: TXMainWallBlockItem; Variation: TXBlockVariationItem); {@008B53BC}
begin
end;

procedure TXWallConstructor.FlipWall(Block: TXMainWallBlockItem); {@008B548C}
begin
end;

procedure TXWallConstructor.ResetLastTowerPositions; {@008B55D0}
begin
end;

function TXWallConstructor.RaceExists(const S: string): Boolean;
begin
end;

procedure TXWallConstructor.DeleteWrongCastles; {@008B55FC}
begin
end;

procedure TXWallConstructor.SetUndefinedVariations; {@008B571C}
begin
end;

procedure TXWallConstructor.SaveToBinStream(Stream: TStream); {@008B588C}
begin
end;

procedure TXWallConstructor.AfterLoading; {@008B5B24}
begin
end;

procedure TXWallConstructor.LoadFromBinStream(Stream: TStream); {@008B5C8C}
begin
end;

procedure TXWallConstructor.Reset; {@008B6034}
begin
end;

function TXWallConstructor.GetWallBlockByGameObjectCustomName(S: string): TXMainWallBlockItem; {@008B6050}
begin
end;

function TXWallConstructor.IsSegmentWallsIntersect(const V, V2: TAffineVector; var Hit: TAffineVector): Boolean; {@008B6108}
begin
end;

function TXWallConstructor.IsPointInsideCastle(const V: TAffineVector): Boolean; {@008B6474}
begin
end;

procedure TXWallConstructor.BreakWallByGameObjectCustomName(S: string); {@008B6548}
begin
end;

function TXWallConstructor.GetWallByWallBlock(Block: TXMainWallBlockItem): TXCastleWall; {@008B6CD8}
begin
end;

function TXWallConstructor.CreateWallByWallBlocks(AMainWallBlockItem, AMainWallBlockItem2: TXMainWallBlockItem): TXCastleWall; {@008B6D4C}
begin
end;

end.
