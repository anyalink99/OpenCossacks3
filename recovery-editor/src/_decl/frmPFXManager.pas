unit frmPFXManager;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, XParticleFX;

type
  TFormPFXManager = class(TForm)
    LabelPFXManagerList: TLabel;
    ListBoxPFXManager: TListBox;
    ButtonAddPFX: TButton;
    ButtonRemovePFX: TButton;
    LabelPFXName: TLabel;
    EditPFXName: TEdit;
    LabelPFXType: TLabel;
    ComboBoxPFXType: TComboBox;
    ButtonEditPFX: TButton;
    ButtonOpen: TButton;
    ButtonSave: TButton;
    OpenDialog: TOpenDialog;
    SaveDialog: TSaveDialog;
    CheckBoxEnabled: TCheckBox;
    ButtonMaterialLibrary: TButton;
    ComboBoxAssignFrom: TComboBox;
    ButtonAssignFrom: TButton;
    procedure ListBoxPFXManagerClick(Sender: TObject);
    procedure ButtonAddPFXClick(Sender: TObject);
    procedure ButtonRemovePFXClick(Sender: TObject);
    procedure EditPFXNameChange(Sender: TObject);
    procedure ComboBoxPFXTypeChange(Sender: TObject);
    procedure ButtonEditPFXClick(Sender: TObject);
    procedure ButtonOpenClick(Sender: TObject);
    procedure ButtonSaveClick(Sender: TObject);
    procedure CheckBoxEnabledClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure ButtonMaterialLibraryClick(Sender: TObject);
    procedure ListBoxPFXManagerDblClick(Sender: TObject);
    procedure ButtonAssignFromClick(Sender: TObject);
    procedure ComboBoxAssignFromChange(Sender: TObject);
  private
    FPFXCollection: TXPFXCollection;
    procedure SetPFXCollection(Value: TXPFXCollection);
    function GetSelectedPFXItem: TXPFXItem;
    function GetSelectedAssignFromPFXItem: TXPFXItem;
  public
    property SelectedAssignFromPFXItem: TXPFXItem read GetSelectedAssignFromPFXItem;
  published
    property PFXCollection: TXPFXCollection read FPFXCollection write SetPFXCollection;
    property SelectedPFXItem: TXPFXItem read GetSelectedPFXItem;
  end;

var
  vFormPFXManager: TFormPFXManager;

function FormPFXManager: TFormPFXManager;
procedure ReleaseFormPFXManager;

implementation

procedure TFormPFXManager.ListBoxPFXManagerClick(Sender: TObject); {@00666F50}
begin
end;

procedure TFormPFXManager.ButtonAddPFXClick(Sender: TObject); {@00667084}
begin
end;

procedure TFormPFXManager.ButtonRemovePFXClick(Sender: TObject); {@00667180}
begin
end;

procedure TFormPFXManager.EditPFXNameChange(Sender: TObject); {@006671B8}
begin
end;

procedure TFormPFXManager.ComboBoxPFXTypeChange(Sender: TObject); {@00667244}
begin
end;

procedure TFormPFXManager.ButtonEditPFXClick(Sender: TObject); {@00667270}
begin
end;

procedure TFormPFXManager.ButtonOpenClick(Sender: TObject); {@00667764}
begin
end;

procedure TFormPFXManager.ButtonSaveClick(Sender: TObject); {@006677DC}
begin
end;

procedure TFormPFXManager.CheckBoxEnabledClick(Sender: TObject); {@00667848}
begin
end;

procedure TFormPFXManager.FormCreate(Sender: TObject); {@00667870}
begin
end;

procedure TFormPFXManager.ButtonMaterialLibraryClick(Sender: TObject); {@0066789C}
begin
end;

procedure TFormPFXManager.ListBoxPFXManagerDblClick(Sender: TObject); {@0066790C}
begin
end;

procedure TFormPFXManager.ButtonAssignFromClick(Sender: TObject); {@00667920}
begin
end;

procedure TFormPFXManager.ComboBoxAssignFromChange(Sender: TObject); {@00667A18}
begin
end;

procedure TFormPFXManager.SetPFXCollection(Value: TXPFXCollection); {@00666D98}
begin
end;

function TFormPFXManager.GetSelectedPFXItem: TXPFXItem; {@00666EF0}
begin
end;

function TFormPFXManager.GetSelectedAssignFromPFXItem: TXPFXItem; {@00666F20}
begin
end;

function FormPFXManager: TFormPFXManager; {@00666D58}
begin
end;

procedure ReleaseFormPFXManager; {@00666D7C}
begin
end;

end.
