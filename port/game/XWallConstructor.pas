unit XWallConstructor;
{$I oc3.inc}

{ Castle wall constructor of the editor and of the scripts (native unit XWallConstructor, 0x74516C..0x74855B).
  Every routine is translated from the disassembly of the game binary; float types and the evaluation order of
  float expressions follow the x87 code. The block/castle/wall item classes come from XCastleCollection. }

interface

uses Classes, OSWMisc, OSWPersistentClasses, OSWVectorTypes, XCastleCollection, XGameObject, XPlayer;

type
  TXWallConstructor = class(TObject)
  public
    FProject: TObject;                           { 04 TXProject (XProject's interface reaches this unit) }
    Member0398: TAffineVector;                   { 08 previous picked point }
    Member1047: TAffineVector;                   { 14 current picked point }
    Member0397: String;                          { 20 previous object name }
    Member1046: String;                          { 24 current object name }
    FPlayers: TOSWCadenceAbleComponent;          { 28 TXPlayers }
    FCastleTypes: TXCastleCollection;            { 2C }
    FCastles: TXCastleCollection;                { 30 }
    FCurrentCastle: TXCastleItem;                { 34 }
    Member1166: TXMainWallBlockItem;             { 38 }
    Member1195: TXMainWallBlockItem;             { 3C }
    EndBlock: TXMainWallBlockItem;               { 40 }
    Member1167: TXCastleItem;                    { 44 castle type }
    Member1198: TXMainWallBlockItem;             { 48 }
    Member1265: TXMainWallBlockItem;             { 4C wall segment type }
    Member0088: TXMainWallBlockItem;             { 50 }
    FConstructorMode: Byte;                      { 54 }
    SelectionCount: Integer;                     { 58 }
    Member1104: TAffineVector;                   { 5C }
    Member1102: Boolean;                         { 68 }
    Member1239: Boolean;                         { 69 }
    Member1247: Boolean;                         { 6A }
    StartAngle: Single;                          { 6C }
    Member1243: Boolean;                         { 70 }
    EndAngle: Single;                            { 74 }
    Member0006: Boolean;                         { 78 }
    Member0045: TPersistentObjectList;           { 7C TXCastleWall }
    constructor Create;                                                               { 0x74516C }
    destructor Destroy; override;                                                     { 0x745220 }
    function GetCurrentMainWallBlock: TXMainWallBlockItem;                            { 0x745268 }
    function GetCurrentMainWallBlockType: TXMainWallBlockItem;                        { 0x745298 }
    function Sub_00745268: TXMainWallBlockItem; inline;
    function Sub_00745298: TXMainWallBlockItem; inline;
    procedure Sub_007452B8(var V: TAffineVector);                                     { 0x7452B8 }
    function Sub_007452D0(const Name: AnsiString): TXCastleItem;                      { 0x7452D0 add castle }
    function Sub_00745340: Boolean;                                                   { 0x745340 }
    function Sub_00745378(Apply: Boolean): Boolean;                                   { 0x745378 }
    function Sub_00745528(Index: Integer): TXPlayer;                                  { 0x745528 }
    function Sub_00745560(const Name: AnsiString): TXPlayer;                          { 0x745560 }
    function Sub_00745584(Block: TXMainWallBlockItem): TXGameObject;                  { 0x745584 }
    function Sub_007455B0: TXCastleItem;                                              { 0x7455B0 }
    function Sub_007455CC(Player: TXPlayer; RaceName, BaseName: AnsiString;
      Position: TAffineVector): TXGameObject;                                         { 0x7455CC }
    function Sub_00745654(Player: TXPlayer; RaceName, BaseName: AnsiString;
      Position: TAffineVector; Up: TVector): TXGameObject;                            { 0x745654 }
    procedure Sub_007456E4(var Block: TXMainWallBlockItem; Variation: TXBlockVariationItem); { 0x7456E4 }
    procedure Sub_00745A98(var Block: TXMainWallBlockItem; Index: Integer);           { 0x745A98 }
    procedure Sub_00745AE0;                                                           { 0x745AE0 }
    procedure Sub_00745AF4(const Src: TAffineVector; var Dst: TAffineVector);         { 0x745AF4 }
    function Sub_00745B10(Build: Boolean; X, Z: Single): TXMainWallBlockItem;         { 0x745B10 }
    function Sub_007464A4(Variation: TXBlockVariationItem; Build: Boolean;
      X, Z: Single): TXMainWallBlockItem;                                             { 0x7464A4 }
    procedure Sub_007464E0(A, B: TXMainWallBlockItem; WallType: TXMainWallBlockItem); { 0x7464E0 }
    procedure Sub_007468C4(Block: TXMainWallBlockItem; Variation: TXBlockVariationItem); { 0x7468C4 }
    procedure Sub_00746994(Block: TXMainWallBlockItem);                               { 0x746994 }
    procedure Sub_00746AD8;                                                           { 0x746AD8 }
    procedure Sub_00746B04;                                                           { 0x746B04 }
    procedure Sub_00746C24;                                                           { 0x746C24 }
    procedure Sub_00746D94(Stream: TStream);                                          { 0x746D94 save }
    procedure Sub_0074702C;                                                           { 0x74702C }
    procedure Sub_00747194(Stream: TStream);                                          { 0x747194 load }
    procedure Sub_0074753C;                                                           { 0x74753C }
    function Sub_00747558(const Name: AnsiString): TXMainWallBlockItem;               { 0x747558 }
    function Sub_00747610(const A, B: TAffineVector; var Hit: TAffineVector): Boolean; { 0x747610 }
    function Sub_0074797C(const P: TAffineVector): Boolean;                           { 0x74797C }
    procedure Sub_00747A50(const Name: AnsiString);                                   { 0x747A50 }
    function Sub_007481E0(Block: TXMainWallBlockItem): TXCastleWall;                  { 0x7481E0 }
    function Sub_00748254(A, B: TXMainWallBlockItem): TXCastleWall;                   { 0x748254 }
    property FField30: TXCastleCollection read FCastles;
    property Field_30: TXCastleCollection read FCastles;
  end;

{ 0x747558 in function form (callers pass the constructor first) }
function Sub_00747558(WC: TXWallConstructor; const Name: AnsiString): TXMainWallBlockItem;

implementation

uses D7Compare, SysUtils, Math, OSWGeometry, OSWScene, XMath, ValueReader, XProject, XRace, XManager, XPicked,
  XResource, XMap, XTerrain;

const
  cHalfPiBits: LongWord = $3FC90FDB;             { pushed Single 1.5707964 }
  cMaxDistBits: LongWord = $7F7FC99E;            { initial nearest distance 3.4E38 }
  cWallHeight: Single = 3.25;                    { 0x40500000 }
  cExtTag: AnsiString = 'EXT.0';                 { 0x747024 / 0x747534 }

{ Single -> Extended without rounding (the game divides in the x87 register before Ceil) }
function ToExt(S: Single): Extended; inline;
begin
  Result := S;
end;

function HalfPi: Single; inline;
begin
  Result := PSingle(@cHalfPiBits)^;
end;

function Sub_00747558(WC: TXWallConstructor; const Name: AnsiString): TXMainWallBlockItem;
begin
  Result := WC.Sub_00747558(Name);
end;

{ ---------------------------------------------------------------- TXWallConstructor }

constructor TXWallConstructor.Create;
begin
  FCastleTypes := TXCastleCollection.Create;
  FCastles := TXCastleCollection.Create;
  FProject := nil;
  Sub_00746AD8;
  SelectionCount := 0;
  Member1167 := nil;
  Member1198 := nil;
  Member1265 := nil;
  Member0088 := nil;
  Member1104 := Sub_004A2188(0, 0, 0);
  Member1239 := True;
  Member1247 := False;
  StartAngle := 0;
  Member0045 := TPersistentObjectList.Create;
end;

destructor TXWallConstructor.Destroy;
begin
  Member0045.Sub_0089E1B4;
  FCastleTypes.Free;
  FCastles.Free;
  FProject := nil;
  inherited Destroy;
end;

function TXWallConstructor.GetCurrentMainWallBlock: TXMainWallBlockItem;
begin
  if FCurrentCastle.MainWallBlocks.Count > 0 then
    Result := FCurrentCastle.Sub_0074A008(FCurrentCastle.MainWallBlocks.Count - 1)
  else
    Result := nil;
end;

function TXWallConstructor.GetCurrentMainWallBlockType: TXMainWallBlockItem;
var
  N: AnsiString;
begin
  N := GetCurrentMainWallBlock.Name;
  Result := Sub_007455B0.MainWallBlocks.Sub_00749D14(N);
end;

function TXWallConstructor.Sub_00745268: TXMainWallBlockItem;
begin
  Result := GetCurrentMainWallBlock;
end;

function TXWallConstructor.Sub_00745298: TXMainWallBlockItem;
begin
  Result := GetCurrentMainWallBlockType;
end;

procedure TXWallConstructor.Sub_007452B8(var V: TAffineVector);
var
  I: Integer;
begin
  for I := 0 to 2 do
    V[I] := 20000;
end;

function TXWallConstructor.Sub_007452D0(const Name: AnsiString): TXCastleItem;
begin
  Result := TXCastleItem(FCastles.Add);
  Result.Sub_0074A0D0(FCastleTypes.Sub_0074A2E4(Name));
  FCurrentCastle := Result;
  Sub_00746AD8;
end;

function TXWallConstructor.Sub_00745340: Boolean;
begin
  Result := False;
  if Sub_004A31FC(Member1047) > 20000.0 then
    Result := True
  else if Sub_004A31FC(Member0398) > 20000.0 then
    Result := True;
end;

function TXWallConstructor.Sub_00745378(Apply: Boolean): Boolean;
var
  Picked: TXPickedObjects;
  GO: TXGameObject;
  Block: TXMainWallBlockItem;
  I: Integer;
  Pos: TVector;
  H: Single;
begin
  Result := False;
  GO := nil;
  Picked := TXProject(FProject).FEditManager.FPickedObjects;
  if Picked.Sub_0075E0F4 > 0 then
  begin
    for I := 0 to Picked.FObjects.Count - 1 do
      if Picked.FObjects.Sub_0089DF30(I) is TXGameObject then
        GO := TXGameObject(Picked.FObjects.Sub_0089DF30(I));
    if GO <> nil then
    begin
      Block := FCastles.Sub_0074A508(GO.Sub_007C7D48);
      if Block <> nil then
      begin
        Result := True;
        if Block.FKind <> 0 then
        begin
          SelectionCount := Sub_004A6D10(SelectionCount + 1, 2);
          if Apply then
          begin
            Member0398 := Member1047;
            Sub_004A21A0(Member1047, GO.Sub_004CA428);
            Pos := GO.Sub_004CA428;
            H := TXProject(FProject).GetTerrain.Sub_0080FFE0(Pos[0], -GO.Sub_004CA428[2]);
            Member1047[1] := GO.Sub_007CA844 + H;
            Member0397 := Member1046;
            Member1046 := GO.Sub_007C7D48;
          end;
        end;
      end;
    end;
  end;
end;

function TXWallConstructor.Sub_00745528(Index: Integer): TXPlayer;
begin
  Result := nil;
  if (Index > -1) and (Index < FCastles.Count) then
    Result := TXPlayers(FPlayers).Sub_0078F90C(FCastles.Sub_0074A2B8(Index).playername);
end;

function TXWallConstructor.Sub_00745560(const Name: AnsiString): TXPlayer;
var
  C: TXCastleItem;
begin
  Result := nil;
  C := FCastles.Sub_0074A2E4(Name);
  if C <> nil then
    Result := TXPlayers(FPlayers).Sub_0078F90C(C.playername);
end;

function TXWallConstructor.Sub_00745584(Block: TXMainWallBlockItem): TXGameObject;
var
  P: TXPlayer;
begin
  if Block = nil then
  begin
    Result := nil;
    Exit;
  end;
  P := TXPlayers(FPlayers).Sub_0078F90C(Block.Castle.playername);
  if P = nil then
    Result := nil
  else
    Result := P.Sub_0078E3F4(Block.FObjectName);
end;

function TXWallConstructor.Sub_007455B0: TXCastleItem;
begin
  Result := nil;
  if FCurrentCastle <> nil then
    Result := FCastleTypes.Sub_0074A2E4(FCurrentCastle.Name);
end;

function TXWallConstructor.Sub_007455CC(Player: TXPlayer; RaceName, BaseName: AnsiString;
  Position: TAffineVector): TXGameObject;
begin
  Result := Player.Sub_0078EC3C(RaceName, BaseName, Position, 0, 0, 0, 0, 0, 0, 0);
end;

{ The TVector parameter is copied by the game and never read. }
function TXWallConstructor.Sub_00745654(Player: TXPlayer; RaceName, BaseName: AnsiString;
  Position: TAffineVector; Up: TVector): TXGameObject;
begin
  Result := Player.Sub_0078EC3C(RaceName, BaseName, Position, 0, 0, 0, 0, 0, 0, 0);
end;

procedure TXWallConstructor.Sub_007456E4(var Block: TXMainWallBlockItem; Variation: TXBlockVariationItem);
var
  GO, Child: TXGameObject;
  T: TXMainWallBlockItem;
  W: TXWallBlockItem;
  V28: TXBlockVariationItem;
  I, J: Integer;
  S20, S6C, S94: AnsiString;
  P40, V50, U7C: TVector;
  A5C, A68: TAffineVector;
  L14, L18, L90: Single;
  E8C: Extended;
begin
  if (Block = nil) or (Variation = nil) then
    Exit;
  if Sub_00745560(FCurrentCastle.Name) = nil then
    Exit;
  Block.Sub_00749A58;
  GO := TXGameObject(Sub_00745584(Block));
  if GO = nil then
    Exit;
  for I := GO.Sub_007CCC18 - 1 downto 0 do
  begin
    S6C := GO.Sub_007CCE00(I).Sub_007C7DB8;
    T := Sub_007455B0.MainWallBlocks.Sub_00749DA0(S6C);
    if (T = nil) or (T.FKind <> 0) then
      GO.Sub_007CCE00(I).Free;
  end;
  for I := 0 to Variation.IncludedWallBlocks.Count - 1 do
  begin
    if Variation.IncludedWallBlocks[I] = nil then
      Continue;
    S20 := TXWallBlockItem(Variation.IncludedWallBlocks[I]).BaseName;
    GO.Sub_007C5238(S20, TXRace(TXPlayer(GO.FOwnerPlayer).FRace).FName, nil, nil, nil, nil, nil, nil, nil);
    P40 := GO.Sub_007CCE00(GO.Sub_007CCC18 - 1).Sub_004CA428;
    W := TXWallBlockItem(Variation.IncludedWallBlocks[I]);
    Sub_004A225C(V50, W.OffsetX, W.OffsetY, W.OffsetZ, 0);
    U7C := GO.Sub_004CA3B8;
    Sub_004A21A0(A5C, U7C);
    Sub_004A2A60(XVector, A5C, A68);
    L14 := Sub_004A3528(XVector, A5C);
    E8C := Sub_004A6AF8(A68[1]);
    L90 := Sub_004A31FC(A68);
    L18 := E8C * (L90 / Sub_004A31FC(A5C));
    Sub_004A3AC4(V50, PAffineVector(@YHmgVector)^, -Sub_0050DBF0(L18, L14));
    Sub_004A2430(P40, V50);
    GO.Sub_007CCE00(GO.Sub_007CCC18 - 1).Sub_004CA444(P40);
    if FCastleTypes.Sub_0074A444(W.Name) <> nil then
    begin
      Child := GO.Sub_007CCE00(GO.Sub_007CCC18 - 1);
      for J := Child.Sub_007CCC18 - 1 downto 0 do
      begin
        S94 := Child.Sub_007CCE00(J).Sub_007C7DB8;
        T := Sub_007455B0.MainWallBlocks.Sub_00749DA0(S94);
        if (T = nil) or (T.FKind <> 0) then
          Child.Sub_007CCE00(J).Free;
      end;
      V28 := FCastleTypes.Sub_0074A444(W.Name).BlockVariations.Sub_007492C4(0);
      for J := 0 to V28.IncludedWallBlocks.Count - 1 do
        Child.Sub_007C5238(TXWallBlockItem(V28.IncludedWallBlocks[J]).BaseName,
          TXRace(TXPlayer(GO.FOwnerPlayer).FRace).FName, nil, nil, nil, nil, nil, nil, nil);
    end;
  end;
  Block.VariationName := Variation.Name;
  Block.CurrentVariation := Variation;
end;

procedure TXWallConstructor.Sub_00745A98(var Block: TXMainWallBlockItem; Index: Integer);
var
  T: TXMainWallBlockItem;
begin
  T := Sub_007455B0.MainWallBlocks.Sub_00749D14(Block.Name);
  if Index < T.BlockVariations.Count then
    Sub_007456E4(Block, T.BlockVariations.Sub_007492C4(Index));
end;

procedure TXWallConstructor.Sub_00745AE0;
begin
  TXProject(FProject).FEditManager.FPickedObjects.Sub_0075E0D0;   { virtual slot 3: Clear }
end;

procedure TXWallConstructor.Sub_00745AF4(const Src: TAffineVector; var Dst: TAffineVector);
begin
  Dst := Src;
  Dst[1] := 0;
end;

function TXWallConstructor.Sub_00745B10(Build: Boolean; X, Z: Single): TXMainWallBlockItem;
var
  Player: TXPlayer;
  GO, GO3C: TXGameObject;
  EndB, B1, L10, L14, L18: TXMainWallBlockItem;
  Coll: TXMainWallBlockCollection;
  Placed: Boolean;
  Bb0, Bbc, Ra4, P54, P60, D6C, V78: TAffineVector;
  V88, V98, Dcc: TVector;
  L20, L1C: Integer;
  L24, L28, L2C, L30, L34: Single;
  S: AnsiString;
begin
  Result := nil;
  if FCurrentCastle = nil then
    Exit;
  Player := TXPlayer(Sub_00745560(FCurrentCastle.Name));
  if Player = nil then
    Exit;
  Member1102 := False;
  Placed := False;
  L14 := nil;   // PORT: the game leaves [ebp-0x14]/[ebp-0x18] uninitialised when fewer than 2 segments are built
  L18 := nil;
  EndB := FCastles.Sub_0074A508(Member1046);
  FCastles.Sub_0074A508(Member0397);
  if FConstructorMode = 0 then
    EndBlock := Member1198
  else
    EndBlock := Member0088;
  Sub_00745AF4(Member0398, Bb0);
  Sub_00745AF4(Member1047, Bbc);
  Ra4 := Sub_004A2504(Bbc, Bb0);
  { 0x745BD5: the length of Ra4 is compared with EPSILON and the result is not used }
  Sub_004A2188(P60, X, 0, Z);
  P54 := P60;
  D6C := Sub_004A2504(P60, Member1047);
  D6C[1] := 0;
  L24 := Sub_004A31FC(D6C);
  if EndB <> nil then
    L24 := L24 - EndB.Size / 2;
  if EndBlock <> nil then
    L24 := L24 - EndBlock.Size / 2;
  Sub_004A328C(D6C);
  Sub_004A225C(V88, D6C[2], D6C[1], -D6C[0], 1);
  if Build then
  begin
    L20 := Ceil(ToExt(L24) / Member1265.Size);
    L24 := L20 * Member1265.Size;
    if EndB <> nil then
      L24 := EndB.Size / 2 + L24;
    if EndBlock <> nil then
      L24 := EndBlock.Size / 2 + L24;
    if Member1243 and (EndB <> nil) then
    begin
      GO3C := TXGameObject(Sub_00745584(GetCurrentMainWallBlock));
      if GO3C <> nil then
      begin
        GO3C.Sub_007CC578(D6C);
        Sub_004A227C(V88, D6C, 0);
        Dcc := GO3C.Sub_004CA360;
        Sub_004A3AC4(V88, PAffineVector(@Dcc)^, Pi * EndAngle / 180);
        Sub_004A21A0(D6C, V88);
        Sub_004A225C(V88, D6C[2], D6C[1], -D6C[0], 0);
      end;
    end;
    if Sub_004A31FC(Member1047) < 20000.0 then
    begin
      if not Member1239 then
      begin
        L24 := GetCurrentMainWallBlock.Size / 2 + EndBlock.Size / 2;
        L20 := 0;
      end;
      if Member0006 then
      begin
        Sub_004A368C(D6C, L24, Bb0);
        Ra4 := Sub_004A2338(Member1047, Bb0);
        Sub_004A21B4(P60, Ra4);
      end;
    end;
    L24 := L20 * Member1265.Size;
    if EndB <> nil then
      L24 := EndB.Size / 2 + L24;
    if EndBlock <> nil then
      L24 := EndBlock.Size / 2 + L24;
  end
  else
    L20 := 0;   // PORT: [ebp-0x20] is recomputed before every later read

  if not Sub_00745378(False) then
  begin
    if (Sub_004A31FC(Member1047) < 20000.0) and Member0006 then
    begin
      Sub_004A368C(D6C, L24, Ra4);
      P60 := Sub_004A2338(Member1047, Ra4);
      P54 := P60;
    end;
    if EndBlock = nil then
      Exit;
    Result := FCurrentCastle.MainWallBlocks.Sub_00749EC4(EndBlock);
    GO := TXGameObject(Sub_007455CC(Player, TXRace(Player.FRace).FName, GetCurrentMainWallBlock.BaseName, P60));
    if GO = nil then
      Exit;
    P60 := Player.Sub_0078E3E8(Player.Sub_0078EDEC - 1).FPosition.Sub_00890D28;
    Result.FPosition := P60;
    Member0398 := Member1047;
    Member1047 := P60;
    Member0397 := Member1046;
    Member1046 := Player.Sub_0078E3E8(Player.Sub_0078EDEC - 1).Sub_007C7D48;
    GetCurrentMainWallBlock.FObjectName := Player.Sub_0078E3E8(Player.Sub_0078EDEC - 1).Sub_007C7D48;
    Coll := FCurrentCastle.MainWallBlocks;
    Coll.Sub_00749CEC(Coll.Count - 1).Castle := FCurrentCastle;
    L10 := Coll.Sub_00749CEC(Coll.Count - 1);
    Sub_00745A98(L10, 0);
    if Member1247 then
    begin
      V98 := V88;
      Sub_004A3AC4(V98, PAffineVector(@YHmgVector)^, Pi * StartAngle / 180);
      if Sub_00745584(GetCurrentMainWallBlock) <> nil then
        TXGameObject(Sub_00745584(GetCurrentMainWallBlock)).Sub_004CA3D4(V98);
    end;
    Placed := True;
    Sub_004A2188(P54, P60[0], 0, P60[2]);
    Coll := FCurrentCastle.MainWallBlocks;
    Coll.Sub_00749CEC(Coll.Count - 1);
    SelectionCount := 0;
    Sub_00745AE0;
    Member1102 := True;
  end;
  if Placed then
  begin
    FCastles.Sub_0074A508(Member0397);
    Sub_004A35D4(D6C, -1);
  end;
  if not Placed and not Build then
    Exit;
  if Sub_00745340 then
    Exit;
  B1 := FCastles.Sub_0074A508(Member1046);
  EndB := FCastles.Sub_0074A508(Member0397);
  if (EndB = nil) or (B1 = nil) then
    Exit;
  Ra4 := Sub_004A2504(Member0398, Member1047);
  D6C := Sub_004A3308(Ra4);
  D6C[1] := 0;
  Sub_004A328C(D6C);
  Sub_00745AF4(Member0398, Bb0);
  Sub_00745AF4(Member1047, Bbc);
  Ra4 := Sub_004A2504(Bbc, Bb0);
  L28 := Sub_004A31FC(Ra4);
  L30 := B1.Size / 2;
  L24 := L28 - EndB.Size / 2 - B1.Size / 2;
  L20 := Ceil(ToExt(L24) / Member1265.Size);
  L2C := L20 * Member1265.Size;
  L34 := L30 - (L2C - L24) * L30 / (L28 - L24);
  Ra4 := Sub_004A368C(D6C, L34);
  V78 := Sub_004A2338(Member1047, Ra4);
  V78[1] := Sub_004A6B7C(Member1047[1], Member0398[1]);
  if not (Placed or Build) then
    Exit;
  if Member0006 then
    L24 := 0.5 * Member1265.Size
  else
    L24 := 0;
  for L1C := 0 to L20 - 1 do
  begin
    Sub_004A368C(D6C, L24, Bb0);
    Ra4 := Sub_004A2338(V78, Bb0);
    Sub_004A21B4(P60, Ra4);
    if Member0006 then
      Sub_004A368C(D6C, 0.0 * EndB.Size / 2, Ra4)
    else
      Sub_004A368C(D6C, Member1265.Size / 2, Ra4);
    Sub_004A23F8(P60, Ra4);
    FCurrentCastle.MainWallBlocks.Sub_00749EC4(Member1265);
    Coll := FCurrentCastle.MainWallBlocks;
    if L1C = 0 then
      L14 := Coll.Sub_00749CEC(Coll.Count - 1)
    else if L20 - 1 = L1C then
      L18 := Coll.Sub_00749CEC(Coll.Count - 1);
    Sub_00745654(Player, TXRace(Player.FRace).FName, Member1265.BaseName, P60, V88);
    Player.Sub_0078E3E8(Player.Sub_0078EDEC - 1).Sub_004CA3D4(V88);
    S := Player.Sub_0078E3E8(Player.Sub_0078EDEC - 1).Sub_007C7D48;
    FCurrentCastle.Sub_0074A008(FCurrentCastle.MainWallBlocks.Count - 1).FObjectName := S;
    Coll := FCurrentCastle.MainWallBlocks;
    Coll.Sub_00749CEC(Coll.Count - 1).Castle := FCurrentCastle;
    L10 := Coll.Sub_00749CEC(Coll.Count - 1);
    Sub_00745A98(L10, 0);
    if (B1 <> nil) and (B1.FKind = 0) and (GetCurrentMainWallBlock.FKind = 0) then
    begin
      B1.NextBlock := GetCurrentMainWallBlock;
      GetCurrentMainWallBlock.PreviousBlock := B1;
    end;
    B1 := GetCurrentMainWallBlock;
    L24 := L24 + Member1265.Size;
  end;
  Sub_00748254(L14, L18);
end;

function TXWallConstructor.Sub_007464A4(Variation: TXBlockVariationItem; Build: Boolean;
  X, Z: Single): TXMainWallBlockItem;
begin
  Result := Sub_00745B10(Build, X, Z);
  if Variation <> nil then
    Sub_007456E4(Result, Variation);
end;

procedure TXWallConstructor.Sub_007464E0(A, B: TXMainWallBlockItem; WallType: TXMainWallBlockItem);
var
  Player: TXPlayer;
  GO: TXGameObject;
  L14, L18, L28, L2C, New: TXMainWallBlockItem;
  Coll: TXMainWallBlockCollection;
  L3C, L48, L54, L60, L6C, L78: TAffineVector;
  V94: TVector;
  L8, LC, L10: Single;
  L1C, L20: Integer;
  S: AnsiString;
begin
  if FCurrentCastle = nil then
    Exit;
  Player := TXPlayer(Sub_00745560(FCurrentCastle.Name));
  if Player = nil then
    Exit;
  L78 := Sub_004A2504(A.FPosition, B.FPosition);
  L48 := Sub_004A3308(L78);
  L48[1] := 0;
  Sub_004A328C(L48);
  L6C := L48;
  Sub_004A3B9C(L6C, HalfPi);
  L8 := Sub_005103E0(A.FPosition, B.FPosition);
  LC := L8 - A.Size / 2 - B.Size / 2;
  Sub_004A368C(L48, (B.Size + LC) / 2, L78);
  L60 := Sub_004A2338(B.FPosition, L78);
  L20 := Ceil(ToExt(LC) / WallType.Size);
  L10 := L20 * WallType.Size;
  Sub_004A368C(L48, L10 / 2, L78);
  L3C := Sub_004A2504(L60, L78);
  L3C[1] := Sub_004A6BEC(A.FPosition[1], B.FPosition[1]);
  L14 := B;
  LC := 0;
  L28 := nil;
  L2C := nil;
  for L1C := 0 to L20 - 1 do
  begin
    L78 := Sub_004A2338(L3C, Sub_004A368C(L48, LC));
    Sub_004A21B4(L54, L78);
    if Member0006 then
      Sub_004A368C(L48, 0.0 * WallType.Size / 2, L78)
    else
      Sub_004A368C(L48, WallType.Size / 2, L78);
    Sub_004A23F8(L54, L78);
    New := FCurrentCastle.MainWallBlocks.Sub_00749EC4(WallType);
    if L1C = 0 then
      L28 := New
    else if L20 - 1 = L1C then
      L2C := New;
    V94 := Sub_004A21C8(L6C, 1);
    GO := TXGameObject(Sub_00745654(Player, TXRace(Player.FRace).FName, WallType.BaseName, L54, V94));
    L78 := GO.FPosition.Sub_00890D28;
    New.FPosition := L78;
    New.FDirection := L6C;
    V94 := Sub_004A21C8(L6C, 1);
    Player.Sub_0078E3E8(Player.Sub_0078EDEC - 1).Sub_004CA3D4(V94);
    S := Player.Sub_0078E3E8(Player.Sub_0078EDEC - 1).Sub_007C7D48;
    FCurrentCastle.Sub_0074A008(FCurrentCastle.MainWallBlocks.Count - 1).FObjectName := S;
    Coll := FCurrentCastle.MainWallBlocks;
    Coll.Sub_00749CEC(Coll.Count - 1).Castle := FCurrentCastle;
    L18 := Coll.Sub_00749CEC(Coll.Count - 1);
    Sub_00745A98(L18, 0);
    if (L14 <> nil) and (L14.FKind = 0) and (GetCurrentMainWallBlock.FKind = 0) then
    begin
      L14.NextBlock := GetCurrentMainWallBlock;
      GetCurrentMainWallBlock.PreviousBlock := L14;
    end;
    L14 := GetCurrentMainWallBlock;
    LC := LC + Member1265.Size;
  end;
  if (L28 <> nil) and (L2C <> nil) then
    Sub_00748254(L28, L2C);
end;

procedure TXWallConstructor.Sub_007468C4(Block: TXMainWallBlockItem; Variation: TXBlockVariationItem);
var
  L0, L4: TXMainWallBlockItem;
begin
  if Block.FKind <> 0 then
    Exit;
  L0 := Block;
  FCastleTypes.Sub_0074A444(L0.Name);
  Sub_007456E4(L0, Variation);
  L0 := Block.PreviousBlock;
  L4 := Block.NextBlock;
  while ((L0 <> nil) and (L0.FKind = 0)) or ((L4 <> nil) and (L4.FKind = 0)) do
  begin
    if (L0 <> nil) and (L0.FKind = 0) then
    begin
      FCastleTypes.Sub_0074A444(L0.Name);
      Sub_007456E4(L0, Variation);
      L0 := L0.PreviousBlock;
    end;
    if (L4 <> nil) and (L4.FKind = 0) then
    begin
      FCastleTypes.Sub_0074A444(L4.Name);
      Sub_007456E4(L4, Variation);
      L4 := L4.NextBlock;
    end;
  end;
end;

procedure TXWallConstructor.Sub_00746994(Block: TXMainWallBlockItem);
var
  GO: TXGameObject;
  L, R: TXMainWallBlockItem;
  U, P: TVector;
  L14: TAffineVector;
begin
  GO := TXGameObject(Sub_00745584(Block));
  if GO = nil then
    Exit;
  U := GO.Sub_004CA3B8;
  Sub_004A35F4(U, -1);
  P := GO.Sub_004CA428;
  Sub_004A21A0(L14, P);
  if Block.FKind <> 0 then
    Exit;
  L := Block.PreviousBlock;
  R := Block.NextBlock;
  GO.Sub_004CA3D4(U);
  Block.FDirection := Sub_004A215C(U);
  while ((L <> nil) and (L.FKind = 0)) or ((R <> nil) and (R.FKind = 0)) do
  begin
    if (L <> nil) and (L.FKind = 0) then
    begin
      GO := TXGameObject(Sub_00745584(L));
      GO.Sub_004CA3D4(U);
      L.FDirection := Sub_004A215C(U);
      L := L.PreviousBlock;
    end;
    if (R <> nil) and (R.FKind = 0) then
    begin
      GO := TXGameObject(Sub_00745584(R));
      GO.Sub_004CA3D4(U);
      R.FDirection := Sub_004A215C(U);
      R := R.NextBlock;
    end;
  end;
end;

procedure TXWallConstructor.Sub_00746AD8;
begin
  Sub_007452B8(Member1047);
  Sub_007452B8(Member0398);
  Member1046 := '';
  Member0397 := '';
end;

procedure TXWallConstructor.Sub_00746B04;
var
  I, J: Integer;
  S: AnsiString;
  P: TXPlayer;
  N: AnsiString;
begin
  I := 0;
  while I < FCastles.Count do
  begin
    S := FCastles.Sub_0074A2B8(I).playername;
    P := TXProject(FProject).FPlayers.Sub_0078F90C(S);
    if (P = nil) or (TXRace(P.FRace).FName <> FCastles.Sub_0074A2B8(I).RaceName) then
    begin
      FCastles.Delete(I);
      Dec(I);
    end;
    Inc(I);
  end;
  for I := 0 to FCastles.Count - 1 do
    for J := FCastles.Sub_0074A2B8(I).MainWallBlocks.Count - 1 downto 0 do
    begin
      N := FCastles.Sub_0074A2B8(I).MainWallBlocks.Sub_00749CEC(J).FObjectName;
      if TXPlayer(Sub_00745528(I)).Sub_0078E3F4(N) = nil then
        FCastles.Sub_0074A2B8(I).MainWallBlocks.Sub_00749CEC(J).Free;
    end;
end;

procedure TXWallConstructor.Sub_00746C24;
var
  I, J: Integer;
  Coll: TXMainWallBlockCollection;
  V: TXBlockVariationItem;
begin
  for I := 0 to FCastles.Count - 1 do
  begin
    Coll := FCastles.Sub_0074A2B8(I).MainWallBlocks;
    FCurrentCastle := FCastles.Sub_0074A2B8(I);
    for J := 0 to Coll.Count - 1 do
    begin
      if Sub_007455B0 = nil then
        Continue;
      if Sub_007455B0.Sub_0074A030(Coll.Sub_00749CEC(J).Name) = nil then
        Continue;
      if Sub_007455B0.Sub_0074A030(Coll.Sub_00749CEC(J).Name).BlockVariations.Count <= 0 then
        Continue;
      if Sub_007455B0.Sub_0074A030(Coll.Sub_00749CEC(J).Name).BlockVariations.Sub_007492EC(
        Coll.Sub_00749CEC(J).VariationName) <> nil then
        Continue;
      Coll.Sub_00749CEC(J).VariationName :=
        Sub_007455B0.Sub_0074A030(Coll.Sub_00749CEC(J).Name).BlockVariations.Sub_007492C4(0).Name;
      V := Sub_007455B0.Sub_0074A030(Coll.Sub_00749CEC(J).Name).BlockVariations.Sub_007492C4(0);
      Coll.Sub_00749CEC(J).CurrentVariation := V;
    end;
  end;
end;

{ Save (castle section of the project stream): field order and sizes as in the game. }
procedure TXWallConstructor.Sub_00746D94(Stream: TStream);
var
  Version, I: LongInt;
  W: TXCastleWall;
  T: TAffineVector;


begin
  Sub_00746B04;
  FCurrentCastle := FCastles.Sub_0074A2B8(FCastles.Count - 1);
  if Stream = nil then
    Exit;
  if FProject <> nil then
    FPlayers := TXProject(FProject).FPlayers;
  FCastles.Sub_0074AF84(Stream);
  if FCurrentCastle <> nil then Sub_00846A88(Stream, FCurrentCastle.Name) else Sub_00846A88(Stream, '');
  if Member1166 <> nil then Sub_00846A88(Stream, Member1166.Name) else Sub_00846A88(Stream, '');
  if Member1195 <> nil then Sub_00846A88(Stream, Member1195.Name) else Sub_00846A88(Stream, '');
  if Member1265 <> nil then Sub_00846A88(Stream, Member1265.Name) else Sub_00846A88(Stream, '');
  if EndBlock <> nil then Sub_00846A88(Stream, EndBlock.Name) else Sub_00846A88(Stream, '');
  Stream.Write(FConstructorMode, 1);
  Stream.Write(SelectionCount, 4);
  if Member1167 <> nil then Sub_00846A88(Stream, Member1167.Name) else Sub_00846A88(Stream, '');
  if Member1198 <> nil then Sub_00846A88(Stream, Member1198.Name) else Sub_00846A88(Stream, '');
  if Member1265 <> nil then Sub_00846A88(Stream, Member1265.Name) else Sub_00846A88(Stream, '');
  if Member0088 <> nil then Sub_00846A88(Stream, Member0088.Name) else Sub_00846A88(Stream, '');
  Stream.Write(Member1104, 12);
  Stream.Write(Member1239, 1);
  Stream.Write(Member1247, 1);
  Stream.Write(StartAngle, 4);
  Stream.Write(Member1243, 1);
  Stream.Write(EndAngle, 4);
  Stream.Write(Member0006, 1);
  Sub_00846A88(Stream, cExtTag);
  Version := 1;
  Stream.Write(Version, 4);
  Sub_00846C28(Stream, Member0045.Count);
  for I := 0 to Member0045.Count - 1 do
  begin
    W := TXCastleWall(Member0045.Sub_0089DF30(I));
    Sub_00846A88(Stream, W.FBlock.FObjectName);
    T := W.FStart;
    Stream.Write(T, 12);
    T := W.FEnd;
    Stream.Write(T, 12);
  end;
end;

procedure TXWallConstructor.Sub_0074702C;
var
  I, J: Integer;
  Coll: TXMainWallBlockCollection;
  S: AnsiString;
  V: TXBlockVariationItem;
  B: TXMainWallBlockItem;
begin
  Sub_00746B04;
  Sub_00746C24;
  for I := 0 to FCastles.Count - 1 do
  begin
    Coll := FCastles.Sub_0074A2B8(I).MainWallBlocks;
    FCurrentCastle := FCastles.Sub_0074A2B8(I);
    S := FCastles.Sub_0074A2B8(I).playername;
    for J := 0 to Coll.Count - 1 do
    begin
      if Sub_007455B0.Sub_0074A030(Coll.Sub_00749CEC(J).Name) <> nil then
      begin
        V := Sub_007455B0.Sub_0074A030(Coll.Sub_00749CEC(J).Name).BlockVariations.Sub_007492EC(
          Coll.Sub_00749CEC(J).VariationName);
        Coll.Sub_00749CEC(J).CurrentVariation := V;
      end;
      B := Coll.Sub_00749E2C(Coll.Sub_00749CEC(J).PreviousCustomName);
      Coll.Sub_00749CEC(J).PreviousBlock := B;
      B := Coll.Sub_00749E2C(Coll.Sub_00749CEC(J).NextCustomName);
      Coll.Sub_00749CEC(J).NextBlock := B;
    end;
  end;
end;

{ Load: mirror of Sub_00746D94. }
procedure TXWallConstructor.Sub_00747194(Stream: TStream);
var
  S, S20: AnsiString;
  Version: LongInt;
  I: Integer;
  W: TXCastleWall;
  T: TAffineVector;
begin
  Sub_0074753C;
  if Stream = nil then
    Exit;
  if FProject <> nil then
    FPlayers := TXProject(FProject).FPlayers;
  if FCastleTypes = nil then
    FCastleTypes := TXCastleCollection.Create
  else
    FCastleTypes.Clear;
  FCastleTypes.Sub_0074A5C0(TXProject(FProject).FResource.FCastleTypesFileName);
  FCastleTypes.Sub_0074ABB4(TXProject(FProject).FResource.FCastleVariationsFileName);
  FCastles.Sub_0074AFE0(Stream);
  S := Sub_00846A44(Stream);
  FCurrentCastle := FCastles.Sub_0074A2E4(S);
  S := Sub_00846A44(Stream);
  if FCurrentCastle <> nil then
    Member1166 := FCurrentCastle.Sub_0074A030(S)
  else
    Member1166 := nil;
  S := Sub_00846A44(Stream);
  if Sub_007455B0 <> nil then Member1195 := Sub_007455B0.Sub_0074A030(S) else Member1195 := nil;
  S := Sub_00846A44(Stream);
  if Sub_007455B0 <> nil then Member1265 := Sub_007455B0.Sub_0074A030(S) else Member1265 := nil;
  S := Sub_00846A44(Stream);
  if Sub_007455B0 <> nil then EndBlock := Sub_007455B0.Sub_0074A030(S) else EndBlock := nil;
  Stream.Read(FConstructorMode, 1);
  Stream.Read(SelectionCount, 4);
  S := Sub_00846A44(Stream);
  Member1167 := FCastleTypes.Sub_0074A2E4(S);
  S := Sub_00846A44(Stream);
  if Sub_007455B0 <> nil then Member1198 := Sub_007455B0.Sub_0074A030(S) else Member1198 := nil;
  S := Sub_00846A44(Stream);
  if Sub_007455B0 <> nil then Member1265 := Sub_007455B0.Sub_0074A030(S) else Member1265 := nil;
  S := Sub_00846A44(Stream);
  if Sub_007455B0 <> nil then Member0088 := Sub_007455B0.Sub_0074A030(S) else Member0088 := nil;
  Stream.Read(Member1104, 12);
  Stream.Read(Member1239, 1);
  Stream.Read(Member1247, 1);
  Stream.Read(StartAngle, 4);
  Stream.Read(Member1243, 1);
  Stream.Read(EndAngle, 4);
  Stream.Read(Member0006, 1);
  if Sub_00846B40(Stream, cExtTag, True) then
  begin
    Stream.Read(Version, 4);
    if Version >= 1 then
      for I := 0 to Sub_00846C08(Stream) - 1 do
      begin
        W := TXCastleWall.Create;
        S20 := Sub_00846A44(Stream);
        W.FBlock := Sub_00747558(S20);
        Stream.Read(T, 12);
        W.FStart := T;
        Stream.Read(T, 12);
        W.FEnd := T;
        if W.FBlock = nil then
          W.Free
        else
        begin
          Member0045.Sub_0089DD90(W);
          W.Sub_0074B1A8(Self);
        end;
      end;
  end;
  Sub_0074702C;
end;

procedure TXWallConstructor.Sub_0074753C;
begin
  FCurrentCastle := nil;
  FCastles.Clear;
  Member0045.Clean;
end;

function TXWallConstructor.Sub_00747558(const Name: AnsiString): TXMainWallBlockItem;
var
  I, J: Integer;
  C: TXCastleItem;
begin
  for I := 0 to FCastles.Count - 1 do
  begin
    C := FCastles.Sub_0074A2B8(I);
    for J := 0 to C.MainWallBlocks.Count - 1 do
    begin
      Result := C.MainWallBlocks.Sub_00749CEC(J);
      if SameText(Result.FObjectName, Name) then
        Exit;
    end;
  end;
  Result := nil;
end;

{ Nearest crossing of segment A-B (XZ plane) with a wall whose both ends are closed by other walls. }
function TXWallConstructor.Sub_00747610(const A, B: TAffineVector; var Hit: TAffineVector): Boolean;
var
  I, J: Integer;
  W: TXCastleWall;
  S, E, D, S2, E2, T: TAffineVector;
  L4, IX, IY, JX, JY, MinDist: Single;
  F19, F1A: Boolean;
begin
  Result := False;
  MinDist := PSingle(@cMaxDistBits)^;
  Hit := NullVector;
  for I := 0 to Member0045.Count - 1 do
  begin
    W := TXCastleWall(Member0045.Sub_0089DF30(I));
    S := W.FStart;
    E := TXCastleWall(Member0045.Sub_0089DF30(I)).FEnd;
    D := Sub_004A2504(E, S);
    Sub_004A328C(D);
    L4 := TXCastleWall(Member0045.Sub_0089DF30(I)).FBlock.Size;
    L4 := 2.0 * L4;
    Sub_004A368C(D, L4, T);
    S := Sub_004A2504(S, T);
    Sub_004A368C(D, L4, T);
    E := Sub_004A2338(E, T);
    if Sub_0050DFF8(IX, IY, A[0], A[2], B[0], B[2], S[0], S[2], E[0], E[2]) then
    begin
      F19 := False;
      F1A := False;
      for J := 0 to Member0045.Count - 1 do
      begin
        if J = I then
          Continue;
        S2 := TXCastleWall(Member0045.Sub_0089DF30(J)).FStart;
        E2 := TXCastleWall(Member0045.Sub_0089DF30(J)).FEnd;
        D := Sub_004A2504(E2, S2);
        Sub_004A328C(D);
        L4 := TXCastleWall(Member0045.Sub_0089DF30(J)).FBlock.Size;
        L4 := 2.0 * L4;
        Sub_004A368C(D, L4, T);
        S2 := Sub_004A2504(S2, T);
        Sub_004A368C(D, L4, T);
        E2 := Sub_004A2338(E2, T);
        if Sub_0050DFF8(JX, JY, S[0], S[2], IX, IY, S2[0], S2[2], E2[0], E2[2]) then
          F19 := True;
        if Sub_0050DFF8(JX, JY, E[0], E[2], IX, IY, S2[0], S2[2], E2[0], E2[2]) then
          F1A := True;
        if F19 and F1A then
          Break;
      end;
      if F19 and F1A then
        if NotTrue(Sub_005103E0(A, Sub_004A2144(IX, 0, IY)) >= MinDist) then  { 747910 }
        begin
          MinDist := Sub_005103E0(A, Sub_004A2144(IX, 0, IY));
          Hit := Sub_004A2144(IX, 0, IY);
        end;
      Result := True;
    end;
  end;
end;

{ True when the eight rays from P to the map border/corners all cross walls (P is enclosed). }
function TXWallConstructor.Sub_0074797C(const P: TAffineVector): Boolean;
var
  Map: TXMap;
  W, H, I, J: Integer;
  V, Hit: TAffineVector;
  FX, FZ: Single;
begin
  Result := True;
  Map := TXProject(FProject).FMap;
  W := Map.FWidth;
  H := Map.FHeight;
  for I := 0 to 2 do
    for J := 0 to 2 do
    begin
      if (I = 1) and (J = 1) then
        Continue;
      FX := (-W) div 2 + (I * W) div 2;
      FZ := (-H) div 2 + (J * H) div 2;
      V := Sub_004A2144(FX, 0, FZ);
      if not Sub_00747610(P, V, Hit) then
      begin
        Result := False;
        Exit;
      end;
    end;
end;

{ Removes the block named Name and splits the wall that contained it. }
procedure TXWallConstructor.Sub_00747A50(const Name: AnsiString);
var
  B, LC, L10, X, TB: TXMainWallBlockItem;
  L18, L1C, L20: TXGameObject;
  L24, W1, W2: TXCastleWall;
  Box: TAABB;
  L28, L74: Single;
  L34, P64, P70, T40: TAffineVector;
begin
  B := Sub_00747558(Name);
  if B = nil then
    Exit;
  Box := TXGameObject(Sub_00745584(B)).Sub_004CA6AC;
  L28 := Box.Max[0];
  L24 := Sub_007481E0(B);
  W1 := nil;
  W2 := nil;
  LC := B.PreviousBlock;
  L10 := B.NextBlock;
  if LC <> nil then
    LC.NextBlock := nil;
  if L10 <> nil then
    L10.PreviousBlock := nil;
  B.NextBlock := nil;
  B.PreviousBlock := nil;
  if B <> nil then L18 := TXGameObject(Sub_00745584(B)) else L18 := nil;
  if LC <> nil then L1C := TXGameObject(Sub_00745584(LC)) else L1C := nil;
  if L10 <> nil then L20 := TXGameObject(Sub_00745584(L10)) else L20 := nil;

  if LC <> nil then
  begin
    W1 := TXCastleWall.Create;
    W1.FStart := L24.FStart;
    W1.FEnd := L24.FEnd;
    W1.FBlock := L24.FBlock;
    X := LC;
    while (X.PreviousBlock <> nil) and (X.PreviousBlock.FKind = 0) do
      X := X.PreviousBlock;
    P64 := L1C.FPosition.Sub_00890D28;
    P70 := L18.FPosition.Sub_00890D28;
    L34 := Sub_004A2504(P70, P64);
    Sub_004A328C(L34);
    if L10 <> nil then
    begin
      if X = W1.FBlock then
      begin
        P70 := L1C.FPosition.Sub_00890D28;
        Sub_004A27A4(P70, YVector, P64, cWallHeight);
        W1.FEnd := P64;
        Sub_004A368C(L34, L28, P70);
        W1.FEnd := Sub_004A2338(W1.FEnd, P70);
      end
      else
      begin
        W1.FBlock := LC;
        P70 := L1C.FPosition.Sub_00890D28;
        Sub_004A27A4(P70, YVector, P64, cWallHeight);
        W1.FStart := P64;
        Sub_004A368C(L34, L28, P70);
        W1.FStart := Sub_004A2338(W1.FStart, P70);
      end;
    end
    else
    begin
      W1.FBlock := LC;
      P64 := L1C.FPosition.Sub_00890D28;
      L74 := Sub_005103E0(P64, W1.FStart);
      P64 := L1C.FPosition.Sub_00890D28;
      if Sub_005103E0(P64, W1.FEnd) > L74 then
      begin
        P70 := L1C.FPosition.Sub_00890D28;
        Sub_004A27A4(P70, YVector, P64, cWallHeight);
        W1.FStart := P64;
        Sub_004A368C(L34, L28, P70);
        W1.FStart := Sub_004A2338(W1.FStart, P70);
      end
      else
      begin
        P70 := L1C.FPosition.Sub_00890D28;
        Sub_004A27A4(P70, YVector, P64, cWallHeight);
        W1.FEnd := P64;
        Sub_004A368C(L34, L28, P70);
        W1.FEnd := Sub_004A2338(W1.FEnd, P70);
      end;
    end;
  end;

  if L10 <> nil then
  begin
    W2 := TXCastleWall.Create;
    W2.FStart := L24.FStart;
    W2.FEnd := L24.FEnd;
    W2.FBlock := L24.FBlock;
    X := L10;
    while (X.NextBlock <> nil) and (X.NextBlock.FKind = 0) do
      X := X.NextBlock;
    P64 := L20.FPosition.Sub_00890D28;
    P70 := L18.FPosition.Sub_00890D28;
    L34 := Sub_004A2504(P70, P64);
    Sub_004A328C(L34);
    if LC <> nil then
    begin
      if X = W2.FBlock then
      begin
        P70 := L20.FPosition.Sub_00890D28;
        Sub_004A27A4(P70, YVector, P64, cWallHeight);
        W2.FEnd := P64;
        Sub_004A368C(L34, L28, P70);
        W2.FEnd := Sub_004A2338(W2.FEnd, P70);
      end
      else
      begin
        W2.FBlock := L10;
        P70 := L20.FPosition.Sub_00890D28;
        Sub_004A27A4(P70, YVector, P64, cWallHeight);
        W2.FStart := P64;
        Sub_004A368C(L34, L28, P70);
        W2.FStart := Sub_004A2338(W2.FStart, P70);
      end;
    end
    else
    begin
      W2.FBlock := L10;
      P64 := L18.FPosition.Sub_00890D28;
      L74 := Sub_005103E0(P64, W2.FStart);
      P64 := L18.FPosition.Sub_00890D28;
      if Sub_005103E0(P64, W2.FEnd) > L74 then
      begin
        P70 := L20.FPosition.Sub_00890D28;
        Sub_004A27A4(P70, YVector, P64, cWallHeight);
        W2.FStart := P64;
        Sub_004A368C(L34, L28, P70);
        W2.FStart := Sub_004A2338(W2.FStart, P70);
      end
      else
      begin
        P70 := L20.FPosition.Sub_00890D28;
        Sub_004A27A4(P70, YVector, P64, cWallHeight);
        W2.FEnd := P64;
        Sub_004A368C(L34, L28, P70);
        W2.FEnd := Sub_004A2338(W2.FEnd, P70);
      end;
    end;
  end;

  if (W1 <> nil) and (W2 <> nil) then
  begin
    P64 := Sub_004A2504(W1.FStart, W2.FEnd);
    P70 := Sub_004A2504(W1.FStart, W2.FStart);
    if NotTrue(Sub_004A3528(P70, P64) >= 0) then  { 748099 }
    begin
      T40 := W2.FEnd;
      W2.FEnd := W1.FStart;
      W1.FStart := T40;
      TB := W2.FBlock;
      W2.FBlock := W1.FBlock;
      W1.FBlock := TB;
    end;
    P64 := Sub_004A2504(W1.FEnd, W2.FEnd);
    P70 := Sub_004A2504(W1.FEnd, W2.FStart);
    if NotTrue(Sub_004A3528(P70, P64) >= 0) then  { 748115 }
    begin
      T40 := W2.FStart;
      W2.FStart := W1.FEnd;
      W1.FEnd := T40;
    end;
  end;
  if W1 <> nil then
  begin
    W1.Sub_0074B1A8(nil);
    Member0045.Sub_0089E558(W1);
  end;
  if W2 <> nil then
  begin
    W2.Sub_0074B1A8(nil);
    Member0045.Sub_0089E558(W2);
  end;
  if L24 <> nil then
  begin
    L24.Sub_0074B468(W1, W2);
    Member0045.Sub_0089E128(Member0045.Sub_0089DF38(L24));
  end;
  B.Free;
end;

{ Wall (TXCastleWall) that contains Block; a new one is built when none does. }
function TXWallConstructor.Sub_007481E0(Block: TXMainWallBlockItem): TXCastleWall;
var
  L, R: TXMainWallBlockItem;
  I: Integer;
begin
  Result := nil;
  if Block = nil then
    Exit;
  L := Block;
  while (L.PreviousBlock <> nil) and (L.PreviousBlock.FKind = 0) do
    L := L.PreviousBlock;
  R := Block;
  while (R.NextBlock <> nil) and (R.NextBlock.FKind = 0) do
    R := R.NextBlock;
  for I := Member0045.Count - 1 downto 0 do
  begin
    Result := TXCastleWall(Member0045.Sub_0089DF30(I));
    if (L = Result.FBlock) or (R = Result.FBlock) then
      Exit;
  end;
  Result := Sub_00748254(L, R);
end;

function TXWallConstructor.Sub_00748254(A, B: TXMainWallBlockItem): TXCastleWall;
var
  W: TXCastleWall;
  GA, G2, GB: TXGameObject;
  Box: TAABB;
  LC: Single;
  L10, L1C, R40, P4C, P58: TAffineVector;
begin
  W := TXCastleWall.Create;
  GA := TXGameObject(Sub_00745584(A));
  Box := GA.Sub_004CA6AC;
  LC := Box.Max[0];
  G2 := TXGameObject(Sub_00745584(A));
  GB := TXGameObject(Sub_00745584(B));
  L10 := GA.FUp.Sub_00890D28;
  Sub_004A3B9C(L10, HalfPi);
  L1C := Sub_004A3564(L10);
  P4C := GB.FPosition.Sub_00890D28;
  P58 := G2.FPosition.Sub_00890D28;
  R40 := Sub_00510528(P58, P4C);
  P4C := G2.Sub_007CC45C;
  if NotTrue(Sub_004A29D0(P4C, R40) >= 0) then  { 748328 }
  begin
    W.FBlock := A;
    P4C := G2.FPosition.Sub_00890D28;
    Sub_004A27A4(P4C, YVector, R40, cWallHeight);
    W.FStart := R40;
    Sub_004A368C(L10, LC, P4C);
    W.FStart := Sub_004A2338(W.FStart, P4C);
    P4C := GB.FPosition.Sub_00890D28;
    Sub_004A27A4(P4C, YVector, R40, cWallHeight);
    W.FEnd := R40;
    Sub_004A368C(L1C, LC, P4C);
    W.FEnd := Sub_004A2338(W.FEnd, P4C);
  end
  else
  begin
    W.FBlock := B;
    P4C := GB.FPosition.Sub_00890D28;
    Sub_004A27A4(P4C, YVector, R40, cWallHeight);
    W.FStart := R40;
    Sub_004A368C(L1C, LC, P4C);
    W.FStart := Sub_004A2338(W.FStart, P4C);
    P4C := G2.FPosition.Sub_00890D28;
    Sub_004A27A4(P4C, YVector, R40, cWallHeight);
    W.FEnd := R40;
    Sub_004A368C(L10, LC, P4C);
    W.FEnd := Sub_004A2338(W.FEnd, P4C);
  end;
  W.Sub_0074B1A8(Self);
  Member0045.Sub_0089E558(W);
  Result := W;
end;

end.
