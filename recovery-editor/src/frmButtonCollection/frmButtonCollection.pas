unit frmButtonCollection;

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

uses
  OSWVectorTypes, OSWGeometry, OSWTexture, OSWGui, frmTools, frmColorEditor, frmMaterialLibrary;

{$R *.dfm}

var
  vFormButtonCollection: TFormButtonCollection;

function FormButtonCollection: TFormButtonCollection;
begin
  if vFormButtonCollection = nil then
    vFormButtonCollection := TFormButtonCollection.Create(nil);
  Result := vFormButtonCollection;
end;

procedure ReleaseFormButtonCollection;
begin
  if vFormButtonCollection <> nil then
  begin
    vFormButtonCollection.Free;
    vFormButtonCollection := nil;
  end;
end;

procedure TFormButtonCollection.SetClassButtonCollection(Value: TXButtonCollection);
var
  VAlign: TOSWVAlign;
  HAlign: TOSWHAlign;
  ButtonStyle: TXButtonStyle;
begin
  ComboBoxVAlign.Items.BeginUpdate;
  ComboBoxVAlign.Clear;
  for VAlign := Low(TOSWVAlign) to High(TOSWVAlign) do
    ComboBoxVAlign.AddItem(ctOSWVAlign[VAlign], nil);
  ComboBoxVAlign.Items.EndUpdate;
  ComboBoxHAlign.Items.BeginUpdate;
  ComboBoxHAlign.Clear;
  for HAlign := Low(TOSWHAlign) to High(TOSWHAlign) do
    ComboBoxHAlign.AddItem(ctOSWHAlign[HAlign], nil);
  ComboBoxHAlign.Items.EndUpdate;
  ComboBoxButtonStyle.Items.BeginUpdate;
  ComboBoxButtonStyle.Clear;
  for ButtonStyle := Low(TXButtonStyle) to High(TXButtonStyle) do
    ComboBoxButtonStyle.AddItem(ctXButtonStyle[ButtonStyle], nil);
  ComboBoxButtonStyle.Items.EndUpdate;
  FClassButtonCollection := Value;
  if FClassButtonCollection <> nil then
  begin
    FFileName := FClassButtonCollection.FileName;
    MainMenuSaveAs.Enabled := False;
    MainMenuSave.Enabled := False;
    RefreshButtonList;
    ItemDisable;
  end;
  FChanged := False;
end;

procedure TFormButtonCollection.ItemEnable;
var
  I: Integer;
begin
  TabControlProperty.Enabled := True;
  CheckBoxButtonEnable.Enabled := True;
  CheckBoxButtonEnable.OnClick := nil;
  CheckBoxButtonEnable.Checked := ClassButtonCollection.ButtonItem[ListBoxButtonList.ItemIndex].Button.Enable;
  CheckBoxButtonEnable.OnClick := CheckBoxButtonEnableClick;
  CheckBoxButtonHoverEnabled.Enabled := True;
  TXFrmTools.SetValue(CheckBoxButtonHoverEnabled,
    ClassButtonCollection.ButtonItem[ListBoxButtonList.ItemIndex].Button.HoverEnabled);
  CheckBoxNoZWrite.Enabled := True;
  CheckBoxNoZWrite.OnClick := nil;
  CheckBoxNoZWrite.Checked := ClassButtonCollection.ButtonItem[ListBoxButtonList.ItemIndex].Button.NoZWrite;
  CheckBoxNoZWrite.OnClick := CheckBoxNoZWriteClick;
  TXFrmTools.SetValue(ComboBoxVAlign,
    Ord(ClassButtonCollection.ButtonItem[ListBoxButtonList.ItemIndex].Button.VAlign));
  TXFrmTools.SetValue(ComboBoxHAlign,
    Ord(ClassButtonCollection.ButtonItem[ListBoxButtonList.ItemIndex].Button.HAlign));
  ComboBoxVAlign.Enabled := True;
  ComboBoxHAlign.Enabled := True;
  TXFrmTools.SetValue(EditHitMask, ClassButtonCollection.ButtonItem[ListBoxButtonList.ItemIndex].Button.HitMaskName);
  EditHitMask.Enabled := True;
  TXFrmTools.SetValue(ComboBoxButtonStyle,
    Ord(ClassButtonCollection.ButtonItem[ListBoxButtonList.ItemIndex].Button.ButtonStyle));
  ComboBoxButtonStyle.Enabled := True;
  MemoButtonHint.Enabled := True;
  TXFrmTools.SetValue(MemoButtonHint, ClassButtonCollection.ButtonItem[ListBoxButtonList.ItemIndex].Button.Hint);
  LabelButtonName.Enabled := True;
  EditButtonName.Enabled := True;
  EditButtonName.OnChange := nil;
  EditButtonName.Text := ClassButtonCollection.ButtonItem[ListBoxButtonList.ItemIndex].Name;
  EditButtonName.OnChange := EditButtonNameChange;
  ButtonRemoveButton.Enabled := True;
  LabelButtonHeight.Enabled := True;
  EditButtonHeight.Enabled := True;
  EditButtonHeight.OnChange := nil;
  EditButtonHeight.Text := FloatToStr(ClassButtonCollection.ButtonItem[ListBoxButtonList.ItemIndex].Button.Height);
  EditButtonHeight.OnChange := EditButtonHeightChange;
  LabelButtonWidth.Enabled := True;
  EditButtonWidth.Enabled := True;
  EditButtonWidth.OnChange := nil;
  EditButtonWidth.Text := FloatToStr(ClassButtonCollection.ButtonItem[ListBoxButtonList.ItemIndex].Button.Width);
  EditButtonWidth.OnChange := EditButtonWidthChange;
  LabelButtonLogicWidth.Enabled := True;
  EditButtonLogicWidth.Enabled := True;
  EditButtonLogicWidth.OnChange := nil;
  EditButtonLogicWidth.Text :=
    IntToStr(ClassButtonCollection.ButtonItem[ListBoxButtonList.ItemIndex].Button.LogicWidth);
  EditButtonLogicWidth.OnChange := EditButtonLogicWidthChange;
  LabelButtonLogicHeight.Enabled := True;
  EditButtonLogicHeight.Enabled := True;
  EditButtonLogicHeight.OnChange := nil;
  EditButtonLogicHeight.Text :=
    IntToStr(ClassButtonCollection.ButtonItem[ListBoxButtonList.ItemIndex].Button.LogicHeight);
  EditButtonLogicHeight.OnChange := EditButtonLogicHeightChange;
  LabelButtonTop.Enabled := True;
  EditButtonTop.Enabled := True;
  EditButtonTop.OnChange := nil;
  EditButtonTop.Text := FloatToStr(ClassButtonCollection.ButtonItem[ListBoxButtonList.ItemIndex].Button.PositionY);
  EditButtonTop.OnChange := EditButtonTopChange;
  LabelButtonLeft.Enabled := True;
  EditButtonLeft.Enabled := True;
  EditButtonLeft.OnChange := nil;
  EditButtonLeft.Text := FloatToStr(ClassButtonCollection.ButtonItem[ListBoxButtonList.ItemIndex].Button.PositionX);
  EditButtonLeft.OnChange := EditButtonLeftChange;
  LabelButtonTileScaleWidth.Enabled := True;
  EditButtonTileScaleWidth.Enabled := True;
  EditButtonTileScaleWidth.OnChange := nil;
  EditButtonTileScaleWidth.Text :=
    FloatToStr(ClassButtonCollection.ButtonItem[ListBoxButtonList.ItemIndex].Button.TileScaleX);
  EditButtonTileScaleWidth.OnChange := EditButtonTileScaleWidthChange;
  LabelButtonTileScaleHeight.Enabled := True;
  EditButtonTileScaleHeight.Enabled := True;
  EditButtonTileScaleHeight.OnChange := nil;
  EditButtonTileScaleHeight.Text :=
    FloatToStr(ClassButtonCollection.ButtonItem[ListBoxButtonList.ItemIndex].Button.TileScaleY);
  EditButtonTileScaleHeight.OnChange := EditButtonTileScaleHeightChange;
  CheckBoxEventMouse.Enabled := True;
  CheckBoxEventKeyboard.Enabled := True;
  with ClassButtonCollection.ButtonItem[ListBoxButtonList.ItemIndex].Button do
  begin
    TXFrmTools.SetValue(CheckBoxEventMouse, ceMouse in Events);
    TXFrmTools.SetValue(CheckBoxEventKeyboard, ceKeyPress in Events);
  end;
  LabelPropertyCursorIndex.Enabled := True;
  SpinEPropertyCursorIndex.Enabled := True;
  SpinEPropertyCursorIndex.OnChange := nil;
  SpinEPropertyCursorIndex.Value :=
    GetCurrentProperty(ClassButtonCollection.ButtonItem[ListBoxButtonList.ItemIndex].Button).CursorIndex;
  SpinEPropertyCursorIndex.OnChange := SpinEPropertyCursorIndexChange;
  LabelPropertyMaterialName.Enabled := True;
  EditPropertyMaterialName.Enabled := True;
  EditPropertyMaterialName.OnChange := nil;
  EditPropertyMaterialName.Text :=
    GetCurrentProperty(ClassButtonCollection.ButtonItem[ListBoxButtonList.ItemIndex].Button).TextureName;
  EditPropertyMaterialName.OnChange := EditPropertyMaterialNameChange;
  ButtonPropertyMaterialEdit.Enabled := True;
  LabelPropertyXOffset.Enabled := True;
  EditPropertyXOffset.Enabled := True;
  EditPropertyXOffset.OnChange := nil;
  EditPropertyXOffset.Text :=
    IntToStr(GetCurrentProperty(ClassButtonCollection.ButtonItem[ListBoxButtonList.ItemIndex].Button).XOffset);
  EditPropertyXOffset.OnChange := EditPropertyXOffsetChange;
  LabelPropertyYOffset.Enabled := True;
  EditPropertyYOffset.Enabled := True;
  EditPropertyYOffset.OnChange := nil;
  EditPropertyYOffset.Text :=
    IntToStr(GetCurrentProperty(ClassButtonCollection.ButtonItem[ListBoxButtonList.ItemIndex].Button).YOffset);
  EditPropertyYOffset.OnChange := EditPropertyYOffsetChange;
  LabelPropertyTextXOffset.Enabled := True;
  EditPropertyTextXOffset.Enabled := True;
  EditPropertyTextXOffset.OnChange := nil;
  EditPropertyTextXOffset.Text :=
    IntToStr(GetCurrentProperty(ClassButtonCollection.ButtonItem[ListBoxButtonList.ItemIndex].Button).TextXOffset);
  EditPropertyTextXOffset.OnChange := EditPropertyTextXOffsetChange;
  LabelPropertyTextYOffset.Enabled := True;
  EditPropertyTextYOffset.Enabled := True;
  EditPropertyTextYOffset.OnChange := nil;
  EditPropertyTextYOffset.Text :=
    IntToStr(GetCurrentProperty(ClassButtonCollection.ButtonItem[ListBoxButtonList.ItemIndex].Button).TextYOffset);
  EditPropertyTextYOffset.OnChange := EditPropertyTextYOffsetChange;
  LabelPropertyTextColor.Enabled := True;
  StaticTextPropertyTextColor.Enabled := True;
  StaticTextPropertyTextColor.Color :=
    ConvertColorVector(
      GetCurrentProperty(ClassButtonCollection.ButtonItem[ListBoxButtonList.ItemIndex].Button).TextColor);
end;

procedure TFormButtonCollection.ItemDisable;
begin
  TabControlProperty.Enabled := False;
  CheckBoxButtonEnable.OnClick := nil;
  CheckBoxButtonEnable.Checked := False;
  CheckBoxButtonEnable.OnClick := CheckBoxButtonEnableClick;
  CheckBoxButtonEnable.Enabled := False;
  CheckBoxButtonHoverEnabled.Enabled := False;
  TXFrmTools.SetValue(CheckBoxButtonHoverEnabled, False);
  CheckBoxNoZWrite.OnClick := nil;
  CheckBoxNoZWrite.Checked := False;
  CheckBoxNoZWrite.OnClick := CheckBoxNoZWriteClick;
  CheckBoxNoZWrite.Enabled := False;
  ComboBoxVAlign.Enabled := False;
  ComboBoxHAlign.Enabled := False;
  ComboBoxButtonStyle.Enabled := False;
  TXFrmTools.SetValue(EditHitMask, '');
  EditHitMask.Enabled := False;
  MemoButtonHint.Enabled := False;
  TXFrmTools.SetValue(MemoButtonHint, '');
  LabelButtonName.Enabled := False;
  EditButtonName.OnChange := nil;
  EditButtonName.Text := '';
  EditButtonName.OnChange := EditButtonNameChange;
  EditButtonName.Enabled := False;
  ButtonRemoveButton.Enabled := False;
  LabelButtonHeight.Enabled := False;
  EditButtonHeight.OnChange := nil;
  EditButtonHeight.Text := '';
  EditButtonHeight.OnChange := EditButtonHeightChange;
  EditButtonHeight.Enabled := False;
  LabelButtonWidth.Enabled := False;
  EditButtonWidth.OnChange := nil;
  EditButtonWidth.Text := '';
  EditButtonWidth.OnChange := EditButtonWidthChange;
  EditButtonWidth.Enabled := False;
  LabelButtonLogicWidth.Enabled := False;
  EditButtonLogicWidth.OnChange := nil;
  EditButtonLogicWidth.Text := '';
  EditButtonLogicWidth.OnChange := EditButtonLogicWidthChange;
  EditButtonLogicWidth.Enabled := False;
  LabelButtonLogicHeight.Enabled := False;
  EditButtonLogicHeight.OnChange := nil;
  EditButtonLogicHeight.Text := '';
  EditButtonLogicHeight.OnChange := EditButtonLogicHeightChange;
  EditButtonLogicHeight.Enabled := False;
  LabelButtonTop.Enabled := False;
  EditButtonTop.OnChange := nil;
  EditButtonTop.Text := '';
  EditButtonTop.OnChange := EditButtonTopChange;
  EditButtonTop.Enabled := False;
  LabelButtonLeft.Enabled := False;
  EditButtonLeft.OnChange := nil;
  EditButtonLeft.Text := '';
  EditButtonLeft.OnChange := EditButtonLeftChange;
  EditButtonLeft.Enabled := False;
  LabelButtonTileScaleWidth.Enabled := False;
  EditButtonTileScaleWidth.Enabled := False;
  EditButtonTileScaleWidth.OnChange := nil;
  EditButtonTileScaleWidth.Text := '1';
  LabelButtonTileScaleHeight.Enabled := False;
  EditButtonTileScaleHeight.Enabled := False;
  EditButtonTileScaleHeight.OnChange := nil;
  EditButtonTileScaleHeight.Text := '1';
  CheckBoxEventMouse.Enabled := False;
  CheckBoxEventKeyboard.Enabled := False;
  TXFrmTools.SetValue(CheckBoxEventMouse, False);
  TXFrmTools.SetValue(CheckBoxEventKeyboard, False);
  LabelPropertyCursorIndex.Enabled := False;
  SpinEPropertyCursorIndex.Enabled := False;
  SpinEPropertyCursorIndex.OnChange := nil;
  SpinEPropertyCursorIndex.Value := 0;
  LabelPropertyMaterialName.Enabled := False;
  EditPropertyMaterialName.OnChange := nil;
  EditPropertyMaterialName.Text := '';
  EditPropertyMaterialName.OnChange := EditPropertyMaterialNameChange;
  EditPropertyMaterialName.Enabled := False;
  ButtonPropertyMaterialEdit.Enabled := False;
  LabelPropertyXOffset.Enabled := False;
  EditPropertyXOffset.OnChange := nil;
  EditPropertyXOffset.Text := '';
  EditPropertyXOffset.OnChange := EditPropertyXOffsetChange;
  EditPropertyXOffset.Enabled := False;
  LabelPropertyYOffset.Enabled := False;
  EditPropertyYOffset.OnChange := nil;
  EditPropertyYOffset.Text := '';
  EditPropertyYOffset.OnChange := EditPropertyYOffsetChange;
  EditPropertyYOffset.Enabled := False;
  LabelPropertyTextXOffset.Enabled := False;
  EditPropertyTextXOffset.OnChange := nil;
  EditPropertyTextXOffset.Text := '';
  EditPropertyTextXOffset.OnChange := EditPropertyTextXOffsetChange;
  EditPropertyTextXOffset.Enabled := False;
  LabelPropertyTextYOffset.Enabled := False;
  EditPropertyTextYOffset.OnChange := nil;
  EditPropertyTextYOffset.Text := '';
  EditPropertyTextYOffset.OnChange := EditPropertyTextYOffsetChange;
  EditPropertyTextYOffset.Enabled := False;
  LabelPropertyTextColor.Enabled := False;
  StaticTextPropertyTextColor.Enabled := False;
  StaticTextPropertyTextColor.Color := clBtnFace;
end;

procedure TFormButtonCollection.SaveAs;
var
  Path: string;
begin
  if (ClassButtonCollection <> nil) and SaveDialogButtonCollection.Execute then
  begin
    FFileName := SaveDialogButtonCollection.FileName;
    Path := ExtractFilePath(Application.ExeName);
    if Pos(FFileName, Path) >= 0 then
      Delete(FFileName, 1, Length(Path));
    FFileName := '.\' + FFileName;
    ClassButtonCollection.SaveToFile(FFileName);
    ClassButtonCollection := ClassButtonCollection;
  end;
end;

procedure TFormButtonCollection.RefreshButtonList;
var
  I: Integer;
begin
  if ClassButtonCollection <> nil then
  begin
    ListBoxButtonList.Clear;
    for I := 0 to ClassButtonCollection.Count - 1 do
      ListBoxButtonList.Items.Add(ClassButtonCollection.ButtonItem[I].Name);
  end;
end;

procedure TFormButtonCollection.Save;
begin
  if ClassButtonCollection <> nil then
    ClassButtonCollection.SaveToFile(FFileName);
end;

procedure TFormButtonCollection.MainMenuFileOpenClick(Sender: TObject);
var
  Path: string;
begin
  if (ClassButtonCollection <> nil) and OpenDialogButtonCollection.Execute then
  begin
    FFileName := OpenDialogButtonCollection.FileName;
    Path := ExtractFilePath(Application.ExeName);
    if Pos(FFileName, Path) >= 0 then
      Delete(FFileName, 1, Length(Path));
    FFileName := '.\' + FFileName;
    ClassButtonCollection.LoadFromFile(FFileName);
    ClassButtonCollection := ClassButtonCollection;
    MainMenuSaveAs.Enabled := True;
    MainMenuSave.Enabled := True;
  end;
end;

procedure TFormButtonCollection.MainMenuSaveAsClick(Sender: TObject);
begin
  SaveAs;
end;

procedure TFormButtonCollection.ListBoxButtonListClick(Sender: TObject);
begin
  if (ClassButtonCollection <> nil) and (ListBoxButtonList.ItemIndex >= 0) and
    (ListBoxButtonList.ItemIndex < ListBoxButtonList.Count) then
    ItemEnable;
end;

procedure TFormButtonCollection.CheckBoxButtonEnableClick(Sender: TObject);
var
  I: Integer;
  ButtonItem: TXButtonItem;
begin
  if ClassButtonCollection <> nil then
  begin
    for I := 0 to ListBoxButtonList.Count - 1 do
    begin
      if ListBoxButtonList.Selected[I] then
      begin
        ButtonItem := ClassButtonCollection.ButtonItem[I];
        ButtonItem.Button.Enable := CheckBoxButtonEnable.Checked;
      end;
    end;
    FChanged := True;
    MainMenuSave.Enabled := True;
    MainMenuSaveAs.Enabled := True;
  end;
end;

procedure TFormButtonCollection.CheckBoxNoZWriteClick(Sender: TObject);
var
  I: Integer;
  ButtonItem: TXButtonItem;
begin
  if ClassButtonCollection <> nil then
  begin
    for I := 0 to ListBoxButtonList.Count - 1 do
    begin
      if ListBoxButtonList.Selected[I] then
      begin
        ButtonItem := ClassButtonCollection.ButtonItem[I];
        ButtonItem.Button.NoZWrite := CheckBoxNoZWrite.Checked;
      end;
    end;
    FChanged := True;
    MainMenuSaveAs.Enabled := True;
    MainMenuSave.Enabled := True;
  end;
end;

procedure TFormButtonCollection.EditButtonNameChange(Sender: TObject);
begin
  if ClassButtonCollection <> nil then
  begin
    ClassButtonCollection.ButtonItem[ListBoxButtonList.ItemIndex].Name := EditButtonName.Text;
    ListBoxButtonList.Items[ListBoxButtonList.ItemIndex] :=
      ClassButtonCollection.ButtonItem[ListBoxButtonList.ItemIndex].Name;
    FChanged := True;
    MainMenuSaveAs.Enabled := True;
    MainMenuSave.Enabled := True;
  end;
end;

procedure TFormButtonCollection.EditButtonHeightChange(Sender: TObject);
var
  I: Integer;
  ButtonItem: TXButtonItem;
begin
  if ClassButtonCollection <> nil then
  begin
    for I := 0 to ListBoxButtonList.Count - 1 do
    begin
      if ListBoxButtonList.Selected[I] then
      begin
        ButtonItem := ClassButtonCollection.ButtonItem[I];
        ButtonItem.Button.Height := StrToIntDef(EditButtonHeight.Text, 0);
      end;
    end;
    FChanged := True;
    MainMenuSaveAs.Enabled := True;
    MainMenuSave.Enabled := True;
  end;
end;

procedure TFormButtonCollection.EditButtonWidthChange(Sender: TObject);
var
  I: Integer;
  ButtonItem: TXButtonItem;
begin
  if ClassButtonCollection <> nil then
  begin
    for I := 0 to ListBoxButtonList.Count - 1 do
    begin
      if ListBoxButtonList.Selected[I] then
      begin
        ButtonItem := ClassButtonCollection.ButtonItem[I];
        ButtonItem.Button.Width := StrToIntDef(EditButtonWidth.Text, 0);
      end;
    end;
    FChanged := True;
    MainMenuSaveAs.Enabled := True;
    MainMenuSave.Enabled := True;
  end;
end;

procedure TFormButtonCollection.EditButtonLogicWidthChange(Sender: TObject);
var
  I: Integer;
  ButtonItem: TXButtonItem;
begin
  if ClassButtonCollection <> nil then
  begin
    for I := 0 to ListBoxButtonList.Count - 1 do
    begin
      if ListBoxButtonList.Selected[I] then
      begin
        ButtonItem := ClassButtonCollection.ButtonItem[I];
        ButtonItem.Button.LogicWidth := StrToIntDef(EditButtonLogicWidth.Text, 0);
      end;
    end;
    FChanged := True;
    MainMenuSaveAs.Enabled := True;
    MainMenuSave.Enabled := True;
  end;
end;

procedure TFormButtonCollection.EditHitMaskChange(Sender: TObject);
var
  I: Integer;
  ButtonItem: TXButtonItem;
begin
  if ClassButtonCollection <> nil then
  begin
    for I := 0 to ListBoxButtonList.Count - 1 do
    begin
      if ListBoxButtonList.Selected[I] then
      begin
        ButtonItem := ClassButtonCollection.ButtonItem[I];
        ButtonItem.Button.HitMaskName := Trim(EditHitMask.Text);
      end;
    end;
    FChanged := True;
    MainMenuSaveAs.Enabled := True;
    MainMenuSave.Enabled := True;
  end;
end;

procedure TFormButtonCollection.EditButtonLogicHeightChange(Sender: TObject);
var
  I: Integer;
  ButtonItem: TXButtonItem;
begin
  if ClassButtonCollection <> nil then
  begin
    for I := 0 to ListBoxButtonList.Count - 1 do
    begin
      if ListBoxButtonList.Selected[I] then
      begin
        ButtonItem := ClassButtonCollection.ButtonItem[I];
        ButtonItem.Button.LogicHeight := StrToIntDef(EditButtonLogicHeight.Text, 0);
      end;
    end;
    FChanged := True;
    MainMenuSaveAs.Enabled := True;
    MainMenuSave.Enabled := True;
  end;
end;

procedure TFormButtonCollection.EditButtonTopChange(Sender: TObject);
var
  I: Integer;
  ButtonItem: TXButtonItem;
begin
  if ClassButtonCollection <> nil then
  begin
    for I := 0 to ListBoxButtonList.Count - 1 do
    begin
      if ListBoxButtonList.Selected[I] then
      begin
        ButtonItem := ClassButtonCollection.ButtonItem[I];
        ButtonItem.Button.PositionY := StrToIntDef(EditButtonTop.Text, 0);
      end;
    end;
    FChanged := True;
    MainMenuSaveAs.Enabled := True;
    MainMenuSave.Enabled := True;
  end;
end;

procedure TFormButtonCollection.EditButtonLeftChange(Sender: TObject);
var
  I: Integer;
  ButtonItem: TXButtonItem;
begin
  if ClassButtonCollection <> nil then
  begin
    for I := 0 to ListBoxButtonList.Count - 1 do
    begin
      if ListBoxButtonList.Selected[I] then
      begin
        ButtonItem := ClassButtonCollection.ButtonItem[I];
        ButtonItem.Button.PositionX := StrToIntDef(EditButtonLeft.Text, 0);
      end;
    end;
    FChanged := True;
    MainMenuSaveAs.Enabled := True;
    MainMenuSave.Enabled := True;
  end;
end;

procedure TFormButtonCollection.EditButtonTileScaleWidthChange(Sender: TObject);
var
  I: Integer;
  ButtonItem: TXButtonItem;
begin
  if ClassButtonCollection <> nil then
  begin
    for I := 0 to ListBoxButtonList.Count - 1 do
    begin
      if ListBoxButtonList.Selected[I] then
      begin
        ButtonItem := ClassButtonCollection.ButtonItem[I];
        ButtonItem.Button.TileScaleX := StrToFloatDef(EditButtonTileScaleWidth.Text, 1);
      end;
    end;
    FChanged := True;
    MainMenuSaveAs.Enabled := True;
    MainMenuSave.Enabled := True;
  end;
end;

procedure TFormButtonCollection.EditButtonTileScaleHeightChange(Sender: TObject);
var
  I: Integer;
  ButtonItem: TXButtonItem;
begin
  if ClassButtonCollection <> nil then
  begin
    for I := 0 to ListBoxButtonList.Count - 1 do
    begin
      if ListBoxButtonList.Selected[I] then
      begin
        ButtonItem := ClassButtonCollection.ButtonItem[I];
        ButtonItem.Button.TileScaleY := StrToFloatDef(EditButtonTileScaleHeight.Text, 1);
      end;
    end;
    FChanged := True;
    MainMenuSaveAs.Enabled := True;
    MainMenuSave.Enabled := True;
  end;
end;

procedure TFormButtonCollection.EditPropertyMaterialNameChange(Sender: TObject);
var
  I: Integer;
  ButtonItem: TXButtonItem;
begin
  if ClassButtonCollection <> nil then
  begin
    for I := 0 to ListBoxButtonList.Count - 1 do
    begin
      if ListBoxButtonList.Selected[I] then
      begin
        ButtonItem := ClassButtonCollection.ButtonItem[I];
        GetCurrentProperty(ButtonItem.Button).TextureName := EditPropertyMaterialName.Text;
      end;
    end;
    FChanged := True;
    MainMenuSave.Enabled := True;
    MainMenuSaveAs.Enabled := True;
  end;
end;

procedure TFormButtonCollection.EditPropertyXOffsetChange(Sender: TObject);
var
  I: Integer;
  ButtonItem: TXButtonItem;
begin
  if ClassButtonCollection <> nil then
  begin
    for I := 0 to ListBoxButtonList.Count - 1 do
    begin
      if ListBoxButtonList.Selected[I] then
      begin
        ButtonItem := ClassButtonCollection.ButtonItem[I];
        GetCurrentProperty(ButtonItem.Button).XOffset := StrToIntDef(EditPropertyXOffset.Text, 0);
      end;
    end;
    FChanged := True;
    MainMenuSave.Enabled := True;
    MainMenuSaveAs.Enabled := True;
  end;
end;

procedure TFormButtonCollection.EditPropertyYOffsetChange(Sender: TObject);
var
  I: Integer;
  ButtonItem: TXButtonItem;
begin
  if ClassButtonCollection <> nil then
  begin
    for I := 0 to ListBoxButtonList.Count - 1 do
    begin
      if ListBoxButtonList.Selected[I] then
      begin
        ButtonItem := ClassButtonCollection.ButtonItem[I];
        GetCurrentProperty(ButtonItem.Button).YOffset := StrToIntDef(EditPropertyYOffset.Text, 0);
      end;
    end;
    FChanged := True;
    MainMenuSave.Enabled := True;
    MainMenuSaveAs.Enabled := True;
  end;
end;

procedure TFormButtonCollection.EditPropertyTextXOffsetChange(Sender: TObject);
var
  I: Integer;
  ButtonItem: TXButtonItem;
begin
  if ClassButtonCollection <> nil then
  begin
    for I := 0 to ListBoxButtonList.Count - 1 do
    begin
      if ListBoxButtonList.Selected[I] then
      begin
        ButtonItem := ClassButtonCollection.ButtonItem[I];
        GetCurrentProperty(ButtonItem.Button).TextXOffset := StrToIntDef(EditPropertyTextXOffset.Text, 0);
      end;
    end;
    FChanged := True;
    MainMenuSave.Enabled := True;
    MainMenuSaveAs.Enabled := True;
  end;
end;

procedure TFormButtonCollection.EditPropertyTextYOffsetChange(Sender: TObject);
var
  I: Integer;
  ButtonItem: TXButtonItem;
begin
  if ClassButtonCollection <> nil then
  begin
    for I := 0 to ListBoxButtonList.Count - 1 do
    begin
      if ListBoxButtonList.Selected[I] then
      begin
        ButtonItem := ClassButtonCollection.ButtonItem[I];
        GetCurrentProperty(ButtonItem.Button).TextYOffset := StrToIntDef(EditPropertyTextYOffset.Text, 0);
      end;
    end;
    FChanged := True;
    MainMenuSave.Enabled := True;
    MainMenuSaveAs.Enabled := True;
  end;
end;

procedure TFormButtonCollection.StaticTextPropertyTextColorDblClick(Sender: TObject);
var
  I: Integer;
  Color: TVector;
begin
  if ClassButtonCollection <> nil then
  begin
    Color := GetCurrentProperty(ClassButtonCollection.ButtonItem[ListBoxButtonList.ItemIndex].Button).TextColor;
    if ColorEditorForm.Execute(Color) then
    begin
      for I := 0 to ListBoxButtonList.Count - 1 do
        if ListBoxButtonList.Selected[I] then
          with ClassButtonCollection.ButtonItem[I] do
            GetCurrentProperty(Button).TextColor := Color;
      FChanged := True;
      MainMenuSave.Enabled := True;
      MainMenuSaveAs.Enabled := True;
    end;
  end;
end;

procedure TFormButtonCollection.ButtonAddButtonClick(Sender: TObject);
var
  S: string;
begin
  if ClassButtonCollection <> nil then
  begin
    S := 'Default String';
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      ClassButtonCollection.AddButtonItem;
      ClassButtonCollection.ButtonItem[ClassButtonCollection.Count - 1].Name := S;
      RefreshButtonList;
      ListBoxButtonList.ItemIndex := ClassButtonCollection.Count - 1;
      ListBoxButtonListClick(ListBoxButtonList);
      MainMenuSave.Enabled := True;
      MainMenuSaveAs.Enabled := True;
      FChanged := True;
    end;
  end;
end;

procedure TFormButtonCollection.ButtonRemoveButtonClick(Sender: TObject);
var
  I: Integer;
begin
  if ClassButtonCollection <> nil then
  begin
    FChanged := True;
    for I := ListBoxButtonList.Count - 1 downto 0 do
    begin
      if ListBoxButtonList.Selected[I] then
        ClassButtonCollection.DeleteButtonItem(I);
    end;
    RefreshButtonList;
    ItemDisable;
    MainMenuSave.Enabled := True;
    MainMenuSaveAs.Enabled := True;
  end;
end;

procedure TFormButtonCollection.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if (ClassButtonCollection <> nil) and (FChanged = True) and
    (Application.MessageBox('Save changes ?', 'File changed', MB_YESNO) = IDYES) then
    if FFileName = '' then
      SaveAs
    else
      Save;
end;

procedure TFormButtonCollection.ButtonPropertyMaterialEditClick(Sender: TObject);
begin
  if ClassButtonCollection <> nil then
  begin
    FormMaterialLibrary.ClassMaterialLibrary := ClassButtonCollection.MaterialLibrary;
    FormMaterialLibrary.SelectByName(
      GetCurrentProperty(ClassButtonCollection.ButtonItem[ListBoxButtonList.ItemIndex].Button).TextureName);
    FormMaterialLibrary.ShowModal;
  end;
end;

procedure TFormButtonCollection.SpinEPropertyCursorIndexChange(Sender: TObject);
var
  I: Integer;
  ButtonItem: TXButtonItem;
begin
  if ClassButtonCollection <> nil then
  begin
    for I := 0 to ListBoxButtonList.Count - 1 do
    begin
      if ListBoxButtonList.Selected[I] then
      begin
        ButtonItem := ClassButtonCollection.ButtonItem[I];
        GetCurrentProperty(ButtonItem.Button).CursorIndex := StrToIntDef(SpinEPropertyCursorIndex.Text, 0);
      end;
    end;
    FChanged := True;
    MainMenuSave.Enabled := True;
    MainMenuSaveAs.Enabled := True;
  end;
end;

procedure TFormButtonCollection.CheckBoxEventMouseClick(Sender: TObject);
var
  I: Integer;
begin
  if ClassButtonCollection <> nil then
  begin
    for I := 0 to ListBoxButtonList.Count - 1 do
      if ListBoxButtonList.Selected[I] then
        with ClassButtonCollection.ButtonItem[I].Button do
          if CheckBoxEventMouse.Checked then
            Events := Events + [ceMouse]
          else
            Events := Events - [ceMouse];
    FChanged := True;
    MainMenuSave.Enabled := True;
    MainMenuSaveAs.Enabled := True;
  end;
end;

procedure TFormButtonCollection.CheckBoxEventKeyboardClick(Sender: TObject);
var
  I: Integer;
begin
  if ClassButtonCollection <> nil then
  begin
    for I := 0 to ListBoxButtonList.Count - 1 do
      if ListBoxButtonList.Selected[I] then
        with ClassButtonCollection.ButtonItem[I].Button do
          if CheckBoxEventKeyboard.Checked then
            Events := Events + [ceKeyPress]
          else
            Events := Events - [ceKeyPress];
    FChanged := True;
    MainMenuSave.Enabled := True;
    MainMenuSaveAs.Enabled := True;
  end;
end;

procedure TFormButtonCollection.ComboBoxHAlignChange(Sender: TObject);
var
  I: Integer;
  ButtonItem: TXButtonItem;
begin
  if ClassButtonCollection <> nil then
  begin
    for I := 0 to ListBoxButtonList.Count - 1 do
    begin
      if ListBoxButtonList.Selected[I] then
      begin
        ButtonItem := ClassButtonCollection.ButtonItem[I];
        ButtonItem.Button.HAlign := TOSWHAlign(ComboBoxHAlign.ItemIndex);
      end;
    end;
    FChanged := True;
    MainMenuSave.Enabled := True;
    MainMenuSaveAs.Enabled := True;
  end;
end;

procedure TFormButtonCollection.ComboBoxVAlignChange(Sender: TObject);
var
  I: Integer;
  ButtonItem: TXButtonItem;
begin
  if ClassButtonCollection <> nil then
  begin
    for I := 0 to ListBoxButtonList.Count - 1 do
    begin
      if ListBoxButtonList.Selected[I] then
      begin
        ButtonItem := ClassButtonCollection.ButtonItem[I];
        ButtonItem.Button.VAlign := TOSWVAlign(ComboBoxVAlign.ItemIndex);
      end;
    end;
    FChanged := True;
    MainMenuSave.Enabled := True;
    MainMenuSaveAs.Enabled := True;
  end;
end;

procedure TFormButtonCollection.MainMenuSaveClick(Sender: TObject);
begin
  if ClassButtonCollection <> nil then
  begin
    ClassButtonCollection.SaveToFile(ClassButtonCollection.FileName);
    FChanged := False;
    MainMenuSaveAs.Enabled := False;
    MainMenuSave.Enabled := False;
  end;
end;

procedure TFormButtonCollection.MemoButtonHintChange(Sender: TObject);
var
  I: Integer;
  ButtonItem: TXButtonItem;
begin
  if ClassButtonCollection <> nil then
  begin
    for I := 0 to ListBoxButtonList.Count - 1 do
    begin
      if ListBoxButtonList.Selected[I] then
      begin
        ButtonItem := ClassButtonCollection.ButtonItem[I];
        ButtonItem.Button.Hint := MemoButtonHint.Text;
      end;
    end;
    FChanged := True;
    MainMenuSaveAs.Enabled := True;
    MainMenuSave.Enabled := True;
  end;
end;

procedure TFormButtonCollection.CheckBoxButtonHoverEnabledClick(Sender: TObject);
var
  I: Integer;
  ButtonItem: TXButtonItem;
begin
  if ClassButtonCollection <> nil then
  begin
    for I := 0 to ListBoxButtonList.Count - 1 do
    begin
      if ListBoxButtonList.Selected[I] then
      begin
        ButtonItem := ClassButtonCollection.ButtonItem[I];
        ButtonItem.Button.HoverEnabled := CheckBoxButtonHoverEnabled.Checked;
      end;
    end;
    FChanged := True;
    MainMenuSave.Enabled := True;
    MainMenuSaveAs.Enabled := True;
  end;
end;

procedure TFormButtonCollection.Searchbutton1Click(Sender: TObject);
var
  I: Integer;
  S: string;
begin
  if (ClassButtonCollection <> nil) and InputQuery('Search button', 'Button name', S) then
  begin
    S := LowerCase(S);
    for I := ClassButtonCollection.Count - 1 downto 0 do
      if Pos(S, LowerCase(ClassButtonCollection.ButtonItem[I].Name)) > 0 then
      begin
        ListBoxButtonList.ItemIndex := I;
        Exit;
      end;
  end;
end;

procedure TFormButtonCollection.ComboBoxButtonStyleChange(Sender: TObject);
var
  I: Integer;
  ButtonItem: TXButtonItem;
begin
  if ClassButtonCollection <> nil then
  begin
    for I := 0 to ListBoxButtonList.Count - 1 do
    begin
      if ListBoxButtonList.Selected[I] then
      begin
        ButtonItem := ClassButtonCollection.ButtonItem[I];
        ButtonItem.Button.ButtonStyle := TXButtonStyle(ComboBoxButtonStyle.ItemIndex);
      end;
    end;
    FChanged := True;
    MainMenuSaveAs.Enabled := True;
    MainMenuSave.Enabled := True;
  end;
end;

procedure TFormButtonCollection.TabControlPropertyChange(Sender: TObject);
begin
  ListBoxButtonListClick(ListBoxButtonList);
end;

function TFormButtonCollection.GetCurrentProperty(AButton: TXButton): TXButtonVisibleProperties;
begin
  Result := nil;
  case TabControlProperty.TabIndex of
    0: Result := AButton.DownProperty;
    1: Result := AButton.CheckOnProperty;
    2: Result := AButton.UpProperty;
    3: Result := AButton.DisableProperty;
    4: Result := AButton.HoverProperty;
  end;
end;

procedure TFormButtonCollection.Button1Click(Sender: TObject);
var
  I: Integer;
begin
  if ClassButtonCollection <> nil then
  begin
    for I := 0 to ListBoxButtonList.Count - 1 do
      if ListBoxButtonList.Selected[I] then
        with ClassButtonCollection.ButtonItem[I] do
          Button.DisableProperty.TextureName := Button.UpProperty.TextureName;
    FChanged := True;
    MainMenuSaveAs.Enabled := True;
    MainMenuSave.Enabled := True;
  end;
end;

procedure TFormButtonCollection.SpeedButtonUpClick(Sender: TObject);
var
  N: Integer;
begin
  N := ListBoxButtonList.ItemIndex;
  if (ClassButtonCollection <> nil) and (N > 0) then
  begin
    ClassButtonCollection.Exchange(N, (N - 1));
    ListBoxButtonList.Items.Exchange(N, (N - 1));
    ListBoxButtonList.ItemIndex := (N - 1);
    FChanged := True;
    MainMenuSaveAs.Enabled := True;
    MainMenuSave.Enabled := True;
  end;
end;

procedure TFormButtonCollection.SpeedButtonDownClick(Sender: TObject);
var
  N: Integer;
begin
  N := ListBoxButtonList.ItemIndex;
  if (ClassButtonCollection <> nil) and (N >= 0) and (N < ClassButtonCollection.Count) then
  begin
    ClassButtonCollection.Exchange(N, N + 1);
    ListBoxButtonList.Items.Exchange(N, N + 1);
    ListBoxButtonList.ItemIndex := N + 1;
    FChanged := True;
    MainMenuSaveAs.Enabled := True;
    MainMenuSave.Enabled := True;
  end;
end;

initialization

finalization
  ReleaseFormButtonCollection;

end.
