unit OC3SyncGuard;

{$I oc3.inc}

{ OpenCossacks3 port: protections against desynchronisation (port-only code, no counterpart in the original game).

  Everything here stays inside the network protocol of the original: an original client reads what a port host sends
  and the scripts of the game are not changed. Each protection has a switch of its own in the ini of the exe
  (Sync.<name> = true); only SkipBadClientOrder, which sends nothing, is on by default. With all of them off nothing is
  counted; without the others every byte sent is as before.
  What each one does is counted; the sums go to the log when the game ends (SyncGuardSummary).
  The reasons are in port/DESYNC.md, section 8.

  This unit holds the switches, the counters and the work on the bytes of a package. The places that call it are in
  XRecordManager, XLan and XSpacePartition. }

interface

uses
  SysUtils, XRecordPackage;

type
  TSyncGuard = (sgSkipBadClientOrder, sgSplitRiskyActions, sgFixOrderSize, sgSingleSendQueue, sgSendExactResources,
    sgSendTimeOften, sgSendBuildingHealth, sgRepeatDeaths, sgSendUnitHealth, sgWalkToHostPlace, sgStopEndlessRay,
    sgFillAfterDeaths, sgSkipUnknownSquads, sgSkipDeadTarget, sgKeepHostTarget,
    sgSkipDeadOfficer,
    sgKeepBlowSpeed, sgRepeatTarget, sgHoldBlow,
    sgOwnPlaceAtStop, sgPlanAlone, sgPlanAtOnce, sgEvenSteps, sgShortDetour, sgSendWays);

  TSyncCount = record
    Acted: Int64;                    { how often it did something }
    Second: Int64;                   { a second number, its meaning is in cSyncGuardText }
    Packages: Int64;                 { packages sent more than without it }
    Bytes: Int64;                    { bytes sent more than without it, for each receiver, with the package heads }
  end;

const
  cSyncGuardName: array[TSyncGuard] of string = ('SkipBadClientOrder', 'SplitRiskyActions', 'FixOrderSize',
    'SingleSendQueue', 'SendExactResources', 'SendTimeOften', 'SendBuildingHealth', 'RepeatDeaths',
    'SendUnitHealth', 'WalkToHostPlace', 'StopEndlessRay', 'FillAfterDeaths',
    'SkipUnknownSquads', 'SkipDeadTarget', 'KeepHostTarget', 'SkipDeadOfficer',
    'KeepBlowSpeed', 'RepeatTarget', 'HoldBlow',
    'OwnPlaceAtStop', 'PlanAlone', 'PlanAtOnce', 'EvenSteps', 'ShortDetour', 'SendWays');
  { the meaning of Acted and Second }
  cSyncGuardText: array[TSyncGuard] of array[0..1] of string = (
    ('packages of clients given up', 'move orders read with the right number of units'),
    ('packages put in another order', 'creations put before a squad action'),
    ('orders corrected', 'units announced too many'),
    ('service messages queued', 'waits on a full line'),
    ('resource packages made exact', 'values'),
    ('time messages', ''),
    ('health packages', 'buildings'),
    ('packages with deaths repeated', 'ids'),
    ('health packages', 'units'),
    ('walk packages', 'units'),
    ('rays ended', ''),
    ('second packages for a fill behind a death', 'deaths in these ticks'),
    ('unknown squads skipped', ''),
    ('attack orders against a dead target kept back', 'units in them'),
    ('ends of blows left to the host', 'of them while its package was carried out'),
    ('squads of a dead officer refused', ''),
    ('blows kept at their speed', ''),
    ('attacks sent with their target', 'targets sent once more'),
    ('blows held back', 'of them given up'),
    ('stops sent with the place of the unit', 'of them more than 4 away from it'),
    ('', ''),
    ('', ''),
    ('rounds made larger', ''),
    ('detours turned to the short side', ''),
    ('packages with ways', 'ways'));

var
  SyncGuardOn: array[TSyncGuard] of Boolean;      { all False }
  SyncGuardCount: array[TSyncGuard] of TSyncCount;
  { all game packages of this copy, counted while a protection is on, to compare the price with }
  SyncGuardPackages: Int64 = 0;
  SyncGuardBytes: Int64 = 0;
  { development builds: the sums also go to the log every so many seconds of a game (Sync.ReportSeconds; 0: never) }
  SyncGuardReportSeconds: Integer = 0;

function SyncGuardAny: Boolean;
{ the sums of a game, one line per protection that is on; '' when none is on }
function SyncGuardSummary: string;
procedure SyncGuardReset;

{ ---- the kinds of actions the reordering knows }

type
  { saSquadList: ReadSquadListAction, saSquad: ReadSquadNew }
  TSyncAction = (saOther, saCreation, saSquad, saSquadList, saCounters);

{ the kind of a script action, by its owner (3 player, 5 map) and the name of the state that reads it }
function SyncActionKind(OwnerKind: Byte; const StateName: AnsiString): TSyncAction;

type
  TSyncActionPlace = record
    Start, Size: Integer;            { in the payload of the package }
    Kind: TSyncAction;
  end;

  { where the script actions of the package that is being filled lie }
  TSyncActionList = class
  private
    FPackage: TXPackage;
    FItems: array of TSyncActionPlace;
    FCount: Integer;
  public
    procedure Clear;
    { an action was appended to P; Start is the payload size before it }
    procedure Note(P: TXPackage; Start: Integer; Kind: TSyncAction);
    { SplitRiskyActions: the package P, complete with its action 9, is put into the safe order (see Reorder below);
      False when it stays as it is }
    function Reorder(P: TXPackage): Boolean;
    { FillAfterDeaths: the first action that fills a squad of one of the players (bit 0: player 0), -1: none }
    function FillOf(P: TXPackage; Players: LongWord): Integer;
    { the actions of P from the one with the number First on go to the package Rest, but the creations stay. Till: the
      payload size before action 9, which stays too. Result: the bytes that went }
    function CutFrom(P: TXPackage; First, Till: Integer; Rest: TXPackage): Integer;
    property Count: Integer read FCount;
  end;

{ ---- the squads of ReadLanSyncData, on the copy that reads }

type
  { SkipUnknownSquads. The state reads for every squad its id (Integer), and only for a squad it knows the hold mode
    (Boolean) and, when that is off, the time (Word). For an unknown one it leaves them, reads them as the next id, and
    the rest of the package is lost. The two kinds of reads come through here: the bytes an unknown squad left are
    skipped before the next one. The first Integer of a player is the number of his squads. }
  TSyncSquadReader = object
  private
    FPackage: TXPackage;             { nil: no such state is being read }
    FLeft: Integer;                  { ids that still come for this player }
    FOpen: Boolean;                  { an id was read, its hold mode was not }
    procedure Skip;
  public
    procedure Start(P: TXPackage);
    procedure Stop;
    function ReadInteger(P: TXPackage): Integer;
    function ReadBoolean(P: TXPackage): Boolean;
  end;

var
  SyncSquads: TSyncSquadReader;

{ ---- move orders (ReadMove) }

{ A move order of the original client can announce more units than it writes (port/DESYNC.md, 11.4). Fields is the
  place in the payload where its script fields begin, PayloadEnd the end of the payload.
  Result: the number of units really written when it is smaller than the announced one and certain, otherwise -1. }
function SyncShortMove(P: TXPackage; Fields: Integer; out Announced: Integer): Integer;
{ writes the number of units of the order }
procedure SyncSetMoveCount(P: TXPackage; Fields, Count: Integer);
{ FixOrderSize: P holds one action only, a move order without a fault or with a too large number }
function SyncFixOwnMove(P: TXPackage; Fields: Integer): Boolean;

{ ---- attack orders (ReadOrder) }

type
  { True: there is no such object, or it is dying }
  TSyncTargetIsDead = function(UniqueID: Integer): Boolean;

const
  cSyncOrderAttack = 2;              { gc_obj_order_type_attackobj }

{ SkipDeadTarget. An order keeps the handle of its target (TOrderInfo.trg) and stands in the target's list of orders.
  When a unit or building dies, its script clears the orders in that list, once (_misc_FixArgLists). An order that
  comes after the death is never cleared: the units of a client keep the handle when the dead object is destroyed. The
  next time such an order is removed, the original reads the data of a destroyed object (0x7C3312, address $28): each
  frame until the memory is used again, and after 500 frames in a row its cadencer stops for good. The units of the
  host drop an order against a dead target at once. Only the host's own orders go to the clients, so the host can keep
  them back; the units stand under its command.
  True: P, which holds one action only, is such an order; it was counted and must not be sent. Fields is the place in
  the payload where its script fields begin }
function SyncDeadTarget(P: TXPackage; Fields: Integer; IsDead: TSyncTargetIsDead): Boolean;

{ ---- new squads (ReadSquadNew) }

{ SkipDeadOfficer. The button that makes a squad sends the id of the officer. The host looks for the men around the
  officer and leaves out the dead ones, but it does not ask whether the officer itself is alive (_unit_MakeSquadList).
  When the officer died while the order was on its way, a dead unit gets into the new squad, on every copy. A death
  takes a unit out of its squad, once; nothing takes this one out. When its body is removed, the squad keeps the handle
  of a freed object, and every later use of the squad reads it (port/DESYNC.md, 11.4, case 3).
  P is read from its reading position, where the fields of the action begin. True: the officer is dead or gone; the
  action was counted and the reading position is behind its fields. False: the reading position is as before }
function SyncDeadOfficer(P: TXPackage; IsDead: TSyncTargetIsDead): Boolean;

{ ---- resources (ReadRes) }

const
  cSyncResourcesMs = 5000;           { SendExactResources: the time between two exact packages }
  cSyncTimeMs = 1000;                { SendTimeOften: the time between two time messages; the game sends one every 5 s }

type
  { of each player: what the host sent last (gPlayer[].lanres; the game keeps the values inverted) }
  TSyncResourceValues = array[0..11, 0..6] of LongInt;

{ SendExactResources: the host sends a change of a resource up to 127 as a difference, and at the start of a game all
  copies set the values by themselves, so in a quiet game no exact value ever goes out and one lost package makes a
  lasting error on a client (port/DESYNC.md, 3.6). This appends the action ReadRes with every value in its exact form,
  which a client simply takes. Player, State: the machine that has the state, and its number. Players without any
  resources are left out. The number of values }
function SyncWriteResources(P: TXPackage; Player, State: Byte; const Value: TSyncResourceValues): Integer;

{ ---- deaths }

const
  cSyncTagDeath = 1 shl 2;           { gc_statetag_essential_death }
  cSyncTagHide = 1 shl 25;           { gc_statetag_visual_hide: inside a mine or a ship }
  { RepeatDeaths: game seconds from a death to its repetition. The dead unit must still exist on a client that knows
    of its death, or the client would ask for it: it stays 29 s at least (deathstage1.inc to deathstage4.inc), a hidden
    one 4 s (gc_unit_deathtime_3) }
  cSyncDeathAfter = 6;
  cSyncHiddenDeathAfter = 2;

type
  { the units that died lately, in the order in which they are due }
  TSyncDeaths = class
  private
    FId: array of Integer;
    FDue: array of Double;
    FCount: Integer;
  public
    procedure Clear;
    procedure Add(Id: Integer; Due: Double);
    { takes the first one that is due }
    function Take(Now_: Double; out Id: Integer): Boolean;
    property Count: Integer read FCount;
  end;

{ ---- hit points of units (ReadSyncUnitsParams) }

const
  cSyncHealthMs = 1000;              { SendUnitHealth, SendBuildingHealth: one package in this time }
  cSyncHealthUnits = 100;            { with so many units at least, 9 bytes each }
  cSyncHealthMost = 200;             { with so many at most: one in 20 of all units }
  cSyncHealthFight = 15;             { packages: so long after its last blow a unit still counts as fighting }
  cSyncBuildingRound = 3;            { packages: every building goes out once in so many }

type
  { the objects that are being attacked; by address, because an attacker can keep the address of a destroyed target }
  TSyncTargets = class
  private
    FItems: array of Pointer;
    FCount: Integer;
    FSorted: Boolean;
  public
    procedure Clear;
    procedure Add(P: Pointer);
    function Has(P: Pointer): Boolean;
  end;

  { SendUnitHealth: the game sends the hit points of buildings only; those of units are an estimate of each client.
    The package of the game takes any unit and only sets the value.
    SendBuildingHealth: the game sends the buildings by a counter of the scripts, which makes about one step in 18
    frames: every 15 s at 64 frames a second, every minute at 15.
    Every client carries out the attacks it sees and lowers the hit points by itself, so a value can be wrong there
    that never changed on the host. Three kinds share the place, each goes round: the ones changed on the host since
    they were sent, the ones in a fight (attackers and targets, now or shortly before), and all. }
  TSyncHealth = class
  private
    FPlayer, FState: Byte;                                 { of the action }
    FId, FHp: array of Integer;                            { the units of this moment }
    FCount: Integer;
    FTurn: Integer;                                        { packages so far }
    FSent: array of Integer;                               { by id: the value the clients have; 0 = not known }
    FFight: array of Integer;                              { by id: up to this turn it counts as fighting }
    FNext: array[0..2] of Integer;                         { ids: here the rounds go on }
  public
    procedure Clear;
    { a new look at the units; Player and State: the machine that has the state ReadSyncUnitsParams, and its number }
    procedure Start(Player, State: Byte);
    { a living unit; the calls come in one order of the ids, up or down }
    procedure Add(Id, Hp: Integer; Fights: Boolean = False);
    { appends the action; the number of units. For units as many as cSyncHealthUnits to cSyncHealthMost }
    function WriteUnits(P: TXPackage): Integer;
    { for buildings the changed ones, the attacked ones and a part of the others, cSyncHealthUnits at most }
    function WriteBuildings(P: TXPackage): Integer;
  private
    function Write(P: TXPackage; ToChanged, ToFights, Max, Others: Integer): Integer;
    function Fighting: Integer;
  end;

{ ---- the end of a blow, on a client }

const
  cSyncBlowEnd = 'OnAclAnimationReachedAttackEnd';
  cSyncNetGame = 3;                  { TXRecordManager.FField0328 }
  cSyncClient = 1;                   { TXRecordManager.FMode }
  cSyncTagAttack = 1 shl 7;          { gc_statetag_action_attack }
  cSyncTargetAgain = 1.0;            { RepeatTarget: game seconds }
  cSyncBlow = 'OnAclAnimationReachedAttack';
  cSyncBlowHeld = 0.2;               { HoldBlow: game seconds }

{ KeepHostTarget. The animation of a blow ends with the state OnAclAnimationReachedAttackEnd. There the unit takes the
  target of the first order in its own list. Only the host knows the orders a unit gave itself (to attack a man it
  met), so on a client the unit goes back to an old target, or to none, and its next blows go there: a castle far away
  loses hit points, the man it fights does not. The host sends a target only when it changes there, so the client keeps
  the wrong one.
  The state is not meant for clients: it lacks LanClientExecute (units/unit.aix), and the engine refuses it there
  (0x732414), also in a replay. But while a client carries out a package of the host the engine lets every state run,
  and the tag states of a package switch the animation. Here it is refused then as well. Everything the state decides
  (target, tag, target position, angle) comes from the host. The orders of the player are not touched.
  State: the state an animation wants to run; GameMode: FField0328; LanMode: FMode; InPackage: a package is being
  carried out. True: do not run it; counted }
function SyncLeavesBlowEnd(const State: AnsiString; GameMode, LanMode: Byte; InPackage: Boolean): Boolean;

{ KeepBlowSpeed. A blow is played at 0.8 of the normal speed (units/unit.inc/ontagstates.inc:266-270). When a turn or a
  walk ends, a client sets its tag states by itself (ondirectionreached.inc:21, onendpointreached.inc:39) with
  _unit_ForceStateTag, an older copy of OnTagStates that knows only the speed 1 (lib/unit.script:10849, 11172). The
  host uses OnTagStates. So a unit that strikes already when its turn ends goes on with a blow every 0.4 s instead of
  every 0.5 s until its next tag. The engine does the same while a unit turns (XTrackPoint, 0x7D47A8). With the switch
  a unit that strikes keeps its speed. TagBefore, TagNow: the tag states; Before, Now: the speed before and after.
  True: put Before back; counted }
function SyncKeepsBlowSpeed(TagBefore, TagNow: Integer; Before, Now: Single; GameMode, LanMode: Byte): Boolean;

{ RepeatTarget. A client loses the target of a unit when an attack ends there (see KeepHostTarget). The host sends a
  target only when it changes, so all later shots at the same man hit nobody on the client. With the switch each tag that
  says "attack" carries the target (3 bytes more), and both go out once more cSyncTargetAgain later: that sets the
  speed of the blows right, too (see KeepBlowSpeed). For original clients.
  Tag: the tag that is written; Flags: what is written with it, bit 0: the target; HasTarget: there is one.
  The result is the new Flags; counted }
function SyncTargetFlags(Tag: Integer; Flags: Byte; HasTarget: Boolean): Byte;

{ HoldBlow. The animation of a unit that goes on striking starts again by itself, and the next blow falls in the same
  moment. On the host the end of the blow before is looked at first, and it often ends the attack. The client hears of
  that some 0.1 s later, when its blow has fallen: one blow too many at the end of every attack. With the switch the
  blow of an animation that starts again falls cSyncBlowHeld later, and only if the unit still attacks then. The first
  blow of an attack comes with the tag of the host and is not held. True: hold it; counted }
function SyncHoldsBlow(const State: AnsiString; GameMode, LanMode: Byte; InPackage: Boolean): Boolean;

{ ---- places of standing units }

const
  cSyncTagStands = (1 shl 0) or (1 shl 3) or (1 shl 6) or (1 shl 10) or (1 shl 20);
                                     { essential none, move idle, action none, execute none, visual none }
  cSyncTagState = $3FFF or (1 shl 14) or (1 shl 15) or ($3FF shl 16);   { all of the groups }
  cSyncTagLoad = $F shl 12 or $F shl 16;                                { weapon and carried resource: any }
  cSyncTagWalks = 1 shl 4;           { gc_statetag_move_walk }
  cSyncTagStay = 1 shl 10;           { gc_statetag_execute_none }
  cSyncTagGo = 1 shl 11;             { gc_statetag_execute_move }
  cSyncTagSync = (1 shl 29) or (1 shl 30);                              { gc_statetag_sync_stp, _sync_endpoint }
  cSyncPlaceMs = 500;                { WalkToHostPlace: the time between two looks at the units }
  cSyncPlaceUnits = 30;              { with so many units sent at most }
  cSyncPlaceRest = 2;                { game seconds a unit must have stood }
  cSyncPlaceAgain = 10;              { a doubtful place is sent once more after this }
  cSyncPlaceSlow = 120;              { every standing unit after this, for errors the host cannot see }

type
  { WalkToHostPlace: a client corrects the end of a walk only while its unit still walks; a unit that stands at another
    place stays there. The host sends such a unit to its own place with a usual order to move, so that it walks.
    A unit that stands right starts a tiny walk, so this class chooses the units with reason for doubt: it fought, it
    came to rest away from its goal, or it was pushed. Times are game seconds. }
  TSyncPlaces = class
  private
    FUnits: array of record
      Stands, Doubt, HasGoal: Boolean;
      Sent: Byte;                                          { since it came to rest }
      X, Z, GoalX, GoalZ: Single;                          { its place when it came to rest; the goal of its last walk }
      Since, Last, Slow: Double;
    end;
    FLeft: Integer;
  public
    procedure Clear;
    { a new look at all units, of which at most Max are to be sent }
    procedure Start(Max: Integer);
    { the unit Id stands or walks at At; To is its state target position. True: send it now }
    function Look(Id, Tag: Integer; AtX, AtZ, ToX, ToZ: Single; Now_: Double): Boolean;
  end;

{ the tag that makes a client walk its unit to the state target position, from the tag of the standing unit }
function SyncWalkTag(Tag: Integer): Integer;
{ ---- the way of a unit }

{ OwnPlaceAtStop. A unit that may strike is stopped by the attack script: it writes the unit's own place into the state
  target position and sets gc_statetag_sync_stp ("client, compare your place"), and at its end it writes the place of the
  enemy there (lib/unit.script, _unit_TryAttack). Both leave in one message, and the client's unit walks to the enemy
  (port/DETERMINISM.md, 5.18). True: At, the place of the unit, is to be sent instead of Goal. A unit that attacks
  without a target object is a gun that fires at the ground, and the position stays. One that does not attack and has no
  target was stopped in the moment its enemy died: it carries the enemy's place too. }
function SyncStopsElsewhere(Tag: Integer; HasTarget: Boolean; AtX, AtZ, GoalX, GoalZ: Single): Boolean;

const
  cSyncStepRound = 0.1;              { EvenSteps: game seconds for one round of all units; a unit waits as long for its turn }
{ EvenSteps. A unit out of view is moved every 0.2 game seconds at war and every 0.6 in peace, and "war" is measured by the
  searches for an enemy, which only the host does (progress/progress.inc/nothing.inc). So a client moves its units in
  steps three times as long. Max of Count units are moved in this frame of Seconds (game time); the result is the number
  for the step of war. }
function SyncSectionMax(Max, Count: Integer; Seconds: Double): Integer;

const
  cSyncWayAction = 13;               { SendWays: the number of the action in the host's package; the game has 0 to 12 }
  cSyncWayPoints = 120;              { a way with more points is not sent }
  cSyncWayBend = 0.5;                { a way that leaves the straight line by less is left to the clients }
  cSyncWayMs = 1000;                 { so long a client waits with the way of the host for its own plan }

type
  TSyncWay = array of Single;        { x, z of each point }

  { SendWays, only when every copy is a port. Host and client plan the way to a goal each for itself, and a start half a
    unit apart is enough to pass an obstacle on the other side. So the host sends the points of a way with a bend, and the
    client walks by them; also when the host's unit makes a detour on the way. An original does not know this action. }
  TSyncWays = class
  private
    FUnits: array of record
      ToX, ToZ, StartX, StartZ: Single;                    { host: the goal and the first point of the way seen last }
      Count: Integer;                                      { host: its number of points }
      At: QWord;                                           { client: when the way came, 0: none }
      Points: TSyncWay;                                    { client: the points between the unit and the goal }
    end;
    FLock: TRTLCriticalSection;
    procedure Need(Id: Integer);
  public
    constructor Create;
    destructor Destroy; override;
    procedure Clear;
    { host: the unit Id is on its way Way to Goal, at the point Next. True: these points are to be sent, First to Last }
    function Look(Id: Integer; GoalX, GoalZ: Single; const Way: array of Single; Next: Integer; out First, Last: Integer): Boolean;
    { client: the points came for a unit with this goal }
    procedure Put(Id: Integer; GoalX, GoalZ: Single; const Way: array of Single; Now_: QWord);
    { client: it has made a plan of its own to this goal. True: Way is to be taken instead }
    function Get(Id: Integer; GoalX, GoalZ: Single; Now_: QWord; out Way: TSyncWay): Boolean;
  end;

var
  SyncWays: TSyncWays;

{ ---- the ray that never ends }

const
  cSyncRayHeight = 1000;             { no unit is as high as this, or as far outside of the map }

{ StopEndlessRay: Pos, a point of a ray with the direction Dir over a map of Width * Height, is out of the reach of all
  units and moves further away. A ray that rises almost straight never leaves its cell, and from 2^21 on a step of 0.1
  does not change a Single any more: RayCastObjects would never end (port/DESYNC.md, 11.12). Counts itself. }
function SyncRayIsOut(PosX, PosY, PosZ, DirX, DirY, DirZ, Width, Height: Single): Boolean;

implementation

const
  cHeader = 14;                      { of a package, XRecordPackage }
  cMaxPlayers = 12;                  { gc_MaxPlayerCount }
  cActionFill = 3;                   { gc_playersquad_action_fill }
  cActionDisband = 4;                { gc_playersquad_action_disband }
  cActionStandGround = 6;            { gc_playersquad_action_standground }
  { ReadMove: direction 4 + 4, two Booleans, mode 4, count 4, then 12 bytes for each unit (id, x, z) }
  cMoveCount = 14;
  cMoveUnits = 18;
  cMoveUnitSize = 12;

function SyncLeavesBlowEnd(const State: AnsiString; GameMode, LanMode: Byte; InPackage: Boolean): Boolean;
begin
  Result := SyncGuardOn[sgKeepHostTarget] and (GameMode = cSyncNetGame) and (LanMode = cSyncClient)
    and SameText(State, cSyncBlowEnd);
  if not Result then Exit;
  Inc(SyncGuardCount[sgKeepHostTarget].Acted);
  if InPackage then Inc(SyncGuardCount[sgKeepHostTarget].Second);
end;

function SyncKeepsBlowSpeed(TagBefore, TagNow: Integer; Before, Now: Single; GameMode, LanMode: Byte): Boolean;
begin
  Result := SyncGuardOn[sgKeepBlowSpeed] and (TagBefore and TagNow and cSyncTagAttack <> 0) and (Now <> Before)
    and (GameMode = cSyncNetGame) and (LanMode = cSyncClient);
  if Result then
    Inc(SyncGuardCount[sgKeepBlowSpeed].Acted);
end;

function SyncTargetFlags(Tag: Integer; Flags: Byte; HasTarget: Boolean): Byte;
begin
  Result := Flags;
  if not SyncGuardOn[sgRepeatTarget] or not HasTarget or (Tag and cSyncTagAttack = 0) or (Flags and 1 <> 0) then Exit;
  Result := Flags or 1;
  Inc(SyncGuardCount[sgRepeatTarget].Acted);
  Inc(SyncGuardCount[sgRepeatTarget].Bytes, 3);
end;

function SyncHoldsBlow(const State: AnsiString; GameMode, LanMode: Byte; InPackage: Boolean): Boolean;
begin
  Result := SyncGuardOn[sgHoldBlow] and not InPackage and (GameMode = cSyncNetGame) and (LanMode = cSyncClient)
    and SameText(State, cSyncBlow);
  if Result then
    Inc(SyncGuardCount[sgHoldBlow].Acted);
end;

function SyncGuardAny: Boolean;
var
  G: TSyncGuard;
begin
  Result := True;
  for G := Low(TSyncGuard) to High(TSyncGuard) do
    if SyncGuardOn[G] then Exit;
  Result := False;
end;

function SyncGuardSummary: string;
var
  G: TSyncGuard;
begin
  Result := '';
  if not SyncGuardAny then Exit;
  Result := Format('SyncGuard: %d game packages, %d bytes sent', [SyncGuardPackages, SyncGuardBytes]);
  for G := Low(TSyncGuard) to High(TSyncGuard) do
    if SyncGuardOn[G] then
      with SyncGuardCount[G] do
      begin
        Result := Result + sLineBreak + Format('SyncGuard %s: %d %s', [cSyncGuardName[G], Acted, cSyncGuardText[G][0]]);
        if cSyncGuardText[G][1] <> '' then
          Result := Result + Format(', %d %s', [Second, cSyncGuardText[G][1]]);
        Result := Result + Format('; %d packages and %d bytes more', [Packages, Bytes]);
      end;
end;

procedure SyncGuardReset;
begin
  FillChar(SyncGuardCount, SizeOf(SyncGuardCount), 0);
  SyncGuardPackages := 0;
  SyncGuardBytes := 0;
end;

{ ---------------------------------------------------------------- bytes }

function ByteAt(P: TXPackage; Pos: Integer): Byte; inline;
begin
  Result := P.FBuffer[cHeader + Pos];
end;

function WordAt(P: TXPackage; Pos: Integer): Word; inline;
begin
  Result := PWord(@P.FBuffer[cHeader + Pos])^;
end;

function IntAt(P: TXPackage; Pos: Integer): LongInt; inline;
begin
  Result := PLongInt(@P.FBuffer[cHeader + Pos])^;
end;

{ ---------------------------------------------------------------- the order of the actions }

function SyncActionKind(OwnerKind: Byte; const StateName: AnsiString): TSyncAction;
begin
  Result := saOther;
  if StateName = 'ReadLanSyncData' then
  begin
    if OwnerKind in [3, 5] then Result := saCounters;
  end
  else if OwnerKind = 3 then
    if (StateName = 'ReadNew') or (StateName = 'ReadNewP') or (StateName = 'ReadProj') then
      Result := saCreation
    else if StateName = 'ReadSquadNew' then
      Result := saSquad
    else if StateName = 'ReadSquadListAction' then
      Result := saSquadList;
end;

procedure TSyncActionList.Clear;
begin
  FCount := 0;
  FPackage := nil;
end;

procedure TSyncActionList.Note(P: TXPackage; Start: Integer; Kind: TSyncAction);
begin
  { another package, or the same object used again: the list begins anew }
  if (P <> FPackage) or ((FCount > 0) and (FItems[FCount - 1].Start + FItems[FCount - 1].Size > Start)) then
    FCount := 0;
  FPackage := P;
  if FCount = Length(FItems) then SetLength(FItems, FCount * 2 + 64);
  FItems[FCount].Start := Start;
  FItems[FCount].Size := P.Sub_005B3E30 - Start;
  FItems[FCount].Kind := Kind;
  Inc(FCount);
end;

{ The first bytes of a script action: 0, owner kind, owner, state, 0. The owner is one byte for a player (3) and is
  left out for the map (5). The states of the world (progress.aix: ReadLanSyncData, ReadRes) belong to a player with
  the name "progress". }
function HeadSize(P: TXPackage; Start: Integer): Integer;
begin
  if ByteAt(P, Start + 1) = 5 then Result := 4 else Result := 5;
end;

{ The squads of the counter action A (ReadLanSyncData) that a later squad action L of the same package removes
  (disband) or sets back (stand ground off) are taken out of it: behind L they would be unknown or wrong.
  Out: the bytes of the changed action; Known False: the action is not built as expected and must stay where it is.
  Entries: the number of squads left in it. }
procedure CountersWithout(P: TXPackage; const A: TSyncActionPlace;
  const Later: array of TSyncActionPlace; out Bytes: TBytes; out Known: Boolean; out Entries: Integer);
var
  Pos, Last, I, J, K, N, Size, CountAt, Kept, From: Integer;
  Who: Word;
  Fields: Byte;

  function Need(Count: Integer): Boolean;
  begin
    Result := (Count >= 0) and (Pos + Count <= Last);
  end;

  procedure Copy_(Start, Count: Integer);
  begin
    if Count > 0 then
    begin
      Move(P.FBuffer[cHeader + Start], Bytes[Size], Count);
      Inc(Size, Count);
    end;
  end;

  function Touched(Player, Squad: Integer): Boolean;
  var
    M, Q, F, E, C: Integer;
  begin
    Result := False;
    for M := 0 to High(Later) do
      if Later[M].Kind = saSquadList then
      begin
        { head: 0, 3, player, state, 0; fields: Boolean, action 4, Boolean, form 4, count 4, squads }
        F := Later[M].Start + 5;
        E := Later[M].Start + Later[M].Size;
        if ByteAt(P, Later[M].Start + 2) <> Player then Continue;
        if F + 14 > E then Continue;
        case IntAt(P, F + 1) of
          cActionDisband: ;
          cActionStandGround: if ByteAt(P, F + 5) <> 0 then Continue;
        else
          Continue;
        end;
        C := IntAt(P, F + 10);
        if (C < 0) or (C > (E - F - 14) div 4) then Continue;
        for Q := 0 to C - 1 do
          if IntAt(P, F + 14 + 4 * Q) = Squad then Exit(True);
      end;
  end;

begin
  Known := False;
  Entries := 0;
  Size := 0;
  SetLength(Bytes, A.Size);
  Pos := A.Start + HeadSize(P, A.Start);
  Last := A.Start + A.Size;
  if not Need(2) then Exit;
  Who := WordAt(P, Pos);
  Inc(Pos, 2);
  for I := 0 to cMaxPlayers - 1 do
    if (Who and (1 shl I)) <> 0 then
    begin
      if not Need(1) then Exit;
      Fields := ByteAt(P, Pos);
      Inc(Pos);
      if Fields <> 0 then
      begin
        Inc(Pos);                                        { the player's number }
        for J := 0 to 7 do
          if (Fields and (1 shl J)) <> 0 then Inc(Pos, 2);
      end;
    end;
  if not Need(0) then Exit;
  Copy_(A.Start, Pos - A.Start);
  for I := 0 to cMaxPlayers - 1 do
  begin
    if not Need(4) then Exit;
    N := IntAt(P, Pos);
    CountAt := Size;
    Copy_(Pos, 4);
    Inc(Pos, 4);
    Kept := 0;
    for K := 0 to N - 1 do
    begin
      if not Need(5) then Exit;
      From := Pos;
      Inc(Pos, 5);
      if ByteAt(P, Pos - 1) = 0 then
      begin
        if not Need(2) then Exit;
        Inc(Pos, 2);
      end;
      if not Touched(I, IntAt(P, From)) then
      begin
        Copy_(From, Pos - From);
        Inc(Kept);
      end;
    end;
    PLongInt(@Bytes[CountAt])^ := Kept;
    Inc(Entries, Kept);
  end;
  if (Pos <> Last - 1) or (ByteAt(P, Pos) <> 1) then Exit;     { the closing byte }
  Copy_(Pos, 1);
  SetLength(Bytes, Size);
  Known := True;
end;

{ The order an original client can read with the least loss. It gives up a package at the first action it cannot read
  (0x734DF0), so what can fail goes behind what must not be lost:
  - ReadLanSyncData reads two more fields for a squad only if the client knows the squad, so one unknown squad makes it
    unreadable (3.7). It goes to the very end, behind action 9. It only writes the counters of the interface and the
    hold values of squads. After it in the package, only a squad action changes the same things on a client, and only
    by "disband" and "stand ground off": such squads are taken out of it. Action 9 only stores tags and targets, and
    the client carries them out after the whole package.
  - The two squad actions can raise an exception on a client (11.4, case 3). A creation (ReadNew, ReadNewP, ReadProj)
    that comes directly behind them goes before them. A creation reads and changes nothing of a squad, a squad action
    names its units by their ids and was written before the new object existed. The creations keep their own order, so
    the ids stay the same.
  Every other action keeps its place among the others. }
function TSyncActionList.Reorder(P: TXPackage): Boolean;
var
  Order: array of TSyncActionPlace;
  Tail: array of TBytes;
  NOrder, NTail, I, J, K, Pos, Size, Entries, Hopped: Integer;
  New, B: TBytes;
  Known: Boolean;

  procedure Add(const A: TSyncActionPlace);
  begin
    Order[NOrder] := A;
    Inc(NOrder);
  end;

  procedure AddGap(From, Till: Integer);                  { bytes of the engine's own actions }
  var
    A: TSyncActionPlace;
  begin
    if Till <= From then Exit;
    A.Start := From;
    A.Size := Till - From;
    A.Kind := saOther;
    Add(A);
  end;

begin
  Result := False;
  if (P <> FPackage) or (FCount = 0) then Exit;
  if FItems[FCount - 1].Start + FItems[FCount - 1].Size > P.Sub_005B3E30 then Exit;
  SetLength(Order, 2 * FCount + 1);
  SetLength(Tail, 0);
  NOrder := 0;
  NTail := 0;
  Pos := 0;
  Hopped := 0;
  for I := 0 to FCount - 1 do
  begin
    AddGap(Pos, FItems[I].Start);
    Pos := FItems[I].Start + FItems[I].Size;
    case FItems[I].Kind of
      saCounters:
        { the last thing of the package already: nothing to win }
        if Pos < P.Sub_005B3E30 then
        begin
          CountersWithout(P, FItems[I], Copy(FItems, I + 1, FCount - I - 1), B, Known, Entries);
          { without a squad it cannot fail and may stay; one that lost its squads cannot stay as it was }
          if Known and ((Entries > 0) or (Length(B) < FItems[I].Size)) then
          begin
            SetLength(Tail, NTail + 1);
            Tail[NTail] := B;
            Inc(NTail);
          end
          else
            Add(FItems[I]);
        end
        else
          Add(FItems[I]);
      saCreation:
        begin
          J := NOrder;
          while (J > 0) and (Order[J - 1].Kind in [saSquad, saSquadList]) do Dec(J);
          if J < NOrder then
          begin
            for K := NOrder downto J + 1 do Order[K] := Order[K - 1];
            Order[J] := FItems[I];
            Inc(NOrder);
            Inc(Hopped);
          end
          else
            Add(FItems[I]);
        end;
    else
      Add(FItems[I]);
    end;
  end;
  AddGap(Pos, P.Sub_005B3E30);                            { action 9 }
  if (NTail = 0) and (Hopped = 0) then Exit;
  Size := 0;
  SetLength(New, P.Sub_005B3E30);
  for I := 0 to NOrder - 1 do
  begin
    Move(P.FBuffer[cHeader + Order[I].Start], New[Size], Order[I].Size);
    Inc(Size, Order[I].Size);
  end;
  for I := 0 to NTail - 1 do
  begin
    Move(Tail[I][0], New[Size], Length(Tail[I]));
    Inc(Size, Length(Tail[I]));
  end;
  with SyncGuardCount[sgSplitRiskyActions] do
  begin
    Inc(Acted);
    Inc(Second, Hopped);
    Dec(Bytes, P.Sub_005B3E30 - Size);                    { squads that were taken out }
  end;
  { the head of the package stays, the payload is written anew }
  Move(New[0], P.FBuffer[cHeader], Size);
  PXPackageHeader(P.FBuffer)^.PayloadSize := Size;
  P.FPosition := cHeader + Size;
  Clear;
  Result := True;
end;

function TSyncActionList.FillOf(P: TXPackage; Players: LongWord): Integer;
var
  I, F, E, C: Integer;
begin
  Result := -1;
  if (P <> FPackage) or (FCount = 0) then Exit;
  if FItems[FCount - 1].Start + FItems[FCount - 1].Size > P.Sub_005B3E30 then Exit;
  for I := 0 to FCount - 1 do
    if FItems[I].Kind = saSquadList then
    begin
      { head: 0, 3, player, state, 0; fields: Boolean, action 4, Boolean, form 4, count 4, squads, count 4, units }
      F := FItems[I].Start + 5;
      E := FItems[I].Start + FItems[I].Size;
      if (F + 18 > E) or (ByteAt(P, F - 3) > 31) or (Players and (LongWord(1) shl ByteAt(P, F - 3)) = 0) then Continue;
      C := IntAt(P, F + 10);
      if (IntAt(P, F + 1) <> cActionFill) or (C < 0) or (C > (E - F - 18) div 4) then Continue;
      if IntAt(P, F + 14 + 4 * C) > 0 then Exit(I);
    end;
end;

function TSyncActionList.CutFrom(P: TXPackage; First, Till: Integer; Rest: TXPackage): Integer;
var
  I, Pos, Size, Count: Integer;
  New: TBytes;
  A: TSyncActionPlace;

  procedure Away(From, To_: Integer);
  begin
    if To_ > From then Rest.Sub_005B4620(P.FBuffer[cHeader + From], To_ - From);
  end;

  procedure Stay(From, To_: Integer);
  begin
    if To_ <= From then Exit;
    Move(P.FBuffer[cHeader + From], New[Size], To_ - From);
    Inc(Size, To_ - From);
  end;

begin
  SetLength(New, P.Sub_005B3E30);
  Size := 0;
  Stay(0, FItems[First].Start);
  Pos := Size;
  Count := First;
  for I := First to FCount - 1 do
  begin
    A := FItems[I];
    Away(Pos, A.Start);                                   { bytes of the engine's own actions }
    Pos := A.Start + A.Size;
    if A.Kind <> saCreation then
      Away(A.Start, Pos)
    else
    begin
      FItems[Count] := A;
      FItems[Count].Start := Size;
      Inc(Count);
      Stay(A.Start, Pos);
    end;
  end;
  FCount := Count;
  Away(Pos, Till);
  Stay(Till, P.Sub_005B3E30);
  Result := P.Sub_005B3E30 - Size;
  Move(New[0], P.FBuffer[cHeader], Size);
  P.FPosition := cHeader + Size;
  PXPackageHeader(P.FBuffer)^.PayloadSize := Size;
end;

{ ---------------------------------------------------------------- the squads of ReadLanSyncData }

procedure TSyncSquadReader.Start(P: TXPackage);
begin
  FPackage := P;
  FLeft := 0;
  FOpen := False;
end;

procedure TSyncSquadReader.Skip;
begin
  if not FOpen then Exit;
  FOpen := False;
  if not FPackage.Sub_005B40A8 then FPackage.Sub_005B41A4;
  Inc(SyncGuardCount[sgSkipUnknownSquads].Acted);
end;

procedure TSyncSquadReader.Stop;
begin
  if FPackage <> nil then Skip;
  FPackage := nil;
end;

function TSyncSquadReader.ReadInteger(P: TXPackage): Integer;
begin
  if (FPackage = nil) or (P <> FPackage) then Exit(P.Sub_005B415C);
  Skip;
  Result := P.Sub_005B415C;
  if FLeft > 0 then
  begin
    Dec(FLeft);
    FOpen := True;
  end
  else
    FLeft := Result;
end;

function TSyncSquadReader.ReadBoolean(P: TXPackage): Boolean;
begin
  if P = FPackage then FOpen := False;
  Result := P.Sub_005B40A8;
end;

{ ---------------------------------------------------------------- move orders }

{ the tail of a move order at Pos: the squad's id (Word), the player's number if the id is not 0, the closing byte 1.
  Result: its length, 0 when it is none }
function MoveTail(P: TXPackage; Pos: Integer): Integer;
var
  Last: Integer;
begin
  Result := 0;
  Last := P.Sub_005B3E30;
  if Pos + 3 > Last then Exit;
  if WordAt(P, Pos) = 0 then
  begin
    if ByteAt(P, Pos + 2) = 1 then Result := 3;
  end
  else if (Pos + 4 <= Last) and (ByteAt(P, Pos + 2) < cMaxPlayers) and (ByteAt(P, Pos + 3) = 1) then
    Result := 4;
end;

{ what follows a finished action: the end of the package or the id of the next action }
function ActionEnd(P: TXPackage; Pos: Integer): Boolean;
begin
  Result := (Pos = P.Sub_005B3E30) or ((Pos < P.Sub_005B3E30) and (ByteAt(P, Pos) <= 12));
end;

function SyncShortMove(P: TXPackage; Fields: Integer; out Announced: Integer): Integer;
var
  I, At, Tail: Integer;
begin
  Result := -1;
  Announced := 0;
  if (Fields < 0) or (Fields + cMoveUnits > P.Sub_005B3E30) then Exit;
  Announced := IntAt(P, Fields + cMoveCount);
  if Announced <= 0 then Exit;
  { as announced: the order is whole }
  if Announced <= (P.Sub_005B3E30 - Fields - cMoveUnits) div cMoveUnitSize then
  begin
    At := Fields + cMoveUnits + Announced * cMoveUnitSize;
    Tail := MoveTail(P, At);
    if (Tail > 0) and ActionEnd(P, At + Tail) then Exit;
  end;
  { Ids of units are below 2^24, so the fourth byte of an id is 0. In the tail of a squad's order the byte at the same
    place is the closing 1: the first such place is the end of the list, there is no second reading. }
  for I := 0 to Announced - 1 do
  begin
    At := Fields + cMoveUnits + I * cMoveUnitSize;
    if At + 3 > P.Sub_005B3E30 then Exit;
    Tail := MoveTail(P, At);
    if (Tail = 4) and ActionEnd(P, At + 4) then Exit(I);
    { without a squad the tail is certain only at the end of the package }
    if (Tail = 3) and (At + 3 = P.Sub_005B3E30) then Exit(I);
    if (At + cMoveUnitSize > P.Sub_005B3E30) or (ByteAt(P, At + 3) <> 0) then Exit;
  end;
end;

procedure SyncSetMoveCount(P: TXPackage; Fields, Count: Integer);
begin
  PLongInt(@P.FBuffer[cHeader + Fields + cMoveCount])^ := Count;
end;

function SyncFixOwnMove(P: TXPackage; Fields: Integer): Boolean;
var
  Announced, Written: Integer;
begin
  Written := SyncShortMove(P, Fields, Announced);
  Result := Written >= 0;
  if not Result then Exit;
  SyncSetMoveCount(P, Fields, Written);
  Inc(SyncGuardCount[sgFixOrderSize].Acted);
  Inc(SyncGuardCount[sgFixOrderSize].Second, Announced - Written);
end;

{ ---------------------------------------------------------------- attack orders }

{ kind, target (Integer), clear, lock (Boolean), number, ids (Integer). writeorder.inc }
function SyncDeadTarget(P: TXPackage; Fields: Integer; IsDead: TSyncTargetIsDead): Boolean;
var
  Kind, Target, Units: Integer;
begin
  Result := False;
  if (Fields < 0) or (P.Sub_005B3E30 < Fields + 14) then Exit;
  Move(P.FBuffer[cHeader + Fields], Kind, 4);
  if Kind <> cSyncOrderAttack then Exit;
  Move(P.FBuffer[cHeader + Fields + 4], Target, 4);
  Result := IsDead(Target);
  if not Result then Exit;
  Move(P.FBuffer[cHeader + Fields + 10], Units, 4);
  Inc(SyncGuardCount[sgSkipDeadTarget].Acted);
  Inc(SyncGuardCount[sgSkipDeadTarget].Second, Units);
end;

{ ---------------------------------------------------------------- new squads }

{ from the host (Boolean), player, kind of the men (string), formation, officer, drummer (Integer), two Booleans, squad,
  number, ids (Integer). writesquadnew.inc }
function SyncDeadOfficer(P: TXPackage; IsDead: TSyncTargetIsDead): Boolean;
var
  Start, Officer, Count: Integer;
begin
  Result := False;
  Start := P.FReadPosition;
  P.Sub_005B40A8;
  P.Sub_005B415C;
  P.Sub_005B4194;
  P.Sub_005B415C;
  Officer := P.Sub_005B415C;
  P.Sub_005B415C;
  P.Sub_005B40A8;
  P.Sub_005B40A8;
  P.Sub_005B415C;
  Count := P.Sub_005B415C;
  { whole, with the closing 1 of the action behind it }
  if (Count >= 0) and (Count < (P.Sub_005B3E30 - P.FReadPosition + 3) div 4)
    and (ByteAt(P, P.FReadPosition + 4 * Count) = 1) then
    Result := (Officer <> 0) and IsDead(Officer);
  if Result then
  begin
    P.Sub_005B4084(P.FReadPosition + 4 * Count);
    Inc(SyncGuardCount[sgSkipDeadOfficer].Acted);
  end
  else
    P.Sub_005B4084(Start);
end;

{ ---------------------------------------------------------------- resources }

{ 0, 3, player, state, 0; players (Word); for each of them: changed (Byte), as a difference (Byte), the values as
  LongInt; 1. readres.inc }
function SyncWriteResources(P: TXPackage; Player, State: Byte; const Value: TSyncResourceValues): Integer;
var
  I, J: Integer;
  Who: Word;
begin
  Result := 0;
  Who := 0;
  for I := 0 to High(Value) do
    for J := 0 to High(Value[I]) do
      if Value[I, J] <> 0 then Who := Who or (1 shl I);
  if Who = 0 then Exit;
  P.Sub_005B4838(0);
  P.Sub_005B4838(3);
  P.Sub_005B4838(Player);
  P.Sub_005B4838(State);
  P.Sub_005B4838(0);
  P.Sub_005B4860(Who);
  for I := 0 to High(Value) do
    if (Who and (1 shl I)) <> 0 then
    begin
      P.Sub_005B4838($7F);
      P.Sub_005B4838(0);
      for J := 0 to High(Value[I]) do
      begin
        P.Sub_005B4774(Value[I, J]);
        Inc(Result);
      end;
    end;
  P.Sub_005B4838(1);
end;

{ ---------------------------------------------------------------- deaths }

procedure TSyncDeaths.Clear;
begin
  FCount := 0;
end;

procedure TSyncDeaths.Add(Id: Integer; Due: Double);
var
  I: Integer;
begin
  if FCount = Length(FId) then
  begin
    SetLength(FId, FCount * 2 + 64);
    SetLength(FDue, Length(FId));
  end;
  I := FCount;
  while (I > 0) and (FDue[I - 1] > Due) do
  begin
    FId[I] := FId[I - 1];
    FDue[I] := FDue[I - 1];
    Dec(I);
  end;
  FId[I] := Id;
  FDue[I] := Due;
  Inc(FCount);
end;

function TSyncDeaths.Take(Now_: Double; out Id: Integer): Boolean;
begin
  Id := 0;
  Result := (FCount > 0) and (FDue[0] <= Now_);
  if not Result then Exit;
  Id := FId[0];
  Dec(FCount);
  Move(FId[1], FId[0], FCount * SizeOf(FId[0]));
  Move(FDue[1], FDue[0], FCount * SizeOf(FDue[0]));
end;

{ ---------------------------------------------------------------- hit points }

procedure TSyncTargets.Clear;
begin
  FCount := 0;
  FSorted := True;
end;

procedure TSyncTargets.Add(P: Pointer);
begin
  if P = nil then Exit;
  if FCount = Length(FItems) then SetLength(FItems, FCount * 2 + 256);
  FItems[FCount] := P;
  Inc(FCount);
  FSorted := False;
end;

function TSyncTargets.Has(P: Pointer): Boolean;

  procedure Sort(L, H: Integer);
  var
    I, J: Integer;
    M, T: Pointer;
  begin
    while L < H do
    begin
      I := L; J := H;
      M := FItems[(L + H) div 2];
      repeat
        while PtrUInt(FItems[I]) < PtrUInt(M) do Inc(I);
        while PtrUInt(FItems[J]) > PtrUInt(M) do Dec(J);
        if I <= J then
        begin
          T := FItems[I]; FItems[I] := FItems[J]; FItems[J] := T;
          Inc(I); Dec(J);
        end;
      until I > J;
      if J - L < H - I then
      begin
        Sort(L, J);
        L := I;
      end
      else
      begin
        Sort(I, H);
        H := J;
      end;
    end;
  end;

var
  L, H, M: Integer;
begin
  if not FSorted then Sort(0, FCount - 1);
  FSorted := True;
  L := 0;
  H := FCount - 1;
  while L <= H do
  begin
    M := (L + H) div 2;
    if FItems[M] = P then Exit(True);
    if PtrUInt(FItems[M]) < PtrUInt(P) then L := M + 1 else H := M - 1;
  end;
  Result := False;
end;

procedure TSyncHealth.Clear;
begin
  FCount := 0;
  FTurn := 0;
  FillChar(FNext, SizeOf(FNext), 0);
  FSent := nil;
  FFight := nil;
end;

procedure TSyncHealth.Start(Player, State: Byte);
begin
  FPlayer := Player;
  FState := State;
  FCount := 0;
end;

procedure TSyncHealth.Add(Id, Hp: Integer; Fights: Boolean);
begin
  if (Id <= 0) or (Hp <= 0) then Exit;
  if FCount = Length(FId) then
  begin
    SetLength(FId, FCount * 2 + 256);
    SetLength(FHp, Length(FId));
  end;
  if Id >= Length(FSent) then
  begin
    SetLength(FSent, Id * 2 + 256);
    SetLength(FFight, Length(FSent));
  end;
  FId[FCount] := Id;
  FHp[FCount] := Hp;
  Inc(FCount);
  if Fights or (FSent[Id] <> 0) and (FSent[Id] <> Hp) then FFight[Id] := FTurn + cSyncHealthFight;
end;

function TSyncHealth.Fighting: Integer;
var
  I: Integer;
begin
  Result := 0;
  for I := 0 to FCount - 1 do
    if FFight[FId[I]] > FTurn then Inc(Result);
end;

function TSyncHealth.WriteUnits(P: TXPackage): Integer;
var
  Max, Slow, Fights: Integer;
begin
  Max := FCount div 20;
  if Max < cSyncHealthUnits then Max := cSyncHealthUnits;
  if Max > cSyncHealthMost then Max := cSyncHealthMost;
  Slow := Max div 5;
  Fights := Fighting;
  if Fights > Max * 3 div 10 then Fights := Max * 3 div 10;
  Result := Write(P, Max - Slow - Fights, Max - Slow, Max, Max);
end;

function TSyncHealth.WriteBuildings(P: TXPackage): Integer;
begin
  Result := Write(P, cSyncHealthUnits div 3, cSyncHealthUnits * 2 div 3, cSyncHealthUnits,
    (FCount + cSyncBuildingRound - 1) div cSyncBuildingRound);
end;

{ The changed ones fill the package up to ToChanged units, the fighting ones up to ToFights, at most Others of all up
  to Max.
  0, 3, player, state, 0; count (LongInt); for each: id (LongInt), valid (Boolean), hit points (LongInt); 1 }
function TSyncHealth.Write(P: TXPackage; ToChanged, ToFights, Max, Others: Integer): Integer;
var
  Take: array of Boolean;

  { Kind 0: changed, 1: in a fight, 2: all. Goes once around, from the unit after the last one of this kind on }
  procedure Round(Kind, Till: Integer);
  var
    I, K, First, Id: Integer;
  begin
    First := 0;
    while (First < FCount) and (FId[First] <> FNext[Kind]) do Inc(First);
    if First = FCount then First := -1;                    { that unit is gone }
    for K := 1 to FCount do
    begin
      if Result >= Till then Exit;
      I := (First + K) mod FCount;
      if Take[I] then Continue;
      Id := FId[I];
      if (Kind = 0) and ((FSent[Id] = 0) or (FSent[Id] = FHp[I])) then Continue;
      if (Kind = 1) and (FFight[Id] <= FTurn) then Continue;
      Take[I] := True;
      Inc(Result);
      FNext[Kind] := Id;
    end;
  end;

var
  I: Integer;
begin
  Result := 0;
  if FCount = 0 then Exit;
  Take := nil;
  SetLength(Take, FCount);
  Round(0, ToChanged);
  Round(1, ToFights);
  if Result + Others < Max then Max := Result + Others;
  Round(2, Max);
  Inc(FTurn);
  if Result > 0 then
  begin
    P.Sub_005B4838(0);
    P.Sub_005B4838(3);
    P.Sub_005B4838(FPlayer);
    P.Sub_005B4838(FState);
    P.Sub_005B4838(0);
    P.Sub_005B4774(Result);
  end;
  for I := 0 to FCount - 1 do
    if Take[I] then
    begin
      P.Sub_005B4774(FId[I]);
      P.Sub_005B4838(1);
      P.Sub_005B4774(FHp[I]);
      FSent[FId[I]] := FHp[I];
    end
    else if FSent[FId[I]] = 0 then
      FSent[FId[I]] := FHp[I];                             { new: the clients made it with the same value }
  if Result > 0 then P.Sub_005B4838(1);
end;

{ ---------------------------------------------------------------- places }

function SyncWalkTag(Tag: Integer): Integer;
begin
  Result := Tag and not (cSyncTagStay or cSyncTagSync) or cSyncTagGo;
end;

procedure TSyncPlaces.Clear;
begin
  FUnits := nil;
end;

procedure TSyncPlaces.Start(Max: Integer);
begin
  FLeft := Max;
end;

function TSyncPlaces.Look(Id, Tag: Integer; AtX, AtZ, ToX, ToZ: Single; Now_: Double): Boolean;

  function Far(X1, Z1, X2, Z2, D: Single): Boolean;
  begin
    Result := Sqr(X1 - X2) + Sqr(Z1 - Z2) > Sqr(D);
  end;

begin
  Result := False;
  if Id <= 0 then Exit;
  if Id >= Length(FUnits) then SetLength(FUnits, Id * 2 + 256);
  with FUnits[Id] do
  begin
    if Tag and cSyncTagState and not cSyncTagLoad <> cSyncTagStands then
    begin
      Stands := False;
      if Tag and cSyncTagAttack <> 0 then Doubt := True;
      if Tag and (1 shl 4) <> 0 then                       { it walks }
      begin
        HasGoal := True;
        GoalX := ToX;
        GoalZ := ToZ;
      end;
      Exit;
    end;
    if not Stands or Far(X, Z, AtX, AtZ, 0.5) then
    begin
      if Stands then
        Doubt := True                                      { pushed }
      else if HasGoal and Far(GoalX, GoalZ, AtX, AtZ, 1) then
        Doubt := True;
      Stands := True;
      Sent := 0;
      Since := Now_;
      Slow := Now_ + cSyncPlaceSlow + Id mod 61;
      X := AtX;
      Z := AtZ;
      Exit;
    end;
    if (Now_ - Since < cSyncPlaceRest) or (FLeft <= 0) then Exit;
    Result := (Now_ >= Slow) or (Doubt and ((Sent = 0) or (Now_ - Last >= cSyncPlaceAgain)));
    if not Result then Exit;
    Dec(FLeft);
    if Sent < 2 then Inc(Sent);
    if Sent = 2 then Doubt := False;
    Last := Now_;
    Slow := Now_ + cSyncPlaceSlow;
  end;
end;

{ ---------------------------------------------------------------- the way of a unit }

function SyncStopsElsewhere(Tag: Integer; HasTarget: Boolean; AtX, AtZ, GoalX, GoalZ: Single): Boolean;
var
  D: Single;
begin
  Result := False;
  if not SyncGuardOn[sgOwnPlaceAtStop] or (Tag and (1 shl 29) = 0) or (Tag and (cSyncTagWalks or cSyncTagGo) <> 0)
    or (not HasTarget and (Tag and cSyncTagAttack <> 0)) then Exit;
  D := Sqr(AtX - GoalX) + Sqr(AtZ - GoalZ);
  Result := D > 0.01;
  if not Result then Exit;
  Inc(SyncGuardCount[sgOwnPlaceAtStop].Acted);
  if D > 16 then Inc(SyncGuardCount[sgOwnPlaceAtStop].Second);
end;

function SyncSectionMax(Max, Count: Integer; Seconds: Double): Integer;
var
  N: Double;
begin
  Result := Max;
  if not SyncGuardOn[sgEvenSteps] or (Count <= Max) then Exit;
  N := Count * Seconds / cSyncStepRound;
  if N >= Count then Result := Count
  else if N > Max then Result := Trunc(N) + 1;
  if Result > Max then Inc(SyncGuardCount[sgEvenSteps].Acted);
end;

constructor TSyncWays.Create;
begin
  inherited Create;
  InitCriticalSection(FLock);
end;

destructor TSyncWays.Destroy;
begin
  DoneCriticalSection(FLock);
  inherited Destroy;
end;

procedure TSyncWays.Clear;
begin
  EnterCriticalSection(FLock);
  FUnits := nil;
  LeaveCriticalSection(FLock);
end;

procedure TSyncWays.Need(Id: Integer);
begin
  if Id >= Length(FUnits) then SetLength(FUnits, Id * 2 + 256);
end;

function TSyncWays.Look(Id: Integer; GoalX, GoalZ: Single; const Way: array of Single; Next: Integer;
  out First, Last: Integer): Boolean;
var
  I, N: Integer;
  DX, DZ, L, D, Most: Single;
  New: Boolean;
begin
  Result := False;
  First := Next;
  N := Length(Way) div 2;
  Last := N - 2;                                           { the last one is the goal, which the client has }
  if (Id <= 0) or (N < 2) or (Next < 0) or (Next >= N) then Exit;
  if Sqr(Way[N * 2 - 2] - GoalX) + Sqr(Way[N * 2 - 1] - GoalZ) > 0.25 then Exit;    { still the way before }
  Need(Id);
  with FUnits[Id] do
  begin
    New := (N > Count) or (GoalX <> ToX) or (GoalZ <> ToZ) or (StartX <> Way[0]) or (StartZ <> Way[1]);
    Count := N;
    ToX := GoalX;
    ToZ := GoalZ;
    StartX := Way[0];
    StartZ := Way[1];
  end;
  if First = 0 then First := 1;                            { the place where it started }
  if not New or (Last < First) or (Last - First >= cSyncWayPoints) then Exit;
  DX := GoalX - Way[0];
  DZ := GoalZ - Way[1];
  L := Sqrt(DX * DX + DZ * DZ);
  Most := 0;
  for I := First to Last do
  begin
    if L < 0.1 then D := Sqrt(Sqr(Way[I * 2] - Way[0]) + Sqr(Way[I * 2 + 1] - Way[1]))
    else D := Abs((Way[I * 2] - Way[0]) * DZ - (Way[I * 2 + 1] - Way[1]) * DX) / L;
    if D > Most then Most := D;
  end;
  Result := Most > cSyncWayBend;
end;

procedure TSyncWays.Put(Id: Integer; GoalX, GoalZ: Single; const Way: array of Single; Now_: QWord);
begin
  if Id <= 0 then Exit;
  EnterCriticalSection(FLock);
  Need(Id);
  FUnits[Id].ToX := GoalX;
  FUnits[Id].ToZ := GoalZ;
  SetLength(FUnits[Id].Points, Length(Way));
  if Length(Way) > 0 then Move(Way[0], FUnits[Id].Points[0], Length(Way) * SizeOf(Single));
  FUnits[Id].At := Now_;
  LeaveCriticalSection(FLock);
end;

function TSyncWays.Get(Id: Integer; GoalX, GoalZ: Single; Now_: QWord; out Way: TSyncWay): Boolean;
begin
  Way := nil;
  Result := False;
  if Id <= 0 then Exit;
  EnterCriticalSection(FLock);
  Result := (Id < Length(FUnits)) and (FUnits[Id].At <> 0) and (Now_ - FUnits[Id].At <= cSyncWayMs)
    and (Sqr(FUnits[Id].ToX - GoalX) + Sqr(FUnits[Id].ToZ - GoalZ) < 0.01);
  if Result then Way := Copy(FUnits[Id].Points);
  LeaveCriticalSection(FLock);
end;

{ ---------------------------------------------------------------- the ray that never ends }

function SyncRayIsOut(PosX, PosY, PosZ, DirX, DirY, DirZ, Width, Height: Single): Boolean;
begin
  Result := ((Abs(PosY) > cSyncRayHeight) and (PosY * DirY > 0))
    or ((Abs(PosX) > Width * 0.5 + cSyncRayHeight) and (PosX * DirX > 0))
    or ((Abs(PosZ) > Height * 0.5 + cSyncRayHeight) and (PosZ * DirZ > 0));
  if Result then Inc(SyncGuardCount[sgStopEndlessRay].Acted);
end;

initialization
  SyncWays := TSyncWays.Create;
finalization
  FreeAndNil(SyncWays);
end.
