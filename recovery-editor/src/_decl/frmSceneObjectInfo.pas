unit frmSceneObjectInfo;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, Buttons, ComCtrls, OSWMisc,
  OSWScene, OSWCadencer;

type
  TFrmCadenceAble = class(TOSWCadenceAbleComponent)
  public
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
    procedure DoProgress(const ProgressTime: TProgressTimes); override;
  end;

  TFormSceneObjectInfo = class(TForm)
    LabelPositionX: TLabel;
    EditPositionX: TEdit;
    LabelPositionY: TLabel;
    EditPositionY: TEdit;
    LabelPositionZ: TLabel;
    EditPositionZ: TEdit;
    LabelUpX: TLabel;
    EditUpX: TEdit;
    LabelUpY: TLabel;
    EditUpY: TEdit;
    LabelUpZ: TLabel;
    EditUpZ: TEdit;
    LabelDirectionX: TLabel;
    EditDirectionX: TEdit;
    LabelDirectionY: TLabel;
    EditDirectionY: TEdit;
    LabelDirectionZ: TLabel;
    EditDirectionZ: TEdit;
    SpeedButtonRefresh: TSpeedButton;
    SpeedButtonApply: TSpeedButton;
    CheckBoxShowAxis: TCheckBox;
    SpeedButtonInteractive: TSpeedButton;
    TrackBarSpeed: TTrackBar;
    LabelChangeSpeed: TLabel;
    SpeedButtonPositionXY: TSpeedButton;
    SpeedButtonPositionYZ: TSpeedButton;
    SpeedButtonPositionXZ: TSpeedButton;
    Label1: TLabel;
    SpeedButtonUpXY: TSpeedButton;
    SpeedButtonUpYZ: TSpeedButton;
    SpeedButtonUpXZ: TSpeedButton;
    Label2: TLabel;
    SpeedButtonDirXY: TSpeedButton;
    SpeedButtonDirYZ: TSpeedButton;
    SpeedButtonDirXZ: TSpeedButton;
    Label3: TLabel;
    LabelScaleX: TLabel;
    EditScaleX: TEdit;
    LabelScaleY: TLabel;
    EditScaleY: TEdit;
    LabelScaleZ: TLabel;
    EditScaleZ: TEdit;
    Label4: TLabel;
    procedure EditKeyPress(Sender: TObject; var Key: Char);
    procedure SpeedButtonRefreshClick(Sender: TObject);
    procedure SpeedButtonApplyClick(Sender: TObject);
    procedure CheckBoxShowAxisClick(Sender: TObject);
    procedure EditChange(Sender: TObject);
    procedure SpeedButtonInteractiveClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    FSceneObject: TOSWBaseSceneObject;
    FCadenceAble: TFrmCadenceAble;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    class procedure Execute(ASceneObject: TOSWBaseSceneObject; ACadencer: TOSWCadencer);
    procedure DoProgress(const ProgressTime: TProgressTimes);
  end;

implementation

procedure TFrmCadenceAble.Notification(AComponent: TComponent; Operation: TOperation); {@0068E1F0}
begin
end;

procedure TFrmCadenceAble.DoProgress(const ProgressTime: TProgressTimes); {@0068E1E4}
begin
end;

procedure TFormSceneObjectInfo.EditKeyPress(Sender: TObject; var Key: Char); {@0068E1F8}
begin
end;

procedure TFormSceneObjectInfo.SpeedButtonRefreshClick(Sender: TObject); {@0068E20C}
begin
end;

procedure TFormSceneObjectInfo.SpeedButtonApplyClick(Sender: TObject); {@0068E4E8}
begin
end;

procedure TFormSceneObjectInfo.CheckBoxShowAxisClick(Sender: TObject); {@0068E8E4}
begin
end;

procedure TFormSceneObjectInfo.EditChange(Sender: TObject); {@0068E90C}
begin
end;

procedure TFormSceneObjectInfo.SpeedButtonInteractiveClick(Sender: TObject); {@0068EEE0}
begin
end;

procedure TFormSceneObjectInfo.FormClose(Sender: TObject; var Action: TCloseAction); {@0068EEE8}
begin
end;

constructor TFormSceneObjectInfo.Create(AOwner: TComponent); {@0068E91C}
begin
end;

destructor TFormSceneObjectInfo.Destroy; {@0068E8A4}
begin
end;

class procedure TFormSceneObjectInfo.Execute(ASceneObject: TOSWBaseSceneObject; ACadencer: TOSWCadencer); {@0068E78C}
begin
end;

procedure TFormSceneObjectInfo.DoProgress(const ProgressTime: TProgressTimes); {@0068E968}
begin
end;

end.
