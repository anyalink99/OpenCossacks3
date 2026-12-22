unit TestRegistrations;
{ What the units of the game register at the start: the interface classes the scripts create by name
  (AddNewElementByClassNameParent) and the picture formats. TXGroupHUDCollection was missing: no icons over deposits
  and buildings. TTGAImage was missing: pictures in .tga files stayed empty. }

{$I oc3.inc}

interface

uses
  Classes, SysUtils, Graphics, fpcunit, testregistry, OSWGui, OSWGraphicsFormats, OSWVectorTypes, tga, XButton, XGroupGUI,
  XEditControl, XGui, XGuiBackground, XGuiComboBox, XGuiLayer, XGuiPageControl, XGuiScroll, XWorld;

type
  TTestRegistrations = class(TTestCase)
  published
    procedure TestInterfaceClasses;
    procedure TestPictureFormats;
    procedure TestTgaPicture;
    procedure TestStartValues;
  end;

implementation

{ the 15 calls of 0x867F3C in the original }
procedure TTestRegistrations.TestInterfaceClasses;
const
  Names: array[0..14] of string = ('TOSWDummyGuiControl', 'TOSWBaseGuiControl', 'TOSWBaseGuiTextControl',
    'TOSWImageGuiControl', 'TXEditControl', 'TXGUICameraControl', 'TXGuiBackground', 'TXGuiListBox', 'TXGuiComboBox',
    'TXGuiLayer', 'TXGuiPageControl', 'TXGuiHScroll', 'TXGuiVScroll', 'TXButton', 'TXGroupHUDCollection');
var
  I: Integer;
  C: TClass;
begin
  for I := 0 to High(Names) do
  begin
    C := Sub_00867F78(Names[I]);
    AssertTrue(Names[I] + ' is registered', C <> nil);
    AssertTrue(Names[I] + ' is itself', SameText(C.ClassName, Names[I]));
  end;
end;

procedure TTestRegistrations.TestPictureFormats;
begin
  AssertTrue('bmp', TOSWGraphicFormats.Sub_004E6450('bmp') <> nil);
  AssertTrue('jpg', TOSWGraphicFormats.Sub_004E6450('jpg') <> nil);
  AssertTrue('tga', TOSWGraphicFormats.Sub_004E6494('.\data\env\flares\textures\day01.rays.TGA') = TTGAImage);
end;

{ a picture of 2 x 2 points, the lower row first in the file, read as the textures read it }
procedure TTestRegistrations.TestTgaPicture;
const
  Data: array[0..29] of Byte = (0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 2, 0, 24, 0,
    1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12);
var
  S: TMemoryStream;
  P: TPicture;
  Name: string;
begin
  Name := GetTempDir + 'oc3test_' + IntToStr(GetProcessID) + '.tga';
  S := TMemoryStream.Create;
  P := TPicture.Create;
  try
    S.Write(Data, SizeOf(Data));
    S.SaveToFile(Name);
    AssertTrue('the picture is read', TOSWGraphicFormats.Sub_004E659C(Name, P, 0));
    AssertEquals('width', 2, P.Graphic.Width);
    AssertEquals('height', 2, P.Graphic.Height);
    AssertEquals('lower left', $010203, Integer(ColorToRGB(P.Bitmap.Canvas.Pixels[0, 1])));
    AssertEquals('upper right', $0A0B0C, Integer(ColorToRGB(P.Bitmap.Canvas.Pixels[1, 0])));
  finally
    P.Free;
    S.Free;
    SysUtils.DeleteFile(Name);
  end;
end;

{ 0x541840 sets these four bytes }
procedure TTestRegistrations.TestStartValues;
begin
  AssertTrue('a new block of path cells has changed', G008F6140.Changed);
  AssertFalse(G008F6140.Blocked);
  AssertFalse(G008F6144.Changed);
  AssertFalse(G008F6144.Blocked);
end;

initialization
  RegisterTest(TTestRegistrations);
end.
