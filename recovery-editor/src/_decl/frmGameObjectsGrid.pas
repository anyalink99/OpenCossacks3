unit frmGameObjectsGrid;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ComCtrls, Grids, XTypes, XGameObjectsGrid;

type
  TGameObjectsGridForm = class(TForm)
    StringGridGameObjects: TStringGrid;
    ButtonRebuild: TButton;
    ComboBoxGameObjectsGrid: TComboBox;
    Width: TLabel;
    EditWidth: TEdit;
    UpDownWidth: TUpDown;
    LabelHeight: TLabel;
    EditHeight: TEdit;
    UpDownHeight: TUpDown;
    LabelPhisicalWidth: TLabel;
    EditPhisicalWidth: TEdit;
    UpDownPhisicalWidth: TUpDown;
    LabelPhisicalHeight: TLabel;
    EditPhisicalHeight: TEdit;
    UpDownPhisicalHeight: TUpDown;
    ButtonTrim: TButton;
    LabelUsedTopRowIndex: TLabel;
    LabelUsedBottomRowIndex: TLabel;
    LabelUsedLeftColIndex: TLabel;
    LabelUsedRightColIndex: TLabel;
    LabelUsedTopRowIndexRes: TLabel;
    LabelUsedBottomRowIndexRes: TLabel;
    LabelUsedLeftColIndexRes: TLabel;
    LabelUsedRightColIndexRes: TLabel;
    ButtonHeightReflect: TButton;
    ButtonWidthReflect: TButton;
    ButtonDefragmantation: TButton;
    procedure ButtonRebuildClick(Sender: TObject);
    procedure ButtonTrimClick(Sender: TObject);
    procedure ComboBoxGameObjectsGridChange(Sender: TObject);
    procedure UpDownWidthClick(Sender: TObject; Button: TUDBtnType);
    procedure UpDownHeightClick(Sender: TObject; Button: TUDBtnType);
    procedure UpDownPhisicalWidthClick(Sender: TObject; Button: TUDBtnType);
    procedure UpDownPhisicalHeightClick(Sender: TObject; Button: TUDBtnType);
    procedure ButtonHeightReflectClick(Sender: TObject);
    procedure ButtonWidthReflectClick(Sender: TObject);
    procedure ButtonDefragmantationClick(Sender: TObject);
  private
    FGameObjectsGrid: TXGameObjectsGrid;
  public
    procedure SetGameObjectsGrid(Value: TXGameObjectsGrid);
    procedure UpdateData;
  end;

procedure ReleaseGameObjectsGridForm;
function GameObjectsGridForm: TGameObjectsGridForm;

implementation

procedure TGameObjectsGridForm.ButtonRebuildClick(Sender: TObject); {@006D3A94}
begin
end;

procedure TGameObjectsGridForm.ButtonTrimClick(Sender: TObject); {@006D3AB0}
begin
end;

procedure TGameObjectsGridForm.ComboBoxGameObjectsGridChange(Sender: TObject); {@006D3AC0}
begin
end;

procedure TGameObjectsGridForm.UpDownWidthClick(Sender: TObject; Button: TUDBtnType); {@006D3A34}
begin
end;

procedure TGameObjectsGridForm.UpDownHeightClick(Sender: TObject; Button: TUDBtnType); {@006D3A44}
begin
end;

procedure TGameObjectsGridForm.UpDownPhisicalWidthClick(Sender: TObject; Button: TUDBtnType); {@006D3A54}
begin
end;

procedure TGameObjectsGridForm.UpDownPhisicalHeightClick(Sender: TObject; Button: TUDBtnType); {@006D3A84}
begin
end;

procedure TGameObjectsGridForm.ButtonHeightReflectClick(Sender: TObject); {@006D3B4C}
begin
end;

procedure TGameObjectsGridForm.ButtonWidthReflectClick(Sender: TObject); {@006D3B68}
begin
end;

procedure TGameObjectsGridForm.ButtonDefragmantationClick(Sender: TObject); {@006D3B84}
begin
end;

procedure TGameObjectsGridForm.SetGameObjectsGrid(Value: TXGameObjectsGrid); {@006D37F0}
begin
end;

procedure TGameObjectsGridForm.UpdateData; {@006D37FC}
begin
end;

procedure ReleaseGameObjectsGridForm; {@006D37B0}
begin
end;

function GameObjectsGridForm: TGameObjectsGridForm; {@006D37CC}
begin
end;

end.
