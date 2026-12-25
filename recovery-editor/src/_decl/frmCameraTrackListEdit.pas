unit frmCameraTrackListEdit;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, XCameraTrack;

type
  TCameraTrackListEditForm = class(TForm)
    ListBoxListBoxCameraTracks: TListBox;
    ButtonAdd: TButton;
    ButtonDelete: TButton;
    ButtonEdit: TButton;
    ButtonClear: TButton;
    CheckBoxEnable: TCheckBox;
    ButtonSetCurrent: TButton;
    ButtonLoad: TButton;
    ButtonSave: TButton;
    OpenDialog: TOpenDialog;
    SaveDialog: TSaveDialog;
    procedure ButtonAddClick(Sender: TObject);
    procedure ButtonDeleteClick(Sender: TObject);
    procedure ButtonEditClick(Sender: TObject);
    procedure ButtonClearClick(Sender: TObject);
    procedure ButtonSetCurrentClick(Sender: TObject);
    procedure CheckBoxEnableClick(Sender: TObject);
    procedure ListBoxListBoxCameraTracksClick(Sender: TObject);
    procedure ButtonLoadClick(Sender: TObject);
    procedure ButtonSaveClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
  private
    FCameraTrackList: TXCameraTrackList;
    FOnChange: TNotifyEvent;
    procedure SetCameraTrackList(Value: TXCameraTrackList);
  public
    procedure UpdateData;
  published
    property CameraTrackList: TXCameraTrackList read FCameraTrackList write SetCameraTrackList;
  end;

procedure ReleaseCameraTrackListEditForm;
function CameraTrackListEditForm: TCameraTrackListEditForm;

implementation

procedure TCameraTrackListEditForm.ButtonAddClick(Sender: TObject); {@006DC074}
begin
end;

procedure TCameraTrackListEditForm.ButtonDeleteClick(Sender: TObject); {@006DC150}
begin
end;

procedure TCameraTrackListEditForm.ButtonEditClick(Sender: TObject); {@006DC1A8}
begin
end;

procedure TCameraTrackListEditForm.ButtonClearClick(Sender: TObject); {@006DC1FC}
begin
end;

procedure TCameraTrackListEditForm.ButtonSetCurrentClick(Sender: TObject); {@006DC22C}
begin
end;

procedure TCameraTrackListEditForm.CheckBoxEnableClick(Sender: TObject); {@006DC268}
begin
end;

procedure TCameraTrackListEditForm.ListBoxListBoxCameraTracksClick(Sender: TObject); {@006DC290}
begin
end;

procedure TCameraTrackListEditForm.ButtonLoadClick(Sender: TObject); {@006DC2AC}
begin
end;

procedure TCameraTrackListEditForm.ButtonSaveClick(Sender: TObject); {@006DC320}
begin
end;

procedure TCameraTrackListEditForm.FormActivate(Sender: TObject); {@006DC38C}
begin
end;

procedure TCameraTrackListEditForm.SetCameraTrackList(Value: TXCameraTrackList); {@006DBFE0}
begin
end;

procedure TCameraTrackListEditForm.UpdateData; {@006DBFEC}
begin
end;

procedure ReleaseCameraTrackListEditForm; {@006DBFA0}
begin
end;

function CameraTrackListEditForm: TCameraTrackListEditForm; {@006DBFBC}
begin
end;

end.
