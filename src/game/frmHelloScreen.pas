unit frmHelloScreen;

interface

uses Classes, ExtCtrls, Forms, {$IFDEF LINUX}LCLType, LCLIntf{$ELSE}Windows{$ENDIF}, Graphics;

type
  TFormHelloScreen = class(TForm) // @size $2FC
  published
    Image: TImage; // @offset $2F8
    procedure FormPaint(Sender: TObject); // @addr $8D37FC
  private
    procedure CreateRegionFromBitmap(Bitmap: TBitmap); // @addr $8D3700
  public
    constructor Create(AOwner: TComponent); override; // @addr $8D34FC @slot $2C
  end;

function FormHelloScreen: TFormHelloScreen; // @addr $8D34BC
procedure ReleaseFormHelloScreen; // @addr $8D34E0

var
  vFormHelloScreen: TFormHelloScreen; // @addr $905C68
  vHelloBitmapFile: AnsiString = '.\data\images\helloscreen.bmp'; // @addr $8FB918

implementation

uses OSWGraphicsFormats, OSWApplicationFileIO{$IFDEF FPC}, IntfGraphics{$ENDIF};

{$R *.dfm}

type
  TBitmapRow = array[0..MaxInt - 1] of Byte;
  PBitmapRow = ^TBitmapRow;

{ @routine $8D34BC FormHelloScreen }
function FormHelloScreen: TFormHelloScreen;
begin
  if vFormHelloScreen = nil then vFormHelloScreen := TFormHelloScreen.Create(nil);
  Result := vFormHelloScreen;
end;
{ @end $8D34BC }

{ @routine $8D34E0 ReleaseFormHelloScreen }
procedure ReleaseFormHelloScreen;
begin
  if vFormHelloScreen <> nil then
  begin
    vFormHelloScreen.Free;
    vFormHelloScreen := nil;
  end;
end;
{ @end $8D34E0 }

{ @routine $8D34FC TFormHelloScreen_Create }
constructor TFormHelloScreen.Create(AOwner: TComponent);
var
  UnusedManaged: AnsiString;
  Bitmap: TBitmap;
  UnreferencedBitmapLocals: array[0..23] of Byte;
begin
  inherited Create(AOwner);
  Caption := 'Cossacks III';
  if not FileStreamExists(vHelloBitmapFile) then
    Hide
  else
  begin
    try
      Bitmap := nil;
      try
        TOSWGraphicFormats.LoadPictureFromFileStream(vHelloBitmapFile, Image.Picture, nil);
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
  end;
end;
{ @end $8D34FC }

{ @routine $8D3700 TFormHelloScreen_CreateRegionFromBitmap }
procedure TFormHelloScreen.CreateRegionFromBitmap(Bitmap: TBitmap);
var
  Y, X, RunStart: Integer;
  Region, RunRegion: HRGN;
  Row: PBitmapRow;
  InRun: Boolean;
  {$IFDEF FPC}
  Surface: TLazIntfImage;
  {$ENDIF}
begin
  Region := CreateRectRgn(0, 0, 1, 1);
  {$IFDEF FPC}
  Surface := Bitmap.CreateIntfImage;
  {$ENDIF}
  with Bitmap do
    for Y := 0 to Height - 1 do
    begin
      RunStart := 0;
      InRun := False;
      {$IFDEF FPC}
      Row := Surface.GetDataLineStart(Y);
      {$ELSE}
      Row := ScanLine[Y];
      {$ENDIF}
      for X := 0 to Width - 1 do
      begin
        if (Row^[X * SizeOf(TRGBQuad) + 3] >= $80) and (X <> Width - 1) then
        begin
          if not InRun then
          begin
            InRun := True;
            RunStart := X;
          end;
          Continue;
        end;
        if InRun then
        begin
          InRun := False;
          RunRegion := CreateRectRgn(RunStart, Y, X, Y + 1);
          CombineRgn(Region, Region, RunRegion, RGN_OR);
          DeleteObject(RunRegion);
        end;
      end;
    end;
  SetWindowRgn(Handle, Region, True);
  {$IFDEF FPC}
  Surface.Free;
  {$ENDIF}
end;
{ @end $8D3700 }

{ @routine $8D37FC TFormHelloScreen_FormPaint }
procedure TFormHelloScreen.FormPaint(Sender: TObject);
begin
  if Image.Picture.Bitmap.Empty then
    Visible := False;
end;
{ @end $8D37FC }

// @unit-initialization $8D3864
// @unit-finalization $8D3824
initialization
finalization
  ReleaseFormHelloScreen;
end.
