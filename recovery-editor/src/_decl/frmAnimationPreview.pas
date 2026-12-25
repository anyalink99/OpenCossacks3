unit frmAnimationPreview;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, ComCtrls, StdCtrls, Buttons, Spin,
  OSWMisc, XBaseActor, XGameObject, XProject;

type
  TFormAnimationPreview = class(TForm)
    TrackBarAnimationFrame: TTrackBar;
    ListBoxFramesList: TListBox;
    ComboBoxACL_or_AAF: TComboBox;
    SpeedButtonBackward: TSpeedButton;
    SpeedButtonForward: TSpeedButton;
    SpeedButtonNextFrame: TSpeedButton;
    SpeedButtonPrevFrame: TSpeedButton;
    LabelFPS: TLabel;
    SpinEditFPS: TSpinEdit;
    SpeedButtonAddToList: TSpeedButton;
    EditRangeFrom: TEdit;
    EditRangeTo: TEdit;
    SpeedButtonDelete: TSpeedButton;
    SpeedButtonUp: TSpeedButton;
    SpeedButtonDown: TSpeedButton;
    procedure SpeedButtonPrevFrameClick(Sender: TObject);
    procedure SpeedButtonNextFrameClick(Sender: TObject);
    procedure ComboBoxACL_or_AAFKeyPress(Sender: TObject; var Key: Char);
    procedure SpeedButtonAddToListClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure SpeedButtonDeleteClick(Sender: TObject);
    procedure TrackBarAnimationFrameChange(Sender: TObject);
  private
    FAnimateObject: TXGameObject;
    FAnimations: TXAnimations;
    FOldAnimationIndex: Integer;
    FOldStartFrame: Integer;
    FOldEndFrame: Integer;
    FOldCurrentFrame: Integer;
    FFramesElapsed: Single;
    FCurrentAnimation: TXAnimation;
    FCurrentFrame: Integer;
    FProject: TXProject;
    FCadenceProxy: TOSWCadenceAbleComponentProxy;
    procedure DoProgress(const ProgressTime: TProgressTimes);
    procedure AddFrameAnimation(const AName: string);
    procedure AddFrameRange(AFrom, ATo: Integer);
    function GetFrameCount: Integer;
    function CalcCurrentFrame: Boolean;
    procedure SetAnimateObject(Value: TXGameObject);
    procedure NextFrame;
    procedure PrevFrame;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure SetProject(Value: TXProject);
    property AnimateObject: TXGameObject read FAnimateObject write SetAnimateObject;
    property Project: TXProject read FProject write SetProject;
  end;

function FormAnimationPreview: TFormAnimationPreview;

implementation

procedure TFormAnimationPreview.SpeedButtonPrevFrameClick(Sender: TObject); {@0073B364}
begin
end;

procedure TFormAnimationPreview.SpeedButtonNextFrameClick(Sender: TObject); {@0073B38C}
begin
end;

procedure TFormAnimationPreview.ComboBoxACL_or_AAFKeyPress(Sender: TObject; var Key: Char); {@0073B3F4}
begin
end;

procedure TFormAnimationPreview.SpeedButtonAddToListClick(Sender: TObject); {@0073B44C}
begin
end;

procedure TFormAnimationPreview.FormClose(Sender: TObject; var Action: TCloseAction); {@0073B4C8}
begin
end;

procedure TFormAnimationPreview.SpeedButtonDeleteClick(Sender: TObject); {@0073B4D4}
begin
end;

procedure TFormAnimationPreview.TrackBarAnimationFrameChange(Sender: TObject); {@0073B550}
begin
end;

procedure TFormAnimationPreview.DoProgress(const ProgressTime: TProgressTimes); {@0073AC7C}
begin
end;

procedure TFormAnimationPreview.AddFrameAnimation(const AName: string); {@0073AE4C}
begin
end;

procedure TFormAnimationPreview.AddFrameRange(AFrom, ATo: Integer); {@0073AF00}
begin
end;

function TFormAnimationPreview.GetFrameCount: Integer; {@0073AFC8}
begin
end;

function TFormAnimationPreview.CalcCurrentFrame: Boolean; {@0073B008}
begin
end;

procedure TFormAnimationPreview.SetAnimateObject(Value: TXGameObject); {@0073B0A4}
begin
end;

procedure TFormAnimationPreview.NextFrame; {@0073B2E4}
begin
end;

procedure TFormAnimationPreview.PrevFrame; {@0073B324}
begin
end;

constructor TFormAnimationPreview.Create(AOwner: TComponent); {@0073ABB8}
begin
end;

destructor TFormAnimationPreview.Destroy; {@0073AC30}
begin
end;

procedure TFormAnimationPreview.SetProject(Value: TXProject); {@0073B3B4}
begin
end;

function FormAnimationPreview: TFormAnimationPreview; {@0073AB94}
begin
end;

end.
