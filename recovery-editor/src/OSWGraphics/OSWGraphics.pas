unit OSWGraphics;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWContext, OSWMisc, OSWVectorTypes;

type
  TOSWBitmap32 = class;
  POSWPixel32Array = ^TOSWPixel32Array;
  TOSWPixel32 = record
    r: Byte;
    g: Byte;
    b: Byte;
    a: Byte;
  end;
  TOSWPixel32Array = array[0..268435455] of TOSWPixel32;
  TOSWPixel24 = record
    r: Byte;
    g: Byte;
    b: Byte;
  end;

  { InstanceSize 24 }
  TOSWBitmap32 = class(TPersistent)
  public
    FData: POSWPixel32Array; // +4
    FWidth: Integer; // +8
    FHeight: Integer; // +C
    FDataSize: Integer; // +10
    FVerticalReverseOnAssignFromBitmap: Boolean; // +14
    constructor Create; // @004D346C
    destructor Destroy; override; // @004D34A4
    procedure SetSize(Index, Index2: Integer);
    procedure Assign(Source: TPersistent); override; // @004D34DC
    procedure AssignFrom24BitsBitmap(ABitmap: TBitmap); // @004D36B0
    procedure AssignFromBitmap24WithoutRGBSwap(AValue: TBitmap);
    procedure AssignFrom32BitsBitmap(ABitmap: TBitmap); // @004D3780
    procedure AssignFromTexture2d(AValue: Cardinal); overload;
    procedure AssignFromTexture2d(ATextureHandle: TOSWTextureHandle); overload;
    function Create32BitsBitmap(ABitmap: TBitmap): TBitmap; // @004D3854
    function IsEmpty: Boolean; // @004D393C
    procedure SetWidth(Value: Integer); // @004D3950
    procedure SetHeight(Value: Integer); // @004D3984
    function GetScanLine(Index: Integer): POSWPixel32Array; // @004D39A8
    procedure SetAlphaFromIntensity; // @004D39B4
    procedure SetAlphaTransparentForColor(const AColor: TColor); overload; // @004D39FC
    procedure SetAlphaTransparentForColor(const AColor: TOSWPixel32); overload; // @004D3A3C
    procedure SetAlphaTransparentForColor(const AColor: TOSWPixel24); overload; // @004D3A70 ?
    procedure SetAlphaToValue(const AValue: Byte); // @004D3AC0
    procedure SetAlphaToFloatValue(Value: Single);
    procedure InvertAlpha; // @004D3AE8
    procedure SqrtAlpha; // @004D3B14
    procedure BrightnessCorrection(const Factor: Single); // @004D3B68
    procedure GammaCorrection(const Gamma: Single); // @004D3B90
    procedure DownSampleByFactor2;
    procedure RegisterAsOpenGLTexture(Target: Cardinal; MinFilter: TGLMinFilter; TexFormat: Integer); overload; // @004D3BB8
    procedure RegisterAsOpenGLTexture(Target: Cardinal; MinFilter: TGLMinFilter; TexFormat: Integer; out Width, Height: Integer); overload; // @004D3BFC
    procedure ReadPixels(const Area: TRect); // @004D3DC0
    procedure ReadDepth(const Rect: TRect);
    procedure DepthToLinearized(ZNear, ZFar: Single);
    procedure LinearizedDepthToMask;
    procedure DepthToNonLinearizED;
    procedure DrawPixels(Value, Value2: Single);
    procedure GrayScaleToNormalMap(const Scale: Single; WrapX, WrapY: Boolean); // @004D3F5C
    procedure NormalizeNormalMap;
    property ScanLine[Index: Integer]: POSWPixel32Array read GetScanLine; // ?
    property Data: POSWPixel32Array read FData write FData;
    property DataSize: Integer read FDataSize write FDataSize;
    property Height: Integer read FHeight write SetHeight;
    property VerticalReverseOnAssignFromBitmap: Boolean read FVerticalReverseOnAssignFromBitmap write FVerticalReverseOnAssignFromBitmap; // ?
    property Width: Integer read FWidth write SetWidth;
    property AlphaToValue: Byte write SetAlphaToValue; // ?
  end;

procedure GammaCorrectRGBArray(Base: Pointer; PixelCount: Integer; Gamma: Single); // @004D3298
procedure BrightenRGBArray(Base: Pointer; PixelCount: Integer; Factor: Single); // @004D3380
procedure BGR24ToRGBA32(Src, Dest: Pointer; PixelCount: Integer); // @004D3410
procedure BGRA32ToRGBA32(Src, Dest: Pointer; PixelCount: Integer); // @004D344C

implementation

uses
  OSWOpenGL, OSWGeometry;

constructor TOSWBitmap32.Create; {@004D346C}
begin
end;

destructor TOSWBitmap32.Destroy; {@004D34A4}
begin
end;

procedure TOSWBitmap32.SetSize(Index, Index2: Integer);
begin
end;

procedure TOSWBitmap32.Assign(Source: TPersistent); {@004D34DC}
begin
end;

procedure TOSWBitmap32.AssignFrom24BitsBitmap(ABitmap: TBitmap); {@004D36B0}
begin
end;

procedure TOSWBitmap32.AssignFromBitmap24WithoutRGBSwap(AValue: TBitmap);
begin
end;

procedure TOSWBitmap32.AssignFrom32BitsBitmap(ABitmap: TBitmap); {@004D3780}
begin
end;

procedure TOSWBitmap32.AssignFromTexture2d(AValue: Cardinal);
begin
end;

procedure TOSWBitmap32.AssignFromTexture2d(ATextureHandle: TOSWTextureHandle);
begin
end;

function TOSWBitmap32.Create32BitsBitmap(ABitmap: TBitmap): TBitmap; {@004D3854}
begin
end;

function TOSWBitmap32.IsEmpty: Boolean; {@004D393C}
begin
end;

procedure TOSWBitmap32.SetWidth(Value: Integer); {@004D3950}
begin
end;

procedure TOSWBitmap32.SetHeight(Value: Integer); {@004D3984}
begin
end;

function TOSWBitmap32.GetScanLine(Index: Integer): POSWPixel32Array; {@004D39A8}
begin
end;

procedure TOSWBitmap32.SetAlphaFromIntensity; {@004D39B4}
begin
end;

procedure TOSWBitmap32.SetAlphaTransparentForColor(const AColor: TColor); {@004D39FC}
begin
end;

procedure TOSWBitmap32.SetAlphaTransparentForColor(const AColor: TOSWPixel32); {@004D3A3C}
begin
end;

procedure TOSWBitmap32.SetAlphaTransparentForColor(const AColor: TOSWPixel24); {@004D3A70}
begin
end;

procedure TOSWBitmap32.SetAlphaToValue(const AValue: Byte); {@004D3AC0}
begin
end;

procedure TOSWBitmap32.SetAlphaToFloatValue(Value: Single);
begin
end;

procedure TOSWBitmap32.InvertAlpha; {@004D3AE8}
begin
end;

procedure TOSWBitmap32.SqrtAlpha; {@004D3B14}
begin
end;

procedure TOSWBitmap32.BrightnessCorrection(const Factor: Single); {@004D3B68}
begin
end;

procedure TOSWBitmap32.GammaCorrection(const Gamma: Single); {@004D3B90}
begin
end;

procedure TOSWBitmap32.DownSampleByFactor2;
begin
end;

procedure TOSWBitmap32.RegisterAsOpenGLTexture(Target: Cardinal; MinFilter: TGLMinFilter; TexFormat: Integer); {@004D3BB8}
begin
end;

procedure TOSWBitmap32.RegisterAsOpenGLTexture(Target: Cardinal; MinFilter: TGLMinFilter; TexFormat: Integer; out Width, Height: Integer); {@004D3BFC}
begin
end;

procedure TOSWBitmap32.ReadPixels(const Area: TRect); {@004D3DC0}
begin
end;

procedure TOSWBitmap32.ReadDepth(const Rect: TRect);
begin
  FWidth := (Rect.Right - Rect.Left) and $FFFC;
  FHeight := Rect.Bottom - Rect.Top;
  FDataSize := FWidth * FHeight * 4;
  ReallocMem(FData, FDataSize);
  glReadPixels(0, 0, FWidth, FHeight, GL_DEPTH_COMPONENT, GL_FLOAT, FData);
end;

procedure TOSWBitmap32.DepthToLinearized(ZNear, ZFar: Single);
var
  I: Integer;
  Depth, Linear: Single;
  Value: Byte;
begin
  for I := 0 to FDataSize div 4 - 1 do
  begin
    Depth := PSingle(@FData[I])^;
    Linear := (2 * ZNear) / (ZFar + ZNear - Depth * (ZFar - ZNear));
    Value := Round(ClampValue(Linear * 255, 0, 255));
    FData[I].r := Value;
    FData[I].g := Value;
    FData[I].b := Value;
    FData[I].a := 255;
  end;
end;

procedure TOSWBitmap32.LinearizedDepthToMask;
var
  I: Integer;
begin
  for I := 0 to FDataSize div 4 - 1 do
    if (FData[I].r <> 255) or (FData[I].g <> 255) or (FData[I].b <> 255) then
    begin
      FData[I].r := 255;
      FData[I].g := 255;
      FData[I].b := 255;
    end
    else
    begin
      FData[I].r := 0;
      FData[I].g := 0;
      FData[I].b := 0;
    end;
end;

procedure TOSWBitmap32.DepthToNonLinearizED;
begin
end;

procedure TOSWBitmap32.DrawPixels(Value, Value2: Single);
begin
end;

procedure TOSWBitmap32.GrayScaleToNormalMap(const Scale: Single; WrapX, WrapY: Boolean); {@004D3F5C}
begin
end;

procedure TOSWBitmap32.NormalizeNormalMap;
begin
end;

procedure GammaCorrectRGBArray(Base: Pointer; PixelCount: Integer; Gamma: Single); {@004D3298}
begin
end;

procedure BrightenRGBArray(Base: Pointer; PixelCount: Integer; Factor: Single); {@004D3380}
begin
end;

procedure BGR24ToRGBA32(Src, Dest: Pointer; PixelCount: Integer); {@004D3410}
begin
end;

procedure BGRA32ToRGBA32(Src, Dest: Pointer; PixelCount: Integer); {@004D344C}
begin
end;

end.
