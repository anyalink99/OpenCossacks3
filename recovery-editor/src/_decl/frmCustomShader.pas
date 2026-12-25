unit frmCustomShader;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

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

procedure TCustomShaderForm.FormCreate(Sender: TObject); {@007222C0}
begin
end;

procedure TCustomShaderForm.ApplyClick(Sender: TObject); {@00722948}
begin
end;

procedure TCustomShaderForm.SaveClick(Sender: TObject); {@007229D8}
begin
end;

procedure TCustomShaderForm.CheckListBoxTexLevelsClick(Sender: TObject); {@007229F4}
begin
end;

procedure TCustomShaderForm.CheckListBoxShaderRegistersClick(Sender: TObject); {@00722A4C}
begin
end;

procedure TCustomShaderForm.SynEditorChange(Sender: TObject); {@00722C5C}
begin
end;

procedure TCustomShaderForm.CheckBoxTangentSpaceClick(Sender: TObject); {@00722CDC}
begin
end;

procedure TCustomShaderForm.CheckBoxBoneMatricesClick(Sender: TObject); {@00722D04}
begin
end;

procedure TCustomShaderForm.EditBoneMatricesCountChange(Sender: TObject); {@00722D2C}
begin
end;

procedure TCustomShaderForm.SetCustomShader(Value: TXCustomShader); {@007225C8}
begin
end;

procedure TCustomShaderForm.UpdateData; {@007225D8}
begin
end;

constructor TCustomShaderForm.Create(AOwner: TComponent); {@00722D90}
begin
end;

destructor TCustomShaderForm.Destroy; {@00722DE0}
begin
end;

procedure TCustomShaderForm.SetCodeProgram(const AVertexProgram, AFragmentProgram: string); {@00722E2C}
begin
end;

function CustomShaderForm: TCustomShaderForm; {@0072229C}
begin
end;

procedure ReleaseCustomShaderForm; {@00722280}
begin
end;

end.
