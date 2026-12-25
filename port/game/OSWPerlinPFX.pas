unit OSWPerlinPFX;
{$I oc3.inc}

{ The sprite particle manager whose sprite texture is a round Perlin noise blob (native unit OSWPerlinPFX), with its
  parser-struct load/save (Sub_0050C7BC / Sub_0050CF2C, used by XParticleFX). Written from the disassembly of
  decomp/game-g/cossacks.exe, checked against this repository's decomp/ recovery. }

interface

uses
  Classes, SysUtils, Math, OSWVectorTypes, OSWMisc, OSWGeometry, OSWTexture, OSWGraphics, OSWSerializer,
  OSWParticleFX, OSWPerlinNoise;

type
  { native VMT 0x50BBE8 }
  TOSWPerlinPFXManager = class(TOSWBaseSpritePFXManager)
  private
    FTexMapSize: Integer;                        { 108 }
    FNoiseSeed: Integer;                         { 10C }
    FNoiseScale: Integer;                        { 110 }
    FNoiseAmplitude: Integer;                    { 114 }
    FSmoothness: Single;                         { 118 }
    FBrightness: Single;                         { 11C }
    FGamma: Single;                              { 120 }
    FPointLightImage: Boolean;                   { 124 }
    function GetFA0: Boolean;
    procedure SetFA0(Value: Boolean);
    function GetFA4: Single;
    procedure SetFA4(Value: Single);
  protected
    procedure PrepareImage(Bmp32: TOSWBitmap32; var TexFormat: Integer); override;          { slot 21, 0x50C66C }
    procedure Sub_0050C26C(Bmp32: TOSWBitmap32; var TexFormat: Integer);                    { point light image }
  public
    constructor Create(AOwner: TComponent); override;                                       { 0x50BEA0 }
    destructor Destroy; override;                                                           { 0x50BF2C }
    procedure Assign(Source: TPersistent); override;                                        { 0x50BF54 }
    procedure SetTexMapSize(const Val: Integer);                                            { 0x50C0E4 }
    procedure SetNoiseSeed(const Val: Integer);                                             { 0x50C124 }
    procedure SetNoiseScale(const Val: Integer);                                            { 0x50C140 }
    procedure SetNoiseAmplitude(const Val: Integer);                                        { 0x50C15C }
    procedure SetSmoothness(const Val: Single);                                             { 0x50C19C }
    procedure SetBrightness(const Val: Single);                                             { 0x50C1D8 }
    procedure SetGamma(const Val: Single);                                                  { 0x50C214 }
    procedure SetPointLightImage(const Val: Boolean);                                       { 0x50C250 }
    function Sub_0050C7BC(Node: TOSWParserStruct): Boolean;                                 { load from a struct }
    function Sub_0050CF2C(Node: TOSWParserStruct): Boolean;                                 { save to a struct }
    { PORT: the native fields +A0 (MixLSDiff0) and +A4 (MixLSDiff0Factor) under the names XDScriptBehaviour uses }
    property FA0: Boolean read GetFA0 write SetFA0;
    property FA4: Single read GetFA4 write SetFA4;
  published
    property TexMapSize: Integer read FTexMapSize write SetTexMapSize default 6;
    property NoiseSeed: Integer read FNoiseSeed write SetNoiseSeed default 0;
    property NoiseScale: Integer read FNoiseScale write SetNoiseScale default 100;
    property NoiseAmplitude: Integer read FNoiseAmplitude write SetNoiseAmplitude default 50;
    property Smoothness: Single read FSmoothness write SetSmoothness;
    property Brightness: Single read FBrightness write SetBrightness;
    property Gamma: Single read FGamma write SetGamma;
    property PointLightImage: Boolean read FPointLightImage write SetPointLightImage default False;
  published
    property ColorMode default scmInner;
    property SpritesPerTexture default sptFour;
    property ParticleSize;
    property ColorInner;
    property ColorOuter;
    property LifeColors;
  end;

implementation

constructor TOSWPerlinPFXManager.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FTexMapSize := 6;
  FNoiseScale := 100;
  FNoiseAmplitude := 50;
  FSmoothness := 1.0;
  FBrightness := 1.0;
  FGamma := 1.0;
  SpritesPerTexture := sptFour;
  ColorMode := scmInner;
  FPointLightImage := False;
end;

destructor TOSWPerlinPFXManager.Destroy;
begin
  inherited Destroy;
end;

function TOSWPerlinPFXManager.GetFA0: Boolean;
begin
  Result := UseLightColor;
end;

procedure TOSWPerlinPFXManager.SetFA0(Value: Boolean);
begin
  UseLightColor := Value;
end;

function TOSWPerlinPFXManager.GetFA4: Single;
begin
  Result := LightColorRatio;
end;

procedure TOSWPerlinPFXManager.SetFA4(Value: Single);
begin
  LightColorRatio := Value;
end;

procedure TOSWPerlinPFXManager.Assign(Source: TPersistent);
var
  S: TOSWPerlinPFXManager;
begin
  if Source is TOSWPerlinPFXManager then
  begin
    S := TOSWPerlinPFXManager(Source);
    SetTexMapSize(S.FTexMapSize);
    SetNoiseSeed(S.FNoiseSeed);
    SetNoiseScale(S.FNoiseScale);
    SetNoiseAmplitude(S.FNoiseAmplitude);
    SetSmoothness(S.FSmoothness);
    SetBrightness(S.FBrightness);
    SetGamma(S.FGamma);
    AspectRatio := S.AspectRatio;
    Rotation := S.Rotation;
    ShareSprites := S.ShareSprites;
    ShareMaterialLibrary := S.ShareMaterialLibrary;
    ShareLibMaterialName := S.ShareLibMaterialName;
    ShareLibMaterial := S.ShareLibMaterial;
    SpritesPerTexture := S.SpritesPerTexture;
    ColorMode := S.ColorMode;
    LifeColors := S.LifeColors;
    ColorInner := S.ColorInner;
    ColorOuter := S.ColorOuter;
    ParticleSize := S.ParticleSize;
    UseLightColor := S.UseLightColor;
    LightColorRatio := S.LightColorRatio;
    Acceleration := S.Acceleration;
    Friction := S.Friction;
    BlendingMode := S.BlendingMode;
    Renderer := S.Renderer;
    Particles := S.Particles;
    OnCreateParticle := S.OnCreateParticle;
    ManagerName := S.ManagerName;
    ZTest := S.ZTest;
    ZSort := S.ZSort;
    SetPointLightImage(S.FPointLightImage);
    NoFog := S.NoFog;
  end;
end;

procedure TOSWPerlinPFXManager.SetTexMapSize(const Val: Integer);
begin
  if Val <> FTexMapSize then
  begin
    FTexMapSize := Val;
    if FTexMapSize < 3 then FTexMapSize := 3;
    if FTexMapSize > 9 then FTexMapSize := 9;
    Sub_00890854(Self);
  end;
end;

procedure TOSWPerlinPFXManager.SetNoiseSeed(const Val: Integer);
begin
  if Val <> FNoiseSeed then
  begin
    FNoiseSeed := Val;
    Sub_00890854(Self);
  end;
end;

procedure TOSWPerlinPFXManager.SetNoiseScale(const Val: Integer);
begin
  if Val <> FNoiseScale then
  begin
    FNoiseScale := Val;
    Sub_00890854(Self);
  end;
end;

procedure TOSWPerlinPFXManager.SetNoiseAmplitude(const Val: Integer);
begin
  if Val <> FNoiseAmplitude then
  begin
    FNoiseAmplitude := Val;
    if FNoiseAmplitude < 0 then FNoiseAmplitude := 0;
    if FNoiseAmplitude > 100 then FNoiseAmplitude := 100;
    Sub_00890854(Self);
  end;
end;

procedure TOSWPerlinPFXManager.SetSmoothness(const Val: Single);
begin
  if FSmoothness <> Val then
  begin
    FSmoothness := Sub_004A6E64(Val, 1E-3, 1E3);
    Sub_00890854(Self);
  end;
end;

procedure TOSWPerlinPFXManager.SetBrightness(const Val: Single);
begin
  if FBrightness <> Val then
  begin
    FBrightness := Sub_004A6E64(Val, 1E-3, 1E3);
    Sub_00890854(Self);
  end;
end;

procedure TOSWPerlinPFXManager.SetGamma(const Val: Single);
begin
  if FGamma <> Val then
  begin
    FGamma := Sub_004A6E64(Val, 0.1, 10);
    Sub_00890854(Self);
  end;
end;

procedure TOSWPerlinPFXManager.SetPointLightImage(const Val: Boolean);
begin
  if Val <> FPointLightImage then
  begin
    FPointLightImage := Val;
    Sub_00890854(Self);
  end;
end;

procedure TOSWPerlinPFXManager.Sub_0050C26C(Bmp32: TOSWBitmap32; var TexFormat: Integer);
var
  S, H, X, Y, C: Integer;
  R, DY, D: Single;
  R1, R2: POSWPixel32Array;
  V: LongWord;
begin
  S := 1 shl FTexMapSize;
  Bmp32.Sub_004C26F8(S);
  Bmp32.Sub_004C272C(S);
  TexFormat := $190A;   { GL_LUMINANCE_ALPHA }
  H := S div 2;
  R := 1 / H;
  for Y := 0 to H - 1 do
  begin
    DY := Sqr((Y + 0.5 - H) * R);
    R1 := Bmp32.Sub_004C2750(Y);
    R2 := Bmp32.Sub_004C2750(S - 1 - Y);
    for X := 0 to H - 1 do
    begin
      D := Sqr((X + 0.5 - H) * R) + DY;
      if D < 1 then
      begin
        C := Sub_004A698C((1 - Sqrt(D)) * 256);
        V := LongWord(C) + (LongWord(C) shl 8) + (LongWord(C) shl 16) + (LongWord(C) shl 24);
      end
      else
        V := 0;
      PLongWord(@R1^[X])^ := V;
      PLongWord(@R2^[X])^ := V;
      PLongWord(@R1^[S - 1 - X])^ := V;
      PLongWord(@R2^[S - 1 - X])^ := V;
    end;
  end;
end;

procedure TOSWPerlinPFXManager.PrepareImage(Bmp32: TOSWBitmap32; var TexFormat: Integer);
var
  Noise: TOSWPerlin3DNoise;
  B: Integer;

  { 0x50C3DC: one noise blob of S x S pixels at (X, Y) }
  procedure PrepareSubImage(X, Y, S: Integer; Noise: TOSWPerlin3DNoise);
  var
    HalfS, I, J, C: Integer;
    HalfInverse, Scale, Amp, Base, DY, D, F, A, InvGamma: Single;
    DoGamma: Boolean;
    Row: POSWPixel32Array;
    P: PByteArray;
  begin
    HalfS := Integer(LongWord(S) shr 1);
    HalfInverse := 1 / HalfS;
    Scale := FNoiseScale * 0.05 * HalfInverse;
    Amp := FNoiseAmplitude * 0.01;
    Base := 1 - Amp * 0.5;
    if 0.1 > FGamma then
      InvGamma := 10
    else
      InvGamma := 1 / FGamma;
    DoGamma := (FGamma <> 1) or (FBrightness <> 1);
    for J := 0 to S - 1 do
    begin
      DY := Sqr((J + 0.5 - HalfS) * HalfInverse);
      Row := Bmp32.Sub_004C2750(J + Y);
      for I := 0 to S - 1 do
      begin
        D := Sqr((I + 0.5 - HalfS) * HalfInverse) + DY;
        if D < 1 then
        begin
          F := Noise.Sub_0050BA58(I * Scale, J * Scale) * Amp + Base;
          if DoGamma then
            F := Sub_004A6E64(Sub_004A6410(F, InvGamma) * FBrightness, 0, 1);
          A := Sub_004A6410(1 - Sqrt(D), FSmoothness);
          C := Sub_004A698C(F * 255);
          if C > 255 then C := 255;
          P := PByteArray(@Row^[X + I]);
          P^[0] := Byte(C);
          P^[1] := Byte(C);
          P^[2] := Byte(C);
          P^[3] := Byte(Sub_004A698C(A * 255));
        end
        else
          PLongWord(@Row^[X + I])^ := 0;
      end;
    end;
  end;

begin
  if FPointLightImage then
  begin
    Sub_0050C26C(Bmp32, TexFormat);
    Exit;
  end;
  B := 1 shl FTexMapSize;
  Bmp32.Sub_004C26F8(B);
  Bmp32.Sub_004C272C(B);
  TexFormat := $190A;   { GL_LUMINANCE_ALPHA }
  Noise := TOSWPerlin3DNoise.Create(FNoiseSeed);
  try
    case SpritesPerTexture of
      sptOne:
        PrepareSubImage(0, 0, B, Noise);
      sptFour:
        begin
          B := B div 2;
          PrepareSubImage(0, 0, B, Noise);
          Noise.Sub_0050B918(FNoiseSeed + 1);
          PrepareSubImage(B, 0, B, Noise);
          Noise.Sub_0050B918(FNoiseSeed + 2);
          PrepareSubImage(0, B, B, Noise);
          Noise.Sub_0050B918(FNoiseSeed + 3);
          PrepareSubImage(B, B, B, Noise);
        end;
    end;
  finally
    Noise.Free;
  end;
end;

function TOSWPerlinPFXManager.Sub_0050C7BC(Node: TOSWParserStruct): Boolean;
var
  S: AnsiString;
  F: Single;
  I: Integer;
  B: Boolean;
  Lst, Item: TOSWParserStruct;
  O: TPFXLifeColor;
  V: TVector;
begin
  Result := False;
  if Node <> nil then
  begin
    I := FTexMapSize; Node.Sub_00895E58(I, 'TexMapSize'); SetTexMapSize(I);
    F := FSmoothness; Node.Sub_00895F10(F, 'Smoothness'); SetSmoothness(F);
    F := FBrightness; Node.Sub_00895F10(F, 'Brightness'); SetBrightness(F);
    F := FGamma; Node.Sub_00895F10(F, 'Gamma'); SetGamma(F);
    I := FNoiseSeed; Node.Sub_00895E58(I, 'NoiseSeed'); SetNoiseSeed(I);
    I := FNoiseScale; Node.Sub_00895E58(I, 'NoiseScale'); SetNoiseScale(I);
    I := FNoiseAmplitude; Node.Sub_00895E58(I, 'NoiseAmplitude'); SetNoiseAmplitude(I);
    S := G008FAF7C[ColorMode]; Node.Sub_00895F6C(S, 'ColorMode');
    ColorMode := TSpriteColorMode(Byte(Sub_00895358(G008FAF7C, S, Ord(ColorMode))));
    S := G008FAF8C[SpritesPerTexture]; Node.Sub_00895F6C(S, 'SpritesPerTexture');
    SpritesPerTexture := TSpritesPerTexture(Byte(Sub_00895358(G008FAF8C, S, Ord(SpritesPerTexture))));
    F := ParticleSize; Node.Sub_00895F10(F, 'ParticleSize'); ParticleSize := F;
    V := ColorInner.FColor; Node.Sub_0089667C(V, 'ColorInner', 4); ColorInner.Sub_004E9A90(V);
    V := ColorOuter.FColor; Node.Sub_0089667C(V, 'ColorOuter', 4); ColorOuter.Sub_004E9A90(V);
    Lst := Node.Sub_008959F8('LifeColors');
    for I := 0 to Lst.Sub_008959B0 - 1 do
    begin
      Item := Lst.Sub_00895D5C(I);
      O := LifeColors.Add;
      if Item.Sub_00895F10(F, 'LifeTime') then O.LifeTime := F;
      if Item.Sub_00895F10(F, 'RotateAngle') then O.RotateAngle := F;
      if Item.Sub_00895F10(F, 'SizeScale') then O.SizeScale := F;
      V := O.ColorInner.FColor; Item.Sub_0089667C(V, 'ColorInner', 4); O.ColorInner.Sub_004E9A90(V);
      V := O.ColorOuter.FColor; Item.Sub_0089667C(V, 'ColorOuter', 4); O.ColorOuter.Sub_004E9A90(V);
    end;
    F := AspectRatio; Node.Sub_00895F10(F, 'AspectRatio'); AspectRatio := F;
    F := Rotation; Node.Sub_00895F10(F, 'Rotation'); Rotation := F;
    F := Friction; Node.Sub_00895F10(F, 'Friction'); Friction := F;
    S := cOSWBlendingModeNames[BlendingMode]; Node.Sub_00895F6C(S, 'BlendingMode');
    BlendingMode := TBlendingMode(Byte(Sub_00895358(cOSWBlendingModeNames, S, Ord(BlendingMode))));
    V := Acceleration.FCoords; Node.Sub_00896550(V, 'Acceleration', 3); Acceleration.Sub_00890CD0(V);
    S := ShareLibMaterialName; Node.Sub_00895F6C(S, 'ShareLibMaterialName'); ShareLibMaterialName := S;
    B := UseLightColor; Node.Sub_00895DFC(B, 'MixLSDiff0'); UseLightColor := B;
    F := LightColorRatio; Node.Sub_00895F10(F, 'MixLSDiff0Factor'); LightColorRatio := F;
    B := ZTest; Node.Sub_00895DFC(B, 'ZTest'); ZTest := B;
    B := ZSort; Node.Sub_00895DFC(B, 'ZSort'); ZSort := B;
    B := FPointLightImage; Node.Sub_00895DFC(B, 'PointLightImage'); SetPointLightImage(B);
    B := NoFog; Node.Sub_00895DFC(B, 'NoFog'); NoFog := B;
    Result := True;
  end;
end;

function TOSWPerlinPFXManager.Sub_0050CF2C(Node: TOSWParserStruct): Boolean;
var
  S: AnsiString;
  F: Single;
  I: Integer;
  B: Boolean;
  Lst, Child: TOSWParserStruct;
  V: TVector;
begin
  Result := False;
  if Node <> nil then
  begin
    I := FTexMapSize; Node.Sub_00895E58(I, 'TexMapSize');
    F := FSmoothness; Node.Sub_00895F10(F, 'Smoothness');
    F := FBrightness; Node.Sub_00895F10(F, 'Brightness');
    F := FGamma; Node.Sub_00895F10(F, 'Gamma');
    I := FNoiseSeed; Node.Sub_00895E58(I, 'NoiseSeed');
    I := FNoiseScale; Node.Sub_00895E58(I, 'NoiseScale');
    I := FNoiseAmplitude; Node.Sub_00895E58(I, 'NoiseAmplitude');
    S := G008FAF7C[ColorMode]; Node.Sub_00895F6C(S, 'ColorMode');
    S := G008FAF8C[SpritesPerTexture]; Node.Sub_00895F6C(S, 'SpritesPerTexture');
    F := ParticleSize; Node.Sub_00895F10(F, 'ParticleSize');
    V := ColorInner.FColor; Node.Sub_0089667C(V, 'ColorInner', 4);
    V := ColorOuter.FColor; Node.Sub_0089667C(V, 'ColorOuter', 4);
    Lst := Node.Sub_00895430('LifeColors');
    for I := 0 to LifeColors.Count - 1 do
    begin
      Child := Lst.Sub_00895430(IntToStr(I));
      F := LifeColors[I].LifeTime; Child.Sub_00895F10(F, 'LifeTime');
      F := LifeColors[I].RotateAngle; Child.Sub_00895F10(F, 'RotateAngle');
      F := LifeColors[I].SizeScale; Child.Sub_00895F10(F, 'SizeScale');
      V := LifeColors[I].ColorInner.FColor; Child.Sub_0089667C(V, 'ColorInner', 4);
      V := LifeColors[I].ColorOuter.FColor; Child.Sub_0089667C(V, 'ColorOuter', 4);
    end;
    F := AspectRatio; Node.Sub_00895F10(F, 'AspectRatio');
    F := Rotation; Node.Sub_00895F10(F, 'Rotation');
    F := Friction; Node.Sub_00895F10(F, 'Friction');
    S := cOSWBlendingModeNames[BlendingMode]; Node.Sub_00895F6C(S, 'BlendingMode');
    V := Acceleration.FCoords; Node.Sub_00896550(V, 'Acceleration', 3);
    S := ShareLibMaterialName; Node.Sub_00895F6C(S, 'ShareLibMaterialName');
    B := UseLightColor; Node.Sub_00895DFC(B, 'MixLSDiff0');
    F := LightColorRatio; Node.Sub_00895F10(F, 'MixLSDiff0Factor');
    B := ZTest; Node.Sub_00895DFC(B, 'ZTest');
    B := ZSort; Node.Sub_00895DFC(B, 'ZSort');
    B := FPointLightImage; Node.Sub_00895DFC(B, 'PointLightImage');
    B := NoFog; Node.Sub_00895DFC(B, 'NoFog');
    Result := True;
  end;
end;

end.
