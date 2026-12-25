unit frmReplaceTiles;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, XProject;

type
  TReplaceTilesDlg = class(TForm)
    ComboBoxOldTile: TComboBox;
    ComboBoxNewTile: TComboBox;
    LabelOldTile: TLabel;
    LabelNewTile: TLabel;
    CheckBoxSwapBothTiles: TCheckBox;
    ButtonOk: TButton;
    ButtonCancel: TButton;
    EditOldTileIndex: TEdit;
    EditNewTileIndex: TEdit;
    procedure ComboBoxOldTileChange(Sender: TObject);
    procedure ComboBoxNewTileChange(Sender: TObject);
    procedure ButtonOkClick(Sender: TObject);
    procedure ButtonCancelClick(Sender: TObject);
  private
    FProject: TXProject;
    procedure SetProject(Value: TXProject);
    procedure FillCOMBOBOX;
  public
    property Project: TXProject read FProject write SetProject;
  end;

var
  vReplaceTilesDlg: TReplaceTilesDlg;

function FormReplaceTilesDlg: TReplaceTilesDlg;
procedure ReleaseReplaceTilesDlg;

implementation

procedure TReplaceTilesDlg.ComboBoxOldTileChange(Sender: TObject); {@0074AFD4}
begin
end;

procedure TReplaceTilesDlg.ComboBoxNewTileChange(Sender: TObject); {@0074B030}
begin
end;

procedure TReplaceTilesDlg.ButtonOkClick(Sender: TObject); {@0074B08C}
begin
end;

procedure TReplaceTilesDlg.ButtonCancelClick(Sender: TObject); {@0074B28C}
begin
end;

procedure TReplaceTilesDlg.SetProject(Value: TXProject); {@0074AE20}
begin
end;

procedure TReplaceTilesDlg.FillCOMBOBOX; {@0074AE2C}
begin
end;

function FormReplaceTilesDlg: TReplaceTilesDlg; {@0074ADFC}
begin
end;

procedure ReleaseReplaceTilesDlg; {@0074ADE0}
begin
end;

end.
