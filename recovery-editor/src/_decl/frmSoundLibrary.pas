unit frmSoundLibrary;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Menus, StdCtrls, XSoundLibrary;

type
  TFormSoundLibrary = class(TForm)
    MainMenuSoundLibrary: TMainMenu;
    MainMenuSoundLibraryFile: TMenuItem;
    MainMenuSoundLibraryOpen: TMenuItem;
    MainMenuSoundLibrarySaveAs: TMenuItem;
    OpenDialogSoundLibrary: TOpenDialog;
    SaveDialogSoundLibrary: TSaveDialog;
    ListBoxSoundLibrary: TListBox;
    LabelSound: TLabel;
    ButtonSoundNameAdd: TButton;
    ButtonSoundNameRemove: TButton;
    LabelSoundPath: TLabel;
    EditSoundPath: TEdit;
    LabelSoundDefPriority: TLabel;
    EditSoundDefPriority: TEdit;
    LabelSoundDefVolume: TLabel;
    EditSoundDefVolume: TEdit;
    LabelSoundDefMinDistance: TLabel;
    EditSoundDefMinDistance: TEdit;
    LabelSoundDefMaxDistance: TLabel;
    EditSoundDefMaxDistance: TEdit;
    LabelSoundDefInsideConeAngle: TLabel;
    EditSoundDefInsideConeAngle: TEdit;
    LabelSoundDefOutsideConeAngle: TLabel;
    EditSoundDefOutsideConeAngle: TEdit;
    LabelSoundDefConeOutsideVolume: TLabel;
    EditSoundDefConeOutsideVolume: TEdit;
    LabelSoundDefNbLoops: TLabel;
    EditSoundDefNbLoops: TEdit;
    LabelSoundDefFrequency: TLabel;
    EditSoundDefFrequency: TEdit;
    LabelSoundName: TLabel;
    EditSoundName: TEdit;
    CheckBoxDefKillSndOutOfRad: TCheckBox;
    LabelVolumeMode: TLabel;
    ComboBoxVolumeMode: TComboBox;
    LabelSoundDefRandomOffset: TLabel;
    EditSoundDefRandomOffset: TEdit;
    procedure MainMenuSoundLibraryOpenClick(Sender: TObject);
    procedure MainMenuSoundLibrarySaveAsClick(Sender: TObject);
    procedure ButtonSoundNameAddClick(Sender: TObject);
    procedure ListBoxSoundLibraryClick(Sender: TObject);
    procedure ButtonSoundNameRemoveClick(Sender: TObject);
    procedure EditSoundPathChange(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure EditSoundDefPriorityChange(Sender: TObject);
    procedure EditSoundDefVolumeChange(Sender: TObject);
    procedure EditSoundDefMinDistanceChange(Sender: TObject);
    procedure EditSoundDefMaxDistanceChange(Sender: TObject);
    procedure EditSoundDefInsideConeAngleChange(Sender: TObject);
    procedure EditSoundDefOutsideConeAngleChange(Sender: TObject);
    procedure EditSoundDefConeOutsideVolumeChange(Sender: TObject);
    procedure EditSoundDefNbLoopsChange(Sender: TObject);
    procedure EditSoundDefFrequencyChange(Sender: TObject);
    procedure EditSoundNameChange(Sender: TObject);
    procedure CheckBoxDefKillSndOutOfRadClick(Sender: TObject);
    procedure ComboBoxVolumeModeChange(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure EditSoundDefRandomOffsetChange(Sender: TObject);
  private
    FClassSoundLibrary: TXSoundLibrary;
    FFilename: string;
    FChanged: Boolean;
    procedure SetClassSoundLibrary(Value: TXSoundLibrary);
    procedure RefreshSoundLibraryList;
    procedure SampleEnable;
    procedure SampleDisable;
    procedure SaveAs;
    procedure Save;
  published
    property ClassSoundLibrary: TXSoundLibrary read FClassSoundLibrary write SetClassSoundLibrary;
    property Filename: string read FFilename write FFilename;
  end;

function FormSoundLibrary: TFormSoundLibrary;
procedure ReleaseFormSoundLibrary;

implementation

procedure TFormSoundLibrary.MainMenuSoundLibraryOpenClick(Sender: TObject); {@00623CE4}
begin
end;

procedure TFormSoundLibrary.MainMenuSoundLibrarySaveAsClick(Sender: TObject); {@00623E00}
begin
end;

procedure TFormSoundLibrary.ButtonSoundNameAddClick(Sender: TObject); {@00623E08}
begin
end;

procedure TFormSoundLibrary.ListBoxSoundLibraryClick(Sender: TObject); {@00623EF4}
begin
end;

procedure TFormSoundLibrary.ButtonSoundNameRemoveClick(Sender: TObject); {@00623F40}
begin
end;

procedure TFormSoundLibrary.EditSoundPathChange(Sender: TObject); {@00623F90}
begin
end;

procedure TFormSoundLibrary.FormCloseQuery(Sender: TObject; var CanClose: Boolean); {@0062401C}
begin
end;

procedure TFormSoundLibrary.EditSoundDefPriorityChange(Sender: TObject); {@0062408C}
begin
end;

procedure TFormSoundLibrary.EditSoundDefVolumeChange(Sender: TObject); {@00624120}
begin
end;

procedure TFormSoundLibrary.EditSoundDefMinDistanceChange(Sender: TObject); {@006241BC}
begin
end;

procedure TFormSoundLibrary.EditSoundDefMaxDistanceChange(Sender: TObject); {@00624258}
begin
end;

procedure TFormSoundLibrary.EditSoundDefInsideConeAngleChange(Sender: TObject); {@006242F4}
begin
end;

procedure TFormSoundLibrary.EditSoundDefOutsideConeAngleChange(Sender: TObject); {@00624390}
begin
end;

procedure TFormSoundLibrary.EditSoundDefConeOutsideVolumeChange(Sender: TObject); {@0062442C}
begin
end;

procedure TFormSoundLibrary.EditSoundDefNbLoopsChange(Sender: TObject); {@006244C0}
begin
end;

procedure TFormSoundLibrary.EditSoundDefFrequencyChange(Sender: TObject); {@00624554}
begin
end;

procedure TFormSoundLibrary.EditSoundNameChange(Sender: TObject); {@006245E4}
begin
end;

procedure TFormSoundLibrary.CheckBoxDefKillSndOutOfRadClick(Sender: TObject); {@006246A8}
begin
end;

procedure TFormSoundLibrary.ComboBoxVolumeModeChange(Sender: TObject); {@006246F8}
begin
end;

procedure TFormSoundLibrary.FormCreate(Sender: TObject); {@0062475C}
begin
end;

procedure TFormSoundLibrary.EditSoundDefRandomOffsetChange(Sender: TObject); {@00624798}
begin
end;

procedure TFormSoundLibrary.SetClassSoundLibrary(Value: TXSoundLibrary); {@006230E8}
begin
end;

procedure TFormSoundLibrary.RefreshSoundLibraryList; {@00623114}
begin
end;

procedure TFormSoundLibrary.SampleEnable; {@00623168}
begin
end;

procedure TFormSoundLibrary.SampleDisable; {@006237E0}
begin
end;

procedure TFormSoundLibrary.SaveAs; {@00623BBC}
begin
end;

procedure TFormSoundLibrary.Save; {@00623CCC}
begin
end;

function FormSoundLibrary: TFormSoundLibrary; {@006230A8}
begin
end;

procedure ReleaseFormSoundLibrary; {@006230CC}
begin
end;

end.
