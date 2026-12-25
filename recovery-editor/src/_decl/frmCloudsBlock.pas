unit frmCloudsBlock;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ComCtrls, XClouds;

type
  TCloudsBlockForm = class(TForm)
    GroupBox1: TGroupBox;
    LabelWeather09: TLabel;
    LabelWeather19: TLabel;
    LabelWeather29: TLabel;
    LabelWeather39: TLabel;
    LabelWeather49: TLabel;
    LabelWeather59: TLabel;
    LabelWeather69: TLabel;
    LabelWeather79: TLabel;
    LabelWeather89: TLabel;
    LabelWeather99: TLabel;
    EditWeather09: TEdit;
    UpDownWeather09: TUpDown;
    EditWeather19: TEdit;
    EditWeather29: TEdit;
    EditWeather39: TEdit;
    UpDownWeather19: TUpDown;
    UpDownWeather29: TUpDown;
    UpDownWeather39: TUpDown;
    EditWeather49: TEdit;
    EditWeather59: TEdit;
    EditWeather69: TEdit;
    EditWeather79: TEdit;
    UpDownWeather49: TUpDown;
    UpDownWeather59: TUpDown;
    UpDownWeather69: TUpDown;
    UpDownWeather79: TUpDown;
    EditWeather89: TEdit;
    EditWeather99: TEdit;
    UpDownWeather89: TUpDown;
    UpDownWeather99: TUpDown;
    GroupBox2: TGroupBox;
    LabelCount09: TLabel;
    LabelCount59: TLabel;
    LabelCount69: TLabel;
    LabelCount19: TLabel;
    LabelCount29: TLabel;
    LabelCount79: TLabel;
    LabelCount89: TLabel;
    LabelCount99: TLabel;
    LabelCount39: TLabel;
    LabelCount49: TLabel;
    EditCount09: TEdit;
    UpDownCount09: TUpDown;
    EditCount59: TEdit;
    UpDownCount59: TUpDown;
    UpDownCount69: TUpDown;
    EditCount69: TEdit;
    EditCount19: TEdit;
    UpDownCount19: TUpDown;
    UpDownCount29: TUpDown;
    EditCount79: TEdit;
    UpDownCount79: TUpDown;
    UpDownCount89: TUpDown;
    UpDownCount99: TUpDown;
    EditCount89: TEdit;
    EditCount99: TEdit;
    EditCount29: TEdit;
    UpDownCount39: TUpDown;
    UpDownCount49: TUpDown;
    EditCount49: TEdit;
    EditCount39: TEdit;
    LabelHorizon: TLabel;
    EditHorizon: TEdit;
    UpDownHorizon: TUpDown;
    UpDownHeight: TUpDown;
    UpDownSpeedFactor: TUpDown;
    EditHeight: TEdit;
    EditSpeedFactor: TEdit;
    LabelHeight: TLabel;
    LabelSpeedFactor: TLabel;
    TrackBarFogDensity: TTrackBar;
    LabelFogDensity: TLabel;
    CheckBoxVisible: TCheckBox;
    CheckBoxActive: TCheckBox;
    ButtonSave: TButton;
    OpenDialog1: TOpenDialog;
    ButtonOpen: TButton;
    SaveDialog1: TSaveDialog;
    ButtonSaveAs: TButton;
    ButtonCloudsCollectionEdit: TButton;
    ButtonMaterialLibraryEditor: TButton;
    procedure EditHorizonChange(Sender: TObject);
    procedure EditHeightChange(Sender: TObject);
    procedure EditSpeedFactorChange(Sender: TObject);
    procedure TrackBarFogDensityChange(Sender: TObject);
    procedure EditWeather09Change(Sender: TObject);
    procedure EditWeather19Change(Sender: TObject);
    procedure EditWeather29Change(Sender: TObject);
    procedure EditWeather39Change(Sender: TObject);
    procedure EditWeather49Change(Sender: TObject);
    procedure EditWeather59Change(Sender: TObject);
    procedure EditWeather69Change(Sender: TObject);
    procedure EditWeather79Change(Sender: TObject);
    procedure EditWeather89Change(Sender: TObject);
    procedure EditWeather99Change(Sender: TObject);
    procedure EditCount09Change(Sender: TObject);
    procedure EditCount19Change(Sender: TObject);
    procedure EditCount29Change(Sender: TObject);
    procedure EditCount39Change(Sender: TObject);
    procedure EditCount49Change(Sender: TObject);
    procedure EditCount59Change(Sender: TObject);
    procedure EditCount69Change(Sender: TObject);
    procedure EditCount79Change(Sender: TObject);
    procedure EditCount89Change(Sender: TObject);
    procedure EditCount99Change(Sender: TObject);
    procedure CheckBoxVisibleClick(Sender: TObject);
    procedure CheckBoxActiveClick(Sender: TObject);
    procedure ButtonSaveClick(Sender: TObject);
    procedure ButtonOpenClick(Sender: TObject);
    procedure ButtonSaveAsClick(Sender: TObject);
    procedure ButtonCloudsCollectionEditClick(Sender: TObject);
    procedure ButtonMaterialLibraryEditorClick(Sender: TObject);
  private
    FCloudsBlock: TXCloudsBlock;
    procedure SetCloudsBlock(Value: TXCloudsBlock);
    procedure UpdateData;
  public
    property CloudsBlock: TXCloudsBlock read FCloudsBlock write SetCloudsBlock;
  end;

var
  vCloudsBlockForm: TCloudsBlockForm;

function CloudsBlockForm: TCloudsBlockForm;
procedure ReleaseCloudsBlockForm;

implementation

procedure TCloudsBlockForm.EditHorizonChange(Sender: TObject); {@006EB344}
begin
end;

procedure TCloudsBlockForm.EditHeightChange(Sender: TObject); {@006EB374}
begin
end;

procedure TCloudsBlockForm.EditSpeedFactorChange(Sender: TObject); {@006EB3A4}
begin
end;

procedure TCloudsBlockForm.TrackBarFogDensityChange(Sender: TObject); {@006EB3D4}
begin
end;

procedure TCloudsBlockForm.EditWeather09Change(Sender: TObject); {@006EB45C}
begin
end;

procedure TCloudsBlockForm.EditWeather19Change(Sender: TObject); {@006EB48C}
begin
end;

procedure TCloudsBlockForm.EditWeather29Change(Sender: TObject); {@006EB4BC}
begin
end;

procedure TCloudsBlockForm.EditWeather39Change(Sender: TObject); {@006EB4EC}
begin
end;

procedure TCloudsBlockForm.EditWeather49Change(Sender: TObject); {@006EB51C}
begin
end;

procedure TCloudsBlockForm.EditWeather59Change(Sender: TObject); {@006EB54C}
begin
end;

procedure TCloudsBlockForm.EditWeather69Change(Sender: TObject); {@006EB57C}
begin
end;

procedure TCloudsBlockForm.EditWeather79Change(Sender: TObject); {@006EB5AC}
begin
end;

procedure TCloudsBlockForm.EditWeather89Change(Sender: TObject); {@006EB5DC}
begin
end;

procedure TCloudsBlockForm.EditWeather99Change(Sender: TObject); {@006EB60C}
begin
end;

procedure TCloudsBlockForm.EditCount09Change(Sender: TObject); {@006EB63C}
begin
end;

procedure TCloudsBlockForm.EditCount19Change(Sender: TObject); {@006EB664}
begin
end;

procedure TCloudsBlockForm.EditCount29Change(Sender: TObject); {@006EB68C}
begin
end;

procedure TCloudsBlockForm.EditCount39Change(Sender: TObject); {@006EB6B4}
begin
end;

procedure TCloudsBlockForm.EditCount49Change(Sender: TObject); {@006EB6DC}
begin
end;

procedure TCloudsBlockForm.EditCount59Change(Sender: TObject); {@006EB704}
begin
end;

procedure TCloudsBlockForm.EditCount69Change(Sender: TObject); {@006EB72C}
begin
end;

procedure TCloudsBlockForm.EditCount79Change(Sender: TObject); {@006EB754}
begin
end;

procedure TCloudsBlockForm.EditCount89Change(Sender: TObject); {@006EB77C}
begin
end;

procedure TCloudsBlockForm.EditCount99Change(Sender: TObject); {@006EB7A4}
begin
end;

procedure TCloudsBlockForm.CheckBoxVisibleClick(Sender: TObject); {@006EB7CC}
begin
end;

procedure TCloudsBlockForm.CheckBoxActiveClick(Sender: TObject); {@006EB7F4}
begin
end;

procedure TCloudsBlockForm.ButtonSaveClick(Sender: TObject); {@006EB890}
begin
end;

procedure TCloudsBlockForm.ButtonOpenClick(Sender: TObject); {@006EB81C}
begin
end;

procedure TCloudsBlockForm.ButtonSaveAsClick(Sender: TObject); {@006EB8AC}
begin
end;

procedure TCloudsBlockForm.ButtonCloudsCollectionEditClick(Sender: TObject); {@006EB918}
begin
end;

procedure TCloudsBlockForm.ButtonMaterialLibraryEditorClick(Sender: TObject); {@006EB96C}
begin
end;

procedure TCloudsBlockForm.SetCloudsBlock(Value: TXCloudsBlock); {@006EB000}
begin
end;

procedure TCloudsBlockForm.UpdateData; {@006EB00C}
begin
end;

function CloudsBlockForm: TCloudsBlockForm; {@006EAFDC}
begin
end;

procedure ReleaseCloudsBlockForm; {@006EAFC0}
begin
end;

end.
