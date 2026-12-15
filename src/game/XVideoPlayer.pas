unit XVideoPlayer;

interface

uses Classes, OSWMisc, OSWSerializer, Windows, ActiveX, DirectShow9;

type
  TXVideoPlayerState = (vpsStop, vpsPause, vpsPlay); // @size $01

  TXBaseVideoPlayer = class(TOSWCadenceAbleComponent) // @size $44
  public
    FWidth: Integer; // @offset $30
    FHeight: Integer; // @offset $34
    Left: Integer; // @offset $38
    Top: Integer; // @offset $3C
    State: TXVideoPlayerState; // @offset $40
    procedure SetVideoPlayerState(Value: TXVideoPlayerState); // @addr $8D1C70
    procedure SetWidth(Value: Integer); // @addr $8D1CAC
    procedure SetHeight(Value: Integer); // @addr $8D1CB8
    procedure SetLeft(Value: Integer); // @addr $8D1CC8
    procedure SetTop(Value: Integer); // @addr $8D1CD4
    function GetDuration: Double; virtual; // @addr $8D1CE4 @slot $34
    function GetPosition: Double; virtual; // @addr $8D1C98 @slot $38
    procedure SetPosition(Value: Double); virtual; // @addr $8D1C90 @slot $3C
    constructor CreatePlayer; virtual; // @addr $8D1C20 @slot $40
    destructor Destroy; override; // @addr $8D1C5C
    procedure DoProgress(const Times: TProgressTimes); override; // @addr $8D1C6C @slot $30
    procedure SetSize(AWidth, AHeight: Integer); virtual; // @addr $8D1CF8 @slot $44
    procedure SetOrigin(ALeft, ATop: Integer); virtual; // @addr $8D1D00 @slot $48
    procedure Play; virtual; // @addr $8D1D08 @slot $4C
    procedure Pause; virtual; // @addr $8D1D10 @slot $50
    procedure Stop; virtual; // @addr $8D1D18 @slot $54
  published
    property VideoPlayerState: TXVideoPlayerState read State write SetVideoPlayerState;
    property Width: Integer read FWidth write SetWidth;
    property Height: Integer read FHeight write SetHeight;
    property PositionX: Integer read Left write SetLeft;
    property PositionY: Integer read Top write SetTop;
    property TimePosition: Double read GetPosition write SetPosition;
    property Duration: Double read GetDuration;
  end;

  TXVideoPlayer = class(TXBaseVideoPlayer) // @size $68
  public
    OwnerWindow: HWND; // @offset $44
    FFileName: WideString; // @offset $48
    FGraph: IGraphBuilder; // @offset $4C
    FMediaControl: IMediaControl; // @offset $50
    FMediaPosition: IMediaPosition; // @offset $54
    FBasicVideo: IBasicVideo; // @offset $58
    FVideoWindow: IVideoWindow; // @offset $5C
    OnEnd: TNotifyEvent; // @offset $60
    destructor Destroy; override; // @addr $8D1D58
    procedure SetOwnerWindow(Value: HWND); // @addr $8D1DE4
    procedure CloseFile; // @addr $8D20BC
    function GetDuration: Double; override; // @addr $8D1E9C @slot $34
    function GetPosition: Double; override; // @addr $8D1E20 @slot $38
    procedure SetPosition(Value: Double); override; // @addr $8D1E60 @slot $3C
    procedure Play; override; // @addr $8D2164 @slot $4C
    procedure Pause; override; // @addr $8D21A8 @slot $50
    procedure Stop; override; // @addr $8D21D8 @slot $54
    constructor CreatePlayer; override; // @addr $8D1D20 @slot $40
    procedure DoProgress(const Times: TProgressTimes); override; // @addr $8D1DA8 @slot $30
    function OpenFile(AFileName: WideString): Boolean; // @addr $8D1F24
    procedure UpdateVideoWindow; // @addr $8D20D0
    procedure SetSize(AWidth, AHeight: Integer); override; // @addr $8D1EDC @slot $44
    procedure SetOrigin(ALeft, ATop: Integer); override; // @addr $8D1EFC @slot $48
  published
    property Handle: HWND read OwnerWindow write SetOwnerWindow;
    property FileName: WideString read FFileName;
    property OnVideoEnd: TNotifyEvent read OnEnd write OnEnd;
  end;

  TXVideoPlayList = class(TOSWCadenceAbleComponent) // @size $48
  public
    Player: TXVideoPlayer; // @offset $30
    List: TOSWParserEx; // @offset $34
    Current: Integer; // @offset $38
    OnFinished: TNotifyEvent; // @offset $40
    constructor Create; // @addr $8D225C
    destructor Destroy; override; // @addr $8D22BC
    procedure DoProgress(const Times: TProgressTimes); override; // @addr $8D22E8 @slot $30
    procedure PlayNext; // @addr $8D22F4
    procedure Skip; // @addr $8D23C0
    procedure Play; // @addr $8D240C
    procedure PlayerFinished(Sender: TObject); // @addr $8D2424
    procedure LoadFromFile(FileName: AnsiString); // @addr $8D242C
  published
    property VideoPlayer: TXVideoPlayer read Player;
    property OnPlayListEnd: TNotifyEvent read OnFinished write OnFinished;
  end;

implementation

{ @routine $8D1C20 TXBaseVideoPlayer_CreatePlayer }
constructor TXBaseVideoPlayer.CreatePlayer;
begin
  FWidth := 320;
  FHeight := 200;
  Left := 0;
  Top := 0;
  State := vpsStop;
end;
{ @end $8D1C20 }

{ @routine $8D1C5C TXBaseVideoPlayer_Destroy }
destructor TXBaseVideoPlayer.Destroy;
begin
end;
{ @end $8D1C5C }

{ @routine $8D1C6C TXBaseVideoPlayer_DoProgress }
procedure TXBaseVideoPlayer.DoProgress(const Times: TProgressTimes);
begin
end;
{ @end $8D1C6C }

{ @routine $8D1C70 TXBaseVideoPlayer_SetVideoPlayerState }
procedure TXBaseVideoPlayer.SetVideoPlayerState(Value: TXVideoPlayerState);
begin
  case Value of
    vpsStop: Stop;
    vpsPause: Pause;
    vpsPlay: Play;
  end;
end;
{ @end $8D1C70 }

{ @routine $8D1C90 TXBaseVideoPlayer_SetPosition }
procedure TXBaseVideoPlayer.SetPosition(Value: Double);
begin
end;
{ @end $8D1C90 }

{ @routine $8D1C98 TXBaseVideoPlayer_GetPosition }
function TXBaseVideoPlayer.GetPosition: Double;
begin
  Result := 0;
end;
{ @end $8D1C98 }

{ @routine $8D1CAC TXBaseVideoPlayer_SetWidth }
procedure TXBaseVideoPlayer.SetWidth(Value: Integer);
begin
  SetSize(Value, Height);
end;
{ @end $8D1CAC }

{ @routine $8D1CB8 TXBaseVideoPlayer_SetHeight }
procedure TXBaseVideoPlayer.SetHeight(Value: Integer);
begin
  SetSize(Width, Value);
end;
{ @end $8D1CB8 }

{ @routine $8D1CC8 TXBaseVideoPlayer_SetLeft }
procedure TXBaseVideoPlayer.SetLeft(Value: Integer);
begin
  SetOrigin(Value, Top);
end;
{ @end $8D1CC8 }

{ @routine $8D1CD4 TXBaseVideoPlayer_SetTop }
procedure TXBaseVideoPlayer.SetTop(Value: Integer);
begin
  SetOrigin(Left, Value);
end;
{ @end $8D1CD4 }

{ @routine $8D1CE4 TXBaseVideoPlayer_GetDuration }
function TXBaseVideoPlayer.GetDuration: Double;
begin
  Result := 0;
end;
{ @end $8D1CE4 }

{ @routine $8D1CF8 TXBaseVideoPlayer_SetSize }
procedure TXBaseVideoPlayer.SetSize(AWidth, AHeight: Integer);
begin
  FWidth := AWidth;
  FHeight := AHeight;
end;
{ @end $8D1CF8 }

{ @routine $8D1D00 TXBaseVideoPlayer_SetOrigin }
procedure TXBaseVideoPlayer.SetOrigin(ALeft, ATop: Integer);
begin
  Left := ALeft;
  Top := ATop;
end;
{ @end $8D1D00 }

{ @routine $8D1D08 TXBaseVideoPlayer_Play }
procedure TXBaseVideoPlayer.Play;
begin
  State := vpsPlay;
end;
{ @end $8D1D08 }

{ @routine $8D1D10 TXBaseVideoPlayer_Pause }
procedure TXBaseVideoPlayer.Pause;
begin
  State := vpsPause;
end;
{ @end $8D1D10 }

{ @routine $8D1D18 TXBaseVideoPlayer_Stop }
procedure TXBaseVideoPlayer.Stop;
begin
  State := vpsStop;
end;
{ @end $8D1D18 }

{ @routine $8D1D20 TXVideoPlayer_CreatePlayer }
constructor TXVideoPlayer.CreatePlayer;
begin
  inherited CreatePlayer;
end;
{ @end $8D1D20 }

{ @routine $8D1D58 TXVideoPlayer_Destroy }
destructor TXVideoPlayer.Destroy;
begin
  FGraph := nil;
  FMediaControl := nil;
  FMediaPosition := nil;
  FBasicVideo := nil;
  FVideoWindow := nil;
  inherited Destroy;
end;
{ @end $8D1D58 }

{ @routine $8D1DA8 TXVideoPlayer_DoProgress }
procedure TXVideoPlayer.DoProgress(const Times: TProgressTimes);
begin
  inherited DoProgress(Times);
  if (GetPosition >= GetDuration) and Assigned(OnEnd) then OnEnd(Self);
end;
{ @end $8D1DA8 }

{ @routine $8D1DE4 TXVideoPlayer_SetOwnerWindow }
procedure TXVideoPlayer.SetOwnerWindow(Value: HWND);
begin
  OwnerWindow := Value;
  if (FileName <> '') and (FVideoWindow <> nil) then
  begin
    FVideoWindow.Put_Owner(OwnerWindow);
    FVideoWindow.Put_WindowStyle(WS_CHILD or WS_CLIPSIBLINGS);
    UpdateVideoWindow;
  end;
end;
{ @end $8D1DE4 }

{ @routine $8D1E20 TXVideoPlayer_GetPosition }
function TXVideoPlayer.GetPosition: Double;
begin
  inherited GetPosition;
  if (FileName <> '') and (FMediaPosition <> nil) then
    FMediaPosition.Get_CurrentPosition(Result)
  else
    Result := 0;
end;
{ @end $8D1E20 }

{ @routine $8D1E60 TXVideoPlayer_SetPosition }
procedure TXVideoPlayer.SetPosition(Value: Double);
begin
  inherited SetPosition(Value);
  if (FileName <> '') and (FMediaPosition <> nil) then
    FMediaPosition.Put_CurrentPosition(Value);
end;
{ @end $8D1E60 }

{ @routine $8D1E9C TXVideoPlayer_GetDuration }
function TXVideoPlayer.GetDuration: Double;
begin
  inherited GetDuration;
  if (FileName <> '') and (FMediaPosition <> nil) then
    FMediaPosition.Get_Duration(Result)
  else
    Result := 0;
end;
{ @end $8D1E9C }

{ @routine $8D1EDC TXVideoPlayer_SetSize }
procedure TXVideoPlayer.SetSize(AWidth, AHeight: Integer);
begin
  inherited SetSize(AWidth, AHeight);
  if FileName <> '' then UpdateVideoWindow;
end;
{ @end $8D1EDC }

{ @routine $8D1EFC TXVideoPlayer_SetOrigin }
procedure TXVideoPlayer.SetOrigin(ALeft, ATop: Integer);
begin
  inherited SetOrigin(ALeft, ATop);
  if FileName <> '' then UpdateVideoWindow;
end;
{ @end $8D1EFC }

{ @routine $8D1F24 TXVideoPlayer_OpenFile }
function TXVideoPlayer.OpenFile(AFileName: WideString): Boolean;

  // @nested $8D1F1C FinishFailedOpen
  procedure FinishFailedOpen; // @addr $8D1F1C
  begin
    CoUninitialize;
  end;

begin
  Result := False;
  CloseFile;
  FFileName := AFileName;
  if FileName <> '' then
  begin
    Stop;
    if CoInitialize(nil) <> S_FALSE then
    begin
      FinishFailedOpen;
      Exit;
    end;
    if CoCreateInstance(CLSID_FilterGraph, nil, CLSCTX_INPROC_SERVER, IID_IGraphBuilder, FGraph) <> S_OK then
    begin
      FinishFailedOpen;
      Exit;
    end;
    if FGraph <> nil then
    begin
      if FGraph.QueryInterface(IID_IMediaControl, FMediaControl) <> S_OK then
      begin
        FinishFailedOpen;
        Exit;
      end;
      if FGraph.QueryInterface(IID_IVideoWindow, FVideoWindow) <> S_OK then
      begin
        FinishFailedOpen;
        Exit;
      end;
      if FGraph.QueryInterface(IID_IMediaPosition, FMediaPosition) <> S_OK then
      begin
        FinishFailedOpen;
        Exit;
      end;
      if FGraph.QueryInterface(IID_IBasicVideo, FBasicVideo) <> S_OK then
      begin
        FinishFailedOpen;
        Exit;
      end;
      if FGraph.RenderFile(PWideChar(FileName), nil) <> S_OK then
      begin
        FinishFailedOpen;
        Exit;
      end;
      if FVideoWindow <> nil then
      begin
        FVideoWindow.Put_Owner(OwnerWindow);
        FVideoWindow.Put_WindowStyle(WS_CHILD or WS_CLIPSIBLINGS);
        UpdateVideoWindow;
        Result := True;
      end;
    end;
    CoUninitialize;
  end;
end;
{ @end $8D1F24 }

{ @routine $8D20BC TXVideoPlayer_CloseFile }
procedure TXVideoPlayer.CloseFile;
begin
  Stop;
  FFileName := '';
end;
{ @end $8D20BC }

{ @routine $8D20D0 TXVideoPlayer_UpdateVideoWindow }
procedure TXVideoPlayer.UpdateVideoWindow;
var
  VideoWidth, VideoHeight: Longint;
begin
  if FBasicVideo <> nil then
  begin
    FBasicVideo.Get_VideoWidth(VideoWidth);
    FBasicVideo.Get_VideoHeight(VideoHeight);
  end;
  if FVideoWindow <> nil then
    FVideoWindow.SetWindowPosition(Left, Top + (Height - System.Trunc(Width * VideoHeight / VideoWidth)) div 2,
      Width, System.Trunc(Width * VideoHeight / VideoWidth));
end;
{ @end $8D20D0 }

{ @routine $8D2164 TXVideoPlayer_Play }
procedure TXVideoPlayer.Play;
begin
  if (State <> vpsPlay) and (FileName <> '') and (FVideoWindow <> nil) and (FMediaControl <> nil) then
  begin
    inherited Play;
    FMediaControl.Run;
    FVideoWindow.HideCursor(True);
  end;
end;
{ @end $8D2164 }

{ @routine $8D21A8 TXVideoPlayer_Pause }
procedure TXVideoPlayer.Pause;
begin
  if (State <> vpsPause) and (FileName <> '') and (FMediaControl <> nil) then
  begin
    inherited Pause;
    FMediaControl.Pause;
  end;
end;
{ @end $8D21A8 }

{ @routine $8D21D8 TXVideoPlayer_Stop }
procedure TXVideoPlayer.Stop;
begin
  if (State <> vpsStop) and (FileName <> '') and (FMediaPosition <> nil) and (FMediaControl <> nil) then
  begin
    inherited Stop;
    FMediaPosition.Put_CurrentPosition(0);
    FMediaControl.Stop;
    FFileName := '';
    if FVideoWindow <> nil then FVideoWindow.HideCursor(False);
    FGraph := nil;
    FMediaControl := nil;
    FMediaPosition := nil;
    FBasicVideo := nil;
    FVideoWindow := nil;
  end;
end;
{ @end $8D21D8 }

{ @routine $8D225C TXVideoPlayList_Create }
constructor TXVideoPlayList.Create;
begin
  Player := TXVideoPlayer.CreatePlayer;
  List := TOSWParserEx.Create;
  Current := -1;
  Player.OnEnd := PlayerFinished;
end;
{ @end $8D225C }

{ @routine $8D22BC TXVideoPlayList_Destroy }
destructor TXVideoPlayList.Destroy;
begin
  Player.Free;
  List.Free;
end;
{ @end $8D22BC }

{ @routine $8D22E8 TXVideoPlayList_DoProgress }
procedure TXVideoPlayList.DoProgress(const Times: TProgressTimes);
begin
  Player.DoProgress(Times);
end;
{ @end $8D22E8 }

{ @routine $8D22F4 TXVideoPlayList_PlayNext }
procedure TXVideoPlayList.PlayNext;
begin
  Inc(Current);
  if (Current < List.GetCount) and (Current >= 0) then
  begin
    if Player.OpenFile(List.GetSection(Current).ReadAsString('FileName', '')) then
      Player.Play
    else if Assigned(OnFinished) then
      OnFinished(Self);
  end
  else if Assigned(OnFinished) then
    OnFinished(Self);
end;
{ @end $8D22F4 }

{ @routine $8D23C0 TXVideoPlayList_Skip }
procedure TXVideoPlayList.Skip;
begin
  if (Current < List.GetCount) and (Current >= 0) then
    if List.GetSection(Current).ReadAsBoolean('CanSkip', True) then
      PlayNext;
end;
{ @end $8D23C0 }

{ @routine $8D240C TXVideoPlayList_Play }
procedure TXVideoPlayList.Play;
begin
  if Current = -1 then PlayNext else Player.Play;
end;
{ @end $8D240C }

{ @routine $8D2424 TXVideoPlayList_PlayerFinished }
procedure TXVideoPlayList.PlayerFinished(Sender: TObject);
begin
  PlayNext;
end;
{ @end $8D2424 }

{ @routine $8D242C TXVideoPlayList_LoadFromFile }
procedure TXVideoPlayList.LoadFromFile(FileName: AnsiString);
begin
  List.LoadFromFile(FileName);
end;
{ @end $8D242C }

// @unit-initialization $8D24A8
// @unit-finalization $8D2478
initialization
end.
