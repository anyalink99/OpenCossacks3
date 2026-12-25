unit frmDecalCollection;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, Menus, XDecal;

type
  TFormDecalCollection = class(TForm)
    ButtonDecalEdit: TButton;
    ButtonDecalAdd: TButton;
    ButtonDecalRemove: TButton;
    ListBoxDecalCollection: TListBox;
    MainMenuDecalCollection: TMainMenu;
    DecalCollectionFile: TMenuItem;
    DecalCollectionOpen: TMenuItem;
    DecalCollectionSaveAs: TMenuItem;
    LabelDecalCollectionItems: TLabel;
    OpenDialogDecalCollection: TOpenDialog;
    SaveDialogDecalCollection: TSaveDialog;
    ButtonDecalNameEdit: TButton;
    ButtonDecalMaterialLibraryInterfaceEdit: TButton;
    LabelDecalCollcetionMaterialLibraryInterface: TLabel;
    EditDecalCollectionMaterialLibraryInterface: TEdit;
    DecalCollectionLoadMaterial: TMenuItem;
    OpenDialogDecalCollectionLoadMaterial: TOpenDialog;
    procedure DecalCollectionOpenClick(Sender: TObject);
    procedure DecalCollectionSaveAsClick(Sender: TObject);
    procedure ButtonDecalNameEditClick(Sender: TObject);
    procedure ButtonDecalAddClick(Sender: TObject);
    procedure ButtonDecalRemoveClick(Sender: TObject);
    procedure EditDecalCollectionMaterialLibraryInterfaceChange(Sender: TObject);
    procedure ListBoxDecalCollectionClick(Sender: TObject);
    procedure DecalCollectionLoadMaterialClick(Sender: TObject);
    procedure ButtonDecalEditClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure ButtonDecalMaterialLibraryInterfaceEditClick(Sender: TObject);
  private
    FFilename: string;
    FChanged: Boolean;
    FDecalCollection: TXDecalCollection;
    procedure SetDecalCollection(Value: TXDecalCollection);
    procedure Save;
    procedure SaveAs;
    procedure RefreshDecalCollectionList;
    procedure DecalDisable;
    procedure DecalEnable;
  published
    property DecalCollection: TXDecalCollection read FDecalCollection write SetDecalCollection;
    property Filename: string read FFilename write FFilename;
  end;

function FormDecalCollection: TFormDecalCollection;
procedure ReleaseFormDecalCollection;

implementation

procedure TFormDecalCollection.DecalCollectionOpenClick(Sender: TObject); {@0062D498}
begin
end;

procedure TFormDecalCollection.DecalCollectionSaveAsClick(Sender: TObject); {@0062D5BC}
begin
end;

procedure TFormDecalCollection.ButtonDecalNameEditClick(Sender: TObject); {@0062D5C4}
begin
end;

procedure TFormDecalCollection.ButtonDecalAddClick(Sender: TObject); {@0062D6B4}
begin
end;

procedure TFormDecalCollection.ButtonDecalRemoveClick(Sender: TObject); {@0062D7AC}
begin
end;

procedure TFormDecalCollection.EditDecalCollectionMaterialLibraryInterfaceChange(Sender: TObject); {@0062D824}
begin
end;

procedure TFormDecalCollection.ListBoxDecalCollectionClick(Sender: TObject); {@0062D82C}
begin
end;

procedure TFormDecalCollection.DecalCollectionLoadMaterialClick(Sender: TObject); {@0062D894}
begin
end;

procedure TFormDecalCollection.ButtonDecalEditClick(Sender: TObject); {@0062D928}
begin
end;

procedure TFormDecalCollection.FormCloseQuery(Sender: TObject; var CanClose: Boolean); {@0062D97C}
begin
end;

procedure TFormDecalCollection.ButtonDecalMaterialLibraryInterfaceEditClick(Sender: TObject); {@0062D9EC}
begin
end;

procedure TFormDecalCollection.SetDecalCollection(Value: TXDecalCollection); {@0062D1EC}
begin
end;

procedure TFormDecalCollection.Save; {@0062D278}
begin
end;

procedure TFormDecalCollection.SaveAs; {@0062D28C}
begin
end;

procedure TFormDecalCollection.RefreshDecalCollectionList; {@0062D39C}
begin
end;

procedure TFormDecalCollection.DecalDisable; {@0062D3F0}
begin
end;

procedure TFormDecalCollection.DecalEnable; {@0062D444}
begin
end;

function FormDecalCollection: TFormDecalCollection; {@0062D1AC}
begin
end;

procedure ReleaseFormDecalCollection; {@0062D1D0}
begin
end;

end.
