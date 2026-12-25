unit frmHelloScreen;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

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

procedure TFormHelloScreen.FormPaint(Sender: TObject); {@006DD9A4}
begin
end;

constructor TFormHelloScreen.Create(AOwner: TComponent); {@006DD6A4}
begin
end;

procedure TFormHelloScreen.CreateRegionFromBitmap(Bitmap: TBitmap); {@006DD8A8}
begin
end;

function FormHelloScreen: TFormHelloScreen; {@006DD664}
begin
end;

procedure ReleaseFormHelloScreen; {@006DD688}
begin
end;

end.
