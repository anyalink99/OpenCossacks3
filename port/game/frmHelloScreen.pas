unit frmHelloScreen;
{$I oc3.inc}

{ The start-up splash window: shows .\data\images\helloscreen.bmp centred on the screen; a 32-bit image gets a
  window region from its alpha channel (alpha >= $80). }

interface

uses Windows, SysUtils, Classes, Graphics, Controls, Forms, ExtCtrls;

type
  TformHelloScreen = class(TForm)
    Image: TImage;                                                      { 2F8 }
    procedure FormPaint(Sender: TObject);                               { 0x8D37FC }
  public
    constructor Create(AOwner: TComponent); override;                   { 0x8D34FC }
    procedure Sub_008D3700(B: TBitmap);                                 { window region from the alpha channel }
  end;

var
  HelloScreenFileName: AnsiString = '.\data\images\helloscreen.bmp';    { 0x8FB918 }
  formHelloScreen: TformHelloScreen = nil;                              { 0x905C68 }

function Sub_008D34BC: TformHelloScreen;         { the hello screen (created on first use) }
procedure Sub_008D34E0;                          { close the hello screen }

implementation

{$R *.lfm}

uses OSWApplicationFileIO, OSWGraphicsFormats;

{ 0x8D34BC }
function Sub_008D34BC: TformHelloScreen;
begin
  if formHelloScreen = nil then
    formHelloScreen := TformHelloScreen.Create(nil);
  Result := formHelloScreen;
end;

{ 0x8D34E0 }
procedure Sub_008D34E0;
begin
  if formHelloScreen <> nil then
  begin
    formHelloScreen.Free;
    formHelloScreen := nil;
  end;
end;

{ 0x8D34FC }
constructor TformHelloScreen.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Caption := 'Cossacks III';
  if not Sub_004C3618(HelloScreenFileName) then
    Hide
  else
    try
      TOSWGraphicFormats.Sub_004E659C(HelloScreenFileName, Image.Picture, 0);
      Width := Image.Picture.Width;
      Height := Image.Picture.Height;
      Left := Screen.Width div 2 - Width div 2;
      Top := Screen.Height div 2 - Height div 2;
      if (Image.Picture.Bitmap <> nil) and (Image.Picture.Bitmap.PixelFormat = pf32bit) then
        Sub_008D3700(Image.Picture.Bitmap);
    except
    end;
end;

{ 0x8D3700: one rectangle per run of opaque pixels; a run that reaches the last column is not added (as in the game) }
procedure TformHelloScreen.Sub_008D3700(B: TBitmap);
type
  TByteRow = array[0..MaxInt div 2] of Byte;
var
  X, Y, S: Integer;
  Rgn, T: HRGN;
  Row: ^TByteRow;
  RunOn: Boolean;
begin
  Rgn := CreateRectRgn(0, 0, 1, 1);
  for Y := 0 to B.Height - 1 do
  begin
    S := 0;
    RunOn := False;
    Row := B.ScanLine[Y];
    for X := 0 to B.Width - 1 do
    begin
      if (Row^[X * 4 + 3] >= $80) and (X <> B.Width - 1) then
      begin
        if not RunOn then
        begin
          RunOn := True;
          S := X;
        end;
      end
      else if RunOn then
      begin
        RunOn := False;
        T := CreateRectRgn(S, Y, X, Y + 1);
        CombineRgn(Rgn, Rgn, T, RGN_OR);
        DeleteObject(T);
      end;
    end;
  end;
  SetWindowRgn(Handle, Rgn, True);
end;

{ 0x8D37FC }
procedure TformHelloScreen.FormPaint(Sender: TObject);
begin
  if Image.Picture.Bitmap.Empty then
    Visible := False;
end;

finalization
  { 0x8D3824 }
  Sub_008D34E0;
  HelloScreenFileName := '';
end.
