unit XWallConstructor;

interface

uses Classes, OSWGeometry, OSWPersistentClasses, OSWScene, XCastleCollection, XPlayer, XGameObject, XProperty;

type
  TXConstructorMode = (cmTower, cmGates); // @size $01
  TXWallConstructor = class(TObject) // @size $80
  public
    FProject: TObject; // @offset $04
    FirstPlacementPoint: TAffineVector; // @offset $08
    LastPlacementPoint: TAffineVector; // @offset $14
    FirstPlacementBlockName: AnsiString; // @offset $20
    LastPlacementBlockName: AnsiString; // @offset $24
    FPlayers: TXPlayers; // @offset $28
    FCastleTypes: TXCastleCollection; // @offset $2C
    FCastles: TXCastleCollection; // @offset $30
    FCurrentCastle: TXCastleItem; // @offset $34
    SelectedBlock: TXMainWallBlockItem; // @offset $38
    StartBlock: TXMainWallBlockItem; // @offset $3C
    EndBlock: TXMainWallBlockItem; // @offset $40
    SelectedCastleType: TXCastleItem; // @offset $44
    StartTemplate: TXMainWallBlockItem; // @offset $48
    WallTemplate: TXMainWallBlockItem; // @offset $4C
    EndTemplate: TXMainWallBlockItem; // @offset $50
    FConstructorMode: TXConstructorMode; // @offset $54
    SelectionCount: Integer; // @offset $58
    PlacementOrigin: TAffineVector; // @offset $5C
    PlacementCommitted: Boolean; // @offset $68
    UseBlockSpacing: Boolean; // @offset $69
    UseStartAngle: Boolean; // @offset $6A
    StartAngle: Single; // @offset $6C
    UseEndAngle: Boolean; // @offset $70
    EndAngle: Single; // @offset $74
    AlignWallLength: Boolean; // @offset $78
    CastleWalls: TPersistentObjectList; // @offset $7C
    procedure Assign(Source: TXWallConstructor); // @unbound
    function GetCurrentCastle: TXCastleItem; // @unbound
    function AddCastle: TXCastleItem; overload; // @unbound
    function AddCastle(Source: TXCastleItem): TXCastleItem; overload; // @unbound
    function AddCastle(TypeName, Name: AnsiString): TXCastleItem; overload; // @unbound
    function RaceExists(const Name: AnsiString): Boolean; // @unbound
    function SelectedObject: TXGameObject; // @unbound
    procedure RotateGameObject(Obj: TXGameObject; Angle: Single; Relative: Boolean); // @unbound
    procedure OffsetWall(Block: TXMainWallBlockItem; Height: Single); // @unbound
    function AddNewObject(Player: TXPlayer; RaceName, ObjectName: AnsiString; Position: TAffineVector; AutoChildren: TXAutoChildrenProperty): TXGameObject; overload; // @unbound
    function AddNewObject(Parent: TXGameObject; Player: TXPlayer; RaceName, ObjectName: AnsiString; Position: TAffineVector; Direction: TVector): TXGameObject; overload; // @unbound
    procedure ClearCurrentMainWallBlock(Index: Integer); // @unbound
    constructor Create; // @addr $74516C
    destructor Destroy; override; // @addr $745220
    procedure SetDefaultPosition(var Point: TAffineVector); // @addr $7452B8
    function CastlePlayer(Index: Integer): TXPlayer; overload; // @addr $745528
    function GetGameObjectByWallBlock(Block: TXMainWallBlockItem): TXGameObject; // @addr $745584
    function CurrentCastleType: TXCastleItem; // @addr $7455B0
    procedure ResetLastTowerPositions; // @addr $746AD8
    procedure DeleteWrongCastles; // @addr $746B04
    procedure SetUndefinedVariations; // @addr $746C24
    procedure SaveToBinStream(Stream: TStream); // @addr $746D94
    procedure AfterLoading; // @addr $74702C
    procedure LoadFromBinStream(Stream: TStream); // @addr $747194
    procedure Reset; // @addr $74753C
    function GetWallBlockByGameObjectCustomName(Name: AnsiString): TXMainWallBlockItem; // @addr $747558
    function GetWallByWallBlock(Block: TXMainWallBlockItem): TXCastleWall; // @addr $7481E0
    function CreateWallByWallBlocks(FirstBlock, LastBlock: TXMainWallBlockItem): TXCastleWall; // @addr $748254
    function GetCurrentMainWallBlock: TXMainWallBlockItem; // @addr $745268
    function GetCurrentMainWallBlockType: TXMainWallBlockItem; // @addr $745298
    function AddCastle(Name: AnsiString): TXCastleItem; overload; // @addr $7452D0
    function IsFirstTower: Boolean; // @addr $745340
    procedure FlipWall(Block: TXMainWallBlockItem); // @addr $746994
    function IsSegmentWallsIntersect(Start, Finish: TAffineVector; var Intersection: TAffineVector): Boolean; // @addr $747610 @ida "bool __userpurge $name@<al>(TXWallConstructor *Self@<eax>, const float *Start@<edx>, const float *Finish@<ecx>, float *Intersection@<^0>);"
    function IsPointInsideCastle(Position: TAffineVector): Boolean; // @addr $74797C @ida "bool __usercall $name@<al>(TXWallConstructor *Self@<eax>, const float *Position@<edx>);"
    procedure BreakWallByGameObjectCustomName(Name: AnsiString); // @addr $747A50
    function CastlePlayer(const Name: AnsiString): TXPlayer; overload; // @addr $745560 @identity FindCastlePlayer
    procedure SetVariation(var Block: TXMainWallBlockItem; Variation: TXBlockVariationItem); overload; // @addr $7456E4
    procedure SetVariation(var Block: TXMainWallBlockItem; Index: Integer); overload; // @addr $745A98 @identity SelectWallVariation
    function AddNewObject(Player: TXPlayer; RaceName, ObjectName: AnsiString;
      Position: TAffineVector; Direction: TVector): TXGameObject; overload; // @identity CreateOrientedWallObject @addr $745654 @ida "void *__userpurge $name@<eax>(void *Self@<eax>, void *Player@<edx>, char *RaceName@<ecx>, const float *Direction@<^0>, const float *Position@<^4>, char *ObjectName@<^8>);"
    procedure AddWall(EndBlock, StartBlock, Source: TXMainWallBlockItem); // @addr $7464E0
    function CheckBlockPosition(UpdatePlacement: Boolean): Boolean; // @addr $745378
    function AddNewObject(Player: TXPlayer; RaceName, ObjectName: AnsiString; Position: TAffineVector): TXGameObject; overload; // @addr $7455CC @ida "void *__userpurge $name@<eax>(void *Self@<eax>, void *Player@<edx>, char *RaceName@<ecx>, const float *Position@<^0>, char *ObjectName@<^4>);"
    procedure ChangePickedObjectsList; // @addr $745AE0
    function NulledY(const Position: TAffineVector): TAffineVector; // @addr $745AF4 @ida "void __usercall $name(void *Self@<eax>, const float *Position@<edx>, float *Result@<ecx>);"
    procedure UpdateWall(Block: TXMainWallBlockItem; Variation: TXBlockVariationItem); // @addr $7468C4
    function AddTower(X, Z: Single; FillGap: Boolean): TXMainWallBlockItem; overload; // @addr $745B10
    function AddTower(X, Z: Single; Variation: TXBlockVariationItem; FillGap: Boolean): TXMainWallBlockItem; overload; // @addr $7464A4 @identity PlaceWallBlockWithVariation
  published
    property Project: TObject read FProject write FProject;
    property PreviousTowerCustomName: AnsiString read FirstPlacementBlockName write FirstPlacementBlockName;
    property CurrentTowerCustomName: AnsiString read LastPlacementBlockName write LastPlacementBlockName;
    property Players: TXPlayers read FPlayers write FPlayers;
    property CastleTypes: TXCastleCollection read FCastleTypes write FCastleTypes;
    property Castles: TXCastleCollection read FCastles write FCastles;
    property CurrentCastle: TXCastleItem read FCurrentCastle write FCurrentCastle;
    property CurrentMainWallBlock: TXMainWallBlockItem read GetCurrentMainWallBlock;
    property CurrentMainWallBlockType: TXMainWallBlockItem read GetCurrentMainWallBlockType;
    property TowerBlock: TXMainWallBlockItem read EndBlock write EndBlock;
    property DefaultCastleType: TXCastleItem read SelectedCastleType write SelectedCastleType;
    property DefaultTowerType: TXMainWallBlockItem read StartTemplate write StartTemplate;
    property DefaultWallType: TXMainWallBlockItem read WallTemplate write WallTemplate;
    property DefaultGatesType: TXMainWallBlockItem read EndTemplate write EndTemplate;
    property ConstructorMode: TXConstructorMode read FConstructorMode write FConstructorMode;
    property ChangedPositionCount: Integer read SelectionCount write SelectionCount;
    property AddWalls: Boolean read UseBlockSpacing write UseBlockSpacing;
    property AddedTower: Boolean read PlacementCommitted write PlacementCommitted;
    property SetRelativeObjectAngle: Boolean read UseStartAngle write UseStartAngle;
    property RelativeObjectAngle: Single read StartAngle write StartAngle;
    property SetRelativeWallAngle: Boolean read UseEndAngle write UseEndAngle;
    property RelativeWallAngle: Single read EndAngle write EndAngle;
    property ModifyPosition: Boolean read AlignWallLength write AlignWallLength;
    property Walls: TPersistentObjectList read CastleWalls write CastleWalls;
  end;

implementation

uses XMisc, SysUtils, XProject, XMath, Math;

{ @routine $74516C TXWallConstructor_Create }
constructor TXWallConstructor.Create;
var
  Origin: TAffineVector;
begin
  CastleTypes := TXCastleCollection.Create;
  Castles := TXCastleCollection.Create;
  FProject := nil;
  ResetLastTowerPositions;
  SelectionCount := 0;
  SelectedCastleType := nil;
  StartTemplate := nil;
  WallTemplate := nil;
  EndTemplate := nil;
  SetVector(Origin, 0, 0, 0);
  PlacementOrigin := Origin;
  UseBlockSpacing := True;
  UseStartAngle := False;
  StartAngle := 0;
  CastleWalls := TPersistentObjectList.Create;
end;
{ @end $74516C }

{ @routine $745220 TXWallConstructor_Destroy }
destructor TXWallConstructor.Destroy;
begin
  CastleWalls.CleanFree;
  CastleTypes.Destroy;
  Castles.Destroy;
  FProject := nil;
  inherited Destroy;
end;
{ @end $745220 }

procedure TXWallConstructor.Assign(Source: TXWallConstructor);
begin
  CastleTypes.Assign(Source.CastleTypes);
  Castles.Assign(Source.Castles);
end;

function TXWallConstructor.GetCurrentCastle: TXCastleItem;
begin
  Result := Castles.GetCastle(Castles.Count - 1);
end;

{ @routine $745268 TXWallConstructor_GetCurrentMainWallBlock }
function TXWallConstructor.GetCurrentMainWallBlock: TXMainWallBlockItem;
begin
  if CurrentCastle.FMainWallBlocks.Count > 0 then Result := CurrentCastle.GetMainWallBlock(CurrentCastle.FMainWallBlocks.Count - 1)
  else Result := nil;
end;
{ @end $745268 }

{ @routine $745298 TXWallConstructor_GetCurrentMainWallBlockType }
function TXWallConstructor.GetCurrentMainWallBlockType: TXMainWallBlockItem;
begin
  Result := CurrentCastleType.FMainWallBlocks.GetMainWallBlockByName(GetCurrentMainWallBlock.FName);
end;
{ @end $745298 }

{ @routine $7452B8 TXWallConstructor_SetDefaultPosition }
procedure TXWallConstructor.SetDefaultPosition(var Point: TAffineVector);
var
  Index: Integer;
begin
  for Index := Low(Point) to High(Point) do
    Point[Index] := 20000;
end;
{ @end $7452B8 }

function TXWallConstructor.AddCastle: TXCastleItem;
begin
  Result := Castles.AddCastle;
  CurrentCastle := Result;
  ResetLastTowerPositions;
end;

function TXWallConstructor.AddCastle(Source: TXCastleItem): TXCastleItem;
begin
  Result := Castles.AddCastle;
  Result.FCastleIndex := Source.FCastleIndex;
  Result.FPlayerName := Source.FPlayerName;
  CurrentCastle := Result;
  ResetLastTowerPositions;
end;

{ @routine $7452D0 TXWallConstructor_AddCastle }
function TXWallConstructor.AddCastle(Name: AnsiString): TXCastleItem;
begin
  Result := TXCastleItem(Castles.Add);
  Result.CutAssign(CastleTypes.GetCastleByName(Name));
  CurrentCastle := Result;
  ResetLastTowerPositions;
end;
{ @end $7452D0 }

function TXWallConstructor.AddCastle(TypeName, Name: AnsiString): TXCastleItem;
begin
  Result := Castles.AddCastle;
  Result.FCastleIndex := CastleTypes.GetCastleByName(TypeName).FCastleIndex;
  Result.FName := Name;
  CurrentCastle := Result;
  ResetLastTowerPositions;
end;

{ @routine $745340 TXWallConstructor_IsFirstTower }
function TXWallConstructor.IsFirstTower: Boolean;
begin
  Result := False;
  if (VectorLength(LastPlacementPoint) > 20000) or (VectorLength(FirstPlacementPoint) > 20000) then Result := True;
end;
{ @end $745340 }

{ @routine $745378 TXWallConstructor_CheckBlockPosition }
function TXWallConstructor.CheckBlockPosition(UpdatePlacement: Boolean): Boolean;
var
  Obj: TXGameObject;
  Block: TXMainWallBlockItem;
  I: Integer;
begin
  Result := False;
  Obj := nil;
  if TXProject(FProject).FEditManager.FPickedObjects.CountOfPickedObjects > 0 then
  begin
    for I := 0 to TXProject(FProject).FEditManager.FPickedObjects.FItems.Count - 1 do
      if TObject(TXProject(FProject).FEditManager.FPickedObjects.FItems.Get(I)) is TXGameObject then
        Obj := TXGameObject(TXProject(FProject).FEditManager.FPickedObjects.FItems.Get(I));
    if Obj <> nil then
    begin
      Block := Castles.GetMainWallBlockByCustomName(Obj.GetCustomName);
      if Block <> nil then
      begin
        Result := True;
        if Block.FBlockType <> btWall then
        begin
          SelectionCount := MinInteger(SelectionCount + 1, 2);
          if UpdatePlacement then
          begin
            FirstPlacementPoint := LastPlacementPoint;
            SetVector(LastPlacementPoint, Obj.GetAbsolutePosition);
            LastPlacementPoint[1] := TXProject(FProject).GetTerrain.RayCastIntersect(
              Obj.GetAbsolutePosition[0], -Obj.GetAbsolutePosition[2]) + Obj.GetRayCastOffsetY;
            FirstPlacementBlockName := LastPlacementBlockName;
            LastPlacementBlockName := Obj.GetCustomName;
          end;
        end;
      end;
    end;
  end;
end;
{ @end $745378 }

function TXWallConstructor.SelectedObject: TXGameObject;
var
  I: Integer;
begin
  Result := nil;
  if TXProject(FProject).FEditManager.FPickedObjects.CountOfPickedObjects > 0 then
    for I := 0 to TXProject(FProject).FEditManager.FPickedObjects.CountOfPickedObjects - 1 do
      if TXProject(FProject).FEditManager.FPickedObjects.FItems.Get(I) is TXGameObject then
        Result := TXGameObject(TXProject(FProject).FEditManager.FPickedObjects.FItems.Get(I));
end;

{ @routine $745528 TXWallConstructor_CastlePlayer }
function TXWallConstructor.CastlePlayer(Index: Integer): TXPlayer;
begin
  Result := nil;
  if (Index > -1) and (Index < Castles.Count) then
    Result := TXPlayer(Players.GetPlayerByName(Castles.GetCastle(Index).FPlayerName));
end;
{ @end $745528 }

{ @routine $745560 TXWallConstructor_FindCastlePlayer }
function TXWallConstructor.CastlePlayer(const Name: AnsiString): TXPlayer; // @identity FindCastlePlayer
var
  Castle: TXCastleItem;
begin
  Result := nil;
  Castle := Castles.GetCastleByName(Name);
  if Castle = nil then Exit;
  Result := Players.GetPlayerByName(Castle.FPlayerName);
end;
{ @end $745560 }

{ @routine $745584 TXWallConstructor_GetGameObjectByWallBlock }
function TXWallConstructor.GetGameObjectByWallBlock(Block: TXMainWallBlockItem): TXGameObject;
var
  Player: TXPlayer;
begin
  if Block = nil then
  begin
    Result := nil;
    Exit;
  end;
  Player := Players.GetPlayerByName(Block.FCastle.FPlayerName);
  if Player = nil then
    Result := nil
  else
    Result := Player.GetGameObjectByCustomName(Block.FGameObjectCustomName);
end;
{ @end $745584 }

{ @routine $7455B0 TXWallConstructor_CurrentCastleType }
function TXWallConstructor.CurrentCastleType: TXCastleItem;
begin
  Result := nil;
  if CurrentCastle <> nil then
    Result := CastleTypes.GetCastleByName(CurrentCastle.FName);
end;
{ @end $7455B0 }

{ @routine $7455CC TXWallConstructor_AddNewObject }
function TXWallConstructor.AddNewObject(Player: TXPlayer; RaceName, ObjectName: AnsiString; Position: TAffineVector): TXGameObject;
begin
  Result := Player.AddNewGameObject(RaceName, ObjectName, Position,
    nil, nil, nil, nil, nil, nil, nil);
end;
{ @end $7455CC }

function TXWallConstructor.AddNewObject(Player: TXPlayer; RaceName, ObjectName: AnsiString; Position: TAffineVector; AutoChildren: TXAutoChildrenProperty): TXGameObject;
begin
  Result := Player.AddNewGameObject(RaceName, ObjectName, Position,
    nil, nil, nil, nil, nil, AutoChildren, nil);
end;

{ @routine $745654 TXWallConstructor_CreateOrientedWallObject }
function TXWallConstructor.AddNewObject(Player: TXPlayer; RaceName, ObjectName: AnsiString;
  Position: TAffineVector; Direction: TVector): TXGameObject; // @identity CreateOrientedWallObject
begin
  Result := Player.AddNewGameObject(RaceName, ObjectName, Position,
    nil, nil, nil, nil, nil, nil, nil);
end;
{ @end $745654 }

function TXWallConstructor.AddNewObject(Parent: TXGameObject; Player: TXPlayer; RaceName, ObjectName: AnsiString; Position: TAffineVector; Direction: TVector): TXGameObject;
var
  Point: TVector;
  I, Occurrence: Integer;
  Placed, Child: TXGameObject;
  Block: TXMainWallBlockItem;
begin
  SetVector(Point, Position, 0);
  Point[3] := 1;
  Result := Parent.AddNewGameObject(ObjectName, RaceName, nil, nil, nil, nil, nil, nil, nil);
  Parent.GetChildGameObject(Parent.CountChildGameObject - 1).SetAbsolutePosition(Point);
  Parent.GetChildGameObject(Parent.CountChildGameObject - 1).SetAbsoluteUp(Direction);
  Placed := Parent.GetChildGameObject(Parent.CountChildGameObject - 1);
  Occurrence := 0;
  for I := 0 to Placed.CountChildGameObject - 1 do
  begin
    Child := Placed.GetChildGameObject(I);
    Block := CurrentCastle.FMainWallBlocks.GetItemByBaseName(Child.GetActorName);
    if (Block <> nil) and (GetGameObjectByWallBlock(Block) = nil) then
    begin
      Block := CurrentCastle.FMainWallBlocks.GetItemByBaseName(Occurrence, Child.GetActorName);
      Inc(Occurrence);
      Block.FGameObjectCustomName := Child.GetCustomName;
    end;
  end;
end;

procedure TXWallConstructor.RotateGameObject(Obj: TXGameObject; Angle: Single; Relative: Boolean);
var
  Up, UnusedVector: TVector;
begin
  if Assigned(Obj) then
  begin
    Up := Obj.GetAbsoluteUp;
    RotateVector(Up, YHmgVector, Angle * Pi / 180);
    Obj.SetAbsoluteUp(Up);
  end;
end;

procedure TXWallConstructor.OffsetWall(Block: TXMainWallBlockItem; Height: Single);
var
  Current: TXMainWallBlockItem;
  Obj: TXGameObject;
  Position: TVector;
begin
  Current := Block;
  while Current.FPreviousBlock <> nil do Current := Current.FPreviousBlock;
  while Current <> nil do
  begin
    Obj := GetGameObjectByWallBlock(Current);
    if Obj = nil then Break;
    Position := Obj.GetAbsolutePosition;
    Position[1] := Height;
    Obj.SetAbsolutePosition(Position);
    Current := Current.FNextBlock;
  end;
end;

{ @routine $7456E4 TXWallConstructor_SetVariation }
procedure TXWallConstructor.SetVariation(var Block: TXMainWallBlockItem; Variation: TXBlockVariationItem);
var
  Component: TXWallBlockItem;
  Cosine, Sine: Single;
  ChildName, ChildType: AnsiString;
  Child: TXGameObject;
  DefaultVariation: TXBlockVariationItem;
  Obj: TXGameObject;
  I, J: Integer;
  Template: TXMainWallBlockItem;
  Position, Offset: TVector;
  Up, Cross: TAffineVector;
begin
  if (Block = nil) or (Variation = nil) then Exit;
  if CastlePlayer(CurrentCastle.FName) = nil then Exit;
  Block.Clear;
  Obj := GetGameObjectByWallBlock(Block);
  if Obj = nil then Exit;
  for I := Obj.CountChildGameObject - 1 downto 0 do
  begin
    Template := CurrentCastleType.FMainWallBlocks.GetMainWallBlockByBaseName(
      TXGameObject(Obj.GetChildGameObject(I)).GetBaseName);
    if (Template = nil) or (Template.FBlockType <> btWall) then
      Obj.GetChildGameObject(I).Destroy;
  end;
  for I := 0 to Variation.FIncludedWallBlocks.Count - 1 do
    if Variation.FIncludedWallBlocks[I] <> nil then
    begin
      ChildName := TXWallBlockItem(Variation.FIncludedWallBlocks[I]).FName;
      ChildType := TXWallBlockItem(Variation.FIncludedWallBlocks[I]).FBaseName;
      Obj.AddNewGameObject(ChildType, TXPlayer(Obj.FOwnerPlayer).FRace.FName, nil, nil, nil, nil, nil, nil, nil);
      Position := Obj.GetChildGameObject(Obj.CountChildGameObject - 1).GetAbsolutePosition;
      Component := TXWallBlockItem(Variation.FIncludedWallBlocks[I]);
      SetVector(Offset, Component.FOffsetX, Component.FOffsetY, Component.FOffsetZ, 0);
      SetVector(Up, Obj.AbsoluteUp);
      Cross := VectorCrossProduct(XVector, Up);
      Cosine := VectorAngleCosine(XVector, Up);
      Sine := OSWGeometry.Sign(Cross[1]) * (VectorLength(Cross) / VectorLength(Up));
      RotateVector(Offset, YHmgVector, -AngleBySinCos(Sine, Cosine));
      AddVector(Position, Offset);
      Obj.GetChildGameObject(Obj.CountChildGameObject - 1).SetAbsolutePosition(Position);
      if CastleTypes.GetMainWallBlockByName(Component.FName) <> nil then
      begin
        Child := TXGameObject(Obj.GetChildGameObject(Obj.CountChildGameObject - 1));
        for J := Child.CountChildGameObject - 1 downto 0 do
        begin
          Template := CurrentCastleType.FMainWallBlocks.GetMainWallBlockByBaseName(
            TXGameObject(Child.GetChildGameObject(J)).GetBaseName);
          if (Template = nil) or (Template.FBlockType <> btWall) then
            Child.GetChildGameObject(J).Destroy;
        end;
        DefaultVariation := CastleTypes.GetMainWallBlockByName(Component.FName).FBlockVariations.GetBlockVariation(0);
        for J := 0 to DefaultVariation.FIncludedWallBlocks.Count - 1 do
          Child.AddNewGameObject(TXWallBlockItem(DefaultVariation.FIncludedWallBlocks[J]).FBaseName,
            TXPlayer(Obj.FOwnerPlayer).FRace.FName, nil, nil, nil, nil, nil, nil, nil);
      end;
    end;
  Block.FVariationName := Variation.FName;
  Block.FCurrentVariation := Variation;
end;
{ @end $7456E4 }

{ @routine $745A98 TXWallConstructor_SelectWallVariation }
procedure TXWallConstructor.SetVariation(var Block: TXMainWallBlockItem; Index: Integer); // @identity SelectWallVariation
var
  Template: TXMainWallBlockItem;
  Variation: TXBlockVariationItem;
begin
  Template := CurrentCastleType.FMainWallBlocks.GetMainWallBlockByName(Block.FName);
  if Index < Template.FBlockVariations.Count then
  begin
    Variation := Template.FBlockVariations.GetBlockVariation(Index);
    SetVariation(Block, Variation);
  end;
end;
{ @end $745A98 }

procedure TXWallConstructor.ClearCurrentMainWallBlock(Index: Integer);
var
  Player, SelectedPlayer: TXPlayer;
  Block: TXMainWallBlockItem;
  I: Integer;
begin
  Player := CastlePlayer(CurrentCastle.FName);
  if Player = nil then Exit;
  Block := CurrentCastle.FMainWallBlocks.GetMainWallBlock(Index);
  SelectedPlayer := CastlePlayer(CurrentCastle.FName);
  for I := SelectedPlayer.GetGameObject(SelectedPlayer.CountOfGameObject - 1).CountChildGameObject - 1 downto 0 do
    SelectedPlayer.GetGameObject(SelectedPlayer.CountOfGameObject - 1).GetChildGameObject(I).Destroy;
  GetCurrentMainWallBlock.Clear;
  with Player.FRace do
    for I := 0 to GetCountObjectCollection - 1 do
      if (GetCurrentMainWallBlock.FBaseName = GetObjectBaseName(I)) or
        (GetCurrentMainWallBlock.FChildren.GetItemByBaseName(GetObjectBaseName(I)) <> nil) then
        Player.GetGameObject(Player.CountOfGameObject - 1).AddNewGameObject(
          GetObjectBaseName(I), Player.FRace.FName, nil, nil, nil, nil, nil, nil, nil);
end;

{ @routine $745AE0 TXWallConstructor_ChangePickedObjectsList }
procedure TXWallConstructor.ChangePickedObjectsList;
begin
  TXProject(FProject).FEditManager.FPickedObjects.ClearPickedObjects;
end;
{ @end $745AE0 }

{ @routine $745AF4 TXWallConstructor_NulledY }
function TXWallConstructor.NulledY(const Position: TAffineVector): TAffineVector;
begin
  Result := Position;
  Result[1] := 0;
end;
{ @end $745AF4 }

{ @routine $745B10 TXWallConstructor_AddTower }
function TXWallConstructor.AddTower(X, Z: Single; FillGap: Boolean): TXMainWallBlockItem;
var
  Player: TXPlayer;
  Projected: TAffineVector;
  ExistingEnd, Prior, AddedBlock, First, Last: TXMainWallBlockItem;
  I, BlockCount: Integer;
  Position, Axis, Origin: TAffineVector;
  Up, StartUp: TVector;
  Span, Distance, WallLength, NearHalf, StartOffset: Single;
  NewBlockPlaced: Boolean;
  WallObject: TXGameObject;
begin
  Result := nil;
  if CurrentCastle <> nil then
  begin
    Player := CastlePlayer(CurrentCastle.FName);
    if Player <> nil then
    begin
      Prior := nil;
      PlacementCommitted := False;
      NewBlockPlaced := False;
      ExistingEnd := Castles.GetMainWallBlockByCustomName(LastPlacementBlockName);
      Prior := Castles.GetMainWallBlockByCustomName(FirstPlacementBlockName);
      if FConstructorMode = cmTower then EndBlock := StartTemplate
      else EndBlock := EndTemplate;
      if VectorLength(VectorSubtract(NulledY(LastPlacementPoint),
        NulledY(FirstPlacementPoint))) < XMath.Epsilon then Prior := nil;

      SetVector(Position, X, 0, Z);
      Projected := Position;
      Axis := VectorSubtract(Position, LastPlacementPoint);
      Axis[1] := 0;
      Span := VectorLength(Axis);
      if ExistingEnd <> nil then Span := Span - ExistingEnd.FSize / 2;
      if EndBlock <> nil then Span := Span - EndBlock.FSize / 2;
      NormalizeVector(Axis);
      SetVector(Up, Axis[2], Axis[1], -Axis[0], 1);

      if FillGap then
      begin
        BlockCount := Math.Ceil(Span / WallTemplate.FSize);
        Span := BlockCount * WallTemplate.FSize;
        if ExistingEnd <> nil then Span := Span + ExistingEnd.FSize / 2;
        if EndBlock <> nil then
          Span := Span + EndBlock.FSize / 2;
        if UseEndAngle then
          if ExistingEnd <> nil then
          begin
            WallObject := GetGameObjectByWallBlock(GetCurrentMainWallBlock);
            if WallObject <> nil then
            begin
              Axis := WallObject.GetVirtualAbsDirectionTransformed;
              SetVector(Up, Axis, 0);
              RotateVector(Up, WallObject.AbsoluteDirection, EndAngle * Pi / 180);
              SetVector(Axis, Up);
              SetVector(Up, Axis[2], Axis[1], -Axis[0], 0);
            end;
          end;
        if VectorLength(LastPlacementPoint) < 20000 then
        begin
          if not UseBlockSpacing then
          begin
            Span := GetCurrentMainWallBlock.FSize / 2 + EndBlock.FSize / 2;
            BlockCount := 0;
          end;
          if AlignWallLength then
            SetVector(Position, VectorAdd(LastPlacementPoint, VectorScale(Axis, Span)));
        end;
        Span := BlockCount * WallTemplate.FSize;
        if ExistingEnd <> nil then Span := Span + ExistingEnd.FSize / 2;
        if EndBlock <> nil then
          Span := Span + EndBlock.FSize / 2;
      end;

      if not CheckBlockPosition(False) then
      begin
        if (VectorLength(LastPlacementPoint) < 20000) and AlignWallLength then
        begin
          Position := VectorAdd(LastPlacementPoint, VectorScale(Axis, Span));
          Projected := Position;
        end;
        if EndBlock = nil then Exit;
        Result := CurrentCastle.FMainWallBlocks.AddMainWallBlock(EndBlock);
        if AddNewObject(Player, Player.FRace.FName, GetCurrentMainWallBlock.FBaseName, Position) = nil then Exit;

        Position := Player.GetGameObject(Player.CountOfGameObject - 1).FPosition.AsAffineVector;
        Result.FPosition := Position;
        FirstPlacementPoint := LastPlacementPoint;
        LastPlacementPoint := Position;
        FirstPlacementBlockName := LastPlacementBlockName;
        LastPlacementBlockName := Player.GetGameObject(Player.CountOfGameObject - 1).GetCustomName;
        GetCurrentMainWallBlock.FGameObjectCustomName := Player.GetGameObject(Player.CountOfGameObject - 1).GetCustomName;
        with CurrentCastle, MainWallBlocks do
        begin
          GetMainWallBlock(Count - 1).FCastle := CurrentCastle;
          AddedBlock := GetMainWallBlock(Count - 1);
        end;
        SetVariation(AddedBlock, 0);
        if UseStartAngle then
        begin
          StartUp := Up;
          RotateVector(StartUp, YHmgVector, StartAngle * Pi / 180);
          if GetGameObjectByWallBlock(GetCurrentMainWallBlock) <> nil then
            GetGameObjectByWallBlock(GetCurrentMainWallBlock).SetAbsoluteUp(StartUp);
        end;
        NewBlockPlaced := True;
        SetVector(Projected, Position[0], 0, Position[2]);
        ExistingEnd := CurrentCastle.FMainWallBlocks.GetMainWallBlock(CurrentCastle.FMainWallBlocks.Count - 1);
        SelectionCount := 0;
        ChangePickedObjectsList;
        PlacementCommitted := True;
      end;

      if NewBlockPlaced then
      begin
        Prior := Castles.GetMainWallBlockByCustomName(FirstPlacementBlockName);
        ScaleVector(Axis, -1);
      end;
      if not NewBlockPlaced and not FillGap then Exit;
      if IsFirstTower then Exit;
      Prior := Castles.GetMainWallBlockByCustomName(LastPlacementBlockName);
      ExistingEnd := Castles.GetMainWallBlockByCustomName(FirstPlacementBlockName);
      if (ExistingEnd = nil) or (Prior = nil) then Exit;
      Axis := VectorNormalize(VectorSubtract(FirstPlacementPoint, LastPlacementPoint));
      Axis[1] := 0;
      NormalizeVector(Axis);
      Distance := VectorLength(VectorSubtract(NulledY(LastPlacementPoint),
        NulledY(FirstPlacementPoint)));
      NearHalf := Prior.FSize / 2;
      Span := Distance - ExistingEnd.FSize / 2 - Prior.FSize / 2;
      BlockCount := Math.Ceil(Span / WallTemplate.FSize);
      WallLength := BlockCount * WallTemplate.FSize;
      StartOffset := NearHalf - (WallLength - Span) * NearHalf / (Distance - Span);
      Origin := VectorAdd(LastPlacementPoint, VectorScale(Axis, StartOffset));
      Origin[1] := OSWGeometry.MinFloat(LastPlacementPoint[1], FirstPlacementPoint[1]);

      if NewBlockPlaced or FillGap then
      begin
        First := nil;
        Last := nil;
        if AlignWallLength then Span := 0.5 * WallTemplate.FSize else Span := 0;
        for I := 0 to BlockCount - 1 do
        begin
          SetVector(Position, VectorAdd(Origin, VectorScale(Axis, Span)));
          if AlignWallLength then
            AddVector(Position, VectorScale(Axis, 0.0 * ExistingEnd.FSize / 2))
          else
            AddVector(Position, VectorScale(Axis, WallTemplate.FSize / 2));
          CurrentCastle.FMainWallBlocks.AddMainWallBlock(WallTemplate);
          with CurrentCastle, MainWallBlocks do
            if I = 0 then First := GetMainWallBlock(Count - 1)
            else if I = BlockCount - 1 then Last := GetMainWallBlock(Count - 1);
          AddNewObject(Player, Player.FRace.FName, WallTemplate.FBaseName, Position, Up);
          Player.GetGameObject(Player.CountOfGameObject - 1).SetAbsoluteUp(Up);
          CurrentCastle.GetMainWallBlock(CurrentCastle.FMainWallBlocks.Count - 1).FGameObjectCustomName :=
            Player.GetGameObject(Player.CountOfGameObject - 1).GetCustomName;
          with CurrentCastle, MainWallBlocks do
          begin
            GetMainWallBlock(Count - 1).FCastle := CurrentCastle;
            AddedBlock := GetMainWallBlock(Count - 1);
          end;
          SetVariation(AddedBlock, 0);
          if (Prior <> nil) and (Prior.FBlockType = btWall) and (GetCurrentMainWallBlock.FBlockType = btWall) then
          begin
            Prior.FNextBlock := GetCurrentMainWallBlock;
            GetCurrentMainWallBlock.FPreviousBlock := Prior;
          end;
          Prior := GetCurrentMainWallBlock;
          Span := Span + WallTemplate.FSize;
        end;
        if (First <> nil) and (Last <> nil) then CreateWallByWallBlocks(First, Last);
      end;
    end;
  end;
end;
{ @end $745B10 }

{ @routine $7464A4 TXWallConstructor_PlaceWallBlockWithVariation }
function TXWallConstructor.AddTower(X, Z: Single; Variation: TXBlockVariationItem; FillGap: Boolean): TXMainWallBlockItem; // @identity PlaceWallBlockWithVariation
begin
  Result := AddTower(X, Z, FillGap);
  if Variation <> nil then SetVariation(Result, Variation);
end;
{ @end $7464A4 }

{ @routine $7464E0 TXWallConstructor_AddWall }
procedure TXWallConstructor.AddWall(EndBlock, StartBlock, Source: TXMainWallBlockItem);
var
  Distance, Gap, Width: Single;
  Prior, VariationBlock: TXMainWallBlockItem;
  I, BlockCount: Integer;
  WallObject: TOSWBaseSceneObject;
  First, Last, Block: TXMainWallBlockItem;
  Player: TXPlayer;
  Origin, Axis, Position, Center, Across: TAffineVector;
begin
  if CurrentCastle <> nil then
  begin
    Player := CastlePlayer(CurrentCastle.FName);
    if Player <> nil then
    begin
      Axis := VectorNormalize(VectorSubtract(EndBlock.FPosition, StartBlock.FPosition));
      Axis[1] := 0;
      NormalizeVector(Axis);
      Across := Axis;
      RotateVectorAroundY(Across, Pi / 2);
      Distance := VectorDistance2D(EndBlock.FPosition, StartBlock.FPosition);
      Gap := Distance - EndBlock.FSize / 2 - StartBlock.FSize / 2;
      Center := VectorAdd(StartBlock.FPosition, VectorScale(Axis, (StartBlock.FSize + Gap) / 2));
      BlockCount := Math.Ceil(Gap / Source.FSize);
      Width := BlockCount * Source.FSize;
      Origin := VectorSubtract(Center, VectorScale(Axis, Width / 2));
      Origin[1] := OSWGeometry.MaxFloat(EndBlock.FPosition[1], StartBlock.FPosition[1]);
      Prior := StartBlock;
      Gap := 0;
      First := nil;
      Last := nil;
      for I := 0 to BlockCount - 1 do
      begin
        SetVector(Position, VectorAdd(Origin, VectorScale(Axis, Gap)));
        if AlignWallLength then
          AddVector(Position, VectorScale(Axis, 0.0 * Source.FSize / 2))
        else
          AddVector(Position, VectorScale(Axis, Source.FSize / 2));
        Block := CurrentCastle.FMainWallBlocks.AddMainWallBlock(Source);
        // The collection is evaluated again before the endpoint tests.
        with CurrentCastle.FMainWallBlocks do
        begin
          if I = 0 then First := Block
          else if I = BlockCount - 1 then Last := Block;
        end;
        WallObject := AddNewObject(Player, Player.FRace.FName, Source.FBaseName,
          Position, VectorMake(Across, 1));
        Block.FPosition := WallObject.FPosition.AsAffineVector;
        Block.FDirection := Across;
        Player.GetGameObject(Player.CountOfGameObject - 1).SetAbsoluteUp(VectorMake(Across, 1));
        CurrentCastle.GetMainWallBlock(CurrentCastle.FMainWallBlocks.Count - 1).FGameObjectCustomName :=
          Player.GetGameObject(Player.CountOfGameObject - 1).GetCustomName;
        with CurrentCastle.FMainWallBlocks do
        begin
          GetMainWallBlock(Count - 1).FCastle := CurrentCastle;
          VariationBlock := GetMainWallBlock(Count - 1);
        end;
        SetVariation(VariationBlock, 0);
        if (Prior <> nil) and (Prior.FBlockType = btWall) and (GetCurrentMainWallBlock.FBlockType = btWall) then
        begin
          Prior.FNextBlock := GetCurrentMainWallBlock;
          GetCurrentMainWallBlock.FPreviousBlock := Prior;
        end;
        Prior := GetCurrentMainWallBlock;
        Gap := Gap + WallTemplate.FSize;
      end;
      if (First <> nil) and (Last <> nil) then CreateWallByWallBlocks(First, Last);
    end;
  end;
end;
{ @end $7464E0 }

{ @routine $7468C4 TXWallConstructor_UpdateWall }
procedure TXWallConstructor.UpdateWall(Block: TXMainWallBlockItem; Variation: TXBlockVariationItem);
var
  Previous, Next, Template, NextTemplate: TXMainWallBlockItem;
begin
  if Block.FBlockType <> btWall then Exit;
  Previous := Block;
  Template := CastleTypes.GetMainWallBlockByName(Previous.FName);
  SetVariation(Previous, Variation);
  Previous := Block.FPreviousBlock;
  Next := Block.FNextBlock;
  while ((Previous <> nil) and (Previous.FBlockType = btWall)) or
        ((Next <> nil) and (Next.FBlockType = btWall)) do
  begin
    if (Previous <> nil) and (Previous.FBlockType = btWall) then
    begin
      Template := CastleTypes.GetMainWallBlockByName(Previous.FName);
      SetVariation(Previous, Variation);
      Previous := Previous.FPreviousBlock;
    end;
    if (Next <> nil) and (Next.FBlockType = btWall) then
    begin
      NextTemplate := CastleTypes.GetMainWallBlockByName(Next.FName);
      SetVariation(Next, Variation);
      Next := Next.FNextBlock;
    end;
  end;
end;
{ @end $7468C4 }

{ @routine $746994 TXWallConstructor_FlipWall }
procedure TXWallConstructor.FlipWall(Block: TXMainWallBlockItem);
var
  Obj: TOSWBaseSceneObject;
  Previous, Next: TXMainWallBlockItem;
  Up: TVector;
  Position: TAffineVector;
begin
  Obj := GetGameObjectByWallBlock(Block);
  if Obj = nil then Exit;
  Up := Obj.AbsoluteUp;
  ScaleVector(Up, -1);
  SetVector(Position, Obj.GetAbsolutePosition);
  if Block.FBlockType = btWall then
  begin
    Previous := Block.FPreviousBlock;
    Next := Block.FNextBlock;
    Obj.SetAbsoluteUp(Up);
    Block.FDirection := AffineVectorMake(Up);
    while ((Previous <> nil) and (Previous.FBlockType = btWall)) or
      ((Next <> nil) and (Next.FBlockType = btWall)) do
    begin
      if Previous <> nil then
        if Previous.FBlockType = btWall then
      begin
        Obj := GetGameObjectByWallBlock(Previous);
        Obj.SetAbsoluteUp(Up);
        Previous.FDirection := AffineVectorMake(Up);
        Previous := Previous.FPreviousBlock;
      end;
      if Next <> nil then
        if Next.FBlockType = btWall then
      begin
        Obj := GetGameObjectByWallBlock(Next);
        Obj.SetAbsoluteUp(Up);
        Next.FDirection := AffineVectorMake(Up);
        Next := Next.FNextBlock;
      end;
    end;
  end;
end;
{ @end $746994 }

{ @routine $746AD8 TXWallConstructor_ResetLastTowerPositions }
procedure TXWallConstructor.ResetLastTowerPositions;
begin
  SetDefaultPosition(LastPlacementPoint);
  SetDefaultPosition(FirstPlacementPoint);
  LastPlacementBlockName := '';
  FirstPlacementBlockName := '';
end;
{ @end $746AD8 }

function TXWallConstructor.RaceExists(const Name: AnsiString): Boolean;
var
  I: Integer;
begin
  Result := False;
  for I := 0 to CastleTypes.Count - 1 do
    if CastleTypes.GetCastle(I).FRaceName = Name then
    begin
      Result := True;
      Break;
    end;
end;

{ @routine $746B04 TXWallConstructor_DeleteWrongCastles }
procedure TXWallConstructor.DeleteWrongCastles;
var
  CastleIndex, BlockIndex: Integer;
  PlayerName: AnsiString;
  Player: TXPlayer;
begin
  CastleIndex := 0;
  while CastleIndex < Castles.Count do
  begin
    PlayerName := Castles.GetCastle(CastleIndex).FPlayerName;
    Player := TXPlayer(TXProject(FProject).FPlayers.GetPlayerByName(PlayerName));
    if (Player = nil) or (Player.FRace.FName <> Castles.GetCastle(CastleIndex).FRaceName) then
    begin
      Castles.Delete(CastleIndex);
      Dec(CastleIndex);
    end;
    Inc(CastleIndex);
  end;
  for CastleIndex := 0 to Castles.Count - 1 do
    for BlockIndex := Castles.GetCastle(CastleIndex).FMainWallBlocks.Count - 1 downto 0 do
      if CastlePlayer(CastleIndex).GetGameObjectByCustomName(
        Castles.GetCastle(CastleIndex).FMainWallBlocks.GetMainWallBlock(BlockIndex).FGameObjectCustomName) = nil then
        Castles.GetCastle(CastleIndex).FMainWallBlocks.GetMainWallBlock(BlockIndex).Destroy;
end;
{ @end $746B04 }

{ @routine $746C24 TXWallConstructor_SetUndefinedVariations }
procedure TXWallConstructor.SetUndefinedVariations;
var
  I, J: Integer;
begin
  for I := 0 to Castles.Count - 1 do
    with Castles.GetCastle(I).FMainWallBlocks do
    begin
      CurrentCastle := Castles.GetCastle(I);
      for J := 0 to Count - 1 do
        if (CurrentCastleType <> nil) and
          (CurrentCastleType.GetMainWallBlockByName(GetMainWallBlock(J).FName) <> nil) then
          if CurrentCastleType.GetMainWallBlockByName(GetMainWallBlock(J).FName).FBlockVariations.Count > 0 then
            if CurrentCastleType.GetMainWallBlockByName(GetMainWallBlock(J).FName).FBlockVariations.GetBlockVariationByName(
              GetMainWallBlock(J).FVariationName) = nil then
            begin
              GetMainWallBlock(J).FVariationName :=
                CurrentCastleType.GetMainWallBlockByName(GetMainWallBlock(J).FName).FBlockVariations.GetBlockVariation(0).FName;
              GetMainWallBlock(J).FCurrentVariation :=
                CurrentCastleType.GetMainWallBlockByName(GetMainWallBlock(J).FName).FBlockVariations.GetBlockVariation(0);
            end;
    end;
end;
{ @end $746C24 }

{ @routine $746D94 TXWallConstructor_SaveToBinStream }
procedure TXWallConstructor.SaveToBinStream(Stream: TStream);
var
  Version, Index: Integer;
  Endpoint: TAffineVector;
  Wall: TXCastleWall;
begin
  DeleteWrongCastles;
  CurrentCastle := Castles.GetCastle(Castles.Count - 1);
  if Stream <> nil then
  begin
    if FProject <> nil then
      Players := TXProject(FProject).FPlayers;
    Castles.SaveToBinStream(Stream);
    if CurrentCastle <> nil then
      SaveStrStream(Stream, CurrentCastle.FName)
    else
      SaveStrStream(Stream, '');
    if SelectedBlock <> nil then
      SaveStrStream(Stream, SelectedBlock.FName)
    else
      SaveStrStream(Stream, '');
    if StartBlock <> nil then
      SaveStrStream(Stream, StartBlock.FName)
    else
      SaveStrStream(Stream, '');
    if WallTemplate <> nil then
      SaveStrStream(Stream, WallTemplate.FName)
    else
      SaveStrStream(Stream, '');
    if EndBlock <> nil then
      SaveStrStream(Stream, EndBlock.FName)
    else
      SaveStrStream(Stream, '');
    Stream.Write(FConstructorMode, SizeOf(FConstructorMode));
    Stream.Write(SelectionCount, SizeOf(SelectionCount));
    if SelectedCastleType <> nil then
      SaveStrStream(Stream, SelectedCastleType.FName)
    else
      SaveStrStream(Stream, '');
    if StartTemplate <> nil then
      SaveStrStream(Stream, StartTemplate.FName)
    else
      SaveStrStream(Stream, '');
    if WallTemplate <> nil then
      SaveStrStream(Stream, WallTemplate.FName)
    else
      SaveStrStream(Stream, '');
    if EndTemplate <> nil then
      SaveStrStream(Stream, EndTemplate.FName)
    else
      SaveStrStream(Stream, '');
    Stream.Write(PlacementOrigin, SizeOf(PlacementOrigin));
    Stream.Write(UseBlockSpacing, SizeOf(UseBlockSpacing));
    Stream.Write(UseStartAngle, SizeOf(UseStartAngle));
    Stream.Write(StartAngle, SizeOf(StartAngle));
    Stream.Write(UseEndAngle, SizeOf(UseEndAngle));
    Stream.Write(EndAngle, SizeOf(EndAngle));
    Stream.Write(AlignWallLength, SizeOf(AlignWallLength));
    SaveStrStream(Stream, 'EXT.0');
    Version := 1;
    Stream.Write(Version, SizeOf(Version));
    SaveInt32Stream(Stream, CastleWalls.Count);
    for Index := 0 to CastleWalls.Count - 1 do
    begin
      Wall := TXCastleWall(CastleWalls.Get(Index));
      SaveStrStream(Stream, Wall.Block.FGameObjectCustomName);
      Endpoint := Wall.Start;
      Stream.Write(Endpoint, SizeOf(Endpoint));
      Endpoint := Wall.Finish;
      Stream.Write(Endpoint, SizeOf(Endpoint));
    end;
  end;
end;
{ @end $746D94 }

{ @routine $74702C TXWallConstructor_AfterLoading }
procedure TXWallConstructor.AfterLoading;
var
  PlayerName: AnsiString;
  CastleIndex, BlockIndex: Integer;
begin
  DeleteWrongCastles;
  SetUndefinedVariations;
  for CastleIndex := 0 to Castles.Count - 1 do
    with Castles.GetCastle(CastleIndex).FMainWallBlocks do
    begin
      CurrentCastle := Castles.GetCastle(CastleIndex);
      PlayerName := Castles.GetCastle(CastleIndex).FPlayerName;
      for BlockIndex := 0 to Count - 1 do
      begin
        if CurrentCastleType.GetMainWallBlockByName(GetMainWallBlock(BlockIndex).FName) <> nil then
          GetMainWallBlock(BlockIndex).FCurrentVariation :=
            CurrentCastleType.GetMainWallBlockByName(GetMainWallBlock(BlockIndex).FName).FBlockVariations.GetBlockVariationByName(
              GetMainWallBlock(BlockIndex).FVariationName);
        GetMainWallBlock(BlockIndex).FPreviousBlock :=
          GetMainWallBlockByCustomName(GetMainWallBlock(BlockIndex).FPreviousCustomName);
        GetMainWallBlock(BlockIndex).FNextBlock :=
          GetMainWallBlockByCustomName(GetMainWallBlock(BlockIndex).FNextCustomName);
      end;
    end;
end;
{ @end $74702C }

{ @routine $747194 TXWallConstructor_LoadFromBinStream }
procedure TXWallConstructor.LoadFromBinStream(Stream: TStream);
var
  Name: AnsiString;
  Version: Integer;
  Wall: TXCastleWall;
  Index: Integer;
  Endpoint: TAffineVector;
begin
  Reset;
  if Stream <> nil then
  begin
    if FProject <> nil then
      Players := TXProject(FProject).FPlayers;
    if CastleTypes = nil then
      CastleTypes := TXCastleCollection.Create
    else
      CastleTypes.Clear;
    CastleTypes.LoadFromFile(TXProject(FProject).Resources.FCastleTypesFileName);
    CastleTypes.LoadVariationsFromFile(TXProject(FProject).Resources.FCastleVariationsFileName);
    Castles.LoadFromBinStream(Stream);
    Name := LoadStrStream(Stream);
    CurrentCastle := Castles.GetCastleByName(Name);
    Name := LoadStrStream(Stream);
    if CurrentCastle <> nil then
      SelectedBlock := CurrentCastle.GetMainWallBlockByName(Name)
    else
      SelectedBlock := nil;
    Name := LoadStrStream(Stream);
    if CurrentCastleType <> nil then
      StartBlock := CurrentCastleType.GetMainWallBlockByName(Name)
    else
      StartBlock := nil;
    Name := LoadStrStream(Stream);
    if CurrentCastleType <> nil then
      WallTemplate := CurrentCastleType.GetMainWallBlockByName(Name)
    else
      WallTemplate := nil;
    Name := LoadStrStream(Stream);
    if CurrentCastleType <> nil then
      EndBlock := CurrentCastleType.GetMainWallBlockByName(Name)
    else
      EndBlock := nil;
    Stream.Read(FConstructorMode, SizeOf(FConstructorMode));
    Stream.Read(SelectionCount, SizeOf(SelectionCount));
    Name := LoadStrStream(Stream);
    SelectedCastleType := CastleTypes.GetCastleByName(Name);
    Name := LoadStrStream(Stream);
    if CurrentCastleType <> nil then
      StartTemplate := CurrentCastleType.GetMainWallBlockByName(Name)
    else
      StartTemplate := nil;
    Name := LoadStrStream(Stream);
    if CurrentCastleType <> nil then
      WallTemplate := CurrentCastleType.GetMainWallBlockByName(Name)
    else
      WallTemplate := nil;
    Name := LoadStrStream(Stream);
    if CurrentCastleType <> nil then
      EndTemplate := CurrentCastleType.GetMainWallBlockByName(Name)
    else
      EndTemplate := nil;
    Stream.Read(PlacementOrigin, SizeOf(PlacementOrigin));
    Stream.Read(UseBlockSpacing, SizeOf(UseBlockSpacing));
    Stream.Read(UseStartAngle, SizeOf(UseStartAngle));
    Stream.Read(StartAngle, SizeOf(StartAngle));
    Stream.Read(UseEndAngle, SizeOf(UseEndAngle));
    Stream.Read(EndAngle, SizeOf(EndAngle));
    Stream.Read(AlignWallLength, SizeOf(AlignWallLength));
    if IsStrStream(Stream, 'EXT.0', True) then
    begin
      Stream.Read(Version, SizeOf(Version));
      if Version >= 1 then
        for Index := 0 to LoadInt32Stream(Stream) - 1 do
        begin
          Wall := TXCastleWall.Create;
          Wall.Block := GetWallBlockByGameObjectCustomName(LoadStrStream(Stream));
          Stream.Read(Endpoint, SizeOf(Endpoint));
          Wall.Start := Endpoint;
          Stream.Read(Endpoint, SizeOf(Endpoint));
          Wall.Finish := Endpoint;
          if Wall.Block = nil then
          begin
            Wall.Free;
            Continue;
          end;
          CastleWalls.Add(Wall);
          Wall.Update(Self);
        end;
    end;
  end;
  AfterLoading;
end;
{ @end $747194 }

{ @routine $74753C TXWallConstructor_Reset }
procedure TXWallConstructor.Reset;
begin
  CurrentCastle := nil;
  Castles.Clear;
  CastleWalls.Clean;
end;
{ @end $74753C }

{ @routine $747558 TXWallConstructor_GetWallBlockByGameObjectCustomName }
function TXWallConstructor.GetWallBlockByGameObjectCustomName(Name: AnsiString): TXMainWallBlockItem;
var
  CastleIndex, BlockIndex: Integer;
  Castle: TXCastleItem;
begin
  for CastleIndex := 0 to Castles.Count - 1 do
  begin
    Castle := Castles.GetCastle(CastleIndex);
    for BlockIndex := 0 to Castle.FMainWallBlocks.Count - 1 do
    begin
      Result := Castle.FMainWallBlocks.GetMainWallBlock(BlockIndex);
      if SameText(Result.FGameObjectCustomName, Name) then
        Exit;
    end;
  end;
  Result := nil;
end;
{ @end $747558 }

{ @routine $747610 TXWallConstructor_IsSegmentWallsIntersect }
function TXWallConstructor.IsSegmentWallsIntersect(Start, Finish: TAffineVector; var Intersection: TAffineVector): Boolean;
var
  WallStart, WallFinish, Axis, OtherStart, OtherFinish: TAffineVector;
  Extension, X, Z, CrossX, CrossZ, Nearest: Single;
  StartJoined, FinishJoined: Boolean;
  I, J: Integer;
begin
  Result := False;
  Nearest := 3.4e38;
  Intersection := NullVector;
  for I := 0 to CastleWalls.Count - 1 do
  begin
    WallStart := TXCastleWall(CastleWalls.Get(I)).Start;
    WallFinish := TXCastleWall(CastleWalls.Get(I)).Finish;
    Axis := VectorSubtract(WallFinish, WallStart);
    NormalizeVector(Axis);
    Extension := TXCastleWall(CastleWalls.Get(I)).Block.FSize;
    Extension := 2 * Extension;
    WallStart := VectorSubtract(WallStart, VectorScale(Axis, Extension));
    WallFinish := VectorAdd(WallFinish, VectorScale(Axis, Extension));
    if LineIntersection(Start[0], Start[2], Finish[0], Finish[2],
      WallStart[0], WallStart[2], WallFinish[0], WallFinish[2], X, Z) then
    begin
      StartJoined := False;
      FinishJoined := False;
      for J := 0 to CastleWalls.Count - 1 do
      begin
        if I <> J then
        begin
          OtherStart := TXCastleWall(CastleWalls.Get(J)).Start;
          OtherFinish := TXCastleWall(CastleWalls.Get(J)).Finish;
          Axis := VectorSubtract(OtherFinish, OtherStart);
          NormalizeVector(Axis);
          Extension := TXCastleWall(CastleWalls.Get(J)).Block.FSize;
          Extension := 2 * Extension;
          OtherStart := VectorSubtract(OtherStart, VectorScale(Axis, Extension));
          OtherFinish := VectorAdd(OtherFinish, VectorScale(Axis, Extension));
          if LineIntersection(WallStart[0], WallStart[2], X, Z,
            OtherStart[0], OtherStart[2], OtherFinish[0], OtherFinish[2], CrossX, CrossZ) then StartJoined := True;
          if LineIntersection(WallFinish[0], WallFinish[2], X, Z,
            OtherStart[0], OtherStart[2], OtherFinish[0], OtherFinish[2], CrossX, CrossZ) then FinishJoined := True;
          if StartJoined and FinishJoined then Break;
        end;
      end;
      if StartJoined and FinishJoined then
        if VectorDistance2D(Start, AffineVectorMake(X, 0, Z)) < Nearest then
        begin
          Nearest := VectorDistance2D(Start, AffineVectorMake(X, 0, Z));
          Intersection := AffineVectorMake(X, 0, Z);
        end;
      Result := True;
    end;
  end;
end;
{ @end $747610 }

{ @routine $74797C TXWallConstructor_IsPointInsideCastle }
function TXWallConstructor.IsPointInsideCastle(Position: TAffineVector): Boolean;
var
  MapWidth, MapHeight, I, J: Integer;
  BoundaryPoint, Hit: TAffineVector;
begin
  Result := True;
  with TXProject(FProject).FMap do
  begin
    MapWidth := FWidth;
    MapHeight := FHeight;
  end;
  for I := 0 to 2 do
    for J := 0 to 2 do
      if (I <> 1) or (J <> 1) then
      begin
        BoundaryPoint := AffineVectorMake(-MapWidth div 2 + I * MapWidth div 2, 0, -MapHeight div 2 + J * MapHeight div 2);
        if not IsSegmentWallsIntersect(Position, BoundaryPoint, Hit) then
        begin
          Result := False;
          Exit;
        end;
      end;
end;
{ @end $74797C }

{ @routine $747A50 TXWallConstructor_BreakWallByGameObjectCustomName }
procedure TXWallConstructor.BreakWallByGameObjectCustomName(Name: AnsiString);
var
  Previous, Next, Block: TXMainWallBlockItem;
  ObjectAtCut, PreviousObject, NextObject: TOSWBaseSceneObject;
  OldWall, Before, After: TXCastleWall;
  WallIndex: Integer;
  Axis, SwapPoint: TAffineVector;
  UnusedVector: TAffineVector;
  HalfWidth: Single;
  Edge: TXMainWallBlockItem;
begin
  Block := GetWallBlockByGameObjectCustomName(Name);
  if Block <> nil then
  begin
    HalfWidth := GetGameObjectByWallBlock(Block).AxisAlignedBoundingBox.Max[0];
    OldWall := GetWallByWallBlock(Block);
    Before := nil;
    After := nil;
    Previous := Block.FPreviousBlock;
    Next := Block.FNextBlock;
    if Previous <> nil then Previous.FNextBlock := nil;
    if Next <> nil then Next.FPreviousBlock := nil;
    Block.FNextBlock := nil;
    Block.FPreviousBlock := nil;
    if Block <> nil then ObjectAtCut := GetGameObjectByWallBlock(Block)
    else ObjectAtCut := nil;
    if Previous <> nil then PreviousObject := GetGameObjectByWallBlock(Previous)
    else PreviousObject := nil;
    if Next <> nil then NextObject := GetGameObjectByWallBlock(Next)
    else NextObject := nil;
    if Previous <> nil then
    begin
      Before := TXCastleWall.Create;
      Before.Start := OldWall.Start;
      Before.Finish := OldWall.Finish;
      Before.Block := OldWall.Block;
      Edge := Previous;
      while (Edge.FPreviousBlock <> nil) and (Edge.FPreviousBlock.FBlockType = btWall) do
        Edge := Edge.FPreviousBlock;
      Axis := VectorSubtract(ObjectAtCut.FPosition.AsAffineVector, PreviousObject.FPosition.AsAffineVector);
      NormalizeVector(Axis);
      if Next <> nil then
      begin
        if Edge = Before.Block then
        begin
          Before.Finish := VectorCombine(PreviousObject.FPosition.AsAffineVector, YVector, 3.25);
          Before.Finish := VectorAdd(Before.Finish, VectorScale(Axis, HalfWidth));
        end
        else
        begin
          Before.Block := Previous;
          Before.Start := VectorCombine(PreviousObject.FPosition.AsAffineVector, YVector, 3.25);
          Before.Start := VectorAdd(Before.Start, VectorScale(Axis, HalfWidth));
        end;
      end
      else
      begin
        Before.Block := Previous;
        if VectorDistance2D(PreviousObject.FPosition.AsAffineVector, Before.Start) <
          VectorDistance2D(PreviousObject.FPosition.AsAffineVector, Before.Finish) then
        begin
          Before.Start := VectorCombine(PreviousObject.FPosition.AsAffineVector, YVector, 3.25);
          Before.Start := VectorAdd(Before.Start, VectorScale(Axis, HalfWidth));
        end
        else
        begin
          Before.Finish := VectorCombine(PreviousObject.FPosition.AsAffineVector, YVector, 3.25);
          Before.Finish := VectorAdd(Before.Finish, VectorScale(Axis, HalfWidth));
        end;
      end;
    end;
    if Next <> nil then
    begin
      After := TXCastleWall.Create;
      After.Start := OldWall.Start;
      After.Finish := OldWall.Finish;
      After.Block := OldWall.Block;
      Edge := Next;
      while (Edge.FNextBlock <> nil) and (Edge.FNextBlock.FBlockType = btWall) do
        Edge := Edge.FNextBlock;
      Axis := VectorSubtract(ObjectAtCut.FPosition.AsAffineVector, NextObject.FPosition.AsAffineVector);
      NormalizeVector(Axis);
      if Previous <> nil then
      begin
        if Edge = After.Block then
        begin
          After.Finish := VectorCombine(NextObject.FPosition.AsAffineVector, YVector, 3.25);
          After.Finish := VectorAdd(After.Finish, VectorScale(Axis, HalfWidth));
        end
        else
        begin
          After.Block := Next;
          After.Start := VectorCombine(NextObject.FPosition.AsAffineVector, YVector, 3.25);
          After.Start := VectorAdd(After.Start, VectorScale(Axis, HalfWidth));
        end;
      end
      else
      begin
        After.Block := Next;
        if VectorDistance2D(ObjectAtCut.FPosition.AsAffineVector, After.Start) <
          VectorDistance2D(ObjectAtCut.FPosition.AsAffineVector, After.Finish) then
        begin
          After.Start := VectorCombine(NextObject.FPosition.AsAffineVector, YVector, 3.25);
          After.Start := VectorAdd(After.Start, VectorScale(Axis, HalfWidth));
        end
        else
        begin
          After.Finish := VectorCombine(NextObject.FPosition.AsAffineVector, YVector, 3.25);
          After.Finish := VectorAdd(After.Finish, VectorScale(Axis, HalfWidth));
        end;
      end;
    end;
    if (Before <> nil) and (After <> nil) then
    begin
      if VectorAngleCosine(VectorSubtract(Before.Start, After.Start), VectorSubtract(Before.Start, After.Finish)) < 0 then
      begin
        SwapPoint := After.Finish;
        After.Finish := Before.Start;
        Before.Start := SwapPoint;
        Previous := After.Block;
        After.Block := Before.Block;
        Before.Block := Previous;
      end;
      if VectorAngleCosine(VectorSubtract(Before.Finish, After.Start), VectorSubtract(Before.Finish, After.Finish)) < 0 then
      begin
        SwapPoint := After.Start;
        After.Start := Before.Finish;
        Before.Finish := SwapPoint;
      end;
    end;
    if Before <> nil then
    begin
      Before.Update(nil);
      CastleWalls.Push(Before);
    end;
    if After <> nil then
    begin
      After.Update(nil);
      CastleWalls.Push(After);
    end;
    if OldWall <> nil then
    begin
      OldWall.MergeCells(Before, After);
      WallIndex := CastleWalls.IndexOf(OldWall);
      CastleWalls.DeleteAndFree(WallIndex);
    end;
    Block.Free;
  end;
end;
{ @end $747A50 }

{ @routine $7481E0 TXWallConstructor_GetWallByWallBlock }
function TXWallConstructor.GetWallByWallBlock(Block: TXMainWallBlockItem): TXCastleWall;
var
  UnusedLocal: array[0..27] of Byte;
  FirstBlock, LastBlock: TXMainWallBlockItem;
  Index: Integer;
begin
  Result := nil;
  if Block <> nil then
  begin
    FirstBlock := Block;
    while (FirstBlock.FPreviousBlock <> nil) and (FirstBlock.FPreviousBlock.FBlockType = btWall) do
      FirstBlock := FirstBlock.FPreviousBlock;
    LastBlock := Block;
    while (LastBlock.FNextBlock <> nil) and (LastBlock.FNextBlock.FBlockType = btWall) do
      LastBlock := LastBlock.FNextBlock;
    for Index := CastleWalls.Count - 1 downto 0 do
    begin
      Result := TXCastleWall(CastleWalls.Get(Index));
      if (Result.Block = FirstBlock) or (Result.Block = LastBlock) then
        Exit;
    end;
    Result := CreateWallByWallBlocks(FirstBlock, LastBlock);
  end;
end;
{ @end $7481E0 }

{ @routine $748254 TXWallConstructor_CreateWallByWallBlocks }
function TXWallConstructor.CreateWallByWallBlocks(FirstBlock, LastBlock: TXMainWallBlockItem): TXCastleWall;
var
  FirstObject, LastObject: TXGameObject;
  BlockObject: TOSWBaseSceneObject;
  HasPrevious, HasNext: Boolean;
  HalfWidth: Single;
  Across, Opposite: TAffineVector;
  Bounds: TAABB;
begin
  Result := nil;
  if (FirstBlock = nil) or (LastBlock = nil) then Exit;
  Result := TXCastleWall.Create;
  BlockObject := GetGameObjectByWallBlock(FirstBlock);
  Bounds := BlockObject.AxisAlignedBoundingBox;
  HalfWidth := Bounds.Max[0];
  HasPrevious := Assigned(FirstBlock.FPreviousBlock);
  HasNext := Assigned(LastBlock.FNextBlock);
  FirstObject := GetGameObjectByWallBlock(FirstBlock);
  LastObject := GetGameObjectByWallBlock(LastBlock);
  Across := BlockObject.FUp.AsAffineVector;
  RotateVectorAroundY(Across, Pi / 2);
  Opposite := VectorNegate(Across);
  if VectorDotProduct(FirstObject.GetVirtualDirectionTransformed,
    VectorDirection(FirstObject.FPosition.AsAffineVector, LastObject.FPosition.AsAffineVector)) < 0 then
  begin
    Result.Block := FirstBlock;
    Result.Start := VectorCombine(FirstObject.FPosition.AsAffineVector, YVector, 3.25);
    Result.Start := VectorAdd(Result.Start, VectorScale(Across, HalfWidth));
    Result.Finish := VectorCombine(LastObject.FPosition.AsAffineVector, YVector, 3.25);
    Result.Finish := VectorAdd(Result.Finish, VectorScale(Opposite, HalfWidth));
  end
  else
  begin
    Result.Block := LastBlock;
    Result.Start := VectorCombine(LastObject.FPosition.AsAffineVector, YVector, 3.25);
    Result.Start := VectorAdd(Result.Start, VectorScale(Opposite, HalfWidth));
    Result.Finish := VectorCombine(FirstObject.FPosition.AsAffineVector, YVector, 3.25);
    Result.Finish := VectorAdd(Result.Finish, VectorScale(Across, HalfWidth));
  end;
  Result.Update(Self);
  CastleWalls.Push(Result);
end;
{ @end $748254 }

// @unit-initialization $748554
// @unit-finalization $748524
initialization
finalization
end.
