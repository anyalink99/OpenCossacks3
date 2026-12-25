unit XTrigger;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWMisc, OSWSerializer, OSWCadencer, XStateMachine, XDateTimeManager, OSWVectorTypes;

type
  TXTrigger = class;
  TXTriggerEvents = class;
  TXTriggerEvent = class;
  TXTriggerManager = class;
  TXTriggerEventType = (tetOneShot, tetContinuous, tetPeriodic);
  TXTriggerEventMode = (temCadencer);

  { InstanceSize 28 }
  TXTrigger = class(TObject)
  public
    FOwner: TXTriggerManager; // +4
    FName: string; // +8
    FDescription: string; // +C
    FEnabled: Boolean; // +10
    FFreeEventOnEnd: Boolean; // +11
    FStateMachine: TXStateMachine; // +14
    FEvents: TXTriggerEvents; // +18
    constructor Create(AOwner: TXTriggerManager); // @009DDB4C
    destructor Destroy; override; // @009DDBCC
    procedure SetTriggerEvents(ATriggerEvents: TXTriggerEvents); // @009DDC04
    procedure SetStateMachine(AStateMachine: TXStateMachine); // @009DDC14
    procedure DoProgress(const progressTime: TProgressTimes); // @009DDC30
    procedure DoRun; // @009DDC90
    procedure SaveToStream(Stream: TStream); // @009DDCE8
    procedure LoadFromStream(Stream: TStream); // @009DDD40
    procedure FromParserStruct(Node: TOSWParserStruct); // @009DDDE8
    procedure ToParserStruct(Node: TOSWParserStruct); // @009DDF44
    property Description: string read FDescription write FDescription; // ?
    property Events: TXTriggerEvents read FEvents write FEvents; // ?
    property Name: string read FName write FName; // ?
    property Owner: TXTriggerManager read FOwner write FOwner; // ?
  published
    property Enabled: Boolean read FEnabled write FEnabled default True;
    property FreeEventOnEnd: Boolean read FFreeEventOnEnd write FFreeEventOnEnd default False;
    property TriggerEvents: TXTriggerEvents read FEvents write SetTriggerEvents;
    property StateMachine: TXStateMachine read FStateMachine write SetStateMachine;
    property TriggerName: string read FName write FName;
    property TriggerDescription: string read FDescription write FDescription;
  end;

  { InstanceSize 28 }
  TXTriggerEvents = class(TCollection)
  public
    FOwner: TObject; // +18
    constructor Create(AOwner: TXTrigger); // @009DE040
    procedure SetItems(Index: Integer; ATriggerEvent: TXTriggerEvent);
    function GetItems(Index: Integer): TXTriggerEvent; // @009DE080
    function Add: TXTriggerEvent; // @009DE094
    function FindItemID(Index: Integer): TXTriggerEvent;
    function TriggerEventByName(Name: string): TXTriggerEvent; // @009DE0AC
    procedure SaveToStream(Stream: TStream); // @009DE138
    procedure LoadFromStream(Stream: TStream); // @009DE288
    procedure FromParserStruct(Node: TOSWParserStruct); // @009DE3C0
    procedure ToParserStruct(Node: TOSWParserStruct); // @009DE5A0
    property Items[Index: Integer]: TXTriggerEvent read GetItems; default;
    property Owner: TObject read FOwner write FOwner; // ?
  end;

  { InstanceSize 64 }
  TXTriggerEvent = class(TCollectionItem)
  public
    FName: string; // +C
    FStartTime: Double; // +10
    FEndTime: Double; // +18
    FAccumulator: Double; // +20
    FPeriod: Double; // +28
    FEventType: TXTriggerEventType; // +30
    FEventMode: TXTriggerEventMode; // +31
    FOnEventState: string; // +34
    FEnabled: Boolean; // +38
    FFireCount: Integer; // +3C
    constructor Create(Collection: TCollection); override; // @009DE7A8
    destructor Destroy; override; // @009DE88C
    function GetDisplayName: string; override; // @009DE8B4
    procedure SetName(const Value: string); // @009DEA68
    procedure DoEventState(Time: Double); // @009DEB14
    procedure DoProgress(const progressTime: TProgressTimes); // @009DEB50
    procedure DoRun; // @009DEC7C
    property Accumulator: Double read FAccumulator write FAccumulator; // ?
    property FireCount: Integer read FFireCount write FFireCount; // ?
  published
    property Name: string read FName write SetName;
    property StartTime: Double read FStartTime write FStartTime;
    property EndTime: Double read FEndTime write FEndTime;
    property Period: Double read FPeriod write FPeriod;
    property EventType: TXTriggerEventType read FEventType write FEventType default tetOneShot;
    property EventMode: TXTriggerEventMode read FEventMode write FEventMode default temCadencer;
    property OnEventState: string read FOnEventState write FOnEventState;
    property Enabled: Boolean read FEnabled write FEnabled default True;
  end;

  { InstanceSize 64 }
  TXTriggerManager = class(TOSWUpdateAbleComponent)
  public
    FTriggers: TList; // +30
    FCadencer: TOSWCadencer; // +34
    FDateTimeManager: TXDateTimeManager; // +38
    FEnabled: Boolean; // +3C
    procedure Notification(AComponent: TComponent; Operation: TOperation); override; // @009DECB4
    procedure SetEnabled(Value: Boolean); // @009DECCC
    procedure SetDateTimeManager(Value: TXDateTimeManager); // @009DECD0
    procedure SetCadencer(Value: TOSWCadencer); // @009DECDC
    function GetTrigger(Index: Integer): TXTrigger; // @009DED08
    constructor Create(AOwner: TComponent); override; // @009DED30
    destructor Destroy; override; // @009DED84
    procedure DoProgress(const ProgressTime: TProgressTimes); override; // @009DEDB8
    procedure DoRun; // @009DEDF8
    function Add: TXTrigger; // @009DEE34
    procedure Remove(ATrigger: TXTrigger); // @009DEED8
    procedure Delete(Index: Integer); // @009DEEF4
    function IndexOf(ATrigger: TXTrigger): Integer; // @009DEF28
    function TriggerByName(const Name: string): TXTrigger; // @009DEF34
    procedure Clear; // @009DEF80
    function Count: Integer; // @009DEFA8
    procedure SaveToStream(Stream: TStream); // @009DEFB0
    procedure LoadFromStream(Stream: TStream); // @009DF00C
    procedure SaveToBinFile(const FileName: string); // @009DF04C
    procedure LoadFromBinFile(const FileName: string); // @009DF0AC
    procedure SaveToTextFile(const FileName: string); // @009DF10C
    procedure LoadFromTextFile(const FileName: string); // @009DF154
    procedure FromParserStruct(Node: TOSWParserStruct); // @009DF1AC
    procedure ToParserStruct(Node: TOSWParserStruct); // @009DF244
    property Trigger[Index: Integer]: TXTrigger read GetTrigger; // ?
    property Triggers: TList read FTriggers write FTriggers; // ?
  published
    property Enabled: Boolean read FEnabled write SetEnabled;
    property DateTimeManager: TXDateTimeManager read FDateTimeManager write SetDateTimeManager;
    property Cadencer: TOSWCadencer read FCadencer write SetCadencer;
  end;

const
  ctXTriggerEventMode: array[TXTriggerEventMode] of string = (
    'temCadencer');
  ctXTriggerEventType: array[TXTriggerEventType] of string = (
    'tetOneShot', 'tetContinuous', 'tetPeriodic');


implementation


procedure TXTriggerEvents.SetItems(Index: Integer; ATriggerEvent: TXTriggerEvent);
begin
end;

function TXTriggerEvents.FindItemID(Index: Integer): TXTriggerEvent;
begin
end;

constructor TXTrigger.Create(AOwner: TXTriggerManager); {@009DDB4C}
begin
end;

destructor TXTrigger.Destroy; {@009DDBCC}
begin
end;

procedure TXTrigger.SetTriggerEvents(ATriggerEvents: TXTriggerEvents);
begin
  FEvents.Assign(ATriggerEvents);
end;

procedure TXTrigger.SetStateMachine(AStateMachine: TXStateMachine);
begin
  FStateMachine.Assign(AStateMachine);
  FStateMachine.Initialize;
  FStateMachine.Owner := Self;
end;

procedure TXTrigger.DoProgress(const progressTime: TProgressTimes); {@009DDC30}
begin
end;

procedure TXTrigger.DoRun; {@009DDC90}
begin
end;

procedure TXTrigger.SaveToStream(Stream: TStream); {@009DDCE8}
begin
end;

procedure TXTrigger.LoadFromStream(Stream: TStream); {@009DDD40}
begin
end;

procedure TXTrigger.FromParserStruct(Node: TOSWParserStruct); {@009DDDE8}
begin
end;

procedure TXTrigger.ToParserStruct(Node: TOSWParserStruct); {@009DDF44}
begin
end;

constructor TXTriggerEvents.Create(AOwner: TXTrigger); {@009DE040}
begin
end;

function TXTriggerEvents.GetItems(Index: Integer): TXTriggerEvent; {@009DE080}
begin
end;

function TXTriggerEvents.Add: TXTriggerEvent; {@009DE094}
begin
end;

function TXTriggerEvents.TriggerEventByName(Name: string): TXTriggerEvent; {@009DE0AC}
begin
end;

procedure TXTriggerEvents.SaveToStream(Stream: TStream); {@009DE138}
begin
end;

procedure TXTriggerEvents.LoadFromStream(Stream: TStream); {@009DE288}
begin
end;

procedure TXTriggerEvents.FromParserStruct(Node: TOSWParserStruct); {@009DE3C0}
begin
end;

procedure TXTriggerEvents.ToParserStruct(Node: TOSWParserStruct); {@009DE5A0}
begin
end;

constructor TXTriggerEvent.Create(Collection: TCollection); {@009DE7A8}
begin
end;

destructor TXTriggerEvent.Destroy; {@009DE88C}
begin
end;

function TXTriggerEvent.GetDisplayName: string; {@009DE8B4}
begin
end;

procedure TXTriggerEvent.SetName(const Value: string); {@009DEA68}
begin
end;

procedure TXTriggerEvent.DoEventState(Time: Double); {@009DEB14}
begin
end;

procedure TXTriggerEvent.DoProgress(const progressTime: TProgressTimes); {@009DEB50}
begin
end;

procedure TXTriggerEvent.DoRun; {@009DEC7C}
begin
end;

procedure TXTriggerManager.Notification(AComponent: TComponent; Operation: TOperation); {@009DECB4}
begin
end;

procedure TXTriggerManager.SetEnabled(Value: Boolean); {@009DECCC}
begin
end;

procedure TXTriggerManager.SetDateTimeManager(Value: TXDateTimeManager); {@009DECD0}
begin
end;

procedure TXTriggerManager.SetCadencer(Value: TOSWCadencer); {@009DECDC}
begin
end;

function TXTriggerManager.GetTrigger(Index: Integer): TXTrigger; {@009DED08}
begin
end;

constructor TXTriggerManager.Create(AOwner: TComponent); {@009DED30}
begin
end;

destructor TXTriggerManager.Destroy; {@009DED84}
begin
end;

procedure TXTriggerManager.DoProgress(const ProgressTime: TProgressTimes); {@009DEDB8}
begin
end;

procedure TXTriggerManager.DoRun; {@009DEDF8}
begin
end;

function TXTriggerManager.Add: TXTrigger; {@009DEE34}
begin
end;

procedure TXTriggerManager.Remove(ATrigger: TXTrigger);
begin
  Delete(IndexOf(ATrigger));
end;

procedure TXTriggerManager.Delete(Index: Integer); {@009DEEF4}
begin
end;

function TXTriggerManager.IndexOf(ATrigger: TXTrigger): Integer;
begin
  Result := FTriggers.IndexOf(ATrigger);
end;

function TXTriggerManager.TriggerByName(const Name: string): TXTrigger; {@009DEF34}
begin
end;

procedure TXTriggerManager.Clear; {@009DEF80}
begin
end;

function TXTriggerManager.Count: Integer; {@009DEFA8}
begin
end;

procedure TXTriggerManager.SaveToStream(Stream: TStream); {@009DEFB0}
begin
end;

procedure TXTriggerManager.LoadFromStream(Stream: TStream); {@009DF00C}
begin
end;

procedure TXTriggerManager.SaveToBinFile(const FileName: string); {@009DF04C}
begin
end;

procedure TXTriggerManager.LoadFromBinFile(const FileName: string); {@009DF0AC}
begin
end;

procedure TXTriggerManager.SaveToTextFile(const FileName: string); {@009DF10C}
begin
end;

procedure TXTriggerManager.LoadFromTextFile(const FileName: string); {@009DF154}
begin
end;

procedure TXTriggerManager.FromParserStruct(Node: TOSWParserStruct); {@009DF1AC}
begin
end;

procedure TXTriggerManager.ToParserStruct(Node: TOSWParserStruct); {@009DF244}
begin
end;

end.
