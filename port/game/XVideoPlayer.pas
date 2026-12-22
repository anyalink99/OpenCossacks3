unit XVideoPlayer;
{$I oc3.inc}

{ The video player of the native unit XVideoPlayer (RTTI unit name): TXBaseVideoPlayer (VMT 0x8D17F4, InstanceSize
  0x44), its DirectShow implementation TXVideoPlayer (VMT 0x8D19DC, 0x68) and the play list TXVideoPlayList
  (VMT 0x8D1B60, 0x48). Ported from this repository's decomp/ recovery and the disassembly of
  decomp/game-g/cossacks.exe. Method names: the IDR names of the game image where they exist (GetDuration,
  GetTimePosition, SetTimePosition, the published property accessors, SetHandle), else Sub_<VA>.

  Virtual slots introduced by TXBaseVideoPlayer: 13 GetDuration, 14 GetTimePosition, 15 SetTimePosition,
  16 Create (virtual constructor without owner), 17 Sub_008D1CF8 (set size), 18 Sub_008D1D00 (set position),
  19 Sub_008D1D08 (play), 20 Sub_008D1D10 (pause), 21 Sub_008D1D18 (stop). Slot 12 is the progress method of
  OSWMisc.TOSWCadenceAbleComponent (Sub_00890850).

  Note: as in the game, these constructors and destructors do not call TComponent's constructor/destructor.
  Nothing of this unit is streamed to game data files. }

interface

uses D7Types, Windows, Classes, ActiveX, OSWMisc, DirectShow9, OSWSerializer;

type
  TXVideoPlayerState = (vpsStop, vpsPause, vpsPlay);

  TXBaseVideoPlayer = class(TOSWCadenceAbleComponent)
  private
    FWidth: Integer;                             { 30 }
    FHeight: Integer;                            { 34 }
    FPositionX: Integer;                         { 38 }
    FPositionY: Integer;                         { 3C }
    FVideoPlayerState: TXVideoPlayerState;       { 40 }
    procedure SetVideoPlayerState(Value: TXVideoPlayerState);
    procedure SetWidth(Value: Integer);
    procedure SetHeight(Value: Integer);
    procedure SetPositionX(Value: Integer);
    procedure SetPositionY(Value: Integer);
  protected
    function GetDuration: Double; virtual;
    function GetTimePosition: Double; virtual;
    procedure SetTimePosition(Value: Double); virtual;
  public
    constructor Create; reintroduce; virtual;
    destructor Destroy; override;
    procedure Sub_00890850(const ProgressTime: TProgressTimes); override;
    procedure Sub_008D1CF8(AWidth, AHeight: Integer); virtual;
    procedure Sub_008D1D00(AX, AY: Integer); virtual;
    procedure Sub_008D1D08; virtual;
    procedure Sub_008D1D10; virtual;
    procedure Sub_008D1D18; virtual;
  published
    property VideoPlayerState: TXVideoPlayerState read FVideoPlayerState write SetVideoPlayerState;
    property Width: Integer read FWidth write SetWidth;
    property Height: Integer read FHeight write SetHeight;
    property PositionX: Integer read FPositionX write SetPositionX;
    property PositionY: Integer read FPositionY write SetPositionY;
    property TimePosition: Double read GetTimePosition write SetTimePosition;
    property Duration: Double read GetDuration;
  end;

  { The DirectShow interfaces of the filter graph are managed fields that the native InitTable lists with their
    DirectShow9 TypeInfo; their names are descriptive (no name reaches the image). }
  TXVideoPlayer = class(TXBaseVideoPlayer)
  private
    FHandle: D7Types.HWND;                       { 44 }
    FFileName: WideString;                       { 48 }
    FGraphBuilder: IGraphBuilder;                { 4C }
    FMediaControl: IMediaControl;                { 50 }
    FMediaPosition: IMediaPosition;              { 54 }
    FBasicVideo: IBasicVideo;                    { 58 }
    FVideoWindow: IVideoWindow;                  { 5C }
    FOnVideoEnd: TNotifyEvent;                   { 60 }
    procedure SetHandle(Value: D7Types.HWND);
  protected
    function GetDuration: Double; override;
    function GetTimePosition: Double; override;
    procedure SetTimePosition(Value: Double); override;
  public
    constructor Create; override;
    destructor Destroy; override;
    procedure Sub_00890850(const ProgressTime: TProgressTimes); override;
    procedure Sub_008D1CF8(AWidth, AHeight: Integer); override;
    procedure Sub_008D1D00(AX, AY: Integer); override;
    procedure Sub_008D1D08; override;
    procedure Sub_008D1D10; override;
    procedure Sub_008D1D18; override;
    function Sub_008D1F24(FileName: WideString): Boolean;   { open a video file }
    procedure Sub_008D20BC;                                 { stop and forget the file }
    procedure Sub_008D20D0;                                 { place the video window }
  published
    property Handle: D7Types.HWND read FHandle write SetHandle;
    property FileName: WideString read FFileName;
    property OnVideoEnd: TNotifyEvent read FOnVideoEnd write FOnVideoEnd;
  end;

  { The play list keeps the file names in a game parser object and the index of the playing entry. }
  TXVideoPlayList = class(TOSWCadenceAbleComponent)
  private
    FVideoPlayer: TXVideoPlayer;                 { 30 }
    FFileList: TOSWParserEx;                     { 34 }
    FIndex: Integer;                             { 38 }
    FOnPlayListEnd: TNotifyEvent;                { 40 }
  public
    constructor Create; reintroduce;
    destructor Destroy; override;
    procedure Sub_00890850(const ProgressTime: TProgressTimes); override;
    procedure Sub_008D22F4;                      { play the next entry }
    procedure Sub_008D23C0;                      { skip the current entry if it allows it }
    procedure Sub_008D240C;                      { start / resume }
    procedure Sub_008D2424(Sender: TObject);     { OnVideoEnd handler }
    procedure Sub_008D242C(const FileName: AnsiString);   { load the play list }
  published
    property VideoPlayer: TXVideoPlayer read FVideoPlayer;
    property OnPlayListEnd: TNotifyEvent read FOnPlayListEnd write FOnPlayListEnd;
  end;

procedure Sub_008D1F1C;

implementation

uses
  D7Compare;

const
  CLSID_FilterGraph: TGUID = '{E436EBB3-524F-11CE-9F53-0020AF0BA770}';

{ 0x8D1F1C }
procedure Sub_008D1F1C;
begin
  CoUninitialize;
end;

{ TXBaseVideoPlayer }

{ 0x8D1C20: slot 16 }
constructor TXBaseVideoPlayer.Create;
begin
  FWidth := 320;
  FHeight := 200;
  FPositionX := 0;
  FPositionY := 0;
  FVideoPlayerState := vpsStop;
end;

{ 0x8D1C5C }
destructor TXBaseVideoPlayer.Destroy;
begin
end;

{ 0x8D1C6C: slot 12 }
procedure TXBaseVideoPlayer.Sub_00890850(const ProgressTime: TProgressTimes);
begin
end;

{ 0x8D1C70 }
procedure TXBaseVideoPlayer.SetVideoPlayerState(Value: TXVideoPlayerState);
begin
  case Value of
    vpsStop: Sub_008D1D18;
    vpsPause: Sub_008D1D10;
    vpsPlay: Sub_008D1D08;
  end;
end;

{ 0x8D1C90 }
procedure TXBaseVideoPlayer.SetTimePosition(Value: Double);
begin
end;

{ 0x8D1C98 }
function TXBaseVideoPlayer.GetTimePosition: Double;
begin
  Result := 0;
end;

{ 0x8D1CAC }
procedure TXBaseVideoPlayer.SetWidth(Value: Integer);
begin
  Sub_008D1CF8(Value, FHeight);
end;

{ 0x8D1CB8 }
procedure TXBaseVideoPlayer.SetHeight(Value: Integer);
begin
  Sub_008D1CF8(FWidth, Value);
end;

{ 0x8D1CC8 }
procedure TXBaseVideoPlayer.SetPositionX(Value: Integer);
begin
  Sub_008D1D00(Value, FPositionY);
end;

{ 0x8D1CD4 }
procedure TXBaseVideoPlayer.SetPositionY(Value: Integer);
begin
  Sub_008D1D00(FPositionX, Value);
end;

{ 0x8D1CE4 }
function TXBaseVideoPlayer.GetDuration: Double;
begin
  Result := 0;
end;

{ 0x8D1CF8: slot 17 }
procedure TXBaseVideoPlayer.Sub_008D1CF8(AWidth, AHeight: Integer);
begin
  FWidth := AWidth;
  FHeight := AHeight;
end;

{ 0x8D1D00: slot 18 }
procedure TXBaseVideoPlayer.Sub_008D1D00(AX, AY: Integer);
begin
  FPositionX := AX;
  FPositionY := AY;
end;

{ 0x8D1D08: slot 19 }
procedure TXBaseVideoPlayer.Sub_008D1D08;
begin
  FVideoPlayerState := vpsPlay;
end;

{ 0x8D1D10: slot 20 }
procedure TXBaseVideoPlayer.Sub_008D1D10;
begin
  FVideoPlayerState := vpsPause;
end;

{ 0x8D1D18: slot 21 }
procedure TXBaseVideoPlayer.Sub_008D1D18;
begin
  FVideoPlayerState := vpsStop;
end;

{ TXVideoPlayer }

{ 0x8D1D20 }
constructor TXVideoPlayer.Create;
begin
  inherited Create;
end;

{ 0x8D1D58 }
destructor TXVideoPlayer.Destroy;
begin
  FGraphBuilder := nil;
  FMediaControl := nil;
  FMediaPosition := nil;
  FBasicVideo := nil;
  FVideoWindow := nil;
  inherited Destroy;
end;

{ 0x8D1DA8: slot 12, fires OnVideoEnd once the position reaches the duration }
procedure TXVideoPlayer.Sub_00890850(const ProgressTime: TProgressTimes);
var
  T: Double;
begin
  inherited Sub_00890850(ProgressTime);
  T := GetTimePosition;
  if NotTrue(GetDuration > T) and Assigned(FOnVideoEnd) then
    FOnVideoEnd(Self);
end;

{ 0x8D1DE4 }
procedure TXVideoPlayer.SetHandle(Value: D7Types.HWND);
begin
  FHandle := Value;
  if (FFileName <> '') and (FVideoWindow <> nil) then
  begin
    FVideoWindow.put_Owner(OAHWND(FHandle));
    FVideoWindow.put_WindowStyle($44000000);   { WS_CHILD or WS_CLIPSIBLINGS }
    Sub_008D20D0;
  end;
end;

{ 0x8D1E20: slot 14 }
function TXVideoPlayer.GetTimePosition: Double;
begin
  inherited GetTimePosition;
  if (FFileName <> '') and (FMediaPosition <> nil) then
    FMediaPosition.get_CurrentPosition(Result)
  else
    Result := 0;
end;

{ 0x8D1E60: slot 15 }
procedure TXVideoPlayer.SetTimePosition(Value: Double);
begin
  inherited SetTimePosition(Value);
  if (FFileName <> '') and (FMediaPosition <> nil) then
    FMediaPosition.put_CurrentPosition(Value);
end;

{ 0x8D1E9C: slot 13 }
function TXVideoPlayer.GetDuration: Double;
begin
  inherited GetDuration;
  if (FFileName <> '') and (FMediaPosition <> nil) then
    FMediaPosition.get_Duration(Result)
  else
    Result := 0;
end;

{ 0x8D1EDC: slot 17 }
procedure TXVideoPlayer.Sub_008D1CF8(AWidth, AHeight: Integer);
begin
  inherited Sub_008D1CF8(AWidth, AHeight);
  if FFileName <> '' then
    Sub_008D20D0;
end;

{ 0x8D1EFC: slot 18 }
procedure TXVideoPlayer.Sub_008D1D00(AX, AY: Integer);
begin
  inherited Sub_008D1D00(AX, AY);
  if FFileName <> '' then
    Sub_008D20D0;
end;

{ 0x8D1F24. As in the game, the graph is only built when COM was already initialised on this thread
  (CoInitialize answers S_FALSE); the call is balanced by CoUninitialize on every path. }
function TXVideoPlayer.Sub_008D1F24(FileName: WideString): Boolean;
begin
  Result := False;
  Sub_008D20BC;
  FFileName := FileName;
  if FFileName = '' then
    Exit;
  Sub_008D1D18;
  if CoInitialize(nil) <> S_FALSE then
  begin
    Sub_008D1F1C;
    Exit;
  end;
  FGraphBuilder := nil;
  if CoCreateInstance(CLSID_FilterGraph, nil, CLSCTX_INPROC_SERVER, IGraphBuilder, FGraphBuilder) <> 0 then
  begin
    Sub_008D1F1C;
    Exit;
  end;
  if FGraphBuilder <> nil then
  begin
    FMediaControl := nil;
    if FGraphBuilder.QueryInterface(IMediaControl, FMediaControl) <> 0 then
    begin
      Sub_008D1F1C;
      Exit;
    end;
    FVideoWindow := nil;
    if FGraphBuilder.QueryInterface(IVideoWindow, FVideoWindow) <> 0 then
    begin
      Sub_008D1F1C;
      Exit;
    end;
    FMediaPosition := nil;
    if FGraphBuilder.QueryInterface(IMediaPosition, FMediaPosition) <> 0 then
    begin
      Sub_008D1F1C;
      Exit;
    end;
    FBasicVideo := nil;
    if FGraphBuilder.QueryInterface(IBasicVideo, FBasicVideo) <> 0 then
    begin
      Sub_008D1F1C;
      Exit;
    end;
    if FGraphBuilder.RenderFile(PWideChar(FFileName), nil) <> 0 then
    begin
      Sub_008D1F1C;
      Exit;
    end;
    if FVideoWindow <> nil then
    begin
      FVideoWindow.put_Owner(OAHWND(FHandle));
      FVideoWindow.put_WindowStyle($44000000);
      Sub_008D20D0;
      Result := True;
    end;
  end;
  CoUninitialize;
end;

{ 0x8D20BC }
procedure TXVideoPlayer.Sub_008D20BC;
begin
  Sub_008D1D18;
  FFileName := '';
end;

{ 0x8D20D0: the video keeps its aspect ratio at the player width, centred vertically }
procedure TXVideoPlayer.Sub_008D20D0;
var
  VideoWidth, VideoHeight: Longint;
  P: Longint;
  H: Longint;
  Top: Int64;
begin
  VideoWidth := 0;
  VideoHeight := 0;
  if FBasicVideo <> nil then
  begin
    FBasicVideo.get_VideoWidth(VideoWidth);
    FBasicVideo.get_VideoHeight(VideoHeight);
  end;
  if FVideoWindow <> nil then
  begin
    P := FWidth * VideoHeight;
    H := Longint(Trunc(P / VideoWidth));
    Top := (Int64(FHeight) - Trunc(P / VideoWidth)) div 2;
    FVideoWindow.SetWindowPosition(FPositionX, Longint(Top) + FPositionY, FWidth, H);
  end;
end;

{ 0x8D2164: slot 19 }
procedure TXVideoPlayer.Sub_008D1D08;
begin
  if (FVideoPlayerState <> vpsPlay) and (FFileName <> '') and (FVideoWindow <> nil)
    and (FMediaControl <> nil) then
  begin
    inherited Sub_008D1D08;
    FMediaControl.Run;
    FVideoWindow.HideCursor(LongBool(-1));
  end;
end;

{ 0x8D21A8: slot 20 }
procedure TXVideoPlayer.Sub_008D1D10;
begin
  if (FVideoPlayerState <> vpsPause) and (FFileName <> '') and (FMediaControl <> nil) then
  begin
    inherited Sub_008D1D10;
    FMediaControl.Pause;
  end;
end;

{ 0x8D21D8: slot 21 }
procedure TXVideoPlayer.Sub_008D1D18;
begin
  if (FVideoPlayerState <> vpsStop) and (FFileName <> '') and (FMediaPosition <> nil)
    and (FMediaControl <> nil) then
  begin
    inherited Sub_008D1D18;
    FMediaPosition.put_CurrentPosition(0);
    FMediaControl.Stop;
    FFileName := '';
    if FVideoWindow <> nil then
      FVideoWindow.HideCursor(False);
    FGraphBuilder := nil;
    FMediaControl := nil;
    FMediaPosition := nil;
    FBasicVideo := nil;
    FVideoWindow := nil;
  end;
end;

{ TXVideoPlayList }

{ 0x8D225C }
constructor TXVideoPlayList.Create;
begin
  FVideoPlayer := TXVideoPlayer.Create;
  FFileList := TOSWParserEx.Create;
  FIndex := -1;
  FVideoPlayer.FOnVideoEnd := Sub_008D2424;
end;

{ 0x8D22BC }
destructor TXVideoPlayList.Destroy;
begin
  FVideoPlayer.Free;
  FFileList.Free;
end;

{ 0x8D22E8: slot 12 }
procedure TXVideoPlayList.Sub_00890850(const ProgressTime: TProgressTimes);
begin
  FVideoPlayer.Sub_00890850(ProgressTime);
end;

{ 0x8D22F4 }
procedure TXVideoPlayList.Sub_008D22F4;
var
  S: WideString;
begin
  Inc(FIndex);
  if (FFileList.Sub_0089909C > FIndex) and (FIndex >= 0) then
  begin
    S := WideString(FFileList.Sub_008990A4(FIndex).Sub_00896BAC('FileName', ''));
    if FVideoPlayer.Sub_008D1F24(S) then
      FVideoPlayer.Sub_008D1D08
    else if Assigned(FOnPlayListEnd) then
      FOnPlayListEnd(Self);
  end
  else if Assigned(FOnPlayListEnd) then
    FOnPlayListEnd(Self);
end;

{ 0x8D23C0 }
procedure TXVideoPlayList.Sub_008D23C0;
begin
  if (FFileList.Sub_0089909C > FIndex) and (FIndex >= 0) then
    if FFileList.Sub_008990A4(FIndex).Sub_008967B4('CanSkip', True) then
      Sub_008D22F4;
end;

{ 0x8D240C }
procedure TXVideoPlayList.Sub_008D240C;
begin
  if FIndex = -1 then
    Sub_008D22F4
  else
    FVideoPlayer.Sub_008D1D08;
end;

{ 0x8D2424 }
procedure TXVideoPlayList.Sub_008D2424(Sender: TObject);
begin
  Sub_008D22F4;
end;

{ 0x8D242C }
procedure TXVideoPlayList.Sub_008D242C(const FileName: AnsiString);
begin
  FFileList.Sub_008990CC(FileName);
end;

initialization
  { 0x8D24A8: unit init counter only }

finalization
  { 0x8D2478: nothing }

end.
