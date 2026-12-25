unit frmButtonCollection;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, Menus, ComCtrls, Spin,
  ExtCtrls, Buttons, XButton;

type
  TFormButtonCollection = class(TForm)
    OpenDialogButtonCollection: TOpenDialog;
    SaveDialogButtonCollection: TSaveDialog;
    MainMenuButtonCollection: TMainMenu;
    MainMenuFile: TMenuItem;
    MainMenuFileOpen: TMenuItem;
    MainMenuSaveAs: TMenuItem;
    CheckBoxButtonEnable: TCheckBox;
    CheckBoxNoZWrite: TCheckBox;
    LabelButtonTop: TLabel;
    LabelButtonLeft: TLabel;
    LabelButtonWidth: TLabel;
    LabelButtonLogicHeight: TLabel;
    EditButtonTop: TEdit;
    EditButtonLeft: TEdit;
    EditButtonWidth: TEdit;
    EditButtonLogicHeight: TEdit;
    ListBoxButtonList: TListBox;
    ButtonAddButton: TButton;
    ButtonRemoveButton: TButton;
    EditButtonName: TEdit;
    LabelButtonName: TLabel;
    LabelButtonHeight: TLabel;
    EditButtonHeight: TEdit;
    LabelVAlign: TLabel;
    ComboBoxVAlign: TComboBox;
    LabelHAlign: TLabel;
    ComboBoxHAlign: TComboBox;
    MainMenuSave: TMenuItem;
    Label1: TLabel;
    MemoButtonHint: TMemo;
    CheckBoxButtonHoverEnabled: TCheckBox;
    Searchbutton1: TMenuItem;
    LabelButtonTileScaleHeight: TLabel;
    LabelButtonTileScaleWidth: TLabel;
    EditButtonTileScaleHeight: TEdit;
    EditButtonTileScaleWidth: TEdit;
    TabControlProperty: TTabControl;
    LabelPropertyMaterialName: TLabel;
    EditPropertyMaterialName: TEdit;
    LabelPropertyXOffset: TLabel;
    EditPropertyXOffset: TEdit;
    LabelPropertyYOffset: TLabel;
    EditPropertyYOffset: TEdit;
    StaticTextPropertyTextColor: TStaticText;
    LabelPropertyTextColor: TLabel;
    SpinEPropertyCursorIndex: TSpinEdit;
    LabelPropertyCursorIndex: TLabel;
    ButtonPropertyMaterialEdit: TButton;
    CheckBoxEventMouse: TCheckBox;
    CheckBoxEventKeyboard: TCheckBox;
    Bevel1: TBevel;
    LabelButtonStyle: TLabel;
    ComboBoxButtonStyle: TComboBox;
    EditPropertyTextXOffset: TEdit;
    EditPropertyTextYOffset: TEdit;
    LabelPropertyTextXOffset: TLabel;
    LabelPropertyTextYOffset: TLabel;
    LabelButtonLogicWidth: TLabel;
    EditButtonLogicWidth: TEdit;
    LabelHitMask: TLabel;
    EditHitMask: TEdit;
    Button1: TButton;
    SpeedButtonUp: TSpeedButton;
    SpeedButtonDown: TSpeedButton;
    procedure MainMenuFileOpenClick(Sender: TObject);
    procedure MainMenuSaveAsClick(Sender: TObject);
    procedure ListBoxButtonListClick(Sender: TObject);
    procedure CheckBoxButtonEnableClick(Sender: TObject);
    procedure CheckBoxNoZWriteClick(Sender: TObject);
    procedure EditButtonNameChange(Sender: TObject);
    procedure EditButtonHeightChange(Sender: TObject);
    procedure EditButtonWidthChange(Sender: TObject);
    procedure EditButtonLogicWidthChange(Sender: TObject);
    procedure EditButtonLogicHeightChange(Sender: TObject);
    procedure EditButtonTopChange(Sender: TObject);
    procedure EditButtonLeftChange(Sender: TObject);
    procedure EditPropertyMaterialNameChange(Sender: TObject);
    procedure EditPropertyXOffsetChange(Sender: TObject);
    procedure EditPropertyYOffsetChange(Sender: TObject);
    procedure ButtonAddButtonClick(Sender: TObject);
    procedure ButtonRemoveButtonClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure ButtonPropertyMaterialEditClick(Sender: TObject);
    procedure SpinEPropertyCursorIndexChange(Sender: TObject);
    procedure CheckBoxEventMouseClick(Sender: TObject);
    procedure CheckBoxEventKeyboardClick(Sender: TObject);
    procedure ComboBoxHAlignChange(Sender: TObject);
    procedure ComboBoxVAlignChange(Sender: TObject);
    procedure MainMenuSaveClick(Sender: TObject);
    procedure MemoButtonHintChange(Sender: TObject);
    procedure CheckBoxButtonHoverEnabledClick(Sender: TObject);
    procedure Searchbutton1Click(Sender: TObject);
    procedure StaticTextPropertyTextColorDblClick(Sender: TObject);
    procedure EditButtonTileScaleWidthChange(Sender: TObject);
    procedure EditButtonTileScaleHeightChange(Sender: TObject);
    procedure TabControlPropertyChange(Sender: TObject);
    procedure ComboBoxButtonStyleChange(Sender: TObject);
    procedure EditPropertyTextXOffsetChange(Sender: TObject);
    procedure EditPropertyTextYOffsetChange(Sender: TObject);
    procedure EditHitMaskChange(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure SpeedButtonUpClick(Sender: TObject);
    procedure SpeedButtonDownClick(Sender: TObject);
  private
    FFileName: string;
    FChanged: Boolean;
    FClassButtonCollection: TXButtonCollection;
    procedure SetClassButtonCollection(Value: TXButtonCollection);
    function GetCurrentProperty(AButton: TXButton): TXButtonVisibleProperties;
  public
    procedure ItemEnable;
    procedure ItemDisable;
    procedure SaveAs;
    procedure RefreshButtonList;
    procedure Save;
  published
    property ClassButtonCollection: TXButtonCollection read FClassButtonCollection write SetClassButtonCollection;
    property Filename: string read FFileName write FFileName;
  end;

function FormButtonCollection: TFormButtonCollection;
procedure ReleaseFormButtonCollection;

implementation

procedure TFormButtonCollection.MainMenuFileOpenClick(Sender: TObject); {@0062FDF0}
begin
end;

procedure TFormButtonCollection.MainMenuSaveAsClick(Sender: TObject); {@0062FF18}
begin
end;

procedure TFormButtonCollection.ListBoxButtonListClick(Sender: TObject); {@0062FF20}
begin
end;

procedure TFormButtonCollection.CheckBoxButtonEnableClick(Sender: TObject); {@0062FF6C}
begin
end;

procedure TFormButtonCollection.CheckBoxNoZWriteClick(Sender: TObject); {@0062FFF8}
begin
end;

procedure TFormButtonCollection.EditButtonNameChange(Sender: TObject); {@00630080}
begin
end;

procedure TFormButtonCollection.EditButtonHeightChange(Sender: TObject); {@0063015C}
begin
end;

procedure TFormButtonCollection.EditButtonWidthChange(Sender: TObject); {@00630230}
begin
end;

procedure TFormButtonCollection.EditButtonLogicWidthChange(Sender: TObject); {@00630304}
begin
end;

procedure TFormButtonCollection.EditButtonLogicHeightChange(Sender: TObject); {@006304B8}
begin
end;

procedure TFormButtonCollection.EditButtonTopChange(Sender: TObject); {@00630590}
begin
end;

procedure TFormButtonCollection.EditButtonLeftChange(Sender: TObject); {@00630664}
begin
end;

procedure TFormButtonCollection.EditPropertyMaterialNameChange(Sender: TObject); {@006308F0}
begin
end;

procedure TFormButtonCollection.EditPropertyXOffsetChange(Sender: TObject); {@006309C4}
begin
end;

procedure TFormButtonCollection.EditPropertyYOffsetChange(Sender: TObject); {@00630A9C}
begin
end;

procedure TFormButtonCollection.ButtonAddButtonClick(Sender: TObject); {@00630DF4}
begin
end;

procedure TFormButtonCollection.ButtonRemoveButtonClick(Sender: TObject); {@00630F18}
begin
end;

procedure TFormButtonCollection.FormCloseQuery(Sender: TObject; var CanClose: Boolean); {@00630F94}
begin
end;

procedure TFormButtonCollection.ButtonPropertyMaterialEditClick(Sender: TObject); {@00631004}
begin
end;

procedure TFormButtonCollection.SpinEPropertyCursorIndexChange(Sender: TObject); {@00631068}
begin
end;

procedure TFormButtonCollection.CheckBoxEventMouseClick(Sender: TObject); {@00631140}
begin
end;

procedure TFormButtonCollection.CheckBoxEventKeyboardClick(Sender: TObject); {@006311F4}
begin
end;

procedure TFormButtonCollection.ComboBoxHAlignChange(Sender: TObject); {@006312A8}
begin
end;

procedure TFormButtonCollection.ComboBoxVAlignChange(Sender: TObject); {@00631330}
begin
end;

procedure TFormButtonCollection.MainMenuSaveClick(Sender: TObject); {@006313B8}
begin
end;

procedure TFormButtonCollection.MemoButtonHintChange(Sender: TObject); {@006313F0}
begin
end;

procedure TFormButtonCollection.CheckBoxButtonHoverEnabledClick(Sender: TObject); {@006314BC}
begin
end;

procedure TFormButtonCollection.Searchbutton1Click(Sender: TObject); {@00631544}
begin
end;

procedure TFormButtonCollection.StaticTextPropertyTextColorDblClick(Sender: TObject); {@00630D24}
begin
end;

procedure TFormButtonCollection.EditButtonTileScaleWidthChange(Sender: TObject); {@00630738}
begin
end;

procedure TFormButtonCollection.EditButtonTileScaleHeightChange(Sender: TObject); {@00630814}
begin
end;

procedure TFormButtonCollection.TabControlPropertyChange(Sender: TObject); {@006316C4}
begin
end;

procedure TFormButtonCollection.ComboBoxButtonStyleChange(Sender: TObject); {@0063163C}
begin
end;

procedure TFormButtonCollection.EditPropertyTextXOffsetChange(Sender: TObject); {@00630B74}
begin
end;

procedure TFormButtonCollection.EditPropertyTextYOffsetChange(Sender: TObject); {@00630C4C}
begin
end;

procedure TFormButtonCollection.EditHitMaskChange(Sender: TObject); {@006303DC}
begin
end;

procedure TFormButtonCollection.Button1Click(Sender: TObject); {@0063172C}
begin
end;

procedure TFormButtonCollection.SpeedButtonUpClick(Sender: TObject); {@006317B4}
begin
end;

procedure TFormButtonCollection.SpeedButtonDownClick(Sender: TObject); {@00631830}
begin
end;

procedure TFormButtonCollection.SetClassButtonCollection(Value: TXButtonCollection); {@0062EAAC}
begin
end;

function TFormButtonCollection.GetCurrentProperty(AButton: TXButton): TXButtonVisibleProperties; {@006316D0}
begin
end;

procedure TFormButtonCollection.ItemEnable; {@0062EBFC}
begin
end;

procedure TFormButtonCollection.ItemDisable; {@0062F6CC}
begin
end;

procedure TFormButtonCollection.SaveAs; {@0062FC6C}
begin
end;

procedure TFormButtonCollection.RefreshButtonList; {@0062FD7C}
begin
end;

procedure TFormButtonCollection.Save; {@0062FDD8}
begin
end;

function FormButtonCollection: TFormButtonCollection; {@0062EA6C}
begin
end;

procedure ReleaseFormButtonCollection; {@0062EA90}
begin
end;

end.
