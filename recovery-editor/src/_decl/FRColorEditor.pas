unit FRColorEditor;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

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

procedure TRColorEditor.TBEChange(Sender: TObject); {@00618948}
begin
end;

procedure TRColorEditor.PAPreviewDblClick(Sender: TObject); {@00618AA8}
begin
end;

procedure TRColorEditor.ColorEditorPaintBoxPaint(Sender: TObject); {@00618AFC}
begin
end;

procedure TRColorEditor.FrameResize(Sender: TObject); {@00618C20}
begin
end;

procedure TRColorEditor.RTrackBarEdit1EditChange(Sender: TObject); {@00618CE4}
begin
end;

procedure TRColorEditor.ColorEditorPaintBoxMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer); {@00619A6C}
begin
end;

procedure TRColorEditor.ColorEditorPaintBoxMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer); {@00619CA0}
begin
end;

procedure TRColorEditor.ColorEditorPaintBoxMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer); {@00619CBC}
begin
end;

procedure TRColorEditor.RedEditChange(Sender: TObject); {@00619CD0}
begin
end;

procedure TRColorEditor.GreenEditChange(Sender: TObject); {@00619D60}
begin
end;

procedure TRColorEditor.BlueEditChange(Sender: TObject); {@00619DF0}
begin
end;

procedure TRColorEditor.AlphaEditChange(Sender: TObject); {@00619E80}
begin
end;

procedure TRColorEditor.SetColor(const Value: TVector4f); {@006189C0}
begin
end;

function TRColorEditor.GetColor: TVector4f; {@00618A44}
begin
end;

procedure TRColorEditor.DrawContents; {@00618DAC}
begin
end;

procedure TRColorEditor.DragColorSliderToPosition(XPos: Integer); {@00619B1C}
begin
end;

procedure TRColorEditor.ContentsChanged; {@00619B80}
begin
end;

constructor TRColorEditor.Create(AOwner: TComponent); {@00618B60}
begin
end;

destructor TRColorEditor.Destroy; {@00618BF0}
begin
end;

procedure TRColorEditor.SetColorValueInt(Red, Green, Blue, Alpha: Integer); {@00618994}
begin
end;

end.
