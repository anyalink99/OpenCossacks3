unit frmColorTableInterface;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ComCtrls, Buttons,
  XColorTable, XDateTimeManager, XEnvironment;

type
  TColorTableInterfaceForm = class(TForm)
    R: TLabel;
    G: TLabel;
    B: TLabel;
    LabelA: TLabel;
    ButtonGlobalTime: TButton;
    EditR: TEdit;
    EditG: TEdit;
    EditB: TEdit;
    EditA: TEdit;
    UpDownR: TUpDown;
    UpDownG: TUpDown;
    UpDownB: TUpDown;
    UpDownA: TUpDown;
    ButtonSaveCurrent: TButton;
    ButtonSaveAll: TButton;
    ButtonColorCustom: TButton;
    ListBoxMonth: TListBox;
    ListBoxHour: TListBox;
    ListBoxType: TListBox;
    ColorDialogAll: TColorDialog;
    ButtonApply: TButton;
    LabelFogStart: TLabel;
    EditFogStart: TEdit;
    UpDownFogStart: TUpDown;
    EditFogEnd: TEdit;
    UpDownFogEnd: TUpDown;
    LabelFogEnd: TLabel;
    CheckBoxAutoUpdate: TCheckBox;
    SpeedButtonStayOnTop: TSpeedButton;
    LabelFogMode: TLabel;
    ComboBoxFogMode: TComboBox;
    LabelHFogStart: TLabel;
    EditHFogStart: TEdit;
    UpDownHFogStart: TUpDown;
    LabelHFogMode: TLabel;
    ComboBoxHFogMode: TComboBox;
    ButtonViewTable: TButton;
    ComboBoxCopyFromMonth: TComboBox;
    ButtonCopyFromMonth: TButton;
    ComboBoxTables: TComboBox;
    LabelFogDepthFactor: TLabel;
    EditFogDepthFactor: TEdit;
    LabelCurrentTable: TLabel;
    ButtonAddTable: TButton;
    ButtonDeleteTable: TButton;
    ButtonEditTable: TButton;
    ButtonSaveFull: TButton;
    ButtonSaveCurrentTable: TButton;
    ButtonCurrentLightToTable: TButton;
    ButtonGetSkyAmbToFog: TButton;
    EditFogExpDepthFactor: TEdit;
    LabelFogExpDepthFactor: TLabel;
    procedure ButtonColorCustomClick(Sender: TObject);
    procedure ButtonApplyClick(Sender: TObject);
    procedure ButtonGlobalTimeClick(Sender: TObject);
    procedure ButtonSaveCurrentClick(Sender: TObject);
    procedure ButtonSaveAllClick(Sender: TObject);
    procedure ListBoxTypeClick(Sender: TObject);
    procedure ListBoxHourClick(Sender: TObject);
    procedure ListBoxMonthClick(Sender: TObject);
    procedure EditRChange(Sender: TObject);
    procedure SpeedButtonStayOnTopClick(Sender: TObject);
    procedure ButtonViewTableClick(Sender: TObject);
    procedure ButtonCopyFromMonthClick(Sender: TObject);
    procedure ButtonAddTableClick(Sender: TObject);
    procedure ComboBoxTablesChange(Sender: TObject);
    procedure ButtonDeleteTableClick(Sender: TObject);
    procedure ButtonEditTableClick(Sender: TObject);
    procedure ButtonSaveFullClick(Sender: TObject);
    procedure ButtonCurrentLightToTableClick(Sender: TObject);
    procedure ButtonSaveCurrentTableClick(Sender: TObject);
    procedure ButtonGetSkyAmbToFogClick(Sender: TObject);
  private
    FEnvironment: TXEnvironment;
    procedure SetEnvironment(Value: TXEnvironment);
    function GetColorTableInterface: TXColorTableInterface;
    function GetDateTimeManager: TXDateTimeManager;
    function GetSelectedColorTableItem: TXColorTableItem;
  public
    procedure UpdateData;
  published
    property Environment: TXEnvironment read FEnvironment write SetEnvironment;
    property ColorTableInterface: TXColorTableInterface read GetColorTableInterface;
    property DateTimeManager: TXDateTimeManager read GetDateTimeManager;
    property SelectedColorTableItem: TXColorTableItem read GetSelectedColorTableItem;
  end;

procedure ReleaseColorTableIterfaceForm;
function ColorTableInterfaceForm: TColorTableInterfaceForm;

implementation

procedure TColorTableInterfaceForm.ButtonColorCustomClick(Sender: TObject); {@006E6B4C}
begin
end;

procedure TColorTableInterfaceForm.ButtonApplyClick(Sender: TObject); {@006E70EC}
begin
end;

procedure TColorTableInterfaceForm.ButtonGlobalTimeClick(Sender: TObject); {@006E7858}
begin
end;

procedure TColorTableInterfaceForm.ButtonSaveCurrentClick(Sender: TObject); {@006E78C4}
begin
end;

procedure TColorTableInterfaceForm.ButtonSaveAllClick(Sender: TObject); {@006E792C}
begin
end;

procedure TColorTableInterfaceForm.ListBoxTypeClick(Sender: TObject); {@006E7984}
begin
end;

procedure TColorTableInterfaceForm.ListBoxHourClick(Sender: TObject); {@006E798C}
begin
end;

procedure TColorTableInterfaceForm.ListBoxMonthClick(Sender: TObject); {@006E7994}
begin
end;

procedure TColorTableInterfaceForm.EditRChange(Sender: TObject); {@006E799C}
begin
end;

procedure TColorTableInterfaceForm.SpeedButtonStayOnTopClick(Sender: TObject); {@006E811C}
begin
end;

procedure TColorTableInterfaceForm.ButtonViewTableClick(Sender: TObject); {@006E813C}
begin
end;

procedure TColorTableInterfaceForm.ButtonCopyFromMonthClick(Sender: TObject); {@006E816C}
begin
end;

procedure TColorTableInterfaceForm.ButtonAddTableClick(Sender: TObject); {@006E8818}
begin
end;

procedure TColorTableInterfaceForm.ComboBoxTablesChange(Sender: TObject); {@006E891C}
begin
end;

procedure TColorTableInterfaceForm.ButtonDeleteTableClick(Sender: TObject); {@006E8950}
begin
end;

procedure TColorTableInterfaceForm.ButtonEditTableClick(Sender: TObject); {@006E899C}
begin
end;

procedure TColorTableInterfaceForm.ButtonSaveFullClick(Sender: TObject); {@006E8A50}
begin
end;

procedure TColorTableInterfaceForm.ButtonCurrentLightToTableClick(Sender: TObject); {@006E8A78}
begin
end;

procedure TColorTableInterfaceForm.ButtonSaveCurrentTableClick(Sender: TObject); {@006E8D78}
begin
end;

procedure TColorTableInterfaceForm.ButtonGetSkyAmbToFogClick(Sender: TObject); {@006E8DA0}
begin
end;

procedure TColorTableInterfaceForm.SetEnvironment(Value: TXEnvironment); {@006E6BE8}
begin
end;

function TColorTableInterfaceForm.GetColorTableInterface: TXColorTableInterface; {@006E6BF0}
begin
end;

function TColorTableInterfaceForm.GetDateTimeManager: TXDateTimeManager; {@006E6C04}
begin
end;

function TColorTableInterfaceForm.GetSelectedColorTableItem: TXColorTableItem; {@006E6AB8}
begin
end;

procedure TColorTableInterfaceForm.UpdateData; {@006E6C18}
begin
end;

procedure ReleaseColorTableIterfaceForm; {@006E6A78}
begin
end;

function ColorTableInterfaceForm: TColorTableInterfaceForm; {@006E6A94}
begin
end;

end.
