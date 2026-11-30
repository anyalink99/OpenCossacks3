unit GB00593A10_G2;
interface
uses Classes;
type
  TTextureNeededEvent = procedure(Sender: TObject; var textureFileName: string) of object;
  TGLPixel32 = packed record
    r, g, b, a: Byte;
  end;
  TGLPixel32Array = array[0..MaxInt shr 3] of TGLPixel32;
  PGLPixel32Array = ^TGLPixel32Array;
  { OSWGraphics: GLScene TGLBitmap32 (instance size $18) }
  TOSWBitmap32 = class(TPersistent)
  private
    FData: PGLPixel32Array;
    FWidth, FHeight: Integer;
    function dep_004C2750(index: Integer): PGLPixel32Array;  { GetScanLine }
  public
    property Width: Integer read FWidth;
    property Height: Integer read FHeight;
    property ScanLine[index: Integer]: PGLPixel32Array read dep_004C2750;
  end;
  { OSWMisc: GLScene TGLUpdateAbleObject (instance size $18; VMT slots 3 Create, 4 NotifyChange) }
  TOSWUpdateAbleObject = class(TPersistent)
  private
    FOwner: TPersistent;
    FUpdating: Integer;
    FOnNotifyChange: TNotifyEvent;
  public
    constructor Create(AOwner: TPersistent); virtual;
    procedure NotifyChange(Sender: TObject); virtual;
  end;
  { OSWTexture: GLScene TGLTextureImage (instance size $28; slot 5 004EA0C4, GetHeight/GetWidth slots 6/7) }
  TOSWTextureImage = class(TOSWUpdateAbleObject)
  private
    FOwnerTexture: TPersistent;
    FOnTextureNeeded: TTextureNeededEvent;
  protected
    procedure dep_004EA0C4; virtual;
    function GetHeight: Integer; virtual; abstract;
    function GetWidth: Integer; virtual; abstract;
  public
    property Width: Integer read GetWidth;
    property Height: Integer read GetHeight;
  end;
  { OSWProcTextures: GLScene TGLProcTextureNoise (instance size $C44; published MinCut +34,
    NoiseSharpness +38, Seamless +40; the 256 gradient vectors at +44) }
  TOSWProcTextureNoise = class(TOSWTextureImage)
  private
    FNoiseMap: TOSWBitmap32;
    FWidth, FHeight: Integer;
    FMinCut: Byte;
    FNoiseSharpness: Single;
    FNoiseAnimate: Single;
    FSeamless: Boolean;
    FGradients: array[0..256 * 3 - 1] of Single;
  public
    function dep_00593EF4(x, y: Single): Single;  { Noise }
    procedure UpdateNoise;
  end;
function dep_004A6A5C(v: Single): Integer;  { Round }
function dep_004A63E4(const Base: Extended; const Exponent: Integer): Extended;  { IntPower }
implementation
function dep_004A6A5C(v: Single): Integer; begin Result := 0; end;
function dep_004A63E4(const Base: Extended; const Exponent: Integer): Extended; begin Result := Base; end;
function TOSWBitmap32.dep_004C2750(index: Integer): PGLPixel32Array; begin Result := FData; end;
constructor TOSWUpdateAbleObject.Create(AOwner: TPersistent); begin end;
procedure TOSWUpdateAbleObject.NotifyChange(Sender: TObject); begin end;
procedure TOSWTextureImage.dep_004EA0C4; begin end;
function TOSWProcTextureNoise.dep_00593EF4(x, y: Single): Single; begin Result := x; end;

procedure TOSWProcTextureNoise.UpdateNoise;
var
  X, Y, C: Integer;
  Line: PGLPixel32Array;
  nf: Single;
  n: Byte;

  function dep_00593884(Scale: Single): Single;  { NoiseSeamless }
  begin
    Result := (dep_00593EF4(X / Scale, Y / Scale) * (Width - X) * (Height - Y)
      + dep_00593EF4((X - Width) / Scale, Y / Scale) * X * (Height - Y)
      + dep_00593EF4((X - Width) / Scale, (Y - Height) / Scale) * X * Y
      + dep_00593EF4(X / Scale, (Y - Height) / Scale) * (Width - X) * Y)
      / (Width * Height);
  end;

begin
  for Y := 0 to FNoiseMap.Height - 1 do
  begin
    Line := FNoiseMap.ScanLine[Y];
    for X := 0 to FNoiseMap.Width - 1 do
    begin
      nf := 0;
      case FSeamless of
        True:
          nf := dep_00593884(16)
            + dep_00593884(8) / 2
            + dep_00593884(4) / 4
            + dep_00593884(2) / 8;
        False:
          nf := dep_00593EF4(X / 16, Y / 16)
            + dep_00593EF4(X / 8, Y / 8) / 2
            + dep_00593EF4(X / 4, Y / 4) / 4
            + dep_00593EF4(X / 2, Y / 2) / 8;
      end;
      n := dep_004A6A5C((nf + 1) * 255 / 2);
      if FMinCut > 0 then
      begin
        C := n - FMinCut;
        if C < 0 then
          n := 0
        else
          n := 255 - dep_004A6A5C(dep_004A63E4(FNoiseSharpness, C) * 255);
      end;
      Line^[X].r := n;
      Line^[X].g := n;
      Line^[X].b := n;
      Line^[X].a := n;
    end;
  end;
end;
end.
