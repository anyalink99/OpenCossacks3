unit XPlayer;
{$I oc3.inc}

{ Players, armies and progress partitions of the game (native unit XPlayer, first literal 0x789730, first routine
  0x789B54, initialization 0x79117C).
  Sources: this repository's decomp/ recovery (bundle XPlayer: carrier bodies of the template-bodies and
  script-services layers) checked against the disassembly of decomp/game-g/cossacks.exe; field layouts from the
  constructors (0x789BE4, 0x78A064, 0x78D968, 0x78DF0C, 0x78E4C0, 0x78FB00, 0x7910C0) and the accessors.
  Field names are descriptive where no declaration evidences them; the ones other ported units already use
  (XDScriptPlayer, XCamera, XPattern) are kept.
  Streams: TXArmy/TXArmies/TXPlayer/TXPlayers write and read exactly the native byte sequence (4-byte counts,
  1-byte flags, AnsiString through ValueReader). }

interface

uses
  Classes, SysUtils, OC3Random, OSWVectorTypes, OSWMisc, OSWPersistentClasses, XGameObject, XGroup,
  XStateMachine, XStretchBrush;

const
  { seven names (identifier not evidenced; value, type and placement from the native data 0x8FA584..0x8FA5A0) }
  PlayerObjectNames: array[0..6] of string = ('TXGameObject', 'TXGroup', 'TXPlayer', 'i', 'u', 'g', 'p');

type
  TXPlayer = class;
  TXPlayers = class;
  TXArmies = class;
  TXProgressPartition = class;

  { the four corners of an army rectangle (+$0C and +$3C of TXArmy, streamed as 48 bytes) }
  TXArmyCorners = array[0..3] of TAffineVector;

  { native VMT 0x7897E0, InstanceSize $A8 }
  TXArmy = class(TObject)
  public
    FName: string;                               { 04 'army' + index }
    FGroups: TPersistentObjectList;              { 08 TXGroup }
    FCorners: TXArmyCorners;                     { 0C }
    FPreviousCorners: TXArmyCorners;             { 3C }
    FDirection: TAffineVector;                   { 6C }
    FPosition: TAffineVector;                    { 78 mean of the groups' first-row centres }
    FCenter: TAffineVector;                      { 84 centre of the rectangle }
    FField90: TAffineVector;                     { 90 }
    FStateMachines: TXStateMachineStack;         { 9C }
    FOwner: TXArmies;                            { A0 }
    FField0A4: string;                           { A4 }
    constructor Create;
    destructor Destroy; override;
    procedure Sub_00789BBC(const Value: TXArmyCorners);
    procedure Sub_00789BD0(const Value: TAffineVector);
    function Sub_00789CDC: TAffineVector;
    procedure Sub_00789DB4(Stream: TStream);
    procedure Sub_00789E44(Stream: TStream);
    procedure Sub_00789F58(Value: TXArmies);
  end;

  { native VMT 0x789850, InstanceSize $14 }
  TXArmies = class(TObject)
  public
    Items: TPersistentObjectList;                { 04 TXArmy }
    Player: TXPlayer;                            { 08 }
    Member1030: TPersistentObjectList;           { 0C scratch list of groups }
    Spacing: Single;                             { 10 change ratio of the rectangles (1.5) }
    constructor Create;
    destructor Destroy; override;
    function Sub_0078A03C(Index: Integer): TXArmy;
    procedure Sub_0078A10C(Stream: TStream);
    procedure Sub_0078A16C(Stream: TStream);
    procedure Sub_0078A1BC(const FileName: string; B: Integer);
    procedure Sub_0078A21C(const FileName: string; B: Integer);
    function Sub_0078A27C: TXArmy;
    procedure Sub_0078A304(Index: Integer);              { deletes army Index (EDX passed on), renumbers }
    procedure Sub_0078A368;
    function Sub_0078A374: Integer;
    function Sub_0078A37C(const Name: string): Integer;
    function Sub_0078A3C8(Index: Integer): Integer;
    function Sub_0078A3F4(Index, GroupIndex: Integer): TXGroup;
    procedure Sub_0078A43C;
    procedure Sub_0078A580(Index: Integer);
    procedure Sub_0078AC04(Enemy: Boolean);
    procedure Sub_0078AC34;
    procedure Sub_0078AD9C(Index: Integer);
    procedure Sub_0078B3AC(Index: Integer; const Direction: TAffineVector);
    procedure Sub_0078B8A8(Index: Integer; Enemy: Boolean);
    procedure Sub_0078C3FC(Index: Integer; const Average: TAffineVector);
    function Sub_0078C510(Index: Integer; X, Z: Single): Single;
    function Sub_0078C578(Index: Integer; Other: TXPlayer; OtherIndex: Integer): Single;
    function Sub_0078C60C(Index, EnemyIndex: Integer): Single;
    procedure Sub_0078C694(Index: Integer; Other: TXPlayer; OtherIndex: Integer; var Dist: Single;
      var Dir: TAffineVector);
    procedure Sub_0078C888(Index, EnemyIndex: Integer; var Dist: Single; var Dir: TAffineVector);
    procedure Sub_0078CA78(Index: Integer; Other: TXPlayer; OtherIndex: Integer; var Dist: Single;
      var Dir: TAffineVector);
    procedure Sub_0078CC6C(Index, EnemyIndex: Integer; var Dist: Single; var Dir: TAffineVector);
    function Sub_0078CE5C(Index: Integer; Other: TXPlayer; OtherIndex: Integer): Single;
    function Sub_0078CED4(Index, EnemyIndex: Integer): Single;
    function Sub_0078CF48(Other: TXPlayer; Index, OtherIndex: Integer; Fov: Single): Byte;
    function Sub_0078D138(Index: Integer; Target: TXGroup; Fov: Single): Byte;
    function Sub_0078D2A4(Index, EnemyIndex: Integer; Fov: Single): Byte;
    function Sub_0078D494(Index: Integer; Other: TXPlayer; OtherIndex: Integer): Boolean;
    function Sub_0078D52C(Index, EnemyIndex: Integer): Boolean;
    procedure Sub_0078D5C8;
    function Sub_0078D610: Boolean;
    function Sub_0078D690: Boolean;
    function Sub_0078D808: Boolean;
  end;

  { native VMT 0x7898A8, InstanceSize $1C: a reference to resolve after loading (TXPlayers.Sub_00790D10) }
  TXTargetInfo = class(TObject)
  public
    FGameObject: TXGameObject;                   { 04 }
    FTargetKind: Byte;                           { 08 }
    FIndex: Integer;                             { 0C }
    FObjectIndex: Integer;                       { 10 }
    FName: string;                               { 14 }
    FObjectName: string;                         { 18 }
  end;

  { native VMT 0x789A78, InstanceSize $2C }
  TXProgressSection = class(TObject)
  public
    FInterval: Integer;                          { 04 }
    FAccumulator: Single;                        { 08 }
    FWorkCount: Integer;                         { 0C }
    FActors: TPersistentObjectList;              { 10 TXGameObject }
    FParent: TXProgressPartition;                { 14 }
    FTimes: TProgressTimes;                      { 18 deltaTime, 20 newTime }
    FCodeObject: TObject;                        { 28 script function descriptor (dsBase: +04 name, +14 code) }
    constructor Create(AParent: TXProgressPartition; AInterval: Integer);
    destructor Destroy; override;
    function Sub_0078D830(Index: Integer): TXGameObject;
    function Sub_0078D84C: TObject;
    function Sub_0078D858: Boolean;
    function Sub_0078D868: string;
    procedure Sub_0078D890(const Name: string);
    procedure Sub_0078D8D8;
    procedure Sub_0078DA14(const ProgressTime: TProgressTimes);
    procedure Sub_0078DBA8(Actor: TXGameObject);
    function Sub_0078DBD4: Integer;
    procedure Sub_0078DBDC;
    procedure Sub_0078DC04(Index: Integer);
    procedure Sub_0078DC24(Actor: TXGameObject);
  end;

  { native VMT 0x789AD8, InstanceSize $24 }
  TXProgressPartition = class(TObject)
  public
    FOwner: TXPlayer;                            { 04 }
    FReassigning: Boolean;                       { 08 }
    FRefreshEnabled: Boolean;                    { 09 }
    FRefreshInterval: Integer;                   { 0C 60000 }
    FAccumulator: Single;                        { 10 }
    FActors: TPersistentObjectList;              { 14 TXGameObject }
    FSections: TPersistentObjectList;            { 18 TXProgressSection }
    FSectionNames: TStrings;                     { 1C code object names kept over a reload }
    FSectionLimit: Integer;                      { 20 ProgressSectionMax }
    constructor Create(AOwner: TXPlayer);
    destructor Destroy; override;
    function Sub_0078DC3C(Index: Integer): TXGameObject;
    function Sub_0078DC58(const Name: string): TXGameObject;
    function Sub_0078DCF8(Actor: TXGameObject): Integer;
    function Sub_0078DD20(Interval: Integer): TXProgressSection;
    function Sub_0078DD40(Interval: Integer): Integer;
    procedure Sub_0078DD60;
    procedure Sub_0078DD98;
    procedure Sub_0078DDCC(Index: Integer);
    function Sub_0078DDFC(Index: Integer): TXProgressSection;
    function Sub_0078DE24(Interval: Integer): TXProgressSection;
    function Sub_0078DE6C(Interval: Integer): Integer;
    function Sub_0078DEB0(Interval: Integer): TXProgressSection;
    function Sub_0078DED4(Interval: Integer): Integer;
    function Sub_0078DEF8: Integer;
    function Sub_0078DF00: TObject;
    procedure Sub_0078DFD4(const ProgressTime: TProgressTimes);
    procedure Sub_0078E054(Actor: TXGameObject);
    procedure Sub_0078E0A8(Actor: TXGameObject);
    function Sub_0078E100: Integer;
    function Sub_0078E108(Actor: TXGameObject): Integer;
    procedure Sub_0078E114(Index: Integer);
    procedure Sub_0078E14C(Actor: TXGameObject);
    procedure Sub_0078E168;
    procedure Sub_0078E1FC;
  end;

  { native VMT 0x7899CC, InstanceSize $80 }
  TXPlayer = class(TObject)
  public
    FPlayers: TXPlayers;                         { 04 owner }
    FRace: TObject;                              { 08 TXRace }
    FName: string;                               { 0C }
    FFriends: TPersistentObjectList;             { 10 TXPlayer }
    FEnemies: TPersistentObjectList;             { 14 TXPlayer }
    FProgress: TXProgressPartition;              { 18 }
    FControlMode: Byte;                          { 1C }
    FField20: LongInt;                           { 20 streamed (4 bytes) }
    FStateMachine: TXStateMachine;               { 24 global state machine }
    FGroupStateMachine: TXStateMachine;          { 28 given to new groups }
    FGlobalStateMachineEnabled: Boolean;         { 2C }
    FGroupsEnabled: Boolean;                     { 2D }
    FGroups: TCollection;                        { 30 TXGroups }
    FStateMachineInterval: LongInt;              { 34 500 }
    FGroupsInterval: LongInt;                    { 38 500 }
    FStateMachineAccumulator: Single;            { 3C }
    FField40: LongInt;                           { 40 streamed (4 bytes) }
    FEnabled: Boolean;                           { 44 }
    FStretchGroups: TXStretchGroupCollection;    { 48 }
    FRandSeed: LongInt;                          { 4C }
    FFirstCube: LongInt;                         { 50 }
    FSecondCube: LongInt;                        { 54 }
    FGlobalBeforeSaveState: string;              { 58 }
    FGlobalAfterLoadState: string;               { 5C }
    FGroupsBeforeSaveState: string;              { 60 }
    FGroupsAfterLoadState: string;               { 64 }
    FArmies: TXArmies;                           { 68 }
    FEnemyArmies: TXArmies;                      { 6C }
    FField70: Boolean;                           { 70 }
    FDelayedObjects: TPersistentObjectList;      { 74 TXGameObject with a pending delayed state }
    FDelayedGroups: TPersistentObjectList;       { 78 TXGroup with a pending delayed state }
    FStatic: Boolean;                            { 7C not saved }
    FProgressOnLan: Boolean;                     { 7D }
    FProgressOnEdit: Boolean;                    { 7E }
    FProgressOnce: Boolean;                      { 7F }
    constructor Create(AOwner: TXPlayers);
    { names other ported units use for the same fields }
    property FOwner: TXPlayers read FPlayers;
    property Field_04: TXPlayers read FPlayers;
    property F0C: string read FName write FName;
    property F28: TXStateMachine read FGroupStateMachine;
    property F38: LongInt read FGroupsInterval write FGroupsInterval;
    destructor Destroy; override;
    function Sub_0078E2B0: Integer;
    function Sub_0078E2BC: Single;
    function Sub_0078E2D4: TObject;
    function Sub_0078E2E0: TObject;
    function Sub_0078E2EC: Byte;
    function Sub_0078E2F8: Boolean;
    procedure Sub_0078E320(Value: TObject);
    function Sub_0078E380(Index: Integer): TXPlayer;
    function Sub_0078E3A8(Index: Integer): TXPlayer;
    function Sub_0078E3D0: TObject;
    function Sub_0078E3DC: TObject;
    function Sub_0078E3E8(Index: Integer): TXGameObject;
    function Sub_0078E3F4(const Name: string): TXGameObject;
    procedure Sub_0078E444(Value: Byte);
    procedure Sub_0078E448(Value: Boolean);
    procedure Sub_0078E450(Value: Boolean);
    procedure Sub_0078E458(Value: Integer);
    function Sub_0078E460: Boolean;
    function Sub_0078E468: Integer;
    procedure Sub_0078E470(Value: TXStateMachine);
    procedure Sub_0078E484(Value: TXStateMachine);
    procedure Sub_0078E498(Value: Integer);
    procedure Sub_0078E4A0(Value: Integer);
    function Sub_0078E4A8: TObject;
    function Sub_0078E4B4: Byte;
    procedure Sub_0078E7E4(const ProgressTime: TProgressTimes);
    procedure Sub_0078E840(const ProgressTime: TProgressTimes);
    procedure Sub_0078E8B0(const ProgressTime: TProgressTimes);
    procedure Sub_0078E954(const ProgressTime: TProgressTimes);
    procedure Sub_0078EAA0(const ProgressTime: TProgressTimes);
    procedure Sub_0078EB28(const ProgressTime: TProgressTimes);
    procedure Sub_0078EB38;
    procedure Sub_0078EB44(Value: TXPlayer);
    procedure Sub_0078EB64(Value: TXPlayer);
    function Sub_0078EB70: Integer;
    function Sub_0078EB78(Value: TXPlayer): Boolean;
    procedure Sub_0078EB98;
    procedure Sub_0078EBA4(Value: TXPlayer);
    procedure Sub_0078EBC4(Value: TXPlayer);
    function Sub_0078EBD0: Integer;
    function Sub_0078EBD8(Value: TXPlayer): Boolean;
    function Sub_0078EBF8(Value: TXPlayer): Boolean;
    procedure Sub_0078EC24(Actor: TXGameObject);
    procedure Sub_0078EC30(Actor: TXGameObject);
    function Sub_0078EC3C(const RaceName, BaseName: string; const Position: TAffineVector;
      A1, A2, A3, A4, A5, A6, A7: Integer): TXGameObject;
    procedure Sub_0078ED10(Actor: TXGameObject; NewOwner: TXPlayer);
    procedure Sub_0078ED30(Actor: TXGameObject);
    procedure Sub_0078EDAC(Actor: TXGameObject);
    procedure Sub_0078EDBC;
    function Sub_0078EDEC: Integer;
    function Sub_0078EDF8(Actor: TXGameObject): Integer;
    function Sub_0078EE04: TXGroup;
    function Sub_0078EE24: Single;
    procedure Sub_0078EE74;
    procedure Sub_0078EEC4(const FileName: string; B: Integer);
    procedure Sub_0078EF14(const FileName: string; B: Integer);
    procedure Sub_0078EF74(Stream: TStream);
    procedure Sub_0078F2F0(Stream: TStream);
    procedure Sub_0078F664(const Name: string);
    procedure Sub_0078F670(Index: Integer);              { EDX passed on to 0x78F68C }
    procedure Sub_0078F68C(Index: Integer);              { EDX passed on to TXStateMachine 0x863A54 (select state) }
    procedure Sub_0078F698(Actor: TXGameObject; State: Integer; Time: Single);
    procedure Sub_0078F6D0(Actor: TXGameObject);
    procedure Sub_0078F704(Group: TXGroup; State: Integer; Time: Single);
    procedure Sub_0078F73C(Group: TXGroup);
    procedure Sub_0078F770(Other: TXPlayer);
  end;

  { native VMT 0x789B38, InstanceSize $5C: runs the players' progress in its own thread }
  TXProgressPlayers = class(TThread)
  public
    FPlayers: TXPlayers;                         { 40 }
    FTimes: TProgressTimes;                      { 48 deltaTime, 50 newTime }
    FIndex: Integer;                             { 58 }
    FInCall: Boolean;                            { PORT: the main thread runs a synchronized call of this thread }
    constructor Create(ThePlayers: TXPlayers);
    destructor Destroy; override;
    procedure Sub_00790FA0;
  protected
    procedure Execute; override;
  end;

  { native VMT 0x78991C, InstanceSize $B0 }
  TXPlayers = class(TOSWCadenceAbleComponent)
  public
    FItems: TPersistentObjectList;               { 30 TXPlayer }
    FProject: TComponent;                        { 34 TXProject }
    FField38: Boolean;                           { 38 }
    FField39: Boolean;                           { 39 }
    FField3C: LongInt;                           { 3C 60000 }
    FEnabled: Boolean;                           { 40 }
    FScenarios: TObject;                         { 44 TXScenarioList }
    FLogicLines: TXStretchLogicLinesCollection;  { 48 }
    FFrmClassicDefence: TXFormationLogicClassicDefence;             { 4C }
    FFrmClassicAttack: TXFormationLogicClassicAttack;               { 50 }
    FFrmDeepDefence: TXFormationLogicDeepDefence;                   { 54 }
    FFrmDeepAttack: TXFormationLogicDeepAttack;                     { 58 }
    FFrmRightFlankDefence: TXFormationLogicRightFlankDefence;       { 5C }
    FFrmRightFlankAttack: TXFormationLogicRightFlankAttack;         { 60 }
    FFrmLeftFlankDefence: TXFormationLogicLeftFlankDefence;         { 64 }
    FFrmLeftFlankAttack: TXFormationLogicLeftFlankAttack;           { 68 }
    FFrmAntiCover: TXFormationLogicAntiCover;                       { 6C }
    FFrmLine: TXFormationLogicLine;                                 { 70 }
    FFrmPoint: TXFormationLogicPoint;                               { 74 }
    FFrmPointDot: TXFormationLogicPointDot;                         { 78 }
    FFrmRotate: TXFormationLogicRotate;                             { 7C }
    FInitialArmyDist: Single;                    { 80 8.0 }
    FDistKoef: Single;                           { 84 0.2 }
    FTargets: TPersistentObjectList;             { 88 TXTargetInfo }
    FPerformance: Double;                        { 90 last deltaTime }
    FTimes: TProgressTimes;                      { 98 }
    FProgressThread: TXProgressPlayers;          { A8 }
    FProgressMaxDisabled: Boolean;               { AC }
    constructor Create(AOwner: TComponent); override;
    { names other ported units use for the same fields }
    property Field_34: TComponent read FProject;
    property Field_50: TXFormationLogicClassicAttack read FFrmClassicAttack;
    destructor Destroy; override;
    procedure Sub_00890850(const ProgressTime: TProgressTimes); override;
    procedure Sub_0078F880(Value: TComponent);
    function Sub_0078F898: TObject;
    function Sub_0078F8B0: TObject;
    function Sub_0078F8BC: TCollection;
    function Sub_0078F8C8: TObject;
    function Sub_0078F8D4: Boolean;
    function Sub_0078F8E4(Index: Integer): TXPlayer;
    function Sub_0078F90C(const Name: string): TXPlayer;
    function Sub_0078F998(const PlayerName, ObjectName: string): TXGameObject;
    function Sub_0078FA0C(Value: TObject): Integer;
    function Sub_0078FA24(Index: Integer): TObject;
    function Sub_0078FA3C: TXProgressPlayers;
    procedure Sub_0078FA64;
    procedure Sub_0078FAB8(Value: Boolean);
    function Sub_0078FAC8: Boolean;
    function Sub_0078FAD4: TThreadPriority;
    procedure Sub_0078FAEC(Value: TThreadPriority);
    procedure Sub_0078FE14(A, B: Integer);
    function Sub_0078FE38: TXPlayer;
    function Sub_0078FE5C: TXPlayer;
    function Sub_0078FE84(Index: Integer): TXPlayer;
    function Sub_0078FEC0(Value: TXPlayer): Integer;
    procedure Sub_0078FECC(Index: Integer);
    procedure Sub_0078FF98(Value: TXPlayer);
    procedure Sub_0078FFB0;
    function Sub_0078FFF4: Integer;
    procedure Sub_0078FFFC(Stream: TStream);
    procedure Sub_00790320(Stream: TStream);
    procedure Sub_007905F0(Stream: TStream; Mode: Byte);
    function Sub_007907EC(const Name: string): TXPlayer;
    procedure Sub_00790888(List: TStrings; Mode: Byte);
    procedure Sub_007908E0;
    procedure Sub_00790AF0;
    procedure Sub_00790CB4(GameObject: TXGameObject; Kind: Byte; Index, ObjectIndex: Integer;
      const Name, ObjectName: string);
    procedure Sub_00790D10;
    procedure Sub_00790E90;
    procedure Sub_00790EC0;
    procedure Sub_00790EF0;
  end;

var
  { DATA 0x8FA5A0: default FSectionLimit of new progress partitions (script Get/SetPlayerProgressSectionMax) }
  ProgressSectionMax: LongInt = 1000;
  { the byte at 0x8FA5C0 streamed after a player's name and passed to the groups' stream routines is XGroup's
    G_008FA5C0 }

procedure Sub_00789B54(A: Byte; var B: string);

implementation

uses
  D7Compare, Math, dsBase, XWorld, XMap, OSWGeometry, XMath, ValueReader, OSWApplicationFileIO, OSWScene, XProject,
  XRace, XObjectCollection,
  XProperty, XDMScript, XScenario, XDateTimeManager, XRecordManager, XManager, XSpacePartition, XCollisionMask,
  XPath, XPicked, OC3SyncGuard;

type
  { first-row centre of a group as a function result (XGroup.Sub_007B40C4 returns it through an out parameter) }
  TXGroupRowHelper = class helper for TXGroup
    function RowCenter: TAffineVector;
  end;

function TXGroupRowHelper.RowCenter: TAffineVector;
begin
  Sub_007B40C4(Result);
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ standalone }

procedure Sub_00789B54(A: Byte; var B: string);
begin
  case A of
    1: B := 'pmEdit';
    2: B := 'pmRun';
  else
    B := 'pmNone';
  end;
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TXArmy }

constructor TXArmy.Create;
var
  I: Integer;
begin
  inherited Create;
  FOwner := nil;
  FName := '';
  FGroups := TPersistentObjectList.Create;
  FGroups.OwnsItems := False;
  FStateMachines := TXStateMachineStack.Create;
  FField0A4 := '';
  for I := 0 to 3 do
  begin
    Sub_004A2188(FCorners[I], 0, 0, 0);
    Sub_004A2188(FPreviousCorners[I], 0, 0, 0);
  end;
  Sub_004A2188(FDirection, 0, 0, 1);
end;

destructor TXArmy.Destroy;
begin
  FGroups.Free;
  FStateMachines.Free;
  inherited Destroy;
end;

procedure TXArmy.Sub_00789BBC(const Value: TXArmyCorners);
begin
  FCorners := Value;
end;

procedure TXArmy.Sub_00789BD0(const Value: TAffineVector);
begin
  FDirection := Value;
end;

{ mean of the first-row centres of the army's groups (Y := 0); XVector when it is the null vector }
function TXArmy.Sub_00789CDC: TAffineVector;
var
  I: Integer;
  G: TXGroup;
  C: TAffineVector;
begin
  FPosition := NullVector;
  for I := 0 to FGroups.Count - 1 do
  begin
    G := TXGroup(FGroups.List^[I]);
    G.Sub_007B3C28;
    C := G.RowCenter;
    Sub_004A23F8(FPosition, C);
  end;
  FPosition[1] := 0;
  if FGroups.Count > 0 then
    Sub_004A35D4(FPosition, 1 / FGroups.Count);
  if Sub_0050FD4C(FPosition, NullVector) then
    FPosition := XVector;
  Result := FPosition;
end;

procedure TXArmy.Sub_00789DB4(Stream: TStream);
var
  Count, I: LongInt;
begin
  if Stream = nil then Exit;
  Sub_00846A88(Stream, FName);
  Count := FGroups.Count;
  Stream.Write(Count, 4);
  for I := 0 to Count - 1 do
    Sub_00846A88(Stream, TXGroup(FGroups.Sub_0089DF30(I)).Name);
  FStateMachines.Sub_008658DC(Stream, nil);
  Stream.Write(FCorners, $30);
  Stream.Write(FDirection, $C);
  Sub_004C31D4(Stream, 8);
end;

procedure TXArmy.Sub_00789E44(Stream: TStream);
var
  Count, I: LongInt;
  S: string;
  G: TXGroup;
begin
  if Stream = nil then Exit;
  FName := Sub_00846A44(Stream);
  Stream.Read(Count, 4);
  FGroups.Clear;
  for I := 0 to Count - 1 do
  begin
    S := Sub_00846A44(Stream);
    G := TXGroup(TXGroups(FOwner.Player.FGroups).FindGroup(S));
    if G <> nil then
    begin
      FGroups.Sub_0089DD90(G);
      G.FArmyIndex := FOwner.Items.Sub_0089DF38(Self);
    end;
  end;
  FStateMachines.Sub_00865A2C(Stream, nil);
  Stream.Read(FCorners, $30);
  Stream.Read(FDirection, $C);
  Stream.Seek(Int64(8), soCurrent);
end;

{ moves the army to another army list and renumbers the groups of both }
procedure TXArmy.Sub_00789F58(Value: TXArmies);
var
  I, J: Integer;
begin
  if (FOwner = Value) or (Value = nil) then Exit;
  if FOwner <> nil then
  begin
    FOwner.Items.Sub_0089E038(Self);
    for I := 0 to FOwner.Sub_0078A374 - 1 do
      for J := 0 to FOwner.Sub_0078A03C(I).FGroups.Count - 1 do
        TXGroup(FOwner.Sub_0078A03C(I).FGroups.Sub_0089DF30(J)).FArmyIndex := I;
  end;
  Value.Items.Sub_0089DD90(Self);
  FOwner := Value;
  for I := 0 to FGroups.Count - 1 do
    TXGroup(FGroups.Sub_0089DF30(I)).FArmyIndex := FOwner.Sub_0078A374 - 1;
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TXArmies }

constructor TXArmies.Create;
begin
  inherited Create;
  Items := TPersistentObjectList.Create;
  Items.OwnsItems := False;
  Member1030 := TPersistentObjectList.Create;
  Member1030.OwnsItems := False;
  Spacing := 1.5;
end;

destructor TXArmies.Destroy;
begin
  Sub_0078A368;
  Items.Free;
  Member1030.Free;
  inherited Destroy;
end;

function TXArmies.Sub_0078A03C(Index: Integer): TXArmy;
begin
  if (Index >= 0) and (Index < Sub_0078A374) then
    Result := TXArmy(Items.List^[Index])
  else
    Result := nil;
end;

procedure TXArmies.Sub_0078A10C(Stream: TStream);
var
  N, I: LongInt;
begin
  if Stream = nil then Exit;
  N := Sub_0078A374;
  Stream.Write(N, 4);
  for I := 0 to N - 1 do
    Sub_0078A03C(I).Sub_00789DB4(Stream);
  Sub_004C31D4(Stream, 8);
end;

procedure TXArmies.Sub_0078A16C(Stream: TStream);
var
  N, I: LongInt;
begin
  if Stream = nil then Exit;
  Sub_0078A368;
  Stream.Read(N, 4);
  for I := 0 to N - 1 do
    Sub_0078A27C.Sub_00789E44(Stream);
  Stream.Seek(Int64(8), soCurrent);
end;

procedure TXArmies.Sub_0078A1BC(const FileName: string; B: Integer);
var
  S: TStream;
begin
  if not Sub_008469A4(FileName) then Exit;
  S := Sub_004C32FC(FileName, $FFFF, False);
  try
    Sub_0078A10C(S);
  finally
    S.Free;
  end;
end;

procedure TXArmies.Sub_0078A21C(const FileName: string; B: Integer);
var
  S: TStream;
begin
  if not Sub_004C3618(FileName) then Exit;
  S := Sub_004C32FC(FileName, $20, False);
  try
    Sub_0078A16C(S);
  finally
    S.Free;
  end;
end;

function TXArmies.Sub_0078A27C: TXArmy;
begin
  Result := TXArmy.Create;
  Items.Sub_0089DD90(Result);
  Result.FOwner := Self;
  Result.FName := 'army' + IntToStr(Sub_0078A374);
end;

procedure TXArmies.Sub_0078A304(Index: Integer);
var
  I, J: Integer;
begin
  Items.Sub_0089E128(Index);
  for I := 0 to Sub_0078A374 - 1 do
    for J := 0 to Sub_0078A03C(I).FGroups.Count - 1 do
      TXGroup(Sub_0078A03C(I).FGroups.Sub_0089DF30(J)).FArmyIndex := I;
end;

procedure TXArmies.Sub_0078A368;
begin
  Items.Clean;
end;

function TXArmies.Sub_0078A374: Integer;
begin
  Result := Items.Count;
end;

function TXArmies.Sub_0078A37C(const Name: string): Integer;
var
  N, I: Integer;
begin
  Result := -1;
  N := Sub_0078A374;
  for I := 0 to N - 1 do
    if SameText(Sub_0078A03C(I).FName, Name) then
    begin
      Result := I;
      Break;
    end;
end;

function TXArmies.Sub_0078A3C8(Index: Integer): Integer;
begin
  if (Index >= 0) and (Index < Sub_0078A374) then
    Result := Sub_0078A03C(Index).FGroups.Count
  else
    Result := 0;
end;

function TXArmies.Sub_0078A3F4(Index, GroupIndex: Integer): TXGroup;
begin
  if (Index >= 0) and (Index < Sub_0078A374) and (GroupIndex >= 0) and
    (GroupIndex < Sub_0078A03C(Index).FGroups.Count) then
    Result := TXGroup(Sub_0078A03C(Index).FGroups.List^[GroupIndex])
  else
    Result := nil;
end;

{ builds the player's armies: groups closer than the army distance are joined (Tag: -2 done, -1 free, 0 open,
  1 closed) }
procedure TXArmies.Sub_0078A43C;
var
  I: Integer;
  G: TXGroup;
  Again: Boolean;
  Groups: TXGroups;
begin
  Member1030.Clear;
  Sub_0078A368;
  Groups := TXGroups(Player.FGroups);
  for I := 0 to Groups.Count - 1 do
  begin
    G := Groups.GroupAt(I);
    if G.CountGameObjects > 0 then G.Sub_007B3C28;
    G.Tag := -1;
    G.FArmyIndex := -1;
    G.Sub_007B24BC(3.4e38);
  end;
  for I := 0 to Groups.Count - 1 do
    if (Groups.GroupAt(I).CountGameObjects = 0) or (Groups.GroupAt(I).FTagControl = 8) then
      Groups.GroupAt(I).Tag := -2;
  Again := True;
  while Again do
  begin
    Sub_0078A27C;
    Sub_0078A580(Sub_0078A374 - 1);
    Again := False;
    for I := 0 to Groups.Count - 1 do
      if Groups.GroupAt(I).CountGameObjects > 0 then
        if Groups.GroupAt(I).Tag > -2 then
        begin
          Again := True;
          Break;
        end;
  end;
end;

procedure TXArmies.Sub_0078A580(Index: Integer);
var
  N, S: TXGroup;
  I, J, K: Integer;
  Best, RA, RB: Single;
  Again, Found, Changed: Boolean;
  A: TXArmy;
  Groups: TXGroups;
begin
  RA := Player.FPlayers.FInitialArmyDist;
  RB := Player.FPlayers.FDistKoef;
  A := Sub_0078A03C(Index);
  Groups := TXGroups(Player.FGroups);
  Again := True;
  for I := 0 to Groups.Count - 1 do
    if (Groups.GroupAt(I).CountGameObjects > 0) and (Groups.GroupAt(I).Tag = -1) then
    begin
      Groups.GroupAt(I).Tag := 0;
      Break;
    end;
  while Again do
  begin
    Member1030.Clear;
    S := nil;
    for I := 0 to Groups.Count - 1 do
      if (Groups.GroupAt(I).CountGameObjects > 0) and (Groups.GroupAt(I).Tag = 0) then
      begin
        Member1030.Sub_0089DD90(Groups.GroupAt(I));
        S := Groups.GroupAt(I);
        Break;
      end;
    if (S = nil) or (Member1030.Count = 0) then Break;
    Best := RA;
    for I := 0 to S.Sub_007B2568 - 1 do
    begin
      N := S.Sub_007B257C(I);
      if (N.Tag = -1) and NotTrue(S.Sub_007B25AC(I) >= Best) then  { 78A72F }
      begin
        N.Tag := 0;
        Member1030.Sub_0089DD90(N);
      end;
    end;
    S.Tag := 1;
    for I := 0 to Member1030.Count - 1 do
      for J := 0 to I - 1 do
        if TXGroup(Member1030.Sub_0089DF30(I)).Sub_007BEB14(TXGroup(Member1030.Sub_0089DF30(J))) * RB > Best then
          Best := TXGroup(Member1030.Sub_0089DF30(I)).Sub_007BEB14(TXGroup(Member1030.Sub_0089DF30(J))) * RB;
    Found := False;
    for I := 0 to Member1030.Count - 1 do
      if TXGroup(Member1030.Sub_0089DF30(I)).Tag = 0 then
      begin
        Found := True;
        Break;
      end;
    while Found do
    begin
      for I := 0 to Member1030.Count - 1 do
        if TXGroup(Member1030.Sub_0089DF30(I)).Tag = 0 then
        begin
          S := TXGroup(Member1030.Sub_0089DF30(I));
          Changed := False;
          for J := 0 to S.Sub_007B2568 - 1 do
          begin
            N := S.Sub_007B257C(J);
            if (N.Tag = -1) and NotTrue(S.Sub_007B25AC(J) >= Best) then  { 78A8D9 }
            begin
              for K := 0 to Member1030.Count - 1 do
                if N.Sub_007BEB14(TXGroup(Member1030.Sub_0089DF30(K))) * RB > Best then
                begin
                  Best := N.Sub_007BEB14(TXGroup(Member1030.Sub_0089DF30(K))) * RB;
                  Changed := True;
                end;
              Member1030.Sub_0089DD90(N);
              N.Tag := 0;
            end;
          end;
          S.Tag := 1;
          if Changed then
            for J := 0 to Member1030.Count - 1 do
            begin
              N := TXGroup(Member1030.Sub_0089DF30(J));
              if N.Tag = 1 then
                for K := 0 to Groups.Count - 1 do
                  { 78A9EE }
                  if (Groups.GroupAt(K).Tag = -1) and NotTrue(N.Sub_007BEB14(Groups.GroupAt(K)) >= Best) then
                  begin
                    Groups.GroupAt(K).Tag := 0;
                    Member1030.Sub_0089DD90(Groups.GroupAt(K));
                    if N.Sub_007BEB14(Groups.GroupAt(K)) * RB > Best then
                      Best := N.Sub_007BEB14(Groups.GroupAt(K)) * RB;
                  end;
            end;
        end;
      Found := False;
      for I := 0 to Member1030.Count - 1 do
        if TXGroup(Member1030.Sub_0089DF30(I)).Tag = 0 then
        begin
          Found := True;
          Break;
        end;
    end;
    if A.FGroups.Count < Member1030.Count then
    begin
      A.FGroups.Clear;
      for I := 0 to Member1030.Count - 1 do
        A.FGroups.Sub_0089DD90(Member1030.Sub_0089DF30(I));
    end;
    Again := False;
    for I := 0 to Groups.Count - 1 do
      if Groups.GroupAt(I).Tag = 0 then
      begin
        Again := True;
        Break;
      end;
  end;
  Member1030.Clear;
  for I := 0 to Groups.Count - 1 do
    if A.FGroups.Sub_0089DF38(Groups.GroupAt(I)) > -1 then
    begin
      Groups.GroupAt(I).Tag := -2;
      Groups.GroupAt(I).FArmyIndex := Index;
    end;
end;

procedure TXArmies.Sub_0078AC04(Enemy: Boolean);
var
  N, I: Integer;
begin
  N := Sub_0078A374;
  for I := 0 to N - 1 do
    Sub_0078B8A8(I, Enemy);
end;

{ builds the enemy armies from the enemy groups of the player's first group }
procedure TXArmies.Sub_0078AC34;
var
  G: TXGroup;
  I: Integer;
  B: Boolean;
  Groups: TXGroups;
begin
  Member1030.Clear;
  Sub_0078A368;
  G := nil;
  Groups := TXGroups(Player.FGroups);
  if Groups.Count > 0 then
    G := Groups.GroupAt(0);
  if G = nil then Exit;
  G.Sub_007B2100(3.4e38);
  for I := 0 to G.Sub_007B2288 - 1 do
  begin
    if G.Sub_007B229C(I).CountGameObjects > 0 then
      G.Sub_007B229C(I).Sub_007B3C28;
    G.Sub_007B229C(I).Tag := -1;
    G.Sub_007B229C(I).Sub_007B24BC(3.4e38);
  end;
  for I := 0 to G.Sub_007B2288 - 1 do
    if (G.Sub_007B229C(I).CountGameObjects = 0) or (G.Sub_007B229C(I).FTagControl = 8) then
      G.Sub_007B229C(I).Tag := -2;
  if G.Sub_007B2288 > 0 then
  begin
    B := True;
    while B do
    begin
      Sub_0078A27C;
      Sub_0078AD9C(Sub_0078A374 - 1);
      B := False;
      for I := 0 to G.Sub_007B2288 - 1 do
        if (G.Sub_007B229C(I).CountGameObjects > 0) and (G.Sub_007B229C(I).Tag > -2) then
        begin
          B := True;
          Break;
        end;
    end;
  end;
end;

procedure TXArmies.Sub_0078AD9C(Index: Integer);
var
  I, J, K: Integer;
  L8, LC, L10: Single;
  L14, O: TXGroup;
  L18: TXGroup;
  L1C, B: Boolean;
  L20: TXArmy;
  Groups: TXGroups;
begin
  LC := Player.FPlayers.FInitialArmyDist;
  L10 := Player.FPlayers.FDistKoef;
  L20 := Sub_0078A03C(Index);
  L18 := nil;
  Groups := TXGroups(Player.FGroups);
  if Groups.Count > 0 then L18 := Groups.GroupAt(0);
  if L18 = nil then Exit;
  B := True;
  for I := 0 to L18.Sub_007B2288 - 1 do
    if (L18.Sub_007B229C(I).CountGameObjects > 0) and (L18.Sub_007B229C(I).Tag = -1) then
    begin
      L18.Sub_007B229C(I).Tag := 0;
      Break;
    end;
  while B do
  begin
    Member1030.Clear;
    L14 := nil;
    for I := 0 to L18.Sub_007B2288 - 1 do
      if (L18.Sub_007B229C(I).CountGameObjects > 0) and (L18.Sub_007B229C(I).Tag = 0) then
      begin
        Member1030.Sub_0089DD90(L18.Sub_007B229C(I));
        L14 := L18.Sub_007B229C(I);
        Break;
      end;
    if (L14 = nil) or (Member1030.Count = 0) then Break;
    L8 := LC;
    for I := 0 to L14.Sub_007B2568 - 1 do
    begin
      O := L14.Sub_007B257C(I);
      if (O.Tag = -1) and NotTrue(L14.Sub_007B25AC(I) >= L8) then  { 78AF53 }
      begin
        O.Tag := 0;
        Member1030.Sub_0089DD90(O);
      end;
    end;
    L14.Tag := 1;
    for I := 0 to Member1030.Count - 1 do
      for J := 0 to I - 1 do
        if TXGroup(Member1030.Sub_0089DF30(I)).Sub_007BEB14(TXGroup(Member1030.Sub_0089DF30(J))) * L10 > L8 then
          L8 := TXGroup(Member1030.Sub_0089DF30(I)).Sub_007BEB14(TXGroup(Member1030.Sub_0089DF30(J))) * L10;
    B := False;
    for I := 0 to Member1030.Count - 1 do
      if TXGroup(Member1030.Sub_0089DF30(I)).Tag = 0 then
      begin
        B := True;
        Break;
      end;
    while B do
    begin
      for I := 0 to Member1030.Count - 1 do
        if TXGroup(Member1030.Sub_0089DF30(I)).Tag = 0 then
        begin
          L14 := TXGroup(Member1030.Sub_0089DF30(I));
          L1C := False;
          for J := 0 to L14.Sub_007B2568 - 1 do
          begin
            O := L14.Sub_007B257C(J);
            if (O.Tag = -1) and NotTrue(L14.Sub_007B25AC(J) >= L8) then  { 78B0ED }
            begin
              for K := 0 to Member1030.Count - 1 do
                if O.Sub_007BEB14(TXGroup(Member1030.Sub_0089DF30(K))) * L10 > L8 then
                begin
                  L8 := O.Sub_007BEB14(TXGroup(Member1030.Sub_0089DF30(K))) * L10;
                  L1C := True;
                end;
              Member1030.Sub_0089DD90(O);
              O.Tag := 0;
            end;
          end;
          L14.Tag := 1;
          if L1C then
            for J := 0 to Member1030.Count - 1 do
            begin
              O := TXGroup(Member1030.Sub_0089DF30(J));
              if O.Tag = 1 then
                for K := 0 to O.Sub_007B2568 - 1 do
                  if (O.Sub_007B257C(K).Tag = -1) and NotTrue(O.Sub_007B25AC(K) >= L8) then  { 78B1E9 }
                  begin
                    O.Sub_007B257C(K).Tag := 0;
                    Member1030.Sub_0089DD90(O.Sub_007B257C(K));
                    if O.Sub_007BEB14(O.Sub_007B257C(K)) * L10 > L8 then
                      L8 := O.Sub_007BEB14(O.Sub_007B257C(K)) * L10;
                  end;
            end;
        end;
      B := False;
      for I := 0 to Member1030.Count - 1 do
        if TXGroup(Member1030.Sub_0089DF30(I)).Tag = 0 then
        begin
          B := True;
          Break;
        end;
    end;
    if L20.FGroups.Count < Member1030.Count then
    begin
      L20.FGroups.Clear;
      for I := 0 to Member1030.Count - 1 do
        L20.FGroups.Sub_0089DD90(Member1030.Sub_0089DF30(I));
    end;
    B := False;
    for I := 0 to L18.Sub_007B2288 - 1 do
      if L18.Sub_007B229C(I).Tag = 0 then
      begin
        B := True;
        Break;
      end;
  end;
  Member1030.Clear;
  for I := 0 to L18.Sub_007B2288 - 1 do
    if L20.FGroups.Sub_0089DF38(L18.Sub_007B229C(I)) > -1 then
      L18.Sub_007B229C(I).Tag := -2;
end;

{ rectangle of an enemy army oriented by Direction (extremes of the group positions along it and across it) }
procedure TXArmies.Sub_0078B3AC(Index: Integer; const Direction: TAffineVector);
var
  I: Integer;
  Army: TXArmy;
  Best, OutX, OutZ: Single;
  Perpendicular, Point, Low, SideLow, High, SideHigh: TAffineVector;
  Corners: TXArmyCorners;
begin
  Army := Sub_0078A03C(Index);
  Best := 3.4e38;
  for I := 0 to Army.FGroups.Count - 1 do
  begin
    Sub_0050E688(TXGroup(Army.FGroups.Sub_0089DF30(I)).FPosition, NullVector, Direction, Point);
    if NotTrue(Sub_004A29D0(Point, Direction) >= Best) then  { 78B409 }
    begin
      Best := Sub_004A29D0(Point, Direction);
      Low := TXGroup(Army.FGroups.Sub_0089DF30(I)).RowCenter;
    end;
  end;
  Best := -3.4e38;
  for I := 0 to Army.FGroups.Count - 1 do
  begin
    Sub_0050E688(TXGroup(Army.FGroups.Sub_0089DF30(I)).FPosition, NullVector, Direction, Point);
    if Sub_004A29D0(Point, Direction) > Best then
    begin
      Best := Sub_004A29D0(Point, Direction);
      High := TXGroup(Army.FGroups.Sub_0089DF30(I)).RowCenter;
    end;
  end;
  Perpendicular := Sub_004A3C30(Direction, Pi / 2);
  Best := 3.4e38;
  for I := 0 to Army.FGroups.Count - 1 do
  begin
    Sub_0050E688(TXGroup(Army.FGroups.Sub_0089DF30(I)).FPosition, NullVector, Perpendicular, Point);
    if NotTrue(Sub_004A29D0(Point, Perpendicular) >= Best) then  { 78B504 }
    begin
      Best := Sub_004A29D0(Point, Perpendicular);
      SideLow := TXGroup(Army.FGroups.Sub_0089DF30(I)).RowCenter;
    end;
  end;
  Best := -3.4e38;
  for I := 0 to Army.FGroups.Count - 1 do
  begin
    Sub_0050E688(TXGroup(Army.FGroups.Sub_0089DF30(I)).FPosition, NullVector, Perpendicular, Point);
    if Sub_004A29D0(Point, Perpendicular) > Best then
    begin
      Best := Sub_004A29D0(Point, Perpendicular);
      SideHigh := TXGroup(Army.FGroups.Sub_0089DF30(I)).RowCenter;
    end;
  end;
  Sub_0050E24C(OutX, OutZ, Low[0], Low[2], Low[0] + Perpendicular[0], Low[2] + Perpendicular[2],
    SideLow[0], SideLow[2], SideLow[0] + Direction[0], SideLow[2] + Direction[2]);
  Corners[0] := Sub_004A2144(OutX, 0, OutZ);
  Sub_0050E24C(OutX, OutZ, Low[0], Low[2], Low[0] + Perpendicular[0], Low[2] + Perpendicular[2],
    SideHigh[0], SideHigh[2], SideHigh[0] + Direction[0], SideHigh[2] + Direction[2]);
  Corners[1] := Sub_004A2144(OutX, 0, OutZ);
  Sub_0050E24C(OutX, OutZ, High[0], High[2], High[0] + Perpendicular[0], High[2] + Perpendicular[2],
    SideHigh[0], SideHigh[2], SideHigh[0] + Direction[0], SideHigh[2] + Direction[2]);
  Corners[2] := Sub_004A2144(OutX, 0, OutZ);
  Sub_0050E24C(OutX, OutZ, High[0], High[2], High[0] + Perpendicular[0], High[2] + Perpendicular[2],
    SideLow[0], SideLow[2], SideLow[0] + Direction[0], SideLow[2] + Direction[2]);
  Corners[3] := Sub_004A2144(OutX, 0, OutZ);
  Army.Sub_00789BBC(Corners);
  if NotTrue(Sub_004A2A60(Sub_004A2504(Army.FCorners[1], Army.FCorners[0]),
    Sub_004A2504(Army.FCorners[2], Army.FCorners[1]))[1] >= 0) then    { 78B85A, jae }
  begin
    Point := Army.FCorners[1];
    Army.FCorners[1] := Army.FCorners[3];
    Army.FCorners[3] := Point;
  end;
end;

{ minimum-area rectangle around the army's groups (gift wrapping over the first-row centres) }
procedure TXArmies.Sub_0078B8A8(Index: Integer; Enemy: Boolean);
var
  I, J: Integer;
  Army: TXArmy;
  MinProjection, MaxProjection, MinX, Cosine, BestCosine, SideDistance, Farthest, BestArea: Single;
  Current, Group, Next, First: TXGroup;
  Temp, Point, Direction, MinPoint, MaxPoint, Average: TAffineVector;
begin
  Army := Sub_0078A03C(Index);
  for I := Army.FGroups.Count - 1 downto 0 do
    if TXGroup(Army.FGroups.Sub_0089DF30(I)).CountGameObjects = 0 then
      Army.FGroups.Sub_0089DE54(I);
  Current := nil;
  for I := 0 to 3 do
    Army.FCorners[I] := NullVector;
  Army.Sub_00789BD0(NullVector);
  if Army.FGroups.Count > 0 then
  begin
    Average := NullVector;
    for I := 0 to Army.FGroups.Count - 1 do
      Sub_004A23F8(Average, TXGroup(Army.FGroups.Sub_0089DF30(I)).FTargetDirection);
    Sub_004A328C(Average);
    Member1030.Clear;
    for I := 0 to Army.FGroups.Count - 1 do
      Member1030.Sub_0089DD90(Army.FGroups.Sub_0089DF30(I));
    for I := 0 to Army.FGroups.Count - 1 do
      for J := Army.FGroups.Count - 1 downto I + 1 do
        if Sub_005103E0(TXGroup(Army.FGroups.Sub_0089DF30(I)).RowCenter,
          TXGroup(Army.FGroups.Sub_0089DF30(J)).RowCenter) < 1e-6 then
          Army.FGroups.Sub_0089DE54(J);
    if Army.FGroups.Count = 1 then
    begin
      for I := 0 to 3 do
        Army.FCorners[I] := TXGroup(Army.FGroups.Sub_0089DF30(0)).RowCenter;
      Army.Sub_00789BD0(TXGroup(Army.FGroups.Sub_0089DF30(0)).RowCenter);
      Sub_0078C3FC(Index, Average);
    end
    else if Army.FGroups.Count = 2 then
    begin
      Army.FCorners[0] := TXGroup(Army.FGroups.Sub_0089DF30(0)).RowCenter;
      Army.FCorners[1] := TXGroup(Army.FGroups.Sub_0089DF30(0)).RowCenter;
      Army.FCorners[2] := TXGroup(Army.FGroups.Sub_0089DF30(1)).RowCenter;
      Army.FCorners[3] := TXGroup(Army.FGroups.Sub_0089DF30(1)).RowCenter;
      Temp := Sub_004A2504(Army.FCorners[1], Army.FCorners[2]);
      Sub_004A3A84(Temp, YVector, Pi / 2);
      Army.FDirection := Temp;
      Sub_0078C3FC(Index, Average);
    end
    else
    begin
      if Enemy then
        Sub_0078B3AC(Index, Average)
      else
      begin
        MinX := 3.4e38;
        for I := 0 to Army.FGroups.Count - 1 do
        begin
          Group := TXGroup(Army.FGroups.Sub_0089DF30(I));
          if Group.RowCenter[0] < MinX then
          begin
            Current := Group;
            MinX := Current.RowCenter[0];
          end;
        end;
        First := Current;
        Point := Current.RowCenter;
        Direction := ZVector;
        BestArea := 3.4e38;
        { PORT: the original reads Next (an uninitialised local) before the first assignment; nil here }
        Next := nil;
        while Next <> First do
        begin
          BestCosine := -1.1;
          Point := Current.RowCenter;
          Farthest := 0;
          for I := 0 to Army.FGroups.Count - 1 do
          begin
            Group := TXGroup(Army.FGroups.Sub_0089DF30(I));
            if Group <> Current then
            begin
              if Sub_0050FD4C(Group.RowCenter, Point) then
                Cosine := 0
              else
                Cosine := Sub_004A3528(Direction, Sub_004A2504(Group.RowCenter, Point));
              if Cosine - BestCosine > -1e-6 then
                if Abs(Cosine - BestCosine) > 1e-6 then
                begin
                  Next := Group;
                  Farthest := Sub_004A31FC(Sub_004A2504(Next.RowCenter, Point));
                  BestCosine := Cosine;
                end
                else if Sub_004A31FC(Sub_004A2504(Group.RowCenter, Point)) > Farthest then
                begin
                  Farthest := Sub_004A31FC(Sub_004A2504(Group.RowCenter, Point));
                  Next := Group;
                end;
            end;
          end;
          if Sub_0050FD4C(Next.RowCenter, Current.RowCenter) then
            Direction := XVector
          else
            Direction := Sub_004A3308(Sub_004A2504(Next.RowCenter, Current.RowCenter));
          MinPoint := Current.RowCenter;
          MinProjection := 0;
          MaxPoint := Next.RowCenter;
          MaxProjection := Sub_004A31FC(Sub_004A2504(Next.RowCenter, Current.RowCenter));
          Farthest := -3.4e38;
          for I := 0 to Army.FGroups.Count - 1 do
          begin
            Group := TXGroup(Army.FGroups.Sub_0089DF30(I));
            Sub_0050E688(Group.RowCenter, Current.RowCenter, Direction, Point);
            SideDistance := Sub_004A59E8(Group.RowCenter, Current.RowCenter, Direction);
            Cosine := Sub_004A29D0(Direction, Sub_004A2504(Point, Current.RowCenter));
            if Cosine > MaxProjection then
            begin
              MaxProjection := Cosine;
              MaxPoint := Point;
            end;
            if Cosine < MinProjection then
            begin
              MinProjection := Cosine;
              MinPoint := Point;
            end;
            if SideDistance > Farthest then
              Farthest := SideDistance;
          end;
          if (MaxProjection - MinProjection) * Farthest < BestArea then
          begin
            BestArea := (MaxProjection - MinProjection) * Farthest;
            Army.FCorners[0] := Sub_004A2338(Current.RowCenter, Sub_004A368C(Direction, MinProjection));
            Army.FCorners[1] := Sub_004A2338(Current.RowCenter, Sub_004A368C(Direction, MaxProjection));
            Temp := Direction;
            Sub_004A3A84(Temp, YVector, -Pi / 2);
            Army.FCorners[2] := Sub_004A2338(Army.FCorners[1], Sub_004A368C(Temp, Farthest));
            Army.FCorners[3] := Sub_004A2504(Army.FCorners[2], Sub_004A368C(Direction, MaxProjection - MinProjection));
            if NotTrue(Sub_004A2A60(Sub_004A2504(Army.FCorners[1], Army.FCorners[0]),
              Sub_004A2504(Army.FCorners[2], Army.FCorners[1]))[1] >= 0) then    { 78C2CF, jae }
            begin
              Temp := Army.FCorners[1];
              Army.FCorners[1] := Army.FCorners[3];
              Army.FCorners[3] := Temp;
            end;
          end;
          Current := Next;
        end;
      end;
      Sub_0078C3FC(Index, Average);
    end;
    Army.FGroups.Clear;
    for I := 0 to Member1030.Count - 1 do
      Army.FGroups.Sub_0089DD90(Member1030.Sub_0089DF30(I));
  end;
  Sub_0078A03C(Index).FCenter := Sub_004A27D0(Sub_0078A03C(Index).FCorners[0], Sub_0078A03C(Index).FCorners[1],
    0.5, 0.5);
end;

{ turns the corners so that the side facing Average comes first and sets the direction }
procedure TXArmies.Sub_0078C3FC(Index: Integer; const Average: TAffineVector);
var
  I, J: Integer;
  Army: TXArmy;
  Dot, BestDot: Single;
  Direction: TAffineVector;
  Corners: TXArmyCorners;
begin
  BestDot := -3.4e38;
  Army := Sub_0078A03C(Index);
  Corners := Army.FCorners;
  for I := 0 to 3 do
  begin
    Direction := Sub_004A2504(Army.FCorners[I], Army.FCorners[(I + 1) mod 4]);
    Sub_004A3A84(Direction, YVector, -Pi / 2);
    if Sub_004A31FC(Direction) > 1e-6 then
    begin
      Sub_004A328C(Direction);
      Dot := Sub_004A29D0(Average, Direction);
      if Dot > BestDot then
      begin
        BestDot := Dot;
        Army.Sub_00789BD0(Direction);
        for J := 0 to 3 do
          Corners[J] := Army.FCorners[(I + J) mod 4];
      end;
    end;
  end;
  Army.Sub_00789BBC(Corners);
end;

function TXArmies.Sub_0078C510(Index: Integer; X, Z: Single): Single;
var
  R: TXArmyCorners;
  I: Integer;
begin
  Result := -1;
  if (Index >= 0) and (Index < Items.Count) then
  begin
    R := Sub_0078A03C(Index).FCorners;
    for I := 0 to 3 do
      R[I][1] := 0;
    Result := Sub_00510190(R, X, Z);
  end;
end;

function TXArmies.Sub_0078C578(Index: Integer; Other: TXPlayer; OtherIndex: Integer): Single;
var
  A, B: TXArmyCorners;
begin
  Result := -1;
  if Other <> nil then
  begin
    if (Index >= 0) and (Index <= Items.Count - 1) and (OtherIndex >= 0) and
      (OtherIndex <= Other.FArmies.Sub_0078A374 - 1) then
    begin
      A := Other.FArmies.Sub_0078A03C(OtherIndex).FCorners;
      B := Sub_0078A03C(Index).FCorners;
      Result := Sub_00510088(A, B);
    end;
  end
  else
    Result := -1;
end;

function TXArmies.Sub_0078C60C(Index, EnemyIndex: Integer): Single;
var
  A, B: TXArmyCorners;
begin
  Result := -1;
  if (Index >= 0) and (Index <= Sub_0078A374 - 1) and (EnemyIndex >= 0) and
    (EnemyIndex <= Player.FEnemyArmies.Sub_0078A374 - 1) then
  begin
    A := Player.FEnemyArmies.Sub_0078A03C(EnemyIndex).FCorners;
    B := Sub_0078A03C(Index).FCorners;
    Result := Sub_00510088(A, B);
  end;
end;

{ distance and direction from army Index (centre) to army OtherIndex of Other (rectangle) }
procedure TXArmies.Sub_0078C694(Index: Integer; Other: TXPlayer; OtherIndex: Integer; var Dist: Single;
  var Dir: TAffineVector);
var
  Tri: TXArmyCorners;
  P, Q, A, B, R: TAffineVector;
  O1, O2: TXArmy;
  I: Integer;
begin
  if Other = nil then Exit;
  O1 := Sub_0078A03C(Index);
  O2 := Other.FArmies.Sub_0078A03C(OtherIndex);
  if (O1 = nil) or (O2 = nil) then Exit;
  Sub_0078B8A8(Index, False);
  Other.FArmies.Sub_0078B8A8(OtherIndex, False);
  Tri := O2.FCorners;
  P := O1.FCenter;
  Q := O2.Sub_00789CDC;
  P[1] := 0;
  Q[1] := 0;
  if Sub_0050EF78(Tri[0], Tri[1], Tri[2], Tri[3], P[0], P[2]) = 1 then
  begin
    Dir := XVector;
    Dist := 0;
    Exit;
  end;
  R[1] := 0;
  Dist := Sub_005103E0(P, Q);
  Dir := Sub_004A2504(Q, P);
  if Sub_0050FD4C(Dir, NullVector) then
    Dir := XVector
  else
    Sub_004A328C(Dir);
  if Sub_00510220(Tri, O1.FCorners) then
  begin
    Dist := 0;
    Exit;
  end;
  for I := 0 to 3 do
  begin
    A := Tri[I];
    B := Tri[(I + 1) mod 4];
    if Sub_0050DFF8(R[0], R[2], A[0], A[2], B[0], B[2], P[0], P[2], Q[0], Q[2]) then
    begin
      Dist := Sub_005103E0(P, R);
      Exit;
    end;
  end;
end;

procedure TXArmies.Sub_0078C888(Index, EnemyIndex: Integer; var Dist: Single; var Dir: TAffineVector);
var
  Tri: TXArmyCorners;
  P, Q, A, B, R: TAffineVector;
  O1, O2: TXArmy;
  I: Integer;
begin
  O1 := Sub_0078A03C(Index);
  O2 := Player.FEnemyArmies.Sub_0078A03C(EnemyIndex);
  if (O1 = nil) or (O2 = nil) then Exit;
  Sub_0078B8A8(Index, True);
  Player.FEnemyArmies.Sub_0078B8A8(EnemyIndex, False);
  Tri := O2.FCorners;
  P := O1.FCenter;
  Q := O2.Sub_00789CDC;
  P[1] := 0;
  Q[1] := 0;
  if Sub_0050EF78(Tri[0], Tri[1], Tri[2], Tri[3], P[0], P[2]) = 1 then
  begin
    Dir := XVector;
    Dist := 0;
    Exit;
  end;
  R[1] := 0;
  Dist := Sub_005103E0(P, Q);
  Dir := Sub_004A2504(Q, P);
  if Sub_0050FD4C(Dir, NullVector) then
    Dir := XVector
  else
    Sub_004A328C(Dir);
  if Sub_00510220(Tri, O1.FCorners) then
  begin
    Dist := 0;
    Exit;
  end;
  for I := 0 to 3 do
  begin
    A := Tri[I];
    B := Tri[(I + 1) mod 4];
    if Sub_0050DFF8(R[0], R[2], A[0], A[2], B[0], B[2], P[0], P[2], Q[0], Q[2]) then
    begin
      Dist := Sub_005103E0(P, R);
      Exit;
    end;
  end;
end;

procedure TXArmies.Sub_0078CA78(Index: Integer; Other: TXPlayer; OtherIndex: Integer; var Dist: Single;
  var Dir: TAffineVector);
var
  Tri: TXArmyCorners;
  P, Q, A, B, R: TAffineVector;
  O1, O2: TXArmy;
  I: Integer;
begin
  if Other = nil then Exit;
  O1 := Sub_0078A03C(Index);
  O2 := Other.FArmies.Sub_0078A03C(OtherIndex);
  if (O1 = nil) or (O2 = nil) then Exit;
  Sub_0078B8A8(Index, False);
  Other.FArmies.Sub_0078B8A8(OtherIndex, False);
  Tri := O2.FCorners;
  P := O1.FField90;
  Q := O2.Sub_00789CDC;
  P[1] := 0;
  Q[1] := 0;
  if Sub_0050EF78(Tri[0], Tri[1], Tri[2], Tri[3], P[0], P[2]) = 1 then
  begin
    Dir := XVector;
    Dist := 0;
    Exit;
  end;
  R[1] := 0;
  Dist := Sub_005103E0(P, Q);
  Dir := Sub_004A2504(Q, P);
  if Sub_0050FD4C(Dir, NullVector) then
    Dir := XVector
  else
    Sub_004A328C(Dir);
  if Sub_00510220(Tri, O1.FCorners) then
  begin
    Dist := 0;
    Exit;
  end;
  for I := 0 to 3 do
  begin
    A := Tri[I];
    B := Tri[(I + 1) mod 4];
    if Sub_0050DFF8(R[0], R[2], A[0], A[2], B[0], B[2], P[0], P[2], Q[0], Q[2]) then
    begin
      Dist := Sub_005103E0(P, R);
      Exit;
    end;
  end;
end;

procedure TXArmies.Sub_0078CC6C(Index, EnemyIndex: Integer; var Dist: Single; var Dir: TAffineVector);
var
  Tri: TXArmyCorners;
  P, Q, A, B, R: TAffineVector;
  O1, O2: TXArmy;
  I: Integer;
begin
  O1 := Sub_0078A03C(Index);
  O2 := Player.FEnemyArmies.Sub_0078A03C(EnemyIndex);
  if (O1 = nil) or (O2 = nil) then Exit;
  Sub_0078B8A8(Index, False);
  Player.FEnemyArmies.Sub_0078B8A8(EnemyIndex, False);
  Tri := O2.FCorners;
  P := O1.FField90;
  Q := O2.Sub_00789CDC;
  P[1] := 0;
  Q[1] := 0;
  if Sub_0050EF78(Tri[0], Tri[1], Tri[2], Tri[3], P[0], P[2]) = 1 then
  begin
    Dir := XVector;
    Dist := 0;
    Exit;
  end;
  R[1] := 0;
  Dist := Sub_005103E0(P, Q);
  Dir := Sub_004A2504(Q, P);
  if Sub_0050FD4C(Dir, NullVector) then
    Dir := XVector
  else
    Sub_004A328C(Dir);
  if Sub_00510220(Tri, O1.FCorners) then
  begin
    Dist := 0;
    Exit;
  end;
  for I := 0 to 3 do
  begin
    A := Tri[I];
    B := Tri[(I + 1) mod 4];
    if Sub_0050DFF8(R[0], R[2], A[0], A[2], B[0], B[2], P[0], P[2], Q[0], Q[2]) then
    begin
      Dist := Sub_005103E0(P, R);
      Exit;
    end;
  end;
end;

function TXArmies.Sub_0078CE5C(Index: Integer; Other: TXPlayer; OtherIndex: Integer): Single;
begin
  Result := -1;
  if (Other <> nil) and (Index >= 0) and (Index <= Items.Count - 1) and (OtherIndex >= 0) and
    (OtherIndex <= Other.FArmies.Sub_0078A374 - 1) then
    Result := Sub_004A3910(Sub_0078A03C(Index).FCenter, Other.FArmies.Sub_0078A03C(OtherIndex).Sub_00789CDC);
end;

function TXArmies.Sub_0078CED4(Index, EnemyIndex: Integer): Single;
begin
  Result := -1;
  if (Index >= 0) and (Index <= Sub_0078A374 - 1) and (EnemyIndex >= 0) and
    (EnemyIndex <= Player.FEnemyArmies.Sub_0078A374 - 1) then
    Result := Sub_004A3910(Sub_0078A03C(Index).FCenter, Player.FEnemyArmies.Sub_0078A03C(EnemyIndex).Sub_00789CDC);
end;

{ quarter of army OtherIndex of Other seen from army Index: 2 front, 0 back, 3 left/right side, 1 the other }
function TXArmies.Sub_0078CF48(Other: TXPlayer; Index, OtherIndex: Integer; Fov: Single): Byte;
var
  G: TXGroup;
  A, B: TXArmy;
  Position, Target, Direction, Back, Side: TAffineVector;
  I: Integer;
begin
  Result := 2;
  A := Sub_0078A03C(Index);
  B := Other.FArmies.Sub_0078A03C(OtherIndex);
  if (A <> nil) and (B <> nil) then
  begin
    Position := NullVector;
    for I := 0 to A.FGroups.Count - 1 do
    begin
      G := TXGroup(A.FGroups.Sub_0089DF30(I));
      G.Sub_007B3C28;
      Sub_004A23F8(Position, G.RowCenter);
    end;
    if A.FGroups.Count > 0 then
      Sub_004A35D4(Position, 1 / A.FGroups.Count);
    Target := NullVector;
    for I := 0 to B.FGroups.Count - 1 do
    begin
      G := TXGroup(B.FGroups.Sub_0089DF30(I));
      G.Sub_007B3C28;
      Sub_004A23F8(Target, G.RowCenter);
    end;
    if B.FGroups.Count > 0 then
      Sub_004A35D4(Target, 1 / B.FGroups.Count);
    Direction := A.FDirection;
    Back := Sub_004A368C(Direction, -1);
    Side := Direction;
    Sub_004A3A84(Side, YVector, Pi / 2);
    if Sub_00510414(Position, Direction, Fov, Target) then
      Result := 2
    else if Sub_00510414(Position, Back, Fov, Target) then
      Result := 0
    else if Sub_004A3528(Side, Sub_004A2504(Target, Position)) >= 0 then
      Result := 3
    else
      Result := 1;
  end;
end;

{ quarter of the group Target seen from army Index }
function TXArmies.Sub_0078D138(Index: Integer; Target: TXGroup; Fov: Single): Byte;
var
  I, N: Integer;
  C, B, D, E, F: TAffineVector;
  U: TXArmy;
  G: TXGroup;
begin
  Result := 0; { PORT: the original leaves the result register undefined when the army does not exist }
  U := Sub_0078A03C(Index);
  if U = nil then Exit;
  C := NullVector;
  for I := 0 to U.FGroups.Count - 1 do
  begin
    G := TXGroup(U.FGroups.Sub_0089DF30(I));
    G.Sub_007B3C28;
    Sub_004A23F8(C, G.RowCenter);
  end;
  N := U.FGroups.Count;
  if N > 0 then
    Sub_004A35D4(C, 1 / N);
  Target.Sub_007B3C28;
  B := Target.FPosition;
  D := U.FDirection;
  E := Sub_004A368C(D, -1);
  F := D;
  Sub_004A3A84(F, YVector, Pi / 2);
  if Sub_00510414(C, D, Fov, B) then
    Result := 2
  else if Sub_00510414(C, E, Fov, B) then
    Result := 0
  else if Sub_004A3528(F, Sub_004A2504(B, C)) >= 0 then
    Result := 3
  else
    Result := 1;
end;

function TXArmies.Sub_0078D2A4(Index, EnemyIndex: Integer; Fov: Single): Byte;
var
  GA, GB: TXArmy;
  C1, C2, D, E, F, V: TAffineVector;
  I: Integer;
  U: TXGroup;
begin
  Result := 0; { PORT: undefined in the original when an army does not exist }
  GA := Sub_0078A03C(Index);
  GB := Player.FEnemyArmies.Sub_0078A03C(EnemyIndex);
  if (GA = nil) or (GB = nil) then Exit;
  C1 := NullVector;
  for I := 0 to GA.FGroups.Count - 1 do
  begin
    U := TXGroup(GA.FGroups.Sub_0089DF30(I));
    U.Sub_007B3C28;
    V := U.RowCenter;
    Sub_004A23F8(C1, V);
  end;
  if GA.FGroups.Count > 0 then
    Sub_004A35D4(C1, 1 / GA.FGroups.Count);
  C2 := NullVector;
  for I := 0 to GB.FGroups.Count - 1 do
  begin
    U := TXGroup(GB.FGroups.Sub_0089DF30(I));
    U.Sub_007B3C28;
    V := U.RowCenter;
    Sub_004A23F8(C2, V);
  end;
  if GB.FGroups.Count > 0 then
    Sub_004A35D4(C2, 1 / GB.FGroups.Count);
  D := GA.FDirection;
  E := Sub_004A368C(D, -1);
  F := D;
  Sub_004A3A84(F, YVector, Pi / 2);
  if Sub_00510414(C1, D, Fov, C2) then
    Result := 2
  else if Sub_00510414(C1, E, Fov, C2) then
    Result := 0
  else
  begin
    V := Sub_004A2504(C2, C1);
    if Sub_004A3528(F, V) >= 0 then
      Result := 3
    else
      Result := 1;
  end;
end;

function TXArmies.Sub_0078D494(Index: Integer; Other: TXPlayer; OtherIndex: Integer): Boolean;
var
  OwnArmy, OtherArmy: TXArmy;
  First, Last: TAffineVector;
begin
  Result := False;
  OwnArmy := Sub_0078A03C(Index);
  OtherArmy := Other.FArmies.Sub_0078A03C(OtherIndex);
  if (OwnArmy <> nil) and (OtherArmy <> nil) then
  begin
    if (OwnArmy.FGroups.Count <> 0) and (OtherArmy.FGroups.Count <> 0) then
    begin
      First := Sub_004A2C00(OwnArmy.FCorners[0], OwnArmy.FCorners[2], 0.5);
      Last := Sub_004A2C00(OtherArmy.FCorners[0], OtherArmy.FCorners[2], 0.5);
      Result := TXGroup(OwnArmy.FGroups.Sub_0089DF30(0)).Sub_007B55D0(First, Last, 0.5);
    end
    else
      Result := False;
  end;
end;

function TXArmies.Sub_0078D52C(Index, EnemyIndex: Integer): Boolean;
var
  OwnArmy, EnemyArmy: TXArmy;
  First, Last: TAffineVector;
begin
  Result := False;
  OwnArmy := Sub_0078A03C(Index);
  EnemyArmy := Player.FEnemyArmies.Sub_0078A03C(EnemyIndex);
  if (OwnArmy <> nil) and (EnemyArmy <> nil) then
  begin
    if (OwnArmy.FGroups.Count > 0) and (EnemyArmy.FGroups.Count > 0) then
    begin
      First := Sub_004A2C00(OwnArmy.FCorners[0], OwnArmy.FCorners[2], 0.5);
      Last := Sub_004A2C00(EnemyArmy.FCorners[0], EnemyArmy.FCorners[2], 0.5);
      Result := TXGroup(OwnArmy.FGroups.Sub_0089DF30(0)).Sub_007B55D0(First, Last, 0.5);
    end
    else
      Result := False;
  end;
end;

procedure TXArmies.Sub_0078D5C8;
var
  I: Integer;
begin
  for I := 0 to Sub_0078A374 - 1 do
    Sub_0078A03C(I).FPreviousCorners := Sub_0078A03C(I).FCorners;
end;

function TXArmies.Sub_0078D610: Boolean;
var
  I, J: Integer;
begin
  Result := False;
  for I := 0 to Sub_0078A374 - 1 do
    for J := I + 1 to Sub_0078A374 - 1 do
      { 78D670 }
      if NotTrue(Sub_00510088(Sub_0078A03C(I).FCorners,
        Sub_0078A03C(J).FCorners) >= Player.FPlayers.FInitialArmyDist) then
      begin
        Result := True;
        Exit;
      end;
end;

function TXArmies.Sub_0078D690: Boolean;
var
  I: Integer;
  PreviousArea, Area, PreviousMax, Max: Single;
  A, B: TAffineVector;
begin
  Result := False;
  for I := 0 to Sub_0078A374 - 1 do
  begin
    A := Sub_004A2504(Sub_0078A03C(I).FPreviousCorners[0], Sub_0078A03C(I).FPreviousCorners[1]);
    B := Sub_004A2504(Sub_0078A03C(I).FPreviousCorners[1], Sub_0078A03C(I).FPreviousCorners[2]);
    PreviousMax := Sub_004A6BEC(Sub_004A31FC(A), Sub_004A31FC(B));
    PreviousArea := Sub_004A31FC(A) * Sub_004A31FC(B);
    A := Sub_004A2504(Sub_0078A03C(I).FCorners[0], Sub_0078A03C(I).FCorners[1]);
    B := Sub_004A2504(Sub_0078A03C(I).FCorners[1], Sub_0078A03C(I).FCorners[2]);
    Max := Sub_004A6BEC(Sub_004A31FC(A), Sub_004A31FC(B));
    Area := Sub_004A31FC(A) * Sub_004A31FC(B);
    if PreviousArea * Spacing < Area then
    begin
      Result := True;
      Break;
    end;
    if PreviousMax * Spacing < Max then
    begin
      Result := True;
      Break;
    end;
  end;
end;

function TXArmies.Sub_0078D808: Boolean;
begin
  if Sub_0078D610 then
  begin
    Result := True;
    Exit;
  end;
  Result := Sub_0078D690;
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TXProgressSection }

constructor TXProgressSection.Create(AParent: TXProgressPartition; AInterval: Integer);
begin
  inherited Create;
  FAccumulator := 0;
  FInterval := AInterval;
  FActors := TPersistentObjectList.Create;
  FActors.OwnsItems := False;
  FParent := AParent;
  FTimes.deltaTime := 0;
  FTimes.newTime := 0;
  FCodeObject := nil;
end;

destructor TXProgressSection.Destroy;
begin
  Sub_0078DBDC;
  FActors.Free;
  inherited Destroy;
end;

function TXProgressSection.Sub_0078D830(Index: Integer): TXGameObject;
begin
  if (Index >= 0) and (Index < FActors.Count) then
    Result := TXGameObject(FActors.List^[Index])
  else
    Result := nil;
end;

function TXProgressSection.Sub_0078D84C: TObject;
begin
  Result := FParent.Sub_0078DF00;
end;

{ the players' "progress max disabled" flag: all actors every update }
function TXProgressSection.Sub_0078D858: Boolean;
begin
  Result := FParent.FOwner.FPlayers.FProgressMaxDisabled;
end;

function TXProgressSection.Sub_0078D868: string;
begin
  if FCodeObject <> nil then
    Result := TDSBaseObject(FCodeObject).FName
  else
    Result := '';
end;

procedure TXProgressSection.Sub_0078D890(const Name: string);
begin
  if Name <> '' then
    FCodeObject := Sub_00705944.Sub_0070E9FC(Name)
  else
    FCodeObject := nil;
end;

{ runs the section's script function with (the partition's owner, @FInterval) }
procedure TXProgressSection.Sub_0078D8D8;
var
  A: array of Pointer;
begin
  if (FCodeObject <> nil) and (TDSBaseObject(FCodeObject).FAddress <> nil) then
  begin
    SetLength(A, 2);
    A[0] := FParent.FOwner;
    A[1] := @FInterval;
    Sub_007059F0(TDSBaseObject(FCodeObject).FAddress, A);
  end;
end;

procedure TXProgressSection.Sub_0078DA14(const ProgressTime: TProgressTimes);
var
  Start, NewInterval, I: Integer;
  Fraction: Single;
  Actor: TXGameObject;
begin
  if FInterval <= 0 then Exit;
  FAccumulator := FAccumulator +
    TXDateTimeManager(Sub_0078D84C).GetCurrentIntervalFactor * (ProgressTime.deltaTime * 1000) / FInterval;
  FTimes.newTime := ProgressTime.newTime;
  FTimes.deltaTime := FTimes.deltaTime + ProgressTime.deltaTime;
  if (FAccumulator > 1) or (FWorkCount > 0) then
  begin
    if (FWorkCount = 0) or (FWorkCount > FActors.Count) then
      FWorkCount := FActors.Count;
    if SyncGuardOn[sgEvenSteps] and (FInterval >= 100) then  { PORT: units and peasants }
      Start := Sub_004A6D18(0, FWorkCount - SyncSectionMax(FParent.FSectionLimit, FActors.Count,
        TXDateTimeManager(Sub_0078D84C).GetCurrentIntervalFactor * ProgressTime.deltaTime))
    else
    Start := Sub_004A6D18(0, FWorkCount - FParent.FSectionLimit);
    if Sub_0078D858 then
    begin
      Start := 0;
      FWorkCount := FActors.Count;
    end;
    Fraction := Sub_004A69FC(FAccumulator);
    Sub_004A698C(FAccumulator); { result unused, as in the original }
    if FParent.FReassigning then
    begin
      for I := FWorkCount - 1 downto Start do
      begin
        Actor := TXGameObject(FActors.List^[I]);
        NewInterval := FParent.Sub_0078DCF8(Actor);
        if NewInterval <> FInterval then
        begin
          Sub_0078DC04(I);
          FParent.Sub_0078DD20(NewInterval).Sub_0078DBA8(Actor);
        end;
        Actor.Sub_007C4CC8(FTimes);
      end;
      if Start = 0 then
        FParent.FReassigning := False;
    end
    else
      for I := FWorkCount - 1 downto Start do
        TXGameObject(FActors.List^[I]).Sub_007C4CC8(FTimes);
    if FAccumulator > 1 then
      FAccumulator := Fraction;
    FWorkCount := Start;
    if FWorkCount = 0 then
    begin
      FTimes.deltaTime := 0;
      if FActors.Count > 0 then
        Sub_0078D8D8;
    end;
  end;
end;

procedure TXProgressSection.Sub_0078DBA8(Actor: TXGameObject);
begin
  if Actor.FField0651 <> nil then
    TXProgressSection(Actor.FField0651).Sub_0078DC24(Actor);
  FActors.Sub_0089DD90(Actor);
  Actor.FField0651 := Self;
end;

function TXProgressSection.Sub_0078DBD4: Integer;
begin
  Result := FActors.Count;
end;

procedure TXProgressSection.Sub_0078DBDC;
var
  I: Integer;
begin
  for I := Sub_0078DBD4 - 1 downto 0 do
    Sub_0078DC04(I);
end;

procedure TXProgressSection.Sub_0078DC04(Index: Integer);
begin
  TXGameObject(FActors.List^[Index]).FField0651 := nil;
  FActors.Sub_0089DE54(Index);
end;

procedure TXProgressSection.Sub_0078DC24(Actor: TXGameObject);
begin
  FActors.Sub_0089E038(Actor);
  Actor.FField0651 := nil;
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TXProgressPartition }

constructor TXProgressPartition.Create(AOwner: TXPlayer);
begin
  inherited Create;
  FSections := TPersistentObjectList.Create;
  FSections.OwnsItems := False;
  FActors := TPersistentObjectList.Create;
  FActors.OwnsItems := False;
  FOwner := AOwner;
  FReassigning := True;
  FRefreshEnabled := True;
  FRefreshInterval := 60000;
  FAccumulator := 0;
  FSectionNames := nil;
  FSectionLimit := ProgressSectionMax;
end;

destructor TXProgressPartition.Destroy;
begin
  Sub_0078DD60;
  FSections.Free;
  FActors.Free;
  inherited Destroy;
end;

function TXProgressPartition.Sub_0078DC3C(Index: Integer): TXGameObject;
begin
  if (Index >= 0) and (Index < FActors.Count) then
    Result := TXGameObject(FActors.List^[Index])
  else
    Result := nil;
end;

function TXProgressPartition.Sub_0078DC58(const Name: string): TXGameObject;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to FActors.Count - 1 do
    if SameText(TXGameObject(FActors.List^[I]).Sub_007C7D48, Name) then
    begin
      Result := TXGameObject(FActors.List^[I]);
      Break;
    end;
end;

{ progress interval of an actor from its main property: enabled and (mode 1, or mode 2 and dynamic) }
function TXProgressPartition.Sub_0078DCF8(Actor: TXGameObject): Integer;
var
  M: TXStateMachineProperty;
begin
  M := Actor.FObjectData.FStateMachineProperty;
  if M.FEnabled and ((Ord(M.FProgressOption) = 1) or ((Ord(M.FProgressOption) = 2) and M.FActive)) then
    Result := M.FInterval
  else
    Result := 0;
end;

function TXProgressPartition.Sub_0078DD20(Interval: Integer): TXProgressSection;
begin
  Result := Sub_0078DE24(Interval);
  if Result = nil then
    Result := Sub_0078DEB0(Interval);
end;

{ index of the section of Interval, appended when missing (the native routine returns the register left by the
  callees: the index found, or the index of the appended section) }
function TXProgressPartition.Sub_0078DD40(Interval: Integer): Integer;
begin
  Result := Sub_0078DE6C(Interval);
  if Result = -1 then
    Result := Sub_0078DED4(Interval);
end;

procedure TXProgressPartition.Sub_0078DD60;
var
  I: Integer;
begin
  for I := FSections.Count - 1 downto 0 do
    Sub_0078DDCC(I);
  FActors.Clear;
  if FSectionNames <> nil then
    FreeAndNil(FSectionNames);
end;

procedure TXProgressPartition.Sub_0078DD98;
var
  I: Integer;
begin
  for I := FSections.Count - 1 downto 0 do
    if Sub_0078DDFC(I).Sub_0078DBD4 = 0 then
      Sub_0078DDCC(I);
end;

procedure TXProgressPartition.Sub_0078DDCC(Index: Integer);
var
  S: TXProgressSection;
begin
  S := Sub_0078DDFC(Index);
  if S = nil then Exit;
  FSections.Sub_0089DE54(Index);
  S.Free;
end;

function TXProgressPartition.Sub_0078DDFC(Index: Integer): TXProgressSection;
begin
  if (Index >= 0) and (Index < Sub_0078DEF8) then
    Result := TXProgressSection(FSections.List^[Index])
  else
    Result := nil;
end;

function TXProgressPartition.Sub_0078DE24(Interval: Integer): TXProgressSection;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Sub_0078DEF8 - 1 do
    if Sub_0078DDFC(I).FInterval = Interval then
    begin
      Result := Sub_0078DDFC(I);
      Break;
    end;
end;

function TXProgressPartition.Sub_0078DE6C(Interval: Integer): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to Sub_0078DEF8 - 1 do
    if Sub_0078DDFC(I).FInterval = Interval then
    begin
      Result := I;
      Break;
    end;
end;

function TXProgressPartition.Sub_0078DEB0(Interval: Integer): TXProgressSection;
begin
  Result := TXProgressSection.Create(Self, Interval);
  FSections.Sub_0089DD90(Result);
end;

function TXProgressPartition.Sub_0078DED4(Interval: Integer): Integer;
begin
  Result := FSections.Sub_0089DD90(TXProgressSection.Create(Self, Interval));
end;

function TXProgressPartition.Sub_0078DEF8: Integer;
begin
  Result := FSections.Count;
end;

{ the date/time manager of the project }
function TXProgressPartition.Sub_0078DF00: TObject;
begin
  Result := FOwner.Sub_0078E3DC;
end;

procedure TXProgressPartition.Sub_0078DFD4(const ProgressTime: TProgressTimes);
var
  I: Integer;
begin
  if FRefreshEnabled then
  begin
    if FRefreshInterval <= 0 then Exit;
    FAccumulator := FAccumulator +
      TXDateTimeManager(Sub_0078DF00).GetCurrentIntervalFactor * (ProgressTime.deltaTime * 1000) / FRefreshInterval;
    if FAccumulator > 1 then
    begin
      Sub_0078DD98;
      FAccumulator := 0;
    end;
  end;
  for I := Sub_0078DEF8 - 1 downto 0 do
    Sub_0078DDFC(I).Sub_0078DA14(ProgressTime);
end;

procedure TXProgressPartition.Sub_0078E054(Actor: TXGameObject);
begin
  if (Actor.FOwnerPlayer <> FOwner) and (Actor.FOwnerPlayer <> nil) then
    TXPlayer(Actor.FOwnerPlayer).FProgress.Sub_0078E14C(Actor);
  Sub_0078DD20(Sub_0078DCF8(Actor)).Sub_0078DBA8(Actor);
  if FActors.Sub_0089DF38(Actor) = -1 then
    FActors.Sub_0089DD90(Actor);
end;

procedure TXProgressPartition.Sub_0078E0A8(Actor: TXGameObject);
var
  T: Integer;
begin
  if (Actor.FOwnerPlayer <> FOwner) and (Actor.FOwnerPlayer <> nil) then
    TXPlayer(Actor.FOwnerPlayer).FProgress.Sub_0078E14C(Actor);
  T := Sub_0078DCF8(Actor);
  Sub_0078DD20(T).Sub_0078DBA8(Actor);
  if FActors.Sub_0089DF38(Actor) = -1 then
    FActors.Sub_0089DD90(Actor);
end;

function TXProgressPartition.Sub_0078E100: Integer;
begin
  Result := FActors.Count;
end;

function TXProgressPartition.Sub_0078E108(Actor: TXGameObject): Integer;
begin
  Result := FActors.Sub_0089DF38(Actor);
end;

procedure TXProgressPartition.Sub_0078E114(Index: Integer);
var
  P: TXGameObject;
begin
  if (Index >= 0) and (Index < FActors.Count) then
  begin
    P := TXGameObject(FActors.List^[Index]);
    if P.FField0651 <> nil then
      TXProgressSection(P.FField0651).Sub_0078DC24(P);
    FActors.Sub_0089DE54(Index);
  end;
end;

procedure TXProgressPartition.Sub_0078E14C(Actor: TXGameObject);
var
  I: Integer;
begin
  I := Sub_0078E108(Actor);
  if I >= 0 then
    Sub_0078E114(I);
end;

{ keeps the names of the sections' code objects (before the scripts are reloaded) }
procedure TXProgressPartition.Sub_0078E168;
var
  I: Integer;
begin
  if FSectionNames = nil then
    FSectionNames := TStringList.Create;
  FSectionNames.Clear;
  FSectionNames.Capacity := FSections.Count;
  for I := 0 to FSections.Count - 1 do
    FSectionNames.Add(TXProgressSection(FSections.List^[I]).Sub_0078D868);
end;

{ finds the sections' code objects again by the kept names }
procedure TXProgressPartition.Sub_0078E1FC;
var
  I: Integer;
begin
  if (FSectionNames <> nil) and (FSectionNames.Count = FSections.Count) then
    for I := 0 to FSections.Count - 1 do
      if FSectionNames[I] <> '' then
        TXProgressSection(FSections.List^[I]).Sub_0078D890(FSectionNames[I]);
  if FSectionNames <> nil then
    FreeAndNil(FSectionNames);
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TXPlayer }

constructor TXPlayer.Create(AOwner: TXPlayers);
var
  Races: TCollection;
begin
  inherited Create;
  FGlobalBeforeSaveState := 'OnBeforeSave';
  FGlobalAfterLoadState := 'OnAfterLoad';
  FGroupsBeforeSaveState := 'OnBeforeSave';
  FGroupsAfterLoadState := 'OnAfterLoad';
  FStretchGroups := TXStretchGroupCollection.Create(Self);
  FPlayers := AOwner;
  FStateMachine := TXStateMachine.Create;
  FGroupStateMachine := TXStateMachine.Create;
  FGlobalStateMachineEnabled := False;
  FGroupsEnabled := False;
  FStateMachineInterval := 500;
  FGroupsInterval := 500;
  Races := FPlayers.Sub_0078F8BC;
  if Races <> nil then
    if Races.Count > 0 then
      Sub_0078E320(TXRaces(FPlayers.Sub_0078F8BC).Sub_00572DDC(0));
  FName := 'Player' + IntToStr(FPlayers.Sub_0078FFF4);
  FFriends := TPersistentObjectList.Create;
  FFriends.OwnsItems := False;
  FEnemies := TPersistentObjectList.Create;
  FEnemies.OwnsItems := False;
  FProgress := TXProgressPartition.Create(Self);
  FControlMode := 2;
  FEnabled := True;
  FGroups := TXGroups.Create(Self);
  Sub_0078E448(FPlayers.FField38);
  Sub_0078E450(FPlayers.FField39);
  Sub_0078E458(FPlayers.FField3C);
  FRandSeed := Sub_004A6A5C(OC3Random.Random * 1024 * 1024);
  Sub_0078EE74;
  FArmies := TXArmies.Create;
  FArmies.Player := Self;
  FEnemyArmies := TXArmies.Create;
  FEnemyArmies.Player := Self;
  FField70 := True;
  FDelayedObjects := TPersistentObjectList.Create;
  FDelayedObjects.OwnsItems := False;
  FDelayedGroups := TPersistentObjectList.Create;
  FDelayedGroups.OwnsItems := False;
  FProgressOnLan := False;
  FProgressOnEdit := False;
  FProgressOnce := True;
end;

destructor TXPlayer.Destroy;
begin
  FDelayedGroups.Clear;
  FDelayedObjects.Clear;
  Sub_0078EDBC;
  FArmies.Free;
  FEnemyArmies.Free;
  FGroups.Free;
  FFriends.Free;
  FEnemies.Free;
  FProgress.Free;
  FStateMachine.Free;
  FGroupStateMachine.Free;
  FStretchGroups.Free;
  FDelayedObjects.Free;
  FDelayedGroups.Free;
  inherited Destroy;
end;

function TXPlayer.Sub_0078E2B0: Integer;
begin
  Result := FPlayers.Sub_0078FEC0(Self);
end;

function TXPlayer.Sub_0078E2BC: Single;
begin
  Result := FRandSeed / 233280;
end;

function TXPlayer.Sub_0078E2D4: TObject;
begin
  Result := FPlayers.Sub_0078F8C8;
end;

function TXPlayer.Sub_0078E2E0: TObject;
begin
  Result := FPlayers.Sub_0078F8BC;
end;

{ the game mode of the project (0 none, 1 edit, 2 run: Sub_00789B54) }
function TXPlayer.Sub_0078E2EC: Byte;
begin
  Result := Byte(TXProject(FPlayers.FProject).FMode);
end;

function TXPlayer.Sub_0078E2F8: Boolean;
begin
  if (Sub_0078E3DC <> nil) and (Sub_0078E3D0 <> nil) and (FRace <> nil) then
    Result := FEnabled
  else
    Result := False;
end;

procedure TXPlayer.Sub_0078E320(Value: TObject);
begin
  if (Value = FRace) or (Value = nil) then Exit;
  FRace := Value;
  Sub_0078E470(TXRace(FRace).FGlobalStateMachine);
  Sub_0078E484(TXRace(FRace).FGroupsStateMachine);
  FGlobalStateMachineEnabled := TXRace(FRace).FGlobalStateMachineEnabled;
  FGroupsEnabled := TXRace(FRace).FGroupsStateMachineEnabled;
  Sub_0078E498(TXRace(FRace).FGlobalStateMachineInterval);
  Sub_0078E4A0(TXRace(FRace).FGroupsStateMachineInterval);
  FStateMachineAccumulator := 0;
  FField40 := 0;
end;

function TXPlayer.Sub_0078E380(Index: Integer): TXPlayer;
begin
  if (Index >= 0) and (Index < Sub_0078EB70) then
    Result := TXPlayer(FFriends.Sub_0089DF30(Index))
  else
    Result := nil;
end;

function TXPlayer.Sub_0078E3A8(Index: Integer): TXPlayer;
begin
  if (Index >= 0) and (Index < Sub_0078EBD0) then
    Result := TXPlayer(FEnemies.Sub_0089DF30(Index))
  else
    Result := nil;
end;

function TXPlayer.Sub_0078E3D0: TObject;
begin
  Result := FPlayers.Sub_0078F898;
end;

function TXPlayer.Sub_0078E3DC: TObject;
begin
  Result := FPlayers.Sub_0078F8B0;
end;

function TXPlayer.Sub_0078E3E8(Index: Integer): TXGameObject;
begin
  Result := FProgress.Sub_0078DC3C(Index);
end;

function TXPlayer.Sub_0078E3F4(const Name: string): TXGameObject;
begin
  Result := FProgress.Sub_0078DC58(Name);
end;

procedure TXPlayer.Sub_0078E444(Value: Byte);
begin
  FControlMode := Value;
end;

procedure TXPlayer.Sub_0078E448(Value: Boolean);
begin
  FProgress.FReassigning := Value;
end;

procedure TXPlayer.Sub_0078E450(Value: Boolean);
begin
  FProgress.FRefreshEnabled := Value;
end;

procedure TXPlayer.Sub_0078E458(Value: Integer);
begin
  FProgress.FRefreshInterval := Value;
end;

function TXPlayer.Sub_0078E460: Boolean;
begin
  Result := FProgress.FRefreshEnabled;
end;

function TXPlayer.Sub_0078E468: Integer;
begin
  Result := FProgress.FRefreshInterval;
end;

procedure TXPlayer.Sub_0078E470(Value: TXStateMachine);
begin
  FStateMachine.Sub_00863EB8(Value);
  FStateMachine.FField0842 := Self;
end;

procedure TXPlayer.Sub_0078E484(Value: TXStateMachine);
begin
  FGroupStateMachine.Sub_00863EB8(Value);
  FGroupStateMachine.FField0842 := Self;
end;

procedure TXPlayer.Sub_0078E498(Value: Integer);
begin
  if Value > 0 then
    FStateMachineInterval := Value;
end;

procedure TXPlayer.Sub_0078E4A0(Value: Integer);
begin
  if Value > 0 then
    FGroupsInterval := Value;
end;

function TXPlayer.Sub_0078E4A8: TObject;
begin
  Result := TXScenarioList(FPlayers.FScenarios).Sub_007A4B94;
end;

function TXPlayer.Sub_0078E4B4: Byte;
begin
  Result := TXScenarioList(FPlayers.FScenarios).Sub_007A4C1C;
end;

{ progress from the progress thread: delayed states, then the partition }
procedure TXPlayer.Sub_0078E7E4(const ProgressTime: TProgressTimes);
begin
  if Sub_0078E2F8 and (FControlMode <> 0) and (Sub_0078E2EC <> 0) then
  begin
    Sub_0078E954(ProgressTime);
    FProgress.Sub_0078DFD4(ProgressTime);
    Exit;
  end;
  if Sub_0078E2F8 and (Sub_0078E2EC <> 0) then
    Sub_0078E954(ProgressTime);
end;

{ synchronized part of the threaded progress: the global state machine and the groups }
procedure TXPlayer.Sub_0078E840(const ProgressTime: TProgressTimes);
begin
  if Sub_0078E2F8 and (FControlMode <> 0) and (Sub_0078E2EC <> 0) and
    (TXRecordManager(TXProject(FPlayers.FProject).FRecordManager).Sub_007323EC or FProgressOnLan) and
    ((Sub_0078E2EC <> 1) or FProgressOnEdit) and ((FControlMode = 1) or (FControlMode = 2)) then
  begin
    Sub_0078EAA0(ProgressTime);
    Sub_0078EB28(ProgressTime);
  end;
end;

procedure TXPlayer.Sub_0078E8B0(const ProgressTime: TProgressTimes);
begin
  if Sub_0078E2F8 and (FControlMode <> 0) and (Sub_0078E2EC <> 0) then
  begin
    if (TXRecordManager(TXProject(FPlayers.FProject).FRecordManager).Sub_007323EC or FProgressOnLan) and
      ((Sub_0078E2EC <> 1) or FProgressOnEdit) and ((FControlMode = 1) or (FControlMode = 2)) then
    begin
      Sub_0078EAA0(ProgressTime);
      Sub_0078EB28(ProgressTime);
    end;
    Sub_0078E954(ProgressTime);
    FProgress.Sub_0078DFD4(ProgressTime);
  end
  else if Sub_0078E2F8 and (Sub_0078E2EC <> 0) then
    Sub_0078E954(ProgressTime);
end;

{ counts down the delayed states of game objects (+$178 time, +$17C state + 1) and groups (+$1A4, +$1A8) }
procedure TXPlayer.Sub_0078E954(const ProgressTime: TProgressTimes);
var
  D: Single;
  I, N: Integer;
  O1: TXGameObject;
  O2: TXGroup;
begin
  D := TXDateTimeManager(Sub_0078E3DC).GetCurrentIntervalFactor * ProgressTime.deltaTime;
  for I := FDelayedObjects.Count - 1 downto 0 do
  begin
    O1 := TXGameObject(FDelayedObjects.List^[I]);
    O1.FField0743 := O1.FField0743 - D;
    if O1.FField0743 <= 0 then
    begin
      FDelayedObjects.Sub_0089DEC0(I, FDelayedObjects.Count - 1);
      FDelayedObjects.Sub_0089E560;
      N := O1.FField0746;
      if N > 0 then
      begin
        O1.FField0746 := 0;
        O1.FField0743 := -1;
        O1.Sub_007CA4F8(N - 1);
      end
      else
      begin
        O1.FField0746 := 0;
        O1.FField0743 := -1;
      end;
    end;
  end;
  for I := FDelayedGroups.Count - 1 downto 0 do
  begin
    O2 := TXGroup(FDelayedGroups.List^[I]);
    O2.FDirectDelayExecuteTime := O2.FDirectDelayExecuteTime - D;
    if O2.FDirectDelayExecuteTime <= 0 then
    begin
      FDelayedGroups.Sub_0089DEC0(I, FDelayedGroups.Count - 1);
      FDelayedGroups.Sub_0089E560;
      N := O2.FDirectDelayExecuteState;
      if N >= 0 then
      begin
        O2.FDirectDelayExecuteState := -1;
        O2.FDirectDelayExecuteTime := -1;
        O2.Sub_007B2004(N);
      end
      else
      begin
        O2.FDirectDelayExecuteState := -1;
        O2.FDirectDelayExecuteTime := -1;
      end;
    end;
  end;
end;

{ global state machine ticks (once per tick when FProgressOnce) }
procedure TXPlayer.Sub_0078EAA0(const ProgressTime: TProgressTimes);
var
  R: Single;
  N: Integer;
begin
  if not FGlobalStateMachineEnabled then Exit;
  FStateMachineAccumulator := FStateMachineAccumulator +
    TXDateTimeManager(Sub_0078E3DC).GetCurrentIntervalFactor * (ProgressTime.deltaTime * 1000) /
    FStateMachineInterval;
  if FStateMachineAccumulator > 1 then
  begin
    R := Sub_004A69FC(FStateMachineAccumulator);
    if FProgressOnce then
      N := 1
    else
      N := Sub_004A698C(FStateMachineAccumulator);
    while N > 0 do
    begin
      Dec(N);
      FStateMachine.FField0842 := Self;
      FStateMachine.Sub_00863984;
    end;
    FStateMachineAccumulator := R;
  end;
end;

procedure TXPlayer.Sub_0078EB28(const ProgressTime: TProgressTimes);
begin
  if FGroupsEnabled then
    TXGroups(FGroups).ExecuteTick(ProgressTime.deltaTime); { PORT: the native routine receives the address of ProgressTime }
end;

procedure TXPlayer.Sub_0078EB38;
begin
  FFriends.Clear;
end;

procedure TXPlayer.Sub_0078EB44(Value: TXPlayer);
begin
  if not Sub_0078EB78(Value) then
    FFriends.Sub_0089DD90(Value);
end;

procedure TXPlayer.Sub_0078EB64(Value: TXPlayer);
begin
  FFriends.Sub_0089E038(Value);
end;

function TXPlayer.Sub_0078EB70: Integer;
begin
  Result := FFriends.Count;
end;

function TXPlayer.Sub_0078EB78(Value: TXPlayer): Boolean;
begin
  Result := FFriends.Sub_0089DF38(Value) >= 0;
end;

procedure TXPlayer.Sub_0078EB98;
begin
  FEnemies.Clear;
end;

procedure TXPlayer.Sub_0078EBA4(Value: TXPlayer);
begin
  if not Sub_0078EBD8(Value) then
    FEnemies.Sub_0089DD90(Value);
end;

procedure TXPlayer.Sub_0078EBC4(Value: TXPlayer);
begin
  FEnemies.Sub_0089E038(Value);
end;

function TXPlayer.Sub_0078EBD0: Integer;
begin
  Result := FEnemies.Count;
end;

function TXPlayer.Sub_0078EBD8(Value: TXPlayer): Boolean;
begin
  Result := FEnemies.Sub_0089DF38(Value) >= 0;
end;

{ neither enemy nor friend }
function TXPlayer.Sub_0078EBF8(Value: TXPlayer): Boolean;
begin
  Result := (FEnemies.Sub_0089DF38(Value) = -1) and (FFriends.Sub_0089DF38(Value) = -1);
end;

procedure TXPlayer.Sub_0078EC24(Actor: TXGameObject);
begin
  FProgress.Sub_0078E054(Actor);
end;

procedure TXPlayer.Sub_0078EC30(Actor: TXGameObject);
begin
  FProgress.Sub_0078E0A8(Actor);
end;

{ creates a game object of the race's object collection RaceName, kind BaseName }
function TXPlayer.Sub_0078EC3C(const RaceName, BaseName: string; const Position: TAffineVector;
  A1, A2, A3, A4, A5, A6, A7: Integer): TXGameObject;
var
  Pos: TAffineVector;
  Race: TObject;
  Objects: TObject;
  Item: TXObjectItem;
begin
  Pos := Position;
  Result := nil;
  if Sub_0078E3D0 = nil then Exit;
  if Sub_0078E2E0 = nil then Exit;
  Race := TXRaces(Sub_0078E2E0).Sub_00572DF0(RaceName);
  if Race <> nil then
    Objects := TXRace(Race).FObjectCollection
  else
    Objects := nil;
  if Objects = nil then Exit;
  Item := TXObjectCollection(Objects).Sub_00573F58(BaseName);
  if Item = nil then Exit;
  Result := TXGameObject(TXSpacePartition(Sub_0078E3D0).Sub_004C9EE4(TXGameObject)); { VMT +$6C AddNewChild }
  Result.Sub_007C76B8(Item.GetLODActor);
  Result.Sub_007C7300(Self);
  { the seven values are the property arguments of 0x7C6E28 (pushed before 0x573AD8 GetProperties) }
  Result.Sub_007C6E28(Item.GetProperties, Pos, TXBaseProperty(Pointer(PtrInt(A1))),
    TXBaseProperty(Pointer(PtrInt(A2))), TXBaseProperty(Pointer(PtrInt(A3))), TXBaseProperty(Pointer(PtrInt(A4))),
    TXBaseProperty(Pointer(PtrInt(A5))), TXBaseProperty(Pointer(PtrInt(A6))), TXBaseProperty(Pointer(PtrInt(A7))));
  Sub_0078EC30(Result);
end;

procedure TXPlayer.Sub_0078ED10(Actor: TXGameObject; NewOwner: TXPlayer);
begin
  Sub_0078ED30(Actor);
  Actor.FOwnerPlayer := NewOwner;
  NewOwner.Sub_0078EC30(Actor);
end;

{ removes a game object from its group, the picked lists, the progress and the delayed list }
procedure TXPlayer.Sub_0078ED30(Actor: TXGameObject);
var
  P: TXProject;
begin
  if Actor = nil then Exit;
  if Actor.FGroup <> nil then
    TXGroup(Actor.FGroup).Sub_007B1ED0(Actor);
  P := TXProject(FPlayers.FProject);
  if P.FGameManager <> nil then
    TXGameManager(P.FGameManager).FPickedObjects.Sub_0075E054(Actor);       { VMT +8 }
  if P.FEditManager <> nil then
    TXPickedObjects(TXEditManager(P.FEditManager).FPickedObjects).Sub_0075E054(Actor); { +$164, VMT +8 }
  FProgress.Sub_0078E14C(Actor);
  if Actor.FField0743 > 0 then
    FDelayedObjects.Sub_0089E038(Actor);
end;

procedure TXPlayer.Sub_0078EDAC(Actor: TXGameObject);
begin
  if Actor <> nil then
    Actor.Free;
end;

procedure TXPlayer.Sub_0078EDBC;
var
  I: Integer;
begin
  for I := FProgress.Sub_0078E100 - 1 downto 0 do
    Sub_0078EDAC(Sub_0078E3E8(I));
end;

function TXPlayer.Sub_0078EDEC: Integer;
begin
  Result := FProgress.Sub_0078E100;
end;

function TXPlayer.Sub_0078EDF8(Actor: TXGameObject): Integer;
begin
  Result := FProgress.Sub_0078E108(Actor);
end;

function TXPlayer.Sub_0078EE04: TXGroup;
begin
  Result := TXGroups(FGroups).AddGroup;
  Result.Sub_007B15D8(FGroupStateMachine);
end;

{ the player's own generator: seed := (seed * 9301 + 49297) mod 233280 (64-bit) }
function TXPlayer.Sub_0078EE24: Single;
begin
  FRandSeed := LongInt((Int64(FRandSeed) * 9301 + 49297) mod 233280);
  Result := FRandSeed / 233280;
end;

{ throws the two dice (1..6) }
procedure TXPlayer.Sub_0078EE74;
const
  C5999: Extended = 5.999;
begin
  FFirstCube := Sub_004A698C(Sub_0078EE24 * C5999) + 1;
  FSecondCube := Sub_004A698C(Sub_0078EE24 * C5999) + 1;
end;

procedure TXPlayer.Sub_0078EEC4(const FileName: string; B: Integer);
var
  S: TStream;
begin
  S := Sub_004C32FC(FileName, $FFFF, False);
  try
    Sub_0078F2F0(S);
  finally
    S.Free;
  end;
end;

procedure TXPlayer.Sub_0078EF14(const FileName: string; B: Integer);
var
  S: TStream;
begin
  if not Sub_004C3618(FileName) then Exit;
  S := Sub_004C32FC(FileName, $20, False);
  try
    Sub_0078EF74(S);
  finally
    S.Free;
  end;
end;

procedure TXPlayer.Sub_0078EF74(Stream: TStream);
var
  N, I: LongInt;
  RaceName, ClassName_, ObjectName: string;
  Position: TAffineVector;
  Race: TObject;
  Obj: TXGameObject;
begin
  if Stream = nil then Exit;
  Sub_0078EDBC;
  if not Sub_00846C40(Stream, 'PlayerBegin') then Exit;
  RaceName := Sub_00846A44(Stream);
  Race := TXRaces(FPlayers.Sub_0078F8BC).Sub_00572DF0(RaceName);
  if Race <> nil then
    Sub_0078E320(Race);
  FName := Sub_00846A44(Stream);
  Stream.Read(G_008FA5C0, 1);
  Stream.Read(FProgressOnce, 1);
  Stream.Read(FProgressOnEdit, 1);
  Stream.Read(FProgressOnLan, 1);
  Stream.Read(N, 4);
  Stream.Read(N, 4);
  Stream.Read(FControlMode, 1);
  Stream.Read(FField20, 4);
  FStateMachine.Sub_00863780(Stream);
  FStateMachine.FField0842 := Self;
  FGroupStateMachine.Sub_00863780(Stream);
  FGroupStateMachine.FField0842 := Self;
  Stream.Read(FGlobalStateMachineEnabled, 1);
  Stream.Read(FGroupsEnabled, 1);
  Stream.Read(FStateMachineInterval, 4);
  Stream.Read(FGroupsInterval, 4);
  Stream.Read(FStateMachineAccumulator, 4);
  Stream.Read(FField40, 4);
  Stream.Read(N, 4);
  FProgress.FActors.Sub_0089E0C8(N);
  for I := 0 to N - 1 do
  begin
    if not Sub_00846C40(Stream, 'GameObjectBegin') then Exit;
    ClassName_ := Sub_00846A44(Stream);
    ObjectName := Sub_00846A44(Stream);
    Stream.Read(Position, 12);
    Obj := Sub_0078EC3C(ClassName_, ObjectName, Position, 0, 0, 0, 0, 0, 0, 0);
    if Obj <> nil then
      Obj.Sub_007C81A4(Stream);
    if not Sub_00846C40(Stream, 'GameObjectEnd') then Exit;
  end;
  TXGroups(FGroups).Load(Stream, Byte(G_008FA5C0));
  Stream.Read(FEnabled, 1);
  Stream.Read(FRandSeed, 4);
  Stream.Seek(Int64(4), soCurrent);
  Stream.Read(FFirstCube, 4);
  Stream.Read(FSecondCube, 4);
  FGlobalBeforeSaveState := Sub_00846A44(Stream);
  FGlobalAfterLoadState := Sub_00846A44(Stream);
  FGroupsBeforeSaveState := Sub_00846A44(Stream);
  FGroupsAfterLoadState := Sub_00846A44(Stream);
  Stream.Seek(Int64(16), soCurrent);
  FArmies.Sub_0078A16C(Stream);
  Sub_00846C40(Stream, 'PlayerEnd');
end;

procedure TXPlayer.Sub_0078F2F0(Stream: TStream);
var
  N, Count: LongInt;
  X, Y, Z: Single;
begin
  if Stream = nil then Exit;
  Sub_00846A88(Stream, 'PlayerBegin');
  Sub_00846A88(Stream, TXRace(FRace).FName);
  Sub_00846A88(Stream, FName);
  Stream.Write(G_008FA5C0, 1);
  Stream.Write(FProgressOnce, 1);
  Stream.Write(FProgressOnEdit, 1);
  Stream.Write(FProgressOnLan, 1);
  N := Sub_0078EB70;
  Stream.Write(N, 4);
  N := Sub_0078EBD0;
  Stream.Write(N, 4);
  Stream.Write(FControlMode, 1);
  Stream.Write(FField20, 4);
  FStateMachine.Sub_00863620(Stream);
  FGroupStateMachine.Sub_00863620(Stream);
  Stream.Write(FGlobalStateMachineEnabled, 1);
  Stream.Write(FGroupsEnabled, 1);
  Stream.Write(FStateMachineInterval, 4);
  Stream.Write(FGroupsInterval, 4);
  Stream.Write(FStateMachineAccumulator, 4);
  Stream.Write(FField40, 4);
  Count := Sub_0078EDEC;
  Stream.Write(Count, 4);
  for N := 0 to Count - 1 do
  begin
    Sub_00846A88(Stream, 'GameObjectBegin');
    Sub_00846A88(Stream, Sub_0078E3E8(N).Sub_007C7DF4);
    Sub_00846A88(Stream, Sub_0078E3E8(N).Sub_007C7DB8);
    X := Sub_0078E3E8(N).Position.X;
    Y := Sub_0078E3E8(N).Position.Y;
    Z := Sub_0078E3E8(N).Position.Z;
    Stream.Write(X, 4);
    Stream.Write(Y, 4);
    Stream.Write(Z, 4);
    Sub_0078E3E8(N).Sub_007C965C(Stream);
    Sub_00846A88(Stream, 'GameObjectEnd');
  end;
  TXGroups(FGroups).Save(Stream, Byte(G_008FA5C0));
  Stream.Write(FEnabled, 1);
  Stream.Write(FRandSeed, 4);
  Sub_004C31D4(Stream, 4);
  Stream.Write(FFirstCube, 4);
  Stream.Write(FSecondCube, 4);
  Sub_00846A88(Stream, FGlobalBeforeSaveState);
  Sub_00846A88(Stream, FGlobalAfterLoadState);
  Sub_00846A88(Stream, FGroupsBeforeSaveState);
  Sub_00846A88(Stream, FGroupsAfterLoadState);
  Sub_004C31D4(Stream, 16);
  FArmies.Sub_0078A10C(Stream);
  Sub_00846A88(Stream, 'PlayerEnd');
end;

procedure TXPlayer.Sub_0078F664(const Name: string);
begin
  FStateMachine.Sub_00863A38(Name);
end;

procedure TXPlayer.Sub_0078F670(Index: Integer);
begin
  FStateMachine.FField0842 := Self;
  Sub_0078F68C(Index);
  FStateMachine.Sub_00863984;
end;

procedure TXPlayer.Sub_0078F68C(Index: Integer);
begin
  FStateMachine.Sub_00863A54(Index);
end;

procedure TXPlayer.Sub_0078F698(Actor: TXGameObject; State: Integer; Time: Single);
begin
  if Actor.FField0743 <= 0 then
  begin
    Actor.FField0743 := Time;
    Actor.FField0746 := State + 1;
    FDelayedObjects.Sub_0089DD90(Actor);
  end;
end;

procedure TXPlayer.Sub_0078F6D0(Actor: TXGameObject);
begin
  if Actor.FField0743 <= 0 then Exit;
  Actor.FField0743 := -1;
  Actor.FField0746 := 0;
  FDelayedObjects.Sub_0089E038(Actor);
end;

procedure TXPlayer.Sub_0078F704(Group: TXGroup; State: Integer; Time: Single);
begin
  if Group.FDirectDelayExecuteTime <= 0 then
  begin
    Group.FDirectDelayExecuteTime := Time;
    Group.FDirectDelayExecuteState := State;
    FDelayedGroups.Sub_0089DD90(Group);
  end;
end;

procedure TXPlayer.Sub_0078F73C(Group: TXGroup);
begin
  if Group.FDirectDelayExecuteTime <= 0 then Exit;
  Group.FDirectDelayExecuteTime := -1;
  Group.FDirectDelayExecuteState := -1;
  FDelayedGroups.Sub_0089E038(Group);
end;

{ gives all game objects, groups and armies of the player to Other }
procedure TXPlayer.Sub_0078F770(Other: TXPlayer);
var
  I: Integer;
  U: TXGameObject;
  G: TXGroup;
begin
  if (Other = nil) or (Other = Self) then Exit;
  for I := FProgress.Sub_0078E100 - 1 downto 0 do
  begin
    U := FProgress.Sub_0078DC3C(I);
    if U <> nil then
    begin
      if U.FField0743 > 0 then
      begin
        FDelayedObjects.Sub_0089E038(U);
        Other.FDelayedObjects.Sub_0089DD90(U);
      end;
      Other.Sub_0078EC30(U);
      U.FOwnerPlayer := Other;
    end;
  end;
  for I := FGroups.Count - 1 downto 0 do
  begin
    G := TXGroups(FGroups).GroupAt(I);
    if G.FDirectDelayExecuteTime > 0 then
    begin
      FDelayedGroups.Sub_0089E038(G);
      Other.FDelayedGroups.Sub_0089DD90(G);
    end;
    G.Collection := Other.FGroups;
  end;
  for I := FArmies.Sub_0078A374 - 1 downto 0 do
    FArmies.Sub_0078A03C(I).Sub_00789F58(Other.FArmies);
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TXPlayers }

constructor TXPlayers.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FLogicLines := TXStretchLogicLinesCollection.Create;
  FFrmClassicDefence := TXFormationLogicClassicDefence.Create;
  FFrmClassicAttack := TXFormationLogicClassicAttack.Create;
  FFrmDeepDefence := TXFormationLogicDeepDefence.Create;
  FFrmDeepAttack := TXFormationLogicDeepAttack.Create;
  FFrmRightFlankDefence := TXFormationLogicRightFlankDefence.Create;
  FFrmRightFlankAttack := TXFormationLogicRightFlankAttack.Create;
  FFrmLeftFlankDefence := TXFormationLogicLeftFlankDefence.Create;
  FFrmLeftFlankAttack := TXFormationLogicLeftFlankAttack.Create;
  FFrmAntiCover := TXFormationLogicAntiCover.Create;
  FFrmLine := TXFormationLogicLine.Create;
  FFrmPoint := TXFormationLogicPoint.Create;
  FFrmPointDot := TXFormationLogicPointDot.Create;
  FFrmRotate := TXFormationLogicRotate.Create;
  FItems := TPersistentObjectList.Create;
  FProject := nil;
  FField38 := True;
  FField39 := True;
  FField3C := 60000;
  FEnabled := True;
  FScenarios := TXScenarioList.Create(Self);
  FInitialArmyDist := 8;
  FDistKoef := 0.2;
  FTargets := TPersistentObjectList.Create;
  FTargets.OwnsItems := False;
  FProgressThread := nil;
  FProgressMaxDisabled := False;
end;

destructor TXPlayers.Destroy;
begin
  Sub_0078FA64;
  Sub_0078FFB0;
  FScenarios.Free;
  FItems.Free;
  FLogicLines.Free;
  FFrmClassicDefence.Free;
  FFrmClassicAttack.Free;
  FFrmDeepDefence.Free;
  FFrmDeepAttack.Free;
  FFrmRightFlankDefence.Free;
  FFrmRightFlankAttack.Free;
  FFrmLeftFlankDefence.Free;
  FFrmLeftFlankAttack.Free;
  FFrmAntiCover.Free;
  FFrmLine.Free;
  FFrmPoint.Free;
  FFrmPointDot.Free;
  FFrmRotate.Free;
  FTargets.Sub_0089E1B4;
  inherited Destroy;
end;

procedure TXPlayers.Sub_0078F880(Value: TComponent);
begin
  if Value <> FProject then
  begin
    Sub_0078FFB0;
    FProject := Value;
  end;
end;

{ the space partition of the render tree }
function TXPlayers.Sub_0078F898: TObject;
begin
  Result := TXProject(FProject).GetRender.FRenderTree.SpacePartition;
end;

function TXPlayers.Sub_0078F8B0: TObject;
begin
  Result := TXProject(FProject).GetDateTimeManager;
end;

{ the race collection of the project's resources }
function TXPlayers.Sub_0078F8BC: TCollection;
begin
  Result := TXProject(FProject).FResource.FRaces;
end;

function TXPlayers.Sub_0078F8C8: TObject;
begin
  Result := TXProject(FProject).FMap.FWorld;
end;

function TXPlayers.Sub_0078F8D4: Boolean;
begin
  if FProject <> nil then
    Result := FEnabled
  else
    Result := False;
end;

function TXPlayers.Sub_0078F8E4(Index: Integer): TXPlayer;
begin
  if (Index >= 0) and (Index < Sub_0078FFF4) then
    Result := TXPlayer(FItems.Sub_0089DF30(Index))
  else
    Result := nil;
end;

function TXPlayers.Sub_0078F90C(const Name: string): TXPlayer;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Sub_0078FFF4 - 1 do
    if SameText(Sub_0078F8E4(I).FName, Name) then
    begin
      Result := Sub_0078F8E4(I);
      Break;
    end;
end;

function TXPlayers.Sub_0078F998(const PlayerName, ObjectName: string): TXGameObject;
var
  Player: TXPlayer;
begin
  Player := Sub_0078F90C(PlayerName);
  if Player <> nil then
    Result := Player.Sub_0078E3F4(ObjectName)
  else
    Result := nil;
end;

function TXPlayers.Sub_0078FA0C(Value: TObject): Integer;
begin
  Result := TXSpacePartition(Sub_0078F898).IndexOfGameObject(Value);
end;

function TXPlayers.Sub_0078FA24(Index: Integer): TObject;
begin
  Result := TXSpacePartition(Sub_0078F898).GameObject(Index);
end;

function TXPlayers.Sub_0078FA3C: TXProgressPlayers;
begin
  if FProgressThread = nil then
    FProgressThread := TXProgressPlayers.Create(Self);
  Result := FProgressThread;
end;

procedure TXPlayers.Sub_0078FA64;
begin
  if FProgressThread = nil then Exit;
  { PORT: called from the script of a player that the thread itself runs: waiting for the thread would never end, see
    TXBaseControl.Sub_0076B830 }
  if FProgressThread.FInCall and (GetCurrentThreadId = MainThreadID) then
  begin
    FProgressThread.FPlayers := nil;
    FProgressThread.FreeOnTerminate := True;
    FProgressThread.Terminate;
    FProgressThread := nil;
    Exit;
  end;
  if not FProgressThread.Terminated then
  begin
    FProgressThread.Terminate;
    if FProgressThread.ThreadID <> GetCurrentThreadId then
    begin
      if FProgressThread.Suspended then
        FProgressThread.Start;
      FProgressThread.WaitFor;
    end;
  end;
  FreeAndNil(FProgressThread);
end;

procedure TXPlayers.Sub_0078FAB8(Value: Boolean);
begin
  if Value then
    Sub_0078FA3C
  else
    Sub_0078FA64;
end;

function TXPlayers.Sub_0078FAC8: Boolean;
begin
  Result := FProgressThread <> nil;
end;

function TXPlayers.Sub_0078FAD4: TThreadPriority;
begin
  if FProgressThread <> nil then
    Result := FProgressThread.Priority
  else
    Result := tpHigher;
end;

procedure TXPlayers.Sub_0078FAEC(Value: TThreadPriority);
begin
  if FProgressThread <> nil then
    FProgressThread.Priority := Value;
end;

{ DoProgress (VMT slot 12 of TOSWCadenceAbleComponent) }
procedure TXPlayers.Sub_00890850(const ProgressTime: TProgressTimes);
var
  I: Integer;
begin
  if not Sub_0078F8D4 then Exit;
  FTimes := ProgressTime;
  TXScenarioList(FScenarios).Sub_007A4E40(ProgressTime);
  if not Sub_0078FAC8 then
  begin
    FPerformance := ProgressTime.deltaTime;
    for I := Sub_0078FFF4 - 1 downto 0 do
      Sub_0078F8E4(I).Sub_0078E8B0(ProgressTime);
  end
  else
  begin
    FPerformance := ProgressTime.deltaTime;
    for I := Sub_0078FFF4 - 1 downto 0 do
      Sub_0078F8E4(I).Sub_0078E7E4(ProgressTime);
  end;
end;

procedure TXPlayers.Sub_0078FE14(A, B: Integer);
begin
  if (A >= 0) and (A < FItems.Count) and (B >= 0) and (B < FItems.Count) then
    FItems.Sub_0089DEC0(A, B);
end;

function TXPlayers.Sub_0078FE38: TXPlayer;
begin
  Result := TXPlayer.Create(Self);
  FItems.Sub_0089DD90(Result);
end;

function TXPlayers.Sub_0078FE5C: TXPlayer;
begin
  Result := TXPlayer.Create(Self);
  FItems.Sub_0089DF80(0, Result);
end;

function TXPlayers.Sub_0078FE84(Index: Integer): TXPlayer;
begin
  if (Index >= 0) and (Index <= FItems.Count) then
  begin
    Result := TXPlayer.Create(Self);
    FItems.Sub_0089DF80(Index, Result);
  end
  else
    Result := nil;
end;

function TXPlayers.Sub_0078FEC0(Value: TXPlayer): Integer;
begin
  Result := FItems.Sub_0089DF38(Value);
end;

procedure TXPlayers.Sub_0078FECC(Index: Integer);
var
  P: TXPlayer;
  J: Integer;
  GM: TXGameManager;
begin
  if (Index >= 0) and (Sub_0078FFF4 > Index) then
  begin
    P := Sub_0078F8E4(Index);
    try
      GM := TXGameManager(TXProject(FProject).FGameManager);
      if (GM <> nil) and (P = GM.FPlayer) then
        GM.SetPlayer(nil);
      for J := Sub_0078FFF4 - 1 downto 0 do
      begin
        Sub_0078F8E4(J).Sub_0078EB64(P);
        Sub_0078F8E4(J).Sub_0078EBC4(P);
      end;
      P.Free;
    except
    end;
    FItems.Sub_0089DE54(Index);
  end;
end;

procedure TXPlayers.Sub_0078FF98(Value: TXPlayer);
begin
  Sub_0078FECC(Sub_0078FEC0(Value));
end;

procedure TXPlayers.Sub_0078FFB0;
var
  I: Integer;
begin
  for I := Sub_0078FFF4 - 1 downto 0 do
    Sub_0078FECC(I);
  if FProject <> nil then
  begin
    TXSpacePartition(Sub_0078F898).ClearFreeQueue;
    TXRecordManager(TXProject(FProject).FRecordManager).Sub_00731E90;
  end;
end;

function TXPlayers.Sub_0078FFF4: Integer;
begin
  Result := FItems.Count;
end;

procedure TXPlayers.Sub_0078FFFC(Stream: TStream);
var
  I, N, M, J, K: LongInt;
  P: TXPlayer;
begin
  if Stream = nil then Exit;
  Sub_0078FFB0;
  if (FProject <> nil) and (TXProject(FProject).GetScene <> nil) then
    TXProject(FProject).GetScene.Sub_004CFEF4;
  if Sub_00846C40(Stream, 'PlayersBegin') then
  begin
    Stream.Read(N, 4);
    Stream.Read(FField38, 1);
    Stream.Read(FField39, 1);
    Stream.Read(FField3C, 4);
    Stream.Read(FEnabled, 1);
    Stream.Read(I, 4);
    TXSpacePartition(Sub_0078F898).FAddedCount := I;
    Stream.Seek(Int64(4), soCurrent);
    Stream.Read(N, 4);
    for I := 0 to N - 1 do
    begin
      P := Sub_0078FE38;
      P.Sub_0078EF74(Stream);
      if TXRecordManager(TXProject(FProject).FRecordManager).FMode <> 0 then   { TXLan +1C }
        P.Sub_0078E444(0);
    end;
    if Stream.Position < Stream.Size then
    begin
      Stream.Read(N, 4);
      for I := 0 to N - 1 do
      begin
        Stream.Read(M, 4);
        for K := 0 to M - 1 do
        begin
          Stream.Read(J, 4);
          if (Sub_0078F8E4(I) <> nil) and (Sub_0078F8E4(J) <> nil) then
            Sub_0078F8E4(I).Sub_0078EB44(Sub_0078F8E4(J));
        end;
      end;
      Stream.Read(N, 4);
      for I := 0 to N - 1 do
      begin
        Stream.Read(M, 4);
        for K := 0 to M - 1 do
        begin
          Stream.Read(J, 4);
          if (Sub_0078F8E4(I) <> nil) and (Sub_0078F8E4(J) <> nil) then
            Sub_0078F8E4(I).Sub_0078EBA4(Sub_0078F8E4(J));
        end;
      end;
    end;
    TXScenarioList(FScenarios).Sub_007A4D04(Stream, False);
    Sub_00790D10;
  end
  else
  begin
    if (FProject <> nil) and (TXProject(FProject).GetScene <> nil) then
      TXProject(FProject).GetScene.Sub_004CFEF8;
    Exit;
  end;
  if (FProject <> nil) and (TXProject(FProject).GetScene <> nil) then
    TXProject(FProject).GetScene.Sub_004CFEF8;
  Sub_00846C40(Stream, 'PlayersEnd');
  TXSpacePartition(Sub_0078F898).UpdateMaxHeightProc;
end;

procedure TXPlayers.Sub_00790320(Stream: TStream);
var
  I, N, M, Index, J: LongInt;
begin
  if Stream = nil then Exit;
  Sub_00846A88(Stream, 'PlayersBegin');
  N := Sub_0078F8BC.Count;
  Stream.Write(N, 4);
  Stream.Write(FField38, 1);
  Stream.Write(FField39, 1);
  Stream.Write(FField3C, 4);
  Stream.Write(FEnabled, 1);
  I := TXSpacePartition(Sub_0078F898).FAddedCount;
  Stream.Write(I, 4);
  Sub_004C31D4(Stream, 4);
  N := 0;
  for I := 0 to Sub_0078FFF4 - 1 do
    if not Sub_0078F8E4(I).FStatic then
      Inc(N);
  Stream.Write(N, 4);
  for I := 0 to Sub_0078FFF4 - 1 do
    if not Sub_0078F8E4(I).FStatic then
      Sub_0078F8E4(I).Sub_0078F2F0(Stream);
  N := Sub_0078FFF4;
  Stream.Write(N, 4);
  for I := 0 to N - 1 do
  begin
    M := Sub_0078F8E4(I).Sub_0078EB70;
    Stream.Write(M, 4);
    for J := 0 to M - 1 do
    begin
      Index := Sub_0078F8E4(I).Sub_0078E380(J).Sub_0078E2B0;
      Stream.Write(Index, 4);
    end;
  end;
  N := Sub_0078FFF4;
  Stream.Write(N, 4);
  for I := 0 to N - 1 do
  begin
    M := Sub_0078F8E4(I).Sub_0078EBD0;
    Stream.Write(M, 4);
    for J := 0 to M - 1 do
    begin
      Index := Sub_0078F8E4(I).Sub_0078E3A8(J).Sub_0078E2B0;
      Stream.Write(Index, 4);
    end;
  end;
  TXScenarioList(FScenarios).Sub_007A4C50(Stream);
  Sub_00846A88(Stream, 'PlayersEnd');
end;

{ saves only the players of one control mode, without friends and enemies }
procedure TXPlayers.Sub_007905F0(Stream: TStream; Mode: Byte);
var
  I, N, Zero: LongInt;
begin
  if Stream = nil then Exit;
  Sub_00846A88(Stream, 'PlayersBegin');
  N := Sub_0078F8BC.Count;
  Stream.Write(N, 4);
  Stream.Write(FField38, 1);
  Stream.Write(FField39, 1);
  Stream.Write(FField3C, 4);
  Stream.Write(FEnabled, 1);
  I := TXSpacePartition(Sub_0078F898).FAddedCount;
  Stream.Write(I, 4);
  Sub_004C31D4(Stream, 4);
  N := 0;
  for I := 0 to Sub_0078FFF4 - 1 do
    if Sub_0078F8E4(I).FControlMode = Mode then
      Inc(N);
  Stream.Write(N, 4);
  for I := 0 to Sub_0078FFF4 - 1 do
    if Sub_0078F8E4(I).FControlMode = Mode then
      Sub_0078F8E4(I).Sub_0078F2F0(Stream);
  Stream.Write(N, 4);
  Zero := 0;
  for I := 0 to N - 1 do
    Stream.Write(Zero, 4);
  Stream.Write(N, 4);
  for I := 0 to N - 1 do
    Stream.Write(Zero, 4);
  TXScenarioList(FScenarios).Sub_007A4C50(Stream);
  Sub_00846A88(Stream, 'PlayersEnd');
end;

{ the player Name when it is controlled by the computer (mode 2), else the first such player }
function TXPlayers.Sub_007907EC(const Name: string): TXPlayer;
var
  I, N: Integer;
begin
  Result := Sub_0078F90C(Name);
  if (Result <> nil) and (Result.FControlMode = 2) then Exit;
  N := Sub_0078FFF4;
  for I := 0 to N - 1 do
    if Sub_0078F8E4(I).FControlMode = 2 then
    begin
      Result := Sub_0078F8E4(I);
      Exit;
    end;
end;

procedure TXPlayers.Sub_00790888(List: TStrings; Mode: Byte);
var
  N, I: Integer;
begin
  if List = nil then Exit;
  List.Clear;
  N := Sub_0078FFF4;
  for I := 0 to N - 1 do
    if Sub_0078F8E4(I).FControlMode = Mode then
      List.Add(Sub_0078F8E4(I).FName);
end;

{ after load: the 'after load' states of the game objects, groups and players, then the path finder's world }
procedure TXPlayers.Sub_007908E0;
var
  I, J, Index, SavedState: Integer;
  P: TXPlayer;
  O: TXGameObject;
  G: TXGroup;
  SM: TXStateMachine;
  SavedOwner: TObject;
  Point: TXFormationLogicPoint;
  World: TObject;
begin
  for I := FItems.Count - 1 downto 0 do
  begin
    P := TXPlayer(FItems.Sub_0089DF30(I));
    for J := P.Sub_0078EDEC - 1 downto 0 do
    begin
      O := P.Sub_0078E3E8(J);
      SM := O.Sub_007C32EC;
      if SM <> nil then
      begin
        Index := TXStateMachineProperty(O.FObjectData.FStateMachineProperty).GetAfterLoadStateIndex;
        if Index <> -1 then
        begin
          SavedState := SM.FField0198;
          SavedOwner := SM.FField0842;
          SM.Sub_00863A54(Index);
          SM.FField0842 := O;
          SM.Sub_008639CC;
          SM.FField0842 := SavedOwner;
          SM.Sub_00863A54(SavedState);
        end;
      end;
    end;
  end;
  for I := FItems.Count - 1 downto 0 do
  begin
    P := TXPlayer(FItems.Sub_0089DF30(I));
    if P.FGroupsAfterLoadState <> '' then
      for J := P.FGroups.Count - 1 downto 0 do
      begin
        G := TXGroups(P.FGroups).GroupAt(J);
        SM := G.StateMachine;
        if SM <> nil then
        begin
          SavedState := SM.FField0198;
          SavedOwner := SM.FField0842;
          SM.Sub_00863A38(P.FGroupsAfterLoadState);
          SM.FField0842 := G;
          SM.Sub_008639CC;
          SM.FField0842 := SavedOwner;
          SM.Sub_00863A54(SavedState);
        end;
      end;
  end;
  for I := FItems.Count - 1 downto 0 do
  begin
    P := TXPlayer(FItems.Sub_0089DF30(I));
    SM := P.FStateMachine;
    if (SM <> nil) and (P.FGlobalAfterLoadState <> '') then
    begin
      SavedState := SM.FField0198;
      SavedOwner := SM.FField0842;
      SM.Sub_00863A38(P.FGlobalAfterLoadState);
      SM.FField0842 := P;
      SM.Sub_008639CC;
      SM.FField0842 := SavedOwner;
      SM.Sub_00863A54(SavedState);
    end;
  end;
  Point := FFrmPoint;
  World := TXProject(FProject).FMap.FWorld;
  Point.FCollisionInterface.SetWorld(World);
  TXPath(Point.FCollisionInterface.FPath).Sub_0085C838(0, 0, TXWorld(World).FHeight, TXWorld(World).FWidth);
  TXWorld(World).FPathGridDirty := False;
end;

{ before save: the 'before save' states of the game objects, groups and players }
procedure TXPlayers.Sub_00790AF0;
var
  I, J, Index, SavedState: Integer;
  P: TXPlayer;
  O: TXGameObject;
  G: TXGroup;
  SM: TXStateMachine;
  SavedOwner: TObject;
begin
  for I := FItems.Count - 1 downto 0 do
  begin
    P := TXPlayer(FItems.Sub_0089DF30(I));
    for J := P.Sub_0078EDEC - 1 downto 0 do
    begin
      O := P.Sub_0078E3E8(J);
      SM := O.Sub_007C32EC;
      if SM <> nil then
      begin
        Index := TXStateMachineProperty(O.FObjectData.FStateMachineProperty).GetBeforeSaveStateIndex;
        if Index <> -1 then
        begin
          SavedState := SM.FField0198;
          SavedOwner := SM.FField0842;
          SM.Sub_00863A54(Index);
          SM.FField0842 := O;
          SM.Sub_008639CC;
          SM.FField0842 := SavedOwner;
          SM.Sub_00863A54(SavedState);
        end;
      end;
    end;
  end;
  for I := FItems.Count - 1 downto 0 do
  begin
    P := TXPlayer(FItems.Sub_0089DF30(I));
    if P.FGroupsBeforeSaveState <> '' then
      for J := P.FGroups.Count - 1 downto 0 do
      begin
        G := TXGroups(P.FGroups).GroupAt(J);
        SM := G.StateMachine;
        if SM <> nil then
        begin
          SavedState := SM.FField0198;
          SavedOwner := SM.FField0842;
          SM.Sub_00863A38(P.FGroupsBeforeSaveState);
          SM.FField0842 := G;
          SM.Sub_008639CC;
          SM.FField0842 := SavedOwner;
          SM.Sub_00863A54(SavedState);
        end;
      end;
  end;
  for I := FItems.Count - 1 downto 0 do
  begin
    P := TXPlayer(FItems.Sub_0089DF30(I));
    SM := P.FStateMachine;
    if (SM <> nil) and (P.FGlobalBeforeSaveState <> '') then
    begin
      SavedState := SM.FField0198;
      SavedOwner := SM.FField0842;
      SM.Sub_00863A38(P.FGlobalBeforeSaveState);
      SM.FField0842 := P;
      SM.Sub_008639CC;
      SM.FField0842 := SavedOwner;
      SM.Sub_00863A54(SavedState);
    end;
  end;
end;

procedure TXPlayers.Sub_00790CB4(GameObject: TXGameObject; Kind: Byte; Index, ObjectIndex: Integer;
  const Name, ObjectName: string);
var
  T: TXTargetInfo;
begin
  T := TXTargetInfo.Create;
  T.FGameObject := GameObject;
  T.FTargetKind := Kind;
  T.FIndex := Index;
  T.FObjectIndex := ObjectIndex;
  T.FName := Name;
  T.FObjectName := ObjectName;
  FTargets.Sub_0089DD90(T);
end;

{ resolves the state targets of the loaded game objects (TXTargetInfo kinds 0..6) }
procedure TXPlayers.Sub_00790D10;
var
  I, J: Integer;
  E: TXTargetInfo;
  Obj: TObject;
begin
  for I := 0 to FTargets.Count - 1 do
  begin
    E := TXTargetInfo(FTargets.List^[I]);
    E.FGameObject.FStateTargetObject := nil;
    case E.FTargetKind of
      0: E.FGameObject.FStateTargetObject := Sub_0078F998(E.FName, E.FObjectName);
      1:
        for J := 0 to FItems.Count - 1 do
        begin
          Obj := TXGroups(TXPlayer(FItems.Sub_0089DF30(J)).FGroups).FindGroup(E.FName);
          if Obj <> nil then
          begin
            E.FGameObject.FStateTargetObject := Obj;
            Break;
          end;
        end;
      2: E.FGameObject.FStateTargetObject := Sub_0078F90C(E.FName);
      3:
        if (E.FIndex >= 0) and (E.FIndex < FItems.Count) then
          E.FGameObject.FStateTargetObject := TXPlayer(FItems.Sub_0089DF30(E.FIndex)).Sub_0078E3E8(E.FObjectIndex);
      4: E.FGameObject.FStateTargetObject := Sub_0078FA24(E.FIndex);
      5: E.FGameObject.FStateTargetObject := Sub_007B03FC(E.FIndex, Self);
      6:
        if (E.FIndex >= 0) and (E.FIndex < FItems.Count) then
          E.FGameObject.FStateTargetObject := FItems.Sub_0089DF30(E.FIndex);
    end;
  end;
  FTargets.Clean;
end;

procedure TXPlayers.Sub_00790E90;
var
  I: Integer;
begin
  for I := 0 to FItems.Count - 1 do
    TXPlayer(FItems.Sub_0089DF30(I)).FProgress.Sub_0078E168;
end;

procedure TXPlayers.Sub_00790EC0;
var
  I: Integer;
begin
  for I := 0 to FItems.Count - 1 do
    TXPlayer(FItems.Sub_0089DF30(I)).FProgress.Sub_0078E1FC;
end;

procedure TXPlayers.Sub_00790EF0;
var
  L: TXPlayer;
  I, J: Integer;
  It: TXGameObject;
  G: TXProperties;
begin
  for I := 0 to FItems.Count - 1 do
  begin
    L := TXPlayer(FItems.Sub_0089DF30(I));
    for J := 0 to L.Sub_0078EDEC - 1 do
    begin
      It := L.Sub_0078E3E8(J);
      G := It.FObjectData;
      if (G <> nil) and Sub_00846754(G, G.FCollisionMeshProperty) and
        not Sub_00846764(It.FObjectData, It.FObjectData.FCollisionMeshProperty) then
        It.FObjectData.FCollisionMeshProperty.Sub_0083DED8;
    end;
  end;
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TXProgressPlayers }

constructor TXProgressPlayers.Create(ThePlayers: TXPlayers);
begin
  FPlayers := ThePlayers;
  FreeOnTerminate := False;
  inherited Create(False);
  Priority := tpHigher;
end;

destructor TXProgressPlayers.Destroy;
begin
  FPlayers := nil;
  inherited Destroy;
end;

procedure TXProgressPlayers.Sub_00790FA0;
begin
  FInCall := True;                               { PORT: see TXPlayers.Sub_0078FA64; FPlayers is nil after it let go }
  try
    if FPlayers.Sub_0078F8E4(FIndex) <> nil then
      FPlayers.Sub_0078F8E4(FIndex).Sub_0078E840(FTimes);
  except
    if FPlayers <> nil then
      TXProject(FPlayers.FProject).Sub_0071749C;
  end;
  FInCall := False;
end;

procedure TXProgressPlayers.Execute;
var
  I: Integer;
begin
  while not Terminated do
  begin
    if (FPlayers <> nil) and (FPlayers.Sub_0078FFF4 > 0) and FPlayers.Sub_0078F8D4 then
    begin
      if FPlayers.FTimes.newTime > FTimes.newTime then
      begin
        FTimes.deltaTime := FPlayers.FTimes.newTime - FTimes.newTime;
        FTimes.newTime := FPlayers.FTimes.newTime;
        for I := FPlayers.Sub_0078FFF4 - 1 downto 0 do
        begin
          FIndex := I;
          Synchronize(Sub_00790FA0);
          if FPlayers = nil then
            Exit;                                { PORT: let go in the call }
          Sleep(1);
        end;
      end;
      Sleep(10);
    end
    else
      Sleep(100);
  end;
end;

end.
