unit frmLightPatternItem;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ComCtrls, XMapCover;

type
  TLightPatternItemForm = class(TForm)
    LabelLightPatternID: TLabel;
    EditLightPatternFrequency: TEdit;
    LabelLightPatternFrequency: TLabel;
    ButtonApply: TButton;
    ComboBoxLightPatternID: TComboBox;
    procedure EditLightPatternFrequencyChange(Sender: TObject);
    procedure ButtonApplyClick(Sender: TObject);
    procedure FormDeactivate(Sender: TObject);
  private
    FProject: TObject;
    FLightPattern: TXLightPatternItem;
    FTreeNode: TTreeNode;
    procedure SetProject(Value: TObject);
    procedure SetLightPattern(Value: TXLightPatternItem);
    procedure UpdateData;
  published
    property Project: TObject read FProject write SetProject;
    property LightPattern: TXLightPatternItem read FLightPattern write SetLightPattern;
    property TreeNode: TTreeNode read FTreeNode write FTreeNode;
  end;

var
  vLightPatternItemForm: TLightPatternItemForm;

function LightPatternItemForm: TLightPatternItemForm;
procedure ReleaseLightPatternItemForm;

implementation

procedure TLightPatternItemForm.EditLightPatternFrequencyChange(Sender: TObject); {@0073EA4C}
begin
end;

procedure TLightPatternItemForm.ButtonApplyClick(Sender: TObject); {@0073EA60}
begin
end;

procedure TLightPatternItemForm.FormDeactivate(Sender: TObject); {@0073EB2C}
begin
end;

procedure TLightPatternItemForm.SetProject(Value: TObject); {@0073E91C}
begin
end;

procedure TLightPatternItemForm.SetLightPattern(Value: TXLightPatternItem); {@0073E910}
begin
end;

procedure TLightPatternItemForm.UpdateData; {@0073E988}
begin
end;

function LightPatternItemForm: TLightPatternItemForm; {@0073E8EC}
begin
end;

procedure ReleaseLightPatternItemForm;
begin
end;

end.
