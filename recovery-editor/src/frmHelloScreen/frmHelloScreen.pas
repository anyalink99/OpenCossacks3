unit frmHelloScreen;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, ExtCtrls;

type
  TFormHelloScreen = class(TForm)
    Image: TImage;
    procedure FormPaint(Sender: TObject);
  public
    constructor Create(AOwner: TComponent); override;
    // Cuts the window to the pixels of a 32 bit image with an alpha value of at least 128
    procedure CreateRegionFromBitmap(Bitmap: TBitmap);
  end;

var
  vHelloBitmapFile: string = '.\data\images\helloscreen.bmp';

function FormHelloScreen: TFormHelloScreen;
procedure ReleaseFormHelloScreen;

implementation

uses
  OSWApplicationFileIO, OSWGraphicsFormats;

{$R *.dfm}

var
  vFormHelloScreen: TFormHelloScreen;

function FormHelloScreen: TFormHelloScreen;
begin
  if vFormHelloScreen = nil then
    vFormHelloScreen := TFormHelloScreen.Create(nil);
  Result := vFormHelloScreen;
end;

procedure ReleaseFormHelloScreen;
begin
  if vFormHelloScreen <> nil then
  begin
    vFormHelloScreen.Free;
    vFormHelloScreen := nil;
  end;
end;

constructor TFormHelloScreen.Create(AOwner: TComponent);
var
  Bitmap: TBitmap;
begin
  try
    inherited Create(AOwner);
    Caption := 'Cossacks III';
    if not FileStreamExists(vHelloBitmapFile) then
      Hide
    else
      try
        Bitmap := nil;
        try
          TOSWGraphicFormats.LoadPictureFromFileStream(vHelloBitmapFile, Image.Picture);
          Width := Image.Picture.Width;
          Height := Image.Picture.Height;
          Left := Screen.Width div 2 - Width div 2;
          Top := Screen.Height div 2 - Height div 2;
          if (Image.Picture.Bitmap <> nil) and (Image.Picture.Bitmap.PixelFormat = pf32bit) then
            CreateRegionFromBitmap(Image.Picture.Bitmap);
        finally
          Bitmap.Free;
        end;
      except
      end;
  finally
  end;
end;

procedure TFormHelloScreen.CreateRegionFromBitmap(Bitmap: TBitmap);
var
  X, Y, Start: Integer;
  Region, Run: HRGN;
  Line: PByteArray;
  InsideRun: Boolean;
begin
  Region := CreateRectRgn(0, 0, 1, 1);
  with Bitmap do
    for Y := 0 to Height - 1 do
    begin
      Start := 0;
      InsideRun := False;
      Line := ScanLine[Y];
      for X := 0 to Width - 1 do
      begin
        if (Line[X * 4 + 3] >= 128) and (X <> Width - 1) then
        begin
          if not InsideRun then
          begin
            InsideRun := True;
            Start := X;
          end;
          Continue;
        end;
        if InsideRun then
        begin
          InsideRun := False;
          Run := CreateRectRgn(Start, Y, X, Y + 1);
          CombineRgn(Region, Region, Run, RGN_OR);
          DeleteObject(Run);
        end;
      end;
    end;
  SetWindowRgn(Handle, Region, True);
end;

procedure TFormHelloScreen.FormPaint(Sender: TObject);
begin
  if Image.Picture.Bitmap.Empty then
    Visible := False;
end;

initialization

finalization
  ReleaseFormHelloScreen;

end.
