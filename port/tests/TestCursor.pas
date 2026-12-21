unit TestCursor;
{ The cursors of the game come from 32-bit images with an alpha channel (data\cursors\cursors.lib, FileIcon):
  transparent where the alpha is 0. The mask given to CreateIconIndirect came out black everywhere and the cursor
  was drawn on a black square. Drawn on white, a cursor must leave the transparent pixels white. }

{$I oc3.inc}

interface

uses
  Windows, Classes, SysUtils, Graphics, fpcunit, testregistry, XCursor;

type
  TTestCursor = class(TTestCase)
  private
    procedure CheckDrawn(Image: TBitmap; const What: String; MaxCovered: Integer);
  published
    procedure TestTransparentPixelsStayTransparent;
    procedure TestCursorOfTheGame;
  end;

implementation

{ draws the cursor of Image on white; every pixel of alpha 0 must stay white (but MaxCovered: game images keep a
  few nearly black colours there, which the cursor's XOR turns into nearly white), the others take the colour }
procedure TTestCursor.CheckDrawn(Image: TBitmap; const What: String; MaxCovered: Integer);
var
  H: HCURSOR;
  DC, M: HDC;
  Bmp: HBITMAP;
  Old: HGDIOBJ;
  X, Y, Kept, Covered, Coloured, Opaque: Integer;
  P: PByteArray;
  C: COLORREF;
begin
  H := CursorFromImage(Image, 0, 0);
  AssertTrue(What + ': cursor made', H <> 0);
  DC := GetDC(0);
  M := CreateCompatibleDC(DC);
  Bmp := CreateCompatibleBitmap(DC, Image.Width, Image.Height);
  Old := SelectObject(M, Bmp);
  try
    PatBlt(M, 0, 0, Image.Width, Image.Height, WHITENESS);
    DrawIconEx(M, 0, 0, H, Image.Width, Image.Height, 0, 0, DI_NORMAL);
    Kept := 0; Covered := 0; Coloured := 0; Opaque := 0;
    for Y := 0 to Image.Height - 1 do
    begin
      P := PByteArray(Image.ScanLine[Y]);
      for X := 0 to Image.Width - 1 do
      begin
        C := GetPixel(M, X, Y);
        if P^[X * 4 + 3] = 0 then
        begin
          if C = $FFFFFF then Inc(Kept) else Inc(Covered);
        end
        else
        begin
          Inc(Opaque);
          if C = COLORREF(Windows.RGB(P^[X * 4 + 2], P^[X * 4 + 1], P^[X * 4])) then Inc(Coloured);
        end;
      end;
    end;
  finally
    SelectObject(M, Old);
    DeleteObject(Bmp);
    DeleteDC(M);
    ReleaseDC(0, DC);
    DestroyCursor(H);
  end;
  AssertTrue(What + ': transparent pixels', Kept > 0);
  AssertTrue(Format('%s: %d transparent pixels covered', [What, Covered]), Covered <= MaxCovered);
  AssertEquals(What + ': opaque pixels in their colour', Opaque, Coloured);
end;

procedure TTestCursor.TestTransparentPixelsStayTransparent;
var
  B: TBitmap;
  X, Y: Integer;
  P: PByteArray;
begin
  B := TBitmap.Create;
  try
    B.PixelFormat := pf32bit;
    B.Width := 32;
    B.Height := 32;
    for Y := 0 to 31 do
    begin
      P := PByteArray(B.ScanLine[Y]);
      for X := 0 to 31 do
        if X < Y then
        begin                                            { an opaque red triangle }
          P^[X * 4] := 0; P^[X * 4 + 1] := 0; P^[X * 4 + 2] := 200; P^[X * 4 + 3] := 255;
        end
        else
        begin                                            { transparent black }
          P^[X * 4] := 0; P^[X * 4 + 1] := 0; P^[X * 4 + 2] := 0; P^[X * 4 + 3] := 0;
        end;
    end;
    CheckDrawn(B, 'triangle', 0);
  finally
    B.Free;
  end;
end;

procedure TTestCursor.TestCursorOfTheGame;
var
  Dir, F: String;
  B: TBitmap;
begin
  Dir := GetEnvironmentVariable('OC3_GAME_DIR');
  F := IncludeTrailingPathDelimiter(Dir) + 'data\cursors\textures\bmp\default.bmp';
  if (Dir = '') or not FileExists(F) then
    Exit;                                                { skipped without the game's files }
  B := TBitmap.Create;
  try
    B.LoadFromFile(F);
    CheckDrawn(B, 'default.bmp', 60);
  finally
    B.Free;
  end;
end;

initialization
  RegisterTest(TTestCursor);
end.
