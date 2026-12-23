unit TestSyncGuard;
{ The protections against desynchronisation (OC3SyncGuard) on made-up packages.
  The order of the actions is checked with a small model of a client: it reads a package as the scripts of the game
  do (readnew.inc, readsquadnew.inc, readsquadlistaction.inc, readlansyncdata.inc, and action 9 of 0x73503C) and
  keeps what they keep. A package and its reordered twin must leave the same client. }

{$I oc3.inc}

interface

uses
  Classes, SysUtils, fpcunit, testregistry, OC3SyncGuard, XRecordPackage, XRecordManager, XProject,
  XDMScript, XStateMachine, XProperty, XAnimation,
  XLan, ScktComp, WinSock2, XRenderer, XSpacePartition, XGameObject, OSWPersistentClasses, OSWVectorTypes;

type
  TTestSyncGuard = class(TTestCase)
  protected
    procedure SetUp; override;
    procedure TearDown; override;
  published
    procedure TestNamesAndSwitches;
    procedure TestShortMoveIsFound;
    procedure TestWholeMoveIsLeftAlone;
    procedure TestOtherFormsAreLeftAlone;
    procedure TestOwnMoveIsCorrected;
    procedure TestCountersGoToTheEnd;
    procedure TestSquadsTakenOut;
    procedure TestCreationBeforeSquadAction;
    procedure TestNothingToDo;
    procedure TestSameClientAfterwards;
    procedure TestUnknownSquadCostsOnlyItself;
    procedure TestBadClientPackageDoesNotStopTheHost;
    procedure TestOneQueueKeepsTheStreamWhole;
    procedure TestStoppedClientHoldsUpNobody;
    procedure TestSocketGoesWhileItsLineIsFull;
    procedure TestLostConnectionEndsItsLine;
    procedure TestExactResources;
    procedure TestTimeMessages;
    procedure TestDeathsAreDueInOrder;
    procedure TestDeathTagGoesOutAgain;
    procedure TestEndlessRayEnds;
    procedure TestUnitHealth;
    procedure TestTargets;
    procedure TestFillIsFound;
    procedure TestUnknownSquadIsSkipped;
    procedure TestFillGoesToASecondPackage;
    procedure TestWhoWalksToTheHostsPlace;
    procedure TestStopNamesTheUnitsPlace;
    procedure TestStepsAreTheSameEverywhere;
    procedure TestHostSendsItsWay;
    procedure TestOrderAgainstTheDead;
    procedure TestHostKeepsOrderAgainstTheDead;
    procedure TestSquadOfADeadOfficer;
    procedure TestBlowEndIsLeftToTheHost;
    procedure TestBlowKeepsItsSpeed;
    procedure TestAttackCarriesItsTarget;
    procedure TestBlowIsHeld;
    procedure TestAnimationLeavesBlowEndOut;
    procedure TestSizeInTheHeaderIsNotTrusted;
    procedure TestBigPackageArrivesWhole;
    procedure TestCountOfActionNineEnds;
    procedure TestCountOfTheLobbyEnds;
  end;

implementation

uses debug;

type
  TBuilder = class
    P: TXPackageWriter;
    L: TSyncActionList;
    constructor Create;
    destructor Destroy; override;
    procedure B(V: Byte);
    procedure W(V: Word);
    procedure I(V: Integer);
    procedure Head(Player, State: Byte);
    procedure Done(Start: Integer; Kind: TSyncAction);
    procedure New(Player: Byte; Id: Integer);
    procedure SquadNew(Player: Byte; Squad: Integer);
    procedure SquadAction(Player: Byte; Action: Integer; State: Boolean; const Squads: array of Integer);
    procedure Fill(Player: Byte; Squad: Integer; const Units: array of Integer);
    procedure Counters(const Players, Squads, Times: array of Integer);     { Time -1: in hold }
    procedure WorldHead(State: Byte);
    procedure Order(Id: Integer);
    procedure Tags(const Ids: array of Integer);
    function Hex: string;
  end;

const
  { state numbers of the model }
  stNew = 1; stSquadNew = 2; stSquadList = 3; stOrder = 4; stCounters = 5;

var
  WorldOwner: Byte = 3;    { of the world's states: 3 the player "progress", as in the game; 5 the map }

constructor TBuilder.Create;
begin
  P := XRecordPackage.Sub_005B3D08;
  P.Sub_005B4544(1200);
  L := TSyncActionList.Create;
end;

destructor TBuilder.Destroy;
begin
  XRecordPackage.Sub_005B3D2C(P);
  L.Free;
  inherited Destroy;
end;

procedure TBuilder.B(V: Byte); begin P.Sub_005B4838(V); end;
procedure TBuilder.W(V: Word); begin P.Sub_005B4860(V); end;
procedure TBuilder.I(V: Integer); begin P.Sub_005B4774(V); end;
procedure TBuilder.Head(Player, State: Byte); begin B(0); B(3); B(Player); B(State); B(0); end;

procedure TBuilder.WorldHead(State: Byte);
begin
  B(0); B(WorldOwner);
  if WorldOwner = 3 then B(14);
  B(State); B(0);
end;

procedure TBuilder.Done(Start: Integer; Kind: TSyncAction);
begin
  B(1);
  L.Note(P, Start, Kind);
end;

procedure TBuilder.New(Player: Byte; Id: Integer);
var S: Integer;
begin
  S := P.Sub_005B3E30; Head(Player, stNew); I(Id); Done(S, saCreation);
end;

procedure TBuilder.SquadNew(Player: Byte; Squad: Integer);
var S: Integer;
begin
  S := P.Sub_005B3E30; Head(Player, stSquadNew); I(Squad); Done(S, saSquad);
end;

procedure TBuilder.SquadAction(Player: Byte; Action: Integer; State: Boolean; const Squads: array of Integer);
var S, J: Integer;
begin
  S := P.Sub_005B3E30;
  Head(Player, stSquadList);
  B(1); I(Action); B(Ord(State)); I(0); I(Length(Squads));
  for J := 0 to High(Squads) do I(Squads[J]);
  I(0);
  Done(S, saSquadList);
end;

procedure TBuilder.Fill(Player: Byte; Squad: Integer; const Units: array of Integer);
var S, J: Integer;
begin
  S := P.Sub_005B3E30;
  Head(Player, stSquadList);
  B(1); I(3); B(1); I(0); I(1); I(Squad); I(Length(Units));
  for J := 0 to High(Units) do I(Units[J]);
  Done(S, saSquadList);
end;

procedure TBuilder.Counters(const Players, Squads, Times: array of Integer);
var S, J, K, N: Integer;
begin
  S := P.Sub_005B3E30;
  WorldHead(stCounters);
  W(1 shl 2);                              { player 2: the first and the last counter }
  N := Length(Squads);
  for K := 0 to High(Times) do Inc(N, Times[K] + 1);
  B($81); B(2); W(7); W(N);
  for J := 0 to 11 do
  begin
    N := 0;
    for K := 0 to High(Players) do if Players[K] = J then Inc(N);
    I(N);
    for K := 0 to High(Players) do
      if Players[K] = J then
      begin
        I(Squads[K]);
        if Times[K] < 0 then B(1) else begin B(0); W(Times[K]); end;
      end;
  end;
  Done(S, saCounters);
end;

procedure TBuilder.Order(Id: Integer);
var S: Integer;
begin
  S := P.Sub_005B3E30; Head(0, stOrder); I(Id); Done(S, saOther);
end;

procedure TBuilder.Tags(const Ids: array of Integer);
var J: Integer;
begin
  B(9); P.Sub_005B4788(12345); I(Length(Ids));
  for J := 0 to High(Ids) do begin P.Sub_005B4788(Ids[J]); B(8); I(Ids[J] * 3); end;
end;

function HexOf(P: TXPackage): string;
var J: Integer;
begin
  Result := '';
  for J := 0 to P.FPosition - 1 do Result := Result + IntToHex(P.FBuffer[J], 2);
end;

function TBuilder.Hex: string; begin Result := HexOf(P); end;

{ ---- the model of a client. Squads: "player/id=hold,time;" sorted; the rest in the order of its happening }

type
  TClient = class
    Squads, Units, Orders, Tag: TStringList;
    Counter: string;
    constructor Create;
    destructor Destroy; override;
    function Read(P: TXPackage): Boolean;
    function Text: string;
  end;

constructor TClient.Create;
begin
  Squads := TStringList.Create; Units := TStringList.Create;
  Orders := TStringList.Create; Tag := TStringList.Create;
end;

destructor TClient.Destroy;
begin
  Squads.Free; Units.Free; Orders.Free; Tag.Free;
  inherited Destroy;
end;

function Key(Player, Squad: Integer): string; begin Result := Format('%d/%d', [Player, Squad]); end;

function TClient.Read(P: TXPackage): Boolean;
var
  Id, Kind, Pl, St, X, K, C: Byte;
  J, M, N, A: Integer;
  S: string;
  Who: Word;
begin
  P.Sub_005B4084(0);
  Result := False;
  while P.Sub_005B3E84(Id, 1) do
  begin
    if Id = 9 then
    begin
      P.Sub_005B4170;
      for J := P.Sub_005B415C - 1 downto 0 do
      begin
        N := P.Sub_005B4170; P.Sub_005B40BC; Tag.Add(Format('%d:%d', [N, P.Sub_005B415C]));
      end;
      Continue;
    end;
    if Id <> 0 then Exit;
    Kind := P.Sub_005B40BC;
    Pl := 255;
    if Kind = 3 then Pl := P.Sub_005B40BC;
    St := P.Sub_005B40BC;
    if P.Sub_005B40BC <> 0 then Exit;
    case St of
      stNew: Units.Add(Format('%d of %d', [P.Sub_005B415C, Pl]));
      stSquadNew: Squads.Values[Key(Pl, P.Sub_005B415C)] := '0,0,';
      stOrder: Orders.Add(IntToStr(P.Sub_005B415C) + ' after ' + IntToStr(Units.Count) + ' units');
      stSquadList:
        begin
          P.Sub_005B40BC; A := P.Sub_005B415C; X := P.Sub_005B40BC; P.Sub_005B415C;
          for J := P.Sub_005B415C - 1 downto 0 do
          begin
            S := Key(Pl, P.Sub_005B415C);
            M := Squads.IndexOfName(S);
            if M < 0 then Continue;
            if A = 4 then Squads.Delete(M)
            else if (A = 6) and (X = 0) then Squads.Values[S] := '0,0,' + IntToStr(A)
            else Squads.Values[S] := Squads.ValueFromIndex[M] + IntToStr(A);
          end;
          for J := P.Sub_005B415C - 1 downto 0 do P.Sub_005B415C;
        end;
      stCounters:
        begin
          Who := P.Sub_005B41A4;
          for J := 0 to 11 do
            if (Who and (1 shl J)) <> 0 then
            begin
              K := P.Sub_005B40BC;
              if K > 0 then
              begin
                Counter := IntToStr(P.Sub_005B40BC) + ':';
                for C := 0 to 7 do
                  if (K and (1 shl C)) <> 0 then Counter := Counter + IntToStr(P.Sub_005B41A4) + ',';
              end;
            end;
          for J := 0 to 11 do
          begin
            N := P.Sub_005B415C;
            for M := 0 to N - 1 do
            begin
              S := Key(J, P.Sub_005B415C);
              A := Squads.IndexOfName(S);
              if A < 0 then Continue;                       { nothing more is read: readlansyncdata.inc:49-61 }
              { hold and time stand before the list of squad actions done, "h,t,actions" }
              Who := Pos(',', Squads.ValueFromIndex[A]);
              if P.Sub_005B40BC <> 0 then
                Squads.Values[S] := '1,255,' + Copy(Squads.ValueFromIndex[A], Pos(',', Copy(Squads.ValueFromIndex[A],
                  Who + 1, 99)) + Who + 1, 99)
              else
                Squads.Values[S] := Copy(Squads.ValueFromIndex[A], 1, Who) + IntToStr(P.Sub_005B41A4) + ',' +
                  Copy(Squads.ValueFromIndex[A], Pos(',', Copy(Squads.ValueFromIndex[A], Who + 1, 99)) + Who + 1, 99);
            end;
          end;
        end;
    end;
    if P.Sub_005B40BC <> 1 then Exit;
  end;
  Result := True;
end;

function TClient.Text: string;
begin
  Squads.Sort;
  Result := 'squads ' + Squads.CommaText + ' units ' + Units.CommaText + ' orders ' + Orders.CommaText + ' tags ' +
    Tag.CommaText + ' counters ' + Counter;
end;

{ ---- move orders }

function Move_(Announced, Written, Squad: Integer; const More: string): TXPackageWriter;
var
  J: Integer;
begin
  Result := XRecordPackage.Sub_005B3D08;
  Result.Sub_005B4544(1200);
  Result.Sub_005B4838(0); Result.Sub_005B4838(3); Result.Sub_005B4838(1); Result.Sub_005B4838(11);
  Result.Sub_005B4838(0);
  Result.Sub_005B468C(1); Result.Sub_005B468C(0);
  Result.Sub_005B4838(0); Result.Sub_005B4838(1);
  Result.Sub_005B4774(2);
  Result.Sub_005B4774(Announced);
  for J := 1 to Written do
  begin
    Result.Sub_005B4774(J * 70001); Result.Sub_005B468C(J * 1.5); Result.Sub_005B468C(-J);
  end;
  Result.Sub_005B4860(Squad);
  if Squad > 0 then Result.Sub_005B4838(1);
  Result.Sub_005B4838(1);
  for J := 1 to Length(More) do Result.Sub_005B4838(Ord(More[J]));
end;

procedure TTestSyncGuard.SetUp;
begin
  FillChar(SyncGuardOn, SizeOf(SyncGuardOn), 0);
  WorldOwner := 3;
  SyncGuardReset;
end;

procedure TTestSyncGuard.TearDown;
begin
  SetUp;
end;

procedure TTestSyncGuard.TestNamesAndSwitches;
begin
  AssertFalse('all off by default', SyncGuardAny);
  AssertEquals('nothing to say', '', SyncGuardSummary);
  AssertEquals('SkipBadClientOrder', cSyncGuardName[sgSkipBadClientOrder]);
  AssertEquals('StopEndlessRay', cSyncGuardName[sgStopEndlessRay]);
  AssertTrue('the counters belong to the player "progress"', SyncActionKind(3, 'ReadLanSyncData') = saCounters);
  AssertTrue(SyncActionKind(5, 'ReadLanSyncData') = saCounters);
  AssertTrue(SyncActionKind(3, 'ReadNew') = saCreation);
  AssertTrue(SyncActionKind(2, 'ReadNew') = saOther);
  SyncGuardOn[sgSplitRiskyActions] := True;
  AssertTrue(SyncGuardAny);
  AssertTrue('its line', Pos('SyncGuard SplitRiskyActions: 0 ', SyncGuardSummary) > 0);
  AssertEquals('only its line', 0, Pos('RepeatDeaths', SyncGuardSummary));
end;

procedure TTestSyncGuard.TestShortMoveIsFound;
const
  { nothing, another player's action, action 9 behind the order }
  cMore: array[0..2] of string = ('', #0#3#1#11#0'xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx', #9#1#2#3#0#0#0#0);
var
  P: TXPackageWriter;
  M, Missing, Written, Announced: Integer;
begin
  for M := 0 to 2 do
    for Missing := 1 to 3 do
      for Written := 0 to 40 do
      begin
        P := Move_(Written + Missing, Written, 258, cMore[M]);
        AssertEquals(Format('%d written, %d missing, tail %d', [Written, Missing, M]), Written,
          SyncShortMove(P, 5, Announced));
        AssertEquals(Written + Missing, Announced);
        SyncSetMoveCount(P, 5, Written);
        AssertEquals('now whole', -1, SyncShortMove(P, 5, Announced));
        XRecordPackage.Sub_005B3D2C(P);
      end;
end;

procedure TTestSyncGuard.TestWholeMoveIsLeftAlone;
var
  P: TXPackageWriter;
  N, Q, Announced: Integer;
begin
  for Q := 0 to 1 do
    for N := 1 to 60 do
    begin
      P := Move_(N, N, Q * 9, #0#3#1);
      AssertEquals(-1, SyncShortMove(P, 5, Announced));
      XRecordPackage.Sub_005B3D2C(P);
    end;
end;

procedure TTestSyncGuard.TestOtherFormsAreLeftAlone;
var
  P: TXPackageWriter;
  Announced, J: Integer;
begin
  { no squad and more behind it: the end of the list is not certain }
  P := Move_(5, 4, 0, #0#3#1#11#0'xxxxxxxxxxxxxxxxxxxxxxxxxxxxxx');
  AssertEquals(-1, SyncShortMove(P, 5, Announced));
  XRecordPackage.Sub_005B3D2C(P);
  { no squad, at the end: certain }
  P := Move_(5, 4, 0, '');
  AssertEquals(4, SyncShortMove(P, 5, Announced));
  XRecordPackage.Sub_005B3D2C(P);
  { cut off anywhere: no reading behind the end }
  for J := 0 to 60 do
  begin
    P := Move_(9, 5, 7, '');
    PXPackageHeader(P.FBuffer)^.PayloadSize := J;
    P.FPosition := J + 14;
    AssertEquals(-1, SyncShortMove(P, 5, Announced));
    XRecordPackage.Sub_005B3D2C(P);
  end;
end;

procedure TTestSyncGuard.TestOwnMoveIsCorrected;
var
  P, Q: TXPackageWriter;
begin
  P := Move_(36, 35, 7, '');
  Q := Move_(35, 35, 7, '');
  AssertTrue(SyncFixOwnMove(P, 5));
  AssertEquals('as a client that counted right', HexOf(Q), HexOf(P));
  AssertFalse('nothing more to do', SyncFixOwnMove(P, 5));
  AssertEquals(1, Integer(SyncGuardCount[sgFixOrderSize].Acted));
  XRecordPackage.Sub_005B3D2C(P);
  XRecordPackage.Sub_005B3D2C(Q);
end;

{ ---- the order of the actions }

procedure TTestSyncGuard.TestCountersGoToTheEnd;
var
  A, E: TBuilder;
begin
  A := TBuilder.Create;
  E := TBuilder.Create;
  A.Order(5); A.Counters([1, 1, 3], [10, 11, 4], [0, -1, 77]); A.New(1, 100); A.Tags([5, 6]);
  E.Order(5); E.New(1, 100); E.Tags([5, 6]); E.Counters([1, 1, 3], [10, 11, 4], [0, -1, 77]);
  AssertTrue(A.L.Reorder(A.P));
  AssertEquals(E.Hex, A.Hex);
  AssertEquals(1, Integer(SyncGuardCount[sgSplitRiskyActions].Acted));
  AssertEquals('no more bytes', 0, Integer(SyncGuardCount[sgSplitRiskyActions].Bytes));
  A.Free;
  E.Free;
end;

procedure TTestSyncGuard.TestSquadsTakenOut;
var
  A: TBuilder;
  C: TClient;
begin
  A := TBuilder.Create;
  C := TClient.Create;
  C.Squads.Values[Key(1, 10)] := '0,0,'; C.Squads.Values[Key(1, 11)] := '0,0,'; C.Squads.Values[Key(2, 10)] := '0,0,';
  A.Counters([1, 1, 2], [10, 11, 10], [50, -1, 60]);
  A.SquadAction(1, 4, False, [10]);                         { disbanded }
  A.SquadAction(1, 6, False, [11]);                         { stand ground off }
  A.Tags([5]);
  AssertTrue(A.L.Reorder(A.P));
  AssertTrue('readable', C.Read(A.P));
  AssertEquals('squad 10 of player 1 gone, 11 set back, player 2 has its value', '1/11=0,0,6,2/10=0,60,',
    StringReplace(C.Squads.CommaText, '"', '', [rfReplaceAll]));
  AssertEquals('two entries of 7 and 5 bytes less', -12, Integer(SyncGuardCount[sgSplitRiskyActions].Bytes));
  A.Free;
  C.Free;
end;

procedure TTestSyncGuard.TestCreationBeforeSquadAction;
var
  A, E: TBuilder;
begin
  A := TBuilder.Create;
  E := TBuilder.Create;
  A.New(1, 100); A.SquadNew(1, 3); A.SquadAction(1, 3, True, [3]); A.New(1, 101); A.New(2, 102); A.Order(9);
  A.SquadAction(1, 2, True, [3]); A.New(1, 103); A.Tags([]);
  E.New(1, 100); E.New(1, 101); E.New(2, 102); E.SquadNew(1, 3); E.SquadAction(1, 3, True, [3]); E.Order(9);
  E.New(1, 103); E.SquadAction(1, 2, True, [3]); E.Tags([]);
  AssertTrue(A.L.Reorder(A.P));
  AssertEquals(E.Hex, A.Hex);
  AssertEquals(3, Integer(SyncGuardCount[sgSplitRiskyActions].Second));
  A.Free;
  E.Free;
end;

procedure TTestSyncGuard.TestNothingToDo;
var
  A: TBuilder;
  Before: string;
begin
  A := TBuilder.Create;
  A.New(1, 100); A.Order(4); A.SquadNew(1, 3); A.Counters([], [], []); A.Tags([4]);
  Before := A.Hex;
  AssertFalse('counters without a squad cannot fail', A.L.Reorder(A.P));
  AssertEquals(Before, A.Hex);
  { a list that belongs to an earlier package is not used }
  A.P.Sub_005B4544(1200);
  A.B(9);
  AssertFalse(A.L.Reorder(A.P));
  A.Free;
end;

procedure TTestSyncGuard.TestSameClientAfterwards;
var
  A: TBuilder;
  C, D: TClient;
  Run, J, K, N, NextUnit, NextSquad, Moved: Integer;
  Alive: array[0..63] of Integer;                 { squads the host has, player * 1000 + id }
  NAlive: Integer;
  Pl, Sq, Ti: array[0..2] of Integer;
  Before: string;
begin
  RandSeed := 20261223;
  NextUnit := 1000;
  Moved := 0;
  for Run := 1 to 4000 do
  begin
    WorldOwner := 3 + 2 * (Run mod 2);
    A := TBuilder.Create;
    C := TClient.Create;
    D := TClient.Create;
    NextSquad := 1;
    NAlive := 0;
    for J := 0 to 9 do
    begin
      Alive[NAlive] := (J mod 3) * 1000 + NextSquad;
      C.Squads.Values[Key(J mod 3, NextSquad)] := '0,0,';
      D.Squads.Values[Key(J mod 3, NextSquad)] := '0,0,';
      Inc(NAlive); Inc(NextSquad);
    end;
    for J := 1 to 2 + Random(12) do
      case Random(7) of
        0, 1: begin A.New(Random(3), NextUnit); Inc(NextUnit); end;
        2: A.Order(Random(500));
        3: if NAlive < 60 then
           begin
             K := Random(3); A.SquadNew(K, NextSquad); Alive[NAlive] := K * 1000 + NextSquad; Inc(NAlive); Inc(NextSquad);
           end;
        4, 5: if NAlive > 0 then
           begin
             K := Random(NAlive);
             N := 1 + Random(6);
             A.SquadAction(Alive[K] div 1000, N, Random(2) = 0, [Alive[K] mod 1000]);
             if N = 4 then begin Dec(NAlive); Alive[K] := Alive[NAlive]; end;
           end;
        6: if NAlive > 2 then
           begin
             K := Random(NAlive - 2);
             for N := 0 to 2 do
             begin
               Pl[N] := Alive[K + N] div 1000; Sq[N] := Alive[K + N] mod 1000;
               if Random(3) = 0 then Ti[N] := -1 else Ti[N] := Random(256);
             end;
             A.Counters(Pl, Sq, Ti);
           end;
      end;
    A.Tags([1, 2, Random(1000)]);
    Before := A.Hex;
    AssertTrue('the made-up package is readable', C.Read(A.P));
    if A.L.Reorder(A.P) then Inc(Moved);
    AssertTrue('readable afterwards: ' + Before + ' -> ' + A.Hex, D.Read(A.P));
    AssertEquals('the same client: ' + Before + ' -> ' + A.Hex, C.Text, D.Text);
    AssertTrue('not longer', A.P.FPosition <= Length(Before) div 2);
    A.Free; C.Free; D.Free;
  end;
  AssertTrue('enough packages were changed', Moved > 1500);
end;

{ ---- SkipUnknownSquads. The reader is called as readlansyncdata.inc calls it }

procedure TTestSyncGuard.TestUnknownSquadIsSkipped;
var
  A: TBuilder;
  Turn, K, J, N, Id, Unknown, Count: Integer;
  Who: Word;
  Pl, Sq, Ti: array of Integer;
  Knows: array of Boolean;
  Got, Want: string;
begin
  RandSeed := 99;
  for Turn := 0 to 2000 do
  begin
    A := TBuilder.Create;
    N := Random(9);
    SetLength(Pl, N); SetLength(Sq, N); SetLength(Ti, N); SetLength(Knows, N);
    for K := 0 to N - 1 do
    begin
      Pl[K] := Random(4) * 11 div 3;                      { the last player too }
      Sq[K] := K + 1;
      if Random(3) = 0 then Ti[K] := -1 else Ti[K] := Random(256);
      Knows[K] := Random(3) > 0;
    end;
    A.Counters(Pl, Sq, Ti);
    A.Order(5);                                           { the next action of the package }
    Got := ''; Want := ''; Unknown := 0;
    SyncGuardCount[sgSkipUnknownSquads].Acted := 0;
    A.P.Sub_005B4084(5);
    SyncSquads.Start(A.P);
    Who := A.P.Sub_005B41A4;
    AssertEquals(4, Who);
    A.P.Sub_005B40BC; A.P.Sub_005B40BC; A.P.Sub_005B41A4; A.P.Sub_005B41A4;
    for J := 0 to 11 do
    begin
      for Count := SyncSquads.ReadInteger(A.P) - 1 downto 0 do
      begin
        Id := SyncSquads.ReadInteger(A.P);
        if (Id < 1) or (Id > N) then Fail('no squad has the id ' + IntToStr(Id));
        if not Knows[Id - 1] then Continue;
        Got := Got + Format('%d/%d=', [J, Id]);
        if SyncSquads.ReadBoolean(A.P) then Got := Got + '-1 ' else Got := Got + IntToStr(A.P.Sub_005B41A4) + ' ';
      end;
      for K := 0 to N - 1 do
        if Pl[K] = J then
          if Knows[K] then Want := Want + Format('%d/%d=%d ', [J, Sq[K], Ti[K]]) else Inc(Unknown);
    end;
    SyncSquads.Stop;
    AssertEquals('every squad it knows has its own values', Want, Got);
    AssertEquals('the closing byte', 1, A.P.Sub_005B40BC);
    AssertEquals('the next action begins', 0, A.P.Sub_005B40BC);
    AssertEquals('counted', Unknown, SyncGuardCount[sgSkipUnknownSquads].Acted);
    A.Free;
  end;
end;

{ ---- FillAfterDeaths }

procedure TTestSyncGuard.TestFillIsFound;
var
  A: TBuilder;
begin
  A := TBuilder.Create;
  A.SquadNew(1, 3);
  A.SquadAction(1, 4, True, [3]);                         { dissolved }
  A.SquadAction(1, 3, True, [3]);                         { a fill without a new unit }
  A.Fill(2, 7, [100, 101]);
  A.Fill(1, 3, [102]);
  AssertEquals('player 1', 4, A.L.FillOf(A.P, 1 shl 1));
  AssertEquals('player 2', 3, A.L.FillOf(A.P, 1 shl 2));
  AssertEquals('both: the first', 3, A.L.FillOf(A.P, (1 shl 1) or (1 shl 2)));
  AssertEquals('another player', -1, A.L.FillOf(A.P, 1 or (1 shl 3)));
  A.P.Sub_005B4544(1200);
  AssertEquals('an empty package', -1, A.L.FillOf(A.P, $FFFFFFFF));
  A.Free;
end;

{ Random packages are cut at their first fill. The client that reads both has the same squads, units, orders and tags as
  one that read the whole package; every creation and action 9 are in the first one. }
procedure TTestSyncGuard.TestFillGoesToASecondPackage;
var
  A: TBuilder;
  C, D: TClient;
  Rest: TXPackageWriter;
  Turn, K, N, First, Till, Cut, Whole: Integer;
begin
  RandSeed := 4711;
  Cut := 0;
  for Turn := 1 to 3000 do
  begin
    A := TBuilder.Create; C := TClient.Create; D := TClient.Create;
    for K := 1 to 6 do begin C.Squads.Values[Key(K mod 3, K)] := '0,0,'; D.Squads.Values[Key(K mod 3, K)] := '0,0,'; end;
    N := 100;
    for K := 0 to Random(8) do
      case Random(6) of
        0: begin A.New(Random(3), N); Inc(N); end;
        1: A.SquadNew(Random(3), 20 + K);
        2: A.SquadAction(1, 1 + Random(3), Random(2) = 0, [4, 1]);   { not dissolved: the counters name them }
        3: A.Counters([1, 2], [4, 5], [Random(200), -1]);
        4: begin A.B(9); A.P.Sub_005B4788(1); A.I(1); A.P.Sub_005B4788(9000 + K); A.B(0); A.I(1); end;  { no script action }
      else
        A.Fill(1 + Random(2), 4 + Random(2), [9, 10, 11]);
      end;
    Till := A.P.Sub_005B3E30;
    A.Tags([5, 6]);
    A.I(77);                                              { what a protection adds behind it }
    A.P.FPosition := A.P.FPosition - 4;
    PLongInt(@A.P.FBuffer[0])^ := A.P.FPosition - 14;
    Whole := A.P.Sub_005B3E30;
    AssertTrue('the made-up package is readable', C.Read(A.P));
    First := A.L.FillOf(A.P, 1 shl 1);
    if First >= 0 then
    begin
      Inc(Cut);
      Rest := XRecordPackage.Sub_005B3D08;
      Rest.Sub_005B4544(1200);
      K := A.L.CutFrom(A.P, First, Till, Rest);
      AssertEquals('nothing is lost', Whole, A.P.Sub_005B3E30 + Rest.Sub_005B3E30);
      AssertEquals(K, Rest.Sub_005B3E30);
      AssertEquals('it is a package', A.P.FPosition, A.P.Sub_005B3E30 + 14);
      AssertTrue('the first', D.Read(A.P));
      AssertEquals('all creations are in the first', C.Units.CommaText, D.Units.CommaText);
      AssertTrue('and action 9', D.Tag.IndexOf('6:18') >= 0);
      AssertEquals('no fill of this player is left', -1, A.L.FillOf(A.P, 1 shl 1));
      if Random(2) = 0 then A.L.Reorder(A.P);             { SplitRiskyActions may follow }
      AssertTrue('the second', D.Read(Rest));
      C.Tag.Sort; D.Tag.Sort;
      AssertEquals('the same client', C.Text, D.Text);
      XRecordPackage.Sub_005B3D2C(Rest);
    end;
    A.Free; C.Free; D.Free;
  end;
  AssertTrue('enough packages were cut', Cut > 800);
end;

procedure TTestSyncGuard.TestUnknownSquadCostsOnlyItself;
var
  A: TBuilder;
  C: TClient;
  K: Integer;
begin
  for K := 0 to 1 do
  begin
    A := TBuilder.Create;
    C := TClient.Create;                                    { knows no squad: one creation was lost earlier }
    A.Counters([1], [10], [50]); A.New(1, 100); A.New(1, 101); A.Tags([5, 6, 7]);
    if K = 1 then AssertTrue(A.L.Reorder(A.P));
    AssertFalse('unreadable for this client in any order', C.Read(A.P));
    if K = 0 then
      AssertEquals('as the original sends it: creations and tags are lost', 0, C.Units.Count + C.Tag.Count)
    else
      AssertEquals('behind action 9: all of them arrive', 5, C.Units.Count + C.Tag.Count);
    A.Free;
    C.Free;
  end;
end;

{ ---- the host }

procedure TTestSyncGuard.TestBadClientPackageDoesNotStopTheHost;
var
  Prj: TXProject;
  R: TXRecordManager;
  P: TXPackageWriter;
  Old: Boolean;
begin
  Prj := TXProject(TXProject.NewInstance);
  R := TXRecordManager.Create(Prj);
  Old := debug.gDisabledAssertion;
  try
    SyncGuardOn[sgSkipBadClientOrder] := True;
    P := XRecordPackage.Sub_005B3D08;
    P.Sub_005B4544(1200);
    P.Sub_005B4838(0); P.Sub_005B4838(99);                  { an owner that does not exist }
    P.Sub_005B4774(1); P.Sub_005B4774(2);
    debug.gDisabledAssertion := False;                      { a window would open here }
    R.FField0206 := XRecordPackage.Sub_005B3D08;            { an answer left half written }
    R.SyncReadClient(P);
    AssertEquals('counted', 1, Integer(SyncGuardCount[sgSkipBadClientOrder].Acted));
    AssertTrue('the half answer is gone', R.FField0206 = nil);
    AssertFalse('windows are allowed again', debug.gDisabledAssertion);
    P.Sub_005B4544(1200);
    P.Sub_005B4838(77);                                     { an action id that does not exist }
    R.SyncReadClient(P);
    AssertEquals(2, Integer(SyncGuardCount[sgSkipBadClientOrder].Acted));
    XRecordPackage.Sub_005B3D2C(P);
  finally
    debug.gDisabledAssertion := Old;
    R.Free;
    Prj.FreeInstance;
  end;
end;

{ ---- one queue }

type
  { the other end of the line: slow, so that the send buffer is full nearly all the time }
  TReader = class(TThread)
    FSocket: TSocket;
    FData: TBytes;
    FCount: Integer;
    procedure Execute; override;
  end;

procedure TReader.Execute;
var
  B: array[0..8191] of Byte;
  N: Integer;
begin
  repeat
    N := recv(FSocket, B, SizeOf(B), 0);
    if N <= 0 then Break;
    if FCount + N > Length(FData) then SetLength(FData, (FCount + N) * 2);
    Move(B, FData[FCount], N);
    Inc(FCount, N);
    if FCount and $1F000 = 0 then Sleep(1);
  until False;
end;

{ Large game packages through the send thread and small service messages of the main thread between them, on a line
  whose buffers are full. The original writes the small ones past the queue, into the middle of a half sent package
  (port/DESYNC.md, 1.1). With one queue every package arrives whole and in the order in which it was written. }
procedure TTestSyncGuard.TestOneQueueKeepsTheStreamWhole;
const
  cPackages = 60;
  cSize = 60000;
var
  WSA: TWSAData;
  L, C, A: TSocket;
  Addr: TSockAddrIn;
  Len, I, J, Pos, Size, Buf: Integer;
  Mode: u_long;
  Sock: TCustomWinSocket;
  T: TSendDataThread;
  R: TReader;
  P: TXPackageWriter;
  Fill: TBytes;
begin
  AssertEquals(0, WSAStartup($202, WSA));
  L := socket(AF_INET, SOCK_STREAM, IPPROTO_TCP);
  FillChar(Addr, SizeOf(Addr), 0);
  Addr.sin_family := AF_INET;
  Addr.sin_addr.S_addr := htonl(INADDR_LOOPBACK);
  AssertEquals(0, bind(L, PSockAddr(@Addr)^, SizeOf(Addr)));
  Len := SizeOf(Addr);
  AssertEquals(0, getsockname(L, PSockAddr(@Addr)^, Len));
  AssertEquals(0, listen(L, 1));
  C := socket(AF_INET, SOCK_STREAM, IPPROTO_TCP);
  Buf := 4096;
  setsockopt(C, SOL_SOCKET, SO_SNDBUF, @Buf, SizeOf(Buf));
  AssertEquals(0, connect(C, PSockAddr(@Addr)^, SizeOf(Addr)));
  A := accept(L, nil, nil);
  Mode := 1;
  ioctlsocket(C, LongInt(FIONBIO), Mode);
  SyncGuardOn[sgSingleSendQueue] := True;
  Sock := TCustomWinSocket.Create(C);
  T := TSendDataThread.Create;
  R := TReader.Create(True);
  R.FSocket := A;
  R.Start;
  SetLength(Fill, cSize);
  P := TXPackageWriter.Create;
  try
    for I := 1 to cPackages do
    begin
      P.Sub_005B4544(1200);
      FillChar(Fill[0], cSize, I);
      P.Sub_005B4774(I);
      P.Sub_005B4620(Fill[0], cSize);
      T.Sub_005BB2C4(P, 1, 0, Sock);                        { a game package: the thread's own way }
      P.Sub_005B4544(50);                                   { the same object is used again at once }
      P.Sub_005B4774(I);
      AssertTrue(P.Sub_005B41B8(2, 0, Sock));               { a service message: sent "at once" }
      AssertEquals(I, Integer(SyncGuardCount[sgSingleSendQueue].Acted));
    end;
    T.SyncFlush(20000);
    AssertEquals('all sent', 0, T.Sub_005BB308);
  finally
    T.Terminate;
    while not T.Finished do CheckSynchronize(1);
    T.Free;
    Sock.Free;                                              { closes the line }
    closesocket(C);
    R.WaitFor;
  end;
  AssertFalse('the hook is gone with the thread', Assigned(XRecordPackage.SendQueueHook));
  AssertEquals('every byte', cPackages * (14 + 4 + cSize + 14 + 4), R.FCount);
  Pos := 0;
  for I := 1 to cPackages do
    for J := 0 to 1 do
    begin
      Size := PLongInt(@R.FData[Pos])^;
      if J = 0 then AssertEquals('game package', 1200, PWord(@R.FData[Pos + 4])^)
      else AssertEquals('service message', 50, PWord(@R.FData[Pos + 4])^);
      AssertEquals('sender', J + 1, PLongInt(@R.FData[Pos + 6])^);
      AssertEquals('in order', I, PLongInt(@R.FData[Pos + 14])^);
      if J = 0 then AssertEquals('its end', I, R.FData[Pos + 14 + Size - 1]);
      Inc(Pos, 14 + Size);
    end;
  AssertTrue('the line was full', SyncGuardCount[sgSingleSendQueue].Second > 0);
  P.Free;
  R.Free;
  closesocket(A);
  closesocket(L);
end;

{ two ends of a line over the loop of this computer; the near one does not wait, its buffer is small }
procedure OpenLine(out Near_: TCustomWinSocket; out Far_: TSocket);
var
  L, C: TSocket;
  Addr: TSockAddrIn;
  Len, Buf: Integer;
  Mode: u_long;
begin
  L := socket(AF_INET, SOCK_STREAM, IPPROTO_TCP);
  FillChar(Addr, SizeOf(Addr), 0);
  Addr.sin_family := AF_INET;
  Addr.sin_addr.S_addr := htonl(INADDR_LOOPBACK);
  bind(L, PSockAddr(@Addr)^, SizeOf(Addr));
  Len := SizeOf(Addr);
  getsockname(L, PSockAddr(@Addr)^, Len);
  listen(L, 1);
  C := socket(AF_INET, SOCK_STREAM, IPPROTO_TCP);
  Buf := 4096;
  setsockopt(C, SOL_SOCKET, SO_SNDBUF, @Buf, SizeOf(Buf));
  connect(C, PSockAddr(@Addr)^, SizeOf(Addr));
  Far_ := accept(L, nil, nil);
  closesocket(L);
  Mode := 1;
  ioctlsocket(C, LongInt(FIONBIO), Mode);
  Near_ := TCustomWinSocket.Create(C);
end;

procedure EndSender(T: TSendDataThread);
begin
  T.Terminate;
  while not T.Finished do CheckSynchronize(1);
  T.Free;
end;

procedure PutBig(T: TSendDataThread; S: TCustomWinSocket; Number: Integer);
var
  P: TXPackageWriter;
  Fill: array[0..29999] of Byte;
begin
  P := TXPackageWriter.Create;
  P.Sub_005B4544(1200);
  FillChar(Fill, SizeOf(Fill), Number);
  P.Sub_005B4620(Fill, SizeOf(Fill));
  T.Sub_005BB2C4(P, 1, 0, S);
  P.Free;
end;

{ one client reads nothing at all: the other one gets everything, and the caller never waits }
procedure TTestSyncGuard.TestStoppedClientHoldsUpNobody;
const
  cCount = 200;
var
  WSA: TWSAData;
  T: TSendDataThread;
  Good, Stopped: TCustomWinSocket;
  GoodEnd, StoppedEnd: TSocket;
  R: TReader;
  K: Integer;
  T0: QWord;
begin
  WSAStartup($202, WSA);
  SyncGuardOn[sgSingleSendQueue] := True;
  OpenLine(Stopped, StoppedEnd);
  OpenLine(Good, GoodEnd);
  T := TSendDataThread.Create;
  R := TReader.Create(True);
  R.FSocket := GoodEnd;
  R.Start;
  T0 := GetTickCount64;
  for K := 1 to cCount do
  begin
    PutBig(T, Stopped, K);
    PutBig(T, Good, K);
  end;
  AssertTrue('the caller does not wait', GetTickCount64 - T0 < 1000);
  T.SyncFlush(10000, Good);
  AssertEquals('the good client has all', 0, T.SyncWaiting(Good));
  AssertTrue('the other line is still full', T.SyncWaiting(Stopped) > cCount div 2);
  T0 := GetTickCount64;
  Stopped.Free;
  AssertTrue('it goes at once', GetTickCount64 - T0 < 200);
  AssertEquals('and so do its packages', 0, T.SyncWaiting(nil));
  Good.Free;
  R.WaitFor;
  AssertEquals('every byte', cCount * (14 + 30000), R.FCount);
  R.Free;
  EndSender(T);
  closesocket(StoppedEnd);
  closesocket(GoodEnd);
end;

{ Sockets are closed and freed at any moment, also in the middle of a send; the sender goes on with the others }
procedure TTestSyncGuard.TestSocketGoesWhileItsLineIsFull;
var
  WSA: TWSAData;
  T: TSendDataThread;
  S: array[0..3] of TCustomWinSocket;
  E: array[0..3] of TSocket;
  Turn, K: Integer;
begin
  WSAStartup($202, WSA);
  SyncGuardOn[sgSingleSendQueue] := True;
  RandSeed := 5;
  T := TSendDataThread.Create;
  for K := 0 to 3 do OpenLine(S[K], E[K]);
  for Turn := 1 to 600 do
  begin
    K := Random(4);
    PutBig(T, S[K], Turn);
    if Turn mod 5 = 0 then
    begin
      if Random(2) = 0 then
      begin
        S[K].Close;
        PutBig(T, S[K], Turn);                             { written to a closed one: goes nowhere }
        AssertEquals('closed', 0, T.SyncWaiting(S[K]));
      end;
      S[K].Free;
      AssertEquals('gone', 0, T.SyncWaiting(S[K]));
      closesocket(E[K]);
      OpenLine(S[K], E[K]);
    end;
  end;
  for K := 0 to 3 do
  begin
    S[K].Free;
    closesocket(E[K]);
  end;
  AssertEquals(0, T.SyncWaiting(nil));
  AssertFalse('the thread is alive', T.Finished);
  EndSender(T);
end;

{ the other side is stopped hard: its line ends, the socket stays for the main thread, the others go on }
procedure TTestSyncGuard.TestLostConnectionEndsItsLine;
var
  WSA: TWSAData;
  T: TSendDataThread;
  Good, Lost: TCustomWinSocket;
  GoodEnd, LostEnd: TSocket;
  R: TReader;
  K: Integer;
  Hard: TLinger;
begin
  WSAStartup($202, WSA);
  SyncGuardOn[sgSingleSendQueue] := True;
  OpenLine(Lost, LostEnd);
  OpenLine(Good, GoodEnd);
  T := TSendDataThread.Create;
  R := TReader.Create(True);
  R.FSocket := GoodEnd;
  R.Start;
  for K := 1 to 100 do PutBig(T, Lost, K);
  Hard.l_onoff := 1;
  Hard.l_linger := 0;
  setsockopt(LostEnd, SOL_SOCKET, SO_LINGER, @Hard, SizeOf(Hard));
  closesocket(LostEnd);
  for K := 1 to 100 do PutBig(T, Good, K);
  T.SyncFlush(10000);
  AssertEquals('nothing waits for the lost one', 0, T.SyncWaiting(nil));
  AssertTrue('the main thread closes it', Lost.Connected);
  Lost.Free;
  Good.Free;
  R.WaitFor;
  AssertEquals('every byte for the other', 100 * (14 + 30000), R.FCount);
  R.Free;
  EndSender(T);
  closesocket(GoodEnd);
end;

{ ---- resources }

type
  TRes = array[0..11, 0..6] of Integer;

{ writeres.inc: what the host writes for the change from Sent to Now_ (plain values; the package holds them inverted) }
procedure WriteRes(P: TXPackage; var Sent: TRes; const Now_: TRes);
var
  I, J, D: Integer;
  Who: Word;
  Changed, Short: array[0..11] of Byte;
begin
  Who := 0;
  for I := 0 to 11 do
  begin
    Changed[I] := 0; Short[I] := 0;
    for J := 0 to 6 do
      if Sent[I, J] <> Now_[I, J] then
      begin
        Changed[I] := Changed[I] or (1 shl J);
        if Abs(Now_[I, J] - Sent[I, J]) <= 127 then Short[I] := Short[I] or (1 shl J);
      end;
    if Changed[I] <> 0 then Who := Who or (1 shl I);
  end;
  P.Sub_005B4838(0); P.Sub_005B4838(WorldOwner);
  if WorldOwner = 3 then P.Sub_005B4838(14);
  P.Sub_005B4838(8); P.Sub_005B4838(0);
  P.Sub_005B4860(Who);
  for I := 0 to 11 do
    if Changed[I] <> 0 then
    begin
      P.Sub_005B4838(Changed[I]); P.Sub_005B4838(Short[I]);
      for J := 0 to 6 do
        if (Changed[I] and (1 shl J)) <> 0 then
        begin
          D := Now_[I, J] - Sent[I, J];
          if (Short[I] and (1 shl J)) = 0 then P.Sub_005B4774(not Now_[I, J])
          else if D < 0 then P.Sub_005B4838(128 - D)
          else P.Sub_005B4838(D);
        end;
    end;
  P.Sub_005B4838(1);
  Sent := Now_;
end;

{ readres.inc }
procedure ReadRes(P: TXPackage; Start: Integer; var Res: TRes);
var
  I, J: Integer;
  Who: Word;
  Changed, Short, V: Byte;
begin
  P.Sub_005B4084(Start + 4 + Ord(WorldOwner = 3));
  Who := P.Sub_005B41A4;
  for I := 0 to 11 do
    if (Who and (1 shl I)) <> 0 then
    begin
      Changed := P.Sub_005B40BC; Short := P.Sub_005B40BC;
      for J := 0 to 6 do
        if (Changed and (1 shl J)) <> 0 then
          if (Short and (1 shl J)) <> 0 then
          begin
            V := P.Sub_005B40BC;
            if V > 127 then Dec(Res[I, J], V - 128) else Inc(Res[I, J], V);
          end
          else
            Res[I, J] := not P.Sub_005B415C;
    end;
  TAssert.AssertEquals('closing byte', 1, P.Sub_005B40BC);
end;

procedure TTestSyncGuard.TestExactResources;
var
  Lan: TSyncResourceValues;
  P: TXPackageWriter;
  Sent, Host, Good, Bad: TRes;
  Step, I, J, Start, N: Integer;
begin
  RandSeed := 7;
  FillChar(Sent, SizeOf(Sent), 0);
  Host := Sent; Good := Sent; Bad := Sent;
  P := TXPackageWriter.Create;
  P.Sub_005B4544(1200);
  FillChar(Lan, SizeOf(Lan), 0);
  AssertEquals('no players, nothing sent', 0, SyncWriteResources(P, 14, 8, Lan));
  AssertEquals(0, P.Sub_005B3E30);
  for I := 0 to 3 do
    for J := 0 to 6 do Host[I, J] := 1000 + 100 * I + J;
  for Step := 1 to 500 do
  begin
    P.Sub_005B4544(1200);
    P.Sub_005B4774(Step);                                  { something before it }
    if Step > 1 then
      for N := 1 to 3 do
      begin
        I := Random(4); J := Random(7);
        if Random(20) = 0 then Host[I, J] := Random(90000) else Host[I, J] := Host[I, J] + Random(255) - 127;
        if Host[I, J] < 0 then Host[I, J] := 0;
      end;
    Start := P.Sub_005B3E30;
    WriteRes(P, Sent, Host);
    ReadRes(P, Start, Good);
    if Random(10) <> 0 then ReadRes(P, Start, Bad);        { this client loses a package now and then }
    if Step mod 50 = 0 then
    begin
      Start := P.Sub_005B3E30;
      for I := 0 to 3 do
        for J := 0 to 6 do Lan[I, J] := not Host[I, J];
      AssertEquals('all values of four players', 28, SyncWriteResources(P, 14, 8, Lan));
      ReadRes(P, Start, Good);
      ReadRes(P, Start, Bad);
      for I := 0 to 11 do
        for J := 0 to 6 do
        begin
          AssertEquals('harmless for a client without an error', Host[I, J], Good[I, J]);
          AssertEquals('heals the other one', Host[I, J], Bad[I, J]);
        end;
    end;
  end;
  P.Free;
end;

procedure TTestSyncGuard.TestTimeMessages;
var
  Prj: TXProject;
  R: TXRecordManager;
  Script: QWord;

  function Sent: Integer;
  begin
    Result := Integer(SyncGuardCount[sgSendTimeOften].Acted);
  end;

begin
  Prj := TXProject(TXProject.NewInstance);
  R := TXRecordManager.Create(Prj);
  try
    R.FMode := 3;                                          { a host without clients: the message goes nowhere }
    R.SyncSendTime(10, 14, True);
    AssertEquals('not before the scripts have sent the first one', 0, Sent);
    Script := GetTickCount64 - 1500;
    SyncTimeScript := Script;
    SyncTimeSent := Script;
    R.SyncSendTime(10, 14, False);
    AssertEquals('a second is over', 1, Sent);
    AssertTrue('the message of the scripts is remembered', SyncTimeScript = Script);
    R.SyncSendTime(10, 14, False);
    R.SyncSendTime(10, 14, True);
    AssertEquals('not again at once', 1, Sent);
    SyncTimeSent := GetTickCount64 - 400;
    R.SyncSendTime(10, 14, False);
    AssertEquals(1, Sent);
    R.SyncSendTime(10, 14, True);
    AssertEquals('sooner after a long frame', 2, Sent);
    SyncTimeScript := GetTickCount64 - 9000;
    SyncTimeSent := SyncTimeScript;
    R.SyncSendTime(10, 14, True);
    AssertEquals('after a stall of the host', 3, Sent);
    SyncTimeScript := GetTickCount64 - 61000;
    SyncTimeSent := SyncTimeScript;
    R.SyncSendTime(10, 14, True);
    AssertEquals('the scripts stopped: so does this', 3, Sent);
    SyncTimeScript := GetTickCount64;
    R.FMode := 1;
    R.SyncSendTime(10, 14, True);
    AssertEquals('a client sends none', 3, Sent);
  finally
    R.FMode := 0;
    R.Free;
    Prj.FreeInstance;
  end;
end;

procedure TTestSyncGuard.TestDeathsAreDueInOrder;
var
  D: TSyncDeaths;
  Id, I: Integer;
  S: string;
begin
  D := TSyncDeaths.Create;
  AssertFalse(D.Take(100, Id));
  for I := 1 to 100 do D.Add(I, I + 6);
  D.Add(500, 20 + 2);                                      { a hidden one is due sooner than those before it }
  AssertFalse('none yet', D.Take(6.9, Id));
  S := '';
  while D.Take(23, Id) do S := S + IntToStr(Id) + ' ';
  AssertEquals('1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 500 17 ', S);
  AssertEquals(83, D.Count);
  D.Clear;
  AssertFalse(D.Take(1000, Id));
  D.Free;
end;

{ action 9 of the host with a dead unit, first and repeated }
{ ---- BoundPackageCounts, always on }

{ A header that announces more than ever comes: the bytes behind it must stay inside the buffer. Every size is read from
  a stream that gives a few bytes at a time, as a socket does. }
const
  cHead = 14;                          { of a package }

procedure TTestSyncGuard.TestSizeInTheHeaderIsNotTrusted;
const
  cSizes: array[0..7] of LongWord = ($1000001, $3FFFFFF0, $3FFFFFF9, $40000000, $40000001, $60000000, $7FFFFFF0, $7FFFFFFF);
var
  K, Turn, Got: Integer;
  P: TXPackageWriter;
  S: TMemoryStream;
  H: packed record Size: LongWord; Kind: Word; A, B: LongWord; end;
  Data: array[0..4999] of Byte;
begin
  for K := 0 to High(cSizes) do
  begin
    P := TXPackageWriter.Create;
    S := TMemoryStream.Create;
    try
      P.Sub_005B48B4;
      H.Size := cSizes[K]; H.Kind := 1200; H.A := 0; H.B := 0;
      S.Write(H, SizeOf(H));
      S.Position := 0;
      AssertFalse('not complete', P.Sub_005B4368(S));
      Got := 0;
      for Turn := 1 to 200 do
      begin
        FillChar(Data, SizeOf(Data), Turn);
        S.Size := 0;
        S.Write(Data, SizeOf(Data));
        S.Position := 0;
        AssertFalse('not complete', P.Sub_005B4368(S));
        Inc(Got, SizeOf(Data));
        AssertEquals('all that came was taken', cHead + Got, P.FPosition);
        AssertTrue('inside the buffer', P.FPosition <= Length(P.FBuffer));
      end;
      AssertTrue('no more memory than about twice the bytes that came', Length(P.FBuffer) < 3 * Got);
      AssertEquals('the last byte', 200, P.FBuffer[P.FPosition - 1]);
      AssertEquals('the first byte', 1, P.FBuffer[cHead]);
    finally
      S.Free;
      P.Free;
    end;
  end;
end;

{ a package above the bound, but a real one: every byte of it, and the next one behind it }
procedure TTestSyncGuard.TestBigPackageArrivesWhole;
const
  cBig = $1000000 + 12345;
var
  P: TXPackageWriter;
  S: TMemoryStream;
  H: packed record Size: LongWord; Kind: Word; A, B: LongWord; end;
  K, Bad: Integer;
  Data: array of Byte;
begin
  P := TXPackageWriter.Create;
  S := TMemoryStream.Create;
  try
    SetLength(Data, cBig);
    for K := 0 to cBig - 1 do Data[K] := Byte(K * 7 + K shr 11);
    H.Size := cBig; H.Kind := 1200; H.A := 1; H.B := 2;
    S.Write(H, SizeOf(H));
    S.Write(Data[0], cBig);
    H.Size := 3;
    S.Write(H, SizeOf(H));
    S.Write(Data[0], 3);
    S.Position := 0;
    P.Sub_005B48B4;
    AssertTrue('complete in one call, as the original reads a stream', P.Sub_005B4368(S));
    AssertEquals(cHead + cBig, P.FPosition);
    Bad := 0;
    for K := 0 to cBig - 1 do if P.FBuffer[cHead + K] <> Data[K] then Inc(Bad);
    AssertEquals('bytes that differ', 0, Bad);
    AssertTrue('the next package', P.Sub_005B4368(S));
    AssertEquals(cHead + 3, P.FPosition);
  finally
    S.Free;
    P.Free;
  end;
end;

{ the counts in the messages of the lobby server: a right one stays, a too big one becomes what is there }
procedure TTestSyncGuard.TestCountOfTheLobbyEnds;
var
  P: TXPackageWriter;
  Size, N, K, J, Count: Integer;
begin
  P := TXPackageWriter.Create;
  for Size := 4 to 12 do
    for N := 0 to 20 do
      for K := 0 to 4 do
      begin
        case K of
          0: Count := N;
          1: Count := N + 1;
          2: Count := $40000000;
          3: Count := $7FFFFFFF;
        else
          Count := -1;
        end;
        P.Sub_005B4544(429);
        P.Sub_005B4774(Count);
        for J := 1 to N * Size do P.Sub_005B4838(J);
        if K < 4 then AssertEquals(N, P.BoundCount(Size)) else AssertEquals(-1, P.BoundCount(Size));
        AssertEquals('only the count is read', 4, P.FReadPosition);
      end;
  P.Free;
end;

{ Action 9 with a count that is too big. The original does as many rounds as it says: a count of 2^30 takes minutes. }
procedure TTestSyncGuard.TestCountOfActionNineEnds;
var
  Prj: TXProject;
  Part: TXSpacePartition;
  R: TXRecordManager;
  E: TXGameObject;
  P: TXPackageWriter;
  K: Integer;
  T: QWord;
  Old: Boolean;
begin
  Old := debug.gDisabledAssertion;
  debug.gDisabledAssertion := True;                         { a line in the log, no window }
  Prj := TXProject(TXProject.NewInstance);
  Prj.FRender := TXRender(TXRender.NewInstance);
  Prj.FRender.FRenderTree := TXRenderTree(TXRenderTree.NewInstance);
  Part := TXSpacePartition(TXSpacePartition.NewInstance);
  Prj.FRender.FRenderTree.FSpacePartition := Part;
  Part.FGameObjects := TPersistentObjectList.Create;
  E := TXGameObject(TXGameObject.NewInstance);
  R := TXRecordManager.Create(Prj);
  P := TXPackageWriter.Create;
  try
    Part.FGameObjects.Sub_0089DD90(nil);
    Part.FGameObjects.Sub_0089DD90(E);
    E.FUniqueID := 1;
    for K := 0 to 4 do
    begin
      E.FField0808 := 0;
      R.FField0563 := 1;
      P.Sub_005B4544(1200);
      P.Sub_005B4788(77);
      case K of
        0: P.Sub_005B4774(1);
        1: P.Sub_005B4774(2);
        2: P.Sub_005B4774($40000000);
        3: P.Sub_005B4774($7FFFFFFF);
        4: P.Sub_005B4774(-1);
      end;
      P.Sub_005B4788(1); P.Sub_005B4838(0); P.Sub_005B4774(8);     { one object with a tag }
      if K = 1 then P.Sub_005B4788(1);                             { and a part of the next }
      T := GetTickCount64;
      AssertTrue(R.Sub_0073503C(P));
      AssertTrue('at once', GetTickCount64 - T < 2000);
      if K < 4 then AssertEquals('what is there is carried out', 8, E.FField0808)
      else AssertEquals('nothing announced', 0, E.FField0808);
    end;
  finally
    debug.gDisabledAssertion := Old;
    P.Free;
    R.Free;
    E.FreeInstance;
    Part.FGameObjects.Clear;
    Part.FGameObjects.Free;
    Part.FreeInstance;
    Prj.FRender.FRenderTree.FreeInstance;
    Prj.FRender.FreeInstance;
    Prj.FreeInstance;
  end;
end;

{ ---- SkipDeadTarget }

function DeadIsSeven(UniqueID: Integer): Boolean;
begin
  Result := UniqueID = 7;
end;

{ one action of a player as writeorder.inc writes it: kind, target, clear, lock, number, ids }
function OrderAction(Kind, Target, Units: Integer): TXPackageWriter;
const
  cHead: array[0..4] of Byte = (0, 3, 0, 9, 0);
var
  B: Byte;
  I: Integer;
begin
  Result := XRecordPackage.Sub_005B3D08;
  Result.Sub_005B4544(0);
  Result.Sub_005B4620(cHead, 5);
  Result.Sub_005B4620(Kind, 4);
  Result.Sub_005B4620(Target, 4);
  B := 1;
  Result.Sub_005B4620(B, 1);
  Result.Sub_005B4620(B, 1);
  Result.Sub_005B4620(Units, 4);
  for I := 1 to Units do Result.Sub_005B4620(I, 4);
end;

procedure TTestSyncGuard.TestOrderAgainstTheDead;
var
  P: TXPackageWriter;
  K: Integer;
begin
  SyncGuardReset;
  P := OrderAction(cSyncOrderAttack, 7, 3);
  AssertTrue('dead', SyncDeadTarget(P, 5, @DeadIsSeven));
  AssertEquals('counted', 1, Integer(SyncGuardCount[sgSkipDeadTarget].Acted));
  AssertEquals('its units', 3, Integer(SyncGuardCount[sgSkipDeadTarget].Second));
  XRecordPackage.Sub_005B3D2C(P);
  P := OrderAction(cSyncOrderAttack, 8, 3);
  AssertFalse('alive', SyncDeadTarget(P, 5, @DeadIsSeven));
  XRecordPackage.Sub_005B3D2C(P);
  for K := 0 to 30 do
    if K <> cSyncOrderAttack then
    begin
      P := OrderAction(K, 7, 1);
      AssertFalse('another kind ' + IntToStr(K), SyncDeadTarget(P, 5, @DeadIsSeven));
      XRecordPackage.Sub_005B3D2C(P);
    end;
  P := XRecordPackage.Sub_005B3D08;
  P.Sub_005B4544(0);
  AssertFalse('empty', SyncDeadTarget(P, 5, @DeadIsSeven));
  AssertFalse('no place', SyncDeadTarget(P, -1, @DeadIsSeven));
  XRecordPackage.Sub_005B3D2C(P);
  AssertEquals('nothing more counted', 1, Integer(SyncGuardCount[sgSkipDeadTarget].Acted));
end;

{ through EndCustomPackage of the record manager, with objects: 1 lives, 2 is dying, 3 is gone }
procedure TTestSyncGuard.TestHostKeepsOrderAgainstTheDead;
var
  Prj, Before: TXProject;
  Part: TXSpacePartition;
  R: TXRecordManager;
  E, F: TXGameObject;

  function Sent(Target: Integer; const State: string = 'ReadOrder'; Mode: Integer = 2): Boolean;
  var
    N: Integer;
  begin
    R.FWriter.Sub_005B4544(1200);
    N := R.FWriter.Sub_005B3E30;
    R.FMode := Mode;
    R.FField0204 := 3;
    R.FField0563 := 1;
    R.Sync.WriteState := State;
    R.FField0206 := OrderAction(cSyncOrderAttack, Target, 2);
    R.Sub_007337DC;
    AssertTrue('the action is closed', R.FField0206 = nil);
    Result := R.FWriter.Sub_005B3E30 > N;
    R.FMode := 0;                          { no net to end when it is freed }
  end;

begin
  Before := G_008FA508;
  Prj := TXProject(TXProject.NewInstance);
  Prj.FRender := TXRender(TXRender.NewInstance);
  Prj.FRender.FRenderTree := TXRenderTree(TXRenderTree.NewInstance);
  Part := TXSpacePartition(TXSpacePartition.NewInstance);
  Prj.FRender.FRenderTree.FSpacePartition := Part;
  Part.FGameObjects := TPersistentObjectList.Create;
  E := TXGameObject(TXGameObject.NewInstance);
  F := TXGameObject(TXGameObject.NewInstance);
  R := TXRecordManager.Create(Prj);
  try
    G_008FA508 := Prj;
    Part.FGameObjects.Sub_0089DD90(nil);
    Part.FGameObjects.Sub_0089DD90(E);
    Part.FGameObjects.Sub_0089DD90(F);
    Part.FGameObjects.Sub_0089DD90(nil);
    E.FField0808 := 8;
    F.FField0808 := cSyncTagDeath or 8;
    AssertTrue('off: sent as before', Sent(2));
    SyncGuardOn[sgSkipDeadTarget] := True;
    AssertTrue('alive', Sent(1));
    AssertFalse('dying', Sent(2));
    AssertFalse('gone', Sent(3));
    AssertFalse('never was', Sent(99));
    AssertTrue('another state', Sent(2, 'ReadMove'));
    AssertTrue('a client sends its order', Sent(2, 'ReadOrder', 1));
  finally
    G_008FA508 := Before;
    R.Free;
    E.FreeInstance;
    F.FreeInstance;
    Part.FGameObjects.Clear;
    Part.FGameObjects.Free;
    Part.FreeInstance;
    Prj.FRender.FRenderTree.FreeInstance;
    Prj.FRender.FreeInstance;
    Prj.FreeInstance;
  end;
end;

{ ---- SkipDeadOfficer }

{ the fields of ReadSquadNew as a client writes them (writesquadnew.inc), Ids units behind the number, and the closing 1 }
function SquadNew(Officer, Count, Ids: Integer): TXPackageWriter;
var
  I: Integer;
begin
  Result := XRecordPackage.Sub_005B3D08;
  Result.Sub_005B4544(0);
  Result.Sub_005B4838(0);
  Result.Sub_005B4774(1);
  Result.Sub_005B47B0('pikemanpol');
  Result.Sub_005B4774(4);
  Result.Sub_005B4774(Officer);
  Result.Sub_005B4774(0);
  Result.Sub_005B4838(1);
  Result.Sub_005B4838(0);
  Result.Sub_005B4774(-1);
  Result.Sub_005B4774(Count);
  for I := 1 to Ids do Result.Sub_005B4774(7);
  Result.Sub_005B4838(1);
  Result.Sub_005B4084(0);
end;

procedure TTestSyncGuard.TestSquadOfADeadOfficer;

  procedure Check(const What: string; Dead: Boolean; Officer, Count, Ids: Integer);
  var
    P: TXPackageWriter;
    B: Byte;
  begin
    P := SquadNew(Officer, Count, Ids);
    AssertEquals(What, Dead, SyncDeadOfficer(P, @DeadIsSeven));
    if Dead then
    begin
      AssertTrue(What + ': the closing byte is next', P.Sub_005B3E84(B, 1) and (B = 1));
      AssertEquals(What + ': nothing behind it', P.Sub_005B3E30, P.FReadPosition);
    end
    else
      AssertEquals(What + ': read again from the start', 0, P.FReadPosition);
    XRecordPackage.Sub_005B3D2C(P);
  end;

begin
  SyncGuardReset;
  Check('dead', True, 7, 0, 0);
  Check('dead, with ids', True, 7, 3, 3);
  Check('alive', False, 8, 0, 0);
  Check('alive, a dead man among the ids', False, 8, 3, 3);
  Check('no officer', False, 0, 0, 0);
  Check('too many ids announced', False, 7, 4, 3);
  Check('far too many', False, 7, MaxInt, 0);
  Check('less than none', False, 7, -1, 0);
  AssertEquals('counted', 2, Integer(SyncGuardCount[sgSkipDeadOfficer].Acted));
end;

procedure TTestSyncGuard.TestDeathTagGoesOutAgain;
const
  cTag = cSyncTagDeath or (1 shl 3);
var
  Prj: TXProject;
  Part: TXSpacePartition;
  R: TXRecordManager;
  E, F: TXGameObject;

  function Written: string;
  begin
    R.FWriter.Sub_005B4544(1200);
    R.Sub_007333AC;
    Result := Copy(HexOf(R.FWriter), 29, 999);
  end;

begin
  Prj := TXProject(TXProject.NewInstance);
  Prj.FRender := TXRender(TXRender.NewInstance);
  Prj.FRender.FRenderTree := TXRenderTree(TXRenderTree.NewInstance);
  Part := TXSpacePartition(TXSpacePartition.NewInstance);
  Prj.FRender.FRenderTree.FSpacePartition := Part;
  Part.FGameObjects := TPersistentObjectList.Create;
  E := TXGameObject(TXGameObject.NewInstance);
  F := TXGameObject(TXGameObject.NewInstance);
  R := TXRecordManager.Create(Prj);
  try
    Part.FGameObjects.Sub_0089DD90(nil);
    Part.FGameObjects.Sub_0089DD90(E);
    Part.FGameObjects.Sub_0089DD90(F);
    E.FUniqueID := 1; F.FUniqueID := 2;
    E.FField0808 := cTag; E.FField0638 := cTag;            { its death was carried out before }
    F.FField0808 := 8; F.FField0638 := 8;                  { alive }
    R.FField0328 := 3; R.FField0681 := True; R.FMode := 0; R.FField0679 := $030201;
    AssertEquals('nothing changed, nothing written', '', Written);
    E.FField0799 := 1 shl 4;
    AssertEquals('id, flags without a target, tag', '09' + '010203' + '01000000' + '010000' + '18' + '0C000000', Written);
    AssertEquals('the host does not carry it out again', 0, E.FField0799);
    AssertEquals('once', '', Written);
  finally
    R.Free;
    E.FreeInstance;
    F.FreeInstance;
    Part.FGameObjects.Clear;
    Part.FGameObjects.Free;
    Part.FreeInstance;
    Prj.FRender.FRenderTree.FreeInstance;
    Prj.FRender.FreeInstance;
    Prj.FreeInstance;
  end;
end;

{ The ray of a stopped game: camera (-78, 58.05, -383.59), the end at a height of 32,612,684 above the last ground
  point. Without the protection both calls never return. }
procedure TTestSyncGuard.TestEndlessRayEnds;
var
  Part: TXSpacePartition;
  L: TPersistentObjectList;
  A, B: TAffineVector;
  X, Y, N: Integer;
  T: QWord;
begin
  Part := TXSpacePartition(TXSpacePartition.NewInstance);
  L := TPersistentObjectList.Create;
  Part.FWidth := 768; Part.FHeight := 768;
  Part.FCountX := 48; Part.FCountY := 48;
  Part.FSectorWidth := 16; Part.FSectorHeight := 16;
  SetLength(Part.FSectors, 48, 48);
  for X := 0 to 47 do
    for Y := 0 to 47 do Part.FSectors[X][Y] := TXSpaceSector.Create(Part);
  try
    SyncGuardOn[sgStopEndlessRay] := True;
    A[0] := -78; A[1] := 58.05; A[2] := -383.59;
    B[0] := -78; B[1] := 32612684; B[2] := -383;
    T := GetTickCount64;
    Part.RayCastObjects(L, A, B);
    AssertEquals(1, Integer(SyncGuardCount[sgStopEndlessRay].Acted));
    Part.RayCastSpheres(L, A, B);
    AssertEquals(2, Integer(SyncGuardCount[sgStopEndlessRay].Acted));
    B[1] := -32612684;
    Part.RayCastObjects(L, A, B);
    B[1] := 0; B[0] := 32612684;
    Part.RayCastObjects(L, A, B);
    AssertEquals('down and to the side too', 4, Integer(SyncGuardCount[sgStopEndlessRay].Acted));
    AssertTrue('quickly', GetTickCount64 - T < 1000);
    { rays as the usual camera makes them: the protection never acts, so nothing is different }
    RandSeed := 5;
    for N := 1 to 2000 do
    begin
      A[0] := Random(600) - 300; A[1] := 20 + Random(80); A[2] := Random(600) - 300;
      B[0] := A[0] + Random(300) - 150; B[1] := -Random(10); B[2] := A[2] + Random(300) - 150;
      Part.RayCastObjects(L, A, B);
    end;
    AssertEquals(4, Integer(SyncGuardCount[sgStopEndlessRay].Acted));
  finally
    for X := 0 to 47 do
      for Y := 0 to 47 do Part.FSectors[X][Y].Free;
    Part.FSectors := nil;
    L.Free;
    Part.FreeInstance;
  end;
end;

procedure TTestSyncGuard.TestTargets;
var
  T: TSyncTargets;
  I: Integer;
begin
  T := TSyncTargets.Create;
  T.Clear;
  AssertFalse('empty', T.Has(T));
  RandSeed := 4;
  for I := 1 to 3000 do T.Add(Pointer(PtrUInt(Random(5000)) * 8 + 8));
  T.Add(Pointer($F0000000));                               { above 2 GB }
  T.Add(nil);
  T.Add(Pointer(24));
  AssertTrue(T.Has(Pointer(24)));
  AssertTrue(T.Has(Pointer($F0000000)));
  AssertFalse('never added', T.Has(Pointer(25)));
  AssertFalse('nothing', T.Has(nil));
  RandSeed := 4;
  for I := 1 to 3000 do AssertTrue(T.Has(Pointer(PtrUInt(Random(5000)) * 8 + 8)));
  T.Clear;
  AssertFalse('cleared', T.Has(Pointer(24)));
  T.Free;
end;

{ writesyncunitsparams.inc and readsyncunitsparams.inc }
procedure TTestSyncGuard.TestUnitHealth;
const
  cUnits = 1000;
var
  H: TSyncHealth;
  P: TXPackageWriter;
  Host, Client: array[1..cUnits] of Integer;
  Step, I, N, Id, Dead: Integer;
  Seen: array[1..60] of Integer;

  { an entry of the package: id and the valid byte }
  function HexOfId(Id: Integer): string;
  begin
    Result := IntToHex(Id and $FF, 2) + IntToHex(Id shr 8, 2) + '000001';
  end;

  procedure Second;
  var
    I, N: Integer;
  begin
    H.Start(2, 51);
    for I := cUnits downto 1 do
      if I <> Dead then H.Add(I, Host[I]);
    P.Sub_005B4544(1200);
    N := H.WriteUnits(P);
    AssertEquals('always as many as fit', cSyncHealthUnits, N);
    AssertEquals('bytes', 5 + 4 + 9 * N + 1, P.Sub_005B3E30);
    P.Sub_005B4084(0);
    AssertEquals(0, P.Sub_005B40BC); AssertEquals(3, P.Sub_005B40BC); AssertEquals(2, P.Sub_005B40BC);
    AssertEquals(51, P.Sub_005B40BC); AssertEquals(0, P.Sub_005B40BC);
    for I := P.Sub_005B415C downto 1 do
    begin
      Id := P.Sub_005B415C;
      AssertEquals('valid', 1, P.Sub_005B40BC);
      AssertTrue('no dead one', Id <> Dead);
      Client[Id] := P.Sub_005B415C;
      AssertTrue('never 0', Client[Id] > 0);
    end;
    AssertEquals('closing byte', 1, P.Sub_005B40BC);
  end;

begin
  RandSeed := 3;
  Dead := 0;
  H := TSyncHealth.Create;
  P := TXPackageWriter.Create;
  for I := 1 to cUnits do begin Host[I] := 100; Client[I] := 100; end;
  H.Start(2, 51);
  P.Sub_005B4544(1200);
  AssertEquals('no units, no package', 0, H.WriteUnits(P));
  AssertEquals(0, P.Sub_005B3E30);
  Second;
  { changed units come at once, before the slow round }
  Host[17] := 40; Host[990] := 3;
  Second;
  AssertEquals(40, Client[17]); AssertEquals(3, Client[990]);
  { more changes than fit: all of them within five packages; the fighting ones and the slow round keep their share }
  Dead := 500;
  for I := 1 to 250 do Host[I] := 50 + Random(40);
  for Step := 1 to 5 do Second;
  for I := 1 to 250 do AssertEquals('unit ' + IntToStr(I), Host[I], Client[I]);
  { a client whose own estimate is wrong, though the host's value did not change: the slow round heals it }
  for I := 1 to cUnits do if I <> Dead then Client[I] := 1;
  for Step := 1 to 50 do Second;
  N := 0;
  for I := 1 to cUnits do if (I <> Dead) and (Client[I] <> Host[I]) then Inc(N);
  AssertEquals('all healed by the slow round', 0, N);
  { hit points of 0 are never sent }
  Host[20] := 0;
  for Step := 1 to 10 do Second;
  AssertTrue(Client[20] > 0);
  { a unit in a fight goes before the others, for some time after it as well }
  H.Clear;
  H.Start(2, 51);
  N := 0;
  for Step := 1 to 22 do
  begin
    H.Start(2, 51);
    for I := 1 to 4000 do H.Add(I, 100, (I > 3960) and (Step <= 5));
    P.Sub_005B4544(1200);
    AssertEquals('one in 20', cSyncHealthMost, H.WriteUnits(P));
    if Pos(HexOfId(4000), HexOf(P)) > 0 then Inc(N);
  end;
  AssertEquals('with each package while it counts as fighting', 5 + cSyncHealthFight - 1, N);
  { buildings: the changed ones and the attacked ones at once, all of them in three packages }
  H.Clear;
  FillChar(Seen, SizeOf(Seen), 0);
  for Step := 1 to 6 do
  begin
    H.Start(2, 51);
    for I := 1 to 60 do
      if (I = 7) and (Step = 6) then H.Add(I, 4000) else H.Add(I, 5000, (I = 9) and (Step >= 4));
    P.Sub_005B4544(1200);
    N := H.WriteBuildings(P);
    AssertEquals('bytes', 10 + 9 * N, P.Sub_005B3E30);
    AssertTrue('a third and what is urgent', (N >= 20) and (N <= 22));
    for I := 1 to 60 do
      if Pos(HexOfId(I), HexOf(P)) > 0 then Inc(Seen[I]);
    if Step = 3 then
      for I := 1 to 60 do AssertEquals('once in three, building ' + IntToStr(I), 1, Seen[I]);
    if Step >= 4 then AssertTrue('attacked, its value on the host is as before', Pos(HexOfId(9), HexOf(P)) > 0);
    if Step = 6 then AssertTrue('hit', Pos(HexOfId(7), HexOf(P)) > 0);
  end;
  P.Free;
  H.Free;
end;

procedure TTestSyncGuard.TestWhoWalksToTheHostsPlace;
const
  cStands = cSyncTagStands or (1 shl 12) or (1 shl 16);    { no weapon, no resource }
  cWalks = (cStands and not (1 shl 3)) or (1 shl 4);
  cFights = (cStands and not (1 shl 6)) or cSyncTagAttack;
var
  S: TSyncPlaces;
  T: Double;
  X: Single;

  { how often is unit Id sent in the next Seconds }
  function Sent(Id, Tag, Seconds: Integer; GoalX: Single = 0): Integer;
  var
    I: Integer;
  begin
    Result := 0;
    for I := 1 to Seconds * 2 do
    begin
      T := T + 0.5;
      S.Start(cSyncPlaceUnits);
      if S.Look(Id, Tag, X, 0, GoalX, 0, T) then Inc(Result);
    end;
  end;

var
  I, N: Integer;
begin
  AssertEquals('stand and sync bits out, move in', (cStands and not (1 shl 10)) or (1 shl 11),
    SyncWalkTag(cStands or cSyncTagSync));
  S := TSyncPlaces.Create;
  T := 100;
  X := 5;
  AssertEquals('it stands, no doubt', 0, Sent(1, cStands, 100));
  AssertEquals('the slow round', 1, Sent(1, cStands, 50));
  AssertEquals('and again', 1, Sent(1, cStands, 120));
  { it reached its goal }
  AssertEquals(0, Sent(1, cWalks, 5, 5));
  AssertEquals('reached the goal', 0, Sent(1, cStands or cSyncTagSync, 100));
  { it stopped away from it }
  AssertEquals(0, Sent(1, cWalks, 5, 9));
  AssertEquals('not at once', 0, Sent(1, cStands, 2));
  AssertEquals('then', 1, Sent(1, cStands, 2));
  AssertEquals('once more after 10 s', 1, Sent(1, cStands, 15));
  AssertEquals('enough', 0, Sent(1, cStands, 60));
  { it fought }
  AssertEquals('never while it fights', 0, Sent(1, cFights, 300));
  AssertEquals(2, Sent(1, cStands, 30));
  { it was pushed }
  X := 5.3;
  AssertEquals('a little is nothing', 0, Sent(1, cStands, 30));
  X := 5.7;
  AssertEquals(2, Sent(1, cStands, 30));
  { never: dying, being born, working, hidden in a building, turning, ordered to move }
  AssertEquals(0, Sent(2, cSyncTagDeath or (cStands and not 1), 300));
  AssertEquals(0, Sent(2, 2 or (cStands and not 1), 300));
  AssertEquals(0, Sent(2, (cStands and not (1 shl 6)) or (1 shl 8), 300));
  AssertEquals(0, Sent(2, (cStands and not (1 shl 6)) or (1 shl 9), 300));
  AssertEquals(0, Sent(2, (cStands and not (1 shl 20)) or cSyncTagHide, 300));
  AssertEquals(0, Sent(2, (cStands and not (1 shl 3)) or (1 shl 5), 300));
  AssertEquals(0, Sent(2, SyncWalkTag(cStands), 300));
  { many at once: only so many in one package, nobody is forgotten }
  for I := 1000 to 1199 do S.Look(I, cFights, 0, 0, 0, 0, T);
  for I := 1000 to 1199 do S.Look(I, cStands, 0, 0, 0, 0, T);
  T := T + 3;
  for N := 1 to 7 do
  begin
    S.Start(cSyncPlaceUnits);
    X := 0;
    for I := 1199 downto 1000 do if S.Look(I, cStands, 0, 0, 0, 0, T + N * 0.5) then X := X + 1;
    if N < 7 then AssertEquals(30, X, 0) else AssertEquals(20, X, 0);
  end;
  S.Free;
end;

procedure TTestSyncGuard.TestStopNamesTheUnitsPlace;
const
  cStop = cSyncTagStands or (1 shl 29);
begin
  AssertFalse('off', SyncStopsElsewhere(cStop, True, 0, 0, 9, 0));
  SyncGuardOn[sgOwnPlaceAtStop] := True;
  AssertTrue('the place of the enemy', SyncStopsElsewhere(cStop, True, 0, 0, 9, 0));
  AssertFalse('its own place', SyncStopsElsewhere(cStop, True, 3, 4, 3, 4));
  AssertFalse('a gun fires at the ground', SyncStopsElsewhere(cStop or (1 shl 7), False, 0, 0, 9, 0));
  AssertTrue('its enemy has just died', SyncStopsElsewhere(cStop, False, 0, 0, 1, 0));
  AssertFalse('the client is not to compare', SyncStopsElsewhere(cSyncTagStands, True, 0, 0, 9, 0));
  AssertFalse('it walks', SyncStopsElsewhere((cStop and not (1 shl 3)) or cSyncTagWalks, True, 0, 0, 9, 0));
  AssertFalse('it is ordered to walk', SyncStopsElsewhere(cStop or cSyncTagGo, True, 0, 0, 9, 0));
  AssertTrue(SyncStopsElsewhere(cStop, True, 0, 0, 1, 0));
  AssertEquals('counted', 3, SyncGuardCount[sgOwnPlaceAtStop].Acted);
  AssertEquals('one far away', 1, SyncGuardCount[sgOwnPlaceAtStop].Second);
end;

procedure TTestSyncGuard.TestHostSendsItsWay;
var
  S: TSyncWays;
  A, B: Integer;
  W: TSyncWay;
begin
  S := TSyncWays.Create;
  try
    AssertFalse('the way still leads to the goal before', S.Look(5, 30, 0, [0, 0, 5, 9, 9, 9], 0, A, B));
    AssertTrue('a way with a bend', S.Look(5, 30, 0, [0, 0, 10, 8, 20, 8, 30, 0], 0, A, B));
    AssertEquals('without the start', 1, A);
    AssertEquals('and the goal', 2, B);
    AssertFalse('once', S.Look(5, 30, 0, [0, 0, 10, 7, 20, 8, 30, 0], 1, A, B));
    AssertFalse('a point has been passed', S.Look(5, 30, 0, [0, 0, 20, 8, 30, 0], 1, A, B));
    AssertTrue('a detour on the way', S.Look(5, 30, 0, [0, 0, 20, 8, 21, 9, 22, 9, 30, 0], 2, A, B));
    AssertEquals('from here on', 2, A);
    AssertEquals(3, B);
    AssertTrue('planned anew to the same goal', S.Look(5, 30, 0, [19, 7, 20, 12, 30, 0], 0, A, B));
    AssertFalse('a straight way', S.Look(5, 60, 0, [20, 0, 60, 0], 0, A, B));
    AssertFalse('nearly straight', S.Look(5, 60, 5, [20, 5, 40, 5.4, 60, 5], 0, A, B));
    AssertFalse('nonsense', S.Look(5, 60, 5, [20, 5, 40, 9, 60, 5], 3, A, B));
    AssertFalse(S.Look(0, 60, 5, [20, 5, 40, 9, 60, 5], 1, A, B));
    AssertFalse('the client has none', S.Get(7, 30, 0, 1000, W));
    S.Put(7, 30, 0, [10, 8, 20, 8], 1000);
    AssertTrue('it comes before the own plan', S.Get(7, 30.01, 0, 1500, W));
    AssertEquals(4, Length(W));
    AssertEquals(8, W[3], 0);
    AssertFalse('meant for another goal', S.Get(7, 31, 0, 1500, W));
    AssertFalse('too old', S.Get(7, 30, 0, 2500, W));
    S.Clear;
    AssertFalse(S.Get(7, 30, 0, 1500, W));
  finally
    S.Free;
  end;
end;

procedure TTestSyncGuard.TestStepsAreTheSameEverywhere;
begin
  AssertEquals('off', 50, SyncSectionMax(50, 2000, 0.02));
  SyncGuardOn[sgEvenSteps] := True;
  AssertTrue('a fifth of the units in a fifth of the time', Abs(SyncSectionMax(50, 2000, 0.02) - 401) <= 1);
  AssertEquals('never fewer than the script wants', 700, SyncSectionMax(700, 2000, 0.02));
  AssertEquals('all in a long frame', 2000, SyncSectionMax(50, 2000, 0.5));
  AssertEquals('all are few', 50, SyncSectionMax(50, 30, 0.02));
  AssertEquals('no time has passed', 50, SyncSectionMax(50, 2000, 0));
end;

procedure TTestSyncGuard.TestBlowEndIsLeftToTheHost;
begin
  AssertFalse('off', SyncLeavesBlowEnd(cSyncBlowEnd, 3, 1, True));
  SyncGuardOn[sgKeepHostTarget] := True;
  AssertTrue('a client in a package', SyncLeavesBlowEnd(cSyncBlowEnd, 3, 1, True));
  AssertTrue('a client', SyncLeavesBlowEnd(cSyncBlowEnd, 3, 1, False));
  AssertFalse('a replay: the engine refuses it', SyncLeavesBlowEnd(cSyncBlowEnd, 1, 0, True));
  AssertFalse('the host', SyncLeavesBlowEnd(cSyncBlowEnd, 3, 3, True));
  AssertFalse('a client that became the host', SyncLeavesBlowEnd(cSyncBlowEnd, 3, 2, True));
  AssertFalse('between two hosts', SyncLeavesBlowEnd(cSyncBlowEnd, 3, 0, True));
  AssertFalse('a game alone', SyncLeavesBlowEnd(cSyncBlowEnd, 0, 0, True));
  AssertFalse('a game alone that is recorded', SyncLeavesBlowEnd(cSyncBlowEnd, 2, 0, True));
  AssertFalse('the blow itself', SyncLeavesBlowEnd('OnAclAnimationReachedAttack', 3, 1, True));
  AssertEquals('counted', 2, SyncGuardCount[sgKeepHostTarget].Acted);
  AssertEquals('one in a package', 1, SyncGuardCount[sgKeepHostTarget].Second);
end;

procedure TTestSyncGuard.TestBlowKeepsItsSpeed;
const
  A = cSyncTagAttack or 8;                                  { attack, idle }
begin
  AssertFalse('off', SyncKeepsBlowSpeed(A, A, 0.8, 1, 3, 1));
  SyncGuardOn[sgKeepBlowSpeed] := True;
  AssertTrue('a turn ends during a blow', SyncKeepsBlowSpeed(A, A, 0.8, 1, 3, 1));
  AssertFalse('nothing changed', SyncKeepsBlowSpeed(A, A, 0.8, 0.8, 3, 1));
  AssertFalse('a walking unit', SyncKeepsBlowSpeed(16, 16, 0.8, 1, 3, 1));
  AssertFalse('the attack ends', SyncKeepsBlowSpeed(A, 8, 0.8, 1, 3, 1));
  AssertFalse('the attack begins', SyncKeepsBlowSpeed(8, A, 1, 0.8, 3, 1));
  AssertFalse('the host', SyncKeepsBlowSpeed(A, A, 0.8, 1, 3, 3));
  AssertFalse('a game alone', SyncKeepsBlowSpeed(A, A, 0.8, 1, 0, 0));
  AssertFalse('a replay', SyncKeepsBlowSpeed(A, A, 0.8, 1, 1, 0));
  AssertEquals('counted', 1, Integer(SyncGuardCount[sgKeepBlowSpeed].Acted));
end;

procedure TTestSyncGuard.TestAttackCarriesItsTarget;
const
  A = cSyncTagAttack or 8;
begin
  AssertEquals('off', $18, SyncTargetFlags(A, $18, True));
  SyncGuardOn[sgRepeatTarget] := True;
  AssertEquals('an attack', $19, SyncTargetFlags(A, $18, True));
  AssertEquals('with the place and the angle', $1F, SyncTargetFlags(A, $1E, True));
  AssertEquals('it has the target already', $19, SyncTargetFlags(A, $19, True));
  AssertEquals('no target', $18, SyncTargetFlags(A, $18, False));
  AssertEquals('no attack', $18, SyncTargetFlags(8, $18, True));
  AssertEquals('counted', 2, Integer(SyncGuardCount[sgRepeatTarget].Acted));
  AssertEquals('three bytes each', 6, Integer(SyncGuardCount[sgRepeatTarget].Bytes));
end;

procedure TTestSyncGuard.TestBlowIsHeld;
begin
  AssertFalse('off', SyncHoldsBlow(cSyncBlow, 3, 1, False));
  SyncGuardOn[sgHoldBlow] := True;
  AssertTrue('a client', SyncHoldsBlow(cSyncBlow, 3, 1, False));
  AssertFalse('the first blow comes in a package', SyncHoldsBlow(cSyncBlow, 3, 1, True));
  AssertFalse('the end of a blow', SyncHoldsBlow(cSyncBlowEnd, 3, 1, False));
  AssertFalse('the host', SyncHoldsBlow(cSyncBlow, 3, 3, False));
  AssertFalse('a replay', SyncHoldsBlow(cSyncBlow, 1, 0, False));
  AssertFalse('a game alone', SyncHoldsBlow(cSyncBlow, 0, 0, False));
  AssertEquals('counted', 1, Integer(SyncGuardCount[sgHoldBlow].Acted));
end;

{ the animation runs the state on a host, and on a client that follows the host it does not }
procedure TTestSyncGuard.TestAnimationLeavesBlowEndOut;
var
  Prj, OldProject: TXProject;
  Script, OldScript: TXDMScript;
  SM: TXStateMachine;
  Prop: TXStateMachineProperty;
  Data: TXProperties;
  Obj: TXGameObject;
  Ctl: TXAnimationController;
  Item: TXAnimationCycleItem;

  function Ran(const State: string): string;
  begin
    SM.Sub_00863A54(-1);
    Item.FExecuteStateName := State;
    Ctl.Sub_0086F238(Item);
    Result := SM.Sub_00863B2C;
  end;

begin
  OldProject := G_008FA508;
  OldScript := gDMScript;
  Prj := TXProject(TXProject.NewInstance);
  Script := TXDMScript(TXDMScript.NewInstance);
  SM := TXStateMachine.Create;
  Prop := TXStateMachineProperty(TXStateMachineProperty.NewInstance);      { not active: the state is set, not run }
  Data := TXProperties(TXProperties.NewInstance);
  Obj := TXGameObject(TXGameObject.NewInstance);
  Ctl := TXAnimationController(TXAnimationController.NewInstance);
  Item := TXAnimationCycleItem.Create(nil);
  try
    SM.Sub_00863B8C.FName := 'Nothing';
    SM.Sub_00863B8C.FName := 'OnAclAnimationReachedAttack';
    SM.Sub_00863B8C.FName := cSyncBlowEnd;
    Prop.FStateMachine := SM;
    Data.FStateMachineProperty := Prop;
    Obj.FObjectData := Data;
    Ctl.Owner := Obj;
    Item.FAction := actExecuteState;
    G_008FA508 := Prj;
    gDMScript := Script;
    Script.F4C := Prj;
    Prj.FRecordManager := TXRecordManager.Create(Prj);
    Prj.FRecordManager.FField0328 := 3;
    Prj.FRecordManager.FMode := 1;
    AssertEquals('a client, off', cSyncBlowEnd, Ran(cSyncBlowEnd));
    SyncGuardOn[sgKeepHostTarget] := True;
    AssertEquals('a client', '', Ran(cSyncBlowEnd));
    AssertEquals('the blow itself', 'OnAclAnimationReachedAttack', Ran('OnAclAnimationReachedAttack'));
    Prj.FRecordManager.FMode := 3;
    AssertEquals('the host', cSyncBlowEnd, Ran(cSyncBlowEnd));
  finally
    Prj.FRecordManager.FField0328 := 0;                    { there is no connection to close }
    Prj.FRecordManager.FMode := 0;
    Prj.FRecordManager.Free;
    G_008FA508 := OldProject;
    gDMScript := OldScript;
    Item.Free;
    SM.Free;
    Ctl.FreeInstance;
    Obj.FreeInstance;
    Data.FreeInstance;
    Prop.FreeInstance;
    Script.FreeInstance;
    Prj.FreeInstance;
  end;
end;

initialization
  RegisterTest(TTestSyncGuard);
end.
