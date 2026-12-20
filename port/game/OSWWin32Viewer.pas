unit OSWWin32Viewer;
{$I oc3.inc}

{ PORT: TODO minimal stub (r22). Only the declarations XViewer uses. Native TOSWSceneViewer = class(TWinControl),
  size $250, VMT 0x5796AC (see handoff r19.md). Bodies are not ported yet. }

interface

uses
  Windows, Classes, Controls, OSWScene;

type
  TOSWSceneViewer = class(TWinControl)
  public   { PORT: fields read by other units }
    FBuffer: TOSWSceneBuffer;                    { 208 }
    FVSync: Byte;                                { 20C }
    FOnMouseEnter: TNotifyEvent;                 { 218 }
    FOnMouseLeave: TNotifyEvent;                 { 220 }
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Sub_00579EF0;                                    { PORT: TODO resize buffer }
    function GetBeforeRender: TNotifyEvent;                    { 0x579F18 }
    procedure SetBeforeRender(const Value: TNotifyEvent);      { 0x579EF8 }
    procedure SetPostRender(const Value: TNotifyEvent);        { 0x579F30 }
    function GetPostRender: TNotifyEvent;                      { 0x579F50 }
    function GetAfterRender: TNotifyEvent;                     { 0x579F88 }
    procedure SetAfterRender(const Value: TNotifyEvent);       { PORT: TODO VA }
    procedure SetCamera(const Value: TOSWCamera);              { 0x579FA0 }
    function Sub_0057A2AC: Integer;                            { 0x57A2AC/0x57A2B4 frame count }
    function Sub_0057A2C4: Single;                             { last frame time }
    function Sub_0057A2DC: Single;                             { frames per second }
    procedure Sub_0057A2F4;                                    { reset performance monitor }
    procedure Sub_0057A300(Frames: Integer);                   { calc performance monitor }
    procedure Sub_0057A3E8;                                    { begin update }
    procedure Sub_0057A3F0;                                    { end update }
    procedure Sub_0057A3FC; virtual;                           { VMT +7C PORT: TODO name/VA }
    property OnClick;
    property OnDblClick;
    property OnMouseDown;
    property OnMouseMove;
    property OnMouseUp;
    property Buffer: TOSWSceneBuffer read FBuffer;
    property VSync: Byte read FVSync write FVSync;
  end;

implementation

constructor TOSWSceneViewer.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);  { PORT: TODO body 0x579D98 }
  FBuffer := TOSWSceneBuffer.Create(Self);
end;

destructor TOSWSceneViewer.Destroy;
begin
  FBuffer.Free;
  inherited Destroy;
end;

procedure TOSWSceneViewer.Sub_00579EF0; begin { PORT: TODO } end;
function TOSWSceneViewer.GetBeforeRender: TNotifyEvent; begin Result := FBuffer.FBeforeRender; end;
procedure TOSWSceneViewer.SetBeforeRender(const Value: TNotifyEvent); begin FBuffer.FBeforeRender := Value; end;
procedure TOSWSceneViewer.SetPostRender(const Value: TNotifyEvent); begin FBuffer.FPostRender := Value; end;
function TOSWSceneViewer.GetPostRender: TNotifyEvent; begin Result := FBuffer.FPostRender; end;
function TOSWSceneViewer.GetAfterRender: TNotifyEvent; begin Result := FBuffer.FAfterRender; end;
procedure TOSWSceneViewer.SetAfterRender(const Value: TNotifyEvent); begin FBuffer.FAfterRender := Value; end;
procedure TOSWSceneViewer.SetCamera(const Value: TOSWCamera); begin FBuffer.Camera := Value; { PORT: TODO } end;
function TOSWSceneViewer.Sub_0057A2AC: Integer; begin Result := FBuffer.FFrameCount; end;
function TOSWSceneViewer.Sub_0057A2C4: Single; begin Result := FBuffer.FLastFrameTime; end;
function TOSWSceneViewer.Sub_0057A2DC: Single; begin Result := FBuffer.FFramesPerSecond; end;
procedure TOSWSceneViewer.Sub_0057A2F4; begin FBuffer.Sub_004D1870; end;
procedure TOSWSceneViewer.Sub_0057A300(Frames: Integer); begin FBuffer.Sub_004D1898(Frames); end;
procedure TOSWSceneViewer.Sub_0057A3E8; begin FBuffer.Sub_0089081C; end;
procedure TOSWSceneViewer.Sub_0057A3F0; begin FBuffer.Sub_00890820; end;
procedure TOSWSceneViewer.Sub_0057A3FC; begin { PORT: TODO } end;

end.
