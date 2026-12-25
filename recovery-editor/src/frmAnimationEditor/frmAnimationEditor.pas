unit frmAnimationEditor;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Menus, StdCtrls, XBaseActor;

type
  TFrmAnimations = class(TForm)
    MainMenuAnimations: TMainMenu;
    AnimationsFile: TMenuItem;
    AnimationsSaveAs: TMenuItem;
    OpenDialogAnimations: TOpenDialog;
    SaveDialogAnimations: TSaveDialog;
    OpenAnimations: TMenuItem;
    EditAnimationsName: TEdit;
    LabelAnimations: TLabel;
    LabelAnimationsName: TLabel;
    ListBoxAnimations: TListBox;
    EditStartFrameAnimations: TEdit;
    EditEndFrameAnimations: TEdit;
    LabelStartFrameAnimations: TLabel;
    LabelEndFrameAnimations: TLabel;
    ButtonAddAnimations: TButton;
    ButtonRemoveAnimations: TButton;
    LabelAddAnimations: TLabel;
    LabelRemoveAnimations: TLabel;
    LabelAAGroup: TLabel;
    EditAAGroup: TEdit;
    procedure AnimationsOpenClick(Sender: TObject);
    procedure EditAnimationsNameChange(Sender: TObject);
    procedure ListBoxAnimationsClick(Sender: TObject);
    procedure EditRangeFrameAnimationsChange(Sender: TObject);
    procedure ButtonAddAnimationsClick(Sender: TObject);
    procedure ButtonRemoveAnimationsClick(Sender: TObject);
    procedure AnimationsSaveAsClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure EditAAGroupChange(Sender: TObject);
  private
    FAnimations: TXAnimations;
    FChanged: Boolean;
    FFileName: string;
    procedure SaveAs;
    procedure Save;
    procedure RefreshAnimationsList;
    procedure AnimationDisable;
    procedure AnimationEnable;
    procedure SetAnimations(Value: TXAnimations);
  published
    property Animations: TXAnimations read FAnimations write SetAnimations;
    property Changed: Boolean read FChanged write FChanged;
    property FileName: string read FFileName write FFileName;
  end;

var
  FrmAnimations: TFrmAnimations;

function FrmAnimationsEditor: TFrmAnimations;
procedure ReleaseFrmAnimationsEditor;

implementation

{$R *.dfm}

function FrmAnimationsEditor: TFrmAnimations;
begin
  if FrmAnimations = nil then
    FrmAnimations := TFrmAnimations.Create(nil);
  Result := FrmAnimations;
end;

procedure ReleaseFrmAnimationsEditor;
begin
  if FrmAnimations <> nil then
  begin
    FrmAnimations.Free;
    FrmAnimations := nil;
  end;
end;

procedure TFrmAnimations.SaveAs;
var
  Dir: string;
begin
  if SaveDialogAnimations.Execute then
  begin
    FFileName := SaveDialogAnimations.FileName;
    Dir := ExtractFilePath(Application.ExeName);
    if Pos(FFileName, Dir) >= 0 then
      Delete(FFileName, 1, Length(Dir));
    FFileName := '.\' + FFileName;
    FAnimations.SaveToFile(FFileName);
  end;
end;

procedure TFrmAnimations.Save;
begin
  if FrmAnimations <> nil then
    FAnimations.SaveToFile(FFileName);
end;

procedure TFrmAnimations.RefreshAnimationsList;
var
  I: Integer;
begin
  if FrmAnimations <> nil then
  begin
    ListBoxAnimations.Clear;
    for I := 0 to FAnimations.Count - 1 do
      ListBoxAnimations.Items.Add(FAnimations[I].DisplayName);
  end;
end;

procedure TFrmAnimations.AnimationDisable;
begin
  LabelAnimationsName.Enabled := False;
  EditAnimationsName.OnChange := nil;
  EditAnimationsName.Text := '';
  EditAnimationsName.OnChange := EditAnimationsNameChange;
  EditAnimationsName.Enabled := False;
  LabelStartFrameAnimations.Enabled := False;
  EditStartFrameAnimations.OnChange := nil;
  EditStartFrameAnimations.Text := '';
  EditStartFrameAnimations.OnChange := EditRangeFrameAnimationsChange;
  EditStartFrameAnimations.Enabled := False;
  LabelEndFrameAnimations.Enabled := False;
  EditEndFrameAnimations.OnChange := nil;
  EditEndFrameAnimations.Text := '';
  EditEndFrameAnimations.OnChange := EditRangeFrameAnimationsChange;
  EditAAGroup.OnChange := nil;
  EditAAGroup.Text := '';
  EditAAGroup.OnChange := EditAAGroupChange;
  EditEndFrameAnimations.Enabled := False;
  ButtonRemoveAnimations.Enabled := False;
  LabelRemoveAnimations.Enabled := False;
end;

procedure TFrmAnimations.AnimationEnable;
begin
  LabelAnimationsName.Enabled := True;
  EditAnimationsName.Enabled := True;
  LabelStartFrameAnimations.Enabled := True;
  EditStartFrameAnimations.Enabled := True;
  LabelEndFrameAnimations.Enabled := True;
  EditEndFrameAnimations.Enabled := True;
  ButtonRemoveAnimations.Enabled := True;
  LabelRemoveAnimations.Enabled := True;
end;

procedure TFrmAnimations.SetAnimations(Value: TXAnimations);
begin
  FAnimations := Value;
  if FrmAnimations <> nil then
  begin
    FFileName := FAnimations.FileName;
    FChanged := False;
    RefreshAnimationsList;
    AnimationDisable;
  end;
end;

procedure TFrmAnimations.AnimationsOpenClick(Sender: TObject);
var
  Dir: string;
begin
  if (FrmAnimations <> nil) and OpenDialogAnimations.Execute then
  begin
    AnimationDisable;
    FFileName := OpenDialogAnimations.FileName;
    Dir := ExtractFilePath(Application.ExeName);
    if Pos(FFileName, Dir) >= 0 then
      Delete(FFileName, 1, Length(Dir));
    FFileName := '.\' + FFileName;
    FAnimations.LoadFromFile(FFileName);
    RefreshAnimationsList;
  end;
end;

procedure TFrmAnimations.EditAnimationsNameChange(Sender: TObject);
begin
  if (FrmAnimations <> nil) and (ListBoxAnimations.ItemIndex >= 0) and
    (ListBoxAnimations.ItemIndex < ListBoxAnimations.Count) then
  begin
    Animations[ListBoxAnimations.ItemIndex].Name := EditAnimationsName.Text;
    ListBoxAnimations.Items[ListBoxAnimations.ItemIndex] := Animations[ListBoxAnimations.ItemIndex].DisplayName;
    Changed := True;
  end;
end;

procedure TFrmAnimations.ListBoxAnimationsClick(Sender: TObject);
begin
  if FrmAnimations <> nil then
    if (ListBoxAnimations.ItemIndex >= 0) and
      (ListBoxAnimations.ItemIndex < ListBoxAnimations.Count) then
    begin
      AnimationEnable;
      EditAnimationsName.OnChange := nil;
      EditAnimationsName.Text := Animations[ListBoxAnimations.ItemIndex].Name;
      EditAnimationsName.OnChange := EditAnimationsNameChange;
      EditStartFrameAnimations.OnChange := nil;
      EditStartFrameAnimations.Text := IntToStr(Animations[ListBoxAnimations.ItemIndex].StartFrame);
      EditStartFrameAnimations.OnChange := EditRangeFrameAnimationsChange;
      EditEndFrameAnimations.OnChange := nil;
      EditEndFrameAnimations.Text := IntToStr(Animations[ListBoxAnimations.ItemIndex].EndFrame);
      EditEndFrameAnimations.OnChange := EditRangeFrameAnimationsChange;
      EditAAGroup.OnChange := nil;
      EditAAGroup.Text := IntToStr(Animations[ListBoxAnimations.ItemIndex].AAGroup);
      EditAAGroup.OnChange := EditAAGroupChange;
    end
    else
      AnimationDisable;
end;

procedure TFrmAnimations.EditRangeFrameAnimationsChange(Sender: TObject);
begin
  if (FrmAnimations <> nil) and (ListBoxAnimations.ItemIndex >= 0) and
    (ListBoxAnimations.ItemIndex < ListBoxAnimations.Count) then
  begin
    Animations[ListBoxAnimations.ItemIndex].StartFrame := StrToIntDef(EditStartFrameAnimations.Text, 0);
    Animations[ListBoxAnimations.ItemIndex].EndFrame := StrToIntDef(EditEndFrameAnimations.Text, 0);
    ListBoxAnimations.Items[ListBoxAnimations.ItemIndex] := Animations[ListBoxAnimations.ItemIndex].DisplayName;
    Changed := True;
  end;
end;

procedure TFrmAnimations.EditAAGroupChange(Sender: TObject);
begin
  if (FrmAnimations <> nil) and (ListBoxAnimations.ItemIndex >= 0) and
    (ListBoxAnimations.ItemIndex < ListBoxAnimations.Count) then
  begin
    Animations[ListBoxAnimations.ItemIndex].AAGroup := StrToIntDef(EditAAGroup.Text, -1);
    ListBoxAnimations.Items[ListBoxAnimations.ItemIndex] := Animations[ListBoxAnimations.ItemIndex].DisplayName;
    Changed := True;
  end;
end;

procedure TFrmAnimations.ButtonAddAnimationsClick(Sender: TObject);
var
  Name: string;
begin
  if FrmAnimations <> nil then
  begin
    Name := 'Default String';
    if InputQuery('Input Box', 'Prompt', Name) then
    begin
      FAnimations.Add;
      FAnimations[FAnimations.Count - 1].Name := Name;
      RefreshAnimationsList;
      Changed := True;
    end;
  end;
end;

procedure TFrmAnimations.ButtonRemoveAnimationsClick(Sender: TObject);
begin
  if FrmAnimations <> nil then
  begin
    FAnimations.Delete(ListBoxAnimations.ItemIndex);
    RefreshAnimationsList;
    AnimationDisable;
    Changed := True;
  end;
end;

procedure TFrmAnimations.AnimationsSaveAsClick(Sender: TObject);
var
  Dir: string;
begin
  if (FrmAnimations <> nil) and SaveDialogAnimations.Execute then
    SaveAs;
end;

procedure TFrmAnimations.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if (FrmAnimations <> nil) and (FChanged = True) then
    if Application.MessageBox('Save changes ?', 'File changed', MB_YESNO) = IDYES then
      if FFileName = '' then
        SaveAs
      else
        Save;
end;

initialization

finalization
  ReleaseFrmAnimationsEditor;

end.
