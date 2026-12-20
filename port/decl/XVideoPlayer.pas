unit XVideoPlayer;
{$I oc3.inc}

{ Classes of the native unit XVideoPlayer (RTTI unit name) declared by the ninth class witness route
  (class-metadata-witness-9): own fields from the game RTTI (PropInfo field accessors, InitTable) and from installed
  routines of the class and of its unit; method accessors are dep_<VA> boundaries of installed bodies; the virtual
  dep_<VA> methods of TXBaseVideoPlayer are the native virtual methods it introduces at VMT slots 13..15 (owner
  decision V2: GetDuration 0x8D1CE4, GetTimePosition 0x8D1C98, SetTimePosition 0x8D1C90, the accessors of its
  published Duration and TimePosition). Other methods are outside this description. }

interface

uses Windows, Classes, OSWMisc, DirectShow9;

type
  TXVideoPlayerState = (vpsStop, vpsPause, vpsPlay);

  TXBaseVideoPlayer = class(TOSWCadenceAbleComponent)
  private
    FWidth: Integer;
    FHeight: Integer;
    FPositionX: Integer;
    FPositionY: Integer;
    FVideoPlayerState: TXVideoPlayerState;
    procedure dep_008D1C70(Value: TXVideoPlayerState);
    procedure dep_008D1CAC(Value: Integer);
    procedure dep_008D1CB8(Value: Integer);
    procedure dep_008D1CC8(Value: Integer);
    procedure dep_008D1CD4(Value: Integer);
  protected
    function dep_008D1CE4: Double; virtual;
    function dep_008D1C98: Double; virtual;
    procedure dep_008D1C90(Value: Double); virtual;
  published
    property VideoPlayerState: TXVideoPlayerState read FVideoPlayerState write dep_008D1C70;
    property Width: Integer read FWidth write dep_008D1CAC;
    property Height: Integer read FHeight write dep_008D1CB8;
    property PositionX: Integer read FPositionX write dep_008D1CC8;
    property PositionY: Integer read FPositionY write dep_008D1CD4;
    property TimePosition: Double read dep_008D1C98 write dep_008D1C90;
    property Duration: Double read dep_008D1CE4;
  end;

  { The DirectShow interfaces of the filter graph are managed fields that the native InitTable lists with their
    DirectShow9 TypeInfo; their names are descriptive (no name reaches the image). }
  TXVideoPlayer = class(TXBaseVideoPlayer)
  private
    FHandle: HWND;
    FFileName: WideString;
    FGraphBuilder: IGraphBuilder;
    FMediaControl: IMediaControl;
    FMediaPosition: IMediaPosition;
    FBasicVideo: IBasicVideo;
    FVideoWindow: IVideoWindow;
    FOnVideoEnd: TNotifyEvent;
    procedure dep_008D1DE4(Value: HWND);
  published
    property Handle: HWND read FHandle write dep_008D1DE4;
    property FileName: WideString read FFileName;
    property OnVideoEnd: TNotifyEvent read FOnVideoEnd write FOnVideoEnd;
  end;

  { The play list keeps the file names in a game parser object (TOSWParserEx, no unit evidence: typed TObject by
    owner decision B2) and the index of the playing entry. }
  TXVideoPlayList = class(TOSWCadenceAbleComponent)
  private
    FVideoPlayer: TXVideoPlayer;
    FFileList: TObject;
    FIndex: Integer;
    FOnPlayListEnd: TNotifyEvent;
  published
    property VideoPlayer: TXVideoPlayer read FVideoPlayer;
    property OnPlayListEnd: TNotifyEvent read FOnPlayListEnd write FOnPlayListEnd;
  end;

implementation

procedure TXBaseVideoPlayer.dep_008D1C70(Value: TXVideoPlayerState); begin end;
procedure TXBaseVideoPlayer.dep_008D1CAC(Value: Integer); begin end;
procedure TXBaseVideoPlayer.dep_008D1CB8(Value: Integer); begin end;
procedure TXBaseVideoPlayer.dep_008D1CC8(Value: Integer); begin end;
procedure TXBaseVideoPlayer.dep_008D1CD4(Value: Integer); begin end;
function TXBaseVideoPlayer.dep_008D1CE4: Double; begin Result := 0; end;
function TXBaseVideoPlayer.dep_008D1C98: Double; begin Result := 0; end;
procedure TXBaseVideoPlayer.dep_008D1C90(Value: Double); begin end;
procedure TXVideoPlayer.dep_008D1DE4(Value: HWND); begin end;

end.
