unit frmTrackPointLibrary;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, Menus, XTrackPointPreset;

type
  TFormTrackPointLibrary = class(TForm)
    LabelPresetList: TLabel;
    ListBoxPreset: TListBox;
    EditPresetName: TEdit;
    ButtonAdd: TButton;
    ButtonRemove: TButton;
    MainMenu: TMainMenu;
    MenuItemFile: TMenuItem;
    MenuItemLoad: TMenuItem;
    MenuItemSave: TMenuItem;
    OpenDialog: TOpenDialog;
    SaveDialog: TSaveDialog;
    procedure OnControInfoChange(Sender: TObject);
    procedure ButtonAddClick(Sender: TObject);
    procedure ButtonRemoveClick(Sender: TObject);
    procedure ListBoxPresetClick(Sender: TObject);
    procedure MenuItemLoadClick(Sender: TObject);
    procedure MenuItemSaveClick(Sender: TObject);
    procedure ListBoxPresetDblClick(Sender: TObject);
  private
    FTrackPointLibrary: TXTrackPointLibrary;
    FModified: Boolean;
    FUpdateCount: Integer;
    procedure SetTrackPointLibrary(Value: TXTrackPointLibrary);
    procedure RefreshList(APreset: TXTrackPointPreset);
    procedure RefreshCurrent;
    procedure ApplyCurrent;
    procedure BeginUpdateInfo;
    procedure EndUpdateInfo;
    function GetSelectedPreset: TXTrackPointPreset;
    function PresetToString(APreset: TXTrackPointPreset): string;
  public
    destructor Destroy; override;
    function Execute(ATrackPointLibrary: TXTrackPointLibrary): TFormTrackPointLibrary;
    property TrackPointLibrary: TXTrackPointLibrary read FTrackPointLibrary write SetTrackPointLibrary;
    property SelectedPreset: TXTrackPointPreset read GetSelectedPreset;
  end;

function FormTrackPointLibrary: TFormTrackPointLibrary;

implementation

procedure TFormTrackPointLibrary.OnControInfoChange(Sender: TObject); {@0073A530}
begin
end;

procedure TFormTrackPointLibrary.ButtonAddClick(Sender: TObject); {@0073A5E0}
begin
end;

procedure TFormTrackPointLibrary.ButtonRemoveClick(Sender: TObject); {@0073A604}
begin
end;

procedure TFormTrackPointLibrary.ListBoxPresetClick(Sender: TObject); {@0073A648}
begin
end;

procedure TFormTrackPointLibrary.MenuItemLoadClick(Sender: TObject); {@0073A650}
begin
end;

procedure TFormTrackPointLibrary.MenuItemSaveClick(Sender: TObject); {@0073A6C4}
begin
end;

procedure TFormTrackPointLibrary.ListBoxPresetDblClick(Sender: TObject); {@0073A730}
begin
end;

procedure TFormTrackPointLibrary.SetTrackPointLibrary(Value: TXTrackPointLibrary); {@0073A2AC}
begin
end;

procedure TFormTrackPointLibrary.RefreshList(APreset: TXTrackPointPreset); {@0073A2CC}
begin
end;

procedure TFormTrackPointLibrary.RefreshCurrent; {@0073A418}
begin
end;

procedure TFormTrackPointLibrary.ApplyCurrent; {@0073A44C}
begin
end;

procedure TFormTrackPointLibrary.BeginUpdateInfo; {@0073A50C}
begin
end;

procedure TFormTrackPointLibrary.EndUpdateInfo; {@0073A514}
begin
end;

function TFormTrackPointLibrary.GetSelectedPreset: TXTrackPointPreset; {@0073A538}
begin
end;

function TFormTrackPointLibrary.PresetToString(APreset: TXTrackPointPreset): string; {@0073A598}
begin
end;

destructor TFormTrackPointLibrary.Destroy; {@0073A278}
begin
end;

function TFormTrackPointLibrary.Execute(ATrackPointLibrary: TXTrackPointLibrary): TFormTrackPointLibrary; {@0073A5D0}
begin
end;

function FormTrackPointLibrary: TFormTrackPointLibrary; {@0073A254}
begin
end;

end.
