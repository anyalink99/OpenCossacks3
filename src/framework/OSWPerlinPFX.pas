unit OSWPerlinPFX;

interface

uses OSWTexture, OSWParticleFX, Classes, OSWSerializer, OSWGraphics;

type

  TOSWPerlinPFXManager = class(TOSWBaseSpritePFXManager) // @size $128
  public
    procedure SetPointLightImage(const Value: Boolean); // @addr $50C250
  public
    FTexMapSize: Integer; // @offset $108
    FNoiseSeed: Integer; // @offset $10C
    FNoiseScale: Integer; // @offset $110
    FNoiseAmplitude: Integer; // @offset $114
    FSmoothness: Single; // @offset $118
    FBrightness: Single; // @offset $11C
    FGamma: Single; // @offset $120
    FPointLightImage: Boolean; // @offset $124
    procedure SetTexMapSize(const Value: Integer); // @addr $50C0E4
    procedure SetNoiseSeed(const Value: Integer); // @addr $50C124
    procedure SetNoiseScale(const Value: Integer); // @addr $50C140
    procedure SetNoiseAmplitude(const Value: Integer); // @addr $50C15C
    procedure SetSmoothness(Value: Single); // @addr $50C19C
    procedure SetBrightness(Value: Single); // @addr $50C1D8
    procedure SetGamma(Value: Single); // @addr $50C214
    function LoadFromStruct(const Node: TOSWParserStruct): Boolean; // @addr $50C7BC
    function SaveToStruct(Node: TOSWParserStruct): Boolean; // @addr $50CF2C
    constructor Create(AOwner: TComponent); override; // @addr $50BEA0 @slot $2C
    destructor Destroy; override; // @addr $50BF2C
    procedure Assign(Source: TPersistent); override; // @addr $50BF54 @slot $08
    procedure PreparePointLightImage(Bitmap: TOSWBitmap32; var Format: Integer); // @addr $50C26C
    procedure PrepareImage(Bitmap: TOSWBitmap32; var Format: Integer); override; // @addr $50C66C @slot $54
  published
    property TexMapSize: Integer read FTexMapSize write SetTexMapSize default 6;
    property Smoothness: Single read FSmoothness write SetSmoothness;
    property Brightness: Single read FBrightness write SetBrightness;
    property Gamma: Single read FGamma write SetGamma;
    property NoiseSeed: Integer read FNoiseSeed write SetNoiseSeed default 0;
    property NoiseScale: Integer read FNoiseScale write SetNoiseScale default 100;
    property NoiseAmplitude: Integer read FNoiseAmplitude write SetNoiseAmplitude default 50;
    property PointLightImage: Boolean read FPointLightImage write SetPointLightImage default False;
    property ColorMode default scmInner;
    property SpritesPerTexture default sptFour;
    property ParticleSize;
    property ColorInner: TOSWColor read FColorInner write SetColorInner;
    property ColorOuter: TOSWColor read FColorOuter write SetColorOuter;
    property LifeColors;
  end;

implementation

uses OSWGeometry, OSWPerlinNoise, SysUtils;

{ @routine $50BEA0 TOSWPerlinPFXManager_Create }
constructor TOSWPerlinPFXManager.Create(AOwner: TComponent);
begin
  inherited;
  FTexMapSize := 6;
  FNoiseScale := 100;
  FNoiseAmplitude := 50;
  FSmoothness := 1;
  FBrightness := 1;
  FGamma := 1;
  SetSpritesPerTexture(sptFour);
  SetColorMode(scmInner);
  FPointLightImage := False;
end;
{ @end $50BEA0 }

{ @routine $50BF2C TOSWPerlinPFXManager_Destroy }
destructor TOSWPerlinPFXManager.Destroy;
begin
  inherited Destroy;
end;
{ @end $50BF2C }

{ @routine $50BF54 TOSWPerlinPFXManager_Assign }
procedure TOSWPerlinPFXManager.Assign(Source: TPersistent);
begin
  if Source is TOSWPerlinPFXManager then
    with TOSWPerlinPFXManager(Source) do
    begin
      Self.SetTexMapSize(FTexMapSize);
      Self.SetNoiseSeed(FNoiseSeed);
      Self.SetNoiseScale(FNoiseScale);
      Self.SetNoiseAmplitude(FNoiseAmplitude);
      Self.SetSmoothness(FSmoothness);
      Self.SetBrightness(FBrightness);
      Self.SetGamma(FGamma);
      Self.SetAspectRatio(FAspectRatio);
      Self.SetRotation(FRotation);
      Self.FShareSprites := FShareSprites;
      Self.SetShareMaterialLibrary(FMaterialLibrary);
      Self.SetShareLibMaterialName(FShareLibMaterialName);
      Self.SetShareLibMaterial(FShareLibMaterial);
      Self.SetSpritesPerTexture(FSpritesPerTexture);
      Self.SetColorMode(FColorMode);
      Self.SetLifeColors(LifeColors);
      Self.SetColorInner(FColorInner);
      Self.SetColorOuter(FColorOuter);
      Self.FParticleSize := FParticleSize;
      Self.FMixLSDiff0 := FMixLSDiff0;
      Self.FMixLSDiff0Factor := FMixLSDiff0Factor;
      Self.SetAcceleration(FAcceleration);
      Self.FFriction := FFriction;
      Self.FBlendingMode := FBlendingMode;
      Self.SetRenderer(FRenderer);
      Self.SetParticles(FParticles);
      Self.FOnCreateParticle := FOnCreateParticle;
      Self.LibManagerName := LibManagerName;
      Self.FZTest := FZTest;
      Self.FZSort := FZSort;
      Self.SetPointLightImage(FPointLightImage);
      Self.FNoFog := FNoFog;
    end;
end;
{ @end $50BF54 }

{ @routine $50C0E4 TOSWPerlinPFXManager_SetTexMapSize }
procedure TOSWPerlinPFXManager.SetTexMapSize(const Value: Integer);
begin
  if Value <> FTexMapSize then
  begin
    FTexMapSize := Value;
    if FTexMapSize < 3 then FTexMapSize := 3;
    if FTexMapSize > 9 then FTexMapSize := 9;
    NotifyChange(Self);
  end;
end;
{ @end $50C0E4 }

{ @routine $50C124 TOSWPerlinPFXManager_SetNoiseSeed }
procedure TOSWPerlinPFXManager.SetNoiseSeed(const Value: Integer);
begin
  if Value <> FNoiseSeed then
  begin
    FNoiseSeed := Value;
    NotifyChange(Self);
  end;
end;
{ @end $50C124 }

{ @routine $50C140 TOSWPerlinPFXManager_SetNoiseScale }
procedure TOSWPerlinPFXManager.SetNoiseScale(const Value: Integer);
begin
  if Value <> FNoiseScale then
  begin
    FNoiseScale := Value;
    NotifyChange(Self);
  end;
end;
{ @end $50C140 }

{ @routine $50C15C TOSWPerlinPFXManager_SetNoiseAmplitude }
procedure TOSWPerlinPFXManager.SetNoiseAmplitude(const Value: Integer);
begin
  if Value <> FNoiseAmplitude then
  begin
    FNoiseAmplitude := Value;
    if FNoiseAmplitude < 0 then FNoiseAmplitude := 0;
    if FNoiseAmplitude > 100 then FNoiseAmplitude := 100;
    NotifyChange(Self);
  end;
end;
{ @end $50C15C }

{ @routine $50C19C TOSWPerlinPFXManager_SetSmoothness }
procedure TOSWPerlinPFXManager.SetSmoothness(Value: Single);
begin
  if FSmoothness <> Value then
  begin
    FSmoothness := ClampValue(Value, 0.001, 1000);
    NotifyChange(Self);
  end;
end;
{ @end $50C19C }

{ @routine $50C1D8 TOSWPerlinPFXManager_SetBrightness }
procedure TOSWPerlinPFXManager.SetBrightness(Value: Single);
begin
  if FBrightness <> Value then
  begin
    FBrightness := ClampValue(Value, 0.001, 1000);
    NotifyChange(Self);
  end;
end;
{ @end $50C1D8 }

{ @routine $50C214 TOSWPerlinPFXManager_SetGamma }
procedure TOSWPerlinPFXManager.SetGamma(Value: Single);
begin
  if FGamma <> Value then
  begin
    FGamma := ClampValue(Value, 0.1, 10);
    NotifyChange(Self);
  end;
end;
{ @end $50C214 }

{ @routine $50C250 TOSWPerlinPFXManager_SetPointLightImage }
procedure TOSWPerlinPFXManager.SetPointLightImage(const Value: Boolean);
begin
  if Value <> FPointLightImage then
  begin
    FPointLightImage := Value;
    NotifyChange(Self);
  end;
end;
{ @end $50C250 }

{ @routine $50C26C TOSWPerlinPFXManager_PreparePointLightImage }
procedure TOSWPerlinPFXManager.PreparePointLightImage(Bitmap: TOSWBitmap32; var Format: Integer);
var
  Size, X, Y, HalfSize: Integer;
  InvHalf, Distance, YSquared: Single;
  Top, Bottom: POSWPixel32Array;
  Pixel: Integer;
begin
  Size := 1 shl FTexMapSize;
  Bitmap.SetWidth(Size);
  Bitmap.SetHeight(Size);
  Format := $190A;
  HalfSize := Size div 2;
  InvHalf := 1 / HalfSize;
  for Y := 0 to HalfSize - 1 do
  begin
    YSquared := Sqr((Y + 0.5 - HalfSize) * InvHalf);
    Top := Bitmap.ScanLine[Y];
    Bottom := Bitmap.ScanLine[Size - 1 - Y];
    for X := 0 to HalfSize - 1 do
    begin
      Distance := Sqr((X + 0.5 - HalfSize) * InvHalf) + YSquared;
      if Distance < 1 then
      begin
        Pixel := OSWGeometry.Trunc((1 - Sqrt(Distance)) * 256);
        Pixel := Pixel + (Pixel shl 8) + (Pixel shl 16) + (Pixel shl 24);
      end
      else
        Pixel := 0;
      PInteger(@Top^[X])^ := Pixel;
      PInteger(@Bottom^[X])^ := Pixel;
      PInteger(@Top^[Size - 1 - X])^ := Pixel;
      PInteger(@Bottom^[Size - 1 - X])^ := Pixel;
    end;
  end;
end;
{ @end $50C26C }

{ @routine $50C66C TOSWPerlinPFXManager_PrepareImage }
procedure TOSWPerlinPFXManager.PrepareImage(Bitmap: TOSWBitmap32; var Format: Integer);

  // @nested $50C3DC PrepareSubImage
  procedure PrepareSubImage(DX, DY, Size: Integer; Noise: TOSWPerlin3DNoise); // @addr $50C3DC
  var
    HalfSize, X, Y, Shade: Integer;
    InvHalf, Distance, YSquared, NoiseScale, NoiseBase, NoiseAmplitude, Intensity, Alpha: Single;
    InvGamma: Single;
    ScanLine: POSWPixel32Array;
    CorrectIntensity: Boolean;
  begin
    HalfSize := Size shr 1;
    InvHalf := 1 / HalfSize;
    NoiseScale := FNoiseScale * 0.05 * InvHalf;
    NoiseAmplitude := FNoiseAmplitude * 0.01;
    NoiseBase := 1 - NoiseAmplitude * 0.5;

    if FGamma < 0.1 then
      InvGamma := 10
    else
      InvGamma := 1 / FGamma;
    CorrectIntensity := (FGamma <> 1) or (FBrightness <> 1);

    for Y := 0 to Size - 1 do
    begin
      YSquared := Sqr((Y + 0.5 - HalfSize) * InvHalf);
      ScanLine := Bitmap.ScanLine[Y + DY];
      for X := 0 to Size - 1 do
      begin
        Distance := Sqr((X + 0.5 - HalfSize) * InvHalf) + YSquared;
        if Distance < 1 then
        begin
          Intensity := NoiseBase + NoiseAmplitude * Noise.Noise(X * NoiseScale, Y * NoiseScale);
          if CorrectIntensity then
            Intensity := ClampValue(OSWGeometry.Power(Intensity, InvGamma) * FBrightness, 0, 1);
          Alpha := OSWGeometry.Power(1 - Sqrt(Distance), FSmoothness);
          Shade := OSWGeometry.Trunc(Intensity * 255);
          if Shade > 255 then Shade := 255;
          with ScanLine^[X + DX] do
          begin
            R := Shade;
            G := Shade;
            B := Shade;
            A := OSWGeometry.Trunc(Alpha * 255);
          end;
        end
        else
          PInteger(@ScanLine^[X + DX])^ := 0;
      end;
    end;
  end;

var
  Size, HalfSize: Integer;
  Noise: TOSWPerlin3DNoise;
begin
  if FPointLightImage then
    PreparePointLightImage(Bitmap, Format)
  else
  begin
    Size := 1 shl FTexMapSize;
    Bitmap.SetWidth(Size);
    Bitmap.SetHeight(Size);
    Format := $190A;
    Noise := TOSWPerlin3DNoise.Create(FNoiseSeed);
    try
      case FSpritesPerTexture of
        sptOne: PrepareSubImage(0, 0, Size, Noise);
        sptFour:
          begin
            HalfSize := Size div 2;
            PrepareSubImage(0, 0, HalfSize, Noise);
            Noise.Initialize(FNoiseSeed + 1);
            PrepareSubImage(HalfSize, 0, HalfSize, Noise);
            Noise.Initialize(FNoiseSeed + 2);
            PrepareSubImage(0, HalfSize, HalfSize, Noise);
            Noise.Initialize(FNoiseSeed + 3);
            PrepareSubImage(HalfSize, HalfSize, HalfSize, Noise);
          end;
      end;
    finally
      Noise.Free;
    end;
  end;
end;
{ @end $50C66C }

{ @routine $50C7BC TOSWPerlinPFXManager_LoadFromStruct }
function TOSWPerlinPFXManager.LoadFromStruct(const Node: TOSWParserStruct): Boolean;
var
  ModeName: AnsiString;
  Scalar: Single;
  Number: Integer;
  Vector: TVector;
  Flag: Boolean;
  ColorsNode, ColorNode: TOSWParserStruct;
  LifeColor: TPFXLifeColor;
begin
  Result := False;
  if not Assigned(Node) then Exit;
  Number := FTexMapSize;
  Node.DoAsInteger(Number, 'TexMapSize');
  SetTexMapSize(Number);
  Scalar := FSmoothness;
  Node.DoAsSingle(Scalar, 'Smoothness');
  SetSmoothness(Scalar);
  Scalar := FBrightness;
  Node.DoAsSingle(Scalar, 'Brightness');
  SetBrightness(Scalar);
  Scalar := FGamma;
  Node.DoAsSingle(Scalar, 'Gamma');
  SetGamma(Scalar);
  Number := FNoiseSeed;
  Node.DoAsInteger(Number, 'NoiseSeed');
  SetNoiseSeed(Number);
  Number := FNoiseScale;
  Node.DoAsInteger(Number, 'NoiseScale');
  SetNoiseScale(Number);
  Number := FNoiseAmplitude;
  Node.DoAsInteger(Number, 'NoiseAmplitude');
  SetNoiseAmplitude(Number);
  ModeName := cTSpriteColorMode[FColorMode];
  Node.DoAsString(ModeName, 'ColorMode');
  SetColorMode(TSpriteColorMode(GetEnumByName(cTSpriteColorMode, ModeName, Ord(FColorMode))));
  ModeName := cTSpritesPerTexture[FSpritesPerTexture];
  Node.DoAsString(ModeName, 'SpritesPerTexture');
  SetSpritesPerTexture(TSpritesPerTexture(GetEnumByName(cTSpritesPerTexture, ModeName, Ord(FSpritesPerTexture))));
  Scalar := FParticleSize;
  Node.DoAsSingle(Scalar, 'ParticleSize');
  FParticleSize := Scalar;
  Vector := FColorInner.Channels;
  Node.DoAsColor(Vector, 'ColorInner', 4);
  FColorInner.SetColorVector(Vector);
  Vector := FColorOuter.Channels;
  Node.DoAsColor(Vector, 'ColorOuter', 4);
  FColorOuter.SetColorVector(Vector);
  ColorsNode := Node.GetChild('LifeColors');
  for Number := 0 to ColorsNode.GetCount - 1 do
  begin
    ColorNode := ColorsNode.GetChildByIndex(Number);
    LifeColor := LifeColors.Add;
    if ColorNode.DoAsSingle(Scalar, 'LifeTime') then LifeColor.SetLifeTime(Scalar);
    if ColorNode.DoAsSingle(Scalar, 'RotateAngle') then LifeColor.SetRotateAngle(Scalar);
    if ColorNode.DoAsSingle(Scalar, 'SizeScale') then LifeColor.SetSizeScale(Scalar);
    Vector := LifeColor.FColorInner.Channels;
    ColorNode.DoAsColor(Vector, 'ColorInner', 4);
    LifeColor.FColorInner.SetColorVector(Vector);
    Vector := LifeColor.FColorOuter.Channels;
    ColorNode.DoAsColor(Vector, 'ColorOuter', 4);
    LifeColor.FColorOuter.SetColorVector(Vector);
  end;
  Scalar := FAspectRatio;
  Node.DoAsSingle(Scalar, 'AspectRatio');
  SetAspectRatio(Scalar);
  Scalar := FRotation;
  Node.DoAsSingle(Scalar, 'Rotation');
  SetRotation(Scalar);
  Scalar := FFriction;
  Node.DoAsSingle(Scalar, 'Friction');
  FFriction := Scalar;
  ModeName := cTBlendingMode[Ord(FBlendingMode)];
  Node.DoAsString(ModeName, 'BlendingMode');
  FBlendingMode := TBlendingMode(GetEnumByName(cTBlendingMode, ModeName, Ord(FBlendingMode)));
  Vector := FAcceleration.FCoords;
  Node.DoAsVector(Vector, 'Acceleration', 3);
  FAcceleration.SetAsVector(Vector);
  ModeName := FShareLibMaterialName;
  Node.DoAsString(ModeName, 'ShareLibMaterialName');
  SetShareLibMaterialName(ModeName);
  Flag := FMixLSDiff0;
  Node.DoAsBoolean(Flag, 'MixLSDiff0');
  FMixLSDiff0 := Flag;
  Scalar := FMixLSDiff0Factor;
  Node.DoAsSingle(Scalar, 'MixLSDiff0Factor');
  FMixLSDiff0Factor := Scalar;
  Flag := FZTest;
  Node.DoAsBoolean(Flag, 'ZTest');
  FZTest := Flag;
  Flag := FZSort;
  Node.DoAsBoolean(Flag, 'ZSort');
  FZSort := Flag;
  Flag := FPointLightImage;
  Node.DoAsBoolean(Flag, 'PointLightImage');
  SetPointLightImage(Flag);
  Flag := FNoFog;
  Node.DoAsBoolean(Flag, 'NoFog');
  FNoFog := Flag;
  Result := True;
end;
{ @end $50C7BC }

{ @routine $50CF2C TOSWPerlinPFXManager_SaveToStruct }
function TOSWPerlinPFXManager.SaveToStruct(Node: TOSWParserStruct): Boolean;
var
  Number: Integer;
  ColorsNode, ColorNode: TOSWParserStruct;
  ModeName: AnsiString;
  Scalar: Single;
  Vector: TVector;
  I: Integer;
  Flag: Boolean;
begin
  Result := False;
  if Assigned(Node) then
  begin
    Number := FTexMapSize;
    Node.DoAsInteger(Number, 'TexMapSize');
    Scalar := FSmoothness;
    Node.DoAsSingle(Scalar, 'Smoothness');
    Scalar := FBrightness;
    Node.DoAsSingle(Scalar, 'Brightness');
    Scalar := FGamma;
    Node.DoAsSingle(Scalar, 'Gamma');
    Number := FNoiseSeed;
    Node.DoAsInteger(Number, 'NoiseSeed');
    Number := FNoiseScale;
    Node.DoAsInteger(Number, 'NoiseScale');
    Number := FNoiseAmplitude;
    Node.DoAsInteger(Number, 'NoiseAmplitude');
    ModeName := cTSpriteColorMode[FColorMode];
    Node.DoAsString(ModeName, 'ColorMode');
    ModeName := cTSpritesPerTexture[FSpritesPerTexture];
    Node.DoAsString(ModeName, 'SpritesPerTexture');
    Scalar := FParticleSize;
    Node.DoAsSingle(Scalar, 'ParticleSize');
    Vector := FColorInner.Channels;
    Node.DoAsColor(Vector, 'ColorInner', 4);
    Vector := FColorOuter.Channels;
    Node.DoAsColor(Vector, 'ColorOuter', 4);
    ColorsNode := Node.AddChild('LifeColors');
    for I := 0 to LifeColors.Count - 1 do
    begin
      ColorNode := ColorsNode.AddChild(IntToStr(I));
      Scalar := LifeColors[I].FLifeTime;
      ColorNode.DoAsSingle(Scalar, 'LifeTime');
      Scalar := LifeColors[I].FRotateAngle;
      ColorNode.DoAsSingle(Scalar, 'RotateAngle');
      Scalar := LifeColors[I].FSizeScale;
      ColorNode.DoAsSingle(Scalar, 'SizeScale');
      Vector := LifeColors[I].FColorInner.Channels;
      ColorNode.DoAsColor(Vector, 'ColorInner', 4);
      Vector := LifeColors[I].FColorOuter.Channels;
      ColorNode.DoAsColor(Vector, 'ColorOuter', 4);
    end;
    Scalar := FAspectRatio;
    Node.DoAsSingle(Scalar, 'AspectRatio');
    Scalar := FRotation;
    Node.DoAsSingle(Scalar, 'Rotation');
    Scalar := FFriction;
    Node.DoAsSingle(Scalar, 'Friction');
    ModeName := cTBlendingMode[Ord(FBlendingMode)];
    Node.DoAsString(ModeName, 'BlendingMode');
    Vector := FAcceleration.FCoords;
    Node.DoAsVector(Vector, 'Acceleration', 3);
    ModeName := FShareLibMaterialName;
    Node.DoAsString(ModeName, 'ShareLibMaterialName');
    Flag := FMixLSDiff0;
    Node.DoAsBoolean(Flag, 'MixLSDiff0');
    Scalar := FMixLSDiff0Factor;
    Node.DoAsSingle(Scalar, 'MixLSDiff0Factor');
    Flag := FZTest;
    Node.DoAsBoolean(Flag, 'ZTest');
    Flag := FZSort;
    Node.DoAsBoolean(Flag, 'ZSort');
    Flag := FPointLightImage;
    Node.DoAsBoolean(Flag, 'PointLightImage');
    Flag := FNoFog;
    Node.DoAsBoolean(Flag, 'NoFog');
    Result := True;
  end;
end;
{ @end $50CF2C }

// @unit-initialization $50D5A8
// @unit-finalization $50D578
initialization
end.
