unit GB007EE0FC_P7;
{$G+}
interface
uses Classes, GC007EE0FC_P7;
type
  PAffineVector = ^TAffineVector;
  TVector = array[0..3] of Single;
  PVector = ^TVector;
  TMatrix = array[0..3] of TVector;
  PMatrix = ^TMatrix;

  { OSWMisc.TOSWUpdateAbleObject / OSWTexture.TOSWTextureImage }
  TOSWUpdateAbleObject = class(TPersistent)
  public
    procedure NotifyChange(Sender: TObject); virtual; abstract;
    procedure Notification(Sender: TObject; Operation: TOperation); virtual; abstract;
  end;
  TOSWTextureImage = class(TOSWUpdateAbleObject)
  public
    constructor Create(AOwner: TPersistent); virtual; abstract;
    function GetHeight: Integer; virtual; abstract;
    function GetWidth: Integer; virtual; abstract;
    property Width: Integer read GetWidth;
    property Height: Integer read GetHeight;
  end;

  TOSWTexture = class(TObject)
  private
    FUnknown04: array[$04..$23] of Byte;
    FImage: TOSWTextureImage;
  public
    property Image: TOSWTextureImage read FImage;
  end;

  { OSWMisc.TOSWColor: the colour vector }
  TOSWColor = class(TObject)
  private
    FUnknown04: array[$04..$17] of Byte;
    FColor: TVector;
  public
    property Color: TVector read FColor;
  end;

  TOSWFaceProperties = class(TObject)
  private
    FUnknown04: array[$04..$1B] of Byte;
    FDiffuse: TOSWColor;
  public
    property Diffuse: TOSWColor read FDiffuse;
  end;

  TOSWMaterial = class(TObject)
  private
    FUnknown04: array[$04..$17] of Byte;
    FFrontProperties: TOSWFaceProperties;
  public
    function dep_004EF158: TOSWTexture;                     { GetTexture }
    property FrontProperties: TOSWFaceProperties read FFrontProperties;
    property Texture: TOSWTexture read dep_004EF158;
  end;

  TOSWStateCache = class(TObject)
  private
    FUnknown04: array[$04..$8B] of Byte;
    FStates: set of 0..31;            { +$8C }
    FUnknown90: array[$90..$107] of Byte;
    FFlags108: set of 0..7;           { +$108 }
    FUnknown109: array[$109..$113] of Byte;
    FDepthWriteMask: Boolean;         { +$114 }
    FUnknown115: array[$115..$13F] of Byte;
    FPolygonOffsetFactor: Single;     { +$140 }
    FPolygonOffsetUnits: Single;      { +$144 }
  public
    procedure dep_0088EF90(State: Byte);                    { Enable }
    procedure dep_0088F0E0(State: Byte; Value: Boolean);    { SetGLState }
    procedure dep_0088F148(State: Byte);                    { Disable }
    procedure dep_0088F5C0(Face: Cardinal; const Color: TVector);
    procedure dep_0088F650(Face: Cardinal; const Color: TVector);
    procedure dep_0088FAF8(Value: Boolean);                 { SetDepthWriteMask }
    procedure dep_0088FC48(Factor, Units: Single);          { SetPolygonOffset }
  end;

  TRenderContextInfo = record
    Scene: TObject;
    Buffer: TObject;
    CameraPosition: TVector;
    Unknown18: array[$18..$63] of Byte;
    GLStates: TOSWStateCache;
    Unknown68: array[$68..$101] of Byte;
    IgnoreMaterials: Boolean;
  end;

  TOSWShader = class(TObject)
  public
    procedure dep_004EEC6C(var rci: TRenderContextInfo);
    procedure dep_004EECC8(var rci: TRenderContextInfo);
  end;

  TOSWLibMaterial = class(TObject)
  private
    FUnknown04: array[$04..$17] of Byte;
    FMaterial: TOSWMaterial;
    FUnknown1C: array[$1C..$7F] of Byte;
    FShader: TOSWShader;
  public
    procedure dep_004F00DC(var rci: TRenderContextInfo);    { Apply }
    procedure dep_004F025C(var rci: TRenderContextInfo);    { UnApply }
    property Material: TOSWMaterial read FMaterial;
  end;

  TOSWCoordinates = class(TObject)
  private
    FUnknown04: array[$04..$17] of Byte;
    FCoords: TVector;
  public
    function dep_00890D28: TAffineVector;                   { AsAffineVector }
  end;

  TOSWXCollection = class(TObject)
  private
    FUnknown04: array[$04..$0B] of Byte;
    FCount: Integer;
  public
    function dep_004C49A8(Index: Integer): TObject;          { GetItems }
    property Count: Integer read FCount;
    property Items[Index: Integer]: TObject read dep_004C49A8; default;
  end;

  TSpriteFrameDimensions = (sfdAuto, sfdManual);

  TSpriteAnimFrame = class(TObject)
  private
    FUnknown04: array[$04..$0B] of Byte;
    FOffsetX: Integer;
    FOffsetY: Integer;
    FWidth: Integer;
    FHeight: Integer;
  public
    property OffsetX: Integer read FOffsetX;
    property OffsetY: Integer read FOffsetY;
    property Width: Integer read FWidth;
    property Height: Integer read FHeight;
  end;

  TSpriteAnimMargins = class(TObject)
  private
    FUnknown04: array[$04..$07] of Byte;
    FLeft: Integer;
    FTop: Integer;
    FRight: Integer;
    FBottom: Integer;
  public
    property Left: Integer read FLeft;
    property Top: Integer read FTop;
    property Right: Integer read FRight;
    property Bottom: Integer read FBottom;
  end;

  TSpriteAnimation = class(TObject)
  private
    FUnknown04: array[$04..$0B] of Byte;
    FCurrentFrame: Integer;
    FStartFrame: Integer;
    FEndFrame: Integer;
    FFrameWidth: Integer;
    FFrameHeight: Integer;
    FUnknown20: array[$20..$23] of Byte;
    FFrames: TOSWXCollection;
    FUnknown28: array[$28..$33] of Byte;
    FDimensions: TSpriteFrameDimensions;
    FMargins: TSpriteAnimMargins;
    FTextureWidth: Integer;
    FTextureHeight: Integer;
  public
    function dep_007ED758: TOSWLibMaterial;                 { LibMaterialCached }
    property CurrentFrame: Integer read FCurrentFrame;
    property StartFrame: Integer read FStartFrame;
    property EndFrame: Integer read FEndFrame;
    property FrameWidth: Integer read FFrameWidth;
    property FrameHeight: Integer read FFrameHeight;
    property Frames: TOSWXCollection read FFrames;
    property Dimensions: TSpriteFrameDimensions read FDimensions;
    property Margins: TSpriteAnimMargins read FMargins;
  end;

  TFadeKey = record
    A, B, C, D: Single;
  end;

  TFadeCurve = class(TObject)
  private
    FUnknown04: array[$04..$07] of Byte;
    FCount: Integer;
  public
    function dep_004AA220(I: Integer): TFadeKey;
  end;

  TOSWAnimatedSprite = class(TComponent)
  private
    FUnknown30: array[$30..$43] of Byte;
    FPosition: TOSWCoordinates;              { +$44 }
    FUnknown48: array[$48..$4F] of Byte;
    FScaling: TOSWCoordinates;               { +$50 }
    FUnknown54: array[$54..$57] of Byte;
    FParent: TObject;                        { +$58 }
    FUnknown5C: array[$5C..$9F] of Byte;
    FAnimations: TOSWXCollection;            { +$A0 }
    FUnknownA4: array[$A4..$A7] of Byte;
    FAnimationIndex: Integer;                { +$A8 }
    FUnknownAC: array[$AC..$AF] of Byte;
    FPixelRatio: Integer;                    { +$B0 }
    FRotation: Single;                       { +$B4 }
    FMirrorU: Boolean;                       { +$B8 }
    FMirrorV: Boolean;                       { +$B9 }
    FUnknownBA: array[$BA..$DF] of Byte;
    FNoDepthWrite: Boolean;                  { +$E0 }
    FNoLighting: Boolean;                    { +$E1 }
    FUseColor: Boolean;                      { +$E2 }
    FUnknownE3: Byte;
    FFadeInColor: TOSWColor;                 { +$E4 }
    FFadeInTime: Single;                     { +$E8 }
    FColor: TOSWColor;                       { +$EC }
    FHoldTime: Single;                       { +$F0 }
    FFadeOutColor: TOSWColor;                { +$F4 }
    FFadeOutTime: Single;                    { +$F8 }
    FStartTime: Single;                      { +$FC }
    FCurrentTime: Single;                    { +$100 }
    FUnknown104: array[$104..$113] of Byte;
    FFadeInPower: Single;                    { +$114 }
    FFadeOutPower: Single;                   { +$118 }
    FUnknown11C: array[$11C..$11F] of Byte;
    FFadeSize: Boolean;                      { +$120 }
    FFadeRotation: Boolean;                  { +$121 }
    FUnknown122: array[$122..$123] of Byte;
    FFadeInSize: Single;                     { +$124 }
    FFadeInRotation: Single;                 { +$128 }
    FFadeOutSize: Single;                    { +$12C }
    FFadeOutRotation: Single;                { +$130 }
    FUnknown134: array[$134..$137] of Byte;
    FFadeInOffset: TAffineVector;            { +$138 }
    FFadeOutOffset: TAffineVector;           { +$144 }
    FFadeOffset: Boolean;                    { +$150 }
    FOffsetFirst: Boolean;                   { +$151 }
    FUnknown152: array[$152..$15B] of Byte;
    FPulseMin: Single;                       { +$15C }
    FPulseMax: Single;                       { +$160 }
    FPulseRate: Single;                      { +$164 }
    FPulsePhase: Single;                     { +$168 }
    FPulsePower: Single;                     { +$16C }
    FUnknown170: array[$170..$173] of Byte;
    FAlpha: Single;                          { +$174 }
    FAxisAligned: Boolean;                   { +$178 }
    FAxisU: Byte;                            { +$179 }
    FAxisV: Byte;                            { +$17A }
    FAutoSpin: Boolean;                      { +$17B }
    FLocalMatrix: TMatrix;                   { +$17C }
    FSpinAxisIndex: Byte;                    { +$1BC }
    FUnknown1BD: array[$1BD..$1BF] of Byte;
    FSpinAxis: TAffineVector;                { +$1C0 }
    FSpinCurve: TFadeCurve;                  { +$1CC }
    FEulerOrder: Integer;                    { +$1D0 }
    FPolygonOffsetFactor: Single;            { +$1D4 }
    FPolygonOffsetUnits: Single;             { +$1D8 }
  public
    function dep_004CA154: PMatrix;                         { AbsoluteMatrixAsAddress }
    { virtual slot 36 of TOSWAnimatedSprite }
    procedure BuildList(var rci: TRenderContextInfo);
  end;

function dep_004A2144(X, Y, Z: Single): TAffineVector;
function dep_004A215C(const V: TVector): TAffineVector;
function dep_004A2504(const A, B: TAffineVector): TAffineVector;
function dep_004A2520(const A, B: TAffineVector): TAffineVector;
function dep_004A2B6C(A, B, T: Single): Single;
function dep_004A2C00(const A, B: TAffineVector; T: Single): TAffineVector;
function dep_004A2DB0(const A, B: TVector; T: Single): TVector;
function dep_004A31FC(const V: TAffineVector): Single;
function dep_004A34A0(const V: TVector): TVector;
function dep_004A3528(const A, B: TAffineVector): Single;
procedure dep_004A35D4(var V: TAffineVector; Factor: Single);
procedure dep_004A3648(var V: TAffineVector; const Factor: TAffineVector);
function dep_004A3858(const A, B: TAffineVector): Boolean;
procedure dep_004A5048(var M: TMatrix);
procedure dep_004A569C(const P1, P2, P3: TAffineVector; var N: TAffineVector);
function dep_004A6410(A, B: Single): Single;
function dep_004A6520(A: Single): Single;
function dep_004A67B8(A: Single): Single;
function dep_004A6E64(V, Lo, Hi: Single): Single;
procedure dep_004A70FC(const M: TMatrix; var Angles: TAffineVector; Order: Byte);

procedure dep_004AFBBC(pname: Cardinal; params: Pointer); stdcall;   { glGetFloatv }
procedure dep_004AFC6C(mode: Cardinal); stdcall;                     { glBegin }
procedure dep_004AFCA4(v: PVector); stdcall;                         { glColor4fv }
procedure dep_004AFCD4; stdcall;                                     { glEnd }
procedure dep_004AFD74(mode: Cardinal); stdcall;                     { glMatrixMode }
procedure dep_004AFD94(v: PAffineVector); stdcall;                   { glNormal3fv }
procedure dep_004AFDBC; stdcall;                                     { glPopMatrix }
procedure dep_004AFDCC; stdcall;                                     { glPushMatrix }
procedure dep_004AFDE4(angle, x, y, z: Single); stdcall;             { glRotatef }
procedure dep_004AFDFC(s, t: Single); stdcall;                       { glTexCoord2f }
procedure dep_004AFE44(target, pname: Cardinal; param: Integer); stdcall;  { glTexEnvi }
procedure dep_004AFE74(x, y, z: Single); stdcall;                    { glTranslatef }
procedure dep_004AFE9C(v: PAffineVector); stdcall;                   { glVertex3fv }

implementation

const
  GL_QUADS = 7;
  GL_FRONT = $0404;
  GL_CURRENT_COLOR = $0B00;
  GL_MODELVIEW_MATRIX = $0BA6;
  GL_MODELVIEW = $1700;
  GL_MODULATE = $2100;
  GL_TEXTURE_ENV_MODE = $2200;
  GL_TEXTURE_ENV = $2300;
  stLighting = 5;
  stColorMaterial = 8;
  stPolygonOffsetFill = 26;

function TOSWMaterial.dep_004EF158: TOSWTexture; begin Result := nil; end;
procedure TOSWStateCache.dep_0088EF90(State: Byte); begin end;
procedure TOSWStateCache.dep_0088F0E0(State: Byte; Value: Boolean); begin end;
procedure TOSWStateCache.dep_0088F148(State: Byte); begin end;
procedure TOSWStateCache.dep_0088F5C0(Face: Cardinal; const Color: TVector); begin end;
procedure TOSWStateCache.dep_0088F650(Face: Cardinal; const Color: TVector); begin end;
procedure TOSWStateCache.dep_0088FAF8(Value: Boolean); begin end;
procedure TOSWStateCache.dep_0088FC48(Factor, Units: Single); begin end;
procedure TOSWShader.dep_004EEC6C(var rci: TRenderContextInfo); begin end;
procedure TOSWShader.dep_004EECC8(var rci: TRenderContextInfo); begin end;
procedure TOSWLibMaterial.dep_004F00DC(var rci: TRenderContextInfo); begin end;
procedure TOSWLibMaterial.dep_004F025C(var rci: TRenderContextInfo); begin end;
function TOSWCoordinates.dep_00890D28: TAffineVector; begin end;
function TOSWXCollection.dep_004C49A8(Index: Integer): TObject; begin Result := nil; end;
function TSpriteAnimation.dep_007ED758: TOSWLibMaterial; begin Result := nil; end;
function TFadeCurve.dep_004AA220(I: Integer): TFadeKey; begin end;
function TOSWAnimatedSprite.dep_004CA154: PMatrix; begin Result := nil; end;

function dep_004A2144(X, Y, Z: Single): TAffineVector; begin end;
function dep_004A215C(const V: TVector): TAffineVector; begin end;
function dep_004A2504(const A, B: TAffineVector): TAffineVector; begin end;
function dep_004A2520(const A, B: TAffineVector): TAffineVector; begin end;
function dep_004A2B6C(A, B, T: Single): Single; begin Result := A; end;
function dep_004A2C00(const A, B: TAffineVector; T: Single): TAffineVector; begin end;
function dep_004A2DB0(const A, B: TVector; T: Single): TVector; begin end;
function dep_004A31FC(const V: TAffineVector): Single; begin Result := 0; end;
function dep_004A34A0(const V: TVector): TVector; begin end;
function dep_004A3528(const A, B: TAffineVector): Single; begin Result := 0; end;
procedure dep_004A35D4(var V: TAffineVector; Factor: Single); begin end;
procedure dep_004A3648(var V: TAffineVector; const Factor: TAffineVector); begin end;
function dep_004A3858(const A, B: TAffineVector): Boolean; begin Result := False; end;
procedure dep_004A5048(var M: TMatrix); begin end;
procedure dep_004A569C(const P1, P2, P3: TAffineVector; var N: TAffineVector); begin end;
function dep_004A6410(A, B: Single): Single; begin Result := A; end;
function dep_004A6520(A: Single): Single; begin Result := A; end;
function dep_004A67B8(A: Single): Single; begin Result := A; end;
function dep_004A6E64(V, Lo, Hi: Single): Single; begin Result := V; end;
procedure dep_004A70FC(const M: TMatrix; var Angles: TAffineVector; Order: Byte); begin end;

procedure dep_004AFBBC(pname: Cardinal; params: Pointer); stdcall; begin end;
procedure dep_004AFC6C(mode: Cardinal); stdcall; begin end;
procedure dep_004AFCA4(v: PVector); stdcall; begin end;
procedure dep_004AFCD4; stdcall; begin end;
procedure dep_004AFD74(mode: Cardinal); stdcall; begin end;
procedure dep_004AFD94(v: PAffineVector); stdcall; begin end;
procedure dep_004AFDBC; stdcall; begin end;
procedure dep_004AFDCC; stdcall; begin end;
procedure dep_004AFDE4(angle, x, y, z: Single); stdcall; begin end;
procedure dep_004AFDFC(s, t: Single); stdcall; begin end;
procedure dep_004AFE44(target, pname: Cardinal; param: Integer); stdcall; begin end;
procedure dep_004AFE74(x, y, z: Single); stdcall; begin end;
procedure dep_004AFE9C(v: PAffineVector); stdcall; begin end;

procedure TOSWAnimatedSprite.BuildList(var rci: TRenderContextInfo);
var
  w, h, T, Angle, temp, Pulse: Single;
  u0, v0, u1, v1: Single;
  x0, y0, x1, y1, TexWidth, TexHeight: Integer;
  Frame: TSpriteAnimFrame;
  LightingWas, DepthMaskWas: ByteBool;
  Spin: Single;
  OffsetFactor, OffsetUnits: Single;
  OffsetFillWas: ByteBool;
  N: TAffineVector;
  P1, P2, P3, P4: TAffineVector;
  vx, vy: TAffineVector;
  mat: TMatrix;
  SavedColor: TVector;
  Color: TVector;
  Offset: TAffineVector;
  OffsetIn, OffsetOut: TAffineVector;
  M: TMatrix;
  Dir, Axis: TAffineVector;
  Angles: TAffineVector;
  Anim: TSpriteAnimation;
  libMat: TOSWLibMaterial;
  IsAuto: Boolean;

  { remap a spin angle through the spin curve }
  function dep_007EE04C(V: Single): Single;
  var
    F: Single;
    I: Integer;
    K: TFadeKey;
  begin
    if FSpinCurve <> nil then
    begin
      Result := V;
      for I := 0 to FSpinCurve.FCount - 1 do
      begin
        K := FSpinCurve.dep_004AA220(I);
        if (Result >= K.A) and (Result < K.B) then
        begin
          if K.B <> K.A then
            F := (Result - K.A) / (K.B - K.A)
          else
            F := 1;
          Result := dep_004A2B6C(K.C, K.D, F);
          Exit;
        end;
      end;
    end
    else
      Result := V;
  end;

begin
  if (FAnimationIndex >= 0) and (FAnimationIndex < FAnimations.Count) then
  begin
    Anim := TSpriteAnimation(FAnimations.Items[FAnimationIndex]);
    if Anim.CurrentFrame >= 0 then
    begin
      if (Anim.Dimensions = sfdManual) and (Anim.CurrentFrame < Anim.Frames.Count) then
        Frame := TSpriteAnimFrame(Anim.Frames.dep_004C49A8(Anim.CurrentFrame))
      else
        Frame := nil;
      IsAuto := (Anim.CurrentFrame <= Anim.EndFrame) and (Anim.CurrentFrame >= Anim.StartFrame)
        and (Anim.Dimensions = sfdAuto);
      if Assigned(Frame) or IsAuto then
      begin
        libMat := Anim.dep_007ED758;

        h := 0.5;
        w := 0.5;
        u0 := 0;
        v0 := 0;
        u1 := 0;
        v1 := 0;
        Angle := FRotation;
        Spin := 0;

        if Assigned(libMat) then
        begin
          TexWidth := libMat.Material.Texture.Image.Width;
          TexHeight := libMat.Material.Texture.Image.Height;
          if TexWidth = 0 then TexWidth := Anim.FTextureWidth;
          if TexHeight = 0 then TexHeight := Anim.FTextureHeight;

          if Anim.Dimensions = sfdManual then
          begin
            x0 := Frame.OffsetX;
            y0 := Frame.OffsetY;
            x1 := x0 + Frame.Width - 1;
            y1 := y0 + Frame.Height - 1;
          end
          else
          begin
            if (TexWidth > 0) and (Anim.FrameWidth > 0)
              and (TexHeight > 0) and (Anim.FrameHeight > 0) then
            begin
              x0 := Anim.FrameWidth * (Anim.CurrentFrame mod (TexWidth div Anim.FrameWidth));
              y0 := Anim.FrameHeight * (Anim.CurrentFrame div (TexWidth div Anim.FrameWidth));
            end
            else
            begin
              x0 := 0;
              y0 := 0;
            end;
            x1 := x0 + Anim.FrameWidth - 1;
            y1 := y0 + Anim.FrameHeight - 1;

            x0 := x0 + Anim.Margins.Left;
            y0 := y0 + Anim.Margins.Top;
            x1 := x1 - Anim.Margins.Right;
            y1 := y1 - Anim.Margins.Bottom;
          end;

          if (TexWidth > 0) and (TexHeight > 0) and (x0 <> x1) and (y0 <> y1) then
          begin
            u0 := x0 / TexWidth;
            v0 := 1 - y1 / TexHeight;
            u1 := x1 / TexWidth;
            v1 := 1 - y0 / TexHeight;

            w := 0.5 * (x1 - x0) / FPixelRatio;
            h := 0.5 * (y1 - y0) / FPixelRatio;
          end;
        end;

        if FUseColor then
          Color := FColor.Color
        else if Assigned(libMat) then
          Color := libMat.Material.FrontProperties.Diffuse.Color;

        if FFadeOffset then
        begin
          OffsetIn := dep_004A2504(FFadeInOffset, FPosition.dep_00890D28);
          OffsetOut := dep_004A2504(FFadeOutOffset, FPosition.dep_00890D28);
          Offset := dep_008F4A98;
        end;

        if (FFadeInTime > 0) and (FCurrentTime - FStartTime < FFadeInTime) then
        begin
          T := dep_004A6410((FCurrentTime - FStartTime) / FFadeInTime, FFadeInPower);
          Color := dep_004A2DB0(FFadeInColor.Color, Color, T);
          if FFadeSize and (FFadeInSize <> 1) then
          begin
            w := dep_004A2B6C(w * FFadeInSize, w, T);
            h := dep_004A2B6C(h * FFadeInSize, h, T);
          end;
          if FFadeRotation and (FFadeInRotation <> Angle) then
            Angle := dep_004A2B6C(FFadeInRotation, Angle, T);
          if FFadeOffset then
            Offset := dep_004A2C00(OffsetIn, Offset, T);
        end
        else if (FFadeOutTime > 0) and (FCurrentTime - FStartTime > FFadeInTime + FHoldTime) then
        begin
          T := dep_004A6410((FCurrentTime - (FStartTime + FFadeInTime + FHoldTime)) / FFadeOutTime, FFadeOutPower);
          Color := dep_004A2DB0(Color, FFadeOutColor.Color, T);
          if FFadeSize and (FFadeOutSize <> 1) then
          begin
            w := dep_004A2B6C(w, w * FFadeOutSize, T);
            h := dep_004A2B6C(h, h * FFadeOutSize, T);
          end;
          if FFadeRotation and (FFadeOutRotation <> Angle) then
            Angle := dep_004A2B6C(Angle, FFadeOutRotation, T);
          if FFadeOffset then
            Offset := dep_004A2C00(Offset, OffsetOut, T);
        end;

        if FPulseRate > 0 then
        begin
          Pulse := dep_004A2B6C(FPulseMin, FPulseMax, dep_004A6410(dep_004A6E64(FPulsePhase, 0, 1), FPulsePower));
          Color[3] := Color[3] * Pulse;
        end;
        Color[3] := Color[3] * FAlpha;

        dep_004AFBBC(GL_MODELVIEW_MATRIX, @mat);
        if FAxisAligned then
        begin
          vx := dep_008F4A98;
          vy := dep_008F4A98;
          vx[FAxisU] := -h * FScaling.FCoords[1];
          vx[FAxisV] := -w * FScaling.FCoords[2];
          vy[FAxisU] := h * FScaling.FCoords[1];
          vy[FAxisV] := w * FScaling.FCoords[2];
          dep_004A3648(vx, FScaling.dep_00890D28);
          dep_004A3648(vy, FScaling.dep_00890D28);
          if FAutoSpin then
          begin
            if FEulerOrder >= 0 then
            begin
              if FParent = nil then
                M := FLocalMatrix
              else
                M := dep_004CA154^;
              dep_004A5048(M);
              dep_004A70FC(M, Angles, FEulerOrder);
              Spin := dep_007EE04C(dep_004A6520(Angles[FSpinAxisIndex]));
            end
            else
            begin
              Dir := dep_004A2520(PAffineVector(@rci.CameraPosition)^, dep_004A215C(FLocalMatrix[3]));
              if FParent = nil then
                Axis := dep_004A215C(dep_004A34A0(FLocalMatrix[FSpinAxisIndex]))
              else
                Axis := dep_004A215C(dep_004A34A0(dep_004CA154^[FSpinAxisIndex]));
              if dep_004A3858(Dir, dep_008F4A98) then
                Dir := Axis;
              Spin := dep_004A6520(dep_004A67B8(dep_004A6E64(dep_004A3528(Dir, Axis), -1, 1)));
              Spin := dep_007EE04C(Spin);
            end;
          end;
        end
        else
        begin
          vx[0] := mat[0][0];
          vy[0] := mat[0][1];
          vx[1] := mat[1][0];
          vy[1] := mat[1][1];
          vx[2] := mat[2][0];
          vy[2] := mat[2][1];
          dep_004A35D4(vx, w * dep_004A31FC(vx));
          dep_004A35D4(vy, h * dep_004A31FC(vy));
        end;

        if FMirrorU then
        begin
          temp := u0;
          u0 := u1;
          u1 := temp;
        end;
        if FMirrorV then
        begin
          temp := v0;
          v0 := v1;
          v1 := temp;
        end;

        if Assigned(libMat) and not rci.IgnoreMaterials then
        begin
          libMat.dep_004F00DC(rci);
          if 2 in rci.GLStates.FFlags108 then
            libMat.FShader.dep_004EEC6C(rci);
        end;
        if FNoDepthWrite then
        begin
          DepthMaskWas := rci.GLStates.FDepthWriteMask;
          rci.GLStates.dep_0088FAF8(False);
        end;
        if FNoLighting then
        begin
          LightingWas := stLighting in rci.GLStates.FStates;
          rci.GLStates.dep_0088F148(stLighting);
        end;
        dep_004AFBBC(GL_CURRENT_COLOR, @SavedColor);
        if stColorMaterial in rci.GLStates.FStates then
        begin
          rci.GLStates.dep_0088F650(GL_FRONT, Color);
          rci.GLStates.dep_0088F5C0(GL_FRONT, Color);
        end
        else
          dep_004AFCA4(@Color);

        if (Angle <> 0) or (Spin <> 0) or FFadeOffset then
        begin
          dep_004AFD74(GL_MODELVIEW);
          dep_004AFDCC;
        end;
        if FOffsetFirst then
        begin
          if Angle <> 0 then
            dep_004AFDE4(Angle, mat[0][2], mat[1][2], mat[2][2]);
          if FFadeOffset then
            dep_004AFE74(Offset[0], Offset[1], Offset[2]);
        end
        else
        begin
          if FFadeOffset then
            dep_004AFE74(Offset[0], Offset[1], Offset[2]);
          if Angle <> 0 then
            dep_004AFDE4(Angle, mat[0][2], mat[1][2], mat[2][2]);
        end;
        if Spin <> 0 then
          dep_004AFDE4(Spin, FSpinAxis[0], FSpinAxis[1], FSpinAxis[2]);

        if FAxisAligned then
        begin
          P1 := dep_004A2144(vx[0], vy[1], vy[2]);
          P2 := dep_004A2144(vx[0], vx[1], vx[2]);
          P3 := dep_004A2144(vy[0], vx[1], vx[2]);
          P4 := dep_004A2144(vy[0], vy[1], vy[2]);
        end
        else
        begin
          P1 := dep_004A2144(vx[0] + vy[0], vx[1] + vy[1], vx[2] + vy[2]);
          P2 := dep_004A2144(-vx[0] + vy[0], -vx[1] + vy[1], -vx[2] + vy[2]);
          P3 := dep_004A2144(-vx[0] - vy[0], -vx[1] - vy[1], -vx[2] - vy[2]);
          P4 := dep_004A2144(vx[0] - vy[0], vx[1] - vy[1], vx[2] - vy[2]);
        end;
        dep_004A569C(P1, P2, P3, N);

        if FPolygonOffsetFactor + FPolygonOffsetUnits <> 0 then
        begin
          OffsetFactor := rci.GLStates.FPolygonOffsetFactor;
          OffsetUnits := rci.GLStates.FPolygonOffsetUnits;
          OffsetFillWas := stPolygonOffsetFill in rci.GLStates.FStates;
          rci.GLStates.dep_0088EF90(stPolygonOffsetFill);
          rci.GLStates.dep_0088FC48(FPolygonOffsetFactor, FPolygonOffsetUnits);
        end;

        dep_004AFC6C(GL_QUADS);
          dep_004AFDFC(u1, v1); dep_004AFD94(@N); dep_004AFE9C(@P1);
          dep_004AFDFC(u0, v1); dep_004AFD94(@N); dep_004AFE9C(@P2);
          dep_004AFDFC(u0, v0); dep_004AFD94(@N); dep_004AFE9C(@P3);
          dep_004AFDFC(u1, v0); dep_004AFD94(@N); dep_004AFE9C(@P4);
        dep_004AFCD4;

        if FPolygonOffsetFactor + FPolygonOffsetUnits <> 0 then
        begin
          rci.GLStates.dep_0088FC48(OffsetFactor, OffsetUnits);
          rci.GLStates.dep_0088F0E0(stPolygonOffsetFill, OffsetFillWas);
        end;

        if (Angle <> 0) or (Spin <> 0) or FFadeOffset then
          dep_004AFDBC;
        dep_004AFCA4(@SavedColor);
        if FNoLighting then
          rci.GLStates.dep_0088F0E0(stLighting, LightingWas);
        if FNoDepthWrite then
          rci.GLStates.dep_0088FAF8(DepthMaskWas);

        if Assigned(libMat) then
        begin
          if not rci.IgnoreMaterials then
          begin
            if 2 in rci.GLStates.FFlags108 then
              libMat.FShader.dep_004EECC8(rci);
            libMat.dep_004F025C(rci);
          end;
          dep_004AFE44(GL_TEXTURE_ENV, GL_TEXTURE_ENV_MODE, GL_MODULATE);
        end;
      end;
    end;
  end;
end;

end.
