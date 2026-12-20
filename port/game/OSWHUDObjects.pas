unit OSWHUDObjects;
{$I oc3.inc}

{ HUD sprite of the OSW engine (a fork of the GLScene HUD objects unit): a sprite drawn in screen space with
  tiled texture coordinates. Ported from this repository's decomp/ recovery and the game binary
  (0x5A59FC..0x5A5D93, VMT 0x5A58CC, InstanceSize $188). Only the published XTiles/YTiles are streamed (VCL/LCL
  filer). }

interface

uses
  Classes, SysUtils, OSWGeometry, OSWOpenGL, OSWXOpenGL, OSWState, OSWTexture, OSWScene, OSWObjects;

type
  { ------------------------------------------------------------------ TOSWHUDSprite (VMT 0x5A58CC) }
  TOSWHUDSprite = class(TOSWSprite)
  public
    F17C: LongWord;                                                      { 17C (unused padding in the original) }
    FXTiles: Integer;                                                    { 180 }
    FYTiles: Integer;                                                    { 184 }
    procedure SetXTiles(const Val: Integer);                             { 0x5A5A70 }
    procedure SetYTiles(const Val: Integer);                             { 0x5A5A88 }
  public
    constructor Create(AOwner: TComponent); override;                    { 0x5A59FC }
    procedure Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override; { 0x5A5AA0 DoRender }
  published
    property XTiles: Integer read FXTiles write SetXTiles default 1;
    property YTiles: Integer read FYTiles write SetYTiles default 1;
  end;

procedure Sub_005A5A70(Self: TOSWHUDSprite; Val: Integer);
procedure Sub_005A5A88(Self: TOSWHUDSprite; Val: Integer);

implementation

{ 0x5A59FC }
constructor TOSWHUDSprite.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ObjectStyle := ObjectStyle + [osDirectDraw, osNoVisibilityCulling];   { byte $09 at 0x5A5A6C }
  Width := 16;
  Height := 16;
  FXTiles := 1;
  FYTiles := 1;
end;

{ 0x5A5A70 }
procedure TOSWHUDSprite.SetXTiles(const Val: Integer);
begin
  if Val <> FXTiles then
  begin
    FXTiles := Val;
    Sub_004CB85C;                                                        { StructureChanged, VMT +A0 }
  end;
end;

{ 0x5A5A88 }
procedure TOSWHUDSprite.SetYTiles(const Val: Integer);
begin
  if Val <> FYTiles then
  begin
    FYTiles := Val;
    Sub_004CB85C;
  end;
end;

procedure Sub_005A5A70(Self: TOSWHUDSprite; Val: Integer);
begin
  Self.SetXTiles(Val);
end;

procedure Sub_005A5A88(Self: TOSWHUDSprite; Val: Integer);
begin
  Self.SetYTiles(Val);
end;

{ 0x5A5AA0 DoRender: ARenderSelf is not tested by the original. }
procedure TOSWHUDSprite.Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean);
var
  F: Single;
  VX0, VY1, VX1, VY0: Single;
  OldDepthTest: Boolean;
  OldDepthWrite: Boolean;
begin
  if rci.ignoreMaterials then Exit;
  Material.Sub_004EF810(rci);
  repeat
    if AlphaChannel <> 1 then
      rci.GLStates.Sub_0088F6E0(GL_FRONT, AlphaChannel);                 { $404 }
    glMatrixMode(GL_MODELVIEW);
    glPushMatrix;
    glLoadMatrixf(@Scene.CurrentBuffer.BaseProjectionMatrix);
    if rci.renderDPI = 96 then
      F := 1
    else
      F := rci.renderDPI / 96;
    glScalef(2 / rci.viewPortSize.cx, 2 / rci.viewPortSize.cy, 1);
    glTranslatef(F * Position.X - rci.viewPortSize.cx * 0.5,
      rci.viewPortSize.cy * 0.5 - F * Position.Y, Position.Z);
    if Rotation <> 0 then
      glRotatef(Rotation, 0, 0, 1);
    glMatrixMode(GL_PROJECTION);
    glPushMatrix;
    glLoadIdentity;
    OldDepthTest := stDepthTest in rci.GLStates.States;
    OldDepthWrite := rci.GLStates.DepthWriteMask;
    rci.GLStates.Sub_0088EFE8(stDepthTest);
    rci.GLStates.Sub_0088FAF8(False);
    VX0 := -Width * 0.5 * F;
    VX1 := Width * F + VX0;
    VY1 := Height * 0.5 * F;
    VY0 := VY1 - Height * F;
    glBegin(GL_QUADS);
    glNormal3fv(@YVector);
    xglTexCoord2f(0, 0);
    glVertex2f(VX0, VY0);
    xglTexCoord2f(FXTiles, 0);
    glVertex2f(VX1, VY0);
    xglTexCoord2f(FXTiles, FYTiles);
    glVertex2f(VX1, VY1);
    xglTexCoord2f(0, FYTiles);
    glVertex2f(VX0, VY1);
    glEnd;
    rci.GLStates.Sub_0088FAF8(OldDepthWrite);
    rci.GLStates.Sub_0088F0E0(stDepthTest, OldDepthTest);
    glPopMatrix;
    glMatrixMode(GL_MODELVIEW);
    glPopMatrix;
  until not Material.Sub_004EFAFC(rci);
  if Count > 0 then
    Sub_004CBFB4(0, Count - 1, rci);
end;

{ 0x5A5D5C / 0x5A5D8C: unit init/finalization counter only. }

end.
