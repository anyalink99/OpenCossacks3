unit XGuiBackground;

interface

uses Classes, Types, OSWGui, OSWState, OSWSerializer, OSWTexture;

type
  TXGuiBackground = class(TOSWBaseGuiControl) // @size $1CC
  public
    FSideLeft: TOSWMaterial; // @offset $188
    FSideRight: TOSWMaterial; // @offset $18C
    FSideTop: TOSWMaterial; // @offset $190
    FSideBottom: TOSWMaterial; // @offset $194
    FCornerLT: TOSWMaterial; // @offset $198
    FCornerRT: TOSWMaterial; // @offset $19C
    FCornerLB: TOSWMaterial; // @offset $1A0
    FCornerRB: TOSWMaterial; // @offset $1A4
    FTile: TOSWMaterial; // @offset $1A8
    FBackgroundSideOffset: Integer; // @offset $1AC
    FBackgroundCornerOffset: Integer; // @offset $1B0
    FLeftT: Single; // @offset $1B4
    FRightT: Single; // @offset $1B8
    FTopS: Single; // @offset $1BC
    FBottomS: Single; // @offset $1C0
    FTileS: Single; // @offset $1C4
    FTileT: Single; // @offset $1C8
    constructor Create(AOwner: TComponent); override; // @addr $5F6FEC @slot $2C
    destructor Destroy; override; // @addr $5F7198
    procedure Assign(Source: TPersistent); override; // @addr $5F7220 @slot $08
    function GetMaterialLibrary: TOSWMaterialLibrary; // @unbound
    procedure SetMaterialLibrary(Value: TOSWMaterialLibrary); virtual; // @addr $5F7478 @slot $138
    procedure LoadFromBinStream(Stream: TStream); override; // @addr $5F74F8 @slot $CC
    procedure SaveToBinStream(Stream: TStream); override; // @addr $5F7548 @slot $D0
    procedure LoadFromStruct(Parser: TOSWParserStruct; Reset: Boolean); override; // @addr $5F7584 @slot $D4
    procedure SaveToStruct(Parser: TOSWParserStruct); override; // @addr $5F78D8 @slot $D8
    procedure PrepareLoad; override; // @addr $5F7B20 @slot $E4
    procedure InternalRender(var RCI: TRenderContextInfo); override; // @addr $5F7D54 @slot $C8
    procedure RenderQuad(var RCI: TRenderContextInfo; Bounds: TRect; Material: TOSWMaterial;
      S, T: Single); // @addr $5F81FC
    function GetMatSideLeft: AnsiString; // @addr $5F73B4
    procedure SetMatSideLeft(const Name: AnsiString); // @addr $5F7D00
    function GetMatSideRight: AnsiString; // @addr $5F7408
    procedure SetMatSideRight(const Name: AnsiString); // @addr $5F7D24
    function GetMatSideTop: AnsiString; // @addr $5F745C
    procedure SetMatSideTop(const Name: AnsiString); // @addr $5F7D48
    function GetMatSideBottom: AnsiString; // @addr $5F737C
    procedure SetMatSideBottom(const Name: AnsiString); // @addr $5F7CE8
    function GetMatCornerLT: AnsiString; // @addr $5F73D0
    procedure SetMatCornerLT(const Name: AnsiString); // @addr $5F7D0C
    function GetMatCornerRT: AnsiString; // @addr $5F7424
    procedure SetMatCornerRT(const Name: AnsiString); // @addr $5F7D30
    function GetMatCornerLB: AnsiString; // @addr $5F7398
    procedure SetMatCornerLB(const Name: AnsiString); // @addr $5F7CF4
    function GetMatCornerRB: AnsiString; // @addr $5F73EC
    procedure SetMatCornerRB(const Name: AnsiString); // @addr $5F7D18
    function GetMatTile: AnsiString; // @addr $5F7440
    procedure SetMatTile(const Name: AnsiString); // @addr $5F7D3C
  end;

implementation

uses OSWGeometry, OSWXOpenGL, OSWOpenGL;

{ @routine $5F6FEC TXGuiBackground_Create }
constructor TXGuiBackground.Create(AOwner: TComponent);
begin
  FBackgroundSideOffset := 0;
  FBackgroundCornerOffset := 0;
  FSideLeft := TOSWMaterial.Create(nil);
  FSideLeft.RegUserEnabled := False;
  FSideLeft.NotifyTexEnabled := False;
  FSideRight := TOSWMaterial.Create(nil);
  FSideRight.RegUserEnabled := False;
  FSideRight.NotifyTexEnabled := False;
  FSideTop := TOSWMaterial.Create(nil);
  FSideTop.RegUserEnabled := False;
  FSideTop.NotifyTexEnabled := False;
  FSideBottom := TOSWMaterial.Create(nil);
  FSideBottom.RegUserEnabled := False;
  FSideBottom.NotifyTexEnabled := False;
  FCornerLT := TOSWMaterial.Create(nil);
  FCornerLT.RegUserEnabled := False;
  FCornerLT.NotifyTexEnabled := False;
  FCornerRT := TOSWMaterial.Create(nil);
  FCornerRT.RegUserEnabled := False;
  FCornerRT.NotifyTexEnabled := False;
  FCornerLB := TOSWMaterial.Create(nil);
  FCornerLB.RegUserEnabled := False;
  FCornerLB.NotifyTexEnabled := False;
  FCornerRB := TOSWMaterial.Create(nil);
  FCornerRB.RegUserEnabled := False;
  FCornerRB.NotifyTexEnabled := False;
  FTile := TOSWMaterial.Create(nil);
  FTile.RegUserEnabled := False;
  FTile.NotifyTexEnabled := False;
  FLeftT := Random;
  FRightT := Random;
  FTopS := Random;
  FBottomS := Random;
  FTileS := Random;
  FTileT := Random;
  inherited Create(AOwner);
end;
{ @end $5F6FEC }

{ @routine $5F7198 TXGuiBackground_Destroy }
destructor TXGuiBackground.Destroy;
begin
  FSideLeft.Free;
  FSideRight.Free;
  FSideTop.Free;
  FSideBottom.Free;
  FCornerLT.Free;
  FCornerRT.Free;
  FCornerLB.Free;
  FCornerRB.Free;
  FTile.Free;
  inherited Destroy;
end;
{ @end $5F7198 }

{ @routine $5F7220 TXGuiBackground_Assign }
procedure TXGuiBackground.Assign(Source: TPersistent);
begin
  if Source is TXGuiBackground then
  begin
    BeginUpdate;
    SetMatSideLeft(TXGuiBackground(Source).GetMatSideLeft);
    SetMatSideRight(TXGuiBackground(Source).GetMatSideRight);
    SetMatSideTop(TXGuiBackground(Source).GetMatSideTop);
    SetMatSideBottom(TXGuiBackground(Source).GetMatSideBottom);
    SetMatCornerLT(TXGuiBackground(Source).GetMatCornerLT);
    SetMatCornerRT(TXGuiBackground(Source).GetMatCornerRT);
    SetMatCornerLB(TXGuiBackground(Source).GetMatCornerLB);
    SetMatCornerRB(TXGuiBackground(Source).GetMatCornerRB);
    SetMatTile(TXGuiBackground(Source).GetMatTile);
    FBackgroundSideOffset := TXGuiBackground(Source).FBackgroundSideOffset;
    FBackgroundCornerOffset := TXGuiBackground(Source).FBackgroundCornerOffset;
    inherited Assign(Source);
    EndUpdate;
  end
  else inherited Assign(Source);
end;
{ @end $5F7220 }

{ @routine $5F737C TXGuiBackground_GetMatSideBottom }
function TXGuiBackground.GetMatSideBottom: AnsiString;
begin
  Result := FSideBottom.LibMaterialName;
end;
{ @end $5F737C }

{ @routine $5F7398 TXGuiBackground_GetMatCornerLB }
function TXGuiBackground.GetMatCornerLB: AnsiString;
begin
  Result := FCornerLB.LibMaterialName;
end;
{ @end $5F7398 }

{ @routine $5F73B4 TXGuiBackground_GetMatSideLeft }
function TXGuiBackground.GetMatSideLeft: AnsiString;
begin
  Result := FSideLeft.LibMaterialName;
end;
{ @end $5F73B4 }

{ @routine $5F73D0 TXGuiBackground_GetMatCornerLT }
function TXGuiBackground.GetMatCornerLT: AnsiString;
begin
  Result := FCornerLT.LibMaterialName;
end;
{ @end $5F73D0 }

{ @routine $5F73EC TXGuiBackground_GetMatCornerRB }
function TXGuiBackground.GetMatCornerRB: AnsiString;
begin
  Result := FCornerRT.LibMaterialName;
end;
{ @end $5F73EC }

{ @routine $5F7408 TXGuiBackground_GetMatSideRight }
function TXGuiBackground.GetMatSideRight: AnsiString;
begin
  Result := FSideRight.LibMaterialName;
end;
{ @end $5F7408 }

{ @routine $5F7424 TXGuiBackground_GetMatCornerRT }
function TXGuiBackground.GetMatCornerRT: AnsiString;
begin
  Result := FCornerRT.LibMaterialName;
end;
{ @end $5F7424 }

{ @routine $5F7440 TXGuiBackground_GetMatTile }
function TXGuiBackground.GetMatTile: AnsiString;
begin
  Result := FTile.LibMaterialName;
end;
{ @end $5F7440 }

{ @routine $5F745C TXGuiBackground_GetMatSideTop }
function TXGuiBackground.GetMatSideTop: AnsiString;
begin
  Result := FSideTop.LibMaterialName;
end;
{ @end $5F745C }

function TXGuiBackground.GetMaterialLibrary: TOSWMaterialLibrary;
begin
  Result := FTile.MaterialLibrary;
end;

{ @routine $5F7478 TXGuiBackground_SetMaterialLibrary }
procedure TXGuiBackground.SetMaterialLibrary(Value: TOSWMaterialLibrary);
begin
  FTile.SetMaterialLibrary(Value);
  FSideLeft.SetMaterialLibrary(Value);
  FSideRight.SetMaterialLibrary(Value);
  FSideTop.SetMaterialLibrary(Value);
  FSideBottom.SetMaterialLibrary(Value);
  FCornerLT.SetMaterialLibrary(Value);
  FCornerRT.SetMaterialLibrary(Value);
  FCornerLB.SetMaterialLibrary(Value);
  FCornerRB.SetMaterialLibrary(Value);
end;
{ @end $5F7478 }

{ @routine $5F74F8 TXGuiBackground_LoadFromBinStream }
procedure TXGuiBackground.LoadFromBinStream(Stream: TStream);
begin
  if Assigned(Stream) then
  begin
    BeginUpdate;
    inherited LoadFromBinStream(Stream);
    Stream.Read(FBackgroundSideOffset, SizeOf(Integer));
    Stream.Read(FBackgroundCornerOffset, SizeOf(Integer));
    EndUpdate;
  end;
end;
{ @end $5F74F8 }

{ @routine $5F7548 TXGuiBackground_SaveToBinStream }
procedure TXGuiBackground.SaveToBinStream(Stream: TStream);
begin
  if Assigned(Stream) then
  begin
    inherited SaveToBinStream(Stream);
    Stream.Write(FBackgroundSideOffset, SizeOf(Integer));
    Stream.Write(FBackgroundCornerOffset, SizeOf(Integer));
  end;
end;
{ @end $5F7548 }

{ @routine $5F7584 TXGuiBackground_LoadFromStruct }
procedure TXGuiBackground.LoadFromStruct(Parser: TOSWParserStruct; Reset: Boolean);
begin
  if Assigned(Parser) then
  begin
    BeginUpdate;
    if Reset then
    begin
      FBackgroundSideOffset := 0;
      FBackgroundCornerOffset := 0;
      SetMatSideLeft('');
      SetMatSideRight('');
      SetMatSideTop('');
      SetMatSideBottom('');
      SetMatCornerLT('');
      SetMatCornerRT('');
      SetMatCornerLB('');
      SetMatCornerRB('');
      SetMatTile('');
    end;
    inherited LoadFromStruct(Parser, Reset);
    FBackgroundSideOffset := Parser.ReadAsInteger('SideOffset', FBackgroundSideOffset);
    FBackgroundCornerOffset := Parser.ReadAsInteger('CornerOffset', FBackgroundCornerOffset);
    SetMatSideLeft(Parser.ReadAsString('MatSideLeft', GetMatSideLeft));
    SetMatSideRight(Parser.ReadAsString('MatSideRight', GetMatSideRight));
    SetMatSideTop(Parser.ReadAsString('MatSideTop', GetMatSideTop));
    SetMatSideBottom(Parser.ReadAsString('MatSideBottom', GetMatSideBottom));
    SetMatCornerLT(Parser.ReadAsString('MatCornerLT', GetMatCornerLT));
    SetMatCornerRT(Parser.ReadAsString('MatCornerRT', GetMatCornerRT));
    SetMatCornerLB(Parser.ReadAsString('MatCornerLB', GetMatCornerLB));
    SetMatCornerRB(Parser.ReadAsString('MatCornerRB', GetMatCornerRB));
    SetMatTile(Parser.ReadAsString('MatTile', GetMatTile));
    EndUpdate;
  end;
end;
{ @end $5F7584 }

{ @routine $5F78D8 TXGuiBackground_SaveToStruct }
procedure TXGuiBackground.SaveToStruct(Parser: TOSWParserStruct);
begin
  if Assigned(Parser) then
  begin
    inherited SaveToStruct(Parser);
    Parser.WriteAsInteger('SideOffset', FBackgroundSideOffset);
    Parser.WriteAsInteger('CornerOffset', FBackgroundCornerOffset);
    Parser.WriteAsString('MatSideLeft', GetMatSideLeft);
    Parser.WriteAsString('MatSideRight', GetMatSideRight);
    Parser.WriteAsString('MatSideTop', GetMatSideTop);
    Parser.WriteAsString('MatSideBottom', GetMatSideBottom);
    Parser.WriteAsString('MatCornerLT', GetMatCornerLT);
    Parser.WriteAsString('MatCornerRT', GetMatCornerRT);
    Parser.WriteAsString('MatCornerLB', GetMatCornerLB);
    Parser.WriteAsString('MatCornerRB', GetMatCornerRB);
    Parser.WriteAsString('MatTile', GetMatTile);
  end;
end;
{ @end $5F78D8 }

{ @routine $5F7B20 TXGuiBackground_PrepareLoad }
procedure TXGuiBackground.PrepareLoad;
begin
  if Assigned(FSideLeft.LibMaterial) and
     not FSideLeft.LibMaterial.Material.GetTexture.Disabled then
    FSideLeft.LibMaterial.Material.GetTexture.GetHandle;

  if Assigned(FSideRight.LibMaterial) and
     not FSideRight.LibMaterial.Material.GetTexture.Disabled then
    FSideRight.LibMaterial.Material.GetTexture.GetHandle;

  if Assigned(FSideTop.LibMaterial) and
     not FSideTop.LibMaterial.Material.GetTexture.Disabled then
    FSideTop.LibMaterial.Material.GetTexture.GetHandle;

  if Assigned(FSideBottom.LibMaterial) and
     not FSideBottom.LibMaterial.Material.GetTexture.Disabled then
    FSideBottom.LibMaterial.Material.GetTexture.GetHandle;

  if Assigned(FCornerLT.LibMaterial) and
     not FCornerLT.LibMaterial.Material.GetTexture.Disabled then
    FCornerLT.LibMaterial.Material.GetTexture.GetHandle;

  if Assigned(FCornerRT.LibMaterial) and
     not FCornerRT.LibMaterial.Material.GetTexture.Disabled then
    FCornerRT.LibMaterial.Material.GetTexture.GetHandle;

  if Assigned(FCornerLB.LibMaterial) and
     not FCornerLB.LibMaterial.Material.GetTexture.Disabled then
    FCornerLB.LibMaterial.Material.GetTexture.GetHandle;

  if Assigned(FCornerRB.LibMaterial) and
     not FCornerRB.LibMaterial.Material.GetTexture.Disabled then
    FCornerRB.LibMaterial.Material.GetTexture.GetHandle;

  if Assigned(FTile.LibMaterial) and
     not FTile.LibMaterial.Material.GetTexture.Disabled then
    FTile.LibMaterial.Material.GetTexture.GetHandle;
  inherited PrepareLoad;
end;
{ @end $5F7B20 }

{ @routine $5F7CE8 TXGuiBackground_SetMatSideBottom }
procedure TXGuiBackground.SetMatSideBottom(const Name: AnsiString);
begin
  FSideBottom.SetLibMaterialName(Name);
end;
{ @end $5F7CE8 }

{ @routine $5F7CF4 TXGuiBackground_SetMatCornerLB }
procedure TXGuiBackground.SetMatCornerLB(const Name: AnsiString);
begin
  FCornerLB.SetLibMaterialName(Name);
end;
{ @end $5F7CF4 }

{ @routine $5F7D00 TXGuiBackground_SetMatSideLeft }
procedure TXGuiBackground.SetMatSideLeft(const Name: AnsiString);
begin
  FSideLeft.SetLibMaterialName(Name);
end;
{ @end $5F7D00 }

{ @routine $5F7D0C TXGuiBackground_SetMatCornerLT }
procedure TXGuiBackground.SetMatCornerLT(const Name: AnsiString);
begin
  FCornerLT.SetLibMaterialName(Name);
end;
{ @end $5F7D0C }

{ @routine $5F7D18 TXGuiBackground_SetMatCornerRB }
procedure TXGuiBackground.SetMatCornerRB(const Name: AnsiString);
begin
  FCornerRB.SetLibMaterialName(Name);
end;
{ @end $5F7D18 }

{ @routine $5F7D24 TXGuiBackground_SetMatSideRight }
procedure TXGuiBackground.SetMatSideRight(const Name: AnsiString);
begin
  FSideRight.SetLibMaterialName(Name);
end;
{ @end $5F7D24 }

{ @routine $5F7D30 TXGuiBackground_SetMatCornerRT }
procedure TXGuiBackground.SetMatCornerRT(const Name: AnsiString);
begin
  FCornerRT.SetLibMaterialName(Name);
end;
{ @end $5F7D30 }

{ @routine $5F7D3C TXGuiBackground_SetMatTile }
procedure TXGuiBackground.SetMatTile(const Name: AnsiString);
begin
  FTile.SetLibMaterialName(Name);
end;
{ @end $5F7D3C }

{ @routine $5F7D48 TXGuiBackground_SetMatSideTop }
procedure TXGuiBackground.SetMatSideTop(const Name: AnsiString);
begin
  FSideTop.SetLibMaterialName(Name);
end;
{ @end $5F7D48 }

{ @routine $5F7D54 TXGuiBackground_InternalRender }
procedure TXGuiBackground.InternalRender(var RCI: TRenderContextInfo);
var
  Bounds: TRect;
  Texture: TOSWTexture;
  PartWidth, PartHeight: Integer;
begin
  if (FWidth = 0) or (FHeight = 0) then Exit;
  FTile.Apply(RCI);
  Texture := FTile.GetActualPrimaryTexture;
  if Assigned(Texture) and not Texture.Disabled then
  begin
    PartWidth := FTile.GetActPrimTexWidthScaled;
    PartHeight := FTile.GetActPrimTexHeightScaled;
  end
  else
  begin
    PartWidth := FWidth;
    PartHeight := FHeight;
  end;
  Bounds.Left := 0;
  Bounds.Top := 0;
  Bounds.Right := Bounds.Left + FWidth;
  Bounds.Bottom := Bounds.Top + FHeight;
  RenderQuad(RCI, Bounds, FTile, FTileS, FTileT);
  FTile.UnApply(RCI);

  FSideLeft.Apply(RCI);
  Texture := FSideLeft.GetActualPrimaryTexture;
  if not Assigned(Texture) or Texture.Disabled then PartWidth := 1
  else PartWidth := FSideLeft.GetActPrimTexWidthScaled;
  Bounds.Left := -FBackgroundSideOffset;
  Bounds.Top := 0;
  Bounds.Right := PartWidth + Bounds.Left;
  Bounds.Bottom := FHeight;
  RenderQuad(RCI, Bounds, FSideLeft, 0, FLeftT);
  FSideLeft.UnApply(RCI);

  FSideRight.Apply(RCI);
  Texture := FSideRight.GetActualPrimaryTexture;
  if not Assigned(Texture) or Texture.Disabled then PartWidth := 1
  else PartWidth := FSideRight.GetActPrimTexWidthScaled;
  Bounds.Left := FWidth - PartWidth + FBackgroundSideOffset;
  Bounds.Top := 0;
  Bounds.Right := PartWidth + Bounds.Left;
  Bounds.Bottom := FHeight;
  RenderQuad(RCI, Bounds, FSideRight, 0, FRightT);
  FSideRight.UnApply(RCI);

  FSideTop.Apply(RCI);
  Texture := FSideTop.GetActualPrimaryTexture;
  if not Assigned(Texture) or Texture.Disabled then PartHeight := 1
  else PartHeight := FSideTop.GetActPrimTexHeightScaled;
  Bounds.Left := 0;
  Bounds.Top := -FBackgroundSideOffset;
  Bounds.Right := FWidth;
  Bounds.Bottom := PartHeight + Bounds.Top;
  RenderQuad(RCI, Bounds, FSideTop, FTopS, 0);
  FSideTop.UnApply(RCI);

  FSideBottom.Apply(RCI);
  Texture := FSideBottom.GetActualPrimaryTexture;
  if not Assigned(Texture) or Texture.Disabled then PartHeight := 1
  else PartHeight := FSideBottom.GetActPrimTexHeightScaled;
  Bounds.Left := 0;
  Bounds.Top := FHeight - PartHeight + FBackgroundSideOffset;
  Bounds.Right := FWidth;
  Bounds.Bottom := PartHeight + Bounds.Top;
  RenderQuad(RCI, Bounds, FSideBottom, FBottomS, 0);
  FSideBottom.UnApply(RCI);

  Texture := FCornerLT.GetActualPrimaryTexture;
  if Assigned(Texture) and not Texture.Disabled then
  begin
    FCornerLT.Apply(RCI);
    PartWidth := FCornerLT.GetActPrimTexWidthScaled;
    PartHeight := FCornerLT.GetActPrimTexHeightScaled;
    Bounds.Left := -FBackgroundCornerOffset;
    Bounds.Top := -FBackgroundCornerOffset;
    Bounds.Right := PartWidth + Bounds.Left;
    Bounds.Bottom := PartHeight + Bounds.Top;
    RenderQuad(RCI, Bounds, FCornerLT, 0, 0);
    FCornerLT.UnApply(RCI);
  end;

  Texture := FCornerRT.GetActualPrimaryTexture;
  if Assigned(Texture) and not Texture.Disabled then
  begin
    FCornerRT.Apply(RCI);
    PartWidth := FCornerRT.GetActPrimTexWidthScaled;
    PartHeight := FCornerRT.GetActPrimTexHeightScaled;
    Bounds.Left := FWidth - PartWidth + FBackgroundCornerOffset;
    Bounds.Top := -FBackgroundCornerOffset;
    Bounds.Right := PartWidth + Bounds.Left;
    Bounds.Bottom := PartHeight + Bounds.Top;
    RenderQuad(RCI, Bounds, FCornerRT, 0, 0);
    FCornerRT.UnApply(RCI);
  end;

  Texture := FCornerRB.GetActualPrimaryTexture;
  if Assigned(Texture) and not Texture.Disabled then
  begin
    FCornerRB.Apply(RCI);
    PartWidth := FCornerRB.GetActPrimTexWidthScaled;
    PartHeight := FCornerRB.GetActPrimTexHeightScaled;
    Bounds.Left := FWidth - PartWidth + FBackgroundCornerOffset;
    Bounds.Top := FHeight - PartHeight + FBackgroundCornerOffset;
    Bounds.Right := PartWidth + Bounds.Left;
    Bounds.Bottom := PartHeight + Bounds.Top;
    RenderQuad(RCI, Bounds, FCornerRB, 0, 0);
    FCornerRB.Apply(RCI);
  end;

  Texture := FCornerLB.GetActualPrimaryTexture;
  if Assigned(Texture) and not Texture.Disabled then
  begin
    FCornerLB.Apply(RCI);
    PartWidth := FCornerLB.GetActPrimTexWidthScaled;
    PartHeight := FCornerLB.GetActPrimTexHeightScaled;
    Bounds.Left := -FBackgroundCornerOffset;
    Bounds.Top := FHeight - PartHeight + FBackgroundCornerOffset;
    Bounds.Right := PartWidth + Bounds.Left;
    Bounds.Bottom := PartHeight + Bounds.Top;
    RenderQuad(RCI, Bounds, FCornerLB, 0, 0);
    FCornerLB.Apply(RCI);
  end;
end;
{ @end $5F7D54 }

{ @routine $5F81FC TXGuiBackground_RenderQuad }
procedure TXGuiBackground.RenderQuad(var RCI: TRenderContextInfo; Bounds: TRect;
  Material: TOSWMaterial; S, T: Single);
var
  Texture: TOSWTexture;
  TextureWidth, TextureHeight: Integer;
  Color: TVector;
begin
  if (Bounds.Right = Bounds.Left) or (Bounds.Bottom = Bounds.Top) then Exit;
  Texture := Material.GetActualPrimaryTexture;
  if not Assigned(Texture) or Texture.Disabled then
  begin
    TextureWidth := Bounds.Right - Bounds.Left;
    TextureHeight := Bounds.Bottom - Bounds.Top;
  end
  else
  begin
    TextureWidth := Material.GetActPrimTexWidthScaled;
    TextureHeight := Material.GetActPrimTexHeightScaled;
  end;

  if TextureWidth < 1 then TextureWidth := 1;
  if TextureHeight < 1 then TextureHeight := 1;

  if FEffectiveBlend < 1 - EPSILON then
  begin
    RCI.States.SetGLState(stBlend);
    RCI.States.SetGLState(stAlphaTest);
    RCI.States.SetBlendFunc(bfSrcAlpha, bfOneMinusSrcAlpha);
    RCI.States.SetGLColorMaterial($0408, $1602);
    if FUseUserColor then Color := FUserColor
    else if Assigned(Material.LibMaterial) then
      Color := Material.LibMaterial.Material.FrontProperties.Diffuse.Channels
    else Color := Material.FrontProperties.Diffuse.Channels;
    Color[3] := Color[3] * FEffectiveBlend;
    glColor4fv(@Color);
  end;

  glBegin(7);
  glTexCoord2f(S, T);
  glVertex2f(Bounds.Left, -Bounds.Top);
  glTexCoord2f(S, T - (Bounds.Bottom - Bounds.Top) / TextureHeight);
  glVertex2f(Bounds.Left, -Bounds.Bottom);
  glTexCoord2f(S + (Bounds.Right - Bounds.Left) / TextureWidth,
    T - (Bounds.Bottom - Bounds.Top) / TextureHeight);
  glVertex2f(Bounds.Right, -Bounds.Bottom);
  glTexCoord2f(S + (Bounds.Right - Bounds.Left) / TextureWidth, T);
  glVertex2f(Bounds.Right, -Bounds.Top);
  glEnd;
end;
{ @end $5F81FC }

// @unit-initialization $5F84A4
// @unit-finalization $5F8474
initialization
  RegisterGuiClass(TXGuiBackground);
end.
