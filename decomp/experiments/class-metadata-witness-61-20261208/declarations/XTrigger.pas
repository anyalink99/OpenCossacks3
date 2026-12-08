unit XTrigger;

{ Classes of the native unit XTrigger declared by the twenty-first class witness route (class-metadata-witness-21, META15).
  Owned lists and collections of their unit (RTTI unit name); each field is evidenced by its installed constructor,
  destructor or loader and named after that role (declarations.json: name_evidence).
  Only the layout is described: the methods stay native. }

interface

uses Classes, OSWMisc, OSWCadencer, XDateTimeManager;

type
  { Sixty-first route (class-metadata-witness-61, ANON17): the trigger event, a fork of GLScene's TTimeEvent
    (GLTimeEventsMgr): published properties of the RTTI record (enumerations TypeInfo of unit XTrigger); FElapsedTime
    and FTickCount carry the GLScene names of the same roles (declarations.json cites the native accesses). }
  TXTriggerEventType = (tetOneShot, tetContinuous, tetPeriodic);
  TXTriggerEventMode = (temCadencer);

  TXTriggerEvent = class(TCollectionItem)
  private
    FName: String;                               { 0C }
    FStartTime: Double;                          { 10 }
    FEndTime: Double;                            { 18 }
    FElapsedTime: Double;                        { 20 }
    FPeriod: Double;                             { 28 }
    FEventType: TXTriggerEventType;              { 30 }
    FEventMode: TXTriggerEventMode;              { 31 }
    FOnEventState: String;                       { 34 }
    FEnabled: Boolean;                           { 38 }
    FTickCount: Cardinal;                        { 3C }
    procedure dep_00860D14(Value: String);
  published
    property Name: String read FName write dep_00860D14;
    property StartTime: Double read FStartTime write FStartTime;
    property EndTime: Double read FEndTime write FEndTime;
    property Period: Double read FPeriod write FPeriod;
    property EventType: TXTriggerEventType read FEventType write FEventType default tetOneShot;
    property EventMode: TXTriggerEventMode read FEventMode write FEventMode default temCadencer;
    property OnEventState: String read FOnEventState write FOnEventState;
    property Enabled: Boolean read FEnabled write FEnabled default True;
  end;

  TXTriggerEvents = class(TCollection)
  private
    FOwner: TObject;                             { 18 TXTrigger }
  end;

  { Thirty-fourth route (class-metadata-witness-34, CORE14): the trigger manager; FTriggers is a descriptive name. }
  TXTriggerManager = class(TOSWUpdateAbleComponent)
  private
    FTriggers: TList;                            { 30 }
    FCadencer: TOSWCadencer;                     { 34 }
    FDateTimeManager: TXDateTimeManager;         { 38 }
    FEnabled: Boolean;                           { 3C }
    procedure dep_00860F78(Value: Boolean);
    procedure dep_00860F7C(Value: TXDateTimeManager);
    procedure dep_00860F88(Value: TOSWCadencer);
  published
    property Enabled: Boolean read FEnabled write dep_00860F78;
    property DateTimeManager: TXDateTimeManager read FDateTimeManager write dep_00860F7C;
    property Cadencer: TOSWCadencer read FCadencer write dep_00860F88;
  end;

implementation

procedure TXTriggerEvent.dep_00860D14(Value: String); begin end;

procedure TXTriggerManager.dep_00860F78(Value: Boolean); begin end;
procedure TXTriggerManager.dep_00860F7C(Value: TXDateTimeManager); begin end;
procedure TXTriggerManager.dep_00860F88(Value: TOSWCadencer); begin end;

end.
