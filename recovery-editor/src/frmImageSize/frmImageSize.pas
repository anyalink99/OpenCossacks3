unit frmImageSize;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ExtCtrls, ComCtrls, ToolWin;

type
  TRectSide = (rsLeftSide, rsTopSide, rsRightSide, rsBottomSide);
  TRectSides = set of TRectSide;

  TFormImageSize = class(TForm)
    ToolBar: TToolBar;
    ToolButtonOk: TToolButton;
    ToolButtonCancel: TToolButton;
    Label1: TLabel;
    ScrollBox1: TScrollBox;
    Image: TImage;
    EditX: TEdit;
    Label2: TLabel;
    EditY: TEdit;
    Label3: TLabel;
    EditW: TEdit;
    Label4: TLabel;
    EditH: TEdit;
    procedure ImageMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure ImageMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure ImageMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure ToolButtonOkClick(Sender: TObject);
    procedure ToolButtonCancelClick(Sender: TObject);
    procedure EditXChange(Sender: TObject);
    procedure EditYChange(Sender: TObject);
    procedure EditWChange(Sender: TObject);
    procedure EditHChange(Sender: TObject);
  private
    FDrawnRect: TRect;
    FRect: TRect;
    FDragEdges: TRectSides;
    FDragPoint: TPoint;
    FCursorPoint: TPoint;
    function GetPicture: TPicture;
  public
    class function Execute(Bitmap: TBitmap; var R: TRect): Boolean;
    procedure SetRect(const R: TRect);
    procedure RefreshRectInfo;
    property Picture: TPicture read GetPicture;
  end;

var
  FormImageSize: TFormImageSize;

implementation

uses
  Types, frmTools;

{$R *.dfm}

procedure TFormImageSize.ImageMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  if (Button = mbLeft) and (FDragEdges = []) then
  begin
    FDragEdges := [];
    FDrawnRect := FRect;
    if (X > FRect.Left - 5) and (X < FRect.Left + 5) then
      FDragEdges := FDragEdges + [rsLeftSide]
    else if (X > FRect.Right - 5) and (X < FRect.Right + 5) then
      FDragEdges := FDragEdges + [rsRightSide];
    if (Y > FRect.Top - 5) and (Y < FRect.Top + 5) then
      FDragEdges := FDragEdges + [rsTopSide]
    else if (Y > FRect.Bottom - 5) and (Y < FRect.Bottom + 5) then
      FDragEdges := FDragEdges + [rsBottomSide];
    if (FDragEdges = []) and (X > FRect.Left) and (X < FRect.Right) and (Y > FRect.Top) and (Y < FRect.Bottom) then
      FDragEdges := FDragEdges + [rsLeftSide, rsTopSide, rsRightSide, rsBottomSide];
    FDragPoint := Point(X, Y);
  end
  else if (Button = mbRight) and (FDragEdges = []) then
  begin
    FRect.Left := X;
    FRect.Top := Y;
    FRect.Right := X;
    FRect.Bottom := Y;
    FDragEdges := FDragEdges + [rsRightSide, rsBottomSide];
    FDragPoint := Point(X, Y);
  end;
  FCursorPoint := Mouse.CursorPos;
  RefreshRectInfo;
end;

procedure TFormImageSize.ImageMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
begin
  if FDragEdges <> [] then
  begin
    if rsLeftSide in FDragEdges then
      Dec(FRect.Left, FDragPoint.X - X);
    if rsRightSide in FDragEdges then
      Dec(FRect.Right, FDragPoint.X - X);
    if rsTopSide in FDragEdges then
      Dec(FRect.Top, FDragPoint.Y - Y);
    if rsBottomSide in FDragEdges then
      Dec(FRect.Bottom, FDragPoint.Y - Y);
    Image.Canvas.Pen.Mode := pmNot;
    Image.Canvas.Pen.Color := clWhite;
    Image.Canvas.Brush.Style := bsClear;
    Image.Canvas.Rectangle(FDrawnRect);
    Image.Canvas.Rectangle(FRect);
    FDragPoint := Point(X, Y);
    FDrawnRect := FRect;
    RefreshRectInfo;
  end
  else if ssMiddle in Shift then
  begin
    ScrollBox1.HorzScrollBar.Position := ScrollBox1.HorzScrollBar.Position - (Mouse.CursorPos.X - FCursorPoint.X);
    ScrollBox1.VertScrollBar.Position := ScrollBox1.VertScrollBar.Position - (Mouse.CursorPos.Y - FCursorPoint.Y);
    FCursorPoint := Mouse.CursorPos;
  end;
end;

procedure TFormImageSize.ImageMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  FDragEdges := [];
end;

function TFormImageSize.GetPicture: TPicture;
begin
  Result := Image.Picture;
end;

class function TFormImageSize.Execute(Bitmap: TBitmap; var R: TRect): Boolean;
begin
  Result := False;
  if Bitmap = nil then
    Exit;
  with TFormImageSize.Create(nil) do
  begin
    Picture.Assign(Bitmap);
    SetRect(R);
    if ShowModal = mrOk then
    begin
      Result := True;
      R := FRect;
    end;
    Free;
  end;
end;

procedure TFormImageSize.SetRect(const R: TRect);
begin
  Image.Canvas.Pen.Color := clWhite;
  Image.Canvas.Brush.Style := bsClear;
  Image.Canvas.Rectangle(FDrawnRect);
  FRect := R;
  FDrawnRect := FRect;
  Image.Canvas.Rectangle(FRect);
  RefreshRectInfo;
  ScrollBox1.HorzScrollBar.Position := FRect.Left;
  ScrollBox1.VertScrollBar.Position := FRect.Top;
end;

procedure TFormImageSize.ToolButtonOkClick(Sender: TObject);
begin
  ModalResult := mrOk;
end;

procedure TFormImageSize.ToolButtonCancelClick(Sender: TObject);
begin
  ModalResult := mrCancel;
end;

procedure TFormImageSize.RefreshRectInfo;
begin
  TXFrmTools.SetValue(EditX, FRect.Left);
  TXFrmTools.SetValue(EditY, FRect.Top);
  TXFrmTools.SetValue(EditW, FRect.Right - FRect.Left);
  TXFrmTools.SetValue(EditH, FRect.Bottom - FRect.Top);
end;

procedure TFormImageSize.EditXChange(Sender: TObject);
begin
  Image.Canvas.Pen.Color := clWhite;
  Image.Canvas.Brush.Style := bsClear;
  Image.Canvas.Rectangle(FDrawnRect);
  FRect.Left := StrToIntDef(EditX.Text, FRect.Left);
  FRect.Right := FRect.Left + StrToIntDef(EditW.Text, FRect.Right - FRect.Left);
  FDrawnRect := FRect;
  Image.Canvas.Rectangle(FRect);
end;

procedure TFormImageSize.EditYChange(Sender: TObject);
begin
  Image.Canvas.Pen.Color := clWhite;
  Image.Canvas.Brush.Style := bsClear;
  Image.Canvas.Rectangle(FDrawnRect);
  FRect.Top := StrToIntDef(EditY.Text, FRect.Top);
  FRect.Bottom := FRect.Top + StrToIntDef(EditH.Text, FRect.Bottom - FRect.Top);
  FDrawnRect := FRect;
  Image.Canvas.Rectangle(FRect);
end;

procedure TFormImageSize.EditWChange(Sender: TObject);
begin
  Image.Canvas.Pen.Color := clWhite;
  Image.Canvas.Brush.Style := bsClear;
  Image.Canvas.Rectangle(FDrawnRect);
  FRect.Right := FRect.Left + StrToIntDef(EditW.Text, FRect.Right - FRect.Left);
  FDrawnRect := FRect;
  Image.Canvas.Rectangle(FRect);
end;

procedure TFormImageSize.EditHChange(Sender: TObject);
begin
  Image.Canvas.Pen.Color := clWhite;
  Image.Canvas.Brush.Style := bsClear;
  Image.Canvas.Rectangle(FDrawnRect);
  FRect.Bottom := FRect.Top + StrToIntDef(EditH.Text, FRect.Bottom - FRect.Top);
  FDrawnRect := FRect;
  Image.Canvas.Rectangle(FRect);
end;

end.
