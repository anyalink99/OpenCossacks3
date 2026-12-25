unit frmResetHeightField;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, XProject;

type
  TResetHeightFieldDlg = class(TForm)
    CheckBoxRandom: TCheckBox;
    ButtonFill: TButton;
    EditHeight: TEdit;
    LabelHeight: TLabel;
    ButtonImportHeightMap: TButton;
    ButtonExportHeightMap: TButton;
    LabelMin: TLabel;
    EditMin: TEdit;
    LabelMax: TLabel;
    EditMax: TEdit;
    ButtonApplyMinMaxHeightMap: TButton;
    ButtonMoveHMToLeft: TButton;
    ButtonMoveHMToUp: TButton;
    EditMoveOffset: TEdit;
    ButtonMoveHMToRight: TButton;
    ButtonMoveHMToDown: TButton;
    CheckBoxRoundUpToPowerOf2: TCheckBox;
    procedure ButtonFillClick(Sender: TObject);
    procedure ButtonImportHeightMapClick(Sender: TObject);
    procedure ButtonExportHeightMapClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure ButtonApplyMinMaxHeightMapClick(Sender: TObject);
    procedure ButtonMoveHMToLeftClick(Sender: TObject);
    procedure ButtonMoveHMToRightClick(Sender: TObject);
    procedure ButtonMoveHMToUpClick(Sender: TObject);
    procedure ButtonMoveHMToDownClick(Sender: TObject);
  private
    FProject: TXProject;
    procedure GetMinMax(var MinHeight, MaxHeight: Single);
  public
    property Project: TXProject read FProject write FProject;
  end;

procedure ReleaseResetHeightFieldDlg;
function FormResetHeightFieldDlg: TResetHeightFieldDlg;

implementation

procedure TResetHeightFieldDlg.ButtonFillClick(Sender: TObject); {@0073566C}
begin
end;

procedure TResetHeightFieldDlg.ButtonImportHeightMapClick(Sender: TObject); {@00735808}
begin
end;

procedure TResetHeightFieldDlg.ButtonExportHeightMapClick(Sender: TObject); {@00735A8C}
begin
end;

procedure TResetHeightFieldDlg.FormShow(Sender: TObject); {@00735E78}
begin
end;

procedure TResetHeightFieldDlg.ButtonApplyMinMaxHeightMapClick(Sender: TObject); {@00735F14}
begin
end;

procedure TResetHeightFieldDlg.ButtonMoveHMToLeftClick(Sender: TObject); {@00736130}
begin
end;

procedure TResetHeightFieldDlg.ButtonMoveHMToRightClick(Sender: TObject); {@007362D0}
begin
end;

procedure TResetHeightFieldDlg.ButtonMoveHMToUpClick(Sender: TObject); {@0073646C}
begin
end;

procedure TResetHeightFieldDlg.ButtonMoveHMToDownClick(Sender: TObject); {@0073660C}
begin
end;

procedure TResetHeightFieldDlg.GetMinMax(var MinHeight, MaxHeight: Single); {@00735D6C}
begin
end;

procedure ReleaseResetHeightFieldDlg; {@0073562C}
begin
end;

function FormResetHeightFieldDlg: TResetHeightFieldDlg; {@00735648}
begin
end;

end.
