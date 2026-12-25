unit frmCustomShader;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ExtCtrls, ComCtrls, Menus,
  CheckLst, SynEdit, SynHighlighterCpp, SynEditSearch, XLightShader;

type
  TCustomShaderForm = class(TForm)
    PageControlShader: TPageControl;
    TabSheetVertex: TTabSheet;
    TabSheetFragment: TTabSheet;
    MainMenu: TMainMenu;
    Apply: TMenuItem;
    Save: TMenuItem;
    PanelSettings: TPanel;
    CheckListBoxTexLevels: TCheckListBox;
    LabelUsedTexLevels: TLabel;
    LabelShaderRegisters: TLabel;
    CheckListBoxShaderRegisters: TCheckListBox;
    CheckBoxTangentSpace: TCheckBox;
    CheckBoxBoneMatrices: TCheckBox;
    EditBoneMatricesCount: TEdit;
    LabelBoneMatricesCount: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure ApplyClick(Sender: TObject);
    procedure SaveClick(Sender: TObject);
    procedure CheckListBoxTexLevelsClick(Sender: TObject);
    procedure CheckListBoxShaderRegistersClick(Sender: TObject);
    procedure SynEditorChange(Sender: TObject);
    procedure CheckBoxTangentSpaceClick(Sender: TObject);
    procedure CheckBoxBoneMatricesClick(Sender: TObject);
    procedure EditBoneMatricesCountChange(Sender: TObject);
  private
    FSynEditFragment: TSynEdit;
    FSynEditVertex: TSynEdit;
    FHighlighter: TSynCppSyn;
    FSearchEngine: TSynEditSearch;
    FCodeShader: TXCustomShader;
    FCustomShader: TXCustomShader;
    FLightShader: TXLightShader;
    procedure SetCustomShader(Value: TXCustomShader);
    procedure UpdateData;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure SetCodeProgram(const AVertexProgram, AFragmentProgram: string);
    property CustomShader: TXCustomShader read FCustomShader write SetCustomShader;
    property LightShader: TXLightShader read FLightShader write FLightShader;
  end;

var
  vCustomShaderForm: TCustomShaderForm;

function CustomShaderForm: TCustomShaderForm;
procedure ReleaseCustomShaderForm;

implementation

uses
  OSWContext, WinMain;

{$R *.dfm}

procedure ReleaseCustomShaderForm;
begin
  if Assigned(vCustomShaderForm) then
  begin
    vCustomShaderForm.Free;
    vCustomShaderForm := nil;
  end;
end;

function CustomShaderForm: TCustomShaderForm;
begin
  if not Assigned(vCustomShaderForm) then
    vCustomShaderForm := TCustomShaderForm.Create(nil);
  Result := vCustomShaderForm;
end;

procedure TCustomShaderForm.FormCreate(Sender: TObject);
begin
  FHighlighter := TSynCppSyn.Create(Self);
  FHighlighter.CommentAttri.Foreground := clGreen;
  FHighlighter.NumberAttri.Foreground := clMaroon;
  FHighlighter.NumberAttri.Style := [fsBold];
  FHighlighter.FloatAttri.Foreground := clMaroon;
  FHighlighter.FloatAttri.Style := [fsBold];
  FHighlighter.StringAttri.Foreground := clNavy;
  FHighlighter.StringAttri.Style := [fsBold];
  FSearchEngine := TSynEditSearch.Create(Self);

  FSynEditVertex := TSynEdit.Create(TabSheetVertex);
  FSynEditVertex.Parent := TabSheetVertex;
  FSynEditVertex.ParentWindow := TabSheetVertex.Handle;
  FSynEditVertex.Highlighter := FHighlighter;
  FSynEditVertex.Gutter.ShowLineNumbers := True;
  FSynEditVertex.SearchEngine := FSearchEngine;
  FSynEditVertex.WantReturns := True;
  FSynEditVertex.UndoList.MaxUndoActions := 65000;
  FSynEditVertex.Align := alClient;
  FSynEditVertex.BorderStyle := bsNone;
  FSynEditVertex.WantTabs := True;
  FSynEditVertex.Font.Charset := DEFAULT_CHARSET;
  FSynEditVertex.Options := FSynEditVertex.Options + [eoTrimTrailingSpaces] - [eoSmartTabs];
  FSynEditVertex.TabWidth := 3;
  FSynEditVertex.OnChange := SynEditorChange;

  FSynEditFragment := TSynEdit.Create(TabSheetFragment);
  FSynEditFragment.Parent := TabSheetFragment;
  FSynEditFragment.ParentWindow := TabSheetFragment.Handle;
  FSynEditFragment.Highlighter := FHighlighter;
  FSynEditFragment.Gutter.ShowLineNumbers := True;
  FSynEditFragment.SearchEngine := FSearchEngine;
  FSynEditFragment.WantReturns := True;
  FSynEditFragment.UndoList.MaxUndoActions := 65000;
  FSynEditFragment.Align := alClient;
  FSynEditFragment.BorderStyle := bsNone;
  FSynEditFragment.WantTabs := True;
  FSynEditFragment.Font.Charset := DEFAULT_CHARSET;
  FSynEditFragment.Options := FSynEditFragment.Options + [eoTrimTrailingSpaces] - [eoSmartTabs];
  FSynEditFragment.TabWidth := 3;
  FSynEditFragment.OnChange := SynEditorChange;
end;

procedure TCustomShaderForm.SetCustomShader(Value: TXCustomShader);
begin
  FCustomShader := Value;
  if Assigned(Value) then
    UpdateData;
end;

procedure TCustomShaderForm.UpdateData;
var
  I: Integer;
begin
  if Assigned(FCustomShader) then
  begin
    FSynEditVertex.Text := FCustomShader.VertexProgram;
    FSynEditFragment.Text := FCustomShader.FragmentProgram;
    CheckBoxTangentSpace.OnClick := nil;
    CheckBoxTangentSpace.Checked := FCustomShader.TangentSpace;
    CheckBoxTangentSpace.OnClick := CheckBoxTangentSpaceClick;
    CheckBoxBoneMatrices.OnClick := nil;
    CheckBoxBoneMatrices.Checked := FCustomShader.BoneMatrices;
    CheckBoxBoneMatrices.OnClick := CheckBoxBoneMatricesClick;
    EditBoneMatricesCount.OnChange := nil;
    EditBoneMatricesCount.Text := IntToStr(FCustomShader.BoneMatricesCount);
    EditBoneMatricesCount.OnChange := EditBoneMatricesCountChange;
    CheckListBoxTexLevels.OnClick := nil;
    for I := 0 to CheckListBoxTexLevels.Items.Count - 1 do
      CheckListBoxTexLevels.Checked[I] := False;
    for I := 0 to FCustomShader.UsedTexLevels.Count - 1 do
      if FCustomShader.UsedTexLevels[I] < CheckListBoxTexLevels.Items.Count then
        CheckListBoxTexLevels.Checked[FCustomShader.UsedTexLevels[I]] := True;
    CheckListBoxTexLevels.OnClick := CheckListBoxTexLevelsClick;
    CheckListBoxShaderRegisters.OnClick := nil;
    for I := 0 to CheckListBoxShaderRegisters.Items.Count - 1 do
      CheckListBoxShaderRegisters.Checked[I] := False;
    if srShadowColor in FCustomShader.ShaderRegisters then
      CheckListBoxShaderRegisters.Checked[0] := True;
    if srEyePos in FCustomShader.ShaderRegisters then
      CheckListBoxShaderRegisters.Checked[1] := True;
    if srCameraMVM in FCustomShader.ShaderRegisters then
      CheckListBoxShaderRegisters.Checked[2] := True;
    if srFogMode in FCustomShader.ShaderRegisters then
      CheckListBoxShaderRegisters.Checked[3] := True;
    if srShadowed in FCustomShader.ShaderRegisters then
      CheckListBoxShaderRegisters.Checked[4] := True;
    if srTexShadow in FCustomShader.ShaderRegisters then
      CheckListBoxShaderRegisters.Checked[5] := True;
    if srVertexColor in FCustomShader.ShaderRegisters then
      CheckListBoxShaderRegisters.Checked[6] := True;
    if srNewTime in FCustomShader.ShaderRegisters then
      CheckListBoxShaderRegisters.Checked[7] := True;
    if srTexGen in FCustomShader.ShaderRegisters then
      CheckListBoxShaderRegisters.Checked[8] := True;
    if srShadowSize in FCustomShader.ShaderRegisters then
      CheckListBoxShaderRegisters.Checked[9] := True;
    if srPostProc in FCustomShader.ShaderRegisters then
      CheckListBoxShaderRegisters.Checked[10] := True;
    CheckListBoxShaderRegisters.OnClick := CheckListBoxShaderRegistersClick;
  end;
end;

procedure TCustomShaderForm.ApplyClick(Sender: TObject);
var
  Context: TOSWContext;
begin
  if Assigned(FCustomShader) then
  begin
    Context := nil;
    if CurrentOSWContext = nil then
      Context := MainForm.Project.Scene.CurrentBuffer.RenderingContext;
    try
      if Assigned(Context) then
        Context.Activate;
      MainForm.Project.Viewer.Invalidate;
    finally
      if Assigned(Context) then
        Context.Deactivate;
    end;
  end;
end;

procedure TCustomShaderForm.SaveClick(Sender: TObject);
begin
  if Assigned(FLightShader) then
    FLightShader.SaveToFile(FLightShader.FileName);
end;

procedure TCustomShaderForm.CheckListBoxTexLevelsClick(Sender: TObject);
var
  I: Integer;
begin
  if Assigned(FCustomShader) then
  begin
    FCustomShader.UsedTexLevels.Clear;
    for I := 0 to CheckListBoxTexLevels.Count - 1 do
      if CheckListBoxTexLevels.Checked[I] then
        FCustomShader.DeleteUsedTexLevel(I);
  end;
end;

procedure TCustomShaderForm.CheckListBoxShaderRegistersClick(Sender: TObject);
begin
  if Assigned(FCustomShader) then
  begin
    FCustomShader.ShaderRegisters := [];
    if CheckListBoxShaderRegisters.Checked[0] then
      FCustomShader.ShaderRegisters := FCustomShader.ShaderRegisters + [srShadowColor];
    if CheckListBoxShaderRegisters.Checked[1] then
      FCustomShader.ShaderRegisters := FCustomShader.ShaderRegisters + [srEyePos];
    if CheckListBoxShaderRegisters.Checked[2] then
      FCustomShader.ShaderRegisters := FCustomShader.ShaderRegisters + [srCameraMVM];
    if CheckListBoxShaderRegisters.Checked[3] then
      FCustomShader.ShaderRegisters := FCustomShader.ShaderRegisters + [srFogMode];
    if CheckListBoxShaderRegisters.Checked[4] then
      FCustomShader.ShaderRegisters := FCustomShader.ShaderRegisters + [srShadowed];
    if CheckListBoxShaderRegisters.Checked[5] then
      FCustomShader.ShaderRegisters := FCustomShader.ShaderRegisters + [srTexShadow];
    if CheckListBoxShaderRegisters.Checked[6] then
      FCustomShader.ShaderRegisters := FCustomShader.ShaderRegisters + [srVertexColor];
    if CheckListBoxShaderRegisters.Checked[7] then
      FCustomShader.ShaderRegisters := FCustomShader.ShaderRegisters + [srNewTime];
    if CheckListBoxShaderRegisters.Checked[8] then
      FCustomShader.ShaderRegisters := FCustomShader.ShaderRegisters + [srTexGen];
    if CheckListBoxShaderRegisters.Checked[9] then
      FCustomShader.ShaderRegisters := FCustomShader.ShaderRegisters + [srShadowSize];
    if CheckListBoxShaderRegisters.Checked[10] then
      FCustomShader.ShaderRegisters := FCustomShader.ShaderRegisters + [srPostProc];
  end;
end;

procedure TCustomShaderForm.SynEditorChange(Sender: TObject);
begin
  if Assigned(FCustomShader) then
  begin
    FCustomShader.VertexProgram := FSynEditVertex.Text;
    FCustomShader.FragmentProgram := FSynEditFragment.Text;
  end;
end;

procedure TCustomShaderForm.CheckBoxTangentSpaceClick(Sender: TObject);
begin
  if Assigned(FCustomShader) then
    FCustomShader.TangentSpace := CheckBoxTangentSpace.Checked;
end;

procedure TCustomShaderForm.CheckBoxBoneMatricesClick(Sender: TObject);
begin
  if Assigned(FCustomShader) then
    FCustomShader.BoneMatrices := CheckBoxBoneMatrices.Checked;
end;

procedure TCustomShaderForm.EditBoneMatricesCountChange(Sender: TObject);
begin
  if Assigned(FCustomShader) then
    FCustomShader.BoneMatricesCount := StrToIntDef(EditBoneMatricesCount.Text, 0);
end;

constructor TCustomShaderForm.Create(AOwner: TComponent);
begin
  FLightShader := nil;
  FCustomShader := nil;
  FCodeShader := nil;
  inherited Create(AOwner);
end;

destructor TCustomShaderForm.Destroy;
begin
  if Assigned(FCodeShader) then
    FreeAndNil(FCodeShader);
  FCustomShader := nil;
  FLightShader := nil;
  inherited Destroy;
end;

procedure TCustomShaderForm.SetCodeProgram(const AVertexProgram, AFragmentProgram: string);
begin
  if not Assigned(FCodeShader) then
    FCodeShader := TXCustomShader.Create;
  FCodeShader.VertexProgram := AVertexProgram;
  FCodeShader.FragmentProgram := AFragmentProgram;
  FLightShader := nil;
  CustomShader := FCodeShader;
end;

initialization

finalization
  ReleaseCustomShaderForm;

end.
