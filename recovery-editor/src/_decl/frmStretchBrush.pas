unit frmStretchBrush;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Buttons, ExtDlgs, StdCtrls, ExtCtrls,
  XStretchBrush;

type
  TFormStretchBrush = class(TForm)
    SpeedButtonStayOnTop: TSpeedButton;
    OpenPictureDialog: TOpenPictureDialog;
    ButtonBrushArrowSetup: TButton;
    LabelArrowOffset: TLabel;
    EditArrowOffset: TEdit;
    CheckBoxBrushBorder: TCheckBox;
    ButtonLineOption: TButton;
    BevelBrush: TBevel;
    BevelArrow: TBevel;
    CheckBoxArrowDraw: TCheckBox;
    LabelArrowLength: TLabel;
    EditArrowLength: TEdit;
    SpeedButtonLoadFromFile: TSpeedButton;
    SpeedButtonSaveToFile: TSpeedButton;
    OpenDialog: TOpenDialog;
    SaveDialog: TSaveDialog;
    LabelMatUnitPosName: TLabel;
    EditMatUnitPosName: TEdit;
    LabelDefMaterialName: TLabel;
    EditDefMatName: TEdit;
    LabelArrowMoveMatName: TLabel;
    EditArrowMoveMatName: TEdit;
    LabelArrowAttackMatName: TLabel;
    EditArrowAttackMatName: TEdit;
    LabelArrowTestWidth: TLabel;
    EditArrowTestWidth: TEdit;
    LabelArrowTestHeight: TLabel;
    EditArrowTestHeight: TEdit;
    ButtonTargetArrowSetup: TButton;
    LabelFadeTime: TLabel;
    EditFadeTime: TEdit;
    EditTargetArrowMinAngle: TEdit;
    LabelTargetArrowMinAngle: TLabel;
    LabelTargetArrowOffset: TLabel;
    LabelTargetArrowLength: TLabel;
    EditTargetArrowLength: TEdit;
    EditTargetArrowOffset: TEdit;
    Bevel1: TBevel;
    procedure ButtonLineOptionClick(Sender: TObject);
    procedure SpeedButtonStayOnTopClick(Sender: TObject);
    procedure CheckBoxBrushBorderClick(Sender: TObject);
    procedure ButtonBrushArrowSetupClick(Sender: TObject);
    procedure EditArrowLengthChange(Sender: TObject);
    procedure EditArrowOffsetChange(Sender: TObject);
    procedure CheckBoxArrowDrawClick(Sender: TObject);
    procedure SpeedButtonLoadFromFileClick(Sender: TObject);
    procedure SpeedButtonSaveToFileClick(Sender: TObject);
    procedure EditMatUnitPosNameChange(Sender: TObject);
    procedure EditDefMatNameChange(Sender: TObject);
    procedure EditArrowMoveMatNameChange(Sender: TObject);
    procedure EditArrowTestWidthChange(Sender: TObject);
    procedure EditArrowTestHeightChange(Sender: TObject);
    procedure EditArrowAttackMatNameChange(Sender: TObject);
    procedure ButtonTargetArrowSetupClick(Sender: TObject);
    procedure EditFadeTimeChange(Sender: TObject);
    procedure EditTargetArrowMinAngleChange(Sender: TObject);
    procedure EditTargetArrowOffsetChange(Sender: TObject);
    procedure EditTargetArrowLengthChange(Sender: TObject);
  private
    FModified: Boolean;
    FStretchBrush: TXStretchBrush;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure SetStretchBrush(Value: TXStretchBrush);
    procedure DisableStretchBrush;
    procedure EnableStretchBrush;
    property StretchBrush: TXStretchBrush read FStretchBrush write SetStretchBrush;
    property Modified: Boolean read FModified write FModified;
  end;

function FormStretchBrush: TFormStretchBrush;

implementation

procedure TFormStretchBrush.ButtonLineOptionClick(Sender: TObject); {@007198E0}
begin
end;

procedure TFormStretchBrush.SpeedButtonStayOnTopClick(Sender: TObject); {@00719918}
begin
end;

procedure TFormStretchBrush.CheckBoxBrushBorderClick(Sender: TObject); {@00719938}
begin
end;

procedure TFormStretchBrush.ButtonBrushArrowSetupClick(Sender: TObject); {@00719968}
begin
end;

procedure TFormStretchBrush.EditArrowLengthChange(Sender: TObject); {@007199A0}
begin
end;

procedure TFormStretchBrush.EditArrowOffsetChange(Sender: TObject); {@00719A90}
begin
end;

procedure TFormStretchBrush.CheckBoxArrowDrawClick(Sender: TObject); {@00719B80}
begin
end;

procedure TFormStretchBrush.SpeedButtonLoadFromFileClick(Sender: TObject); {@00719BB0}
begin
end;

procedure TFormStretchBrush.SpeedButtonSaveToFileClick(Sender: TObject); {@00719C28}
begin
end;

procedure TFormStretchBrush.EditMatUnitPosNameChange(Sender: TObject); {@00719C94}
begin
end;

procedure TFormStretchBrush.EditDefMatNameChange(Sender: TObject); {@00719CF8}
begin
end;

procedure TFormStretchBrush.EditArrowMoveMatNameChange(Sender: TObject); {@00719D78}
begin
end;

procedure TFormStretchBrush.EditArrowTestWidthChange(Sender: TObject); {@00719DF8}
begin
end;

procedure TFormStretchBrush.EditArrowTestHeightChange(Sender: TObject); {@00719E68}
begin
end;

procedure TFormStretchBrush.EditArrowAttackMatNameChange(Sender: TObject); {@00719ED8}
begin
end;

procedure TFormStretchBrush.ButtonTargetArrowSetupClick(Sender: TObject); {@00719F58}
begin
end;

procedure TFormStretchBrush.EditFadeTimeChange(Sender: TObject); {@00719F90}
begin
end;

procedure TFormStretchBrush.EditTargetArrowMinAngleChange(Sender: TObject); {@0071A004}
begin
end;

procedure TFormStretchBrush.EditTargetArrowOffsetChange(Sender: TObject); {@00719B08}
begin
end;

procedure TFormStretchBrush.EditTargetArrowLengthChange(Sender: TObject); {@00719A18}
begin
end;

constructor TFormStretchBrush.Create(AOwner: TComponent); {@00718EEC}
begin
end;

destructor TFormStretchBrush.Destroy; {@00718F38}
begin
end;

procedure TFormStretchBrush.SetStretchBrush(Value: TXStretchBrush); {@00718F60}
begin
end;

procedure TFormStretchBrush.DisableStretchBrush; {@00718F84}
begin
end;

procedure TFormStretchBrush.EnableStretchBrush; {@00719290}
begin
end;

function FormStretchBrush: TFormStretchBrush; {@00718EC8}
begin
end;

end.
