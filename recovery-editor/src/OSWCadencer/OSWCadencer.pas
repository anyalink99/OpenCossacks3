unit OSWCadencer;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWMisc, OSWScene, OSWVectorTypes;

type
  TOSWCadencer = class;
  TOSWCustomCadencedComponent = class;
  TOSWCadencedComponent = class;
  TASAPHandler = class;
  TOSWCadencerTimeReference = (cmRTC, cmPerformanceCounter, cmExternal);
  TOSWCadencerMode = (cmManual, cmASAP, cmApplicationIdle);

  { InstanceSize 212 }
  TOSWCadencer = class(TComponent)
  public
    FSubscribedCadenceableComponents: TList; // +30
    FScene: TOSWScene; // +34
    FTimeMultiplier: Double; // +38
    FEnabled: Boolean; // +40
    FSleepLength: Integer; // +44
    FMode: TOSWCadencerMode; // +48
    FTimeReference: TOSWCadencerTimeReference; // +49
    FCurrentTime: Double; // +50
    FOriginTime: Double; // +58
    FMaxDeltaTime: Double; // +60
    FMinDeltaTime: Double; // +68
    FFixedDeltaTime: Double; // +70
    FOnProgress: TOSWProgressEvent; // +78
    FOnProgressBegin: TOSWProgressEvent; // +80
    FOnProgressEnd: TOSWProgressEvent; // +88
    FProgressing: Integer; // +90
    FTooFastCounter: Integer; // +94
    FPaused: Boolean; // +98
    FFrames: Int64; // +A0
    lastTime: Double; // +A8
    downTime: Double; // +B0
    lastMultiplier: Double; // +B8
    FDeltaTime: Double; // +C0
    FNewTime: Double; // +C8
    FFPS: Integer; // +D0
    constructor Create(AOwner: TComponent); override; // @0051D4D0
    destructor Destroy; override; // @0051D560
    procedure Subscribe(AComponent: TOSWCadenceAbleComponent); // @0051D59C
    procedure UnSubscribe(AComponent: TOSWCadenceAbleComponent); // @0051D5DC
    procedure Notification(AComponent: TComponent; Operation: TOperation); override; // @0051D60C
    procedure OnIdleEvent(Sender: TObject; var Done: Boolean); // @0051D658
    procedure RestartAsap; // @0051D668
    procedure SetEnabled(Value: Boolean); // @0051D698
    procedure SetScene(Value: TOSWScene); // @0051D6F4
    procedure SetTimeMultiplier(Value: Double); // @0051D734
    function StoreTimeMultiplier: Boolean;
    procedure SetMode(Value: TOSWCadencerMode); // @0051D810
    procedure SetTimeReference(Value: TOSWCadencerTimeReference); // @0051D838
    procedure ProgressDeltaTime; // @0051D83C
    procedure Progress; // @0051DA80
    function GetRawReferenceTime: Double; // @0051E034
    function GetCurrentTime: Double; // @0051E098
    function GetProgressTimes: TProgressTimes; // @0051E0C4
    function IsBusy: Boolean;
    procedure Reset; // @0051E0E8
    procedure Restart; // @0051E11C
    procedure SetCurrentTime(Value: Double);
    property Scene: TOSWScene read FScene write SetScene;
    property Enabled: Boolean read FEnabled write SetEnabled;
    property TimeReference: TOSWCadencerTimeReference read FTimeReference write SetTimeReference;
    property TimeMultiplier: Double read FTimeMultiplier write SetTimeMultiplier;
    property MaxDeltaTime: Double read FMaxDeltaTime write FMaxDeltaTime;
    property MinDeltaTime: Double read FMinDeltaTime write FMinDeltaTime;
    property FixedDeltaTime: Double read FFixedDeltaTime write FFixedDeltaTime;
    property Mode: TOSWCadencerMode read FMode write SetMode;
    property SleepLength: Integer read FSleepLength write FSleepLength;
    property OnProgress: TOSWProgressEvent read FOnProgress write FOnProgress;
    property OnProgressBegin: TOSWProgressEvent read FOnProgressBegin write FOnProgressBegin;
    property OnProgressEnd: TOSWProgressEvent read FOnProgressEnd write FOnProgressEnd;
    property Paused: Boolean read FPaused write FPaused;
    property FPS: Integer read FFPS write FFPS;
    property Frames: Int64 read FFrames write FFrames;
    property RawReferenceTime: Double read GetRawReferenceTime; // ?
    property CurrentTime: Double read GetCurrentTime; // ?
    property ProgressTimes: TProgressTimes read GetProgressTimes; // ?
    property DeltaTime: Double read FDeltaTime write FDeltaTime; // ?
    property NewTime: Double read FNewTime write FNewTime; // ?
    property OriginTime: Double read FOriginTime write FOriginTime; // ?
    property Progressing: Integer read FProgressing write FProgressing; // ?
    property SubscribedCadenceableComponents: TList read FSubscribedCadenceableComponents write FSubscribedCadenceableComponents; // ?
    property TooFastCounter: Integer read FTooFastCounter write FTooFastCounter; // ?
  end;

  { InstanceSize 52 }
  TOSWCustomCadencedComponent = class(TOSWUpdateAbleComponent)
  public
    FCadencer: TOSWCadencer; // +30
    destructor Destroy; override; // @0051E138
    procedure Notification(AComponent: TComponent; Operation: TOperation); override; // @0051E168
    procedure SetCadencer(Value: TOSWCadencer); // @0051E194
    property Cadencer: TOSWCadencer read FCadencer write SetCadencer;
  end;

  { InstanceSize 52 }
  TOSWCadencedComponent = class(TOSWCustomCadencedComponent)
  public
    procedure SetCadencer(Value: TOSWCadencer); // @0051E194
  end;

  { InstanceSize 16 }
  TASAPHandler = class(TObject)
  public
    FWindowHandle: HWND; // +4
    FTooFastCounter: Integer; // +8
    FTimer: Cardinal; // +C
    destructor Destroy; override; // @0051D278
    constructor Create; // @0051D220
    procedure TimerProc;
    procedure Cadence(var Message: TMessage);
    property Timer: Cardinal read FTimer write FTimer; // ?
    property TooFastCounter: Integer read FTooFastCounter write FTooFastCounter; // ?
    property WindowHandle: HWND read FWindowHandle write FWindowHandle; // ?
  end;

procedure RegisterAsapCadencer(ACadencer: TOSWCadencer); // @0051D158
procedure UnregisterAsapCadencer(ACadencer: TOSWCadencer); // @0051D1D4


implementation

var
  vASAPCadencerList: TList; // @00A37EFC
  vHandler: TASAPHandler; // @00A37F00
  vTickMessage: Cardinal; // @00A37EF8
  vInCadence: Boolean; // @00A37F0C

constructor TOSWCadencer.Create(AOwner: TComponent); {@0051D4D0}
begin
end;

destructor TOSWCadencer.Destroy; {@0051D560}
begin
end;

procedure TOSWCadencer.Subscribe(AComponent: TOSWCadenceAbleComponent); {@0051D59C}
begin
end;

procedure TOSWCadencer.UnSubscribe(AComponent: TOSWCadenceAbleComponent); {@0051D5DC}
begin
end;

procedure TOSWCadencer.Notification(AComponent: TComponent; Operation: TOperation); {@0051D60C}
begin
end;

procedure TOSWCadencer.OnIdleEvent(Sender: TObject; var Done: Boolean); {@0051D658}
begin
end;

procedure TOSWCadencer.RestartAsap; {@0051D668}
begin
end;

procedure TOSWCadencer.SetEnabled(Value: Boolean); {@0051D698}
begin
end;

procedure TOSWCadencer.SetScene(Value: TOSWScene); {@0051D6F4}
begin
end;

procedure TOSWCadencer.SetTimeMultiplier(Value: Double); {@0051D734}
begin
end;

function TOSWCadencer.StoreTimeMultiplier: Boolean;
begin
end;

procedure TOSWCadencer.SetMode(Value: TOSWCadencerMode); {@0051D810}
begin
end;

procedure TOSWCadencer.SetTimeReference(Value: TOSWCadencerTimeReference); {@0051D838}
begin
end;

procedure TOSWCadencer.ProgressDeltaTime; {@0051D83C}
begin
end;

procedure TOSWCadencer.Progress; {@0051DA80}
begin
end;

function TOSWCadencer.GetRawReferenceTime: Double; {@0051E034}
begin
end;

function TOSWCadencer.GetCurrentTime: Double; {@0051E098}
begin
end;

function TOSWCadencer.GetProgressTimes: TProgressTimes; {@0051E0C4}
begin
end;

function TOSWCadencer.IsBusy: Boolean;
begin
end;

procedure TOSWCadencer.Reset; {@0051E0E8}
begin
end;

procedure TOSWCadencer.Restart; {@0051E11C}
begin
end;

procedure TOSWCadencer.SetCurrentTime(Value: Double);
begin
end;

destructor TOSWCustomCadencedComponent.Destroy; {@0051E138}
begin
end;

procedure TOSWCustomCadencedComponent.Notification(AComponent: TComponent; Operation: TOperation); {@0051E168}
begin
end;

procedure TOSWCustomCadencedComponent.SetCadencer(Value: TOSWCadencer); {@0051E194}
begin
end;

procedure TOSWCadencedComponent.SetCadencer(Value: TOSWCadencer); {@0051E194}
begin
end;

destructor TASAPHandler.Destroy; {@0051D278}
begin
end;

constructor TASAPHandler.Create; {@0051D220}
begin
end;

procedure TASAPHandler.TimerProc;
begin
end;

procedure TASAPHandler.Cadence(var Message: TMessage);
var
  I: Integer;
  Cadencer: TOSWCadencer;
begin
  if Message.Msg = WM_TIMER then
  begin
    KillTimer(FWindowHandle, FTimer);
    FTimer := 0;
  end;
  if (Message.Msg <> WM_TIMER) and (Cardinal(GetMessageTime) = GetTickCount) then
  begin
    Inc(FTooFastCounter);
    if FTooFastCounter > 5000 then
    begin
      if FTimer = 0 then
        FTimer := SetTimer(FWindowHandle, 1, 1, nil);
      FTooFastCounter := 0;
    end;
  end
  else
    FTooFastCounter := 0;
  if FTimer <> 0 then
  begin
    Message.Result := 0;
    Exit;
  end;
  if not vInCadence then
  begin
    vInCadence := True;
    try
      if (Message.Msg = vTickMessage) or (Message.Msg = WM_TIMER) then
      begin
        for I := vASAPCadencerList.Count - 1 downto 0 do
        begin
          Cadencer := TOSWCadencer(vASAPCadencerList[I]);
          if Assigned(Cadencer) and (Cadencer.FMode = cmASAP) and Cadencer.FEnabled and (Cadencer.FProgressing = 0) then
            if Application.Terminated then
              Cadencer.SetEnabled(False)
            else
            begin
              try
                Cadencer.Progress;
              except
                Application.HandleException(Self);
                Cadencer.SetEnabled(False);
              end;
            end;
        end;
        vASAPCadencerList.Pack;
        if vASAPCadencerList.Count = 0 then
        begin
          vASAPCadencerList.Free;
          vASAPCadencerList := nil;
          vHandler.Free;
          vHandler := nil;
        end
        else
          PostMessage(FWindowHandle, vTickMessage, 0, 0);
      end;
    finally
      vInCadence := False;
    end;
  end;
  Message.Result := 0;
end;

procedure RegisterAsapCadencer(ACadencer: TOSWCadencer); {@0051D158}
begin
end;

procedure UnregisterAsapCadencer(ACadencer: TOSWCadencer); {@0051D1D4}
begin
end;

end.
