unit OSWHUDObjects;

interface

uses Classes, OSWObjects, OSWState, OSWTexture, OSWScene, OSWBitmapFont, OSWCrossPlatform;

type
  TOSWHUDSprite = class(TOSWSprite) // @size $188
  public
    FXTiles: Integer; // @offset $180
    FYTiles: Integer; // @offset $184
    constructor Create(AOwner: TComponent); override; // @addr $5A59FC @slot $2C
    procedure SetXTiles(Value: Integer); // @addr $5A5A70
    procedure SetYTiles(Value: Integer); // @addr $5A5A88
    procedure DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); override; // @addr $5A5AA0 @slot $98
  published
    property XTiles: Integer read FXTiles write SetXTiles default 1;
    property YTiles: Integer read FYTiles write SetYTiles default 1;
  end;

  TOSWHUDText = class(TOSWImmaterialSceneObject) // @size $BC
  private
    FBitmapFont: TOSWCustomBitmapFont; // @offset $A8
    FText: AnsiString; // @offset $AC
    FRotation: Single; // @offset $B0
    FAlignment: TAlignment; // @offset $B4
    FLayout: TOSWTextLayout; // @offset $B5
    FModulateColor: TOSWColor; // @offset $B8
    procedure SetBitmapFont(const Value: TOSWCustomBitmapFont); // @unbound
    procedure SetText(const Value: AnsiString); // @unbound
    procedure SetRotation(const Value: Single); // @unbound
    procedure SetAlignment(const Value: TAlignment); // @unbound
    procedure SetLayout(const Value: TOSWTextLayout); // @unbound
    procedure SetModulateColor(const Value: TOSWColor); // @unbound
  protected
    procedure Notification(AComponent: TComponent; Operation: TOperation); override; // @unbound
  public
    constructor Create(AOwner: TComponent); override; // @unbound
    destructor Destroy; override; // @unbound
    procedure DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); override; // @unbound
  published
    property BitmapFont: TOSWCustomBitmapFont read FBitmapFont write SetBitmapFont;
    property Text: AnsiString read FText write SetText;
    property Rotation: Single read FRotation write SetRotation;
    property Alignment: TAlignment read FAlignment write SetAlignment;
    property Layout: TOSWTextLayout read FLayout write SetLayout;
    property ModulateColor: TOSWColor read FModulateColor write SetModulateColor;
  end;

implementation

uses OSWGeometry, OSWOpenGL, OSWXOpenGL;

{ @routine $5A59FC TOSWHUDSprite_Create }
constructor TOSWHUDSprite.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ObjectStyle := ObjectStyle + [osDirectDraw, osNoVisibilityCulling];
  SetWidth(16);
  SetHeight(16);
  FXTiles := 1;
  FYTiles := 1;
end;
{ @end $5A59FC }

{ @routine $5A5A70 TOSWHUDSprite_SetXTiles }
procedure TOSWHUDSprite.SetXTiles(Value: Integer);
begin
  if FXTiles <> Value then
  begin
    FXTiles := Value;
    StructureChanged;
  end;
end;
{ @end $5A5A70 }

{ @routine $5A5A88 TOSWHUDSprite_SetYTiles }
procedure TOSWHUDSprite.SetYTiles(Value: Integer);
begin
  if FYTiles <> Value then
  begin
    FYTiles := Value;
    StructureChanged;
  end;
end;
{ @end $5A5A88 }

{ @routine $5A5AA0 TOSWHUDSprite_DoRender }
procedure TOSWHUDSprite.DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean);
var
  DepthWrite, DepthTest: Boolean;
  Left, Top, Right, Bottom, Scale: Single;
begin
  if RCI.IgnoreMaterials then
    Exit;
  Material.Apply(RCI);
  repeat
    if FAlphaChannel <> 1 then
      RCI.States.SetGLMaterialAlphaChannel($0404, FAlphaChannel);
    glMatrixMode($1700);
    glPushMatrix;
    glLoadMatrixf(@Scene.CurrentBuffer.ViewMatrix);
    if RCI.PixelsPerInch = 96 then
      Scale := 1
    else
      Scale := RCI.PixelsPerInch / 96;
    glScalef(2 / RCI.ViewportSize.cx, 2 / RCI.ViewportSize.cy, 1);
    glTranslatef(Scale * FPosition.FCoords[0] - RCI.ViewportSize.cx * 0.5,
      RCI.ViewportSize.cy * 0.5 - Scale * FPosition.FCoords[1], FPosition.FCoords[2]);
    if FRotation <> 0 then
      glRotatef(FRotation, 0, 0, 1);
    glMatrixMode($1701);
    glPushMatrix;
    glLoadIdentity;
    DepthTest := stDepthTest in RCI.States.EnabledStates;
    DepthWrite := RCI.States.DepthWriteMask;
    RCI.States.Disable(stDepthTest);
    RCI.States.SetDepthWriteMask(False);

    Left := -FWidth * 0.5 * Scale;
    Right := Left + FWidth * Scale;
    Top := FHeight * 0.5 * Scale;
    Bottom := Top - FHeight * Scale;
    glBegin(7);
    glNormal3fv(@YVector);
    xglTexCoord2f(0, 0);
    glVertex2f(Left, Bottom);
    xglTexCoord2f(FXTiles, 0);
    glVertex2f(Right, Bottom);
    xglTexCoord2f(FXTiles, FYTiles);
    glVertex2f(Right, Top);
    xglTexCoord2f(0, FYTiles);
    glVertex2f(Left, Top);
    glEnd;

    RCI.States.SetDepthWriteMask(DepthWrite);
    RCI.States.SetGLState(stDepthTest, DepthTest);
    glPopMatrix;
    glMatrixMode($1700);
    glPopMatrix;
  until not Material.UnApply(RCI);
  if GetCount > 0 then
    Self.RenderChildren(0, GetCount - 1, RCI);
end;
{ @end $5A5AA0 }

constructor TOSWHUDText.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ObjectStyle := ObjectStyle + [osDirectDraw, osNoVisibilityCulling];
  FModulateColor := TOSWColor.CreateInitialized(Self, clrWhite, nil);
end;

destructor TOSWHUDText.Destroy;
begin
  ModulateColor.Free;
  SetBitmapFont(nil);
  inherited Destroy;
end;

procedure TOSWHUDText.Notification(AComponent: TComponent; Operation: TOperation);
begin
  if (Operation = opRemove) and (AComponent = BitmapFont) then SetBitmapFont(nil);
  inherited Notification(AComponent, Operation);
end;

procedure TOSWHUDText.SetBitmapFont(const Value: TOSWCustomBitmapFont);
begin
  if Value <> FBitmapFont then
  begin
    if FBitmapFont <> nil then FBitmapFont.UnregisterUser(Self);
    FBitmapFont := Value;
    if FBitmapFont <> nil then
    begin
      FBitmapFont.RegisterUser(Self);
      FBitmapFont.FreeNotification(Self);
    end;
    StructureChanged;
  end;
end;

procedure TOSWHUDText.SetText(const Value: AnsiString);
begin
  FText := Value;
  StructureChanged;
end;

procedure TOSWHUDText.SetRotation(const Value: Single);
begin
  FRotation := Value;
  StructureChanged;
end;

procedure TOSWHUDText.SetAlignment(const Value: TAlignment);
begin
  FAlignment := Value;
  StructureChanged;
end;

procedure TOSWHUDText.SetLayout(const Value: TOSWTextLayout);
begin
  FLayout := Value;
  StructureChanged;
end;

procedure TOSWHUDText.SetModulateColor(const Value: TOSWColor);
begin
  FModulateColor.Assign(Value);
end;

procedure TOSWHUDText.DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean);
var
  Scale: Single;
  DepthTest: Boolean;
  FrontMode, BackMode: Cardinal;
begin
  if (FBitmapFont <> nil) and (FText <> '') then
  begin
    FrontMode := RCI.States.FrontPolygonMode;
    BackMode := RCI.States.BackPolygonMode;
    RCI.States.SetGLPolygonMode($0408, $1B02);
    glMatrixMode($1700);
    glPushMatrix;
    glLoadMatrixf(@Scene.CurrentBuffer.ViewMatrix);
    if RCI.PixelsPerInch = 96 then Scale := 1 else Scale := RCI.PixelsPerInch / 96;
    glScalef(2 / RCI.ViewportSize.cx, 2 / RCI.ViewportSize.cy, 1);
    glTranslatef(Scale * FPosition.FCoords[0] - RCI.ViewportSize.cx / 2,
      RCI.ViewportSize.cy / 2 - Scale * FPosition.FCoords[1], FPosition.FCoords[2]);
    if FRotation <> 0 then glRotatef(FRotation, 0, 0, 1);
    glScalef(Scale * FScale.FCoords[0], Scale * FScale.FCoords[1], 1);
    glMatrixMode($1701);
    glPushMatrix;
    glLoadIdentity;
    DepthTest := stDepthTest in RCI.States.EnabledStates;
    RCI.States.Disable(stDepthTest);
    FBitmapFont.RenderString(RCI, FText, FAlignment, FLayout, FModulateColor.Channels,
      False, FModulateColor.Channels, FModulateColor.Channels, FModulateColor.Channels,
      FModulateColor.Channels, nil, nil);
    RCI.States.SetGLState(stDepthTest, DepthTest);
    glPopMatrix;
    glMatrixMode($1700);
    glPopMatrix;
    RCI.States.SetGLPolygonMode($0404, FrontMode);
    RCI.States.SetGLPolygonMode($0405, BackMode);
  end;
  if GetCount > 0 then Self.RenderChildren(0, GetCount - 1, RCI);
end;

// @unit-initialization $5A5D8C
// @unit-finalization $5A5D5C
initialization
end.
