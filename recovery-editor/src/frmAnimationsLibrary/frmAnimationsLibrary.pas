unit frmAnimationsLibrary;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, Menus, XAnimation;

type
  TFormAnimationsLibrary = class(TForm)
    ListBoxCycles: TListBox;
    LabelAnimationCyclesLists: TLabel;
    LabelAnimationCyclesName: TLabel;
    EditAnimationCyclesName: TEdit;
    LabelAnimationCyclesFileName: TLabel;
    EditAnimationCyclesFileName: TEdit;
    ButtonAdd: TButton;
    ButtonRemove: TButton;
    MainMenu1: TMainMenu;
    MenuItemFile: TMenuItem;
    MenuItemLoad: TMenuItem;
    MeniItemSave: TMenuItem;
    OpenDialog: TOpenDialog;
    SaveDialog: TSaveDialog;
    ButtonAnimationCyclesEdit: TButton;
    procedure ListBoxCyclesClick(Sender: TObject);
    procedure MenuItemLoadClick(Sender: TObject);
    procedure MeniItemSaveClick(Sender: TObject);
    procedure EditAnimationCyclesNameChange(Sender: TObject);
    procedure EditAnimationCyclesFileNameChange(Sender: TObject);
    procedure ButtonAnimationCyclesLoadClick(Sender: TObject);
    procedure ButtonAddClick(Sender: TObject);
    procedure ButtonRemoveClick(Sender: TObject);
    procedure ButtonAnimationCyclesEditClick(Sender: TObject);
  private
    FAnimationsLib: TXAnimationsLibrary;
    function GetSelected: TXAnimationCyclesList;
  public
    destructor Destroy; override;
    procedure SetAnimationsLib(Value: TXAnimationsLibrary);
    procedure Refresh;
    property AnimationsLib: TXAnimationsLibrary read FAnimationsLib write SetAnimationsLib;
    property Selected: TXAnimationCyclesList read GetSelected;
  end;

function FormAnimationsLibrary: TFormAnimationsLibrary;

implementation

uses
  Math, XMisc, frmTools, frmAnimationCycles;

{$R *.dfm}

var
  gTheFormanimationslibrary: TFormAnimationsLibrary;

function FormAnimationsLibrary: TFormAnimationsLibrary;
begin
  if gTheFormanimationslibrary = nil then
    gTheFormanimationslibrary := TFormAnimationsLibrary.Create(Application);
  Result := gTheFormanimationslibrary;
end;

destructor TFormAnimationsLibrary.Destroy;
begin
  if Self = gTheFormanimationslibrary then
    gTheFormanimationslibrary := nil;
  inherited;
end;

procedure TFormAnimationsLibrary.SetAnimationsLib(Value: TXAnimationsLibrary);
begin
  FAnimationsLib := Value;
  Refresh;
end;

procedure TFormAnimationsLibrary.ListBoxCyclesClick(Sender: TObject);
begin
  EditAnimationCyclesName.Enabled := Selected <> nil;
  LabelAnimationCyclesName.Enabled := Selected <> nil;
  EditAnimationCyclesFileName.Enabled := Selected <> nil;
  LabelAnimationCyclesFileName.Enabled := Selected <> nil;
  ButtonAnimationCyclesEdit.Enabled := Selected <> nil;
  if Selected <> nil then
  begin
    TXFrmTools.SetValue(EditAnimationCyclesName, Selected.Name);
    TXFrmTools.SetValue(EditAnimationCyclesFileName, Selected.FileName);
  end;
end;

procedure TFormAnimationsLibrary.MenuItemLoadClick(Sender: TObject);
begin
  if FAnimationsLib <> nil then
  begin
    if OpenDialog.Execute then
      FAnimationsLib.LoadFromFile(OptimizeFilePath(Application.ExeName, OpenDialog.FileName));
    Refresh;
  end;
end;

procedure TFormAnimationsLibrary.MeniItemSaveClick(Sender: TObject);
begin
  if (FAnimationsLib <> nil) and SaveDialog.Execute then
    FAnimationsLib.SaveToFile(OptimizeFilePath(Application.ExeName, SaveDialog.FileName));
end;

procedure TFormAnimationsLibrary.EditAnimationCyclesNameChange(Sender: TObject);
begin
  if Selected <> nil then
  begin
    Selected.Name := Trim(EditAnimationCyclesName.Text);
    ListBoxCycles.Items[ListBoxCycles.ItemIndex] := Selected.Name;
  end;
end;

procedure TFormAnimationsLibrary.EditAnimationCyclesFileNameChange(Sender: TObject);
begin
  if Selected <> nil then
    Selected.FileName := Trim(EditAnimationCyclesFileName.Text);
end;

procedure TFormAnimationsLibrary.ButtonAnimationCyclesLoadClick(Sender: TObject);
begin
  if (Selected <> nil) and OpenDialog.Execute then
    Selected.LoadFromFile(OptimizeFilePath(Application.ExeName, OpenDialog.FileName));
end;

procedure TFormAnimationsLibrary.ButtonAddClick(Sender: TObject);
var
  Cycles: TXAnimationCyclesList;
begin
  if FAnimationsLib <> nil then
  begin
    Cycles := FAnimationsLib.Add('cycle' + IntToStr(FAnimationsLib.Count));
    Refresh;
    ListBoxCycles.ItemIndex := ListBoxCycles.Items.IndexOfObject(Cycles);
    ListBoxCyclesClick(ListBoxCycles);
  end;
end;

procedure TFormAnimationsLibrary.ButtonRemoveClick(Sender: TObject);
begin
  if Selected <> nil then
  begin
    FAnimationsLib.Remove(Selected);
    Refresh;
  end;
end;

procedure TFormAnimationsLibrary.Refresh;
var
  I, TopIndex, ItemIndex: Integer;
begin
  TopIndex := ListBoxCycles.TopIndex;
  ItemIndex := ListBoxCycles.ItemIndex;
  ListBoxCycles.Items.BeginUpdate;
  ListBoxCycles.Items.Clear;
  if FAnimationsLib <> nil then
    for I := 0 to FAnimationsLib.Count - 1 do
      ListBoxCycles.AddItem(FAnimationsLib.AnimationCyclesListByIndex[I].Name, FAnimationsLib.AnimationCyclesListByIndex[I]);
  ListBoxCycles.Items.EndUpdate;
  ListBoxCycles.ItemIndex := Min(ItemIndex, ListBoxCycles.Count - 1);
  ListBoxCycles.TopIndex := TopIndex;
  ListBoxCyclesClick(ListBoxCycles);
end;

function TFormAnimationsLibrary.GetSelected: TXAnimationCyclesList;
begin
  if ListBoxCycles.ItemIndex >= 0 then
    Result := TXAnimationCyclesList(ListBoxCycles.Items.Objects[ListBoxCycles.ItemIndex])
  else
    Result := nil;
end;

procedure TFormAnimationsLibrary.ButtonAnimationCyclesEditClick(Sender: TObject);
begin
  if Selected <> nil then
  begin
    FormAnimationCycles.AnimationCyclesList := Selected;
    FormAnimationCycles.ShowModal;
    Refresh;
  end;
end;

end.
