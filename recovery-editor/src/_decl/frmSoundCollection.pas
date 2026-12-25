unit frmSoundCollection;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Menus, StdCtrls, Buttons, XSoundLibrary;

type
  TFormSoundCollection = class(TForm)
    OpenDialogSoundCollection: TOpenDialog;
    SaveDialogSoundCollection: TSaveDialog;
    MainMenuSoundCollection: TMainMenu;
    MainMenuSoundCollectionFile: TMenuItem;
    MainMenuSoundCollectionOpen: TMenuItem;
    MainMenuSoundCollectionSaveAs: TMenuItem;
    ListBoxSoundCollection: TListBox;
    ButtonSoundLibraryAdd: TButton;
    ButtonSoundLibraryRemove: TButton;
    LabelSoundLibraryName: TLabel;
    EditSoundLibraryName: TEdit;
    ButtonSoundLibraryEdit: TButton;
    LabelSoundLibraryList: TLabel;
    SpeedButtonStayOnTop: TSpeedButton;
    ButtonSoundLibraryReload: TButton;
    procedure MainMenuSoundCollectionOpenClick(Sender: TObject);
    procedure MainMenuSoundCollectionSaveAsClick(Sender: TObject);
    procedure ButtonSoundLibraryAddClick(Sender: TObject);
    procedure ButtonSoundLibraryRemoveClick(Sender: TObject);
    procedure ListBoxSoundCollectionClick(Sender: TObject);
    procedure EditSoundLibraryNameChange(Sender: TObject);
    procedure ButtonSoundLibraryEditClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure SpeedButtonStayOnTopClick(Sender: TObject);
    procedure ButtonSoundLibraryReloadClick(Sender: TObject);
  private
    FClassSoundCollection: TXSoundLibraryCollection;
    FFileName: string;
    FChanged: Boolean;
    procedure SetClassSoundCollection(Value: TXSoundLibraryCollection);
    procedure SoundLibraryEnabled;
    procedure SoundLibraryDisabled;
    procedure SaveAs;
    procedure Save;
    procedure RefreshSoundCollectionList;
  published
    property ClassSoundCollection: TXSoundLibraryCollection read FClassSoundCollection write SetClassSoundCollection;
  end;

function FormSoundCollection: TFormSoundCollection;
procedure ReleaseFormSoundCollection;

implementation

procedure TFormSoundCollection.MainMenuSoundCollectionOpenClick(Sender: TObject); {@00629A34}
begin
end;

procedure TFormSoundCollection.MainMenuSoundCollectionSaveAsClick(Sender: TObject); {@00629B50}
begin
end;

procedure TFormSoundCollection.ButtonSoundLibraryAddClick(Sender: TObject); {@00629B60}
begin
end;

procedure TFormSoundCollection.ButtonSoundLibraryRemoveClick(Sender: TObject); {@00629C48}
begin
end;

procedure TFormSoundCollection.ListBoxSoundCollectionClick(Sender: TObject); {@00629CA4}
begin
end;

procedure TFormSoundCollection.EditSoundLibraryNameChange(Sender: TObject); {@00629CB4}
begin
end;

procedure TFormSoundCollection.ButtonSoundLibraryEditClick(Sender: TObject); {@00629D74}
begin
end;

procedure TFormSoundCollection.FormCloseQuery(Sender: TObject; var CanClose: Boolean); {@00629DB0}
begin
end;

procedure TFormSoundCollection.SpeedButtonStayOnTopClick(Sender: TObject); {@00629E20}
begin
end;

procedure TFormSoundCollection.ButtonSoundLibraryReloadClick(Sender: TObject); {@00629E40}
begin
end;

procedure TFormSoundCollection.SetClassSoundCollection(Value: TXSoundLibraryCollection); {@00629700}
begin
end;

procedure TFormSoundCollection.SoundLibraryEnabled; {@0062972C}
begin
end;

procedure TFormSoundCollection.SoundLibraryDisabled; {@00629800}
begin
end;

procedure TFormSoundCollection.SaveAs; {@00629878}
begin
end;

procedure TFormSoundCollection.Save; {@00629988}
begin
end;

procedure TFormSoundCollection.RefreshSoundCollectionList; {@006299A0}
begin
end;

function FormSoundCollection: TFormSoundCollection; {@006296C0}
begin
end;

procedure ReleaseFormSoundCollection; {@006296E4}
begin
end;

end.
