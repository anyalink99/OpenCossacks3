unit frmLightPattern;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls;

type
  TLightPatternForm = class(TForm)
    ComboBoxLightPattern: TComboBox;
    LabelLightPattern: TLabel;
    ButtonLoad: TButton;
    ButtonAdd: TButton;
    ButtonSetCurrToPattern: TButton;
    ButtonSave: TButton;
    CheckBoxBlend: TCheckBox;
    EditBlendInterval: TEdit;
    procedure FormShow(Sender: TObject);
    procedure ButtonLoadClick(Sender: TObject);
    procedure ComboBoxLightPatternChange(Sender: TObject);
    procedure ButtonSetCurrToPatternClick(Sender: TObject);
    procedure ButtonAddClick(Sender: TObject);
    procedure ButtonSaveClick(Sender: TObject);
  private
    FProject: TObject;
    procedure UpdateData;
  published
    property Project: TObject read FProject write FProject;
  end;

var
  vLightPatternForm: TLightPatternForm;

function LightPatternForm: TLightPatternForm;
procedure ReleaseLightPatternForm;

implementation

uses
  XLightPatterns, XProject;

{$R *.dfm}

function LightPatternForm: TLightPatternForm;
begin
  if not Assigned(vLightPatternForm) then
    vLightPatternForm := TLightPatternForm.Create(nil);
  Result := vLightPatternForm;
end;

procedure ReleaseLightPatternForm;
begin
  if Assigned(vLightPatternForm) then
  begin
    vLightPatternForm.Free;
    vLightPatternForm := nil;
  end;
end;

procedure TLightPatternForm.FormShow(Sender: TObject);
begin
  UpdateData;
  if Assigned(FProject) then
    EditBlendInterval.Text := IntToStr(TXLightPatterns(TXProject(FProject).Resource.LightPatternsLibrary).BlendToPatternInterval);
end;

procedure TLightPatternForm.UpdateData;
var
  I: Integer;
begin
  if Assigned(FProject) then
  begin
    ComboBoxLightPattern.Clear;
    for I := 0 to TXLightPatterns(TXProject(FProject).Resource.LightPatternsLibrary).Count - 1 do
      ComboBoxLightPattern.AddItem(TXLightPatterns(TXProject(FProject).Resource.LightPatternsLibrary).LightPattern[I].ID, nil);
  end;
end;

procedure TLightPatternForm.ButtonLoadClick(Sender: TObject);
begin
  if Assigned(FProject) then
  begin
    with TXProject(FProject).Resource do
      TXLightPatterns(LightPatternsLibrary).LoadFromFile(DirPath + LightPatternsLibraryFileName);
    UpdateData;
  end;
end;

procedure TLightPatternForm.ComboBoxLightPatternChange(Sender: TObject);
begin
  if Assigned(FProject) then
  begin
    if ComboBoxLightPattern.ItemIndex > -1 then
    begin
      if CheckBoxBlend.Checked then
      begin
        TXLightPatterns(TXProject(FProject).Resource.LightPatternsLibrary).BlendToPatternInterval := StrToIntDef(EditBlendInterval.Text, 10000);
        TXLightPatterns(TXProject(FProject).Resource.LightPatternsLibrary).StartBlendToPattern(ComboBoxLightPattern.Items[ComboBoxLightPattern.ItemIndex]);
      end
      else
        TXLightPatterns(TXProject(FProject).Resource.LightPatternsLibrary).SetLightPattern(ComboBoxLightPattern.Items[ComboBoxLightPattern.ItemIndex]);
    end;
  end;
end;

procedure TLightPatternForm.ButtonSetCurrToPatternClick(Sender: TObject);
var
  LightPattern2: TXLightPattern;
  S: string;
begin
  if Assigned(FProject) then
  begin
    S := 'LightPattern' + IntToStr(TXLightPatterns(TXProject(FProject).Resource.LightPatternsLibrary).Count);
    if InputQuery('Input Box', 'New ID', S) then
    begin
      LightPattern2 := TXLightPatterns(TXProject(FProject).Resource.LightPatternsLibrary).LightPatternByID[S];
      if Assigned(LightPattern2) then
        LightPattern2.CurrentLightToPattern;
    end;
  end;
end;

procedure TLightPatternForm.ButtonAddClick(Sender: TObject);
var
  S: string;
begin
  if Assigned(FProject) then
  begin
    S := 'LightPattern' + IntToStr(TXLightPatterns(TXProject(FProject).Resource.LightPatternsLibrary).Count);
    if InputQuery('Input Box', 'New ID', S) then
    begin
      TXLightPatterns(TXProject(FProject).Resource.LightPatternsLibrary).AddLightPattern.ID := S;
      UpdateData;
    end;
  end;
end;

procedure TLightPatternForm.ButtonSaveClick(Sender: TObject);
begin
  if Assigned(FProject) then
    with TXProject(FProject).Resource do
      TXLightPatterns(LightPatternsLibrary).SaveToFile(DirPath + LightPatternsLibraryFileName);
end;

end.
