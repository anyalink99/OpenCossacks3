unit FRColorEditor;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ExtCtrls,
  OSWVectorTypes;

type
  TDraggingValue = (dvNone, dvRed, dvGreen, dvBlue, dvAlpha);

  // Edits a color with one slider and one edit box for each channel
  TRColorEditor = class(TFrame)
    PAPreview: TPanel;
    ColorDialog: TColorDialog;
    ColorEditorPaintBox: TPaintBox;
    RedEdit: TEdit;
    GreenEdit: TEdit;
    BlueEdit: TEdit;
    AlphaEdit: TEdit;
    procedure TBEChange(Sender: TObject);
    procedure PAPreviewDblClick(Sender: TObject);
    procedure ColorEditorPaintBoxPaint(Sender: TObject);
    procedure FrameResize(Sender: TObject);
    procedure RTrackBarEdit1EditChange(Sender: TObject);
    procedure ColorEditorPaintBoxMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure ColorEditorPaintBoxMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure ColorEditorPaintBoxMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure RedEditChange(Sender: TObject);
    procedure GreenEditChange(Sender: TObject);
    procedure BlueEditChange(Sender: TObject);
    procedure AlphaEditChange(Sender: TObject);
  private
    FOnChange: TNotifyEvent;
    FUpdating: Boolean;
    FWorkBitmap: TBitmap;
    FRedValue: Integer;
    FGreenValue: Integer;
    FBlueValue: Integer;
    FAlphaValue: Integer;
    FDraggingValue: TDraggingValue;
    procedure SetColor(const Value: TVector4f);
    function GetColor: TVector4f;
    procedure DrawContents;
    procedure DragColorSliderToPosition(XPos: Integer);
    procedure ContentsChanged;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure SetColorValueInt(Red, Green, Blue, Alpha: Integer);
    property Color: TVector4f read GetColor write SetColor;
  published
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;

implementation

uses
  OSWTexture, OSWGeometry;

{$R *.dfm}

const
  MaxColorValue = 255;
  MaxAlphaValue = 1000;

  ColorSliderLeft = 40;
  ColorSliderWidth = 128;
  ColorSliderHeight = 16;
  ColorViewWidth = ColorSliderWidth - 2;
  ColorViewHeight = 7;

  RedTop = 8;
  GreenTop = 30;
  BlueTop = 52;
  AlphaTop = 74;

  PreviewLeft = 216;
  PreviewTop = 10;
  PreviewWidth = 65;
  PreviewHeight = 74;
  CheckSize = 9;

procedure TRColorEditor.TBEChange(Sender: TObject);
begin
  PAPreview.Color := RGB(FRedValue, FGreenValue, FBlueValue);
  if (not FUpdating) and Assigned(FOnChange) then
    FOnChange(Self);
end;

procedure TRColorEditor.SetColorValueInt(Red, Green, Blue, Alpha: Integer);
begin
  FRedValue := Red;
  FGreenValue := Green;
  FBlueValue := Blue;
  FAlphaValue := Alpha;
  ContentsChanged;
end;

procedure TRColorEditor.SetColor(const Value: TVector4f);
begin
  FRedValue := Round(Value[0] * MaxColorValue);
  FGreenValue := Round(Value[1] * MaxColorValue);
  FBlueValue := Round(Value[2] * MaxColorValue);
  FAlphaValue := Round(Value[3] * MaxAlphaValue);
  ContentsChanged;
end;

function TRColorEditor.GetColor: TVector4f;
begin
  Result := VectorMake(FRedValue / MaxColorValue, FGreenValue / MaxColorValue, FBlueValue / MaxColorValue,
    FAlphaValue / MaxAlphaValue);
end;

procedure TRColorEditor.PAPreviewDblClick(Sender: TObject);
begin
  ColorDialog.Color := PAPreview.Color;
  if ColorDialog.Execute then
    Color := ConvertWinColor(ColorDialog.Color, Color[3]);
end;

procedure TRColorEditor.ColorEditorPaintBoxPaint(Sender: TObject);
begin
  with ColorEditorPaintBox, Canvas do
    Draw(0, 0, FWorkBitmap);
  RedEdit.Height := 16;
  GreenEdit.Height := 16;
  BlueEdit.Height := 16;
  AlphaEdit.Height := 16;
end;

constructor TRColorEditor.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FWorkBitmap := TBitmap.Create;
  FWorkBitmap.PixelFormat := pf24bit;
  FWorkBitmap.HandleType := bmDIB;
  FRedValue := 200;
  FGreenValue := 120;
  FBlueValue := 60;
  FAlphaValue := 450;
end;

destructor TRColorEditor.Destroy;
begin
  inherited Destroy;
  FWorkBitmap.Free;
end;

procedure TRColorEditor.FrameResize(Sender: TObject);
begin
  FWorkBitmap.Width := ColorEditorPaintBox.Width;
  FWorkBitmap.Height := ColorEditorPaintBox.Height;
  with FWorkBitmap.Canvas do
  begin
    Pen.Color := clLime;
    MoveTo(0, 0);
    LineTo(Width - 1, Height - 1);
    MoveTo(Width - 1, 0);
    LineTo(0, Height - 1);
  end;
  DrawContents;
  RedEdit.Height := 18;
  GreenEdit.Height := 18;
  BlueEdit.Height := 18;
  AlphaEdit.Height := 18;
end;

procedure TRColorEditor.RTrackBarEdit1EditChange(Sender: TObject);
begin
end;

function ColorValueToColorViewPosition(ColorValue: Integer): Integer;
begin
  Result := Round((ColorViewWidth / (MaxColorValue + 1)) * ColorValue);
end;

function AlphaValueToColorViewPosition(AlphaValue: Integer): Integer;
begin
  Result := Round((ColorViewWidth / (MaxAlphaValue + 1)) * AlphaValue);
end;

function ColorViewPositionToColorValue(ColorViewPosition: Integer): Integer;
begin
  if ColorViewPosition < 0 then
    ColorViewPosition := 0;
  if ColorViewPosition > ColorViewWidth then
    ColorViewPosition := ColorViewWidth;
  Result := Round(ColorViewPosition / (ColorViewWidth / MaxColorValue));
end;

function ColorViewPositionToAlphaValue(ColorViewPosition: Integer): Integer;
begin
  if ColorViewPosition < 0 then
    ColorViewPosition := 0;
  if ColorViewPosition > ColorViewWidth then
    ColorViewPosition := ColorViewWidth;
  Result := Round(ColorViewPosition / (ColorViewWidth / MaxAlphaValue));
end;

procedure TRColorEditor.DrawContents;
var
  Position: Integer;
  X, Y: Integer;
  RedViewColor: TColor;
  GreenViewColor: TColor;
  BlueViewColor: TColor;
  AlphaViewColor: TColor;
  ViewLevel: Integer;
  WhiteCheckColor: TColor;
  BlackCheckColor: TColor;
  Alpha: Single;
begin
  with FWorkBitmap.Canvas do
  begin
    Brush.Color := clBtnFace;
    FillRect(Rect(0, 0, FWorkBitmap.Width, FWorkBitmap.Height));
    Font.Color := clBlack;
    Font.Name := 'Arial';
    Font.Height := 14;

    TextOut(6, 5, 'Red');
    TextOut(6, 26, 'Green');
    TextOut(6, 48, 'Blue');
    TextOut(6, 70, 'Alpha');

    // Frames of the sliders
    Brush.Color := clBlack;
    FrameRect(Rect(ColorSliderLeft, RedTop, ColorSliderLeft + ColorSliderWidth, RedTop + ColorViewHeight));
    FrameRect(Rect(ColorSliderLeft, GreenTop, ColorSliderLeft + ColorSliderWidth, GreenTop + ColorViewHeight));
    FrameRect(Rect(ColorSliderLeft, BlueTop, ColorSliderLeft + ColorSliderWidth, BlueTop + ColorViewHeight));
    FrameRect(Rect(ColorSliderLeft, AlphaTop, ColorSliderLeft + ColorSliderWidth, AlphaTop + ColorViewHeight));

    Pen.Color := clBtnShadow;
    PolyLine([Point(ColorSliderLeft - 1, RedTop + ColorViewHeight), Point(ColorSliderLeft - 1, RedTop - 1),
      Point(ColorSliderLeft + ColorSliderWidth + 1, RedTop - 1)]);
    PolyLine([Point(ColorSliderLeft - 1, GreenTop + ColorViewHeight), Point(ColorSliderLeft - 1, GreenTop - 1),
      Point(ColorSliderLeft + ColorSliderWidth + 1, GreenTop - 1)]);
    PolyLine([Point(ColorSliderLeft - 1, BlueTop + ColorViewHeight), Point(ColorSliderLeft - 1, BlueTop - 1),
      Point(ColorSliderLeft + ColorSliderWidth + 1, BlueTop - 1)]);
    PolyLine([Point(ColorSliderLeft - 1, AlphaTop + ColorViewHeight), Point(ColorSliderLeft - 1, AlphaTop - 1),
      Point(ColorSliderLeft + ColorSliderWidth + 1, AlphaTop - 1)]);

    Pen.Color := clBtnHighlight;
    PolyLine([Point(ColorSliderLeft, RedTop + ColorViewHeight),
      Point(ColorSliderLeft + ColorSliderWidth, RedTop + ColorViewHeight),
      Point(ColorSliderLeft + ColorSliderWidth, RedTop)]);
    PolyLine([Point(ColorSliderLeft, GreenTop + ColorViewHeight),
      Point(ColorSliderLeft + ColorSliderWidth, GreenTop + ColorViewHeight),
      Point(ColorSliderLeft + ColorSliderWidth, GreenTop)]);
    PolyLine([Point(ColorSliderLeft, BlueTop + ColorViewHeight),
      Point(ColorSliderLeft + ColorSliderWidth, BlueTop + ColorViewHeight),
      Point(ColorSliderLeft + ColorSliderWidth, BlueTop)]);
    PolyLine([Point(ColorSliderLeft, AlphaTop + ColorViewHeight),
      Point(ColorSliderLeft + ColorSliderWidth, AlphaTop + ColorViewHeight),
      Point(ColorSliderLeft + ColorSliderWidth, AlphaTop)]);

    // Pointers below the sliders
    Pen.Color := clBlack;
    Position := ColorValueToColorViewPosition(FRedValue) + ColorSliderLeft;
    PolyLine([Point(Position, RedTop + ColorViewHeight + 2), Point(Position + 6, RedTop + ColorViewHeight + 8),
      Point(Position - 6, RedTop + ColorViewHeight + 8), Point(Position, RedTop + ColorViewHeight + 2)]);
    Position := ColorValueToColorViewPosition(FGreenValue) + ColorSliderLeft;
    PolyLine([Point(Position, GreenTop + ColorViewHeight + 2), Point(Position + 6, GreenTop + ColorViewHeight + 8),
      Point(Position - 6, GreenTop + ColorViewHeight + 8), Point(Position, GreenTop + ColorViewHeight + 2)]);
    Position := ColorValueToColorViewPosition(FBlueValue) + ColorSliderLeft;
    PolyLine([Point(Position, BlueTop + ColorViewHeight + 2), Point(Position + 6, BlueTop + ColorViewHeight + 8),
      Point(Position - 6, BlueTop + ColorViewHeight + 8), Point(Position, BlueTop + ColorViewHeight + 2)]);
    Position := AlphaValueToColorViewPosition(FAlphaValue) + ColorSliderLeft;
    PolyLine([Point(Position, AlphaTop + ColorViewHeight + 2), Point(Position + 6, AlphaTop + ColorViewHeight + 8),
      Point(Position - 6, AlphaTop + ColorViewHeight + 8), Point(Position, AlphaTop + ColorViewHeight + 2)]);

    // Gradients: the color that results when only this channel changes
    for X := 1 to ColorViewWidth do
    begin
      ViewLevel := (X * 256) div ColorSliderWidth;
      AlphaViewColor := (ViewLevel) + (ViewLevel shl 8) + (ViewLevel shl 16);
      RedViewColor := (ViewLevel) + (FGreenValue shl 8) + (FBlueValue shl 16);
      GreenViewColor := FRedValue + (ViewLevel shl 8) + (FBlueValue shl 16);
      BlueViewColor := FRedValue + (FGreenValue shl 8) + (ViewLevel shl 16);
      for Y := 1 to ColorViewHeight - 2 do
      begin
        Pixels[ColorSliderLeft + X, RedTop + Y] := RedViewColor;
        Pixels[ColorSliderLeft + X, GreenTop + Y] := GreenViewColor;
        Pixels[ColorSliderLeft + X, BlueTop + Y] := BlueViewColor;
        Pixels[ColorSliderLeft + X, AlphaTop + Y] := AlphaViewColor;
      end;
    end;

    // Preview: opaque color above, blended with a black and white checkerboard below
    Pen.Color := clBtnShadow;
    PolyLine([Point(PreviewLeft - 1, PreviewTop + PreviewHeight), Point(PreviewLeft - 1, PreviewTop - 1),
      Point(PreviewLeft + PreviewWidth, PreviewTop - 1)]);
    Pen.Color := clBtnHighlight;
    PolyLine([Point(PreviewLeft, PreviewTop + PreviewHeight),
      Point(PreviewLeft + PreviewWidth, PreviewTop + PreviewHeight), Point(PreviewLeft + PreviewWidth, PreviewTop)]);

    Brush.Color := FRedValue + (FGreenValue shl 8) + (FBlueValue shl 16);
    Pen.Color := clBlack;
    Rectangle(Rect(PreviewLeft, PreviewTop, PreviewLeft + PreviewWidth, PreviewTop + PreviewHeight div 2));
    PolyLine([Point(PreviewLeft, PreviewTop + PreviewHeight div 2 - 1),
      Point(PreviewLeft, PreviewTop + PreviewHeight - 1),
      Point(PreviewLeft + PreviewWidth - 1, PreviewTop + PreviewHeight - 1),
      Point(PreviewLeft + PreviewWidth - 1, PreviewTop + PreviewHeight div 2 - 1)]);

    Alpha := FAlphaValue / MaxAlphaValue;
    BlackCheckColor := Round(FRedValue * Alpha) + (Round(FGreenValue * Alpha) shl 8) +
      (Round(FBlueValue * Alpha) shl 16);
    WhiteCheckColor := Round(FRedValue * Alpha + (1 - Alpha) * MaxColorValue) +
      (Round(FGreenValue * Alpha + (1 - Alpha) * MaxColorValue) shl 8) +
      (Round(FBlueValue * Alpha + (1 - Alpha) * MaxColorValue) shl 16);
    for Y := 0 to 3 do
      for X := 0 to 6 do
      begin
        if (X + Y) and 1 = 0 then
          Brush.Color := BlackCheckColor
        else
          Brush.Color := WhiteCheckColor;
        FillRect(Rect(PreviewLeft + 1 + X * CheckSize, PreviewTop + PreviewHeight div 2 + Y * CheckSize,
          PreviewLeft + 1 + (X + 1) * CheckSize, PreviewTop + PreviewHeight div 2 + (Y + 1) * CheckSize));
      end;
  end;
end;

procedure TRColorEditor.ColorEditorPaintBoxMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState;
  X, Y: Integer);
begin
  FDraggingValue := dvNone;
  if Button = mbLeft then
  begin
    if (X > ColorSliderLeft - 5) and (X < ColorSliderLeft + ColorViewWidth + 5) then
    begin
      if (Y > RedTop) and (Y < RedTop + ColorSliderHeight) then
        FDraggingValue := dvRed;
      if (Y > GreenTop) and (Y < GreenTop + ColorSliderHeight) then
        FDraggingValue := dvGreen;
      if (Y > BlueTop) and (Y < BlueTop + ColorSliderHeight) then
        FDraggingValue := dvBlue;
      if (Y > AlphaTop) and (Y < AlphaTop + ColorSliderHeight) then
        FDraggingValue := dvAlpha;
      if FDraggingValue <> dvNone then
        DragColorSliderToPosition(X - ColorSliderLeft - 1);
    end
    else if (X > PreviewLeft) and (X < PreviewLeft + PreviewWidth) then
      if (ssDouble in Shift) and (Y > PreviewTop) and (Y < PreviewTop + PreviewHeight) then
        PAPreviewDblClick(PAPreview);
  end;
end;

procedure TRColorEditor.DragColorSliderToPosition(XPos: Integer);
begin
  case FDraggingValue of
    dvRed: FRedValue := ColorViewPositionToColorValue(XPos);
    dvGreen: FGreenValue := ColorViewPositionToColorValue(XPos);
    dvBlue: FBlueValue := ColorViewPositionToColorValue(XPos);
    dvAlpha: FAlphaValue := ColorViewPositionToAlphaValue(XPos);
  end;
  ContentsChanged;
end;

procedure TRColorEditor.ContentsChanged;
begin
  if not FUpdating then
  begin
    FUpdating := True;
    DrawContents;
    ColorEditorPaintBox.Canvas.Draw(0, 0, FWorkBitmap);
    RedEdit.Text := IntToStr(FRedValue);
    GreenEdit.Text := IntToStr(FGreenValue);
    BlueEdit.Text := IntToStr(FBlueValue);
    AlphaEdit.Text := IntToStr(FAlphaValue);
    PAPreview.Color := FRedValue + (FGreenValue shl 8) + (FBlueValue shl 16);
    FUpdating := False;
    TBEChange(Self);
  end;
end;

procedure TRColorEditor.ColorEditorPaintBoxMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
begin
  if FDraggingValue <> dvNone then
    DragColorSliderToPosition(X - ColorSliderLeft - 1);
end;

procedure TRColorEditor.ColorEditorPaintBoxMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState;
  X, Y: Integer);
begin
  if Button = mbLeft then
    FDraggingValue := dvNone;
end;

procedure TRColorEditor.RedEditChange(Sender: TObject);
var
  Value: Integer;
begin
  Value := StrToIntDef(RedEdit.Text, -1);
  if (Value < 0) or (Value > MaxColorValue) then
    RedEdit.Color := clRed
  else
  begin
    RedEdit.Color := clWindow;
    FRedValue := Value;
    ContentsChanged;
  end;
end;

procedure TRColorEditor.GreenEditChange(Sender: TObject);
var
  Value: Integer;
begin
  Value := StrToIntDef(GreenEdit.Text, -1);
  if (Value < 0) or (Value > MaxColorValue) then
    GreenEdit.Color := clRed
  else
  begin
    GreenEdit.Color := clWindow;
    FGreenValue := Value;
    ContentsChanged;
  end;
end;

procedure TRColorEditor.BlueEditChange(Sender: TObject);
var
  Value: Integer;
begin
  Value := StrToIntDef(BlueEdit.Text, -1);
  if (Value < 0) or (Value > MaxColorValue) then
    BlueEdit.Color := clRed
  else
  begin
    BlueEdit.Color := clWindow;
    FBlueValue := Value;
    ContentsChanged;
  end;
end;

procedure TRColorEditor.AlphaEditChange(Sender: TObject);
var
  Value: Integer;
begin
  Value := StrToIntDef(AlphaEdit.Text, -1);
  if (Value < 0) or (Value > MaxAlphaValue) then
    AlphaEdit.Color := clRed
  else
  begin
    AlphaEdit.Color := clWindow;
    FAlphaValue := Value;
    ContentsChanged;
  end;
end;

end.
