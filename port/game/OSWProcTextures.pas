unit OSWProcTextures;
{$I oc3.inc}

{ Procedural noise texture image (unit OSWProcTextures, 0x593760..0x59442F): TOSWProcTextureNoise builds a
  grey-scale gradient-noise bitmap (optionally seamless, with a minimum cut and sharpness curve) and
  TOSWProcTextureNoiseTIE is its editor. Written from the disassembly of the game image; the float expressions
  keep the original evaluation order and the Single roundings of the original locals and parameters.
  Random/Randomize/RandSeed are the Delphi 7 ones (OC3Random): creating a noise image reseeds the global
  generator exactly as the game does. }

interface

uses
  Classes, SysUtils, OC3Random, OSWVectorTypes, OSWGraphics, OSWTexture;

type
  { VMT 0x5935B8, InstanceSize 0xC44 }
  TOSWProcTextureNoise = class(TOSWTextureImage)
  public
    FNoiseMap: TOSWBitmap32;                     { 28 }
    FWidth: Integer;                             { 2C }
    FHeight: Integer;                            { 30 }
    FMinCut: Byte;                               { 34 }
    FNoiseSharpness: Single;                     { 38 }
    FNoiseAnimate: Single;                       { 3C }
    FSeamless: Boolean;                          { 40 }
    FGradients: array[0..255] of TAffineVector;  { 44 }
    procedure UpdateNoise;                                              { 0x593A10 }
    function Noise(X, Y: Single): Single;                               { 0x593EF4 }
    procedure SetWidth(const Value: Integer);                           { 0x593D68 }
    procedure SetHeight(const Value: Integer);                          { 0x593D4C }
    procedure SetMinCut(const Value: Byte);                             { 0x593D84 }
    procedure SetNoiseSharpness(const Value: Single);                   { 0x593D94 }
    procedure SetSeamless(const Value: Boolean);                        { 0x593D14 }
  public
    constructor Create(AOwner: TPersistent); override;                  { 0x593760 }
    destructor Destroy; override;                                       { 0x593858 }
    procedure Assign(Source: TPersistent); override;                    { 0x593DD0 }
    function GetHeight: Integer; override;                              { 0x593D44 }
    function GetWidth: Integer; override;                               { 0x593D48 }
    procedure SaveToFile(const FileName: String); override;             { 0x593D40 (empty) }
    procedure LoadFromFile(const FileName: String); override;           { 0x593D24 (empty) }
    class function FriendlyName: String; override;                      { 0x593CAC }
    class function FriendlyDescription: String; override;               { 0x593CDC }
    function GetBitmap32(target: Cardinal): TOSWBitmap32; override;     { 0x593C6C }
    procedure ReleaseBitmap32; override;                                { 0x593D28 }
  published
    property Width: Integer read GetWidth write SetWidth default 128;
    property Height: Integer read GetHeight write SetHeight default 128;
    property MinCut: Byte read FMinCut write SetMinCut;
    property NoiseSharpness: Single read FNoiseSharpness write SetNoiseSharpness;
    property Seamless: Boolean read FSeamless write SetSeamless;
  end;

  { VMT 0x593744 }
  TOSWProcTextureNoiseTIE = class(TOSWTextureImageEditor)
  public
    class function Edit(ATexImage: TOSWTextureImage): Boolean; override; { 0x594100 }
  end;

implementation

uses
  D7StrFloat, D7FloatStr, OSWGeometry, OSWCrossPlatform;

const
  { 0x8F709C: permutation table of the gradient noise }
  cPerm: array[0..255] of Byte = (
    $E1, $9B, $D2, $6C, $AF, $C7, $DD, $90, $CB, $74, $46, $D5, $45, $9E, $21, $FC,
    $05, $52, $AD, $85, $DE, $8B, $AE, $1B, $09, $47, $5A, $F6, $4B, $82, $5B, $BF,
    $A9, $8A, $02, $97, $C2, $EB, $51, $07, $19, $71, $E4, $9F, $CD, $FD, $86, $8E,
    $F8, $41, $E0, $D9, $16, $79, $E5, $3F, $59, $67, $60, $68, $9C, $11, $C9, $81,
    $24, $08, $A5, $6E, $ED, $75, $E7, $38, $84, $D3, $98, $14, $B5, $6F, $EF, $DA,
    $AA, $A3, $33, $AC, $9D, $2F, $50, $D4, $B0, $FA, $57, $31, $63, $F2, $88, $BD,
    $A2, $73, $2C, $2B, $7C, $5E, $96, $10, $8D, $F7, $20, $0A, $C6, $DF, $FF, $48,
    $35, $83, $54, $39, $DC, $C5, $3A, $32, $D0, $0B, $F1, $1C, $03, $C0, $3E, $CA,
    $12, $D7, $99, $18, $4C, $29, $0F, $B3, $27, $2E, $37, $06, $80, $A7, $17, $BC,
    $6A, $22, $BB, $8C, $A4, $49, $70, $B6, $F4, $C3, $E3, $0D, $23, $4D, $C4, $B9,
    $1A, $C8, $E2, $77, $1F, $7B, $A8, $7D, $F9, $44, $B7, $E6, $B1, $87, $A0, $B4,
    $0C, $01, $F3, $94, $66, $A6, $26, $EE, $FB, $25, $F0, $7E, $40, $4A, $A1, $28,
    $B8, $95, $AB, $B2, $65, $42, $1D, $3B, $92, $3D, $FE, $6B, $2A, $56, $9A, $04,
    $EC, $E8, $78, $15, $E9, $D1, $2D, $62, $C1, $72, $4E, $13, $CE, $0E, $76, $7F,
    $30, $4F, $93, $55, $1E, $CF, $DB, $36, $58, $EA, $BE, $7A, $5F, $43, $8F, $6D,
    $89, $D6, $91, $5D, $5C, $64, $F5, $00, $D8, $BA, $3C, $53, $69, $61, $CC, $34
  );

{ 0x593E1C: smooth step t*t*(3 - 2t) }
function Smooth(T: Single): Single;
var
  A: Extended;
begin
  A := T * T;
  Result := A * (3 - 2 * T);
end;

{ 0x593E4C }
function Perm(X: Integer): Integer;
begin
  Result := cPerm[X and $FF];
end;

{ 0x593E5C }
function Index(I, J, K: Integer): Integer;
begin
  Result := Perm(I + Perm(J + Perm(K)));
end;

{ 0x593ED8: (B - A) * T + A }
function Lerp(T, A, B: Single): Single;
var
  E: Extended;
begin
  E := B - A;
  E := E * T;
  Result := E + A;
end;

{ TOSWProcTextureNoise }

{ 0x593760 }
constructor TOSWProcTextureNoise.Create(AOwner: TPersistent);
var
  I: Integer;
  Z, R, Theta: Single;
  E: Extended;
begin
  inherited Create(AOwner);
  FWidth := 128;
  FHeight := 128;
  FMinCut := 0;
  FNoiseSharpness := 0.99;
  FSeamless := False;
  Randomize;
  RandSeed := Random(10000);
  for I := 0 to 255 do
  begin
    E := Random * 2;
    Z := 1 - E;
    E := Z * Z;
    R := Sqrt(1 - E);
    Theta := Random * (2 * Pi);
    E := Cos(Theta);
    FGradients[I][0] := E * R;
    E := Sin(Theta);
    FGradients[I][1] := E * R;
    FGradients[I][2] := Z;
  end;
end;

{ 0x593858 }
destructor TOSWProcTextureNoise.Destroy;
begin
  ReleaseBitmap32;
  inherited Destroy;
end;

{ 0x593EF4; nested 0x593E80 Lattice }
function TOSWProcTextureNoise.Noise(X, Y: Single): Single;
var
  IX, IY, IZ: Integer;
  FX0, FX1, FY0, FY1, FZ0, FZ1, WX, WY, WZ: Single;
  VX0, VX1, VY0, VY1, VZ0, VZ1: Single;

  function Lattice(LX, LY, LZ: Integer; FX, FY, FZ: Single): Single;
  var
    G: Integer;
    E: Extended;
  begin
    G := Index(LX, LY, LZ);
    E := FGradients[G][0] * FX;
    E := E + FGradients[G][1] * FY;
    Result := E + FGradients[G][2] * FZ;
  end;

begin
  IX := Sub_004A6AA0(X);
  FX0 := X - IX;
  FX1 := FX0 - 1;
  WX := Smooth(FX0);
  IY := Sub_004A6AA0(Y);
  FY0 := Y - IY;
  FY1 := FY0 - 1;
  WY := Smooth(FY0);
  IZ := Sub_004A6AA0(FNoiseAnimate);
  FZ0 := FNoiseAnimate - IZ;
  FZ1 := FZ0 - 1;
  WZ := Smooth(FZ0);

  VX0 := Lattice(IX, IY, IZ, FX0, FY0, FZ0);
  VX1 := Lattice(IX + 1, IY, IZ, FX1, FY0, FZ0);
  VY0 := Lerp(WX, VX0, VX1);
  VX0 := Lattice(IX, IY + 1, IZ, FX0, FY1, FZ0);
  VX1 := Lattice(IX + 1, IY + 1, IZ, FX1, FY1, FZ0);
  VY1 := Lerp(WX, VX0, VX1);
  VZ0 := Lerp(WY, VY0, VY1);

  VX0 := Lattice(IX, IY, IZ + 1, FX0, FY0, FZ1);
  VX1 := Lattice(IX + 1, IY, IZ + 1, FX1, FY0, FZ1);
  VY0 := Lerp(WX, VX0, VX1);
  VX0 := Lattice(IX, IY + 1, IZ + 1, FX0, FY1, FZ1);
  VX1 := Lattice(IX + 1, IY + 1, IZ + 1, FX1, FY1, FZ1);
  VY1 := Lerp(WX, VX0, VX1);
  VZ1 := Lerp(WY, VY0, VY1);

  Result := Lerp(WZ, VZ0, VZ1);
end;

{ 0x593A10; nested 0x593884 (seamless tiling noise) }
procedure TOSWProcTextureNoise.UpdateNoise;
var
  X, Y: Integer;
  Line: PByteArray;
  V: Single;
  E1, E2, E3: Extended;
  B, D: Integer;

  function SeamlessNoise(F: Single): Single;
  var
    WH, T28, T38, T48, T54, T68: Extended;
    A, C: Single;
  begin
    WH := GetWidth * GetHeight;
    A := Noise(X / F, Y / F);
    T28 := (GetWidth - X) * A;
    T38 := (GetHeight - Y) * T28;
    T48 := Noise((X - GetWidth) / F, Y / F) * X;
    T54 := (GetHeight - Y) * T48 + T38;
    T68 := Noise((X - GetWidth) / F, (Y - GetHeight) / F) * X;
    T68 := T68 * Y;
    T68 := T68 + T54;
    C := Noise(X / F, (Y - GetHeight) / F);
    T28 := (GetWidth - X) * C;
    T28 := T28 * Y;
    T28 := T28 + T68;
    Result := T28 / WH;
  end;

begin
  for Y := 0 to FNoiseMap.FHeight - 1 do
  begin
    Line := PByteArray(FNoiseMap.Sub_004C2750(Y));
    for X := 0 to FNoiseMap.FWidth - 1 do
    begin
      V := 0;
      case Ord(FSeamless) of
        0:
          begin
            E1 := Noise(X / 8, Y / 8) / 2;
            E2 := Noise(X / 16, Y / 16) + E1;
            E3 := Noise(X / 4, Y / 4) / 4 + E2;
            V := Noise(X / 2, Y / 2) / 8 + E3;
          end;
        1:
          begin
            E1 := SeamlessNoise(8) / 2;
            E2 := SeamlessNoise(16) + E1;
            E3 := SeamlessNoise(4) / 4 + E2;
            V := SeamlessNoise(2) / 8 + E3;
          end;
      end;
      B := Sub_004A6A5C((V + 1) * 255 / 2);
      if FMinCut > 0 then
      begin
        D := (B and $FF) - FMinCut;
        if D < 0 then
          B := 0
        else
          B := 255 - (Sub_004A6A5C(Sub_004A63E4(FNoiseSharpness, D) * 255) and $FF);
      end;
      Line^[X * 4] := Byte(B);
      Line^[X * 4 + 1] := Byte(B);
      Line^[X * 4 + 2] := Byte(B);
      Line^[X * 4 + 3] := Byte(B);
    end;
  end;
end;

{ 0x593C6C }
function TOSWProcTextureNoise.GetBitmap32(target: Cardinal): TOSWBitmap32;
begin
  if FNoiseMap = nil then
  begin
    FNoiseMap := TOSWBitmap32.Create;
    FNoiseMap.Sub_004C26F8(FWidth);
    FNoiseMap.Sub_004C272C(FHeight);
    UpdateNoise;
  end;
  Result := FNoiseMap;
end;

{ 0x593CAC }
class function TOSWProcTextureNoise.FriendlyName: String;
begin
  Result := 'Procedural Noise';
end;

{ 0x593CDC }
class function TOSWProcTextureNoise.FriendlyDescription: String;
begin
  Result := 'Procedural Noise (Animated)';
end;

{ 0x593D14 }
procedure TOSWProcTextureNoise.SetSeamless(const Value: Boolean);
begin
  if Value <> FSeamless then
  begin
    FSeamless := Value;
    Invalidate;
  end;
end;

{ 0x593D24 }
procedure TOSWProcTextureNoise.LoadFromFile(const FileName: String);
begin
end;

{ 0x593D28 }
procedure TOSWProcTextureNoise.ReleaseBitmap32;
begin
  if FNoiseMap <> nil then
  begin
    FNoiseMap.Free;
    FNoiseMap := nil;
  end;
end;

{ 0x593D40 }
procedure TOSWProcTextureNoise.SaveToFile(const FileName: String);
begin
end;

{ 0x593D44 }
function TOSWProcTextureNoise.GetHeight: Integer;
begin
  Result := FHeight;
end;

{ 0x593D48 }
function TOSWProcTextureNoise.GetWidth: Integer;
begin
  Result := FWidth;
end;

{ 0x593D4C }
procedure TOSWProcTextureNoise.SetHeight(const Value: Integer);
begin
  if Value <> FHeight then
  begin
    FHeight := Value;
    if FHeight < 1 then
      FHeight := 1;
    Invalidate;
  end;
end;

{ 0x593D68 }
procedure TOSWProcTextureNoise.SetWidth(const Value: Integer);
begin
  if Value <> FWidth then
  begin
    FWidth := Value;
    if FWidth < 1 then
      FWidth := 1;
    Invalidate;
  end;
end;

{ 0x593D84 }
procedure TOSWProcTextureNoise.SetMinCut(const Value: Byte);
begin
  if Value <> FMinCut then
  begin
    FMinCut := Value;
    Invalidate;
  end;
end;

{ 0x593D94 }
procedure TOSWProcTextureNoise.SetNoiseSharpness(const Value: Single);
begin
  if Value <> FNoiseSharpness then
  begin
    FNoiseSharpness := Value;
    if FNoiseSharpness > 1 then
      FNoiseSharpness := 1;
    Invalidate;
  end;
end;

{ 0x593DD0 (Seamless is not copied, as in the game) }
procedure TOSWProcTextureNoise.Assign(Source: TPersistent);
begin
  if Assigned(Source) and (Source is TOSWProcTextureNoise) then
  begin
    FWidth := TOSWProcTextureNoise(Source).FWidth;
    FHeight := TOSWProcTextureNoise(Source).FHeight;
    FMinCut := TOSWProcTextureNoise(Source).FMinCut;
    FNoiseSharpness := TOSWProcTextureNoise(Source).FNoiseSharpness;
    Invalidate;
  end
  else
    inherited Assign(Source);
end;

{ TOSWProcTextureNoiseTIE }

{ 0x594100 }
class function TOSWProcTextureNoiseTIE.Edit(ATexImage: TOSWTextureImage): Boolean;
var
  ProcTex: TOSWProcTextureNoise;
  Res: String;
  P: Integer;
  Ext: Extended;
begin
  ProcTex := ATexImage as TOSWProcTextureNoise;
  Res := Sub_00891340(TOSWProcTextureNoise.FriendlyName, 'Enter size',
    Format('%d x %d', [ProcTex.GetWidth, ProcTex.GetHeight]));
  P := Pos('x', Res);
  if P > 0 then
  begin
    ProcTex.SetWidth(D7StrToIntDef(Trim(Copy(Res, 1, P - 1)), 256));
    ProcTex.SetHeight(D7StrToIntDef(Trim(Copy(Res, P + 1, MaxInt)), 256));
    Res := Sub_00891340(TOSWProcTextureNoise.FriendlyName, 'Minimum Cut', IntToStr(ProcTex.FMinCut));
    ProcTex.FMinCut := Byte(D7StrToIntDef(Res, 0));
    Ext := ProcTex.FNoiseSharpness;
    { 0x594256: FloatToStr (FPC's FloatToStrF(ffGeneral, 15) writes 1E-5..1E-4 fixed and rounds once) }
    Res := Sub_00891340(TOSWProcTextureNoise.FriendlyName, 'Noise Sharpness', D7FloatToStr(Ext));
    ProcTex.FNoiseSharpness := D7StrToFloatDef(Res, 0.9);
    Res := Sub_00891340(TOSWProcTextureNoise.FriendlyName, 'Generate Seamless Texture (0,1)',
      IntToStr(Ord(ProcTex.FSeamless)));
    ProcTex.FSeamless := Res <> '0';
    ProcTex.Invalidate;
    Result := True;
  end
  else
  begin
    Sub_00891338('Invalid size');
    Result := False;
  end;
end;

initialization
  { 0x59440C }
  Sub_004E9868(TOSWProcTextureNoise);
  Sub_004E97E4(TOSWProcTextureNoise, TOSWProcTextureNoiseTIE);

finalization
  { 0x5943D0 }
  Sub_004E9830(TOSWProcTextureNoiseTIE);

end.
