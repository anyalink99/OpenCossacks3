{ ---- a small world for the scenario tests (part of OC3Diff.lpr) ----
  The project with its space partition, three players with three groups each, game objects with unique ids, state
  machines and the record manager: zeroed instances whose fields are set here, the same for the original and the
  port. Fields of the original are named by their offset. A class of the port that descends from a class of the
  Delphi library has the same fields at a fixed distance (FPC's TPersistent, TComponent and TCollectionItem are
  longer); CheckWorldLayouts verifies the distances. }

const
  cPlayers = 3;
  cGroups = 3;
  cObjects = 24;      { unique ids 1..cObjects-1; 5 and 11 are free }
  cStates = 6;

type
  PWorldSide = ^TWorldSide;
  TWorldSide = record
    Prj, Render, Tree, SP, Objs, Map, Players, PlayerList, Rec, Gui, Dms, Cad: Pointer;
    Pl: array[0..cPlayers - 1] of Pointer;
    PlSM: array[0..cPlayers - 1] of Pointer;
    Gr: array[0..cPlayers - 1, 0..cGroups - 1] of Pointer;
    GrSM: array[0..cPlayers - 1, 0..cGroups - 1] of Pointer;
    GO: array[0..cObjects - 1] of Pointer;
    GoSM, GuiSM, MapSM: Pointer;
    Cells: array[0..3] of Pointer;      { cells of two walls }
    Blocks, Walls: array[0..1] of Pointer;
  end;

var
  Worlds: array[0..1] of TWorldSide;

{ the world of the side that runs }
function W: PWorldSide; inline;
begin
  Result := @Worlds[NetSide];
end;

type
  TKind = (kGO, kSC, kGR, kGrid, kPRJ, kCRD, kPLAIN); { game object, scene object, group, grid, project, coordinates,
                                                       kPLAIN: the same layout on both sides }

{ how much further a field of the original's offset Ofs is in the port; the distance changes where the alignment of
  a Double takes up the difference }
function PortDelta(Kind: TKind; Ofs: Integer): Integer;
begin
  case Kind of
    kGO: if Ofs < $144 then Result := 4 else Result := 0;
    kGR: if Ofs < $28 then Result := 12 else Result := 8;
    kGrid: if Ofs < $28 then Result := 0 else Result := -4;
    kPRJ: if Ofs < $D8 then Result := 4 else Result := 0;
    kPLAIN: Result := 0;
    kSC: Result := PtrInt(@TOSWBaseSceneObject(nil).FPosition) - $44;
  else
    Result := PtrInt(@TOSWCoordinates(nil).FCoords) - $1C;
  end;
end;

{ an object field by the offset of the original }
function FA(Obj: Pointer; Ofs: Integer; Kind: TKind): Pointer;
begin
  Result := PByte(Obj) + Ofs;
  if NetSide = 1 then
    Inc(PByte(Result), PortDelta(Kind, Ofs));
end;

function GoF(Obj: Pointer; Ofs: Integer): Pointer; inline;
begin
  Result := FA(Obj, Ofs, kGO);
end;

function GrF(Obj: Pointer; Ofs: Integer): Pointer; inline;
begin
  Result := FA(Obj, Ofs, kGR);
end;

{ LogFields with the offsets of the original }
procedure LogF(Obj: Pointer; Kind: TKind; const Spec: AnsiString);
var
  A, K, Ofs: Integer;
begin
  A := 1;
  for K := 1 to Length(Spec) + 1 do
    if (K > Length(Spec)) or (Spec[K] = ' ') then
    begin
      Ofs := StrToInt('$' + string(Copy(Spec, A + 1, K - A - 1)));
      LogFields(FA(Obj, Ofs, Kind), Spec[A] + '0');
      A := K + 1;
    end;
end;

function RawNew(const Name: ShortString; Cls: TClass): Pointer;
begin
  if NetSide = 0 then
    Result := ONew(Name)
  else
    Result := Cls.NewInstance;
end;

{ coordinates without an owner: nobody is told of a change }
function NewCoords(Style: Byte): Pointer;
begin
  Result := RawNew('TOSWCoordinates', TOSWCoordinates);
  if NetSide = 0 then
    PutByte(Result, $18, Style)
  else
    TOSWCoordinates(Result).Style := TOSWCoordinatesStyle(Style);
end;

function CoordsF(C: Pointer): PSingle;
begin
  Result := FA(C, $1C, kCRD);
end;

type
  TWorldState = class(TXDWSState)     { a script state: its execution is the test's }
    procedure Sub_00864AEC; override;
  end;

var
  WorldExec: procedure(State: Pointer);

procedure WorldStateRun(State: Pointer);
begin
  if Assigned(WorldExec) then
    WorldExec(State);
end;

procedure TWorldState.Sub_00864AEC;
begin
  WorldStateRun(Self);
end;

{ a state machine with cStates states and four variables }
function NewMachine(Owner: Pointer): Pointer;
type
  TSet = procedure(Stack, Key, Value: Pointer);
const
  Keys: array[0..3] of AnsiString = ('v0', 'v1', 'v2', 'v3');
var
  K: Integer;
  St: Pointer;
begin
  if NetSide = 0 then
  begin
    Result := OCreate('TXStateMachine', $862740);
    PutP(Result, $10, Owner);
  end
  else
  begin
    Result := TXStateMachine.Create;
    TXStateMachine(Result).FField0842 := Owner;
  end;
  for K := 0 to cStates - 1 do
  begin
    if NetSide = 0 then
    begin
      St := ONew('TXDWSState');
      OSlot(St, 2, @WorldStateRun);
    end
    else
      St := TWorldState.NewInstance;
    SetStr(St, 8, 'State' + AnsiChar(48 + K));
    PutP(St, 4, Result);
    PutByte(St, $12, 2);          { flag: recorded }
    PutL(St, $1C, K);
    ListAdd(GetP(Result, $14), St);
  end;
  for K := 0 to 3 do
    if NetSide = 0 then
      TSet(OA($865458))(GetP(Result, $18), OLit(Keys[K]), OLit('0'))
    else
      TXStateMachine(Result).FStack.Sub_00865458(Keys[K], '0');
end;

procedure CheckDelta(const Name: ShortString; Kind: TKind; const Got: array of Pointer; const Want: array of Integer);
var
  K: Integer;
begin
  for K := 0 to High(Got) do
    if Integer(PtrUInt(Got[K])) - Want[K] <> PortDelta(Kind, Want[K]) then
      WriteLn('layout ', Name, ': field $', IntToHex(Want[K], 1), ' at distance ', Integer(PtrUInt(Got[K])) - Want[K]);
end;

procedure CheckWorldLayouts;
begin
  CheckDelta('TXGameObject', kGO, [@TXGameObject(nil).FActive, @TXGameObject(nil).FGroup,
    @TXGameObject(nil).FStateTargetObject, @TXGameObject(nil).FStateTargetPosition, @TXGameObject(nil).FField0794,
    @TXGameObject(nil).FObjectData, @TXGameObject(nil).FField0495, @TXGameObject(nil).FField0226,
    @TXGameObject(nil).FField0418, @TXGameObject(nil).FField0379, @TXGameObject(nil).FUniqueID,
    @TXGameObject(nil).FField0808, @TXGameObject(nil).FField0799, @TXGameObject(nil).FCollisionInertia],
    [$A0, $AC, $B0, $B8, $C4, $C8, $CC, $10C, $148, $15C, $174, $188, $190, $198]);
  CheckDelta('TOSWBaseSceneObject', kSC, [@TOSWBaseSceneObject(nil).FDirection, @TOSWBaseSceneObject(nil).FUp],
    [$48, $4C]);
  CheckDelta('TXGroup', kGR, [@TXGroup(nil).FName, @TXGroup(nil).FGameObjects, @TXGroup(nil).FGameObjectsGrid,
    @TXGroup(nil).FStateMachine, @TXGroup(nil).FStateTargetObject, @TXGroup(nil).FStateTargetPosition,
    @TXGroup(nil).FField0307, @TXGroup(nil).FPosition, @TXGroup(nil).FAngle, @TXGroup(nil).FField0819,
    @TXGroup(nil).FField0611, @TXGroup(nil).FAdditingMode, @TXGroup(nil).FFormationChanged,
    @TXGroup(nil).FExtPointsAngle, @TXGroup(nil).FStretchWallMode],
    [$C, $10, $14, $18, $34, $38, $40, $48, $9C, $E4, $110, $144, $15C, $178, $1A0]);
  CheckDelta('TXGameObjectsGrid', kGrid, [@TXGameObjectsGrid(nil).Changed, @TXGameObjectsGrid(nil).Width,
    @TXGameObjectsGrid(nil).Member1135, @TXGameObjectsGrid(nil).Member1072, @TXGameObjectsGrid(nil).Member1062,
    @TXGameObjectsGrid(nil).FField0529, @TXGameObjectsGrid(nil).Member1190, @TXGameObjectsGrid(nil).Member1049],
    [8, $10, $1C, $30, $34, $38, $39, $3A]);
  CheckDelta('TXProject', kPRJ, [@TXProject(nil).FRender, @TXProject(nil).FMap, @TXProject(nil).FPlayers,
    @TXProject(nil).FRecordManager, @TXProject(nil).FMode, @TXProject(nil).FNewTime, @TXProject(nil).FGameMapType],
    [$58, $5C, $60, $6C, $74, $E0, $198]);
  CheckLayout(TXCastleWallCell.InstanceSize, 'TXCastleWallCell', [@TXCastleWallCell(nil).FX,
    @TXCastleWallCell(nil).FY, @TXCastleWallCell(nil).FWall], [8, $C, $1C]);
  CheckLayout(TXCastleWall.InstanceSize, 'TXCastleWall', [@TXCastleWall(nil).FBlock], [$10]);
  CheckLayout(OSize('TXTrackPoint'), 'TXTrackPoint', [@TXTrackPoint(nil).F164], [$164]);
  CheckLayout(TXPlayer.InstanceSize, 'TXPlayer', [@TXPlayer(nil).FRandSeed, @TXPlayer(nil).FGroups], [$4C, $30]);
  CheckLayout(TXStateMachine.InstanceSize, 'TXStateMachine', [@TXStateMachine(nil).FStates], [$14]);
  CheckLayout(OSize('TXDWSState'), 'TXDWSState', [@TXDWSState(nil).FFlags, @TXDWSState(nil).FIndex], [$12, $1C]);
  CheckLayout(OSize('TXRecordManager'), 'TXRecordManager', [@TXRecordManager(nil).FField0329,
    @TXRecordManager(nil).FField0695, @TXRecordManager(nil).FWriter, @TXRecordManager(nil).FField0680,
    @TXRecordManager(nil).FField0206, @TXRecordManager(nil).FField0205, @TXRecordManager(nil).FField0681,
    @TXRecordManager(nil).FField0563, @TXRecordManager(nil).FField0577, @TXRecordManager(nil).FField0576],
    [$E8, $F0, $F4, $108, $118, $128, $130, $13C, $140, $144]);
end;

{ makes the world of the side; done once, the tests set the fields they use }
procedure BuildWorld;
var
  K, M, N: Integer;
  G, C, T, Props, SMP: Pointer;
begin
  W^.Prj := RawNew('TXProject', TXProject);
  W^.Render := RawNew('TXRender', TXRender);
  W^.Tree := RawNew('TXRenderTree', TXRenderTree);
  W^.SP := RawNew('TXSpacePartition', TXSpacePartition);
  W^.Map := RawNew('TXMap', TXMap);
  W^.Players := RawNew('TXPlayers', TXPlayers);
  W^.Rec := RawNew('TXRecordManager', TXRecordManager);
  W^.Gui := RawNew('TXBaseControl', TXBaseControl);
  W^.Dms := RawNew('TXDMScript', TXDMScript);
  W^.Cad := RawNew('TOSWCadencer', TOSWCadencer);
  W^.Objs := NewList;
  W^.PlayerList := NewList;
  T := RawNew('TXTerrain', TXTerrain);
  if NetSide = 0 then
  begin
    PutP(W^.Prj, $58, W^.Render);
    PutP(W^.Prj, $5C, W^.Map);
    PutP(W^.Prj, $60, W^.Players);
    PutP(W^.Prj, $6C, W^.Rec);
    PutP(W^.Prj, $70, W^.Cad);
    PutP(W^.Render, $34, W^.Tree);
    PutP(W^.Tree, $B0, W^.SP);
    PutP(W^.Tree, $B4, T);
    PutP(W^.Tree, $CC, W^.Gui);
    PutP(W^.SP, $190, W^.Objs);
    PutP(W^.Players, $30, W^.PlayerList);
    PutP(W^.Dms, $4C, W^.Prj);
    OrigPokeLong($8FA508, LongWord(W^.Prj));
    OrigPokeLong($905134, LongWord(W^.Dms));
  end
  else
  begin
    TXProject(W^.Prj).FRender := TXRender(W^.Render);
    TXProject(W^.Prj).FMap := TXMap(W^.Map);
    TXProject(W^.Prj).FPlayers := TXPlayers(W^.Players);
    TXProject(W^.Prj).FRecordManager := TXRecordManager(W^.Rec);
    TXProject(W^.Prj).FCadencer := TOSWCadencer(W^.Cad);
    TXRender(W^.Render).FRenderTree := TXRenderTree(W^.Tree);
    TXRenderTree(W^.Tree).FSpacePartition := TXSpacePartition(W^.SP);
    TXRenderTree(W^.Tree).FTerrain := TXTerrain(T);
    TXRenderTree(W^.Tree).FGuiBaseControl := TXBaseControl(W^.Gui);
    TXSpacePartition(W^.SP).FGameObjects := TPersistentObjectList(W^.Objs);
    TXPlayers(W^.Players).FItems := TPersistentObjectList(W^.PlayerList);
    TXDMScript(W^.Dms).F4C := TXProject(W^.Prj);
    G_008FA508 := TXProject(W^.Prj);
    gDMScript := TXDMScript(W^.Dms);
  end;
  W^.GuiSM := NewMachine(W^.Gui);
  W^.MapSM := NewMachine(W^.Map);
  PutP(W^.Map, $58, W^.MapSM);
  if NetSide = 0 then
    PutP(W^.Gui, $2C0, W^.GuiSM)
  else
    TXBaseControl(W^.Gui).FStateMachine := TXStateMachine(W^.GuiSM);
  { the record manager }
  PutP(W^.Rec, $70, W^.Prj);
  PutP(W^.Rec, $20, NewClient(1));
  PutP(W^.Rec, $18, NewList);
  PutP(W^.Rec, $F4, NewPkg);
  PutP(W^.Rec, $F8, NewList);
  PutP(W^.Rec, $FC, NewList);
  PutP(W^.Rec, $138, NewList);
  { players and groups }
  for K := 0 to cPlayers - 1 do
  begin
    W^.Pl[K] := RawNew('TXPlayer', TXPlayer);
    ListAdd(W^.PlayerList, W^.Pl[K]);
    PutP(W^.Pl[K], 4, W^.Players);
    W^.PlSM[K] := NewMachine(W^.Pl[K]);
    PutP(W^.Pl[K], $24, W^.PlSM[K]);
    if NetSide = 0 then
    begin   { TCollection: the items in a TList at +8; TXGroups: the player at +18 }
      C := ONew('TXGroups');
      PutP(C, 8, ONew('TList'));
      PutP(GetP(C, 8), 4, System.GetMem(64));
      PutP(C, $18, W^.Pl[K]);
    end
    else
      C := TXGroups.Create(TXPlayer(W^.Pl[K]));
    PutP(W^.Pl[K], $30, C);
    for M := 0 to cGroups - 1 do
    begin
      if NetSide = 0 then
      begin
        G := ONew('TXGroup');
        PutP(G, 4, C);
        PPointer(PByte(GetP(GetP(C, 8), 4)) + M * 4)^ := G;
        PutL(GetP(C, 8), 8, M + 1);
      end
      else
      begin
        G := TXGroup.NewInstance;
        TXGroup(G).Collection := TCollection(C);
      end;
      W^.Gr[K, M] := G;
      W^.GrSM[K, M] := NewMachine(G);
      PPointer(GrF(G, $18))^ := W^.GrSM[K, M];
      PPointer(GrF(G, $10))^ := NewList;
      PPointer(GrF(G, $14))^ := RawNew('TXGameObjectsGrid', TXGameObjectsGrid);
      PPointer(GrF(G, $38))^ := NewCoords(2);
    end;
  end;
  { two walls with two cells each, for the orders to build a wall }
  for K := 0 to 1 do
  begin
    W^.Blocks[K] := RawNew('TXMainWallBlockItem', TXMainWallBlockItem);
    if NetSide = 0 then
      PutP(W^.Blocks[K], $2C, OLit('wall' + AnsiChar(48 + K)))
    else
      TXMainWallBlockItem(W^.Blocks[K]).FObjectName := 'wall' + AnsiChar(48 + K);
    W^.Walls[K] := RawNew('TXCastleWall', TXCastleWall);
    PutP(W^.Walls[K], $10, W^.Blocks[K]);
    for M := 0 to 1 do
    begin
      G := RawNew('TXCastleWallCell', TXCastleWallCell);
      W^.Cells[K * 2 + M] := G;
      PutL(G, 8, K * 100 + 7);
      PutL(G, $C, M);
      PutP(G, $1C, W^.Walls[K]);
    end;
  end;
  PPointer(FA(W^.Prj, $168, kPRJ))^ := RawNew('TXWallConstructor', TXWallConstructor);
  { game objects }
  W^.GoSM := NewMachine(nil);
  for K := 0 to cObjects - 1 do
  begin
    if (K = 0) or (K = 5) or (K = 11) then
    begin
      ListAdd(W^.Objs, nil);
      Continue;
    end;
    G := RawNew('TXGameObject', TXGameObject);
    W^.GO[K] := G;
    ListAdd(W^.Objs, G);
    PLongWord(GoF(G, $174))^ := K;
    PPointer(FA(G, $44, kSC))^ := NewCoords(2);
    for N := 0 to 1 do     { direction, up }
      PPointer(FA(G, $48 + N * 4, kSC))^ := NewCoords(3);
    Props := RawNew('TXProperties', TXProperties);
    SMP := RawNew('TXStateMachineProperty', TXStateMachineProperty);
    PutP(Props, $28, SMP);
    PutByte(SMP, 8, Ord(K mod 7 <> 6));      { a few objects without a script }
    PutP(SMP, $10, W^.GoSM);
    PPointer(GoF(G, $C8))^ := Props;
    PPointer(GoF(G, $CC))^ := RawNew('TXTrackPoint', TXTrackPoint);
    PPointer(GoF(G, $AC))^ := W^.Gr[K mod 3, K mod 2];
    if K mod 4 = 3 then
      PPointer(GoF(G, $AC))^ := nil;
    if PPointer(GoF(G, $AC))^ <> nil then
      ListAdd(PPointer(GrF(PPointer(GoF(G, $AC))^, $10))^, G);
  end;
end;

procedure NeedWorld;
begin
  if W^.Prj = nil then
    BuildWorld;
end;
