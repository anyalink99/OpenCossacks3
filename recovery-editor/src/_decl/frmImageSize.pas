unit frmImageSize;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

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

procedure TFormImageSize.ImageMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer); {@0061CE84}
begin
end;

procedure TFormImageSize.ImageMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer); {@0061D078}
begin
end;

procedure TFormImageSize.ImageMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer); {@0061D23C}
begin
end;

procedure TFormImageSize.ToolButtonOkClick(Sender: TObject); {@0061D374}
begin
end;

procedure TFormImageSize.ToolButtonCancelClick(Sender: TObject); {@0061D380}
begin
end;

procedure TFormImageSize.EditXChange(Sender: TObject); {@0061D3F8}
begin
end;

procedure TFormImageSize.EditYChange(Sender: TObject); {@0061D4F4}
begin
end;

procedure TFormImageSize.EditWChange(Sender: TObject); {@0061D5F0}
begin
end;

procedure TFormImageSize.EditHChange(Sender: TObject); {@0061D6C4}
begin
end;

function TFormImageSize.GetPicture: TPicture; {@0061D254}
begin
end;

class function TFormImageSize.Execute(Bitmap: TBitmap; var R: TRect): Boolean; {@0061D264}
begin
end;

procedure TFormImageSize.SetRect(const R: TRect); {@0061D2C0}
begin
end;

procedure TFormImageSize.RefreshRectInfo; {@0061D38C}
begin
end;

end.
