unit XTrigger;
{$I oc3.inc}

{ Map triggers (native unit XTrigger): the trigger manager of a map (cadenced component, owned by the project),
  its triggers (name, description, state machine, timed events) and the timed events that switch the trigger's
  state machine to a state. Ported from this repository's decomp/ recovery and the disassembly of
  decomp/game-g/cossacks.exe.

  TXTrigger (VMT 0x85F960, InstanceSize $1C, parent TObject, no RTTI): field names are invented from their use and
  from the keys of its parser node ('TriggerName', 'TriggerDescription', 'Enabled', 'FreeEventOnEnd',
  'TriggerEvents', 'StateMachine'). TXTriggerEvent (VMT 0x85FB10, InstanceSize $40): field names from its published
  properties (native RTTI); $20 is the periodic accumulator (no property).

  Stream format (saves), kept byte for byte:
    manager: trigger count (4), triggers.
    trigger: name, description (ReadNativeString strings), Enabled (1), FreeEventOnEnd (1), events, state machine.
    events: count (4), per event: name, StartTime (Double 8), EndTime (8), Period (8), EventType (1),
            EventMode (1), OnEventState (string), Enabled (1).

  Routine names without a native name are Sub_<VA8>; comments give the meaning. }

interface

uses
  Classes, OSWMisc, OSWCadencer, XDateTimeManager, XStateMachine, OSWSerializer;

type
  TXTriggerEventType = (tetOneShot, tetContinuous, tetPeriodic);
  TXTriggerEventMode = (temCadencer);

  TXTriggerManager = class;
  TXTriggerEvents = class;

  TXTrigger = class(TObject)
  public
    FOwner: TXTriggerManager;            { 04 }
    FName: AnsiString;                   { 08 TriggerName }
    FDescription: AnsiString;            { 0C TriggerDescription }
    FEnabled: Boolean;                   { 10 }
    FFreeEventOnEnd: Boolean;            { 11 }
    FStateMachine: TXStateMachine;       { 14 }
    FEvents: TXTriggerEvents;            { 18 }
    constructor Create(AOwner: TXTriggerManager);
    destructor Destroy; override;
    procedure Sub_0085FEDC(const progressTime: TProgressTimes);  { progress the enabled events }
    procedure Sub_0085FF3C;                                       { apply the enabled events' states }
    procedure Sub_0085FF94(Stream: TStream);                      { save }
    procedure Sub_0085FFEC(Stream: TStream);                      { load }
    procedure Sub_00860094(Node: TOSWParserStruct);               { load from a parser node }
    procedure Sub_008601F0(Node: TOSWParserStruct);               { save to a parser node }
  end;

  TXTriggerEvent = class(TCollectionItem)
  private
    FName: AnsiString;                   { 0C }
    FStartTime: Double;                  { 10 }
    FEndTime: Double;                    { 18 }
    FAccumulator: Double;                { 20 }
    FPeriod: Double;                     { 28 }
    FEventType: TXTriggerEventType;      { 30 }
    FEventMode: TXTriggerEventMode;      { 31 }
    FOnEventState: AnsiString;           { 34 }
    FEnabled: Boolean;                   { 38 }
    FFireCount: Integer;                 { 3C }
  protected
    function GetDisplayName: string; override;
  public
    constructor Create(Collection: TCollection); override;
    destructor Destroy; override;
    procedure SetName(Value: AnsiString);
    procedure Sub_00860DC0(Time: Double);                        { fire: switch the state machine }
    procedure Sub_00860DFC(const progressTime: TProgressTimes);  { progress }
    procedure Sub_00860F28;                                      { apply the state }
  published
    property Name: AnsiString read FName write SetName;
    property StartTime: Double read FStartTime write FStartTime;
    property EndTime: Double read FEndTime write FEndTime;
    property Period: Double read FPeriod write FPeriod;
    property EventType: TXTriggerEventType read FEventType write FEventType default tetOneShot;
    property EventMode: TXTriggerEventMode read FEventMode write FEventMode default temCadencer;
    property OnEventState: AnsiString read FOnEventState write FOnEventState;
    property Enabled: Boolean read FEnabled write FEnabled default True;
  end;

  TXTriggerEvents = class(TCollection)
  private
    FOwner: TObject;                             { 18 TXTrigger }
  public
    constructor Create(AOwner: TObject);
    function Sub_0086032C(Index: Integer): TXTriggerEvent;       { item }
    function Sub_00860340: TXTriggerEvent;                       { add }
    function Sub_00860358(Name: AnsiString): TXTriggerEvent;     { find by name (SameText) }
    procedure Sub_008603E4(Stream: TStream);                     { save }
    procedure Sub_00860534(Stream: TStream);                     { load (appends) }
    procedure Sub_0086066C(Node: TOSWParserStruct);              { load from a parser node (appends) }
    procedure Sub_0086084C(Node: TOSWParserStruct);              { save to a parser node }
  end;

  { Thirty-fourth route (class-metadata-witness-34, CORE14): the trigger manager; FTriggers is a descriptive name. }
  TXTriggerManager = class(TOSWUpdateAbleComponent)
  public { f5: private in the native class; set up by XMap }
    FTriggers: TList;                            { 30 }
    FCadencer: TOSWCadencer;                     { 34 }
    FDateTimeManager: TXDateTimeManager;         { 38 }
    FEnabled: Boolean;                           { 3C }
    procedure SetEnabled(Value: Boolean);
    procedure SetDateTimeManager(Value: TXDateTimeManager);
    procedure SetCadencer(Value: TOSWCadencer);
  protected
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Sub_00890850(const progressTime: TProgressTimes); override;  { slot 12, 0x861064 }
    function Sub_00860FB4(Index: Integer): TXTrigger;             { trigger or nil }
    procedure Sub_008610A4;                                       { apply all event states }
    function Sub_008610E0: TXTrigger;                             { add a trigger 'Trigger<n>' }
    procedure Sub_00861184(Index: Integer);                       { delete trigger }
    function Sub_008611B8(const Name: AnsiString): TXTrigger;     { find by name (SameText, last first) }
    procedure Sub_00861204;                                       { clear }
    function Sub_0086122C: Integer;                               { trigger count }
    procedure Sub_00861234(Stream: TStream);                      { save }
    procedure Sub_00861290(Stream: TStream);                      { load }
    procedure Sub_008612D0(const FileName: AnsiString);           { save to a binary file }
    procedure Sub_00861330(const FileName: AnsiString);           { load from a binary file }
    procedure Sub_00861390(const FileName: AnsiString);           { save to a text parser file }
    procedure Sub_008613D8(const FileName: AnsiString);           { load from a parser file }
    procedure Sub_00861430(Node: TOSWParserStruct);               { load from a parser node }
    procedure Sub_008614C8(Node: TOSWParserStruct);               { save to a parser node }
  published
    property Enabled: Boolean read FEnabled write SetEnabled;
    property DateTimeManager: TXDateTimeManager read FDateTimeManager write SetDateTimeManager;
    property Cadencer: TOSWCadencer read FCadencer write SetCadencer;
  end;

const
  { Name tables of the event mode and type (native $008FACA4 and $008FACA8; read by ValueReader). }
  G008FACA4: array[0..0] of AnsiString = ('temCadencer');
  G008FACA8: array[0..2] of AnsiString = ('tetOneShot', 'tetContinuous', 'tetPeriodic');

implementation

uses
  SysUtils, D7FloatStr, ValueReader, OSWApplicationFileIO, XProject;

{ TXTrigger }

constructor TXTrigger.Create(AOwner: TXTriggerManager);
begin
  inherited Create;
  FOwner := AOwner;
  FEnabled := True;
  FFreeEventOnEnd := False;
  FStateMachine := TXStateMachine.Create;
  FStateMachine.Sub_00863A5C;
  FStateMachine.FField0842 := Self;
  FEvents := TXTriggerEvents.Create(Self);
  FName := '';
  FDescription := '';
end;

destructor TXTrigger.Destroy;
begin
  FStateMachine.Free;
  FEvents.Free;
  inherited Destroy;
end;

procedure TXTrigger.Sub_0085FEDC(const progressTime: TProgressTimes);
var
  I: Integer;
begin
  if FEnabled then
    for I := FEvents.Count - 1 downto 0 do
      if FEvents.Sub_0086032C(I).FEnabled and (Length(FEvents.Sub_0086032C(I).FOnEventState) > 0) then
        FEvents.Sub_0086032C(I).Sub_00860DFC(progressTime);
end;

procedure TXTrigger.Sub_0085FF3C;
var
  I: Integer;
begin
  if FEnabled then
    for I := FEvents.Count - 1 downto 0 do
      if FEvents.Sub_0086032C(I).FEnabled and (Length(FEvents.Sub_0086032C(I).FOnEventState) > 0) then
        FEvents.Sub_0086032C(I).Sub_00860F28;
end;

procedure TXTrigger.Sub_0085FF94(Stream: TStream);
begin
  if Stream <> nil then
  begin
    WriteNativeString(Stream, FName);
    WriteNativeString(Stream, FDescription);
    Stream.Write(FEnabled, 1);
    Stream.Write(FFreeEventOnEnd, 1);
    FEvents.Sub_008603E4(Stream);
    FStateMachine.Sub_00863620(Stream);
  end;
end;

procedure TXTrigger.Sub_0085FFEC(Stream: TStream);
var
  S1, S2: AnsiString;
begin
  if Stream <> nil then
  begin
    ReadNativeString(Stream, S1);
    FName := S1;
    ReadNativeString(Stream, S2);
    FDescription := S2;
    Stream.Read(FEnabled, 1);
    Stream.Read(FFreeEventOnEnd, 1);
    FEvents.Sub_00860534(Stream);
    FStateMachine.Sub_00863780(Stream);
  end;
end;

procedure TXTrigger.Sub_00860094(Node: TOSWParserStruct);
var
  N: TOSWParserStruct;
begin
  FName := Node.Sub_00896BAC('TriggerName', '');
  FDescription := Node.Sub_00896BAC('TriggerDescription', '');
  FEnabled := Node.Sub_008967B4('Enabled', False);
  FFreeEventOnEnd := Node.Sub_008967B4('FreeEventOnEnd', False);
  FEvents.Sub_0086066C(Node.Sub_008959F8('TriggerEvents'));
  N := Node.Sub_008959F8('StateMachine');
  if N <> nil then
    FStateMachine.Sub_00862988(N, False);
end;

procedure TXTrigger.Sub_008601F0(Node: TOSWParserStruct);
begin
  Node.Sub_008971C4('TriggerName', FName);
  Node.Sub_008971C4('TriggerDescription', FDescription);
  Node.Sub_00896E90('Enabled', FEnabled);
  Node.Sub_00896E90('FreeEventOnEnd', FFreeEventOnEnd);
  FEvents.Sub_0086084C(Node.Sub_00895430('TriggerEvents'));
  FStateMachine.Sub_00862CC4(Node.Sub_00895430('StateMachine'));
end;

{ TXTriggerEvents }

constructor TXTriggerEvents.Create(AOwner: TObject);
begin
  FOwner := AOwner;
  inherited Create(TXTriggerEvent);
end;

function TXTriggerEvents.Sub_0086032C(Index: Integer): TXTriggerEvent;
begin
  Result := TXTriggerEvent(Items[Index]);
end;

function TXTriggerEvents.Sub_00860340: TXTriggerEvent;
begin
  Result := Add as TXTriggerEvent;
end;

function TXTriggerEvents.Sub_00860358(Name: AnsiString): TXTriggerEvent;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if SameText(Sub_0086032C(I).FName, Name) then
    begin
      Result := Sub_0086032C(I);
      Break;
    end;
end;

procedure TXTriggerEvents.Sub_008603E4(Stream: TStream);
var
  N, I: Integer;
  D: Double;
  B: Byte;
begin
  if Stream <> nil then
  begin
    N := Count;
    Stream.Write(N, 4);
    for I := 0 to Count - 1 do
    begin
      WriteNativeString(Stream, Sub_0086032C(I).FName);
      D := Sub_0086032C(I).FStartTime;
      Stream.Write(D, 8);
      D := Sub_0086032C(I).FEndTime;
      Stream.Write(D, 8);
      D := Sub_0086032C(I).FPeriod;
      Stream.Write(D, 8);
      B := Ord(Sub_0086032C(I).FEventType);
      Stream.Write(B, 1);
      B := Ord(Sub_0086032C(I).FEventMode);
      Stream.Write(B, 1);
      WriteNativeString(Stream, Sub_0086032C(I).FOnEventState);
      B := Ord(Sub_0086032C(I).FEnabled);
      Stream.Write(B, 1);
    end;
  end;
end;

procedure TXTriggerEvents.Sub_00860534(Stream: TStream);
var
  N, I: Integer;
  S: AnsiString;
  D: Double;
  B: Byte;
  E: TXTriggerEvent;
begin
  if Stream <> nil then
  begin
    Stream.Read(N, 4);
    for I := 0 to N - 1 do
    begin
      E := Sub_00860340;
      ReadNativeString(Stream, S);
      E.SetName(S);
      Stream.Read(D, 8);
      E.FStartTime := D;
      Stream.Read(D, 8);
      E.FEndTime := D;
      Stream.Read(D, 8);
      E.FPeriod := D;
      Stream.Read(B, 1);
      E.FEventType := TXTriggerEventType(B);
      Stream.Read(B, 1);
      E.FEventMode := TXTriggerEventMode(B);
      ReadNativeString(Stream, S);
      E.FOnEventState := S;
      Stream.Read(B, 1);
      E.FEnabled := Boolean(B);
    end;
  end;
end;

procedure TXTriggerEvents.Sub_0086066C(Node: TOSWParserStruct);
var
  I: Integer;
  C: TOSWParserStruct;
  E: TXTriggerEvent;
begin
  if Node <> nil then
    for I := 0 to Node.Sub_008959B0 - 1 do
    begin
      C := Node.Sub_00895D5C(I);
      E := Sub_00860340;
      E.SetName(C.Sub_00896BAC('name', ''));
      E.FStartTime := C.Sub_00896B1C('StartTime', 0);
      E.FEndTime := C.Sub_00896B1C('EndTime', 0);
      E.FPeriod := C.Sub_00896B1C('Period', 0);
      E.FEventType := TXTriggerEventType(Sub_008472AC(C.Sub_00896BAC('EventType', '')));
      E.FEventMode := TXTriggerEventMode(Sub_008472E4(C.Sub_00896BAC('EventMode', '')));
      E.FOnEventState := C.Sub_00896BAC('OnEventState', '');
      E.FEnabled := C.Sub_008967B4('Enabled', False);
    end;
end;

procedure TXTriggerEvents.Sub_0086084C(Node: TOSWParserStruct);
var
  I: Integer;
  C: TOSWParserStruct;
begin
  for I := 0 to Count - 1 do
  begin
    C := Node.Sub_00895430('*');
    C.Sub_008971C4('name', Sub_0086032C(I).FName);
    C.Sub_0089713C('StartTime', Sub_0086032C(I).FStartTime);
    C.Sub_0089713C('EndTime', Sub_0086032C(I).FEndTime);
    C.Sub_0089713C('Period', Sub_0086032C(I).FPeriod);
    C.Sub_008971C4('EventType', Sub_0084728C(Ord(Sub_0086032C(I).FEventType)));
    C.Sub_008971C4('EventMode', Sub_008472C4(Ord(Sub_0086032C(I).FEventMode)));
    C.Sub_008971C4('OnEventState', Sub_0086032C(I).FOnEventState);
    C.Sub_00896E90('Enabled', Sub_0086032C(I).FEnabled);
  end;
end;

{ TXTriggerEvent }

constructor TXTriggerEvent.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  FName := Format('Event%d', [Index]);
  FStartTime := 0;
  FEndTime := 0;
  FAccumulator := 0;
  FPeriod := 0;
  FEventType := tetOneShot;
  FEventMode := temCadencer;
  FOnEventState := '';
  FEnabled := False;
  FFireCount := 0;
end;

destructor TXTriggerEvent.Destroy;
begin
  inherited Destroy;
end;

function TXTriggerEvent.GetDisplayName: string;
begin
  { native quirk: the result is left untouched for a non-cadencer mode or an unknown type }
  if FEventMode = temCadencer then
    case FEventType of
      tetOneShot:
        Result := FName + ' (OneShot ST=' + D7FormatG(FStartTime) + ')';
      tetContinuous:
        Result := FName + ' (Continuous ST=' + D7FormatG(FStartTime) + ' ET=' + D7FormatG(FEndTime) + ')';
      tetPeriodic:
        Result := FName + ' (Periodic ST=' + D7FormatG(FStartTime) + ' ET=' + D7FormatG(FEndTime) +
          ' P=' + D7FormatG(FPeriod) + ')';
    end;
end;

procedure TXTriggerEvent.SetName(Value: AnsiString);
var
  Unique: Boolean;
  L: TXTriggerEvents;
  I: Integer;
begin
  Unique := True;
  L := Collection as TXTriggerEvents;
  for I := 0 to L.Count - 1 do
    if L.Sub_0086032C(I).FName = Value then
      Unique := False;
  if Unique and (Value <> '') then
    FName := Value;
end;

procedure TXTriggerEvent.Sub_00860DC0(Time: Double);
begin
  if Length(FOnEventState) > 0 then
  begin
    TXTrigger(TXTriggerEvents(Collection).FOwner).FStateMachine.Sub_00863A38(FOnEventState);
    TXTrigger(TXTriggerEvents(Collection).FOwner).FStateMachine.Sub_00863984;
  end;
  Inc(FFireCount);
end;

procedure TXTriggerEvent.Sub_00860DFC(const progressTime: TProgressTimes);
begin
  if FEventMode = temCadencer then
    case FEventType of
      tetOneShot:
        if (progressTime.newTime >= FStartTime) and (FFireCount = 0) then
          Sub_00860DC0(progressTime.newTime);
      tetContinuous:
        if ((progressTime.newTime >= FStartTime) and (progressTime.newTime <= FEndTime)) or
          ((FStartTime = 0) and (FEndTime = 0)) then
          Sub_00860DC0(progressTime.newTime);
      tetPeriodic:
        if (((progressTime.newTime >= FStartTime) and (progressTime.newTime <= FEndTime)) or
          ((FStartTime = 0) and (FEndTime = 0))) and (FPeriod > 0) then
        begin
          FAccumulator := Sub_00872CE4.GetCurrentIntervalFactor * (progressTime.deltaTime * 1000) / FPeriod +
            FAccumulator;
          if FAccumulator > 1 then
          begin
            Sub_00860DC0(progressTime.newTime);
            FAccumulator := 0;
          end;
        end;
    end;
end;

procedure TXTriggerEvent.Sub_00860F28;
begin
  if FEventMode <> temCadencer then
    Exit;
  if Length(FOnEventState) <= 0 then
    Exit;
  TXTrigger(TXTriggerEvents(Collection).FOwner).FStateMachine.Sub_00863A38(FOnEventState);
  TXTrigger(TXTriggerEvents(Collection).FOwner).FStateMachine.Sub_00863984;
end;

{ TXTriggerManager }

constructor TXTriggerManager.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FTriggers := TList.Create;
  FCadencer := nil;
  FDateTimeManager := nil;
  FEnabled := False;
end;

destructor TXTriggerManager.Destroy;
begin
  Sub_00861204;
  FTriggers.Free;
  inherited Destroy;
end;

procedure TXTriggerManager.Notification(AComponent: TComponent; Operation: TOperation);
begin
  if (Operation = opRemove) and (AComponent = FCadencer) then
    FCadencer := nil;
  inherited Notification(AComponent, Operation);
end;

procedure TXTriggerManager.SetEnabled(Value: Boolean);
begin
  FEnabled := Value;
end;

procedure TXTriggerManager.SetDateTimeManager(Value: TXDateTimeManager);
begin
  if Value <> FDateTimeManager then
    FDateTimeManager := Value;
end;

procedure TXTriggerManager.SetCadencer(Value: TOSWCadencer);
begin
  if FCadencer <> Value then
  begin
    if FCadencer <> nil then
      FCadencer.Sub_0050ABEC(Self);
    FCadencer := Value;
    if FCadencer <> nil then
      FCadencer.Sub_0050ABAC(Self);
  end;
end;

function TXTriggerManager.Sub_00860FB4(Index: Integer): TXTrigger;
begin
  if (Index >= 0) and (Index < Sub_0086122C) then
    Result := TXTrigger(FTriggers[Index])
  else
    Result := nil;
end;

procedure TXTriggerManager.Sub_00890850(const progressTime: TProgressTimes);
var
  I: Integer;
begin
  if not FEnabled then
    Exit;
  if TXProject(Owner).Mode <> pmRun then
    Exit;
  for I := Sub_0086122C - 1 downto 0 do
    Sub_00860FB4(I).Sub_0085FEDC(progressTime);
end;

procedure TXTriggerManager.Sub_008610A4;
var
  I: Integer;
begin
  if not FEnabled then
    Exit;
  if TXProject(Owner).Mode <> pmRun then
    Exit;
  for I := Sub_0086122C - 1 downto 0 do
    Sub_00860FB4(I).Sub_0085FF3C;
end;

function TXTriggerManager.Sub_008610E0: TXTrigger;
begin
  Result := TXTrigger.Create(Self);
  Result.FEnabled := True;
  FTriggers.Add(Result);
  Result.FName := Format('Trigger%d', [Sub_0086122C - 1]);
end;

procedure TXTriggerManager.Sub_00861184(Index: Integer);
begin
  if Index < 0 then
    Exit;
  if Index >= Sub_0086122C then
    Exit;
  TXTrigger(FTriggers[Index]).Destroy;
  FTriggers.Delete(Index);
end;

function TXTriggerManager.Sub_008611B8(const Name: AnsiString): TXTrigger;
var
  I: Integer;
begin
  Result := nil;
  for I := Sub_0086122C - 1 downto 0 do
    if SameText(Sub_00860FB4(I).FName, Name) then
    begin
      Result := Sub_00860FB4(I);
      Break;
    end;
end;

procedure TXTriggerManager.Sub_00861204;
var
  I: Integer;
begin
  for I := Sub_0086122C - 1 downto 0 do
    Sub_00861184(I);
end;

function TXTriggerManager.Sub_0086122C: Integer;
begin
  Result := FTriggers.Count;
end;

procedure TXTriggerManager.Sub_00861234(Stream: TStream);
var
  N, I: Integer;
begin
  if Stream <> nil then
  begin
    N := Sub_0086122C;
    Stream.Write(N, 4);
    for I := 0 to Sub_0086122C - 1 do
      Sub_00860FB4(I).Sub_0085FF94(Stream);
  end;
end;

procedure TXTriggerManager.Sub_00861290(Stream: TStream);
var
  N, I: Integer;
begin
  Sub_00861204;
  if Stream <> nil then
  begin
    Stream.Read(N, 4);
    for I := 0 to N - 1 do
      Sub_008610E0.Sub_0085FFEC(Stream);
  end;
end;

procedure TXTriggerManager.Sub_008612D0(const FileName: AnsiString);
var
  S: TStream;
begin
  { 0x8469A4 is called with FileName in EAX but ignores it }
  if Sub_008469A4 = 0 then
    Exit;
  S := Sub_004C32FC(FileName, $FFFF, False);
  try
    Sub_00861234(S);
  finally
    S.Free;
  end;
end;

procedure TXTriggerManager.Sub_00861330(const FileName: AnsiString);
var
  S: TStream;
begin
  if not Sub_004C3618(FileName) then
    Exit;
  S := Sub_004C32FC(FileName, $20, False);
  try
    Sub_00861290(S);
  finally
    S.Free;
  end;
end;

procedure TXTriggerManager.Sub_00861390(const FileName: AnsiString);
var
  P: TOSWParserEx;
begin
  if FileName = '' then
    Exit;
  P := TOSWParserEx.Create;
  Sub_008614C8(P.Sub_00899DBC(nil, '', '', ''));
  P.Sub_0089940C(FileName);
  P.Destroy;
end;

procedure TXTriggerManager.Sub_008613D8(const FileName: AnsiString);
var
  P: TOSWParserEx;
begin
  if not Sub_004C3618(FileName) then
    Exit;
  P := TOSWParserEx.Create;
  P.Sub_008990CC(FileName);
  if P.Sub_008990A4(0) <> nil then
    Sub_00861430(P.Sub_008990A4(0));
  P.Destroy;
end;

procedure TXTriggerManager.Sub_00861430(Node: TOSWParserStruct);
var
  I: Integer;
  N, C: TOSWParserStruct;
begin
  Sub_00861204;
  if Node <> nil then
  begin
    N := Node.Sub_008959F8('TriggerManager');
    if N <> nil then
      for I := 0 to N.Sub_008959B0 - 1 do
      begin
        C := N.Sub_00895D5C(I);
        Sub_008610E0.Sub_00860094(C);
      end;
    { native quirk: read even when the 'TriggerManager' node is missing (N = nil) }
    FEnabled := N.Sub_008967B4('Enabled', False);
  end;
end;

procedure TXTriggerManager.Sub_008614C8(Node: TOSWParserStruct);
var
  S, C: TOSWParserStruct;
  I: Integer;
begin
  S := Node.Sub_00895430('TriggerManager');
  for I := 0 to Sub_0086122C - 1 do
  begin
    C := S.Sub_00895430('*');
    Sub_00860FB4(I).Sub_008601F0(C);
  end;
  S.Sub_00896E90('Enabled', FEnabled);
end;

end.
