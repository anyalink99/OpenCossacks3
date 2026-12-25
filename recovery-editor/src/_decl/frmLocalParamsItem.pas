unit frmLocalParamsItem;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, XMapCover;

type
  TLocalParamsItemForm = class(TForm)
    ComboBoxLocalParamsItem: TComboBox;
    LabelLocalParamsItem: TLabel;
    EditMapFrequency: TEdit;
    LabelMapFrequency: TLabel;
    ButtonApply: TButton;
    CheckBoxOnMap: TCheckBox;
    CheckBoxOnBorder: TCheckBox;
    LabelBorderFrequency: TLabel;
    EditBorderFrequency: TEdit;
    procedure ButtonApplyClick(Sender: TObject);
    procedure ComboBoxLocalParamsItemChange(Sender: TObject);
    procedure EditMapFrequencyChange(Sender: TObject);
    procedure FormDeactivate(Sender: TObject);
    procedure EditBorderFrequencyChange(Sender: TObject);
  private
    FTerrainLocalParams: TXTerrainLocalParams;
    FProject: TObject;
    procedure SetTerrainLocalParams(Value: TXTerrainLocalParams);
    procedure SetProject(Value: TObject);
    procedure UpdateData;
  public
    property TerrainLocalParams: TXTerrainLocalParams read FTerrainLocalParams write SetTerrainLocalParams;
    property Project: TObject read FProject write SetProject;
  end;

var
  vLocalParamsItemForm: TLocalParamsItemForm;

function LocalParamsItemForm: TLocalParamsItemForm;
procedure ReleaseLocalParamsItemForm;

implementation

procedure TLocalParamsItemForm.ButtonApplyClick(Sender: TObject); {@0073E460}
begin
end;

procedure TLocalParamsItemForm.ComboBoxLocalParamsItemChange(Sender: TObject); {@0073E57C}
begin
end;

procedure TLocalParamsItemForm.EditMapFrequencyChange(Sender: TObject); {@0073E590}
begin
end;

procedure TLocalParamsItemForm.FormDeactivate(Sender: TObject); {@0073E5A4}
begin
end;

procedure TLocalParamsItemForm.EditBorderFrequencyChange(Sender: TObject); {@0073E5AC}
begin
end;

procedure TLocalParamsItemForm.SetTerrainLocalParams(Value: TXTerrainLocalParams); {@0073E2C8}
begin
end;

procedure TLocalParamsItemForm.SetProject(Value: TObject); {@0073E2D4}
begin
end;

procedure TLocalParamsItemForm.UpdateData; {@0073E33C}
begin
end;

function LocalParamsItemForm: TLocalParamsItemForm; {@0073E2A4}
begin
end;

procedure ReleaseLocalParamsItemForm;
begin
end;

end.
