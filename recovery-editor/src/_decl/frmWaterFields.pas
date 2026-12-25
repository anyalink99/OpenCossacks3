unit frmWaterFields;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, Buttons, XWaterField;

type
  TWaterFieldsForm = class(TForm)
    LabelWaterFieldList: TLabel;
    LabelWaterFieldHeight: TLabel;
    LabelWaterFieldWidth: TLabel;
    SpeedButtonGetAreaFromTerrain: TSpeedButton;
    ListBoxWaterFieldList: TListBox;
    EditWaterFieldHeight: TEdit;
    EditWaterFieldWidth: TEdit;
    ButtonWaterFieldAdd: TButton;
    ButtonWaterFieldRemove: TButton;
    LabelWaterFieldName: TLabel;
    EditWaterFieldName: TEdit;
    LabelWaterFieldPosition: TLabel;
    ButtonWaterFieldPosition: TButton;
    EditWaterFieldPosition: TEdit;
    LabelOffsetY: TLabel;
    EditOffsetY: TEdit;
    procedure ButtonWaterFieldAddClick(Sender: TObject);
    procedure ButtonWaterFieldRemoveClick(Sender: TObject);
    procedure EditWaterFieldWidthChange(Sender: TObject);
    procedure EditWaterFieldHeightChange(Sender: TObject);
    procedure EditWaterFieldNameChange(Sender: TObject);
    procedure ListBoxWaterFieldListClick(Sender: TObject);
    procedure SpeedButtonGetAreaFromTerrainClick(Sender: TObject);
    procedure ButtonWaterFieldPositionClick(Sender: TObject);
    procedure EditOffsetYChange(Sender: TObject);
  private
    FWaterFields: TXWaterFields;
    procedure SetWaterFields(Value: TXWaterFields);
    procedure WaterFieldListRefresh;
    procedure WaterFieldEnable;
    procedure WaterFieldDisable;
    procedure OnGetArea(Sender: TObject);
  public
    property WaterFields: TXWaterFields read FWaterFields write SetWaterFields;
  end;

var
  vWaterFieldsForm: TWaterFieldsForm;

function WaterFieldsForm: TWaterFieldsForm;
procedure ReleaseWaterFieldsForm;

implementation

procedure TWaterFieldsForm.ButtonWaterFieldAddClick(Sender: TObject); {@00748E50}
begin
end;

procedure TWaterFieldsForm.ButtonWaterFieldRemoveClick(Sender: TObject); {@00748F2C}
begin
end;

procedure TWaterFieldsForm.EditWaterFieldWidthChange(Sender: TObject); {@00748FEC}
begin
end;

procedure TWaterFieldsForm.EditWaterFieldHeightChange(Sender: TObject); {@00748F64}
begin
end;

procedure TWaterFieldsForm.EditWaterFieldNameChange(Sender: TObject); {@00749074}
begin
end;

procedure TWaterFieldsForm.ListBoxWaterFieldListClick(Sender: TObject); {@00749128}
begin
end;

procedure TWaterFieldsForm.SpeedButtonGetAreaFromTerrainClick(Sender: TObject); {@00749174}
begin
end;

procedure TWaterFieldsForm.ButtonWaterFieldPositionClick(Sender: TObject); {@00749190}
begin
end;

procedure TWaterFieldsForm.EditOffsetYChange(Sender: TObject); {@00749290}
begin
end;

procedure TWaterFieldsForm.SetWaterFields(Value: TXWaterFields); {@007488EC}
begin
end;

procedure TWaterFieldsForm.WaterFieldListRefresh; {@00748908}
begin
end;

procedure TWaterFieldsForm.WaterFieldEnable; {@00748968}
begin
end;

procedure TWaterFieldsForm.WaterFieldDisable; {@00748C1C}
begin
end;

procedure TWaterFieldsForm.OnGetArea(Sender: TObject); {@00748D9C}
begin
end;

function WaterFieldsForm: TWaterFieldsForm; {@007488C8}
begin
end;

procedure ReleaseWaterFieldsForm; {@007488AC}
begin
end;

end.
