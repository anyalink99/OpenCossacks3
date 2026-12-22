unit TestGraphicsGuards;
{ Reads past the buffers of the graphics in the original (render only, no effect on the simulation): the port
  stays inside them. The bytes the compressed upload of a DDS image reads (at least one block for each mip level),
  and the last pixel of a normal map made without wrapping. }

{$I oc3.inc}

interface

uses
  Classes, SysUtils, fpcunit, testregistry;

type
  TTestGraphicsGuards = class(TTestCase)
  published
    procedure TestDDSUploadBytes;
    procedure TestNormalMapLastPixel;
  end;

implementation

uses
  DDS, OSWGraphics;

procedure TTestGraphicsGuards.TestDDSUploadBytes;
begin
  { pfx/textures/firepalette.dds: DXT1 256 x 4, 9 levels, linear size 512: the file's data are 512 x 2 = 1024
    bytes, the levels of 2 x 1 and 1 x 1 are one block each }
  AssertEquals('firepalette', 1032, DDSUploadBytes(256, 4, 9, 8));
  AssertEquals('no mip levels: level 0', 64 * 64 * 16, DDSUploadBytes(256, 256, 0, 16));
  { a square texture: the levels fit the doubled linear size }
  AssertEquals('256 x 256 DXT5, 9 levels', 87408, DDSUploadBytes(256, 256, 9, 16));
  AssertTrue('within 2 x level 0', DDSUploadBytes(256, 256, 9, 16) <= 2 * 64 * 64 * 16);
end;

procedure TTestGraphicsGuards.TestNormalMapLastPixel;
var
  B: TOSWBitmap32;
  P: PByte;
  I: Integer;
const
  Green: array[0..3] of Byte = (0, 0, 10, 50);
begin
  B := TOSWBitmap32.Create;
  try
    B.Sub_004C26F8(4);
    B.Sub_004C272C(1);
    P := PByte(B.Data);
    for I := 0 to 3 do
    begin
      P[I * 4] := 0;
      P[I * 4 + 1] := Green[I];
      P[I * 4 + 2] := 0;
      P[I * 4 + 3] := 255;
    end;
    B.Sub_004C2BB8(1, False, False);
    P := PByte(B.Data);
    { the last pixel's slope is taken from the pixel itself (10 - 50): strongly negative, red near 0; a byte past
      the image would give 10 - x }
    AssertTrue('last pixel red: ' + IntToStr(P[12]), P[12] < 16);
    AssertEquals('alpha', 255, P[15]);
    { the pixel before it, as the original: 0 - 10 }
    AssertTrue('third pixel red: ' + IntToStr(P[8]), P[8] < 128);
  finally
    B.Free;
  end;
end;

initialization
  RegisterTest(TTestGraphicsGuards);
end.
