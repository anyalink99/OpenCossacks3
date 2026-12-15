unit OSWProcTextures;

interface

uses Classes, OSWTexture, OSWGraphics, OSWGeometry;

type
  TOSWProcTextureNoise = class(TOSWTextureImage) // @size $C44
  private
    FBitmap: TOSWBitmap32; // @offset $28
    FWidth: Integer; // @offset $2C
    FHeight: Integer; // @offset $30
    FMinCut: Byte; // @offset $34
    FSharpness: Single; // @offset $38
    FNoiseAnimate: Single; // @offset $3C
    FSeamless: Boolean; // @offset $40
    FGradients: array[0..767] of Single; // @offset $44
    procedure UpdateNoise; // @addr $593A10
    function Noise(Column, Row: Single): Single; // @addr $593EF4
  public
    constructor Create(AOwner: TPersistent); override; // @addr $593760 @slot $0C
    destructor Destroy; override; // @addr $593858
    procedure Assign(Source: TPersistent); override; // @addr $593DD0 @slot $08
    function GetHeight: Integer; override; // @addr $593D44 @slot $18
    function GetWidth: Integer; override; // @addr $593D48 @slot $1C
    procedure SaveToFile(const FileName: AnsiString); override; // @addr $593D40 @slot $20
    procedure LoadFromFile(const FileName: AnsiString); override; // @addr $593D24 @slot $24
    class function FriendlyName: AnsiString; override; // @addr $593CAC @slot $28
    class function FriendlyDescription: AnsiString; override; // @addr $593CDC @slot $2C
    function GetBitmap32(Target: Cardinal): TOSWBitmap32; override; // @addr $593C6C @slot $38
    procedure ReleaseBitmap32; override; // @addr $593D28 @slot $3C
    procedure SetSeamless(Value: Boolean); // @addr $593D14
    procedure SetHeight(Value: Integer); // @addr $593D4C
    procedure SetWidth(Value: Integer); // @addr $593D68
    procedure SetMinCut(Value: Byte); // @addr $593D84
    procedure NoiseAnimate(Speed: Single); // @unbound
    procedure SetNoiseSharpness(Value: Single); // @addr $593D94
  published
    property Width: Integer read GetWidth write SetWidth default 128;
    property Height: Integer read GetHeight write SetHeight default 128;
    property MinCut: Byte read FMinCut write SetMinCut;
    property NoiseSharpness: Single read FSharpness write SetNoiseSharpness;
    property Seamless: Boolean read FSeamless write SetSeamless;
  end;

  TOSWProcTextureNoiseTIE = class(TOSWTextureImageEditor) // @size $04
  public
    class function Edit(Image: TOSWTextureImage): Boolean; override; // @addr $594100 @slot $00
  end;

implementation

uses OSWCrossPlatform, SysUtils, OSWMisc;

// @unit-initialization $59440C
// @unit-finalization $5943D0

const
  NoisePermutation: array[0..255] of Byte = (
    225, 155, 210, 108, 175, 199, 221, 144, 203, 116, 70, 213, 69, 158, 33, 252,
    5, 82, 173, 133, 222, 139, 174, 27, 9, 71, 90, 246, 75, 130, 91, 191,
    169, 138, 2, 151, 194, 235, 81, 7, 25, 113, 228, 159, 205, 253, 134, 142,
    248, 65, 224, 217, 22, 121, 229, 63, 89, 103, 96, 104, 156, 17, 201, 129,
    36, 8, 165, 110, 237, 117, 231, 56, 132, 211, 152, 20, 181, 111, 239, 218,
    170, 163, 51, 172, 157, 47, 80, 212, 176, 250, 87, 49, 99, 242, 136, 189,
    162, 115, 44, 43, 124, 94, 150, 16, 141, 247, 32, 10, 198, 223, 255, 72,
    53, 131, 84, 57, 220, 197, 58, 50, 208, 11, 241, 28, 3, 192, 62, 202,
    18, 215, 153, 24, 76, 41, 15, 179, 39, 46, 55, 6, 128, 167, 23, 188,
    106, 34, 187, 140, 164, 73, 112, 182, 244, 195, 227, 13, 35, 77, 196, 185,
    26, 200, 226, 119, 31, 123, 168, 125, 249, 68, 183, 230, 177, 135, 160, 180,
    12, 1, 243, 148, 102, 166, 38, 238, 251, 37, 240, 126, 64, 74, 161, 40,
    184, 149, 171, 178, 101, 66, 29, 59, 146, 61, 254, 107, 42, 86, 154, 4,
    236, 232, 120, 21, 233, 209, 45, 98, 193, 114, 78, 19, 206, 14, 118, 127,
    48, 79, 147, 85, 30, 207, 219, 54, 88, 234, 190, 122, 95, 67, 143, 109,
    137, 214, 145, 93, 92, 100, 245, 0, 216, 186, 60, 83, 105, 97, 204, 52); // @addr $8F709C

{ @routine $593760 TOSWProcTextureNoise_Create }
constructor TOSWProcTextureNoise.Create(AOwner: TPersistent);
var
  Index: Integer;
  Z, Radius, Angle: Single;
begin
  inherited Create(AOwner);
  FWidth := 128;
  FHeight := 128;
  FMinCut := 0;
  FSharpness := 0.99;
  FSeamless := False;
  Randomize;
  RandSeed := Random(10000);
  for Index := 0 to 255 do
  begin
    Z := 1 - Random * 2;
    Radius := Sqrt(1 - Z * Z);
    Angle := Random * (2 * Pi);
    FGradients[Index * 3] := Cos(Angle) * Radius;
    FGradients[Index * 3 + 1] := Sin(Angle) * Radius;
    FGradients[Index * 3 + 2] := Z;
  end;
end;
{ @end $593760 }

{ @routine $593858 TOSWProcTextureNoise_Destroy }
destructor TOSWProcTextureNoise.Destroy;
begin
  ReleaseBitmap32;
  inherited Destroy;
end;
{ @end $593858 }

{ @routine $593A10 TOSWProcTextureNoise_UpdateNoise }
procedure TOSWProcTextureNoise.UpdateNoise;
var
  Column, Row, Cut: Integer;
  Scanline: POSWPixel32Array;
  Value: Single;
  Pixel: Byte;

  // @nested $593884 NoiseSeamless
  function NoiseSeamless(Scale: Single): Single; // @addr $593884
  begin
    Result := (Noise(Column / Scale, Row / Scale) * (Width - Column) * (Height - Row) +
      Noise((Column - Width) / Scale, Row / Scale) * Column * (Height - Row) +
      Noise((Column - Width) / Scale, (Row - Height) / Scale) * Column * Row +
      Noise(Column / Scale, (Row - Height) / Scale) * (Width - Column) * Row) / (Width * Height);
  end;

begin
  if (FBitmap = nil) or (FBitmap.FWidth <= 0) or (FBitmap.FHeight <= 0) then Exit;
  for Row := 0 to FBitmap.FHeight - 1 do
  begin
    Scanline := FBitmap.ScanLine[Row];
    for Column := 0 to FBitmap.FWidth - 1 do
    begin
      Value := 0;
      case FSeamless of
        True: Value := NoiseSeamless(8) / 2 + NoiseSeamless(16) +
          NoiseSeamless(4) / 4 + NoiseSeamless(2) / 8;
        False: Value := Noise(Column / 8, Row / 8) / 2 + Noise(Column / 16, Row / 16) +
          Noise(Column / 4, Row / 4) / 4 + Noise(Column / 2, Row / 2) / 8;
      end;
      Cut := Round((Value + 1) * 255 / 2);
      if Cut < 0 then Pixel := 0
      else if Cut > 255 then Pixel := 255
      else Pixel := Byte(Cut);
      if FMinCut > 0 then
      begin
        Cut := Integer(Pixel) - FMinCut;
        if Cut < 0 then Pixel := 0
        else
        begin
          Cut := 255 - Round(OSWGeometry.IntPower(FSharpness, Cut) * 255);
          if Cut < 0 then Pixel := 0
          else if Cut > 255 then Pixel := 255
          else Pixel := Byte(Cut);
        end;
      end;
      Scanline^[Column].R := Pixel;
      Scanline^[Column].G := Pixel;
      Scanline^[Column].B := Pixel;
      Scanline^[Column].A := Pixel;
    end;
  end;
end;
{ @end $593A10 }

{ @routine $593C6C TOSWProcTextureNoise_GetBitmap32 }
function TOSWProcTextureNoise.GetBitmap32(Target: Cardinal): TOSWBitmap32;
begin
  if not Assigned(FBitmap) then
  begin
    FBitmap := TOSWBitmap32.Create;
    FBitmap.SetWidth(FWidth);
    FBitmap.SetHeight(FHeight);
    UpdateNoise;
  end;
  Result := FBitmap;
end;
{ @end $593C6C }

{ @routine $593CAC TOSWProcTextureNoise_FriendlyName }
class function TOSWProcTextureNoise.FriendlyName: AnsiString;
begin
  Result := 'Procedural Noise';
end;
{ @end $593CAC }

{ @routine $593CDC TOSWProcTextureNoise_FriendlyDescription }
class function TOSWProcTextureNoise.FriendlyDescription: AnsiString;
begin
  Result := 'Procedural Noise (Animated)';
end;
{ @end $593CDC }

{ @routine $593D14 TOSWProcTextureNoise_SetSeamless }
procedure TOSWProcTextureNoise.SetSeamless(Value: Boolean);
begin
  if Value <> FSeamless then
  begin
    FSeamless := Value;
    Invalidate;
  end;
end;
{ @end $593D14 }

{ @routine $593D24 TOSWProcTextureNoise_LoadFromFile }
procedure TOSWProcTextureNoise.LoadFromFile(const FileName: AnsiString);
begin
end;
{ @end $593D24 }

{ @routine $593D28 TOSWProcTextureNoise_ReleaseBitmap32 }
procedure TOSWProcTextureNoise.ReleaseBitmap32;
begin
  if Assigned(FBitmap) then
  begin
    FBitmap.Free;
    FBitmap := nil;
  end;
end;
{ @end $593D28 }

{ @routine $593D40 TOSWProcTextureNoise_SaveToFile }
procedure TOSWProcTextureNoise.SaveToFile(const FileName: AnsiString);
begin
end;
{ @end $593D40 }

{ @routine $593D44 TOSWProcTextureNoise_GetHeight }
function TOSWProcTextureNoise.GetHeight: Integer;
begin
  Result := FHeight;
end;
{ @end $593D44 }

{ @routine $593D48 TOSWProcTextureNoise_GetWidth }
function TOSWProcTextureNoise.GetWidth: Integer;
begin
  Result := FWidth;
end;
{ @end $593D48 }

{ @routine $593D4C TOSWProcTextureNoise_SetHeight }
procedure TOSWProcTextureNoise.SetHeight(Value: Integer);
begin
  if Value <> FHeight then
  begin
    FHeight := Value;
    if FHeight < 1 then FHeight := 1;
    Invalidate;
  end;
end;
{ @end $593D4C }

{ @routine $593D68 TOSWProcTextureNoise_SetWidth }
procedure TOSWProcTextureNoise.SetWidth(Value: Integer);
begin
  if Value <> FWidth then
  begin
    FWidth := Value;
    if FWidth < 1 then FWidth := 1;
    Invalidate;
  end;
end;
{ @end $593D68 }

{ @routine $593D84 TOSWProcTextureNoise_SetMinCut }
procedure TOSWProcTextureNoise.SetMinCut(Value: Byte);
begin
  if Value <> FMinCut then
  begin
    FMinCut := Value;
    Invalidate;
  end;
end;
{ @end $593D84 }

{ @routine $593D94 TOSWProcTextureNoise_SetNoiseSharpness }
procedure TOSWProcTextureNoise.SetNoiseSharpness(Value: Single);
begin
  if Value <> FSharpness then
  begin
    FSharpness := Value;
    if FSharpness > 1 then FSharpness := 1;
    Invalidate;
  end;
end;
{ @end $593D94 }

{ @routine $593DD0 TOSWProcTextureNoise_Assign }
procedure TOSWProcTextureNoise.Assign(Source: TPersistent);
begin
  if Assigned(Source) and (Source is TOSWProcTextureNoise) then
  begin
    FWidth := TOSWProcTextureNoise(Source).FWidth;
    FHeight := TOSWProcTextureNoise(Source).FHeight;
    FMinCut := TOSWProcTextureNoise(Source).FMinCut;
    FSharpness := TOSWProcTextureNoise(Source).FSharpness;
    Invalidate;
  end
  else
    inherited Assign(Source);
end;
{ @end $593DD0 }

procedure TOSWProcTextureNoise.NoiseAnimate(Speed: Single);
begin
  FNoiseAnimate := FNoiseAnimate + Speed;
  Invalidate;
end;

{ @routine $593EF4 TOSWProcTextureNoise_Noise }
function TOSWProcTextureNoise.Noise(Column, Row: Single): Single;

  // @nested $593E1C Smooth
  function Smooth(Value: Single): Single; // @addr $593E1C
  begin
    Result := Value * Value * (3 - 2 * Value);
  end;

  // @nested $593E4C Permutate
  function Permutate(Index: Integer): Integer; // @addr $593E4C
  begin
    Result := NoisePermutation[Index and $FF];
  end;

  // @nested $593E5C Index
  function Index(X, Y, Z: Integer): Integer; // @addr $593E5C
  begin
    Result := Permutate(X + Permutate(Y + Permutate(Z)));
  end;

  // @nested $593E80 Lattice
  function Lattice(X, Y, Z: Integer; Fx, Fy, Fz: Single): Single; // @addr $593E80
  var
    Offset: Integer;
  begin
    Offset := Index(X, Y, Z) * 3;
    Result := FGradients[Offset] * Fx + FGradients[Offset + 1] * Fy + FGradients[Offset + 2] * Fz;
  end;

  // @nested $593ED8 Lerp
  function Lerp(Weight, A, B: Single): Single; // @addr $593ED8
  begin
    Result := A + Weight * (B - A);
  end;

var
  X, Y, Z: Integer;
  Fx0, Fx1, Fy0, Fy1, Fz0, Fz1, Wx, Wy, Wz: Single;
  A, B, LowRow, HighRow, LowPlane, HighPlane: Single;
begin
  X := OSWGeometry.Floor(Column);
  Fx0 := Column - X;
  Fx1 := Fx0 - 1;
  Wx := Smooth(Fx0);
  Y := OSWGeometry.Floor(Row);
  Fy0 := Row - Y;
  Fy1 := Fy0 - 1;
  Wy := Smooth(Fy0);
  Z := OSWGeometry.Floor(FNoiseAnimate);
  Fz0 := FNoiseAnimate - Z;
  Fz1 := Fz0 - 1;
  Wz := Smooth(Fz0);
  A := Lattice(X, Y, Z, Fx0, Fy0, Fz0);
  B := Lattice(X + 1, Y, Z, Fx1, Fy0, Fz0);
  LowRow := Lerp(Wx, A, B);
  A := Lattice(X, Y + 1, Z, Fx0, Fy1, Fz0);
  B := Lattice(X + 1, Y + 1, Z, Fx1, Fy1, Fz0);
  HighRow := Lerp(Wx, A, B);
  LowPlane := Lerp(Wy, LowRow, HighRow);
  A := Lattice(X, Y, Z + 1, Fx0, Fy0, Fz1);
  B := Lattice(X + 1, Y, Z + 1, Fx1, Fy0, Fz1);
  LowRow := Lerp(Wx, A, B);
  A := Lattice(X, Y + 1, Z + 1, Fx0, Fy1, Fz1);
  B := Lattice(X + 1, Y + 1, Z + 1, Fx1, Fy1, Fz1);
  HighRow := Lerp(Wx, A, B);
  HighPlane := Lerp(Wy, LowRow, HighRow);
  Result := Lerp(Wz, LowPlane, HighPlane);
end;
{ @end $593EF4 }

{ @routine $594100 TOSWProcTextureNoiseTIE_Edit }
class function TOSWProcTextureNoiseTIE.Edit(Image: TOSWTextureImage): Boolean;
var
  NoiseImage: TOSWProcTextureNoise;
  Value: AnsiString;
  Separator: Integer;
begin
  NoiseImage := Image as TOSWProcTextureNoise;
  Value := InputDlg(TOSWProcTextureNoise.FriendlyName, 'Enter size',
    Format('%d x %d', [NoiseImage.Width, NoiseImage.Height]));
  Separator := Pos('x', Value);
  if Separator > 0 then
  begin
    NoiseImage.Width := StrToIntDef(Trim(Copy(Value, 1, Separator - 1)), 256);
    NoiseImage.Height := StrToIntDef(Trim(Copy(Value, Separator + 1, MaxInt)), 256);
    Value := InputDlg(TOSWProcTextureNoise.FriendlyName, 'Minimum Cut', IntToStr(NoiseImage.FMinCut));
    NoiseImage.FMinCut := StrToIntDef(Value, 0);
    Value := InputDlg(TOSWProcTextureNoise.FriendlyName, 'Noise Sharpness', FloatToStr(NoiseImage.FSharpness));
    NoiseImage.FSharpness := StrToFloatDef(Value, 0.9);
    Value := InputDlg(TOSWProcTextureNoise.FriendlyName, 'Generate Seamless Texture (0,1)',
      IntToStr(Ord(NoiseImage.FSeamless)));
    NoiseImage.FSeamless := Value <> '0';
    Result := True;
    NoiseImage.Invalidate;
  end
  else
  begin
    OSWCrossPlatform.InformationDlg('Invalid size');
    Result := False;
  end;
end;
{ @end $594100 }

initialization
  RegisterOSWTextureImageClass(TOSWProcTextureNoise);
  RegisterOSWTextureImageEditor(TOSWProcTextureNoise, TOSWProcTextureNoiseTIE);
finalization
  UnregisterOSWTextureImageEditor(TOSWProcTextureNoiseTIE);
end.
