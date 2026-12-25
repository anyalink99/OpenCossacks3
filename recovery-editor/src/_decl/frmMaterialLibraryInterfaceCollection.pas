unit frmMaterialLibraryInterfaceCollection;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, XMaterialLibraryInterface,
  XProject;

type
  TFormMaterialLibraryInterfaceCollection = class(TForm)
    ListBoxMaterialLibraryInterface: TListBox;
    ButtonOpen: TButton;
    ButtonSave: TButton;
    LabelName: TLabel;
    EditName: TEdit;
    LabelFileName: TLabel;
    EditFileName: TEdit;
    CheckBoxLoaded: TCheckBox;
    ButtonMaterialLibrary: TButton;
    ButtonAdd: TButton;
    ButtonRemove: TButton;
    OpenDialog: TOpenDialog;
    SaveDialog: TSaveDialog;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ListBoxMaterialLibraryInterfaceClick(Sender: TObject);
    procedure EditNameChange(Sender: TObject);
    procedure EditFileNameChange(Sender: TObject);
    procedure ButtonMaterialLibraryClick(Sender: TObject);
    procedure ButtonAddClick(Sender: TObject);
    procedure ButtonRemoveClick(Sender: TObject);
    procedure ButtonOpenClick(Sender: TObject);
    procedure ButtonSaveClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    FProject: TXProject;
    procedure SetProject(Value: TXProject);
    function GetSelected: TXMaterialLibraryInterfaceItem;
    procedure RefreshList;
  published
    property Project: TXProject read FProject write SetProject;
    property Selected: TXMaterialLibraryInterfaceItem read GetSelected;
  end;

function FormMaterialLibraryInterfaceCollection: TFormMaterialLibraryInterfaceCollection;
procedure ReleaseFormMaterialLibraryInterfaceCollection;

implementation

procedure TFormMaterialLibraryInterfaceCollection.FormCreate(Sender: TObject); {@0062118C}
begin
end;

procedure TFormMaterialLibraryInterfaceCollection.FormClose(Sender: TObject; var Action: TCloseAction); {@00621194}
begin
end;

procedure TFormMaterialLibraryInterfaceCollection.ListBoxMaterialLibraryInterfaceClick(Sender: TObject); {@00621228}
begin
end;

procedure TFormMaterialLibraryInterfaceCollection.EditNameChange(Sender: TObject); {@006212B4}
begin
end;

procedure TFormMaterialLibraryInterfaceCollection.EditFileNameChange(Sender: TObject); {@00621318}
begin
end;

procedure TFormMaterialLibraryInterfaceCollection.ButtonMaterialLibraryClick(Sender: TObject); {@0062137C}
begin
end;

procedure TFormMaterialLibraryInterfaceCollection.ButtonAddClick(Sender: TObject); {@00621400}
begin
end;

procedure TFormMaterialLibraryInterfaceCollection.ButtonRemoveClick(Sender: TObject); {@006214FC}
begin
end;

procedure TFormMaterialLibraryInterfaceCollection.ButtonOpenClick(Sender: TObject); {@00621598}
begin
end;

procedure TFormMaterialLibraryInterfaceCollection.ButtonSaveClick(Sender: TObject); {@0062161C}
begin
end;

procedure TFormMaterialLibraryInterfaceCollection.FormShow(Sender: TObject); {@00621690}
begin
end;

procedure TFormMaterialLibraryInterfaceCollection.SetProject(Value: TXProject); {@00620FB0}
begin
end;

function TFormMaterialLibraryInterfaceCollection.GetSelected: TXMaterialLibraryInterfaceItem; {@006210F0}
begin
end;

procedure TFormMaterialLibraryInterfaceCollection.RefreshList; {@00621124}
begin
end;

function FormMaterialLibraryInterfaceCollection: TFormMaterialLibraryInterfaceCollection; {@00620F70}
begin
end;

procedure ReleaseFormMaterialLibraryInterfaceCollection; {@00620F94}
begin
end;

end.
