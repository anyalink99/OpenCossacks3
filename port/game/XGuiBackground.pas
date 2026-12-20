unit XGuiBackground;

{$I oc3.inc}

{ The nine-part GUI background of the native unit XGuiBackground (RTTI unit name), ported from the recovered
  routines of the unit. Field order and types are those of port/decl/XGuiBackground.pas.
  Virtual overrides are named after the method of the class that introduced the slot (Sub_<VA of the introducer>
  where the introducer has no recovered name). }

interface

uses Classes, Types, OC3Random, GL, OSWMisc, OSWScene, OSWGui, OSWTexture, OSWVectorTypes, OSWSerializer, OSWState;

type
  TXGuiBackground = class(TOSWBaseGuiControl)
  public { f5: private in the native class; read and written by XDScriptGui }
    FMatSideLeft: TOSWMaterial;                  { 188 }
    FMatSideRight: TOSWMaterial;                 { 18C }
    FMatSideTop: TOSWMaterial;                   { 190 }
    FMatSideBottom: TOSWMaterial;                { 194 }
    FMatCornerLT: TOSWMaterial;                  { 198 }
    FMatCornerRT: TOSWMaterial;                  { 19C }
    FMatCornerLB: TOSWMaterial;                  { 1A0 }
    FMatCornerRB: TOSWMaterial;                  { 1A4 }
    FMatTile: TOSWMaterial;                      { 1A8 }
    FSideOffset: Integer;                        { 1AC }
    FCornerOffset: Integer;                      { 1B0 }
    FSideLeftTexOffset: Single;                  { 1B4 }
    FSideRightTexOffset: Single;                 { 1B8 }
    FSideTopTexOffset: Single;                   { 1BC }
    FSideBottomTexOffset: Single;                { 1C0 }
    FTileTexOffsetS: Single;                     { 1C4 }
    FTileTexOffsetT: Single;                     { 1C8 }
    { library material name getters (0x5F737C..0x5F745C) }
    function Sub_005F737C: AnsiString;   { FMatSideBottom }
    function Sub_005F7398: AnsiString;   { FMatCornerLB }
    function Sub_005F73B4: AnsiString;   { FMatSideLeft }
    function Sub_005F73D0: AnsiString;   { FMatCornerLT }
    function Sub_005F73EC: AnsiString;   { reads FMatCornerRT (used for CornerRB) }
    function Sub_005F7408: AnsiString;   { FMatSideRight }
    function Sub_005F7424: AnsiString;   { FMatCornerRT }
    function Sub_005F7440: AnsiString;   { FMatTile }
    function Sub_005F745C: AnsiString;   { FMatSideTop }
    { library material name setters (0x5F7CE8..0x5F7D48) }
    procedure Sub_005F7CE8(const Value: AnsiString);  { FMatSideBottom }
    procedure Sub_005F7CF4(const Value: AnsiString);  { FMatCornerLB }
    procedure Sub_005F7D00(const Value: AnsiString);  { FMatSideLeft }
    procedure Sub_005F7D0C(const Value: AnsiString);  { FMatCornerLT }
    procedure Sub_005F7D18(const Value: AnsiString);  { FMatCornerRB }
    procedure Sub_005F7D24(const Value: AnsiString);  { FMatSideRight }
    procedure Sub_005F7D30(const Value: AnsiString);  { FMatCornerRT }
    procedure Sub_005F7D3C(const Value: AnsiString);  { FMatTile }
    procedure Sub_005F7D48(const Value: AnsiString);  { FMatSideTop }
    { draws one textured quad of the background }
    procedure Sub_005F81FC(var rci: TRenderContextInfo; R: TRect; Mat: TOSWMaterial; S, T: Single);
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    { slot $C8 (TOSWBaseGui 0x869254): render }
    procedure Sub_00869254(var rci: TRenderContextInfo); override;
    { slot $CC (TOSWBaseGui 0x8688B8): load from stream }
    procedure Sub_008688B8(Stream: TStream); override;
    { slot $D0 (TOSWBaseGui 0x868D54): save to stream }
    procedure Sub_00868D54(Stream: TStream); override;
    { slot $D4 (TOSWBaseGui 0x8689D0): load from a parser structure }
    procedure Sub_008689D0(Data: TOSWParserStruct; Reset: Boolean); override;
    { slot $D8 (TOSWBaseGui 0x868E68): save to a parser structure }
    procedure Sub_00868E68(Data: TOSWParserStruct); override;
    { slot $E4 (TOSWBaseGui 0x869ACC) }
    procedure Sub_00869ACC; override;
    { slot $138, introduced here: sets the material library of the nine materials }
    procedure Sub_005F7478(Value: TOSWMaterialLibrary); virtual;
  end;

implementation

uses OSWGeometry;

{ TXGuiBackground }

constructor TXGuiBackground.Create(AOwner: TComponent);
begin
  { 0x5F6FEC: the own fields are set up before the inherited constructor runs }
  FSideOffset := 0;
  FCornerOffset := 0;
  FMatSideLeft := TOSWMaterial.Create(nil);
  FMatSideLeft.RegUserEnabled := False;
  FMatSideLeft.NotifyTexEnabled := False;
  FMatSideRight := TOSWMaterial.Create(nil);
  FMatSideRight.RegUserEnabled := False;
  FMatSideRight.NotifyTexEnabled := False;
  FMatSideTop := TOSWMaterial.Create(nil);
  FMatSideTop.RegUserEnabled := False;
  FMatSideTop.NotifyTexEnabled := False;
  FMatSideBottom := TOSWMaterial.Create(nil);
  FMatSideBottom.RegUserEnabled := False;
  FMatSideBottom.NotifyTexEnabled := False;
  FMatCornerLT := TOSWMaterial.Create(nil);
  FMatCornerLT.RegUserEnabled := False;
  FMatCornerLT.NotifyTexEnabled := False;
  FMatCornerRT := TOSWMaterial.Create(nil);
  FMatCornerRT.RegUserEnabled := False;
  FMatCornerRT.NotifyTexEnabled := False;
  FMatCornerLB := TOSWMaterial.Create(nil);
  FMatCornerLB.RegUserEnabled := False;
  FMatCornerLB.NotifyTexEnabled := False;
  FMatCornerRB := TOSWMaterial.Create(nil);
  FMatCornerRB.RegUserEnabled := False;
  FMatCornerRB.NotifyTexEnabled := False;
  FMatTile := TOSWMaterial.Create(nil);
  FMatTile.RegUserEnabled := False;
  FMatTile.NotifyTexEnabled := False;
  FSideLeftTexOffset := Random;
  FSideRightTexOffset := Random;
  FSideTopTexOffset := Random;
  FSideBottomTexOffset := Random;
  FTileTexOffsetS := Random;
  FTileTexOffsetT := Random;
  inherited Create(AOwner);
end;

destructor TXGuiBackground.Destroy;
begin
  FMatSideLeft.Free;
  FMatSideRight.Free;
  FMatSideTop.Free;
  FMatSideBottom.Free;
  FMatCornerLT.Free;
  FMatCornerRT.Free;
  FMatCornerLB.Free;
  FMatCornerRB.Free;
  FMatTile.Free;
  inherited Destroy;
end;

procedure TXGuiBackground.Assign(Source: TPersistent);
var
  S: TXGuiBackground;
begin
  if Source is TXGuiBackground then
  begin
    Sub_004C99F0;
    S := TXGuiBackground(Source);
    Sub_005F7D00(S.Sub_005F73B4);
    Sub_005F7D24(S.Sub_005F7408);
    Sub_005F7D48(S.Sub_005F745C);
    Sub_005F7CE8(S.Sub_005F737C);
    Sub_005F7D0C(S.Sub_005F73D0);
    Sub_005F7D30(S.Sub_005F7424);
    Sub_005F7CF4(S.Sub_005F7398);
    Sub_005F7D18(S.Sub_005F73EC);
    Sub_005F7D3C(S.Sub_005F7440);
    FSideOffset := S.FSideOffset;
    FCornerOffset := S.FCornerOffset;
    inherited Assign(Source);
    Sub_004C99F4;
  end
  else
    inherited Assign(Source);
end;

function TXGuiBackground.Sub_005F737C: AnsiString;
begin
  Result := FMatSideBottom.LibMaterialName;
end;

function TXGuiBackground.Sub_005F7398: AnsiString;
begin
  Result := FMatCornerLB.LibMaterialName;
end;

function TXGuiBackground.Sub_005F73B4: AnsiString;
begin
  Result := FMatSideLeft.LibMaterialName;
end;

function TXGuiBackground.Sub_005F73D0: AnsiString;
begin
  Result := FMatCornerLT.LibMaterialName;
end;

function TXGuiBackground.Sub_005F73EC: AnsiString;
begin
  { the game reads the right-top corner here although its callers use it for the right-bottom corner }
  Result := FMatCornerRT.LibMaterialName;
end;

function TXGuiBackground.Sub_005F7408: AnsiString;
begin
  Result := FMatSideRight.LibMaterialName;
end;

function TXGuiBackground.Sub_005F7424: AnsiString;
begin
  Result := FMatCornerRT.LibMaterialName;
end;

function TXGuiBackground.Sub_005F7440: AnsiString;
begin
  Result := FMatTile.LibMaterialName;
end;

function TXGuiBackground.Sub_005F745C: AnsiString;
begin
  Result := FMatSideTop.LibMaterialName;
end;

procedure TXGuiBackground.Sub_005F7478(Value: TOSWMaterialLibrary);
begin
  FMatTile.MaterialLibrary := Value;
  FMatSideLeft.MaterialLibrary := Value;
  FMatSideRight.MaterialLibrary := Value;
  FMatSideTop.MaterialLibrary := Value;
  FMatSideBottom.MaterialLibrary := Value;
  FMatCornerLT.MaterialLibrary := Value;
  FMatCornerRT.MaterialLibrary := Value;
  FMatCornerLB.MaterialLibrary := Value;
  FMatCornerRB.MaterialLibrary := Value;
end;

procedure TXGuiBackground.Sub_008688B8(Stream: TStream);
begin
  if Stream = nil then Exit;
  Sub_004C99F0;
  inherited Sub_008688B8(Stream);
  Stream.Read(FSideOffset, 4);
  Stream.Read(FCornerOffset, 4);
  Sub_004C99F4;
end;

procedure TXGuiBackground.Sub_00868D54(Stream: TStream);
begin
  if Stream = nil then Exit;
  inherited Sub_00868D54(Stream);
  Stream.Write(FSideOffset, 4);
  Stream.Write(FCornerOffset, 4);
end;

procedure TXGuiBackground.Sub_008689D0(Data: TOSWParserStruct; Reset: Boolean);
begin
  if Data = nil then Exit;
  Sub_004C99F0;
  if Reset then
  begin
    FSideOffset := 0;
    FCornerOffset := 0;
    Sub_005F7D00('');
    Sub_005F7D24('');
    Sub_005F7D48('');
    Sub_005F7CE8('');
    Sub_005F7D0C('');
    Sub_005F7D30('');
    Sub_005F7CF4('');
    Sub_005F7D18('');
    Sub_005F7D3C('');
  end;
  inherited Sub_008689D0(Data, Reset);
  FSideOffset := Data.Sub_00896A8C('SideOffset', FSideOffset);
  FCornerOffset := Data.Sub_00896A8C('CornerOffset', FCornerOffset);
  Sub_005F7D00(Data.Sub_00896BAC('MatSideLeft', Sub_005F73B4));
  Sub_005F7D24(Data.Sub_00896BAC('MatSideRight', Sub_005F7408));
  Sub_005F7D48(Data.Sub_00896BAC('MatSideTop', Sub_005F745C));
  Sub_005F7CE8(Data.Sub_00896BAC('MatSideBottom', Sub_005F737C));
  Sub_005F7D0C(Data.Sub_00896BAC('MatCornerLT', Sub_005F73D0));
  Sub_005F7D30(Data.Sub_00896BAC('MatCornerRT', Sub_005F7424));
  Sub_005F7CF4(Data.Sub_00896BAC('MatCornerLB', Sub_005F7398));
  Sub_005F7D18(Data.Sub_00896BAC('MatCornerRB', Sub_005F73EC));
  Sub_005F7D3C(Data.Sub_00896BAC('MatTile', Sub_005F7440));
  Sub_004C99F4;
end;

procedure TXGuiBackground.Sub_00868E68(Data: TOSWParserStruct);
begin
  if Data = nil then Exit;
  inherited Sub_00868E68(Data);
  Data.Sub_008970B0('SideOffset', FSideOffset);
  Data.Sub_008970B0('CornerOffset', FCornerOffset);
  Data.Sub_008971C4('MatSideLeft', Sub_005F73B4);
  Data.Sub_008971C4('MatSideRight', Sub_005F7408);
  Data.Sub_008971C4('MatSideTop', Sub_005F745C);
  Data.Sub_008971C4('MatSideBottom', Sub_005F737C);
  Data.Sub_008971C4('MatCornerLT', Sub_005F73D0);
  Data.Sub_008971C4('MatCornerRT', Sub_005F7424);
  Data.Sub_008971C4('MatCornerLB', Sub_005F7398);
  Data.Sub_008971C4('MatCornerRB', Sub_005F73EC);
  Data.Sub_008971C4('MatTile', Sub_005F7440);
end;

procedure TXGuiBackground.Sub_00869ACC;

  procedure Touch(Mat: TOSWMaterial);
  var
    LM: TOSWLibMaterial;
  begin
    LM := Mat.LibMaterial;
    if (LM <> nil) and not LM.Material.Texture.Disabled then
      Mat.LibMaterial.Material.Texture.Sub_004ED14C;
  end;

begin
  Touch(FMatSideLeft);
  Touch(FMatSideRight);
  Touch(FMatSideTop);
  Touch(FMatSideBottom);
  Touch(FMatCornerLT);
  Touch(FMatCornerRT);
  Touch(FMatCornerLB);
  Touch(FMatCornerRB);
  Touch(FMatTile);
  inherited Sub_00869ACC;
end;

procedure TXGuiBackground.Sub_005F7CE8(const Value: AnsiString);
begin
  FMatSideBottom.LibMaterialName := Value;
end;

procedure TXGuiBackground.Sub_005F7CF4(const Value: AnsiString);
begin
  FMatCornerLB.LibMaterialName := Value;
end;

procedure TXGuiBackground.Sub_005F7D00(const Value: AnsiString);
begin
  FMatSideLeft.LibMaterialName := Value;
end;

procedure TXGuiBackground.Sub_005F7D0C(const Value: AnsiString);
begin
  FMatCornerLT.LibMaterialName := Value;
end;

procedure TXGuiBackground.Sub_005F7D18(const Value: AnsiString);
begin
  FMatCornerRB.LibMaterialName := Value;
end;

procedure TXGuiBackground.Sub_005F7D24(const Value: AnsiString);
begin
  FMatSideRight.LibMaterialName := Value;
end;

procedure TXGuiBackground.Sub_005F7D30(const Value: AnsiString);
begin
  FMatCornerRT.LibMaterialName := Value;
end;

procedure TXGuiBackground.Sub_005F7D3C(const Value: AnsiString);
begin
  FMatTile.LibMaterialName := Value;
end;

procedure TXGuiBackground.Sub_005F7D48(const Value: AnsiString);
begin
  FMatSideTop.LibMaterialName := Value;
end;

procedure TXGuiBackground.Sub_00869254(var rci: TRenderContextInfo);
var
  R: TRect;
  W, H: Integer;
  T: TOSWTexture;
begin
  { 0x5F7D54 }
  if (FWidth <> 0) and (FHeight <> 0) then
  begin
    { tile }
    FMatTile.Sub_004EF810(rci);
    T := FMatTile.Sub_004EFD50;
    if (T <> nil) and not T.Disabled then
    begin
      FMatTile.Sub_004EFD68;
      FMatTile.Sub_004EFDA4;
    end;
    R.Left := 0;
    R.Top := 0;
    R.Right := R.Left + FWidth;
    R.Bottom := R.Top + FHeight;
    Sub_005F81FC(rci, R, FMatTile, FTileTexOffsetS, FTileTexOffsetT);
    FMatTile.Sub_004EFAFC(rci);

    { left side }
    FMatSideLeft.Sub_004EF810(rci);
    T := FMatSideLeft.Sub_004EFD50;
    if (T = nil) or T.Disabled then W := 1 else W := FMatSideLeft.Sub_004EFD68;
    R.Left := -FSideOffset;
    R.Top := 0;
    R.Right := W + R.Left;
    R.Bottom := FHeight;
    Sub_005F81FC(rci, R, FMatSideLeft, 0, FSideLeftTexOffset);
    FMatSideLeft.Sub_004EFAFC(rci);

    { right side }
    FMatSideRight.Sub_004EF810(rci);
    T := FMatSideRight.Sub_004EFD50;
    if (T = nil) or T.Disabled then W := 1 else W := FMatSideRight.Sub_004EFD68;
    R.Left := FWidth - W + FSideOffset;
    R.Top := 0;
    R.Right := W + R.Left;
    R.Bottom := FHeight;
    Sub_005F81FC(rci, R, FMatSideRight, 0, FSideRightTexOffset);
    FMatSideRight.Sub_004EFAFC(rci);

    { top side }
    FMatSideTop.Sub_004EF810(rci);
    T := FMatSideTop.Sub_004EFD50;
    if (T = nil) or T.Disabled then H := 1 else H := FMatSideTop.Sub_004EFDA4;
    R.Left := 0;
    R.Top := -FSideOffset;
    R.Right := FWidth;
    R.Bottom := H + R.Top;
    Sub_005F81FC(rci, R, FMatSideTop, FSideTopTexOffset, 0);
    FMatSideTop.Sub_004EFAFC(rci);

    { bottom side }
    FMatSideBottom.Sub_004EF810(rci);
    T := FMatSideBottom.Sub_004EFD50;
    if (T = nil) or T.Disabled then H := 1 else H := FMatSideBottom.Sub_004EFDA4;
    R.Left := 0;
    R.Top := FHeight - H + FSideOffset;
    R.Right := FWidth;
    R.Bottom := H + R.Top;
    Sub_005F81FC(rci, R, FMatSideBottom, FSideBottomTexOffset, 0);
    FMatSideBottom.Sub_004EFAFC(rci);

    { left-top corner }
    T := FMatCornerLT.Sub_004EFD50;
    if (T <> nil) and not T.Disabled then
    begin
      FMatCornerLT.Sub_004EF810(rci);
      W := FMatCornerLT.Sub_004EFD68;
      H := FMatCornerLT.Sub_004EFDA4;
      R.Left := -FCornerOffset;
      R.Top := -FCornerOffset;
      R.Right := W + R.Left;
      R.Bottom := H + R.Top;
      Sub_005F81FC(rci, R, FMatCornerLT, 0, 0);
      FMatCornerLT.Sub_004EFAFC(rci);
    end;

    { right-top corner }
    T := FMatCornerRT.Sub_004EFD50;
    if (T <> nil) and not T.Disabled then
    begin
      FMatCornerRT.Sub_004EF810(rci);
      W := FMatCornerRT.Sub_004EFD68;
      H := FMatCornerRT.Sub_004EFDA4;
      R.Left := FWidth - W + FCornerOffset;
      R.Top := -FCornerOffset;
      R.Right := W + R.Left;
      R.Bottom := H + R.Top;
      Sub_005F81FC(rci, R, FMatCornerRT, 0, 0);
      FMatCornerRT.Sub_004EFAFC(rci);
    end;

    { right-bottom corner (the game applies the material a second time instead of unapplying it) }
    T := FMatCornerRB.Sub_004EFD50;
    if (T <> nil) and not T.Disabled then
    begin
      FMatCornerRB.Sub_004EF810(rci);
      W := FMatCornerRB.Sub_004EFD68;
      H := FMatCornerRB.Sub_004EFDA4;
      R.Left := FWidth - W + FCornerOffset;
      R.Top := FHeight - H + FCornerOffset;
      R.Right := W + R.Left;
      R.Bottom := H + R.Top;
      Sub_005F81FC(rci, R, FMatCornerRB, 0, 0);
      FMatCornerRB.Sub_004EF810(rci);
    end;

    { left-bottom corner (same as above) }
    T := FMatCornerLB.Sub_004EFD50;
    if (T <> nil) and not T.Disabled then
    begin
      FMatCornerLB.Sub_004EF810(rci);
      W := FMatCornerLB.Sub_004EFD68;
      H := FMatCornerLB.Sub_004EFDA4;
      R.Left := -FCornerOffset;
      R.Top := FHeight - H + FCornerOffset;
      R.Right := W + R.Left;
      R.Bottom := H + R.Top;
      Sub_005F81FC(rci, R, FMatCornerLB, 0, 0);
      FMatCornerLB.Sub_004EF810(rci);
    end;
  end;
end;

procedure TXGuiBackground.Sub_005F81FC(var rci: TRenderContextInfo; R: TRect; Mat: TOSWMaterial; S, T: Single);
var
  Tex: TOSWTexture;
  W, H: Integer;
  C: TVector;
begin
  if (R.Right = R.Left) or (R.Bottom = R.Top) then Exit;
  Tex := Mat.Sub_004EFD50;
  if (Tex = nil) or Tex.Disabled then
  begin
    W := R.Right - R.Left;
    H := R.Bottom - R.Top;
  end
  else
  begin
    W := Mat.Sub_004EFD68;
    H := Mat.Sub_004EFDA4;
  end;
  if W < 1 then W := 1;
  if H < 1 then H := 1;
  if 1.0 - G008F4BD4 > FAbsoluteBlend then
  begin
    TOSWStateCache(rci.GLStates).Sub_0088F0F0(2);
    TOSWStateCache(rci.GLStates).Sub_0088F0F0(0);
    TOSWStateCache(rci.GLStates).Sub_0088FB78(6, 7);
    TOSWStateCache(rci.GLStates).Sub_0088FC8C($408, $1602);
    if FUseColor then
      C := FColor
    else if Mat.LibMaterial <> nil then
      C := Mat.LibMaterial.Material.FrontProperties.Diffuse.Color
    else
      C := Mat.FrontProperties.Diffuse.Color;
    C[3] := C[3] * FAbsoluteBlend;
    glColor4fv(@C);
  end;
  glBegin(GL_QUADS);
  glTexCoord2f(S, T);
  glVertex2f(R.Left, -R.Top);
  glTexCoord2f(S, T - (R.Bottom - R.Top) / H);
  glVertex2f(R.Left, -R.Bottom);
  glTexCoord2f(S + (R.Right - R.Left) / W, T - (R.Bottom - R.Top) / H);
  glVertex2f(R.Right, -R.Bottom);
  glTexCoord2f(S + (R.Right - R.Left) / W, T);
  glVertex2f(R.Right, -R.Top);
  glEnd;
end;


initialization
  { 0x5F84A4: register the class with the GUI class registry of OSWGui }
  Sub_00867F3C(TXGuiBackground);

end.
