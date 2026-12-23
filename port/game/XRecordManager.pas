unit XRecordManager;
{$I oc3.inc}

{ Replay recorder / player and LAN action packages (native unit XRecordManager).
  Translated from this repository's decomp/ recovery and the game binary (VMT at $731DB8).
  Replay format (0x735C04 / 0x735D44) and action package layouts are kept byte-exact:
    parser struct metadata, Double time (8), Integer version (4), Single min (4), Single max (4), 96 zero bytes,
    Integer package count, then per package: 4-byte tag (Single time stamp) + package stream. }

interface

uses Classes, OSWPersistentClasses, OSWVectorTypes, XLanManager, XRecordPackage, XStateMachine, OC3SyncGuard;

type
  { PORT: what the protections against desynchronisation keep (OC3SyncGuard) }
  TSyncState = class
    Actions: TSyncActionList;                        { the script actions in FWriter }
    Reported: QWord;
    ResourcesSent: QWord;                            { SendExactResources }
    Deaths: TSyncDeaths;                             { RepeatDeaths }
    Attacks: TSyncDeaths;                            { RepeatTarget: units that began an attack }
    Health: TSyncHealth;                             { SendUnitHealth }
    Buildings: TSyncHealth;                          { SendBuildingHealth }
    HealthSent: QWord;
    Targets: TSyncTargets;                           { of these two }
    Places: TSyncPlaces;                             { WalkToHostPlace }
    PlacesSeen: QWord;
    Cannot: set of TSyncGuard;                       { said in this game that it cannot work }
    Rest: TXPackage;                                 { FillAfterDeaths: the second package of this tick }
    TagsAt: Integer;                                 { the payload size before action 9 }
    DeadOf: LongWord;                                { the players that lost a unit in this tick, bit 0: player 0 }
    DeadCount: Integer;
    Client: Boolean;                                 { a client's package is read under SkipBadClientOrder }
    State: AnsiString;                               { the state that reads the action at work }
    WriteState: AnsiString;                          { the state that will read the action being written }
    constructor Create;
    destructor Destroy; override;
    procedure Clear;
  end;

  TXRecordManager = class(TXLanManager)
  public   { PORT: fields read by other units (XProject) }
    FField0695: Byte; { F0 }                         { 1 while an incoming package is executed }
    FField0328: Byte; { F1 }                         { record mode: 0 none, 1 play, 2 record, 3 lan }
    FWriter: TXPackageWriter; { F4 }                 { current outgoing action package }
    FField0669: TPersistentObjectList; { F8 }        { received LAN packages }
    FField0684: TPersistentObjectList; { FC }        { replay packages }
    FRecordPackagesCursor: Integer; { 100 }
    FField0680: Double; { 108 }                      { replay time }
    FField0604: array[0..1] of Integer; { 110 }      { saved replay time (bit copy of a Double) }
    FField0206: TXPackageWriter; { 118 }             { synch/custom package in progress }
    FCustomMachine: TXStateMachine; { 11C }
    FField0203: TObject; { 120 }                     { owner of FCustomMachine }
    FField0204: Byte; { 124 }                        { owner kind }
    FField0205: TObject; { 128 }                     { reader of the custom package being executed }
    FField0679: Integer; { 12C }                     { animation tick }
    FField0681: Boolean; { 130 }
    FField0682: Boolean; { 131 }
    FField0683: Boolean; { 132 }
    FField0766: Boolean; { 133 }
    FParserSelectRecordManager: TObject; { 134 }     { TOSWParserStruct: replay metadata }
    FField0224: TPersistentObjectList; { 138 }
    FField0563: Integer; { 13C }                     { package format version }
    FField0577: Single; { 140 }                      { packed float minimum }
    FField0576: Single; { 144 }                      { packed float maximum }
    FField0753: String; { 148 }                      { lan code }
    FSync: TSyncState;                               { PORT: protections against desynchronisation; nil while all are off }

    constructor Create(AOwner: TObject);                         { 0x731E9C (VMT slot 14) }
    destructor Destroy; override;                                { 0x731FDC }

    procedure Sub_00731E5C(P: TObject);
    procedure Sub_00731E84;
    procedure Sub_00731E90;
    procedure Sub_00732040;
    procedure Sub_00732078;
    function Sub_007323EC: Boolean;
    function Sub_00732414(Machine: TObject; Index: Integer): Boolean;
    function Sub_007324DC(AGroup: TObject; const C: TAffineVector): Boolean;
    function Sub_00732850(AGroup: TObject): Boolean;
    function Sub_007328E4(AGroup: TObject): Boolean;
    function Sub_00732978(AGroup: TObject; Index: Integer): Boolean;
    function Sub_00732A2C(AGroup: TObject): Boolean;
    function Sub_00732BDC(AGroup: TObject): Boolean;
    function Sub_00732D8C(AGroup: TObject): Boolean;
    function Sub_00732EF8(AGroup: TObject): Boolean;
    function Sub_00733124(AGroup: TObject): Boolean;
    function Sub_00733230(AObject: TObject): Boolean;
    procedure Sub_007333AC;
    function Sub_00733590(Machine: TXStateMachine; State: Integer): Boolean;   { BeginCustomPackage }
    procedure Sub_007337DC;                                                     { EndCustomPackage }
    function Sub_00733828(Machine: TXStateMachine): Boolean;                    { BeginSynch }
    procedure Sub_00733B68;                                                     { EndSynch }
    procedure Sub_00733BB4(Index: Integer; Check: Boolean);
    procedure Sub_00733C28(Index: Integer; Check: Boolean);
    procedure Sub_00733CA0(Index: Integer; Check: Boolean);
    procedure Sub_00733D50(Index: Integer);
    procedure Sub_00733E7C(Index: Integer);
    procedure Sub_00733FB0(Index: Integer);
    procedure Sub_007340E4(Index: Integer);
    procedure Sub_00734134(W: TXPackage; AObject: TObject);
    procedure Sub_00734178(W: TXPackage; APlayer: TObject);
    procedure Sub_007341A4(W: TXPackage; AGroup: TObject);
    function Sub_007341E4(R: TXPackage; var AObject: TObject): Integer;
    function Sub_00734220(R: TXPackage; var APlayer: TObject): Boolean;
    function Sub_00734250(R: TXPackage; var AGroup: TObject; var APlayer: TObject): Boolean;
    function Sub_007342F0(R: TXPackage): Boolean;
    function Sub_00734450(R: TXPackage): Boolean;
    function Sub_00734594(R: TXPackage): Boolean;
    function Sub_007346D8(R: TXPackage): Boolean;
    function Sub_00734778(R: TXPackage): Boolean;
    function Sub_0073486C(R: TXPackage): Boolean;
    function Sub_00734B68(R: TXPackage): Boolean;
    function Sub_00734B94(R: TXPackage): Boolean;
    function Sub_00734BC0(R: TXPackage): Boolean;
    function Sub_00734BFC(R: TXPackage): Boolean;
    function Sub_00734DF0(R: TObject): Boolean;                                 { ActionExecutePackage }
    function Sub_0073503C(R: TXPackage): Boolean;
    function Sub_007352B0(R: TXPackage): Boolean;
    function Sub_007359F0(R: TXPackage): Boolean;
    procedure Sub_00735B64(Value: Byte);
    procedure Sub_00735B6C;
    procedure Sub_00735BE0;
    procedure Sub_00735BF0;
    procedure Sub_00735C04(Stream: TStream);                                    { load replay }
    procedure Sub_00735D44(Stream: TStream);                                    { save replay }
    function Sub_00735E30(P: TXPackage): Boolean;
    procedure Sub_00735E68(Value: TObject);
    { LAN event overrides (VMT slots 0..4, 6..8, 16..18 of TXLan) }
    procedure Sub_00735E74(AClient: TObject);
    procedure Sub_00735F44(AClient: TObject);
    procedure Sub_00736018(AClient: TObject);
    procedure Sub_007360EC(AClient: TObject);
    procedure Sub_007361B4(AClient: TObject);
    procedure Sub_00736284;
    procedure Sub_00736350(AClient: TObject);
    procedure Sub_00736424;
    procedure Sub_007364E8;
    procedure Sub_007365B0(AClient: TObject);
    procedure Sub_0073667C(Code: Integer);
    function Sub_00736748: AnsiString;                                          { VMT slot 13 }
    function Sub_00736774(Index: Integer): TObject;
    function Sub_007367A0: Integer;
    procedure Sub_007367D8;                                                     { VMT slot 15 }
    { f5: the native VMT 0x731DB8 puts the routines above into these slots (they were not overrides) }
    procedure Sub_005BA600(AClient: TObject); override;                         { 0 = 0x735E74 }
    procedure Sub_005BA670(AClient: TObject); override;                         { 1 = 0x735F44 }
    procedure Sub_005BA718(AClient: TObject); override;                         { 2 = 0x7360EC }
    procedure Sub_005BA784(AClient: TObject); override;                         { 3 = 0x7361B4 }
    procedure Sub_005BA7F4(AClient: TObject); override;                         { 4 = 0x736018 }
    procedure Sub_005BA6FC; override;                                           { 6 = 0x736284 }
    procedure Sub_005BA710(AClient: TObject); override;                         { 7 = 0x736350 }
    procedure Sub_005BA714(Code: Integer); override;                            { 8 = 0x73667C }
    function Sub_005BA188: AnsiString; override;                                { 13 = 0x736748 }
    procedure Sub_005B6320; override;                                           { 15 = 0x7367D8 }
    procedure Sub_007370E4; override;                                           { 16 = 0x736424 }
    procedure Sub_007370E8; override;                                           { 17 = 0x7364E8 }
    procedure Sub_007370EC(AClient: TObject); override;                         { 18 = 0x7365B0 }
    procedure Sub_00736BE4(P: TObject); override;                               { 19 = 0x735E68 }
    { PORT: OC3SyncGuard }
    function Sync: TSyncState;                       { FSync, made when a protection needs it }
    function SyncClient: Boolean;                    { a client's package is read under SkipBadClientOrder }
    procedure SyncReadClient(P: TXPackage);          { SkipBadClientOrder: Sub_00734DF0 for a client's package }
    procedure SyncReadMove(P: TXPackage);            { its move order, before the script reads it }
    procedure SyncBeforeSend(P: TXPackage);          { the host's package of a tick is complete }
    procedure SyncNote(Start: Integer);              { a script action was appended to FWriter }
    procedure SyncNoteDeath(O: TObject);             { RepeatDeaths, FillAfterDeaths: O was just written into action 9 }
    procedure SyncWalkEntry(P: TXPackage; O: TObject; Tag: Integer; const To_: TAffineVector; var Count, Pos: Integer);
    procedure SyncBeforeTags;
    procedure SyncCutFill(P: TXPackage);
    procedure SyncSendRest;                          { FillAfterDeaths: the second package of the tick }
    procedure SyncRepeatDeaths;
    function SyncAttackFlags(O: TObject; Flags: Byte): Byte;   { RepeatTarget: O is just written into action 9 }
    procedure SyncRepeatTargets;
    procedure SyncCollectHealth(H: TSyncHealth; const Race: AnsiString);
    procedure SyncWriteHealth(P: TXPackage);         { SendUnitHealth, SendBuildingHealth }
    function SyncWriteLanRes(P: TXPackage): Integer; { SendExactResources }
    function SyncWritePlaces(P: TXPackage): Integer; { WalkToHostPlace }
    function SyncWriteWays(P: TXPackage): Integer;   { SendWays }
    function SyncReadWays(P: TXPackage): Boolean;
    function SyncGameTime: Double;                   { game seconds, as GetGameTime of the scripts }
    procedure SyncReport;                            { the game ends: the sums go to the log and begin anew }
    procedure SyncLog;
    procedure SyncCannot(Guard: TSyncGuard; const Why: string);
    procedure SyncAdded(Guard: TSyncGuard; P: TXPackage; Before, Count: Integer);
  end;

var
  { 0x8FA514 / 0x8FA518 / 0x8FA51C: default package version and packed float range }
  G008FA514: Integer = 1;
  G008FA518: Single = -512.0;
  G008FA51C: Single = 512.0;

implementation

uses SysUtils, D7Math, debug, OSWSerializer, OSWMisc, OSWScene, OSWCadencer, OSWApplicationFileIO, XMath, XProject,
  XGroup, XGameObject, XGameObjectsGrid, XPlayer, XSpacePartition, XAnimation, XDateTimeManager, XDScriptMisc,
  XGui, XTrackPoint, XWallConstructor, XCastleCollection, OC3Diag, dsBase, DSTypeArray, XDMScript, XWorld,
  OSWGeometry, Types;

const                                     { PORT: OC3SyncGuard }
  cSyncPlayerHead = 5;                    { of a script action of a player: 0, 3, player, state, 0 }

function Prj(Self: TXRecordManager): TXProject; inline;
begin
  Result := TXProject(Self.FProject);
end;

function Parser(Self: TXRecordManager): TOSWParserStruct; inline;
begin
  Result := TOSWParserStruct(Self.FParserSelectRecordManager);
end;

{ ---------------------------------------------------------------------------------------------- }

constructor TXRecordManager.Create(AOwner: TObject);
begin
  inherited Create(AOwner);
  FWriter := XRecordPackage.Sub_005B3D08;
  FWriter.Sub_005B4544($4B0);
  FField0669 := TPersistentObjectList.Create;
  FField0669.OwnsItems := False;
  FField0669.Capacity := $8000;
  FField0669.GrowthDelta := $1000;
  FField0684 := TPersistentObjectList.Create;
  FField0684.OwnsItems := False;
  FField0684.Capacity := $8000;
  FField0684.GrowthDelta := $1000;
  FField0679 := XAnimation.Sub_0086E054;
  FParserSelectRecordManager := TOSWParserStruct.Create(nil);
  FField0680 := 0;
  FField0766 := True;
  FField0682 := True;
  FField0683 := True;
  FField0224 := TPersistentObjectList.Create;
  FField0224.OwnsItems := False;
  FField0563 := G008FA514;
  FField0577 := G008FA518;
  FField0576 := G008FA51C;
  FField0753 := '';
end;

destructor TXRecordManager.Destroy;
begin
  SyncReport;                               { PORT }
  Sub_005B5190;
  FField0684.Sub_0089E1B4;
  FField0669.Sub_0089E1B4;
  XRecordPackage.Sub_005B3D2C(FWriter);
  FParserSelectRecordManager.Free;
  FField0224.Free;
  FSync.Free;                               { PORT }
  inherited Destroy;
end;

procedure TXRecordManager.Sub_00731E5C(P: TObject);
begin
  if FField0224.Sub_0089DF38(P) = -1 then
    FField0224.Sub_0089DD90(P);
end;

procedure TXRecordManager.Sub_00731E84;
begin
  FField0224.Clean;   { VMT +$4C }
end;

procedure TXRecordManager.Sub_00731E90;
begin
  FField0224.Clear;   { VMT +$48 }
end;

procedure TXRecordManager.Sub_00732040;
var
  L0: TXProject;
begin
  L0 := Prj(Self);
  if L0.FCadencer.Paused then Exit;
  FField0680 := (XDateTimeManager.TXDateTimeManager(L0.GetDateTimeManager).GetSpeedFactor * Prj(Self).FDeltaTime)
    + FField0680;
end;

procedure TXRecordManager.Sub_00732078;
const
  EntryNone = 0; EntryAll = 1; Entry180 = 2; Entry23F = 3;
var
  Entry, I, L4: Integer;
  L5: Boolean;
  LC: TXSpacePartition;
  L10: TPersistentObjectList;
  O: TObject;
  P: TXPackageWriter;
  G: TXGameObject;

  procedure Play180;   { label L180 of the original }
  begin
    FField0695 := 1;
    if FField0669.Count > 0 then
    begin
      O := FField0669.Sub_0089DF30(0);
      FField0669.Sub_0089DE54(0);
      Sub_00734DF0(O);
      if not Sub_00735E30(TXPackage(O)) then XRecordPackage.Sub_005B3D2C(TXPackage(O));
    end;
  end;

  procedure Tail3;
  begin
    if Sub_00735E30(FWriter) then
    begin
      P := XRecordPackage.Sub_005B3D08;
      FWriter := P;
      P.Sub_005B4544(1200);
    end;
  end;

  procedure Play23F;   { label L23F of the original }
  begin
    FField0695 := 1;
    if FField0684.Count > FRecordPackagesCursor then
    begin
      O := FField0684.Sub_0089DF30(FRecordPackagesCursor);
      { PORT: the package tag holds the Single time stamp written by Sub_00735E30 }
      if FField0680 >= PSingle(@TXPackage(O).FTag)^ then
      begin
        Sub_00734DF0(O);
        Inc(FRecordPackagesCursor);
      end;
    end;
  end;

begin
  FField0679 := XAnimation.Sub_0086E054;
  Entry := EntryAll;
  repeat
    case Entry of
      EntryAll:
        if FField0328 = 3 then
        begin
          if FMode in [2..3] then
          begin
            for I := 0 to FField0669.Count - 1 do
            begin
              O := FField0669.Sub_0089DF30(I);
              if SyncGuardOn[sgSkipBadClientOrder] then SyncReadClient(TXPackage(O))   { PORT }
              else
              Sub_00734DF0(O);
              XRecordPackage.Sub_005B3D2C(TXPackage(O));
            end;
            FField0669.Clear;
            if SyncGuardOn[sgRepeatDeaths] then SyncRepeatDeaths;   { PORT }
            if SyncGuardOn[sgRepeatTarget] then SyncRepeatTargets;  { PORT }
            if SyncGuardOn[sgFillAfterDeaths] then SyncBeforeTags;    { PORT }
            Sub_007333AC;
            SyncBeforeSend(FWriter);   { PORT }
            if FField0766 then Sub_00737134(FWriter) else Sub_00737100(FWriter);
            FField0695 := 1;
          end
          else
          begin
            if Sub_00735E30(FWriter) then
            begin
              if FField0766 then Sub_00737134(FWriter) else Sub_00737100(FWriter);
              FWriter := XRecordPackage.Sub_005B3D08;
            end;
            FWriter.Sub_005B4544(1200);
            Play180;
          end;
          Tail3;
          if (FSync <> nil) and (FSync.Rest <> nil) then SyncSendRest;   { PORT: FillAfterDeaths }
        end
        else if FField0328 = 2 then
        begin
          Sub_007333AC;
          if Sub_00735E30(FWriter) then
          begin
            P := XRecordPackage.Sub_005B3D08;
            FWriter := P;
            P.Sub_005B4544(1200);
          end;
          FField0695 := 1;
        end
        else if FField0328 = 1 then
          Play23F;
      Entry180:
        begin
          Play180;
          Tail3;
        end;
      Entry23F:
        Play23F;
    end;

    { L281 }
    LC := Prj(Self).GetSpacePartition;
    LC.FFreeSlot := 0;
    L10 := LC.FGameObjects;
    L5 := LC.FReuseFreeSlot;
    L4 := L10.Count;
    for I := L4 - 1 downto 0 do
    begin
      if L10.List^[I] = nil then
      begin
        if (I > 0) and L5 then LC.FFreeSlot := I;
        Continue;
      end;
      G := TXGameObject(L10.List^[I]);
      if (G.FField0799 and (1 shl 3)) <> 0 then
      begin
        XAnimation.Sub_0086E040(FField0679 + I);
        G.Sub_007CA2D8;
        G.FField0638 := G.FField0808;
        if (G.FField0799 and (1 shl 4)) <> 0 then
          G.FField0799 := G.FField0799 and not Byte(1 shl 3)
        else
          G.FField0799 := 0;
      end;
    end;

    Entry := EntryNone;
    if FField0328 = 1 then
    begin
      if FField0684.Count > FRecordPackagesCursor then
      begin
        O := FField0684.Sub_0089DF30(FRecordPackagesCursor);
        if FField0680 >= PSingle(@TXPackage(O).FTag)^ then Entry := Entry23F;
      end;
    end
    else if FField0328 = 3 then
    begin
      if (FMode = 1) and (FField0669.Count > 0) then
        Entry := Entry180
      else if (FMode <> 0) and Prj(Self).Sub_007182A0 then
        Sub_005B6320;   { virtual slot 15 }
    end;
  until Entry = EntryNone;
  Sub_00731E84;
  FField0695 := 0;
end;

function TXRecordManager.Sub_007323EC: Boolean;
begin
  case FField0328 of
    3: Result := FMode in [2..3];
    1: Result := not FField0681;
  else
    Result := True;
  end;
end;

function TXRecordManager.Sub_00732414(Machine: TObject; Index: Integer): Boolean;
var
  E: TXBaseState;
  F: Byte;
begin
  Result := True;
  if (FField0328 <> 0) and FField0681 then
  begin
    E := TXStateMachine(Machine).Sub_00863AA0(Index);
    F := E.FFlags;
    if FField0328 = 1 then
    begin
      Result := ((FField0695 = 1) and ((F and 2) <> 0)) or ((F and 8) <> 0);
      Exit;
    end;
    if FField0328 = 3 then
    begin
      if FField0329 <> 3 then begin Result := True; Exit; end;
      if FMode in [2, 3] then
      begin
        if (F and 2) = 0 then Exit;
      end
      else if FField0695 = 0 then
      begin
        Result := (F and 8) <> 0;
        if (F and 4) = 0 then Exit;
      end
      else if (F and 2) = 0 then Exit;
    end
    else if (F and 2) = 0 then Exit;
    if Sub_00733828(TXStateMachine(Machine)) then
    begin
      Sub_007340E4(Index);
      Sub_00733B68;
    end;
  end;
end;

{ Shared prologue of the group action writers: returns True when the action must be written. }
function WriteGate(Self: TXRecordManager; var Res: Boolean): Boolean;
begin
  Result := False;
  Res := True;
  with Self do
  begin
    if (FField0328 = 0) or not FField0681 or not FField0682 then Exit;
    if FField0328 = 1 then
    begin
      Res := FField0695 = 1;
      Exit;
    end
    else if FField0328 = 3 then
    begin
      if FField0329 <> 3 then
      begin
        Res := True;
        Exit;
      end;
      if not (FMode in [2, 3]) then
      begin
        Res := FField0695 = 1;
        Exit;
      end;
    end
    else
      debug.Sub_008CE250(FField0328 = 2, '');
  end;
  Result := True;
end;

function TXRecordManager.Sub_007324DC(AGroup: TObject; const C: TAffineVector): Boolean;
var
  L: Byte;
  P: TXGroup;
begin
  if not WriteGate(Self, Result) then Exit;
  P := TXGroup(AGroup);
  if P.FFormationChanged then Sub_00733124(P);
  L := 2;
  FWriter.Sub_005B4620(L, 1);
  Sub_007341A4(FWriter, P);
  FWriter.Sub_005B4788(TXPlayer(P.GetPlayer).FRandSeed);
  if FField0563 > 0 then
  begin
    FWriter.Sub_005B46AC(P.FPosition, FField0577, FField0576);
    FWriter.Sub_005B46AC(P.FDirection, FField0577, FField0576);
    FWriter.Sub_005B46AC(P.FTargetPosition, FField0577, FField0576);
    FWriter.Sub_005B46AC(P.FTargetDirection, FField0577, FField0576);
    FWriter.Sub_005B46E0(P.FAngle, FField0577, FField0576);
  end
  else
  begin
    FWriter.Sub_005B46A0(P.FPosition);
    FWriter.Sub_005B46A0(P.FDirection);
    FWriter.Sub_005B46A0(P.FTargetPosition);
    FWriter.Sub_005B46A0(P.FTargetDirection);
    FWriter.Sub_005B468C(P.FAngle);
  end;
  FWriter.Sub_005B4568;
  FWriter.Sub_005B4874(P.FDesignTime);
  FWriter.Sub_005B4874(P.FMakeCollectingPoints);
  FWriter.Sub_005B4874(P.FSmoothPointsStart);
  FWriter.Sub_005B4874(P.FSmoothPointsEnd);
  FWriter.Sub_005B4874(P.FUseArrowAngle);
  FWriter.Sub_005B4874(P.FCircular);
  FWriter.Sub_005B4874(P.FCircularBuilded);
  FWriter.Sub_005B4874(P.FPermitWidthReflection);
  FWriter.Sub_005B4874(P.FPermitHeightReflection);
  FWriter.Sub_005B4874(P.FNearestPoint);
  FWriter.Sub_005B4874(P.FAdditingMode);
  FWriter.Sub_005B4874(P.FCCDirToPos);
  FWriter.Sub_005B4874(P.FExtPointsBuild);
  FWriter.Sub_005B4574;
  if FField0563 > 0 then
  begin
    if P.FExtPointsBuild then
    begin
      FWriter.Sub_005B46E0(P.FExtPointsAngle, FField0577, FField0576);
      FWriter.Sub_005B46E0(P.FExtPointsMinDist, FField0577, FField0576);
      FWriter.Sub_005B46E0(P.FExtPointsMaxDist, FField0577, FField0576);
    end;
    FWriter.Sub_005B46AC(C, FField0577, FField0576);
  end
  else
  begin
    if P.FExtPointsBuild then
    begin
      FWriter.Sub_005B468C(P.FExtPointsAngle);
      FWriter.Sub_005B468C(P.FExtPointsMinDist);
      FWriter.Sub_005B468C(P.FExtPointsMaxDist);
    end;
    FWriter.Sub_005B46A0(C);
  end;
end;

function TXRecordManager.Sub_00732850(AGroup: TObject): Boolean;
var
  B: Byte;
begin
  if not WriteGate(Self, Result) then Exit;
  B := 10;
  FWriter.Sub_005B4620(B, 1);
  Sub_007341A4(FWriter, AGroup);
end;

function TXRecordManager.Sub_007328E4(AGroup: TObject): Boolean;
var
  B: Byte;
begin
  if not WriteGate(Self, Result) then Exit;
  B := 11;
  FWriter.Sub_005B4620(B, 1);
  Sub_007341A4(FWriter, AGroup);
end;

function TXRecordManager.Sub_00732978(AGroup: TObject; Index: Integer): Boolean;
var
  B: Byte;
begin
  if not WriteGate(Self, Result) then Exit;
  B := 12;
  FWriter.Sub_005B4620(B, 1);
  Sub_007341A4(FWriter, AGroup);
  FWriter.Sub_005B479C(SmallInt(Index));
end;

procedure WriteTargetAction(Self: TXRecordManager; A: TXGroup; Marker: Byte);
begin
  with Self do
  begin
    if A.FFormationChanged then Sub_00733124(A);
    FWriter.Sub_005B4620(Marker, 1);
    Sub_007341A4(FWriter, A);
    FWriter.Sub_005B4788(TXPlayer(A.GetPlayer).FRandSeed);
    if FField0563 > 0 then
    begin
      FWriter.Sub_005B46AC(A.FTargetPosition, FField0577, FField0576);
      FWriter.Sub_005B46AC(A.FTargetDirection, FField0577, FField0576);
      FWriter.Sub_005B46E0(A.FAngle, FField0577, FField0576);
    end
    else
    begin
      FWriter.Sub_005B46A0(A.FTargetPosition);
      FWriter.Sub_005B46A0(A.FTargetDirection);
      FWriter.Sub_005B468C(A.FAngle);
    end;
    FWriter.Sub_005B4568;
    FWriter.Sub_005B4874(A.FDesignTime);
    FWriter.Sub_005B4874(A.FUseArrowAngle);
    FWriter.Sub_005B4874(A.FCircular);
    FWriter.Sub_005B4874(A.FCircularBuilded);
    FWriter.Sub_005B4574;
  end;
end;

function TXRecordManager.Sub_00732A2C(AGroup: TObject): Boolean;
begin
  if not WriteGate(Self, Result) then Exit;
  WriteTargetAction(Self, TXGroup(AGroup), 3);
end;

function TXRecordManager.Sub_00732BDC(AGroup: TObject): Boolean;
begin
  if not WriteGate(Self, Result) then Exit;
  WriteTargetAction(Self, TXGroup(AGroup), 4);
end;

function TXRecordManager.Sub_00732D8C(AGroup: TObject): Boolean;
var
  V0, V1, V2: Byte;
  Grid: TXGameObjectsGrid;
begin
  Result := True;
  if (FField0328 <> 0) and FField0681 and FField0682 then
  begin
    if FField0328 = 1 then
    begin
      Result := FField0695 = 1;
      Exit;
    end
    else if FField0328 = 3 then
    begin
      if FField0329 <> 3 then
      begin
        Result := True;
        Exit;
      end;
      if not (FMode in [2, 3]) then
        if FField0695 = 0 then Result := False
        else
        begin
          Result := True;
          Exit;
        end;
    end
    else
      debug.Sub_008CE250(FField0328 = 2, '');
    Grid := TXGroup(AGroup).FGameObjectsGrid;
    V2 := 5;
    FWriter.Sub_005B4620(V2, 1);
    Sub_007341A4(FWriter, AGroup);
    FWriter.Sub_005B479C(SmallInt(Grid.Width));
    V0 := Grid.Member1135;
    FWriter.Sub_005B4620(V0, 1);
    FWriter.Sub_005B479C(SmallInt(Grid.Member1072));
    FWriter.Sub_005B479C(SmallInt(Grid.Member1062));
    V1 := Grid.Member1049;
    FWriter.Sub_005B4620(V1, 1);
    FWriter.Sub_005B4568;
    FWriter.Sub_005B4874(Grid.Member1190);
    FWriter.Sub_005B4874(Grid.FField0529);
    FWriter.Sub_005B4874(Grid.Member0564);
    FWriter.Sub_005B4574;
  end;
end;

function TXRecordManager.Sub_00732EF8(AGroup: TObject): Boolean;
var
  B: Byte;
  I: Integer;
  P: TXGroup;
  Cell: TXCastleWallCell;
begin
  Result := True;
  if (FField0328 <> 0) and FField0681 and FField0682 then
  begin
    if FField0328 = 1 then
    begin
      Result := FField0695 = 1;
      Exit;
    end;
    if FField0328 = 3 then
    begin
      if FField0329 <> 3 then
      begin
        Result := True;
        Exit;
      end;
      if not (FMode in [2..3]) then
      begin
        Result := False;
        if FField0695 <> 0 then Exit;
      end;
    end
    else
      debug.Sub_008CE250(FField0328 = 2, '');
    P := TXGroup(AGroup);
    B := 6;
    FWriter.Sub_005B4620(B, 1);
    Sub_007341A4(FWriter, P);
    if FField0563 > 0 then
    begin
      FWriter.Sub_005B46E0(P.FField0820, FField0577, FField0576);
      FWriter.Sub_005B46AC(P.FField0822, FField0577, FField0576);
    end
    else
    begin
      FWriter.Sub_005B468C(P.FField0820);
      FWriter.Sub_005B46A0(P.FField0822);
    end;
    FWriter.Sub_005B479C(SmallInt(P.FField0819));
    FWriter.Sub_005B4760(Boolean(PByte(@P.FField0825)^));   { the game writes the low byte }
    FWriter.Sub_005B4760(P.FStretchWallMode);
    if P.FStretchWallMode then
    begin
      FWriter.Sub_005B479C(SmallInt(P.GetCountGameObjects));
      for I := 0 to P.GetCountGameObjects - 1 do
      begin
        Cell := TXCastleWallCell(TXTrackPoint(TXGameObject(P.Sub_007B1D58(I)).FField0495).F164);
        if Cell = nil then
          FWriter.Sub_005B47F4('')
        else
        begin
          FWriter.Sub_005B47F4(Cell.FWall.FBlock.FObjectName);
          FWriter.Sub_005B479C(SmallInt(Cell.FX));
          FWriter.Sub_005B479C(SmallInt(Cell.FY));
        end;
      end;
    end;
  end;
end;

function TXRecordManager.Sub_00733124(AGroup: TObject): Boolean;
var
  B, K: Byte;
  P: TXGroup;
begin
  Result := True;
  K := FField0328;
  if (K <> 0) and FField0681 and FField0682 then
  begin
    if K = 1 then
      Result := FField0695 = 1
    else
    begin
      if K = 3 then
      begin
        if FField0329 <> 3 then
        begin
          Result := True;
          Exit;
        end;
        if not (FMode in [2..3]) then
          if FField0695 = 0 then Result := False
          else
          begin
            Result := True;
            Exit;
          end;
      end
      else
        debug.Sub_008CE250(K = 2, '');
      P := TXGroup(AGroup);
      B := 1;
      FWriter.Sub_005B4620(B, 1);
      Sub_007341A4(FWriter, P);
      FWriter.Sub_005B4760(P.FRandomOffset);
      FWriter.Sub_005B468C(P.FMinX);
      FWriter.Sub_005B468C(P.FMinY);
      FWriter.Sub_005B468C(P.FOffsetX);
      FWriter.Sub_005B468C(P.FOffsetY);
      P.FFormationChanged := False;
    end;
  end;
end;

function TXRecordManager.Sub_00733230(AObject: TObject): Boolean;
var
  S: Single;
  B: Byte;
  A: TXGameObject;
begin
  Result := True;
  A := TXGameObject(AObject);
  if A.FGroup <> nil then
    if (FField0328 <> 0) and FField0681 and FField0682 then
    begin
      if FField0328 = 1 then
      begin
        Result := FField0695 = 1;
        Exit;
      end
      else if FField0328 = 3 then
      begin
        if FField0329 <> 3 then
        begin
          Result := True;
          Exit;
        end;
        if not (FMode in [2, 3]) then
        begin
          Result := FField0695 = 1;
          Exit;
        end;
      end
      else
        debug.Sub_008CE250(FField0328 = 2, '');
      B := 7;
      FWriter.Sub_005B4620(B, 1);
      Sub_00734134(FWriter, A);
      S := XMath.Sub_0050DBF0(A.FUp.FCoords[0], A.FUp.FCoords[2]);
      if FField0563 > 0 then FWriter.Sub_005B46E0(S, FField0577, FField0576)
      else FWriter.Sub_005B468C(S);
      FWriter.Sub_005B4838(Byte(TXTrackPoint(A.FField0495).F44));   { the game writes the low byte }
      if FField0563 > 0 then
      begin
        FWriter.Sub_005B46E0(A.FPosition.FCoords[0], FField0577, FField0576);
        FWriter.Sub_005B46E0(A.FPosition.FCoords[2], FField0577, FField0576);
      end
      else
      begin
        FWriter.Sub_005B468C(A.FPosition.FCoords[0]);
        FWriter.Sub_005B468C(A.FPosition.FCoords[2]);
      end;
    end;
end;

procedure TXRecordManager.Sub_007333AC;
var
  I, Cnt, Pos: Integer;
  B, S: Byte;
  L: TPersistentObjectList;
  E: TXGameObject;
  Goal: TAffineVector;                                     { PORT: what is written as the state target position }
begin
  if not (FField0328 in [0, 1]) and FField0681 then
  begin
    Cnt := 0;
    Pos := 0;
    L := Prj(Self).GetSpacePartition.FGameObjects;
    for I := L.Count - 1 downto 0 do
      if L.List^[I] <> nil then
      begin
        E := TXGameObject(L.List^[I]);
        if (E.FField0799 and (1 shl 4)) <> 0 then
        begin
          if Cnt = 0 then
          begin
            B := 9;
            FWriter.Sub_005B4620(B, 1);
            FWriter.Sub_005B4788(FField0679);
            Pos := FWriter.FPosition;
            FWriter.Sub_005B4774(0);
          end;
          Inc(Cnt);
          Sub_00734134(FWriter, E);
          S := E.FField0799 or (1 shl 3);
          if SyncGuardOn[sgRepeatTarget] then S := SyncAttackFlags(E, S);   { PORT }
          Goal := E.FStateTargetPosition;
          if SyncGuardOn[sgOwnPlaceAtStop] and (FField0328 = 3) then        { PORT }
            if SyncStopsElsewhere(E.FField0808, E.FStateTargetObject <> nil, PAffineVector(E.Sub_004CA480)^[0],
              PAffineVector(E.Sub_004CA480)^[2], Goal[0], Goal[2]) then
            begin
              Goal := PAffineVector(E.Sub_004CA480)^;
              S := S or 2;
            end;
          FWriter.Sub_005B4620(S, 1);
          FWriter.Sub_005B4774(E.FField0808);
          if (S and 1) <> 0 then
            Sub_00734134(FWriter, E.FStateTargetObject);
          if (S and 2) <> 0 then
            if FField0563 > 1 then
            begin
              FWriter.Sub_005B46E0(Goal[0], FField0577, FField0576);
              FWriter.Sub_005B46E0(Goal[2], FField0577, FField0576);
            end
            else
            begin
              FWriter.Sub_005B468C(Goal[0]);
              FWriter.Sub_005B468C(Goal[2]);
            end;
          if (S and 4) <> 0 then
            FWriter.Sub_005B468C(E.FField0794);
          E.FField0799 := E.FField0799 and not Byte(1 shl 4);
          if SyncGuardOn[sgRepeatDeaths] or SyncGuardOn[sgFillAfterDeaths] then SyncNoteDeath(E);   { PORT }
        end;
      end;
    if Cnt <> 0 then
      FWriter.Sub_005B4594(Cnt, 4, Pos);
  end;
end;

function TXRecordManager.Sub_00733590(Machine: TXStateMachine; State: Integer): Boolean;
var
  Obj: TObject;
  Kind, Z: Byte;
begin
  Result := False;
  if FField0206 <> nil then
    debug.Sub_008CE250(False, 'TXRecordManager.BeginCustomPackage in progress')
  else if (Machine <> nil) and (Machine.FField0842 <> nil) and (FField0328 >= 2) and FField0681
    and ((FField0328 <> 3) or (FField0329 = 3)) and (State >= 0) and (Machine.Sub_00863B54 - 1 >= State) then
  begin
    Result := True;
    Obj := Machine.FField0842;
    if Obj is TXGameObject then Kind := 2
    else if Obj is TXGroup then Kind := 1
    else if Obj is TXPlayer then Kind := 3
    else if Obj = TObject(Prj(Self).GetGuiBaseControl) then Kind := 4
    else if TObject(Prj(Self).FMap) = Machine.FField0842 then Kind := 5
    else Kind := 0;
    if Kind <> 0 then
    begin
      FField0206 := XRecordPackage.Sub_005B3D08;
      FField0206.Sub_005B4544(0);
      FField0204 := Kind;
      if SyncGuardAny then                          { PORT }
        Sync.WriteState := Machine.Sub_00863AA0(State).Name;
      FCustomMachine := Machine;
      FField0203 := Machine.FField0842;
      Z := 0;
      FField0206.Sub_005B4620(Z, 1);
      FField0206.Sub_005B4620(FField0204, 1);
      case FField0204 of
        1: Sub_007341A4(FField0206, FField0203);
        2: Sub_00734134(FField0206, FField0203);
        3: Sub_00734178(FField0206, FField0203);
      end;
      if FField0563 > 0 then
        FField0206.Sub_005B4838(Byte(State))
      else
        FField0206.Sub_005B4620(State, 4);
      Z := 0;
      FField0206.Sub_005B4620(Z, 1);
      Result := True;
    end
    else
    begin
      FField0203 := nil;
      FCustomMachine := nil;
      FField0204 := 0;
    end;
  end;
end;

{ PORT: SkipDeadTarget }
function SyncTargetIsDead(UniqueID: Integer): Boolean;
var
  O: TObject;
begin
  O := TXSpacePartition(G_008FA508.GetSpacePartition).Sub_00828528(UniqueID);
  Result := not (O is TXGameObject) or (TXGameObject(O).FField0808 and cSyncTagDeath <> 0);
end;

procedure TXRecordManager.Sub_007337DC;
var
  S0: Byte;
  I: Integer;
begin
  if FField0206 = nil then Exit;
  { PORT: SkipDeadTarget: an attack order of the host against a dead target is not sent }
  if SyncGuardOn[sgSkipDeadTarget] and (FMode in [2..3]) and (FField0204 = 3) and (FField0563 > 0)
    and (Sync.WriteState = 'ReadOrder') and SyncDeadTarget(FField0206, cSyncPlayerHead, SyncTargetIsDead) then
  begin
    XRecordPackage.Sub_005B3D2C(FField0206);
    FField0206 := nil;
    Exit;
  end;
  S0 := 1;
  FField0206.Sub_005B4620(S0, 1);
  { PORT: FixOrderSize: a client's move order says how many units it really holds }
  if SyncGuardOn[sgFixOrderSize] and (FMode = 1) and (FField0204 = 3) and (FField0563 > 0)
    and (Sync.WriteState = 'ReadMove') then
    SyncFixOwnMove(FField0206, cSyncPlayerHead);
  I := FWriter.Sub_005B3E30;                    { PORT }
  FWriter.Sub_005B4948(FField0206);
  if SyncGuardAny then SyncNote(I);             { PORT }
  XRecordPackage.Sub_005B3D2C(FField0206);
  FField0206 := nil;
end;

function TXRecordManager.Sub_00733828(Machine: TXStateMachine): Boolean;
var
  K, X: Byte;
  O, Z: TObject;
  B: TXGroup;
  GO: TXGameObject;
begin
  Result := False;
  if FField0206 <> nil then
    debug.Sub_008CE250(False, 'TXRecordManager.BeginSynch in progress')
  else if (Machine <> nil) and (Machine.FField0842 <> nil) and not (FField0328 in [0..1]) and FField0681
    and ((FField0328 <> 3) or (FField0329 = 3)) then
  begin
    Result := True;
    O := Machine.FField0842;
    if O is TXGameObject then K := 2
    else if O is TXGroup then K := 1
    else if O is TXPlayer then K := 3
    else if O = TObject(Prj(Self).GetGuiBaseControl) then K := 4
    else K := 0;
    if K <> 0 then
    begin
      FField0206 := XRecordPackage.Sub_005B3D08;
      FField0206.Sub_005B4544(0);
      FField0204 := K;
      FCustomMachine := Machine;
      FField0203 := Machine.FField0842;
      X := 8;
      FField0206.Sub_005B4620(X, 1);
      FField0206.Sub_005B4620(FField0204, 1);
      case FField0204 of
        1:
          begin
            B := TXGroup(FField0203);
            Sub_007341A4(FField0206, B);
            FField0206.Sub_005B4788(TXPlayer(B.GetPlayer).FRandSeed);
            Z := B.FStateTargetObject;
            if Z is TXGroup then
            begin
              K := 1;
              FField0206.Sub_005B4620(K, 1);
              Sub_007341A4(FField0206, B.FStateTargetObject);
            end
            else if Z is TXGameObject then
            begin
              K := 2;
              FField0206.Sub_005B4620(K, 1);
              Sub_00734134(FField0206, B.FStateTargetObject);
            end
            else
            begin
              K := 0;
              FField0206.Sub_005B4620(K, 1);
            end;
            if FField0563 > 0 then
            begin
              FField0206.Sub_005B46AC(B.FStateTargetPosition.Sub_00890D28, FField0577, FField0576);
              FField0206.Sub_005B46E0(B.FStateTargetAngle, FField0577, FField0576);
            end
            else
            begin
              FField0206.Sub_005B46A0(B.FStateTargetPosition.Sub_00890D28);
              FField0206.Sub_005B468C(B.FStateTargetAngle);
            end;
          end;
        2:
          begin
            GO := TXGameObject(FField0203);
            Sub_00734134(FField0206, GO);
            FField0206.Sub_005B46E0(GO.FPosition.FCoords[0], FField0577, FField0576);
            FField0206.Sub_005B46E0(GO.FPosition.FCoords[2], FField0577, FField0576);
          end;
        3: Sub_00734178(FField0206, FField0203);
      end;
      Result := True;
    end
    else
    begin
      FField0203 := nil;
      FCustomMachine := nil;
      FField0204 := 0;
    end;
  end;
end;

procedure TXRecordManager.Sub_00733B68;
var
  S0: Byte;
begin
  if FField0206 = nil then Exit;
  S0 := 0;
  FField0206.Sub_005B4620(S0, 1);
  FWriter.Sub_005B4948(FField0206);
  XRecordPackage.Sub_005B3D2C(FField0206);
  FField0206 := nil;
end;

procedure TXRecordManager.Sub_00733BB4(Index: Integer; Check: Boolean);
var
  L: Byte;
begin
  if (FField0206 <> nil) and (not Check or ((FCustomMachine.FStack.Sub_008660B8(Index) and 2) <> 0)) then
  begin
    L := 2;
    FField0206.Sub_005B4620(L, 1);
    FField0206.Sub_005B479C(SmallInt(Index));
    FField0206.Sub_005B4774(FCustomMachine.Sub_008642F8(Index));
  end;
end;

procedure TXRecordManager.Sub_00733C28(Index: Integer; Check: Boolean);
var
  K: Byte;
begin
  if (FField0206 = nil) or (Check and ((FCustomMachine.FStack.Sub_008660B8(Index) and 2) = 0)) then Exit;
  K := 3;
  FField0206.Sub_005B4620(K, 1);
  FField0206.Sub_005B479C(SmallInt(Index));
  FField0206.Sub_005B468C(FCustomMachine.Sub_00864238(Index));
end;

procedure TXRecordManager.Sub_00733CA0(Index: Integer; Check: Boolean);
var
  B: Byte;
begin
  if FField0206 <> nil then
    if not Check or ((FCustomMachine.FStack.Sub_008660B8(Index) and 2) <> 0) then
    begin
      B := 4;
      FField0206.Sub_005B4620(B, 1);
      FField0206.Sub_005B479C(SmallInt(Index));
      FField0206.Sub_005B47B0(FCustomMachine.Sub_00864210(Index));
    end;
end;

procedure TXRecordManager.Sub_00733D50(Index: Integer);
var
  B: Byte;
begin
  if FField0206 = nil then Exit;
  if (Index < 0) or (Index > 7) then Exit;
  B := 6;
  FField0206.Sub_005B4620(B, 1);
  FField0206.Sub_005B4838(Byte(Index));
  case Index of
    0: FField0206.Sub_005B468C(PSingle(@XDScriptMisc.G0090448C)^);
    1: FField0206.Sub_005B468C(PSingle(@XDScriptMisc.G00904490)^);
    2: FField0206.Sub_005B468C(PSingle(@XDScriptMisc.G00904494)^);
    3: FField0206.Sub_005B468C(PSingle(@XDScriptMisc.G00904498)^);
    4: FField0206.Sub_005B468C(PSingle(@XDScriptMisc.G0090449C)^);
    5: FField0206.Sub_005B468C(PSingle(@XDScriptMisc.G009044A0)^);
    6: FField0206.Sub_005B468C(PSingle(@XDScriptMisc.G009044A4)^);
    7: FField0206.Sub_005B468C(PSingle(@XDScriptMisc.G009044A8)^);
  else
    debug.Sub_008CE250(False, '');
  end;
end;

procedure TXRecordManager.Sub_00733E7C(Index: Integer);
var
  B: Byte;
begin
  if (FField0206 <> nil) and (Index >= 0) and (Index <= 7) then
  begin
    B := 5;
    FField0206.Sub_005B4620(B, 1);
    FField0206.Sub_005B4838(Byte(Index));
    { PORT: these globals are 32-bit values in the game (objects or integers) }
    case Index of
      0: FField0206.Sub_005B4774(PInteger(@XDScriptMisc.G00904464)^);
      1: FField0206.Sub_005B4774(PInteger(@XDScriptMisc.G00904468)^);
      2: FField0206.Sub_005B4774(PInteger(@XDScriptMisc.G0090446C)^);
      3: FField0206.Sub_005B4774(PInteger(@XDScriptMisc.G00904470)^);
      4: FField0206.Sub_005B4774(PInteger(@XDScriptMisc.G00904474)^);
      5: FField0206.Sub_005B4774(PInteger(@XDScriptMisc.G00904478)^);
      6: FField0206.Sub_005B4774(PInteger(@XDScriptMisc.G0090447C)^);
      7: FField0206.Sub_005B4774(PInteger(@XDScriptMisc.G00904480)^);
    else
      debug.Sub_008CE250(False, '');
    end;
  end;
end;

procedure TXRecordManager.Sub_00733FB0(Index: Integer);
var
  B: Byte;
begin
  if (FField0206 <> nil) and (Index >= 0) and (Index <= 7) then
  begin
    B := 7;
    FField0206.Sub_005B4620(B, 1);
    FField0206.Sub_005B4838(Byte(Index));
    case Index of
      0: FField0206.Sub_005B47B0(XDScriptMisc.G009044AC);
      1: FField0206.Sub_005B47B0(XDScriptMisc.G009044B0);
      2: FField0206.Sub_005B47B0(XDScriptMisc.G009044B4);
      3: FField0206.Sub_005B47B0(XDScriptMisc.G009044B8);
      4: FField0206.Sub_005B47B0(XDScriptMisc.G009044BC);
      5: FField0206.Sub_005B47B0(XDScriptMisc.G009044C0);
      6: FField0206.Sub_005B47B0(XDScriptMisc.G009044C4);
      7: FField0206.Sub_005B47B0(XDScriptMisc.G009044C8);
    else
      debug.Sub_008CE250(False, '');
    end;
  end;
end;

procedure TXRecordManager.Sub_007340E4(Index: Integer);
var
  S0: Byte;
begin
  if FField0206 = nil then Exit;
  S0 := 1;
  FField0206.Sub_005B4620(S0, 1);
  if FField0563 > 0 then
    FField0206.Sub_005B4838(Byte(Index))
  else
    FField0206.Sub_005B479C(SmallInt(Index));
end;

procedure TXRecordManager.Sub_00734134(W: TXPackage; AObject: TObject);
begin
  if FField0563 > 0 then
  begin
    if AObject = nil then W.Sub_005B4788(0)
    else W.Sub_005B4788(TXGameObject(AObject).FUniqueID);
  end
  else
  begin
    if AObject = nil then W.Sub_005B4774(0)
    else W.Sub_005B4774(TXGameObject(AObject).FUniqueID);
  end;
end;

procedure TXRecordManager.Sub_00734178(W: TXPackage; APlayer: TObject);
begin
  if APlayer = nil then W.Sub_005B4838($FF)
  else W.Sub_005B4838(Byte(TXPlayer(APlayer).Sub_0078E2B0));
end;

procedure TXRecordManager.Sub_007341A4(W: TXPackage; AGroup: TObject);
begin
  if AGroup = nil then
  begin
    W.Sub_005B4838($FF);
    Exit;
  end;
  W.Sub_005B4838(Byte(TXPlayer(TXGroup(AGroup).GetPlayer).Sub_0078E2B0));
  W.Sub_005B4838(Byte(TXGroup(AGroup).Index));
end;

function TXRecordManager.Sub_007341E4(R: TXPackage; var AObject: TObject): Integer;
begin
  if FField0563 > 0 then
    Result := R.Sub_005B4170
  else
    Result := R.Sub_005B415C;
  AObject := Prj(Self).GetSpacePartition.Sub_00828528(Result);
end;

function TXRecordManager.Sub_00734220(R: TXPackage; var APlayer: TObject): Boolean;
var
  W: SmallInt;
begin
  W := R.Sub_005B40BC;
  APlayer := Prj(Self).FPlayers.Sub_0078F8E4(W);
  Result := True;
end;

function TXRecordManager.Sub_00734250(R: TXPackage; var AGroup: TObject; var APlayer: TObject): Boolean;
var
  W, V: SmallInt;
  Pl: TXPlayer;
begin
  Result := True;
  W := R.Sub_005B40BC;
  if W = $FF then
  begin
    AGroup := nil;
    APlayer := nil;
  end
  else
  begin
    V := R.Sub_005B40BC;
    Pl := Prj(Self).FPlayers.Sub_0078F8E4(W);
    APlayer := Pl;
    if (Pl <> nil) and (V >= 0) and (Pl.FGroups.Count > V) then
      AGroup := Pl.FGroups.Items[V]
    else
      AGroup := nil;
  end;
end;

function TXRecordManager.Sub_007342F0(R: TXPackage): Boolean;
var
  A: Single;
  O: TObject;
  GO: TXGameObject;
  V: TAffineVector;
  B: Integer;
begin
  Result := False;
  Sub_007341E4(R, O);
  if FField0563 > 0 then
    A := R.Sub_005B4110(FField0577, FField0576)
  else
    A := R.Sub_005B4148;
  B := R.Sub_005B40BC;
  if FField0563 > 0 then
  begin
    V[0] := R.Sub_005B4110(FField0577, FField0576);
    V[2] := R.Sub_005B4110(FField0577, FField0576);
  end
  else
  begin
    V[0] := R.Sub_005B4148;
    V[2] := R.Sub_005B4148;
  end;
  V[1] := 0;
  Prj(Self).Sub_007175F0(V[1], V[0], V[2]);
  V[1] := V[1] + 3.25;
  if O <> nil then
  begin
    GO := TXGameObject(O);
    GO.FUp.FCoords[0] := D7Sin(A);
    GO.FUp.Sub_00890D34(2, D7Cos(A));
    GO.FField0226 := True;
    XTrackPoint.TXTrackPoint(GO.FField0495).Sub_007D1D34(B);
    GO.FField0379 := False;
    GO.Sub_007CFD1C(V);
    GO.Sub_004CB948(GO.FPosition);   { virtual (VMT +$A4) }
    Result := True;
  end;
end;

function ReadTargetAction(Self: TXRecordManager; R: TXPackage; Kind: Integer): Boolean;
var
  OG, OP: TObject;
  O: TXGroup;
  A, B: TAffineVector;
begin
  Result := False;
  with Self do
  begin
    Sub_00734250(R, OG, OP);
    if OG <> nil then
    begin
      O := TXGroup(OG);
      TXPlayer(OP).FRandSeed := R.Sub_005B4170;
      if FField0563 > 0 then
      begin
        A := R.Sub_005B4134(FField0577, FField0576);
        B := R.Sub_005B4134(FField0577, FField0576);
        O.Sub_007BFED8(A, B);
        O.SetAngle(R.Sub_005B4110(FField0577, FField0576));
      end
      else
      begin
        A := R.Sub_005B412C;
        B := R.Sub_005B412C;
        O.Sub_007BFED8(A, B);
        O.SetAngle(R.Sub_005B4148);
      end;
      R.Sub_005B3E6C;
      O.SetDesignTime(R.Sub_005B40E4);
      O.FUseArrowAngle := R.Sub_005B40E4;
      O.FCircular := R.Sub_005B40E4;
      O.FCircularBuilded := R.Sub_005B40E4;
      R.Sub_005B3E78;
      if Kind = 3 then O.Sub_007B65FC else O.Sub_007B7264;
      Result := True;
    end;
  end;
end;

function TXRecordManager.Sub_00734450(R: TXPackage): Boolean;
begin
  Result := ReadTargetAction(Self, R, 3);
end;

function TXRecordManager.Sub_00734594(R: TXPackage): Boolean;
begin
  Result := ReadTargetAction(Self, R, 4);
end;

function TXRecordManager.Sub_007346D8(R: TXPackage): Boolean;
var
  A, B: TObject;
  G: TXGroup;
begin
  Result := False;
  Sub_00734250(R, A, B);
  if A <> nil then
  begin
    G := TXGroup(A);
    G.SetRandomOffset(R.Sub_005B40A8);
    G.SetMinX(R.Sub_005B4148);
    G.SetMinY(R.Sub_005B4148);
    G.SetOffsetX(R.Sub_005B4148);
    G.SetOffsetY(R.Sub_005B4148);
    G.FFormationChanged := False;
    Result := True;
  end;
end;

function TXRecordManager.Sub_00734778(R: TXPackage): Boolean;
var
  O, X: TObject;
  B1, B2: Byte;
  Grid: TXGameObjectsGrid;
begin
  Result := False;
  Sub_00734250(R, O, X);
  if O <> nil then
  begin
    Grid := TXGroup(O).FGameObjectsGrid;
    Grid.Sub_007C2544(R.Sub_005B4180);
    R.Sub_005B3E84(B1, 1);
    Grid.Sub_007C255C(B1);
    Grid.Member1072 := R.Sub_005B4180;
    Grid.Member1062 := R.Sub_005B4180;
    R.Sub_005B3E84(B2, 1);
    Grid.Member1049 := B2;
    R.Sub_005B3E6C;
    Grid.Sub_007C2834(R.Sub_005B40E4);
    Grid.FField0529 := R.Sub_005B40E4;
    Grid.Member0564 := R.Sub_005B40E4;
    R.Sub_005B3E78;
    Grid.Sub_007C0540;
    Result := True;
  end;
end;

function TXRecordManager.Sub_0073486C(R: TXPackage): Boolean;
var
  OG, OQ: TObject;
  P: TXGroup;
  V1, V2, V3: TAffineVector;
begin
  Result := False;
  Sub_00734250(R, OG, OQ);
  if OG = nil then Exit;
  P := TXGroup(OG);
  TXPlayer(OQ).FRandSeed := R.Sub_005B4170;
  if FField0563 > 0 then
  begin
    V1 := R.Sub_005B4134(FField0577, FField0576);
    V2 := R.Sub_005B4134(FField0577, FField0576);
    P.Sub_007BFF00(V1, V2);
    V1 := R.Sub_005B4134(FField0577, FField0576);
    V2 := R.Sub_005B4134(FField0577, FField0576);
    P.Sub_007BFED8(V1, V2);
    P.SetAngle(R.Sub_005B4110(FField0577, FField0576));
  end
  else
  begin
    V1 := R.Sub_005B412C;
    V2 := R.Sub_005B412C;
    P.Sub_007BFF00(V1, V2);
    V1 := R.Sub_005B412C;
    V2 := R.Sub_005B412C;
    P.Sub_007BFED8(V1, V2);
    P.SetAngle(R.Sub_005B4148);
  end;
  R.Sub_005B3E6C;
  P.SetDesignTime(R.Sub_005B40E4);
  P.FMakeCollectingPoints := R.Sub_005B40E4;
  P.FSmoothPointsStart := R.Sub_005B40E4;
  P.FSmoothPointsEnd := R.Sub_005B40E4;
  P.FUseArrowAngle := R.Sub_005B40E4;
  P.FCircular := R.Sub_005B40E4;
  P.FCircularBuilded := R.Sub_005B40E4;
  P.FPermitWidthReflection := R.Sub_005B40E4;
  P.FPermitHeightReflection := R.Sub_005B40E4;
  P.FNearestPoint := R.Sub_005B40E4;
  P.FAdditingMode := R.Sub_005B40E4;
  P.FCCDirToPos := R.Sub_005B40E4;
  P.FExtPointsBuild := R.Sub_005B40E4;
  R.Sub_005B3E78;
  if FField0563 > 0 then
  begin
    if P.FExtPointsBuild then
    begin
      P.FExtPointsAngle := R.Sub_005B4110(FField0577, FField0576);
      P.FExtPointsMinDist := R.Sub_005B4110(FField0577, FField0576);
      P.FExtPointsMaxDist := R.Sub_005B4110(FField0577, FField0576);
    end;
    V3 := R.Sub_005B4134(FField0577, FField0576);
    P.Sub_007B7D4C(V3);
  end
  else
  begin
    if P.FExtPointsBuild then
    begin
      P.FExtPointsAngle := R.Sub_005B4148;
      P.FExtPointsMinDist := R.Sub_005B4148;
      P.FExtPointsMaxDist := R.Sub_005B4148;
    end;
    V3 := R.Sub_005B412C;
    P.Sub_007B7D4C(V3);
  end;
  Result := True;
end;

function TXRecordManager.Sub_00734B68(R: TXPackage): Boolean;
var
  A, B: TObject;
begin
  Result := False;
  Sub_00734250(R, A, B);
  if A <> nil then
  begin
    TXGroup(A).Sub_007B521C;
    Result := True;
  end;
end;

function TXRecordManager.Sub_00734B94(R: TXPackage): Boolean;
var
  A, B: TObject;
begin
  Result := False;
  Sub_00734250(R, A, B);
  if A <> nil then
  begin
    TXGroup(A).Sub_007B5274;
    Result := True;
  end;
end;

function TXRecordManager.Sub_00734BC0(R: TXPackage): Boolean;
var
  Q, N: TObject;
begin
  Result := False;
  Sub_00734250(R, Q, N);
  if Q <> nil then
  begin
    TXGroup(Q).Sub_007B529C(R.Sub_005B4180);
    Result := True;
  end;
end;

function TXRecordManager.Sub_00734BFC(R: TXPackage): Boolean;
var
  S: AnsiString;
  OG, X: TObject;
  O: TXCastleWall;
  Tb: TXMainWallBlockItem;
  G: TXGroup;
  I, A, B: Integer;
  WC: TXWallConstructor;
begin
  Result := False;
  Sub_00734250(R, OG, X);
  if OG = nil then Exit;
  G := TXGroup(OG);
  if FField0563 > 0 then
  begin
    G.FField0820 := R.Sub_005B4110(FField0577, FField0576);
    G.FField0822 := R.Sub_005B4134(FField0577, FField0576);
  end
  else
  begin
    G.FField0820 := R.Sub_005B4148;
    G.FField0822 := R.Sub_005B412C;
  end;
  G.FField0819 := R.Sub_005B4180;
  PByte(@G.FField0825)^ := Byte(R.Sub_005B40A8);   { the game stores one byte }
  G.FStretchWallMode := R.Sub_005B40A8;
  if G.FStretchWallMode then
    for I := 0 to R.Sub_005B4180 - 1 do
    begin
      S := R.Sub_005B419C;
      if S <> '' then
      begin
        A := R.Sub_005B4180;
        B := R.Sub_005B4180;
        if G.GetCountGameObjects > I then
        begin
          WC := TXWallConstructor(Prj(Self).FWallConstructor);
          Tb := WC.Sub_00747558(S);
          O := WC.Sub_007481E0(Tb);
          if O <> nil then
            { game object +$CC (track point) +$164 := wall cell (0x734D93..0x734DAA) }
            TXTrackPoint(G.Sub_007B1D58(I).FField0495).F164 := TXCastleWall(O).Sub_0074B088(A, B);
        end;
      end;
    end;
  G.Sub_007B50B8;
  Result := True;
end;

function TXRecordManager.Sub_00734DF0(R: TObject): Boolean;
var
  Id: Byte;
  P: TXPackage;
begin
  Result := True;
  P := TXPackage(R);
  P.Sub_005B4084(0);
  try
    while P.Sub_005B3E84(Id, 1) do
    begin
      if (Id = cSyncWayAction) and SyncGuardOn[sgSendWays] then   { PORT: without SendWays it is unknown, as in the original }
        Result := SyncReadWays(P)
      else
      case Id of
        1: Result := Sub_007346D8(P);
        2: Result := Sub_0073486C(P);
        10: Result := Sub_00734B68(P);
        11: Result := Sub_00734B94(P);
        12: Result := Sub_00734BC0(P);
        3: Result := Sub_00734450(P);
        4: Result := Sub_00734594(P);
        5: Result := Sub_00734778(P);
        6: Result := Sub_00734BFC(P);
        7: Result := Sub_007342F0(P);
        8: Result := Sub_007352B0(P);
        9: Result := Sub_0073503C(P);
        0: Result := Sub_007359F0(P);
      else
        Result := False;
        if not SyncClient then   { PORT: SkipBadClientOrder writes its own line }
        debug.Sub_008CE250(False, 'Invalid action id');
      end;
      if not SyncClient then   { PORT }
      debug.Sub_008CE250(Result, 'Invalid action format');
      if not Result then Exit;
    end;
  except
    debug.Sub_008CECB0('OnException: ActionExecutePackage');
    OC3Diag.DiagHandled('OnException: ActionExecutePackage');   { PORT: details to the session log }
    Prj(Self).Sub_0071749C;
    Result := False;
    Exit;
  end;
end;

function TXRecordManager.Sub_0073503C(R: TXPackage): Boolean;
var
  X, Z, H: Single;
  Id, I, N: Integer;
  O, Other: TObject;
  Flags: Byte;
begin
  FField0679 := R.Sub_005B4170;
  N := R.Sub_005B415C;
  for I := N - 1 downto 0 do
  begin
    { PORT: BoundPackageCounts. The original goes through its count to the end, also behind the end of the package. An
      entry has an id, the flags and a tag }
    if R.Sub_005B3E30 - R.FReadPosition < 8 + Ord(FField0563 <= 0) then
    begin
      debug.Sub_008CE250(False, Format('Invalid synch package: %d of %d objects are not in it', [I + 1, N]));
      if Ord(Prj(Self).FMode) = 2 then Prj(Self).GetGuiBaseControl.Sub_0076D5A8(Self, 0);   { the scripts write a line }
      Break;
    end;
    Id := Sub_007341E4(R, O);
    if O = nil then
    begin
      if Ord(Prj(Self).FMode) = 2 then
        Prj(Self).GetGuiBaseControl.Sub_0076D5A8(Self, Id)
      else
        debug.Sub_008CE250(False, Format('Invalid synch package: unknown gameobject %d', [Id]));
      R.Sub_005B3E84(Flags, 1);
      R.Sub_005B415C;
      if (Flags and 1) <> 0 then Sub_007341E4(R, Other);
      if (Flags and 2) <> 0 then
      begin
        if FField0563 > 1 then
        begin
          R.Sub_005B4110(FField0577, FField0576);
          R.Sub_005B4110(FField0577, FField0576);
        end
        else
        begin
          R.Sub_005B4148;
          R.Sub_005B4148;
        end;
      end;
      if (Flags and 4) <> 0 then R.Sub_005B4148;
    end
    else
    begin
      R.Sub_005B3E84(Flags, 1);
      TXGameObject(O).Sub_007CEE7C(R.Sub_005B415C);
      if (Flags and 1) <> 0 then
      begin
        Sub_007341E4(R, Other);
        TXGameObject(O).Sub_007CA548(Other);
      end;
      if (Flags and 2) <> 0 then
      begin
        if FField0563 > 1 then
        begin
          X := R.Sub_005B4110(FField0577, FField0576);
          Z := R.Sub_005B4110(FField0577, FField0576);
        end
        else
        begin
          X := R.Sub_005B4148;
          Z := R.Sub_005B4148;
        end;
        TXGameObject(O).Sub_007CA5C0(X, Z);
      end;
      if (Flags and 4) <> 0 then
      begin
        H := R.Sub_005B4148;
        TXGameObject(O).Sub_007CA610(H);
      end;
      TXGameObject(O).FField0799 := (Flags and not Byte(1 shl 4)) or Byte(1 shl 3);
    end;
  end;
  Result := True;
end;

function TXRecordManager.Sub_007352B0(R: TXPackage): Boolean;
var
  LC, L10, L14, L1C, L20: TObject;
  K15, K21, K22: Byte;
  V, R3C: TAffineVector;
  E: TXStateMachine;
  W: Integer;
begin
  Result := False;
  E := nil;
  L10 := nil; L1C := nil; LC := nil;
  R.Sub_005B3E84(K15, 1);
  if K15 = 1 then
  begin
    Sub_00734250(R, L10, L1C);
    if L10 <> nil then E := TXGroup(L10).FStateMachine;
    TXPlayer(L1C).FRandSeed := R.Sub_005B4170;
    R.Sub_005B3E84(K21, 1);
    if K21 = 1 then
    begin
      Sub_00734250(R, L14, L20);
      TXGroup(L10).SetStateTargetObject(L14);
    end
    else if K21 = 2 then
    begin
      Sub_007341E4(R, LC);
      TXGroup(L10).SetStateTargetObject(LC);
    end
    else
      TXGroup(L10).SetStateTargetObject(nil);
    if FField0563 > 0 then
    begin
      R3C := R.Sub_005B4134(FField0577, FField0576);
      TXGroup(L10).FStateTargetPosition.Sub_00890D00(R3C);
      TXGroup(L10).SetStateTargetAngle(R.Sub_005B4110(FField0577, FField0576));
    end
    else
    begin
      R3C := R.Sub_005B412C;
      TXGroup(L10).FStateTargetPosition.Sub_00890D00(R3C);
      TXGroup(L10).SetStateTargetAngle(R.Sub_005B4148);
    end;
  end
  else if K15 = 2 then
  begin
    Sub_007341E4(R, LC);
    if LC <> nil then
    begin
      E := TXGameObject(LC).Sub_007C32EC;
      V[0] := R.Sub_005B4110(FField0577, FField0576);
      V[2] := R.Sub_005B4110(FField0577, FField0576);
      Prj(Self).Sub_007175F0(V[1], V[0], V[2]);
      V[1] := V[1] + 3.25;
      TXGameObject(LC).Sub_007CFD1C(V);
      TXGameObject(LC).Sub_004CB948(TXGameObject(LC).FPosition);   { virtual (VMT +$A4) }
    end
    else
    begin
      R.Sub_005B41A4;
      R.Sub_005B41A4;
    end;
  end
  else if K15 = 3 then
  begin
    Sub_00734220(R, L1C);
    if L1C <> nil then E := TXPlayer(L1C).FStateMachine;
  end
  else if K15 = 4 then
    E := Prj(Self).GetGuiBaseControl.FStateMachine;
  if E = nil then Exit;
  if not R.Sub_005B3E84(K22, 1) then Exit;
  while K22 <> 0 do
  begin
    if K22 = 2 then
    begin
      W := R.Sub_005B4180;
      E.Sub_00864350(W, R.Sub_005B415C);
    end
    else if K22 = 3 then
    begin
      W := R.Sub_005B4180;
      E.Sub_0086429C(W, R.Sub_005B4148);
    end
    else if K22 = 4 then
    begin
      W := R.Sub_005B4180;
      E.FStack.Sub_00865418(W, R.Sub_005B419C);
    end
    else if K22 = 1 then
    begin
      if FField0563 > 0 then
      begin
        W := R.Sub_005B40BC;
        if W = 255 then W := -1;
      end
      else
        W := R.Sub_005B4180;
      case K15 of
        1: TXGroup(L10).Sub_007B2004(W);
        3: TXPlayer(L1C).Sub_0078F670(W);  { W in EDX reaches the state machine select 0x863A54 }
        2: TXGameObject(LC).Sub_007CA4F8(W);
        4: Prj(Self).GetGuiBaseControl.Sub_0076C98C(W);
      end;
    end
    else if K22 = 5 then
    begin
      W := R.Sub_005B40BC;
      case W of
        0: PInteger(@XDScriptMisc.G00904464)^ := R.Sub_005B415C;
        1: PInteger(@XDScriptMisc.G00904468)^ := R.Sub_005B415C;
        2: PInteger(@XDScriptMisc.G0090446C)^ := R.Sub_005B415C;
        3: PInteger(@XDScriptMisc.G00904470)^ := R.Sub_005B415C;
        4: PInteger(@XDScriptMisc.G00904474)^ := R.Sub_005B415C;
        5: PInteger(@XDScriptMisc.G00904478)^ := R.Sub_005B415C;
        6: PInteger(@XDScriptMisc.G0090447C)^ := R.Sub_005B415C;
        7: PInteger(@XDScriptMisc.G00904480)^ := R.Sub_005B415C;
      else
        begin debug.Sub_008CE250(False, 'Invalid synch action'); Exit; end;
      end;
    end
    else if K22 = 6 then
    begin
      W := R.Sub_005B40BC;
      case W of
        0: PSingle(@XDScriptMisc.G0090448C)^ := R.Sub_005B4148;
        1: PSingle(@XDScriptMisc.G00904490)^ := R.Sub_005B4148;
        2: PSingle(@XDScriptMisc.G00904494)^ := R.Sub_005B4148;
        3: PSingle(@XDScriptMisc.G00904498)^ := R.Sub_005B4148;
        4: PSingle(@XDScriptMisc.G0090449C)^ := R.Sub_005B4148;
        5: PSingle(@XDScriptMisc.G009044A0)^ := R.Sub_005B4148;
        6: PSingle(@XDScriptMisc.G009044A4)^ := R.Sub_005B4148;
        7: PSingle(@XDScriptMisc.G009044A8)^ := R.Sub_005B4148;
      else
        begin debug.Sub_008CE250(False, 'Invalid synch action'); Exit; end;
      end;
    end
    else if K22 = 7 then
    begin
      W := R.Sub_005B40BC;
      case W of
        0: XDScriptMisc.G009044AC := R.Sub_005B4194;
        1: XDScriptMisc.G009044B0 := R.Sub_005B4194;
        2: XDScriptMisc.G009044B4 := R.Sub_005B4194;
        3: XDScriptMisc.G009044B8 := R.Sub_005B4194;
        4: XDScriptMisc.G009044BC := R.Sub_005B4194;
        5: XDScriptMisc.G009044C0 := R.Sub_005B4194;
        6: XDScriptMisc.G009044C4 := R.Sub_005B4194;
        7: XDScriptMisc.G009044C8 := R.Sub_005B4194;
      else
        begin debug.Sub_008CE250(False, 'Invalid synch action'); Exit; end;
      end;
    end
    else
    begin
      debug.Sub_008CE250(False, 'Invalid synch action');
      Exit;
    end;
    if not R.Sub_005B3E84(K22, 1) then Exit;
  end;
  Result := True;
end;

function TXRecordManager.Sub_007359F0(R: TXPackage): Boolean;
var
  Saved: TObject;
  A, B, C: TObject;
  Kind, B2: Byte;
  Obj: TXStateMachine;
  Idx: Integer;
begin
  Result := False;
  Obj := nil;
  R.Sub_005B3E84(Kind, 1);
  if Kind = 1 then
  begin
    Sub_00734250(R, A, B);
    if A <> nil then Obj := TXGroup(A).FStateMachine;
  end
  else if Kind = 2 then
  begin
    Sub_007341E4(R, C);
    if C <> nil then Obj := TXGameObject(C).Sub_007C32EC;
  end
  else if Kind = 3 then
  begin
    Sub_00734220(R, B);
    if B <> nil then Obj := TXPlayer(B).FStateMachine;
  end
  else if Kind = 4 then Obj := Prj(Self).GetGuiBaseControl.FStateMachine
  else if Kind = 5 then Obj := Prj(Self).FMap.FStateMachine
  else Obj := nil;
  if Obj = nil then Exit;
  if FField0563 > 0 then
  begin
    Idx := R.Sub_005B40BC;
    if Idx = $FF then Idx := -1;
  end
  else
    Idx := R.Sub_005B415C;
  if Idx < 0 then Exit;
  if Idx > Obj.Sub_00863B54 - 1 then Exit;
  if not R.Sub_005B3E84(B2, 1) then Exit;
  if B2 <> 0 then Exit;
  Saved := FField0205;
  FField0205 := R;
  if SyncClient then   { PORT }
  begin
    Sync.State := Obj.Sub_00863AA0(Idx).Name;
    if (Kind = 3) and (Sync.State = 'ReadMove') then SyncReadMove(R);
  end;
  if SyncGuardOn[sgSkipUnknownSquads] and (Obj.Sub_00863AA0(Idx).Name = 'ReadLanSyncData') then   { PORT }
  begin
    SyncSquads.Start(R);
    try
      Obj.Sub_00863934(Idx);
    finally
      SyncSquads.Stop;
    end;
  end
  else if SyncGuardOn[sgSkipDeadOfficer] and (FMode in [2..3]) and (Kind = 3) and (FField0563 > 0)   { PORT }
    and (Obj.Sub_00863AA0(Idx).Name = 'ReadSquadNew') and SyncDeadOfficer(R, SyncTargetIsDead) then
    debug.Sub_008CECB0('SyncGuard SkipDeadOfficer: a squad of a dead officer is not made')
  else
  Obj.Sub_00863934(Idx);
  FField0205 := Saved;
  if not R.Sub_005B3E84(B2, 1) then Exit;
  if B2 <> 1 then Exit;
  Result := True;
end;

procedure TXRecordManager.Sub_00735B64(Value: Byte);
begin
  FField0328 := Value;
end;

procedure TXRecordManager.Sub_00735B6C;
begin
  SyncReport;   { PORT }
  if FSync <> nil then FSync.Clear;   { PORT }
  FField0681 := False;
  FField0684.Clean;   { VMT +$4C }
  FField0669.Clean;
  FWriter.Sub_005B4544($4B0);
  Parser(Self).Sub_00895878;
  FRecordPackagesCursor := 0;
  FField0680 := 0;
  FField0563 := G008FA514;
  FField0577 := G008FA518;
  FField0576 := G008FA51C;
end;

procedure TXRecordManager.Sub_00735BE0;
begin
  FField0681 := FField0683;
end;

procedure TXRecordManager.Sub_00735BF0;
begin
  Sub_00735B6C;
  Sub_00735BE0;
end;

procedure TXRecordManager.Sub_00735C04(Stream: TStream);
var
  Tag: Cardinal;
  Count, I: Integer;
  P: TXPackageWriter;
begin
  FField0684.Clean;   { VMT +$4C }
  FWriter.Sub_005B4544($4B0);
  Parser(Self).Sub_008983A4(Stream);
  Stream.Read(FField0680, 8);
  Stream.Read(FField0563, 4);
  Stream.Read(FField0577, 4);
  Stream.Read(FField0576, 4);
  if FField0577 >= FField0576 then
  begin
    FField0577 := G008FA518;
    FField0576 := G008FA51C;
  end;
  if Ord(Prj(Self).FGameMapType) = 2 then
  begin
    { bit copy of the Double (two dword moves in the game) }
    FField0604[0] := PInteger(@FField0680)^;
    FField0604[1] := PInteger(PByte(@FField0680) + 4)^;
    FField0680 := 0;
  end;
  Stream.Seek(Int64($60), soCurrent);
  Stream.Read(Count, 4);
  for I := 0 to Count - 1 do
  begin
    P := XRecordPackage.Sub_005B3D08;
    Stream.Read(Tag, 4);
    P.FTag := Tag;
    P.Sub_005B4368(Stream);
    FField0684.Sub_0089E558(P);
  end;
end;

procedure TXRecordManager.Sub_00735D44(Stream: TStream);
var
  N, I: Integer;
  Packet: TXPackage;
begin
  Parser(Self).Sub_008982D4(Stream);
  Stream.Write(FField0680, 8);
  Stream.Write(FField0563, 4);
  Stream.Write(FField0577, 4);
  Stream.Write(FField0576, 4);
  OSWApplicationFileIO.Sub_004C31D4(Stream, $60);
  N := FField0684.Count;
  Stream.Write(N, 4);
  N := 0;
  for I := 0 to FField0684.Count - 1 do
  begin
    Packet := TXPackage(FField0684.Sub_0089DF30(I));
    N := Integer(Packet.FTag);
    Stream.Write(N, 4);
    Packet.Sub_005B42F4(Stream);
  end;
end;

function TXRecordManager.Sub_00735E30(P: TXPackage): Boolean;
begin
  if P.Sub_005B3E30 > 0 then
  begin
    Result := True;
    PSingle(@P.FTag)^ := FField0680;   { fstp dword: the time stamp is stored as Single }
    FField0684.Sub_0089E558(P);
  end
  else
    Result := False;
end;

procedure TXRecordManager.Sub_00735E68(Value: TObject);
begin
  FField0669.Sub_0089DD90(Value);
end;

procedure TXRecordManager.Sub_00735E74(AClient: TObject);
begin
  try
    Sub_00736B0C(AClient);   { inherited }
    if Ord(Prj(Self).FMode) = 2 then Prj(Self).GetGuiBaseControl.Sub_0076D394(Self, AClient);
  except
    debug.Sub_008CECB0('OnException: DoLanClientConnect');
    OC3Diag.DiagHandled('OnException: DoLanClientConnect');   { PORT: details to the session log }
    Prj(Self).Sub_0071749C;
  end;
end;

procedure TXRecordManager.Sub_00735F44(AClient: TObject);
begin
  try
    Sub_00736B14(AClient);
    if Ord(Prj(Self).FMode) = 2 then Prj(Self).GetGuiBaseControl.Sub_0076D418(Self, AClient);
  except
    debug.Sub_008CECB0('OnException: DoLanClientDisconnect');
    OC3Diag.DiagHandled('OnException: DoLanClientDisconnect');   { PORT: details to the session log }
    Prj(Self).Sub_0071749C;
  end;
end;

procedure TXRecordManager.Sub_00736018(AClient: TObject);
begin
  try
    inherited Sub_005BA7F4(AClient);
    if Ord(Prj(Self).FMode) = 2 then Prj(Self).GetGuiBaseControl.Sub_0076D208(Self, AClient);
  except
    debug.Sub_008CECB0('OnException: DoLanClientInfoChanged');
    OC3Diag.DiagHandled('OnException: DoLanClientInfoChanged');   { PORT: details to the session log }
    Prj(Self).Sub_0071749C;
  end;
end;

procedure TXRecordManager.Sub_007360EC(AClient: TObject);
begin
  try
    Sub_00736BAC(AClient);
    if Ord(Prj(Self).FMode) = 2 then Prj(Self).GetGuiBaseControl.Sub_0076D310(Self, AClient);
  except
    debug.Sub_008CECB0('OnException: DoLanError');
    OC3Diag.DiagHandled('OnException: DoLanError');   { PORT: details to the session log }
    Prj(Self).Sub_0071749C;
  end;
end;

procedure TXRecordManager.Sub_007361B4(AClient: TObject);
begin
  try
    Sub_00736BB4(AClient);
    if Ord(Prj(Self).FMode) = 2 then Prj(Self).GetGuiBaseControl.Sub_0076D49C(Self, Integer(PtrInt(AClient)));  { the game passes the client reference as the Id }
  except
    debug.Sub_008CECB0('OnException: DoLanTerminated');
    OC3Diag.DiagHandled('OnException: DoLanTerminated');   { PORT: details to the session log }
    Prj(Self).Sub_0071749C;
  end;
end;

procedure TXRecordManager.Sub_00736284;
begin
  try
    inherited Sub_005BA6FC;
    if Ord(Prj(Self).FMode) = 2 then Prj(Self).GetGuiBaseControl.Sub_0076D1D0(Self);
  except
    debug.Sub_008CECB0('OnException: DoOnChangeServersList');
    OC3Diag.DiagHandled('OnException: DoOnChangeServersList');   { PORT: details to the session log }
    Prj(Self).Sub_0071749C;
  end;
end;

procedure TXRecordManager.Sub_00736350(AClient: TObject);
begin
  try
    inherited Sub_005BA710(AClient);
    if Ord(Prj(Self).FMode) = 2 then Prj(Self).GetGuiBaseControl.Sub_0076D28C(Self, AClient);
  except
    debug.Sub_008CECB0('OnException: DoLanOnParserReceive');
    OC3Diag.DiagHandled('OnException: DoLanOnParserReceive');   { PORT: details to the session log }
    Prj(Self).Sub_0071749C;
  end;
end;

procedure TXRecordManager.Sub_00736424;
begin
  try
    inherited Sub_007370E4;
    if Ord(Prj(Self).FMode) = 2 then Prj(Self).GetGuiBaseControl.Sub_0076D534(Self);
  except
    debug.Sub_008CECB0('OnException: DoLanOnReady');
    OC3Diag.DiagHandled('OnException: DoLanOnReady');   { PORT: details to the session log }
    Prj(Self).Sub_0071749C;
  end;
end;

procedure TXRecordManager.Sub_007364E8;
begin
  try
    inherited Sub_007370E8;
    if Ord(Prj(Self).FMode) = 2 then Prj(Self).GetGuiBaseControl.Sub_0076D5EC(Self);
  except
    debug.Sub_008CECB0('OnException: DoLanOnGenerate');
    OC3Diag.DiagHandled('OnException: DoLanOnGenerate');   { PORT: details to the session log }
    Prj(Self).Sub_0071749C;
  end;
end;

procedure TXRecordManager.Sub_007365B0(AClient: TObject);
begin
  try
    inherited Sub_007370EC(AClient);
    if Ord(Prj(Self).FMode) = 2 then Prj(Self).GetGuiBaseControl.Sub_0076D624(Self, AClient);
  except
    debug.Sub_008CECB0('OnException: DoLanOnLoaded');
    OC3Diag.DiagHandled('OnException: DoLanOnLoaded');   { PORT: details to the session log }
    Prj(Self).Sub_0071749C;
  end;
end;

procedure TXRecordManager.Sub_0073667C(Code: Integer);
begin
  try
    inherited Sub_005BA714(Code);
    if Ord(Prj(Self).FMode) = 2 then Prj(Self).GetGuiBaseControl.Sub_0076D56C(Self, Byte(Code));
  except
    debug.Sub_008CECB0('OnException: DoLanOnCommand');
    OC3Diag.DiagHandled('OnException: DoLanOnCommand');   { PORT: details to the session log }
    Prj(Self).Sub_0071749C;
  end;
end;

function TXRecordManager.Sub_00736748: AnsiString;
begin
  if FField0753 <> '' then
    Result := FField0753
  else
    Result := Prj(Self).Sub_00718138;
end;

function TXRecordManager.Sub_00736774(Index: Integer): TObject;
begin
  if (Index >= 0) and (Index < FField0684.Count) then
  begin
    Result := FField0684.Sub_0089DF30(Index);
    Exit;
  end;
  Result := nil;
end;

function TXRecordManager.Sub_007367A0: Integer;
var
  I: Integer;
begin
  Result := 0;
  for I := 0 to FField0684.Count - 1 do
    Inc(Result, TXPackage(FField0684.Sub_0089DF30(I)).Sub_005B3E30);
end;

procedure TXRecordManager.Sub_007367D8;
begin
  inherited Sub_005B6320;
  Prj(Self).Sub_007182AC;
  debug.Sub_008CECB0(Format('RecordManager: PublicSrvSendChecksum(%s)', [Sub_005BA188]));   { virtual slot 13 }
end;

{ f5: VMT slot overrides (native VMT 0x731DB8) }

procedure TXRecordManager.Sub_005BA600(AClient: TObject); begin Sub_00735E74(AClient); end;
procedure TXRecordManager.Sub_005BA670(AClient: TObject); begin Sub_00735F44(AClient); end;
procedure TXRecordManager.Sub_005BA718(AClient: TObject); begin Sub_007360EC(AClient); end;
procedure TXRecordManager.Sub_005BA784(AClient: TObject); begin Sub_007361B4(AClient); end;
procedure TXRecordManager.Sub_005BA7F4(AClient: TObject); begin Sub_00736018(AClient); end;
procedure TXRecordManager.Sub_005BA6FC; begin Sub_00736284; end;
procedure TXRecordManager.Sub_005BA710(AClient: TObject); begin Sub_00736350(AClient); end;
procedure TXRecordManager.Sub_005BA714(Code: Integer); begin Sub_0073667C(Code); end;
function TXRecordManager.Sub_005BA188: AnsiString; begin Result := Sub_00736748; end;
procedure TXRecordManager.Sub_005B6320; begin Sub_007367D8; end;
procedure TXRecordManager.Sub_007370E4; begin Sub_00736424; end;
procedure TXRecordManager.Sub_007370E8; begin Sub_007364E8; end;
procedure TXRecordManager.Sub_007370EC(AClient: TObject); begin Sub_007365B0(AClient); end;
procedure TXRecordManager.Sub_00736BE4(P: TObject); begin Sub_00735E68(P); end;

{ ---------------------------------------------------------------- PORT: OC3SyncGuard }

constructor TSyncState.Create;
begin
  Actions := TSyncActionList.Create;
  Deaths := TSyncDeaths.Create;
  Attacks := TSyncDeaths.Create;
  Health := TSyncHealth.Create;
  Buildings := TSyncHealth.Create;
  Targets := TSyncTargets.Create;
  Places := TSyncPlaces.Create;
end;

destructor TSyncState.Destroy;
begin
  Actions.Free;
  Deaths.Free;
  Attacks.Free;
  Health.Free;
  Targets.Free;
  Buildings.Free;
  Places.Free;
  XRecordPackage.Sub_005B3D2C(Rest);
  inherited Destroy;
end;

procedure TSyncState.Clear;
begin
  Actions.Clear;
  Cannot := [];
  Deaths.Clear;
  Attacks.Clear;
  Health.Clear;
  Buildings.Clear;
  Places.Clear;
  SyncWays.Clear;
end;

function TXRecordManager.Sync: TSyncState;
begin
  if FSync = nil then FSync := TSyncState.Create;
  Result := FSync;
end;

function TXRecordManager.SyncClient: Boolean;
begin
  Result := (FSync <> nil) and FSync.Client;
end;

{ The host carries out a package of a client. What cannot be read costs the rest of this one package, and a line in the
  log; the original opens a window, and the host stands still until somebody closes it (port/DESYNC.md, 11.4). }
procedure TXRecordManager.SyncReadClient(P: TXPackage);
var
  Quiet, Whole: Boolean;
begin
  Sync.State := '';
  Quiet := debug.gDisabledAssertion;
  Sync.Client := True;
  debug.gDisabledAssertion := True;       { an assertion inside an action goes to the log too }
  try
    Whole := Sub_00734DF0(P);
  finally
    Sync.Client := False;
    debug.gDisabledAssertion := Quiet;
  end;
  if Whole then Exit;
  Inc(SyncGuardCount[sgSkipBadClientOrder].Acted);
  debug.Sub_008CECB0(Format('SyncGuard SkipBadClientOrder: sender %d, state %s, package of %d bytes, stopped at %d, ' +
    'the rest is dropped', [P.Sub_005B3DF8, Sync.State, P.Sub_005B3E30, P.FReadPosition]));
  { an answer that an exception left half written would swallow every later action (11.6) }
  if FField0206 <> nil then
  begin
    XRecordPackage.Sub_005B3D2C(FField0206);
    FField0206 := nil;
  end;
  FField0205 := nil;
end;

procedure TXRecordManager.SyncReadMove(P: TXPackage);
var
  Announced, Written: Integer;
begin
  Written := SyncShortMove(P, P.FReadPosition, Announced);
  if Written < 0 then Exit;
  SyncSetMoveCount(P, P.FReadPosition, Written);
  Inc(SyncGuardCount[sgSkipBadClientOrder].Second);
  debug.Sub_008CECB0(Format('SyncGuard SkipBadClientOrder: sender %d, ReadMove announces %d units and holds %d, ' +
    'read with %d', [P.Sub_005B3DF8, Announced, Written, Written]));
end;

procedure TXRecordManager.SyncNote(Start: Integer);
begin
  if not ((FField0328 = 3) and (FMode in [2..3]) and (FField0563 > 0)) then Exit;
  if SyncGuardOn[sgSplitRiskyActions] or SyncGuardOn[sgFillAfterDeaths] then
    Sync.Actions.Note(FWriter, Start, SyncActionKind(FField0204, Sync.WriteState));
end;

{ The script variable gPlayer: array of TPlayer, with the field lanres: array of Integer. The compiled script knows the
  places. The state ReadRes belongs to the player "progress" (progress.aix) }
function TXRecordManager.SyncWriteLanRes(P: TXPackage): Integer;
var
  V, F: TDSBaseObject;
  Players: TDSTypeArray;
  Owner: TXPlayer;
  Value: TSyncResourceValues;
  State, I: Integer;
begin
  Result := 0;
  if FField0563 = 0 then Exit;                       { the old form of a package }
  Owner := Prj(Self).FPlayers.Sub_0078F90C('progress');
  if (Owner = nil) or (Owner.FStateMachine = nil) then
  begin
    SyncCannot(sgSendExactResources, 'no player "progress"');
    Exit;
  end;
  State := Owner.FStateMachine.Sub_00863C3C('ReadRes');
  V := XDMScript.Sub_00705944.Sub_0051FCC8('gPlayer');
  F := nil;
  Players := nil;
  if (V is TDSBaseDataObject) and (TDSBaseDataObject(V).DataType is TDSTypeArray) then
  begin
    Players := TDSTypeArray(TDSBaseDataObject(V).DataType);
    if (Players.FHigh - Players.FLow = High(Value)) and (Players.FElemType is TDSTypeCompileBase) then
      F := TDSTypeCompileBase(Players.FElemType).F50.Sub_0051FD84('lanres', True);
  end;
  if (State < 0) or (State > 255) or (F = nil) or (V.Address = nil)
    or (TDSBaseDataObject(F).DataType.Sub_0051FBD0 <> SizeOf(Value[0])) then
  begin
    SyncCannot(sgSendExactResources, 'ReadRes or gPlayer[].lanres is not as expected');
    Exit;
  end;
  for I := 0 to High(Value) do
    Move((PByte(V.Address) + I * Players.FElemType.Sub_0051FBD0 + PtrInt(F.Address))^, Value[I], SizeOf(Value[I]));
  Result := SyncWriteResources(P, Byte(Owner.Sub_0078E2B0), State, Value);
end;

{ an entry of an action 9 of its own, behind the usual one: the unit walks to the place To_ on the clients }
procedure TXRecordManager.SyncWalkEntry(P: TXPackage; O: TObject; Tag: Integer; const To_: TAffineVector;
  var Count, Pos: Integer);
var
  E: TXGameObject;
begin
  E := TXGameObject(O);
  if Count = 0 then
  begin
    P.Sub_005B4838(9);
    P.Sub_005B4788(FField0679);
    Pos := P.FPosition;
    P.Sub_005B4774(0);
  end;
  Inc(Count);
  Sub_00734134(P, E);
  P.Sub_005B4838((1 shl 1) or (1 shl 3) or (1 shl 4));
  P.Sub_005B4774(Tag);
  if FField0563 > 1 then
  begin
    P.Sub_005B46E0(To_[0], FField0577, FField0576);
    P.Sub_005B46E0(To_[2], FField0577, FField0576);
  end
  else
  begin
    P.Sub_005B468C(To_[0]);
    P.Sub_005B468C(To_[2]);
  end;
  { the clients have another target position now than the host: it goes along with the next change, even when the new
    one is the same as before }
  E.FField0799 := E.FField0799 or (1 shl 1);
end;

{ A second action 9 behind the usual one, with units that stand on the host: their place as the state target position and
  the tag "execute: move". The client asks for a path, walks, and stops by itself at the end (onendpointreached.inc).
  The host's own unit is not touched. Not sent: units with a target object, since a client would walk into a building of
  its own player, and units that do not stand on free ground or a bridge (so no ships). }
function TXRecordManager.SyncWritePlaces(P: TXPackage): Integer;
var
  I, Pos: Integer;
  L: TPersistentObjectList;
  E: TXGameObject;
  V: PAffineVector;
  World: TXWorld;
  Cell: TPoint;
begin
  Result := 0;
  Pos := 0;
  Sync.Places.Start(cSyncPlaceUnits);
  World := Prj(Self).FMap.FWorld;
  L := Prj(Self).GetSpacePartition.FGameObjects;
  for I := L.Count - 1 downto 0 do
  begin
    E := TXGameObject(L.List^[I]);
    if (E = nil) or (E.Sub_007C7DF4 <> 'units') then Continue;
    V := PAffineVector(E.Sub_004CA480);
    if (E.FStateTargetObject <> nil) and (E.FField0808 and cSyncTagAttack = 0) then Continue;
    if not Sync.Places.Look(E.FUniqueID, E.FField0808, V^[0], V^[2], E.FStateTargetPosition[0],
      E.FStateTargetPosition[2], SyncGameTime) then Continue;
    Cell := World.Sub_007D9374(V^);
    if (Cell.X < 0) or (Cell.Y < 0) or (Cell.X >= World.FWidth) or (Cell.Y >= World.FHeight) then Continue;
    if not (World.FCells[Cell.Y][Cell.X].FTag in [0, 10]) then Continue;
    SyncWalkEntry(P, E, SyncWalkTag(E.FField0808), V^, Result, Pos);
  end;
  if Result > 0 then P.Sub_005B4594(Result, 4, Pos);
end;

{ SendWays: action 13 with the points of the units that got a way with a bend. Not sent: units with a target of their own
  player (they walk into a building), those that walk along the points of a group, and ways with a fixed point. }
function TXRecordManager.SyncWriteWays(P: TXPackage): Integer;
var
  I, J, Pos, First, Last: Integer;
  L: TPersistentObjectList;
  E: TXGameObject;
  T: TXTrackPoint;
  Way: TSyncWay;
  Fixed: Boolean;
begin
  Result := 0;
  Pos := 0;
  Way := nil;
  L := Prj(Self).GetSpacePartition.FGameObjects;
  for I := L.Count - 1 downto 0 do
  begin
    E := TXGameObject(L.List^[I]);
    if E = nil then Continue;
    T := TXTrackPoint(E.FField0495);
    if (E.FField0808 and cSyncTagWalks = 0) or (T = nil) or (T.F12C >= 0) or (T.FC.Count < 2)
      or ((E.FStateTargetObject <> nil) and (TXGameObject(E.FStateTargetObject).OwnerPlayer = E.OwnerPlayer)) then
      Continue;
    Fixed := False;
    SetLength(Way, T.FC.Count * 2);
    for J := 0 to T.FC.Count - 1 do
      with TXTrackPointPointInfo(T.FC.List^[J]) do
      begin
        Way[J * 2] := FPosition[0];
        Way[J * 2 + 1] := FPosition[2];
        Fixed := Fixed or F14;
      end;
    if Fixed or not SyncWays.Look(E.FUniqueID, E.FStateTargetPosition[0], E.FStateTargetPosition[2], Way, T.F44, First,
      Last) then Continue;
    if Result = 0 then
    begin
      P.Sub_005B4838(cSyncWayAction);
      Pos := P.FPosition;
      P.Sub_005B4774(0);
    end;
    Inc(Result);
    Sub_00734134(P, E);
    P.Sub_005B4838(Last - First + 1);
    for J := First to Last do
    begin
      if FField0563 > 1 then
      begin
        P.Sub_005B46E0(Way[J * 2], FField0577, FField0576);
        P.Sub_005B46E0(Way[J * 2 + 1], FField0577, FField0576);
      end
      else
      begin
        P.Sub_005B468C(Way[J * 2]);
        P.Sub_005B468C(Way[J * 2 + 1]);
      end;
    end;
  end;
  if Result > 0 then P.Sub_005B4594(Result, 4, Pos);
end;

{ A unit that walks takes the way at once; one that still waits for its plan takes it after the plan (XTopology) }
function TXRecordManager.SyncReadWays(P: TXPackage): Boolean;
var
  I, J, N: Integer;
  O: TObject;
  E: TXGameObject;
  T: TXTrackPoint;
  Way: TSyncWay;
  Points: Byte;
begin
  Result := False;
  Way := nil;
  N := P.Sub_005B415C;
  for I := 1 to N do
  begin
    if P.Sub_005B3E30 - P.FReadPosition < 4 + Ord(FField0563 <= 0) then Exit;
    Sub_007341E4(P, O);
    Points := P.Sub_005B40BC;
    if P.Sub_005B3E30 - P.FReadPosition < Points * (4 + 4 * Ord(FField0563 <= 1)) then Exit;
    SetLength(Way, Points * 2);
    for J := 0 to Points - 1 do
    begin
      if FField0563 > 1 then
      begin
        Way[J * 2] := P.Sub_005B4110(FField0577, FField0576);
        Way[J * 2 + 1] := P.Sub_005B4110(FField0577, FField0576);
      end
      else
      begin
        Way[J * 2] := P.Sub_005B4148;
        Way[J * 2 + 1] := P.Sub_005B4148;
      end;
    end;
    if O = nil then Continue;
    E := TXGameObject(O);
    SyncWays.Put(E.FUniqueID, E.FStateTargetPosition[0], E.FStateTargetPosition[2], Way, GetTickCount64);
    T := TXTrackPoint(E.FField0495);
    if (T <> nil) and (T.FC.Count >= 2) and (E.FField0808 and cSyncTagWalks <> 0) then      { it has a way to this goal }
      with TXTrackPointPointInfo(T.FC.List^[T.FC.Count - 1]) do
        if Sqr(FPosition[0] - E.FStateTargetPosition[0]) + Sqr(FPosition[2] - E.FStateTargetPosition[2]) < 0.25 then
          T.PortTakeWay(Way, (T.FMoveMode <> 0) or (T.F44 > 0));
  end;
  Result := True;
end;

{ the units or buildings with their hit points: the field hp of the script type of the first argument of the unit's
  machine (TObj); the compiled script knows its place }
procedure TXRecordManager.SyncCollectHealth(H: TSyncHealth; const Race: AnsiString);
var
  I, Place, State: Integer;
  Owner: TXPlayer;
  L: TPersistentObjectList;
  E: TXGameObject;
  M: TXStateMachine;
  T, Member: TDSBaseObject;
  Data: Pointer;
begin
  H.Start(0, 0);
  Place := -1;
  L := Prj(Self).GetSpacePartition.FGameObjects;
  for I := L.Count - 1 downto 0 do
  begin
    E := TXGameObject(L.List^[I]);
    if (E = nil) or (E.FField0808 and cSyncTagDeath <> 0) or (E.Sub_007C7DF4 <> Race) then Continue;
    M := E.Sub_007C32EC;
    if (M = nil) or (M.FArgs = nil) then Continue;
    Data := M.FArgs.Sub_00866B98(0);
    if Data = nil then Continue;
    if Place < 0 then
    begin
      T := M.FArgs.Sub_00866E6C(0);
      Member := nil;
      if T is TDSTypeCompileBase then Member := TDSTypeCompileBase(T).F50.Sub_0051FD84('hp', True);
      if Member = nil then
      begin
        if H = Sync.Health then SyncCannot(sgSendUnitHealth, 'no field hp')
        else SyncCannot(sgSendBuildingHealth, 'no field hp');
        Exit;
      end;
      { the scripts let the owner of the first one write the package, too }
      Owner := TXPlayer(E.FOwnerPlayer);
      if (Owner = nil) or (Owner.FStateMachine = nil) then Continue;
      State := Owner.FStateMachine.Sub_00863C3C('ReadSyncUnitsParams');
      if (State < 0) or (State > 255) then Continue;
      H.Start(Byte(Owner.Sub_0078E2B0), State);
      Place := PtrInt(Member.Address);
    end;
    H.Add(E.FUniqueID, PInteger(PByte(Data) + Place)^,
      (E.FField0808 and cSyncTagAttack <> 0) or Sync.Targets.Has(E));
  end;
end;

procedure TXRecordManager.SyncWriteHealth(P: TXPackage);
var
  I, N, Before: Integer;
  L: TPersistentObjectList;
  E: TXGameObject;
begin
  if FField0563 = 0 then Exit;                       { the old form of a package }
  Sync.Targets.Clear;
  L := Prj(Self).GetSpacePartition.FGameObjects;
  for I := 0 to L.Count - 1 do
  begin
    E := TXGameObject(L.List^[I]);
    if (E <> nil) and (E.FField0808 and (cSyncTagAttack or cSyncTagDeath) = cSyncTagAttack) then
      Sync.Targets.Add(E.FStateTargetObject);
  end;
  if SyncGuardOn[sgSendBuildingHealth] then
  begin
    SyncCollectHealth(Sync.Buildings, 'buildings');
    Before := P.Sub_005B3E30;
    N := Sync.Buildings.WriteBuildings(P);
    if N > 0 then SyncAdded(sgSendBuildingHealth, P, Before, N);
  end;
  if SyncGuardOn[sgSendUnitHealth] then
  begin
    SyncCollectHealth(Sync.Health, 'units');
    Before := P.Sub_005B3E30;
    N := Sync.Health.WriteUnits(P);
    if N > 0 then SyncAdded(sgSendUnitHealth, P, Before, N);
  end;
end;

function TXRecordManager.SyncGameTime: Double;
begin
  Result := FField0680 / TXDateTimeManager(Prj(Self).GetDateTimeManager).GetNormalSpeedFactor;
end;

{ A unit whose tag turned to "death": the clients learn of it from this one action 9. Units only: buildings and walls
  do more at their death, and a wall is gone at once. }
procedure TXRecordManager.SyncNoteDeath(O: TObject);
var
  E: TXGameObject;
begin
  E := TXGameObject(O);
  if (E.FField0808 and cSyncTagDeath = 0) or (E.FField0638 and cSyncTagDeath <> 0) then Exit;
  if (FField0328 <> 3) or not (FMode in [2..3]) or (E.Sub_007C7DF4 <> 'units') then Exit;
  if SyncGuardOn[sgFillAfterDeaths] and (E.FOwnerPlayer <> nil) and (TXPlayer(E.FOwnerPlayer).Sub_0078E2B0 in [0..31]) then
  begin
    Sync.DeadOf := Sync.DeadOf or (LongWord(1) shl TXPlayer(E.FOwnerPlayer).Sub_0078E2B0);
    Inc(Sync.DeadCount);
  end;
  if not SyncGuardOn[sgRepeatDeaths] then Exit;
  if E.FField0808 and cSyncTagHide <> 0 then
    Sync.Deaths.Add(E.FUniqueID, SyncGameTime + cSyncHiddenDeathAfter)
  else
    Sync.Deaths.Add(E.FUniqueID, SyncGameTime + cSyncDeathAfter);
end;

{ The tag of the dead unit goes out once more with the next action 9 (8 bytes: id, flags, tag; no target). A client
  that has the tag already sees no change of it: OnTagStates of a unit starts everything of a death only when the tag
  turns to "death" (units/unit.inc/ontagstates.inc). One thing it does again: the speed of the animation goes back to
  1 from its random value, which is only seen. The host itself does not run OnTagStates again: that is bit 3. }
procedure TXRecordManager.SyncRepeatDeaths;
var
  Id, N: Integer;
  O: TObject;
  E: TXGameObject;
begin
  if Sync.Deaths.Count = 0 then Exit;
  N := 0;
  while Sync.Deaths.Take(SyncGameTime, Id) do
  begin
    O := Prj(Self).GetSpacePartition.Sub_00828528(Id);
    if O = nil then Continue;
    E := TXGameObject(O);
    if (E.FField0808 and cSyncTagDeath = 0) or (E.FField0799 and $18 <> 0) then Continue;
    E.FField0799 := E.FField0799 or (1 shl 4);
    Inc(N);
  end;
  if N = 0 then Exit;
  Inc(SyncGuardCount[sgRepeatDeaths].Acted);
  Inc(SyncGuardCount[sgRepeatDeaths].Second, N);
  Inc(SyncGuardCount[sgRepeatDeaths].Bytes, 8 * N);
end;

{ RepeatTarget: OC3SyncGuard }
function TXRecordManager.SyncAttackFlags(O: TObject; Flags: Byte): Byte;
var
  E: TXGameObject;
begin
  Result := Flags;
  E := TXGameObject(O);
  if (FField0328 <> 3) or not (FMode in [2..3]) or (E.FStateTargetObject = nil) then Exit;
  Result := SyncTargetFlags(E.FField0808, Flags, True);
  if (E.FField0808 and cSyncTagAttack <> 0) and (E.FField0638 and cSyncTagAttack = 0) then
    Sync.Attacks.Add(E.FUniqueID, SyncGameTime + cSyncTargetAgain);
end;

{ The tag of a unit that still strikes and its target go out once more with the next action 9 (11 bytes). The tag is the
  same, so no animation starts again on the client }
procedure TXRecordManager.SyncRepeatTargets;
var
  Id: Integer;
  O: TObject;
  E: TXGameObject;
begin
  while Sync.Attacks.Take(SyncGameTime, Id) do
  begin
    O := Prj(Self).GetSpacePartition.Sub_00828528(Id);
    if O = nil then Continue;
    E := TXGameObject(O);
    if (E.FField0808 and cSyncTagAttack = 0) or (E.FStateTargetObject = nil) or (E.FField0799 and $18 <> 0) then Continue;
    E.FField0799 := E.FField0799 or $11;
    Inc(SyncGuardCount[sgRepeatTarget].Second);
    Inc(SyncGuardCount[sgRepeatTarget].Bytes, 11);
  end;
end;

{ FillAfterDeaths. The host fills a squad in the tick in which a unit of it dies. For the host the unit is dead before
  the fill: the squad has its number again. A client carries out the package in its order, the fill first, and the states
  of action 9 only after the whole package: its squad has one unit more than places while it is filled, and one unit
  stays without a place. Its later move orders for this squad announce a unit too many (port/DESYNC.md, 11.4, case 1).
  So the fill and all script actions behind it go out in a second package of the same tick. A client carries out the
  states of a package before it takes the next one. The creations stay in the first package, their ids are in order.
  Only in a tick in which a unit of the same player died; every other package stays as it is. }
procedure TXRecordManager.SyncBeforeTags;
begin
  Sync.TagsAt := FWriter.Sub_005B3E30;
  Sync.DeadOf := 0;
  Sync.DeadCount := 0;
end;

procedure TXRecordManager.SyncCutFill(P: TXPackage);
var
  First: Integer;
begin
  if (FField0563 <= 0) or (Sync.DeadOf = 0) or (Sync.Rest <> nil) then Exit;
  First := Sync.Actions.FillOf(P, Sync.DeadOf);
  if First < 0 then Exit;
  Sync.Rest := XRecordPackage.Sub_005B3D08;
  Sync.Rest.Sub_005B4544(1200);
  Sync.Actions.CutFrom(P, First, Sync.TagsAt, Sync.Rest);
  with SyncGuardCount[sgFillAfterDeaths] do
  begin
    Inc(Acted);
    Inc(Second, Sync.DeadCount);
    Inc(Packages);
    Inc(Bytes, 14);
  end;
end;

{ behind the first package of the tick, as that one: sent, then kept for the replay }
procedure TXRecordManager.SyncSendRest;
var
  P: TXPackage;
begin
  P := FSync.Rest;
  FSync.Rest := nil;
  if FField0766 then Sub_00737134(P) else Sub_00737100(P);
  if not Sub_00735E30(P) then XRecordPackage.Sub_005B3D2C(TXPackageWriter(P));
end;

{ What the protections add comes behind action 9; the squad counters, which a client may fail to read, stay the very
  last (SplitRiskyActions). }
procedure TXRecordManager.SyncBeforeSend(P: TXPackage);
var
  N, Before: Integer;
  Prj_: TXProject;
begin
  if not SyncGuardAny then Exit;
  if SyncGuardOn[sgFillAfterDeaths] then SyncCutFill(P);
  Prj_ := Prj(Self);
  if SyncGuardOn[sgSendTimeOften] then
    SyncSendTime(SyncGameTime, TXDateTimeManager(Prj_.GetDateTimeManager).GetSpeedFactor, Prj_.FDeltaTime > 0.5);
  if SyncGuardOn[sgSendExactResources] and (GetTickCount64 - Sync.ResourcesSent >= cSyncResourcesMs) then
  begin
    Sync.ResourcesSent := GetTickCount64;
    Before := P.Sub_005B3E30;
    N := SyncWriteLanRes(P);
    if N > 0 then SyncAdded(sgSendExactResources, P, Before, N);
  end;
  if (SyncGuardOn[sgSendUnitHealth] or SyncGuardOn[sgSendBuildingHealth])
    and (GetTickCount64 - Sync.HealthSent >= cSyncHealthMs) then
  begin
    Sync.HealthSent := GetTickCount64;
    SyncWriteHealth(P);
  end;
  if SyncGuardOn[sgWalkToHostPlace] and (GetTickCount64 - Sync.PlacesSeen >= cSyncPlaceMs) then
  begin
    Sync.PlacesSeen := GetTickCount64;
    Before := P.Sub_005B3E30;
    N := SyncWritePlaces(P);
    if N > 0 then SyncAdded(sgWalkToHostPlace, P, Before, N);
  end;
  if SyncGuardOn[sgSendWays] then
  begin
    Before := P.Sub_005B3E30;
    N := SyncWriteWays(P);
    if N > 0 then SyncAdded(sgSendWays, P, Before, N);
  end;
  if SyncGuardOn[sgSplitRiskyActions] then
  begin
    if FField0563 > 0 then Sync.Actions.Reorder(P);
    Sync.Actions.Clear;
  end
  else if FSync <> nil then
    FSync.Actions.Clear;
  if P.Sub_005B3E30 > 0 then
  begin
    Inc(SyncGuardPackages);
    Inc(SyncGuardBytes, P.Sub_005B3E30 + 14);
  end;
  {$IFDEF OC3DEVBUILD}
  if (SyncGuardReportSeconds > 0) and (GetTickCount64 - Sync.Reported >= QWord(SyncGuardReportSeconds) * 1000) then
  begin
    if Sync.Reported <> 0 then SyncLog;
    Sync.Reported := GetTickCount64;
  end;
  {$ENDIF}
end;

{ Guard has added something to the package P, which held Before bytes }
procedure TXRecordManager.SyncAdded(Guard: TSyncGuard; P: TXPackage; Before, Count: Integer);
begin
  with SyncGuardCount[Guard] do
  begin
    Inc(Acted);
    Inc(Second, Count);
    Inc(Bytes, P.Sub_005B3E30 - Before);
    if Before = 0 then
    begin
      Inc(Packages);
      Inc(Bytes, 14);
    end;
  end;
end;

{ a protection that is on, but does not find what it needs in the scripts: one line in a game }
procedure TXRecordManager.SyncCannot(Guard: TSyncGuard; const Why: string);
begin
  if Guard in Sync.Cannot then Exit;
  Include(Sync.Cannot, Guard);
  debug.Sub_008CECB0('SyncGuard ' + cSyncGuardName[Guard] + ' cannot work: ' + Why);
end;

procedure TXRecordManager.SyncLog;
var
  L: TStringList;
  I: Integer;
begin
  L := TStringList.Create;
  try
    L.Text := SyncGuardSummary;
    for I := 0 to L.Count - 1 do
      debug.Sub_008CE8D0(L[I]);
  finally
    L.Free;
  end;
end;

procedure TXRecordManager.SyncReport;
begin
  if SyncGuardPackages + SyncGuardCount[sgFixOrderSize].Acted > 0 then SyncLog;
  SyncGuardReset;
end;

end.
