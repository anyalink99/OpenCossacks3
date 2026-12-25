unit frmHeightTileZone;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ComCtrls, XMapCover;

type
  THeightTileZoneForm = class(TForm)
    EditMinHeight: TEdit;
    LabelMinHeight: TLabel;
    LabelMaxHeight: TLabel;
    EditMaxHeight: TEdit;
    ButtonApply: TButton;
    EditName: TEdit;
    LabelName: TLabel;
    procedure ButtonApplyClick(Sender: TObject);
    procedure FormDeactivate(Sender: TObject);
    procedure EditChange(Sender: TObject);
  private
    FHeightTileZoneItem: TXHeightTileZoneItem;
    FTreeNode: TTreeNode;
    procedure SetHeightTileZoneItem(Value: TXHeightTileZoneItem);
    procedure UpdateData;
    procedure RestoreEditBackground;
  public
    property HeightTileZoneItem: TXHeightTileZoneItem read FHeightTileZoneItem write SetHeightTileZoneItem;
    property TreeNode: TTreeNode read FTreeNode write FTreeNode;
  end;

var
  vHeightTileZoneForm: THeightTileZoneForm;

function HeightTileZoneForm: THeightTileZoneForm;
procedure ReleaseHeightTileZoneForm;

implementation

procedure THeightTileZoneForm.ButtonApplyClick(Sender: TObject); {@0073BA04}
begin
end;

procedure THeightTileZoneForm.FormDeactivate(Sender: TObject); {@0073BAC0}
begin
end;

procedure THeightTileZoneForm.EditChange(Sender: TObject); {@0073BAC8}
begin
end;

procedure THeightTileZoneForm.SetHeightTileZoneItem(Value: TXHeightTileZoneItem); {@0073B950}
begin
end;

procedure THeightTileZoneForm.UpdateData; {@0073B95C}
begin
end;

procedure THeightTileZoneForm.RestoreEditBackground; {@0073BAD8}
begin
end;

function HeightTileZoneForm: THeightTileZoneForm; {@0073B92C}
begin
end;

procedure ReleaseHeightTileZoneForm;
begin
end;

end.
