unit XTrigger;

interface

uses Classes, OSWMisc, OSWCadencer, OSWSerializer, XDateTimeManager, XStateMachine;

type
  TXTrigger = class;
  TXTriggerEvents = class;
  TXTriggerEvent = class;
  TXTriggerManager = class;
  TXTrigger = class(TObject) // @size $1C
  public
    FManager: TXTriggerManager; // @offset $04
    FName: AnsiString; // @offset $08
    FDescription: AnsiString; // @offset $0C
    FEnabled: Boolean; // @offset $10
    FFreeEventOnEnd: Boolean; // @offset $11
    FStateMachine: TXStateMachine; // @offset $14
    FEvents: TXTriggerEvents; // @offset $18
    constructor Create(Manager: TXTriggerManager); // @addr $85FE24
    destructor Destroy; override; // @addr $85FEA4
    procedure SaveToStream(Stream: TStream); // @addr $85FF94
    procedure ToParserStruct(Node: TOSWParserStruct); // @addr $8601F0
    procedure LoadFromStream(Stream: TStream); // @addr $85FFEC
    procedure FromParserStruct(Node: TOSWParserStruct); // @addr $860094
    procedure DoProgress(const Times: TProgressTimes); // @addr $85FEDC
    procedure DoRun; // @addr $85FF3C
    procedure SetTriggerEvents(Value: TXTriggerEvents); // @unbound
    procedure SetStateMachine(Value: TXStateMachine); // @unbound
  published
    property Enabled: Boolean read FEnabled write FEnabled default True;
    property FreeEventOnEnd: Boolean read FFreeEventOnEnd write FFreeEventOnEnd default False;
    property TriggerEvents: TXTriggerEvents read FEvents write SetTriggerEvents;
    property StateMachine: TXStateMachine read FStateMachine write SetStateMachine;
    property TriggerName: AnsiString read FName write FName;
    property TriggerDescription: AnsiString read FDescription write FDescription;
  end;

  TXTriggerEvents = class(TCollection) // @size $1C
  public
    FTrigger: TXTrigger; // @offset $18
    constructor Create(Trigger: TXTrigger); // @addr $8602EC
    function GetItems(Index: Integer): TXTriggerEvent; // @addr $86032C
    function Add: TXTriggerEvent; // @addr $860340
    function TriggerEventByName(Name: AnsiString): TXTriggerEvent; // @addr $860358
    procedure ToParserStruct(Node: TOSWParserStruct); // @addr $86084C
    procedure SaveToStream(Stream: TStream); // @addr $8603E4
    procedure FromParserStruct(Node: TOSWParserStruct); // @addr $86066C
    procedure LoadFromStream(Stream: TStream); // @addr $860534
    procedure SetItems(Index: Integer; Value: TXTriggerEvent); // @unbound
    function FindItemID(ID: Integer): TXTriggerEvent; // @unbound
  end;

  TXTriggerEventMode = (temCadencer); // @size $01
  TXTriggerEventType = (tetOneShot, tetContinuous, tetPeriodic); // @size $01

  TXTriggerEvent = class(TCollectionItem) // @size $40
  public
    FName: AnsiString; // @offset $0C
    FStartTime: Double; // @offset $10
    FEndTime: Double; // @offset $18
    FElapsed: Double; // @offset $20
    FPeriod: Double; // @offset $28
    FEventType: TXTriggerEventType; // @offset $30
    FEventMode: TXTriggerEventMode; // @offset $31
    FOnEventState: AnsiString; // @offset $34
    FEnabled: Boolean; // @offset $38
    FExecutionCount: Integer; // @offset $3C
    constructor Create(Collection: TCollection); override; // @addr $860A54 @slot $1C
    destructor Destroy; override; // @addr $860B38
    procedure SetName(Name: AnsiString); // @addr $860D14
    procedure DoEventState(Time: Double); // @addr $860DC0
    procedure DoRun; // @addr $860F28
    procedure DoProgress(const Times: TProgressTimes); // @addr $860DFC
    function GetDisplayName: AnsiString; override; // @addr $860B60 @slot $0C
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

  TXTriggerManager = class(TOSWUpdateAbleComponent) // @size $40
  public
    FTriggers: TList; // @offset $30
    FCadencer: TOSWCadencer; // @offset $34
    FDateTimeManager: TXDateTimeManager; // @offset $38
    FEnabled: Boolean; // @offset $3C
    procedure DoProgress(const Times: TProgressTimes); override; // @addr $861064 @slot $30
    procedure Notification(AComponent: TComponent; Operation: TOperation); override; // @addr $860F60 @slot $10
    procedure SetCadencer(Value: TOSWCadencer); // @addr $860F88
    procedure SetEnabled(Value: Boolean); // @addr $860F78
    procedure SetDateTimeManager(Value: TXDateTimeManager); // @addr $860F7C
    function Count: Integer; // @addr $86122C
    function GetTrigger(Index: Integer): TXTrigger; // @addr $860FB4
    constructor Create(AOwner: TComponent); override; // @addr $860FDC @slot $2C
    destructor Destroy; override; // @addr $861030
    function Add: TXTrigger; // @addr $8610E0
    procedure Delete(Index: Integer); // @addr $861184
    procedure Clear; // @addr $861204
    function TriggerByName(const Name: AnsiString): TXTrigger; // @addr $8611B8
    procedure SaveToStream(Stream: TStream); // @addr $861234
    procedure LoadFromStream(Stream: TStream); // @addr $861290
    procedure LoadFromBinFile(const FileName: AnsiString); // @addr $861330
    procedure SaveToTextFile(const FileName: AnsiString); // @addr $861390
    procedure LoadFromTextFile(const FileName: AnsiString); // @addr $8613D8
    procedure FromParserStruct(Node: TOSWParserStruct); // @addr $861430
    procedure ToParserStruct(Node: TOSWParserStruct); // @addr $8614C8
    procedure DoRun; // @addr $8610A4
    procedure SaveToBinFile(const filename: AnsiString); // @addr $8612D0
    procedure Remove(Trigger: TXTrigger); // @unbound
    function IndexOf(Trigger: TXTrigger): Integer; // @unbound
  published
    property Enabled: Boolean read FEnabled write SetEnabled;
    property DateTimeManager: TXDateTimeManager read FDateTimeManager write SetDateTimeManager;
    property Cadencer: TOSWCadencer read FCadencer write SetCadencer;
  end;

const
  cTXTriggerEventMode: array[TXTriggerEventMode] of AnsiString = ('temCadencer'); // @addr $8FACA4 @indirect $8FBE08
  cTXTriggerEventType: array[TXTriggerEventType] of AnsiString = ('tetOneShot', 'tetContinuous', 'tetPeriodic'); // @addr $8FACA8 @indirect $8FC524

implementation

uses SysUtils, XTypes, XProject, XMisc, OSWApplicationFileIO;

{ @routine $85FE24 TXTrigger_Create }
constructor TXTrigger.Create(Manager: TXTriggerManager);
begin
  FManager := Manager;
  FEnabled := True;
  FFreeEventOnEnd := False;
  FStateMachine := TXStateMachine.Create;
  FStateMachine.Initialize;
  FStateMachine.FTagObjectByStateMachine := PtrInt(Self);
  FEvents := TXTriggerEvents.Create(Self);
  FName := '';
  FDescription := '';
end;
{ @end $85FE24 }

{ @routine $85FEA4 TXTrigger_Destroy }
destructor TXTrigger.Destroy;
begin
  FStateMachine.Free;
  FEvents.Free;
  inherited Destroy;
end;
{ @end $85FEA4 }

procedure TXTrigger.SetTriggerEvents(Value: TXTriggerEvents);
begin
  FEvents.Assign(Value);
end;

procedure TXTrigger.SetStateMachine(Value: TXStateMachine);
begin
  FStateMachine.Assign(Value);
  FStateMachine.Initialize;
  FStateMachine.FTagObjectByStateMachine := PtrInt(Self);
end;

{ @routine $85FEDC TXTrigger_DoProgress }
procedure TXTrigger.DoProgress(const Times: TProgressTimes);
var
  I: Integer;
begin
  if not FEnabled then Exit;
  for I := FEvents.Count - 1 downto 0 do
    if FEvents.GetItems(I).FEnabled and (Length(FEvents.GetItems(I).FOnEventState) > 0) then
      FEvents.GetItems(I).DoProgress(Times);
end;
{ @end $85FEDC }

{ @routine $85FF3C TXTrigger_DoRun }
procedure TXTrigger.DoRun;
var
  I: Integer;
begin
  if not FEnabled then Exit;
  for I := FEvents.Count - 1 downto 0 do
    if FEvents.GetItems(I).FEnabled and (Length(FEvents.GetItems(I).FOnEventState) > 0) then
      FEvents.GetItems(I).DoRun;
end;
{ @end $85FF3C }

{ @routine $85FF94 TXTrigger_SaveToStream }
procedure TXTrigger.SaveToStream(Stream: TStream);
begin
  if Assigned(Stream) then
  begin
    SaveStrStream(Stream, FName);
    SaveStrStream(Stream, FDescription);
    Stream.Write(FEnabled, SizeOf(FEnabled));
    Stream.Write(FFreeEventOnEnd, SizeOf(FFreeEventOnEnd));
    FEvents.SaveToStream(Stream);
    FStateMachine.SaveToBinStream(Stream);
  end;
end;
{ @end $85FF94 }

{ @routine $85FFEC TXTrigger_LoadFromStream }
procedure TXTrigger.LoadFromStream(Stream: TStream);
begin
  if Assigned(Stream) then
  begin
    FName := LoadStrStream(Stream);
    FDescription := LoadStrStream(Stream);
    Stream.Read(FEnabled, SizeOf(FEnabled));
    Stream.Read(FFreeEventOnEnd, SizeOf(FFreeEventOnEnd));
    FEvents.LoadFromStream(Stream);
    FStateMachine.LoadFromBinStream(Stream);
  end;
end;
{ @end $85FFEC }

{ @routine $860094 TXTrigger_FromParserStruct }
procedure TXTrigger.FromParserStruct(Node: TOSWParserStruct);
var
  State: TOSWParserStruct;
begin
  FName := Node.ReadAsString('TriggerName', '');
  FDescription := Node.ReadAsString('TriggerDescription', '');
  FEnabled := Node.ReadAsBoolean('Enabled', False);
  FFreeEventOnEnd := Node.ReadAsBoolean('FreeEventOnEnd', False);
  FEvents.FromParserStruct(Node.GetChild('TriggerEvents'));
  State := Node.GetChild('StateMachine');
  if Assigned(State) then FStateMachine.FromParserStruct(State, False);
end;
{ @end $860094 }

{ @routine $8601F0 TXTrigger_ToParserStruct }
procedure TXTrigger.ToParserStruct(Node: TOSWParserStruct);
begin
  Node.WriteAsString('TriggerName', FName);
  Node.WriteAsString('TriggerDescription', FDescription);
  Node.WriteAsBoolean('Enabled', FEnabled);
  Node.WriteAsBoolean('FreeEventOnEnd', FFreeEventOnEnd);
  FEvents.ToParserStruct(Node.AddChild('TriggerEvents'));
  FStateMachine.ToParserStruct(Node.AddChild('StateMachine'));
end;
{ @end $8601F0 }

{ @routine $8602EC TXTriggerEvents_Create }
constructor TXTriggerEvents.Create(Trigger: TXTrigger);
begin
  FTrigger := Trigger;
  inherited Create(TXTriggerEvent);
end;
{ @end $8602EC }

procedure TXTriggerEvents.SetItems(Index: Integer; Value: TXTriggerEvent);
begin
  inherited SetItem(Index, Value);
end;

{ @routine $86032C TXTriggerEvents_GetItems }
function TXTriggerEvents.GetItems(Index: Integer): TXTriggerEvent;
begin
  Result := TXTriggerEvent(Items[Index]);
end;
{ @end $86032C }

{ @routine $860340 TXTriggerEvents_Add }
function TXTriggerEvents.Add: TXTriggerEvent;
begin
  Result := inherited Add as TXTriggerEvent;
end;
{ @end $860340 }

function TXTriggerEvents.FindItemID(ID: Integer): TXTriggerEvent;
begin
  Result := inherited FindItemID(ID) as TXTriggerEvent;
end;

{ @routine $860358 TXTriggerEvents_TriggerEventByName }
function TXTriggerEvents.TriggerEventByName(Name: AnsiString): TXTriggerEvent;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if SameText(GetItems(I).FName, Name) then
    begin
      Result := GetItems(I);
      Break;
    end;
end;
{ @end $860358 }

{ @routine $8603E4 TXTriggerEvents_SaveToStream }
procedure TXTriggerEvents.SaveToStream(Stream: TStream);
var
  N, I: Integer;
  Time: Double;
  Kind: TXTriggerEventType;
  Mode: TXTriggerEventMode;
  Enabled: Boolean;
begin
  if Assigned(Stream) then
  begin
    N := Count;
    Stream.Write(N, SizeOf(N));
    for I := 0 to Count - 1 do
    begin
      SaveStrStream(Stream, GetItems(I).FName);
      Time := GetItems(I).FStartTime;
      Stream.Write(Time, SizeOf(Time));
      Time := GetItems(I).FEndTime;
      Stream.Write(Time, SizeOf(Time));
      Time := GetItems(I).FPeriod;
      Stream.Write(Time, SizeOf(Time));
      Kind := GetItems(I).FEventType;
      Stream.Write(Kind, SizeOf(Kind));
      Mode := GetItems(I).FEventMode;
      Stream.Write(Mode, SizeOf(Mode));
      SaveStrStream(Stream, GetItems(I).FOnEventState);
      Enabled := GetItems(I).FEnabled;
      Stream.Write(Enabled, SizeOf(Enabled));
    end;
  end;
end;
{ @end $8603E4 }

{ @routine $860534 TXTriggerEvents_LoadFromStream }
procedure TXTriggerEvents.LoadFromStream(Stream: TStream);
var
  N, I: Integer;
  Text: AnsiString;
  Time: Double;
  Kind: TXTriggerEventType;
  Mode: TXTriggerEventMode;
  Enabled: Boolean;
  Event: TXTriggerEvent;
begin
  if Assigned(Stream) then
  begin
    Stream.Read(N, SizeOf(N));
    for I := 0 to N - 1 do
    begin
      Event := Add;
      Text := LoadStrStream(Stream);
      Event.SetName(Text);
      Stream.Read(Time, SizeOf(Time));
      Event.FStartTime := Time;
      Stream.Read(Time, SizeOf(Time));
      Event.FEndTime := Time;
      Stream.Read(Time, SizeOf(Time));
      Event.FPeriod := Time;
      Stream.Read(Kind, SizeOf(Kind));
      Event.FEventType := Kind;
      Stream.Read(Mode, SizeOf(Mode));
      Event.FEventMode := Mode;
      Text := LoadStrStream(Stream);
      Event.FOnEventState := Text;
      Stream.Read(Enabled, SizeOf(Enabled));
      Event.FEnabled := Enabled;
    end;
  end;
end;
{ @end $860534 }

{ @routine $86066C TXTriggerEvents_FromParserStruct }
procedure TXTriggerEvents.FromParserStruct(Node: TOSWParserStruct);
var
  Item: TOSWParserStruct;
  Event: TXTriggerEvent;
  I: Integer;
begin
  if Assigned(Node) then
    for I := 0 to Node.GetCount - 1 do
    begin
      Item := Node.GetChildByIndex(I);
      Event := Add;
      Event.SetName(Item.ReadAsString('name', ''));
      Event.FStartTime := Item.ReadAsSingle('StartTime', 0);
      Event.FEndTime := Item.ReadAsSingle('EndTime', 0);
      Event.FPeriod := Item.ReadAsSingle('Period', 0);
      Event.FEventType := StringToTriggerEventType(Item.ReadAsString('EventType', ''));
      Event.FEventMode := StringToTriggerEventMode(Item.ReadAsString('EventMode', ''));
      Event.FOnEventState := Item.ReadAsString('OnEventState', '');
      Event.FEnabled := Item.ReadAsBoolean('Enabled', False);
    end;
end;
{ @end $86066C }

{ @routine $86084C TXTriggerEvents_ToParserStruct }
procedure TXTriggerEvents.ToParserStruct(Node: TOSWParserStruct);
var
  I: Integer;
  Item: TOSWParserStruct;
begin
  for I := 0 to Count - 1 do
  begin
    Item := Node.AddChild('*');
    Item.WriteAsString('name', GetItems(I).FName);
    Item.WriteAsSingle('StartTime', GetItems(I).FStartTime);
    Item.WriteAsSingle('EndTime', GetItems(I).FEndTime);
    Item.WriteAsSingle('Period', GetItems(I).FPeriod);
    Item.WriteAsString('EventType', TriggerEventTypeToString(GetItems(I).FEventType));
    Item.WriteAsString('EventMode', TriggerEventModeToString(GetItems(I).FEventMode));
    Item.WriteAsString('OnEventState', GetItems(I).FOnEventState);
    Item.WriteAsBoolean('Enabled', GetItems(I).FEnabled);
  end;
end;
{ @end $86084C }

{ @routine $860A54 TXTriggerEvent_Create }
constructor TXTriggerEvent.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  FName := Format('Event%d', [Index]);
  FStartTime := 0;
  FEndTime := 0;
  FElapsed := 0;
  FPeriod := 0;
  FEventType := tetOneShot;
  FEventMode := temCadencer;
  FOnEventState := '';
  FEnabled := False;
  FExecutionCount := 0;
end;
{ @end $860A54 }

{ @routine $860B38 TXTriggerEvent_Destroy }
destructor TXTriggerEvent.Destroy;
begin
  inherited Destroy;
end;
{ @end $860B38 }

{ @routine $860B60 TXTriggerEvent_GetDisplayName }
function TXTriggerEvent.GetDisplayName: AnsiString;
begin
  if FEventMode = temCadencer then
    case FEventType of
      tetOneShot: Result := FName + Format(' (OneShot ST=%g)', [FStartTime]);
      tetContinuous: Result := FName + Format(' (Continuous ST=%g ET=%g)', [FStartTime, FEndTime]);
      tetPeriodic: Result := FName + Format(' (Periodic ST=%g ET=%g P=%g)', [FStartTime, FEndTime, FPeriod]);
    end;
end;
{ @end $860B60 }

{ @routine $860D14 TXTriggerEvent_SetName }
procedure TXTriggerEvent.SetName(Name: AnsiString);
var
  Unique: Boolean;
  Events: TXTriggerEvents;
  I: Integer;
begin
  Unique := True;
  Events := Collection as TXTriggerEvents;
  for I := 0 to Events.Count - 1 do
    if Events.GetItems(I).FName = Name then Unique := False;
  if Unique and (Name <> '') then FName := Name;
end;
{ @end $860D14 }

{ @routine $860DC0 TXTriggerEvent_DoEventState }
procedure TXTriggerEvent.DoEventState(Time: Double);
begin
  if Length(FOnEventState) > 0 then
  begin
    TXTriggerEvents(Collection).FTrigger.FStateMachine.SwitchToState(FOnEventState);
    TXTriggerEvents(Collection).FTrigger.FStateMachine.Evaluate;
  end;
  Inc(FExecutionCount);
end;
{ @end $860DC0 }

{ @routine $860DFC TXTriggerEvent_DoProgress }
procedure TXTriggerEvent.DoProgress(const Times: TProgressTimes);
begin
  if FEventMode = temCadencer then
    case FEventType of
      tetOneShot: if (Times.NewTime >= FStartTime) and (FExecutionCount = 0) then DoEventState(Times.NewTime);
      tetContinuous: if ((Times.NewTime >= FStartTime) and (Times.NewTime <= FEndTime)) or ((FStartTime = 0) and (FEndTime = 0)) then DoEventState(Times.NewTime);
      tetPeriodic: if (((Times.NewTime >= FStartTime) and (Times.NewTime <= FEndTime)) or ((FStartTime = 0) and (FEndTime = 0))) and (FPeriod > 0) then
      begin
        FElapsed := FElapsed + Times.DeltaTime * 1000 * ActiveManager.GetCurrentIntervalFactor / FPeriod;
        if FElapsed > 1 then
        begin
          DoEventState(Times.NewTime);
          FElapsed := 0;
        end;
      end;
    end;
end;
{ @end $860DFC }

{ @routine $860F28 TXTriggerEvent_DoRun }
procedure TXTriggerEvent.DoRun;
begin
  if FEventMode = temCadencer then
    if Length(FOnEventState) > 0 then
    begin
      TXTriggerEvents(Collection).FTrigger.FStateMachine.SwitchToState(FOnEventState);
      TXTriggerEvents(Collection).FTrigger.FStateMachine.Evaluate;
    end;
end;
{ @end $860F28 }

{ @routine $860F60 TXTriggerManager_Notification }
procedure TXTriggerManager.Notification(AComponent: TComponent; Operation: TOperation);
begin
  if (Operation = opRemove) and (AComponent = FCadencer) then FCadencer := nil;
  inherited Notification(AComponent, Operation);
end;
{ @end $860F60 }

{ @routine $860F78 TXTriggerManager_SetEnabled }
procedure TXTriggerManager.SetEnabled(Value: Boolean);
begin
  FEnabled := Value;
end;
{ @end $860F78 }

{ @routine $860F7C TXTriggerManager_SetDateTimeManager }
procedure TXTriggerManager.SetDateTimeManager(Value: TXDateTimeManager);
begin
  if Value <> FDateTimeManager then FDateTimeManager := Value;
end;
{ @end $860F7C }

{ @routine $860F88 TXTriggerManager_SetCadencer }
procedure TXTriggerManager.SetCadencer(Value: TOSWCadencer);
begin
  if Value <> FCadencer then
  begin
    if FCadencer <> nil then FCadencer.Unsubscribe(Self);
    FCadencer := Value;
    if FCadencer <> nil then FCadencer.Subscribe(Self);
  end;
end;
{ @end $860F88 }

{ @routine $860FB4 TXTriggerManager_GetTrigger }
function TXTriggerManager.GetTrigger(Index: Integer): TXTrigger;
begin
  if (Index >= 0) and (Index < Count) then Result := TXTrigger(FTriggers[Index]) else Result := nil;
end;
{ @end $860FB4 }

{ @routine $860FDC TXTriggerManager_Create }
constructor TXTriggerManager.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FTriggers := TList.Create;
  FCadencer := nil;
  FDateTimeManager := nil;
  FEnabled := False;
end;
{ @end $860FDC }

{ @routine $861030 TXTriggerManager_Destroy }
destructor TXTriggerManager.Destroy;
begin
  Clear;
  FTriggers.Free;
  inherited Destroy;
end;
{ @end $861030 }

{ @routine $861064 TXTriggerManager_DoProgress }
procedure TXTriggerManager.DoProgress(const Times: TProgressTimes);
var
  I: Integer;
begin
  if FEnabled and (TXProject(Owner).FProjectMode = pmRun) then
    for I := Count - 1 downto 0 do GetTrigger(I).DoProgress(Times);
end;
{ @end $861064 }

{ @routine $8610A4 TXTriggerManager_DoRun }
procedure TXTriggerManager.DoRun;
var
  I: Integer;
begin
  if FEnabled and (TXProject(Owner).FProjectMode = pmRun) then
    for I := Count - 1 downto 0 do GetTrigger(I).DoRun;
end;
{ @end $8610A4 }

{ @routine $8610E0 TXTriggerManager_Add }
function TXTriggerManager.Add: TXTrigger;
begin
  Result := TXTrigger.Create(Self);
  Result.FEnabled := True;
  FTriggers.Add(Result);
  Result.FName := Format('Trigger%d', [Count - 1]);
end;
{ @end $8610E0 }

procedure TXTriggerManager.Remove(Trigger: TXTrigger);
begin
  Delete(IndexOf(Trigger));
end;

{ @routine $861184 TXTriggerManager_Delete }
procedure TXTriggerManager.Delete(Index: Integer);
begin
  if (Index >= 0) and (Index < Count) then
  begin
    TXTrigger(FTriggers[Index]).Destroy;
    FTriggers.Delete(Index);
  end;
end;
{ @end $861184 }

function TXTriggerManager.IndexOf(Trigger: TXTrigger): Integer;
begin
  Result := FTriggers.IndexOf(Trigger);
end;

{ @routine $8611B8 TXTriggerManager_TriggerByName }
function TXTriggerManager.TriggerByName(const Name: AnsiString): TXTrigger;
var
  I: Integer;
begin
  Result := nil;
  for I := Count - 1 downto 0 do
    if SameText(GetTrigger(I).FName, Name) then
    begin
      Result := GetTrigger(I);
      Break;
    end;
end;
{ @end $8611B8 }

{ @routine $861204 TXTriggerManager_Clear }
procedure TXTriggerManager.Clear;
var
  I: Integer;
begin
  for I := Count - 1 downto 0 do Delete(I);
end;
{ @end $861204 }

{ @routine $86122C TXTriggerManager_Count }
function TXTriggerManager.Count: Integer;
begin
  Result := FTriggers.Count;
end;
{ @end $86122C }

{ @routine $861234 TXTriggerManager_SaveToStream }
procedure TXTriggerManager.SaveToStream(Stream: TStream);
var
  N, I: Integer;
begin
  if Assigned(Stream) then
  begin
    N := Count;
    Stream.Write(N, SizeOf(N));
    for I := 0 to Count - 1 do
      GetTrigger(I).SaveToStream(Stream);
  end;
end;
{ @end $861234 }

{ @routine $861290 TXTriggerManager_LoadFromStream }
procedure TXTriggerManager.LoadFromStream(Stream: TStream);
var
  N, I: Integer;
begin
  Clear;
  if Assigned(Stream) then
  begin
    Stream.Read(N, SizeOf(N));
    for I := 0 to N - 1 do
      Add.LoadFromStream(Stream);
  end;
end;
{ @end $861290 }

{ @routine $8612D0 TXTriggerManager_SaveToBinFile }
procedure TXTriggerManager.SaveToBinFile(const filename: AnsiString);
var
  Stream: TStream;
begin
  if FileCreateValid(filename) then
  begin
    Stream := CreateFileStream(filename, fmCreate, False);
    try
      SaveToStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;
{ @end $8612D0 }

{ @routine $861330 TXTriggerManager_LoadFromBinFile }
procedure TXTriggerManager.LoadFromBinFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileStreamExists(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
    try
      LoadFromStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;
{ @end $861330 }

{ @routine $861390 TXTriggerManager_SaveToTextFile }
procedure TXTriggerManager.SaveToTextFile(const FileName: AnsiString);
var
  Parser: TOSWParserEx;
begin
  if FileName <> '' then
  begin
    Parser := TOSWParserEx.Create;
    ToParserStruct(Parser.AddSection(nil, '', '', ''));
    Parser.SaveToFile(FileName);
    Parser.Destroy;
  end;
end;
{ @end $861390 }

{ @routine $8613D8 TXTriggerManager_LoadFromTextFile }
procedure TXTriggerManager.LoadFromTextFile(const FileName: AnsiString);
var
  Parser: TOSWParserEx;
begin
  if FileStreamExists(FileName) then
  begin
    Parser := TOSWParserEx.Create;
    Parser.LoadFromFile(FileName);
    if Parser.GetSection(0) <> nil then FromParserStruct(Parser.GetSection(0));
    Parser.Destroy;
  end;
end;
{ @end $8613D8 }

{ @routine $861430 TXTriggerManager_FromParserStruct }
procedure TXTriggerManager.FromParserStruct(Node: TOSWParserStruct);
var
  I: Integer;
  Item, Root: TOSWParserStruct;
  Trigger: TXTrigger;
begin
  Clear;
  if Assigned(Node) then
  begin
    Root := Node.GetChild('TriggerManager');
    if Assigned(Root) then
      for I := 0 to Root.GetCount - 1 do
      begin
        Item := Root.GetChildByIndex(I);
        Trigger := Add;
        Trigger.FromParserStruct(Item);
      end;
    FEnabled := Root.ReadAsBoolean('Enabled', False);
  end;
end;
{ @end $861430 }

{ @routine $8614C8 TXTriggerManager_ToParserStruct }
procedure TXTriggerManager.ToParserStruct(Node: TOSWParserStruct);
var
  I: Integer;
  Item, Root: TOSWParserStruct;
begin
  Root := Node.AddChild('TriggerManager');
  for I := 0 to Count - 1 do
    begin
      Item := Root.AddChild('*');
      GetTrigger(I).ToParserStruct(Item);
    end;
  Root.WriteAsBoolean('Enabled', FEnabled);
end;
{ @end $8614C8 }

// @unit-initialization $8615B8
// @unit-finalization $86155C
initialization
end.
